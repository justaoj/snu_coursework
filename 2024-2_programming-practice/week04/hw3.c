#include <stdio.h>
#include <stdlib.h>

int main(void) {
    int year, month, day;
    const char *months[] = {
        "January", "February", "March", "April", "May", "June",
        "July", "August", "September", "October", "November", "December"
    };
    
    scanf("%d/%d/%d", &year, &month, &day);
    if (year >= 2000 && year <= 2099) {
        if (month >= 1 && month <= 12) {
            if (day >= 1 && day <= 31) {
                printf("%s %d%s %d\n", months[month - 1], day, (day % 10 == 1 && day != 11) ? "st," : (day % 10 == 2 && day != 12) ? "nd," : (day % 10 == 3 && day != 13) ? "rd," : "th,", year);
            }
        }
    }

    return 0;
}
