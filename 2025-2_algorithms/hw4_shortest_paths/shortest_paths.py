import heapq
from collections import defaultdict
import time
import random
import sys

INF = float('inf')

def dijkstra(graph_adj, source, n):
    distances = {i: INF for i in range(1, n + 1)}
    distances[source] = 0
    pq = [(0, source)]
    while pq:
        current_dist, u = heapq.heappop(pq)
        if current_dist > distances[u]:
            continue
        for v, weight in graph_adj[u]:
            new_dist = current_dist + weight
            if new_dist < distances[v]:
                distances[v] = new_dist
                heapq.heappush(pq, (new_dist, v))
    return distances

def bellman_ford(edges, source, n):
    distances = {i: INF for i in range(1, n + 1)}
    distances[source] = 0
    for _ in range(n - 1):
        for u, v, w in edges:
            if distances[u] != INF and distances[u] + w < distances[v]:
                distances[v] = distances[u] + w
    for u, v, w in edges:
        if distances[u] != INF and distances[u] + w < distances[v]:
            return (True, None)
    return (False, distances)

def read_input(filename="input.txt"):
    edges = []
    graph_adj = defaultdict(list)
    with open(filename, 'r') as f:
        n, m = map(int, f.readline().split())
        for _ in range(m):
            u, v, w = map(int, f.readline().split())
            edges.append((u, v, w))
            graph_adj[u].append((v, w))
        source = int(f.readline().split(":")[1].strip())
    return n, m, edges, graph_adj, source

def write_output(filename, distances, n, has_neg_cycle=False):
    with open(filename, 'w') as f:
        if has_neg_cycle:
            f.write("Negative cycle detected\n")
        else:
            for i in range(1, n + 1):
                dist = distances.get(i, INF)
                if dist == INF:
                    f.write(f"Node {i}: INF\n")
                else:
                    dist_val = int(dist) if dist == int(dist) else dist
                    f.write(f"Node {i}: {dist_val}\n")

def generate_graph(n, m):
    edges = []
    graph_adj = defaultdict(list)
    m = min(m, n * (n - 1))
    edge_set = set()
    while len(edges) < m:
        u = random.randint(1, n)
        v = random.randint(1, n)
        if u == v or (u, v) in edge_set:
            continue
        w = random.randint(1, 100)
        edges.append((u, v, w))
        graph_adj[u].append((v, w))
        edge_set.add((u, v))
    source = 1
    return edges, graph_adj, source

def run_tests():
    test_sizes = [
        (100, 500),
        (500, 2500),
        (1000, 5000)
    ]
    print("Running performance tests (Positive Weights)...")
    for n, m in test_sizes:
        print(f"\n--- Testing graph with n={n}, m={m} ---")
        edges, graph_adj, source = generate_graph(n, m)
        try:
            start_time = time.time()
            dijkstra(graph_adj, source, n)
            end_time = time.time()
            print(f"Dijkstra    : {end_time - start_time:.6f} seconds")
        except Exception as e:
            print(f"Dijkstra    : FAILED ({e})")
        try:
            start_time = time.time()
            bellman_ford(edges, source, n)
            end_time = time.time()
            print(f"Bellman-Ford: {end_time - start_time:.6f} seconds")
        except Exception as e:
            print(f"Bellman-Ford: FAILED ({e})")

if __name__ == "__main__":
    run_tests()
    try:
        n, m, edges, graph_adj, source = read_input("input.txt")
        has_neg_cycle, bf_distances = bellman_ford(edges, source, n)
        write_output("bellman-ford_output.txt", bf_distances, n, has_neg_cycle)
        if has_neg_cycle:
            write_output("dijkstra.output.txt", None, n, has_neg_cycle=True)
        else:
            dijkstra_distances = dijkstra(graph_adj, source, n)
            write_output("dijkstra.output.txt", dijkstra_distances, n)
    except FileNotFoundError:
        print("Error: 'input.txt' not found.")
    except Exception as e:
        print(f"An error occurred: {e}")