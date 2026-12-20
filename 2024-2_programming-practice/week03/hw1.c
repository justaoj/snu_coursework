#include <stdio.h>

int main(void) {
    char input;
    scanf(" %c", &input);
    if (input >= 'a' && input <= 'z') {
        printf("%c\n", 'z' - (input - 'a'));
    }
    else if (input >= 'A' && input <= 'Z') {
        printf("%c\n", 'Z' - (input - 'A'));
    }
    else {
        return 0;
    }

    return 0;
}
