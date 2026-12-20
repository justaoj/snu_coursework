# Algorithms (알고리즘)

Seoul National University, Fall 2025.

Design and analysis of algorithms. Each homework had a written part and a programming part; this folder holds the programming parts, in Python, each with a short report comparing running times.

## Contents

- [`hw1_integer_multiplication`](hw1_integer_multiplication/): grade-school multiplication, Karatsuba and Toom-Cook (Toom-3) on digit strings, with a timing comparison from 1 to 2048 digits
- [`hw2_sorting`](hw2_sorting/): insertion, merge, quick and dual-pivot quick sort, timed on random, sorted, reversed and nearly sorted arrays of 10³ to 10⁵ elements
- [`hw3_bst_hash_table`](hw3_bst_hash_table/): a binary search tree (insert, delete, search, three traversals) and a chained hash table, benchmarked on random, sorted and duplicate-heavy inputs
- [`hw4_shortest_paths`](hw4_shortest_paths/): Dijkstra with a binary heap and Bellman-Ford with negative-cycle detection, timed on random graphs up to 1000 vertices

## Running

Each folder reads its `input*.txt` and writes its `output*.txt`:

```
cd hw1_integer_multiplication
python3 multiplication.py
```
