#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>

typedef struct N {
    char n[51];
    int a, s;
    struct N* next;
} N;

int valid_name(char* n) {
    if (!isupper(n[0])) return 0;
    for (int i = 0; n[i]; i++) {
        if (!isalpha(n[i])) return 0;
    }
    return 1;
}

int valid_score(int s) {
    return s >= 0 && s <= 100;
}

N* add(N* h, char* n, int a, int s) {
    if (!valid_name(n) || !valid_score(s)) return h;

    N* p = (N*)malloc(sizeof(N));
    strcpy(p->n, n);
    p->a = a;
    p->s = s;
    p->next = h;
    return p;
}

N* merge(N* x, N* y, char* k, int o) {
    if (!x) return y;
    if (!y) return x;

    int c = 0;
    if (strcmp(k, "age") == 0)
        c = (x->a - y->a) * (o ? -1 : 1);
    else if (strcmp(k, "score") == 0)
        c = (x->s - y->s) * (o ? -1 : 1);
    else
        c = strcmp(x->n, y->n) * (o ? -1 : 1);

    if (c == 0)
        c = strcmp(x->n, y->n);

    if (c < 0) {
        x->next = merge(x->next, y, k, o);
        return x;
    } else {
        y->next = merge(x, y->next, k, o);
        return y;
    }
}

void split(N* src, N** f, N** b) {
    N *fast = src->next, *slow = src;
    while (fast) {
        fast = fast->next;
        if (fast) {
            slow = slow->next;
            fast = fast->next;
        }
    }
    *f = src;
    *b = slow->next;
    slow->next = NULL;
}

void msort(N** h, char* k, int o) {
    if (!*h || !(*h)->next) return;
    N *x, *y;
    split(*h, &x, &y);
    msort(&x, k, o);
    msort(&y, k, o);
    *h = merge(x, y, k, o);
}

void print(N* h) {
    while (h) {
        printf("%s %d %d\n", h->n, h->a, h->s);
        h = h->next;
    }
}

int main() {
    int n, a, s, o;
    char name[51], key[6];
    N* h = NULL;

    scanf("%d", &n);
    for (int i = 0; i < n; i++) {
        scanf("%50s %d %d", name, &a, &s);
        h = add(h, name, a, s);
    }
    scanf("%5s %d", key, &o);

    msort(&h, key, o);
    print(h);

    while (h) {
        N* t = h;
        h = h->next;
        free(t);
    }

    return 0;
}
