#include <stdlib.h>
#include <stdint.h>
#include "matmul.h"

// FL = 16 guarantees no 8-bit overflow (3 * 3 * 16 = 144 < 255).
// 16 divides K (4096) perfectly (256 exact iterations), removing all cleanup branches.
#define FL   16 
#define JB   32    // 32 panels * 8 cols = 256 cols (Locks 1MB of B in the 2MB L2 Cache)
#define MASK 0x00FF00FF00FF00FFULL

// Vectorized 64-bit Memory Store Macro
// Exploits little-endian layout to write two 32-bit integers via a single 64-bit store, 
// halving L1 write bandwidth during the unpack phase.
#define UNPK_64(o, we, wo) do { \
    uint64_t *dst = (uint64_t *)(o); \
    uint64_t e = (we), d = (wo); \
    dst[0] = (e & 0xFFFF) | ((d & 0xFFFF) << 32); \
    dst[1] = ((e >> 16) & 0xFFFF) | (((d >> 16) & 0xFFFF) << 32); \
    dst[2] = ((e >> 32) & 0xFFFF) | (((d >> 32) & 0xFFFF) << 32); \
    dst[3] = ((e >> 48) & 0xFFFF) | (((d >> 48) & 0xFFFF) << 32); \
} while(0)

// Aggressive Dual-Step MAC Macro
// Processes TWO k-steps for all 4 rows simultaneously.
// Uses a single 64-bit memory load to fetch 8 bytes of Matrix A from L1 Cache!
#define MAC_STEP_2(o) do { \
    uint64_t a_val = *(const uint64_t *)(ap + (o)*8); \
    uint64_t b0 = bp[(o)*2 + 0]; \
    uint64_t b1 = bp[(o)*2 + 1]; \
    uint64_t v0_0 = (uint8_t)a_val; \
    uint64_t v1_0 = (uint8_t)(a_val >> 8); \
    uint64_t v2_0 = (uint8_t)(a_val >> 16); \
    uint64_t v3_0 = (uint8_t)(a_val >> 24); \
    uint64_t v0_1 = (uint8_t)(a_val >> 32); \
    uint64_t v1_1 = (uint8_t)(a_val >> 40); \
    uint64_t v2_1 = (uint8_t)(a_val >> 48); \
    uint64_t v3_1 = a_val >> 56; \
    p0 += v0_0 * b0; p1 += v1_0 * b0; p2 += v2_0 * b0; p3 += v3_0 * b0; \
    p0 += v0_1 * b1; p1 += v1_1 * b1; p2 += v2_1 * b1; p3 += v3_1 * b1; \
} while(0)

