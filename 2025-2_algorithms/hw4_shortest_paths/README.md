Code has three main assets and protocols when it comes to graph algorithms, input/output, and testing.

1. Performance Test Mode --> The code includes a performance test. Tests on graphs of different sizes (n=100, 500, 1000) run automatically.
2. Input and Output TXT --> The normal mode uses input.txt. This file requires two integers, n and m, on the first row. The next m rows must have the edges (u, v, w). The last row must be the Source: node. The code will compute and write results to two separate files: dijkstra.output.txt & bellman-ford_output.txt.
3. There are two algorithms --> Code implements Dijkstra's Algorithm and the Bellman-Ford Algorithm. They will each write their answer to their own output file. The output will correctly show "INF" if a node is unreachable or "Negative cycle detected" if Bellman-Ford finds one.
