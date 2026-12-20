Definitions:


Line: the 11 cells centred on the placed stone in one of the 4 axes (horizontal, vertical, two diagonals). A white stone or the board edge blocks the line.
Five: exactly five black stones in a row.
Overline: six or more black stones in a row.
Four: four black stones on one line, including the placed stone, that become exactly a five when one empty cell on that line is filled.
Straight four: four in a row with both ends empty, so it can become a five on either side.
Open three: three black stones on one line that become a straight four when one empty cell is filled.


Steps to check invalid moves (Player 1 / black only):


1. If the move makes a five in any axis, it is a valid move (a five wins even if another axis would be forbidden).
2. If the move makes an overline, it is an invalid move.
3. Count the fours made by the move over all axes (two separate fours on the same line, such as O.OOO.O, count as two). If there are 2 or more, it is an invalid move (4-4).
4. Count the axes in which the move makes an open three. If there are 2 or more, it is an invalid move (3-3).
5. Otherwise the move is valid. A 4-3 is allowed.

Player 2 (white) has no forbidden moves except that a move making more than 5 white stones in a row is rejected.


Additional Functions:
1. Reset Function
2. Undo Function
3. GG to resign function
