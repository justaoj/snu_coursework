#include <stdio.h>
#include <stdlib.h>

int main(void) {
    int n, m = 1;
    scanf("%d", &n);
    if (1 <= n && n <= 12) {
        for (int i = 1; i <= n; i++) {
            m *= i;
        }
        printf("%d\n", m);
    }
    return 0;
}
