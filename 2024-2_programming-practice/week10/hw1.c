#include <stdio.h>
#define SWAP(a, b) ((a) ^= (b), (b) ^= (a), (a) ^= (b))
int main() {
    int x, y;
    scanf("%d %d", &x, &y);
    SWAP(x, y);
    printf("%d %d\n", x, y);
    return 0;
}
