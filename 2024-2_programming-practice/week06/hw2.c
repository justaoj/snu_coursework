#include <stdio.h>

void hanoi(int n, char s, char t, char a) {
    if (n > 0) {
        hanoi(n - 1, s, a, t);
        printf("%d %c %c\n", n, s, t);
        hanoi(n - 1, a, t, s);
    }
}

int main() {
    int n;
    scanf("%d", &n);
    hanoi(n, 'A', 'C', 'B');
}
