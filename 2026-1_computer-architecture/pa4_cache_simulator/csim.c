/* * csim.c - A cache simulator that can replay traces from Valgrind
 * and output statistics such as number of hits, misses, and
 * evictions.  The replacement policy is LRU or FIFO.
 */
#include <getopt.h>
#include <stdlib.h>
#include <unistd.h>
#include <stdio.h>
#include <assert.h>
#include <math.h>
#include <limits.h>
#include <string.h>
#include <errno.h>
#include "cachelab.h"

#define ADDRESS_LENGTH 64

extern int arrCount[TYPECOUNT];
extern int verbosity; /* print trace if set */
extern int cachePolicy; // 0 : lru, 1 : fifo

/* Type: Memory address */
typedef unsigned long long int mem_addr_t;

/* Type: Cache line */
typedef struct cache_line {
    char valid;
    mem_addr_t tag;
    unsigned long long int lru;
    char dirty;
} cache_line_t;

typedef cache_line_t* cache_set_t;
typedef cache_set_t* cache_t;

/* Globals set by command line args */
int s = 0; /* set index bits */
int s2 = 0; /* set index bits for L2 */
int b = 0; /* block offset bits */
int E = 0; /* associativity */
char* trace_file = NULL;

/* Derived from command line args */
int S; /* number of sets */
int B; /* block size (bytes) */
int S2; /* number of sets in L2 */
int E2; /* associativity of L2 */

/* Counters used to record cache statistics */
unsigned long long int lru_counter = 1;
unsigned long long int l2_lru_counter = 1;

int* l1_fifo = 0;
int* l2_fifo = 0;

/* The cache we are simulating */
cache_t cache, cache_l2;  
mem_addr_t set_index_mask, set_index_mask_l2;

/* * initCache - Allocate memory, write 0's for valid and tag and LRU
 */
void initCache()
{
    int i,j;
    cache = (cache_set_t*) malloc(sizeof(cache_set_t) * S);
    cache_l2 = (cache_set_t*)malloc(sizeof(cache_set_t) * S2);
    for (i=0; i<S; i++){
        cache[i]=(cache_line_t*) malloc(sizeof(cache_line_t) * E);
        for (j=0; j<E; j++){
            cache[i][j].valid = 0;
            cache[i][j].tag = 0;
            cache[i][j].lru = 0;
            cache[i][j].dirty = 0;
        }
    }

    for(i = 0; i < S2; i++){
	    cache_l2[i] = (cache_line_t*) malloc(sizeof(cache_line_t) * E2);
	    for(j = 0; j < E2; j++){
		    cache_l2[i][j].valid = 0;
		    cache_l2[i][j].tag = 0;
		    cache_l2[i][j].lru = 0;
            cache_l2[i][j].dirty = 0;
	    }
    }

    /* Computes set index mask */
    set_index_mask = (mem_addr_t) (pow(2, s) - 1);
    set_index_mask_l2 = (mem_addr_t) (pow(2, s2) - 1);

    l1_fifo = (int*)malloc(sizeof(int) * S);
    l2_fifo = (int*)malloc(sizeof(int) * S2);  
    for (i=0; i<S; i++){  
    	l1_fifo[i] = 0;
    }
    for (i=0; i<S2; i++){  
    	l2_fifo[i] = 0;
    }
}

/* * freeCache - free allocated memory
 */
void freeCache()
{
    int i;
    for (i=0; i<S; i++){
        free(cache[i]);
    }
    free(cache);

    for(i = 0; i < S2; i++){
	    free(cache_l2[i]);
    }
    free(cache_l2);

    free(l1_fifo);
    free(l2_fifo); 
}

/* * accessData - Access data at memory address addr.
 */
