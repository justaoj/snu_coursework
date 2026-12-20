#include <stdio.h>
#include <stdlib.h>
#include <ctype.h>

#define SIZE 15

char board[SIZE][SIZE];
int player = 1;
char undoBoard[SIZE][SIZE];
int undoAvailable = 0;

void clearScreen() {
#ifdef _WIN32
    system("cls");
#else
    system("clear");
#endif
}

void initBoard() {
    for (int i = 0; i < SIZE; i++) {
        for (int j = 0; j < SIZE; j++) {
            board[i][j] = '.';
        }
    }
    undoAvailable = 0;
}

void saveUndo() {
    for (int i = 0; i < SIZE; i++) {
        for (int j = 0; j < SIZE; j++) {
            undoBoard[i][j] = board[i][j];
        }
    }
    undoAvailable = 1;
}

void undoMove() {
    if (undoAvailable) {
        for (int i = 0; i < SIZE; i++) {
            for (int j = 0; j < SIZE; j++) {
                board[i][j] = undoBoard[i][j];
            }
        }
        undoAvailable = 0;
        player = (player == 1) ? 2 : 1;
    } else {
        printf("No move to undo.\n");
    }
}

void printBoard() {
    printf("   ");
    for (int i = 0; i < SIZE; i++) {
        printf("%c ", 'A' + i);
    }
    printf("\n");

    for (int i = 0; i < SIZE; i++) {
        printf("%2d ", i + 1);
        for (int j = 0; j < SIZE; j++) {
            printf("%c ", board[i][j]);
        }
        printf("\n");
    }
}

int convertInput(char col, int row, int *x, int *y) {
    if (col < 'A' || col > 'O' || row < 1 || row > SIZE) {
        return 0;
    }
    *x = row - 1;
    *y = col - 'A';
    return 1;
}

int checkWin(int x, int y) {
    char stone = board[x][y];
    int dx[] = {1, 0, 1, 1};
    int dy[] = {0, 1, 1, -1};
    int overline = 0;

    for (int dir = 0; dir < 4; dir++) {
        int count = 1;

        for (int step = 1; step < SIZE; step++) {
            int nx = x + step * dx[dir];
            int ny = y + step * dy[dir];
            if (nx >= 0 && nx < SIZE && ny >= 0 && ny < SIZE && board[nx][ny] == stone) {
                count++;
            } else {
                break;
            }
        }

        for (int step = 1; step < SIZE; step++) {
            int nx = x - step * dx[dir];
            int ny = y - step * dy[dir];
            if (nx >= 0 && nx < SIZE && ny >= 0 && ny < SIZE && board[nx][ny] == stone) {
                count++;
            } else {
                break;
            }
        }

        if (count == 5) {
            return 1;
        } else if (count > 5) {
            overline = 1;
        }
    }

    return overline ? 2 : 0;
}

#define WIN 11
#define MID 5

/* Reads the cells around (x, y) along one direction into line[0..10].
   0 = empty, 1 = stone of the given colour, 2 = opponent stone or off board. */
void readLine(int x, int y, int dir, char stone, int line[WIN]) {
    int dx[] = {1, 0, 1, 1};
    int dy[] = {0, 1, 1, -1};

    for (int k = 0; k < WIN; k++) {
        int nx = x + (k - MID) * dx[dir];
        int ny = y + (k - MID) * dy[dir];
        if (nx < 0 || nx >= SIZE || ny < 0 || ny >= SIZE) {
            line[k] = 2;
        } else if (board[nx][ny] == stone) {
            line[k] = 1;
        } else if (board[nx][ny] == '.') {
            line[k] = 0;
        } else {
            line[k] = 2;
        }
    }
}

int runLength(int line[WIN]) {
    int lo = MID, hi = MID;
    while (lo > 0 && line[lo - 1] == 1) {
        lo--;
    }
    while (hi < WIN - 1 && line[hi + 1] == 1) {
        hi++;
    }
    return hi - lo + 1;
}

/* Number of distinct fours on the line that contain the centre stone: sets of
   four stones that become exactly five when one empty cell is filled. */
