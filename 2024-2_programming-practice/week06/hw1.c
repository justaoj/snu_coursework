#include <stdio.h>
#include <ctype.h>

void gwaje1(char *s,  int *wc,  int *ls) {
    *wc = *ls = 0;
    int in_word = 0;
    for (int i = 0; s[i]; i++) {
        if (!isspace(s[i])) {
            (*ls)++;
            if (!in_word) (*wc)++,  in_word = 1;
        } else {
            in_word = 0;
        }
    }
}

int main() {
    char s[101] = "";
    fgets(s,  sizeof(s),  stdin);
    int wc = 0,  ls = 0;
    gwaje1(s,  &wc,  &ls);
    printf("%d %d\n",  wc,  ls);
}