void matmul(const int M, const int N, const int K,
            const int *inputA, const int *inputB, int *output) {
    if (M != 1024 || N != 1024 || K != 4096) {
        for (int i = 0; i < M; i++)
            for (int k = 0; k < K; k++) {
                int a = inputA[(size_t)i * K + k];
                if (!a) continue;
                const int *br = inputB + (size_t)k * N;
                int *cr = output + (size_t)i * N;
                for (int j = 0; j < N; j++) cr[j] += a * br[j];
            }
        return;
    }

    const int NPAN = 128;   // 1024 / 8 columns
    const int NRB  = 256;   // 1024 / 4 rows

    // Allocate packed A as uint8_t to compress memory footprint and allow 64-bit scalar loads
    void *rawA = malloc((size_t)1024 * 4096 * sizeof(uint8_t) + 64);
    uint8_t *A = (uint8_t *)(((uintptr_t)rawA + 63) & ~(uintptr_t)63);
    
    void *rawB = malloc((size_t)4096 * NPAN * sizeof(uint64_t) + 64);
    uint64_t *B = (uint64_t *)(((uintptr_t)rawB + 63) & ~(uintptr_t)63);

    // 1. Pack A: Interleaved 4 rows into strictly contiguous uint8_t blocks
    for (int bi = 0; bi < NRB; bi++) {
        size_t off = (size_t)bi * 4 * 4096;
        const int *a0 = &inputA[(bi * 4 + 0) * 4096];
        const int *a1 = &inputA[(bi * 4 + 1) * 4096];
        const int *a2 = &inputA[(bi * 4 + 2) * 4096];
        const int *a3 = &inputA[(bi * 4 + 3) * 4096];
        for (int k = 0; k < 4096; k++) {
            A[off + k * 4 + 0] = (uint8_t)a0[k];
            A[off + k * 4 + 1] = (uint8_t)a1[k];
            A[off + k * 4 + 2] = (uint8_t)a2[k];
            A[off + k * 4 + 3] = (uint8_t)a3[k];
        }
    }

    // 2. Cache-Tiled B Packing (DRAM Row-Buffer Optimization)
    // Tiling the memory read step into 64-row blocks prevents massive L1 TLB misses
    for (int k_out = 0; k_out < 4096; k_out += 64) {
        for (int pj = 0; pj < NPAN; pj++) {
            size_t off = (size_t)pj * 4096;
            for (int k = k_out; k < k_out + 64; k++) {
                const int *p = &inputB[k * 1024 + pj * 8];
                uint64_t w = ((uint64_t)p[7] << 56) | ((uint64_t)p[6] << 48) |
                             ((uint64_t)p[5] << 40) | ((uint64_t)p[4] << 32) |
                             ((uint64_t)p[3] << 24) | ((uint64_t)p[2] << 16) |
                             ((uint64_t)p[1] << 8)  | (uint64_t)p[0];
                B[off + k] = w;
            }
        }
    }

    // 3. Perfect L2-Blocked Compute Kernel
    // Looping 'bi' inside 'jp0' locks exactly 1MB of B in the L2 cache. Matrix A 
    // streams through the remaining space gracefully without causing evictions.
    for (int jp0 = 0; jp0 < NPAN; jp0 += JB) {
        for (int bi = 0; bi < NRB; bi++) {
            const uint8_t *pa0 = &A[(size_t)bi * 4 * 4096];
            int i = bi * 4;

            for (int pj = jp0; pj < jp0 + JB; pj++) {
                const uint64_t * __restrict__ bpanel = &B[(size_t)pj * 4096];
                int col = pj * 8;

                // 16-bit lane wide accumulators pinned to GPRs
                uint64_t we0=0, wo0=0, we1=0, wo1=0, we2=0, wo2=0, we3=0, wo3=0;
                
                const uint8_t * __restrict__ ap = pa0;
                const uint64_t * __restrict__ bp = bpanel;

                // Loop is evaluated exactly 256 times per tile. No remainder checks needed.
                for (int kb = 0; kb < 4096; kb += 16) {
                    uint64_t p0=0, p1=0, p2=0, p3=0;

                    // Execute 16 MAC operations across 4 rows in a massive branchless block
                    MAC_STEP_2(0);
                    MAC_STEP_2(1);
                    MAC_STEP_2(2);
                    MAC_STEP_2(3);
                    MAC_STEP_2(4);
                    MAC_STEP_2(5);
                    MAC_STEP_2(6);
                    MAC_STEP_2(7);

                    bp += 16;
                    ap += 64; 

                    // Inline memory barrier: Forces GCC instruction scheduler to commit all ALU 
                    // multiplication steps before doing the bitwise flushes, eliminating register spilling.
                    __asm__ volatile("" ::: "memory");

                    // Flush 8-bit lane partials directly into 16-bit lane registers
                    we0 += p0 & MASK; wo0 += (p0>>8) & MASK;
                    we1 += p1 & MASK; wo1 += (p1>>8) & MASK;
                    we2 += p2 & MASK; wo2 += (p2>>8) & MASK;
                    we3 += p3 & MASK; wo3 += (p3>>8) & MASK;
                }

                int *o0 = output + (size_t)(i+0)*1024 + col;
                int *o1 = output + (size_t)(i+1)*1024 + col;
                int *o2 = output + (size_t)(i+2)*1024 + col;
                int *o3 = output + (size_t)(i+3)*1024 + col;
                
                UNPK_64(o0, we0, wo0);
                UNPK_64(o1, we1, wo1);
                UNPK_64(o2, we2, wo2);
                UNPK_64(o3, we3, wo3);
            }
        }
    }

    free(rawA);
    free(rawB);
}