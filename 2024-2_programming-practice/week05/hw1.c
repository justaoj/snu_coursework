#include <stdio.h>
#include <stdlib.h>
#include <math.h>

int main(void) {
    int n;
    srand(42);
    scanf("%d", &n);

    if (n < 500000 || n > 900000) {
        return 0;
    }

    int m = 0;
    for (int i = 0; i < n; i++) {
        double x = (double)rand() / RAND_MAX;
        double y = (double)rand() / RAND_MAX;
        m += (x * x + y * y <= 1.0);
    }
    printf("%.6lf\n", 4.0 * m / n);
    
    return 0;
}
