#include<stdio.h>

int main(void) {
    int speed, hours, minutes, seconds;
    double distance; 
    scanf ("%d %lf", &speed, &distance);
    if (speed>1 && speed <30 && distance>1 && distance<100){
        int total = (int)(distance * 3600.0 / speed + 0.5);
        hours = total / 3600;
        minutes = total % 3600 / 60;
        seconds = total % 60;
        printf("%d %d %d\n", hours, minutes, seconds);
    }else {
        printf("Error");
    }
    return 0;
}