int countFours(int line[WIN]) {
    int seen[8];
    int n = 0;

    for (int s = 1; s <= MID; s++) {
        int stones = 0, empties = 0, mask = 0;
        for (int k = s; k < s + 5; k++) {
            if (line[k] == 1) {
                stones++;
                mask |= 1 << k;
            } else if (line[k] == 0) {
                empties++;
            }
        }
        if (stones != 4 || empties != 1) {
            continue;
        }
        if (line[s - 1] == 1 || line[s + 5] == 1) {
            continue;
        }

        int duplicate = 0;
        for (int i = 0; i < n; i++) {
            if (seen[i] == mask) {
                duplicate = 1;
            }
        }
        if (!duplicate) {
            seen[n++] = mask;
        }
    }

    return n;
}

/* True if filling some empty cell turns the centre stone's line into a
   straight four (four in a row with both ends empty and no extra stone behind
   either end). */
int hasOpenThree(int line[WIN]) {
    for (int e = 1; e < WIN - 1; e++) {
        if (line[e] != 0) {
            continue;
        }
        line[e] = 1;
        for (int a = 2; a <= MID; a++) {
            if (a + 5 >= WIN || a + 3 < MID) {
                continue;
            }
            if (line[a] == 1 && line[a + 1] == 1 && line[a + 2] == 1 && line[a + 3] == 1
                && line[a - 1] == 0 && line[a + 4] == 0
                && line[a - 2] != 1 && line[a + 5] != 1) {
                line[e] = 0;
                return 1;
            }
        }
        line[e] = 0;
    }
    return 0;
}

int isForbiddenMove(int x, int y) {
    char stone = (player == 1) ? 'O' : 'X';
    int lines[4][WIN];
    int overline = 0, fours = 0, threes = 0;

    board[x][y] = stone;

    for (int dir = 0; dir < 4; dir++) {
        readLine(x, y, dir, stone, lines[dir]);
        int run = runLength(lines[dir]);

        if (run == 5) {
            board[x][y] = '.';
            return 0;
        }
        if (run > 5) {
            overline = 1;
        }
    }

    board[x][y] = '.';

    if (overline) {
        return 1;
    }

    for (int dir = 0; dir < 4; dir++) {
        int f = countFours(lines[dir]);
        fours += f;
        if (f == 0 && hasOpenThree(lines[dir])) {
            threes++;
        }
    }

    return fours >= 2 || threes >= 2;
}

void playGame() {
    char col;
    int row, x, y;

    while (1) {
        clearScreen();
        printBoard();
        printf("Player %d's turn (enter column and row, e.g., A13 or type R to reset, U to undo, Q to resign): ", player);

        if (scanf(" %c", &col) != 1) {
            break;
        }
        col = toupper(col);

        if (col == 'R') {
            initBoard();
            player = 1;
            continue;
        } else if (col == 'U') {
            undoMove();
            continue;
        } else if (col == 'Q') {
            printf("Player %d resigns. Player %d wins!\n", player, (player == 1) ? 2 : 1);
            break;
        }

        if (scanf("%d", &row) != 1) {
            int ch;
            while ((ch = getchar()) != '\n' && ch != EOF);
            printf("Invalid move. Try again.\n");
            continue;
        }

        if (!convertInput(col, row, &x, &y) || board[x][y] != '.') {
            printf("Invalid move. Try again.\n");
            continue;
        }

        if (player == 1 && isForbiddenMove(x, y)) {
            printf("Forbidden move for Player 1. Try again.\n");
            continue;
        }

        saveUndo();
        board[x][y] = (player == 1) ? 'O' : 'X';

        int winStatus = checkWin(x, y);
        if (winStatus == 1) {
            clearScreen();
            printBoard();
            printf("Player %d wins!", player);
            break;
        } else if (winStatus == 2) {
            printf("Invalid move. More than 5 stones in a row. Try again.");
            board[x][y] = '.';
            continue;
        }

        player = (player == 1) ? 2 : 1;
    }
}

int main() {
    initBoard();
    playGame();
    return 0;
}
