#include<stdio.h>

int main(void) {
    int time_sec;
    scanf("%d", &time_sec);
    if (time_sec >100000 && time_sec < 10000000){
        printf("%d %d %d %d", time_sec/86400, (time_sec %86400)/3600, ((time_sec %86400)%3600)/60,((time_sec %86400)%3600)%60 );
    } else{
        printf("Error");
    }
        return 0;
}
