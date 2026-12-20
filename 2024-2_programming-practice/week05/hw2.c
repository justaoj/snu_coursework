#include <stdio.h>
#include <stdlib.h>
#include <math.h>

int main(void) {
    int n;
    double min = 1.0, max = 0.0, sum = 0.0;
    scanf("%d", &n);
    if (n < 1 || n > 10) return 0;

    srand(42);
    for (int i = 0; i < n; i++) {
        double val = fabs(sin(((double)rand() / RAND_MAX) * M_PI - M_PI / 2.0));
        min = fmin(min, val);
        max = fmax(max, val);
        sum += val;
    }
    printf("%.2lf %.2lf %.2lf\n", min, max, sum / n);
    return 0;
}
