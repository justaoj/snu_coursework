#include <stdio.h>
#include <stdlib.h>

int main(void) {
    int n, m, H = 0;
    
    scanf("%d %d", &n, &m);
    if (m > 0 && m <= n && n <= 100) {
        for (int i = n; i > 0; i--) {
            if (i % m == 0) {
                H = H + i;
            }
        }
        printf("%d\n", H);  
    }
    
    return 0;
}