void accessData(mem_addr_t addr, int write)
{
    int l1_idx = (addr >> b) & set_index_mask;
    mem_addr_t l1_tag = addr >> (b + s);
    
    int l2_idx = (addr >> b) & set_index_mask_l2;
    mem_addr_t l2_tag = addr >> (b + s2);

    // 1. Check L1 Hit
    for (int i = 0; i < E; i++) {
        if (cache[l1_idx][i].valid && cache[l1_idx][i].tag == l1_tag) {
            Verbose(L1_Hit);
            if (cachePolicy == 0) {
                cache[l1_idx][i].lru = lru_counter++;
            }
            if (write) {
                cache[l1_idx][i].dirty = 1;
            }
            return;
        }
    }

    // 2. L1 Miss Handling
    Verbose(L1_Miss);

    int l1_target_idx = -1;
    for (int i = 0; i < E; i++) {
        if (!cache[l1_idx][i].valid) {
            l1_target_idx = i;
            break;
        }
    }

    // L1 Eviction handling
    if (l1_target_idx == -1) {
        Verbose(L1_Eviction);
        if (cachePolicy == 0) { // LRU
            unsigned long long min_lru = ULLONG_MAX;
            for (int i = 0; i < E; i++) {
                if (cache[l1_idx][i].lru < min_lru) {
                    min_lru = cache[l1_idx][i].lru;
                    l1_target_idx = i;
                }
            }
        } else { // FIFO
            l1_target_idx = l1_fifo[l1_idx];
            l1_fifo[l1_idx] = (l1_fifo[l1_idx] + 1) % E;
        }

        // If evicted block is dirty, write back to L2
        if (cache[l1_idx][l1_target_idx].dirty) {
            Verbose(L2_Write);
            mem_addr_t evict_addr = (cache[l1_idx][l1_target_idx].tag << (b + s)) | ((mem_addr_t)l1_idx << b);
            int evict_l2_idx = (evict_addr >> b) & set_index_mask_l2;
            mem_addr_t evict_l2_tag = evict_addr >> (b + s2);
            
            for (int i = 0; i < E2; i++) {
                if (cache_l2[evict_l2_idx][i].valid && cache_l2[evict_l2_idx][i].tag == evict_l2_tag) {
                    cache_l2[evict_l2_idx][i].dirty = 1;
                    if (cachePolicy == 0) {
                        cache_l2[evict_l2_idx][i].lru = l2_lru_counter++;
                    }
                    break;
                }
            }
        }
        cache[l1_idx][l1_target_idx].valid = 0;
    }

    // 3. Check L2 Hit/Miss
    int l2_hit_idx = -1;
    for (int i = 0; i < E2; i++) {
        if (cache_l2[l2_idx][i].valid && cache_l2[l2_idx][i].tag == l2_tag) {
            l2_hit_idx = i;
            break;
        }
    }

    if (l2_hit_idx != -1) {
        Verbose(L2_Hit);
        if (cachePolicy == 0) {
            cache_l2[l2_idx][l2_hit_idx].lru = l2_lru_counter++;
        }
    } else {
        Verbose(L2_Miss);
        int l2_target_idx = -1;
        for (int i = 0; i < E2; i++) {
            if (!cache_l2[l2_idx][i].valid) {
                l2_target_idx = i;
                break;
            }
        }

        // L2 Eviction handling
        if (l2_target_idx == -1) {
            Verbose(L2_Eviction);
            if (cachePolicy == 0) { // LRU
                unsigned long long min_lru = ULLONG_MAX;
                for (int i = 0; i < E2; i++) {
                    if (cache_l2[l2_idx][i].lru < min_lru) {
                        min_lru = cache_l2[l2_idx][i].lru;
                        l2_target_idx = i;
                    }
                }
            } else { // FIFO
                l2_target_idx = l2_fifo[l2_idx];
                l2_fifo[l2_idx] = (l2_fifo[l2_idx] + 1) % E2;
            }

            if (cache_l2[l2_idx][l2_target_idx].dirty) {
                Verbose(Mem_Write);
            }

            // Strict back-invalidation policy verification
            mem_addr_t back_addr = (cache_l2[l2_idx][l2_target_idx].tag << (b + s2)) | ((mem_addr_t)l2_idx << b);
            int back_l1_idx = (back_addr >> b) & set_index_mask;
            mem_addr_t back_l1_tag = back_addr >> (b + s);
            
            for (int i = 0; i < E; i++) {
                if (cache[back_l1_idx][i].valid && cache[back_l1_idx][i].tag == back_l1_tag) {
                    Verbose(L1_Eviction);
                    if (cache[back_l1_idx][i].dirty) {
                        Verbose(Mem_Write);
                    }
                    cache[back_l1_idx][i].valid = 0;
                    break;
                }
            }
        }

        // Place new block in L2
        cache_l2[l2_idx][l2_target_idx].valid = 1;
        cache_l2[l2_idx][l2_target_idx].tag = l2_tag;
        cache_l2[l2_idx][l2_target_idx].dirty = 0;
        if (cachePolicy == 0) {
            cache_l2[l2_idx][l2_target_idx].lru = l2_lru_counter++;
        }
    }

    // 4. Place new block in L1
    cache[l1_idx][l1_target_idx].valid = 1;
    cache[l1_idx][l1_target_idx].tag = l1_tag;
    cache[l1_idx][l1_target_idx].dirty = write;
    if (cachePolicy == 0) {
        cache[l1_idx][l1_target_idx].lru = lru_counter++;
    }
}

