#include <stdio.h>
#include <stdlib.h>
#include <string.h>

typedef struct S {
    char n[51];
    int s;
    struct S *nxt;
} S;

S *h = NULL;

void add(char *n, int s) {
    if (strlen(n) > 50 || s < 0 || s > 100) {
        printf("Invalid input \n");
        return;
    }

    S *p = (S *)malloc(sizeof(S));
    strcpy(p->n, n);
    p->s = s;
    p->nxt = NULL;

    if (h == NULL) {
        h = p;
    } else {
        S *t = h;
        while (t->nxt) t = t->nxt;
        t->nxt = p;
    }
}

void print() {
    S *t = h;
    if (!t) printf("Empty\n");
    while (t) {
        printf("%s %d\n", t->n, t->s);
        t = t->nxt;
    }
}

int find(char *n) {
    S *t = h;
    while (t) {
        if (strcmp(t->n, n) == 0) return t->s;
        t = t->nxt;
    }
    return -1;
}

void free_list() {
    S *t;
    while (h) {
        t = h;
        h = h->nxt;
        free(t);
    }
}

int main() {
    int c, s;
    char n[51];

    while (1) {
        if (scanf("%d", &c) != 1) {
            free_list();
            return 0;
        }
        switch (c) {
            case 0: free_list(); return 0;
            case 1: 
                scanf("%50s %d", n, &s);
                add(n, s);
                break;
            case 2: print(); break;
            case 3: scanf("%50s", n); printf("%d\n", find(n)); break;
            default: printf("Invalid Input\n");
        }
    }
}
