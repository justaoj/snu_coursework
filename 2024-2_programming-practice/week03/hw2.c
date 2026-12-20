#include <stdio.h>
#include <math.h>

int main(void) {
    int H, M;
    scanf("%d %d", &H, &M);
    double Hour = (H%12)*30 + (0.5*M);
    double Minute = M* 6;
    double Angle = fabs(Hour - Minute);
    
    if (0 <= H && H <= 23 && 0 <= M && M <= 59) {
        if (Angle >180) {
            Angle = 360 - Angle;
        }
        printf("%.2f\n", Angle);
    }
    return 0;
}

