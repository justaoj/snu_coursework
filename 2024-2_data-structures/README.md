# Data Structures (자료구조)

Seoul National University, Fall 2024.

Data structures in Java: linked lists, stacks, sorting algorithms, balanced search trees, hashing, and graphs with shortest paths.

## Contents

- [`hw1_biginteger`](hw1_biginteger/): arbitrary-precision integer arithmetic (add, subtract, multiply) on digit arrays
- [`hw2_movie_db`](hw2_movie_db/): a movie database by genre built on my own generic linked list and iterator.
- [`hw3_calculator`](hw3_calculator/): infix expression calculator using stacks, with postfix conversion and error checking.
- [`hw4_sorting`](hw4_sorting/): bubble, insertion, heap, merge, quick and radix sort, an automatic sort chooser, and a report comparing running times.
- [`hw5_string_matching`](hw5_string_matching/): substring search using a hash table of AVL trees indexed by k-length substrings.
- [`hw6_subway`](hw6_subway/): shortest subway routes with Dijkstra's algorithm, including transfer times between lines.

## Running

Each folder is self-contained and reads from standard input:

```
cd hw1_biginteger
javac BigInteger.java
java BigInteger
```

HW2 runs as `java MovieDatabaseConsole`, HW5 and HW6 take a data file (`< file` command and `java Subway map.txt`).
