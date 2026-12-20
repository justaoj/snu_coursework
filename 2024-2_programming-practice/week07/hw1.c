#include <stdio.h>
#include <stdlib.h>

#define MAX 256
int evaluate(char *line);

int main() {
    char line[MAX] = "";
    scanf("%255s", line);
    printf("%d\n", evaluate(line));
    return 0;
}

int evaluate(char *line) {
    int result = 0, term = 0, operand = 0;
    char addop = '+', mulop = 0;

    for (int i = 0; line[i]; i++) {
        if (line[i] >= '0' && line[i] <= '9') operand = operand * 10 + (line[i] - '0');
        if (line[i] < '0' || line[i] > '9' || line[i + 1] == '\0') {
            if (mulop == 0) term = operand;
            else if (mulop == '*') term *= operand;
            else {
                if (operand == 0) {
                    printf("Error: division by zero\n");
                    exit(1);
                }
                term /= operand;
            }
            operand = 0;

            char op = line[i];
            if (op == '*' || op == '/') {
                mulop = op;
            } else {
                result += (addop == '+') ? term : -term;
                addop = op;
                mulop = 0;
            }
        }
    }
    return result;
}
