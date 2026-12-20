#include<stdio.h>

int main(void) {
    double t;
    const double g = 9.8;
    scanf("%lf", &t);
    if (t>= 0 && t<= 100){
        double height = 0.5*g*t*t;
        printf("%f\n", height);
    } else {
        printf("Error");
    }
    return 0;
}