void replayTrace(char* trace_fn)
{
    char buf[1000];
    mem_addr_t addr=0;
    unsigned int len=0;
    FILE* trace_fp = fopen(trace_fn, "r");

    if(!trace_fp){
        fprintf(stderr, "%s: %s\n", trace_fn, strerror(errno));
        exit(1);
    }

    while( fgets(buf, 1000, trace_fp) != NULL) {
        if(buf[1]=='S' || buf[1]=='L' || buf[1]=='M') {
            sscanf(buf+3, "%llx,%u", &addr, &len);
      
            if(verbosity)
                printf("%c 0x%llx,%u ", buf[1], addr, len);

            if(buf[1] == 'L' || buf[1] == 'M'){
                accessData(addr, 0);
            }

            if(buf[1]=='M' || buf[1] == 'S')
                accessData(addr, 1);
            
            if (verbosity) 
                printf("\n");
        }
    }

    fclose(trace_fp);
}

void printUsage(char* argv[])
{
    printf("Usage: %s [-hv] -s <num> -E <num> -b <num> -p <num> -t <file>\n", argv[0]);
    printf("Options:\n");
    printf("  -h         Print this help message.\n");
    printf("  -v         Optional verbose flag.\n");
    printf("  -s <num>   Number of set index bits.\n");
    printf("  -E <num>   Number of lines per set.\n");
    printf("  -b <num>   Number of block offset bits.\n");
    printf("  -p <num>   Select Cache Policy, 0 : lru, 1 : fifo.\n");
    printf("  -t <file>  Trace file.\n");
    exit(0);
}

int main(int argc, char* argv[])
{
    int c;
    verbosity = 0;
    cachePolicy = 0;
    while( (c=getopt(argc,argv,"s:E:b:t:p:vh")) != -1){
        switch(c){
        case 's':
            s = atoi(optarg);
            break;
        case 'E':
            E = atoi(optarg);
            break;
        case 'b':
            b = atoi(optarg);
            break;
        case 't':
            trace_file = optarg;
            break;
        case 'v':
            verbosity = 1;
            break;
        case 'p':
            cachePolicy = atoi(optarg);
	        break;
        case 'h':
            printUsage(argv);
            exit(0);
        default:
            printUsage(argv);
            exit(1);
        }
    }

    if (s == 0 || E == 0 || b == 0 || trace_file == NULL || !(cachePolicy == 0 || cachePolicy == 1)) {
        printf("%s: Missing required command line argument\n", argv[0]);
        printUsage(argv);
        exit(1);
    }

    s2 = s + 1;

    S = (unsigned int) pow(2, s);
    B = (unsigned int) pow(2, b);

    S2 = (unsigned int) pow(2, s2);
    E2 = (unsigned int) E * 4; // Restored to exact PDF spec rule
 
    initCache();
    initCount();
 
    replayTrace(trace_file);

    freeCache();

    printf("level\t\thits\t\tmisses\t\tevictions\t\t\n");
    printf("L1\t\t%d\t\t%d\t\t%d\t\t\n", arrCount[L1_Hit], arrCount[L1_Miss], arrCount[L1_Eviction]);
    printf("L2\t\t%d\t\t%d\t\t%d\t\t\n", arrCount[L2_Hit], arrCount[L2_Miss], arrCount[L2_Eviction]);
    printf("writes to L2: %d, writes to memory: %d\n", arrCount[L2_Write], arrCount[Mem_Write]);
    
    printSummary();

    return 0;
}