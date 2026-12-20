import time
import random
import sys

sys.setrecursionlimit(2000)


# Part 1. Binary Tree Implementation

class BSTNode:
    def __init__(self, val):
        self.val = val
        self.l_child = None
        self.r_child = None

class BinarySearchTree:
    def __init__(self):
        self.root = None

    def add(self, val):
        self.root = self._recursive_add(self.root, val)

    def _recursive_add(self, node, val):
        if node is None:
            return BSTNode(val)
        if val < node.val:
            node.l_child = self._recursive_add(node.l_child, val)
        elif val > node.val:
            node.r_child = self._recursive_add(node.r_child, val)
        return node

    def find(self, val):
        return self._recursive_find(self.root, val)

    def _recursive_find(self, node, val):
        if node is None:
            return False
        if node.val == val:
            return True
        return (self._recursive_find(node.l_child, val) if val < node.val
                else self._recursive_find(node.r_child, val))

    def remove(self, val):
        self.root = self._recursive_remove(self.root, val)

    def _recursive_remove(self, node, val):
        if node is None:
            return None

        if val < node.val:
            node.l_child = self._recursive_remove(node.l_child, val)
            return node
        elif val > node.val:
            node.r_child = self._recursive_remove(node.r_child, val)
            return node
        else:
            if not node.l_child:
                return node.r_child
            if not node.r_child:
                return node.l_child

            pred = self._find_predecessor(node.l_child)
            node.val = pred
            node.l_child = self._recursive_remove(node.l_child, pred)
            return node

    def _find_predecessor(self, node):
        while node.r_child:
            node = node.r_child
        return node.val

    def traverse_inorder(self):
        result = []
        self._inorder_collect(self.root, result)
        return result

    def _inorder_collect(self, node, acc):
        if not node:
            return
        self._inorder_collect(node.l_child, acc)
        acc.append(node.val)
        self._inorder_collect(node.r_child, acc)

    def traverse_preorder(self):
        result = []
        self._preorder_collect(self.root, result)
        return result

    def _preorder_collect(self, node, acc):
        if not node:
            return
        acc.append(node.val)
        self._preorder_collect(node.l_child, acc)
        self._preorder_collect(node.r_child, acc)

    def traverse_postorder(self):
        result = []
        self._postorder_collect(self.root, result)
        return result

    def _postorder_collect(self, node, acc):
        if not node:
            return
        self._postorder_collect(node.l_child, acc)
        self._postorder_collect(node.r_child, acc)
        acc.append(node.val)


# 2. Hash Table Implementation

class ChainedHashTable:
    def __init__(self, capacity=10):
        self.capacity = capacity
        self.buckets = [[] for _ in range(capacity)]

    def _compute_hash(self, key):
        return key % self.capacity

    def put(self, key):
        idx = self._compute_hash(key)
        if key not in self.buckets[idx]:
            self.buckets[idx].append(key)

    def get(self, key):
        idx = self._compute_hash(key)
        return key in self.buckets[idx]

    def remove(self, key):
        idx = self._compute_hash(key)
        if key in self.buckets[idx]:
            self.buckets[idx].remove(key)
            return True
        return False

# FILE IO
def execute_bst_pipeline(data_path, ops_path, results_path):
    tree = BinarySearchTree()

    with open(data_path, 'r') as f:
        for line in f:
            tree.add(int(line.strip()))

    with open(results_path, 'w') as output:
        output.write(f"In-order: {', '.join(map(str, tree.traverse_inorder()))}\n")
        output.write(f"Pre-order: {', '.join(map(str, tree.traverse_preorder()))}\n")
        output.write(f"Post-order: {', '.join(map(str, tree.traverse_postorder()))}\n")

        with open(ops_path, 'r') as ops:
            for instruction in ops:
                cmd_parts = instruction.strip().split()
                action = cmd_parts[0].lower()
                num = int(cmd_parts[1])

                if action == "search":
                    found_flag = tree.find(num)
                    output.write(f"Search {num}: {'Found' if found_flag else 'Not Found'}\n")
                elif action == "insert":
                    tree.add(num)
                elif action == "delete":
                    existed = tree.find(num)
                    tree.remove(num)
                    output.write(f"Delete {num}: {'Deleted' if existed else 'Not Found'}\n")

def execute_hashtable_pipeline(data_path, ops_path, results_path):
    ht = ChainedHashTable(capacity=100)

    with open(data_path, 'r') as f:
        for line in f:
            ht.put(int(line.strip()))
    with open(results_path, 'w') as output:
        with open(ops_path, 'r') as ops:
            for instruction in ops:
                cmd_parts = instruction.strip().split()
                action = cmd_parts[0].lower()
                num = int(cmd_parts[1])

                if action == "search":
                    exists = ht.get(num)
                    output.write(f"Search {num}: {'Found' if exists else 'Not Found'}\n")
                elif action == "insert":
                    ht.put(num)
                elif action == "delete":
                    was_deleted = ht.remove(num)
                    output.write(f"Delete {num}: {'Deleted' if was_deleted else 'Not Found'}\n")

# Performance Benchmark

def benchmark_structures(random_src, sorted_src, dup_src, report_dest):
    test_cases = [
        ("Random", random_src),
        ("Sorted", sorted_src),
        ("Duplicates", dup_src)
    ]
    with open(report_dest, 'w') as report:
        for test_name, source in test_cases:
            dataset = _load_dataset(source)
            report.write(f"\n--- {test_name} Dataset Analysis ---\n")

            bst_metrics = _measure_bst(dataset)
            report.write(f"BST Insert Time: {bst_metrics['insert']:.6f}s\n")
            report.write(f"BST Search Time: {bst_metrics['search']:.6f}s\n")

            ht_metrics = _measure_hashtable(dataset)
            report.write(f"Hash Table Insert Time: {ht_metrics['insert']:.6f}s\n")
            report.write(f"Hash Table Search Time: {ht_metrics['search']:.6f}s\n")

def _load_dataset(filepath):
    with open(filepath, 'r') as f:
        return [int(line.strip()) for line in f]

def _measure_bst(data):
    tree = BinarySearchTree()

    t0 = time.time()
    for value in data:
        tree.add(value)
    insert_time = time.time() - t0

    t0 = time.time()
    for value in data:
        tree.find(value)
    search_time = time.time() - t0
    return {'insert': insert_time, 'search': search_time}

def _measure_hashtable(data):
    ht = ChainedHashTable(capacity=max(100, len(data) // 2))
    t0 = time.time()
    for value in data:
        ht.put(value)
    insert_time = time.time() - t0

    t0 = time.time()
    for value in data:
        ht.get(value)
    search_time = time.time() - t0
    return {'insert': insert_time, 'search': search_time}

# Data Generation
def main():
    # sample inputs, written only if missing
    _create_file('input_bst.txt', "50\n30\n70\n20\n40\n60\n80\n")
    _create_file('op_bst.txt', "Search 40\nInsert 101\nSearch 90\nDelete 20\n")
    _create_file('input_hash.txt', "15\n23\n8\n42\n4\n16\n")
    _create_file('op_hash.txt', "Search 23\nInsert 101\nSearch 99\nDelete 15\n")

    with open('input_random.txt', 'w') as f:
        for _ in range(1000):
            f.write(f"{random.randint(1, 10000)}\n")
    with open('input_sorted.txt', 'w') as f:
        for i in range(1, 1001):
            f.write(f"{i}\n")
    with open('input_duplicates.txt', 'w') as f:
        for _ in range(1000):
            f.write(f"{random.randint(1, 10)}\n")

    execute_bst_pipeline('input_bst.txt', 'op_bst.txt', 'output_bst.txt')
    execute_hashtable_pipeline('input_hash.txt', 'op_hash.txt', 'output_hash.txt')
    benchmark_structures('input_random.txt', 'input_sorted.txt',
                         'input_duplicates.txt', 'performance_summary.txt')

def _create_file(name, content):
    import os
    if os.path.exists(name):
        return
    with open(name, 'w') as f:
        f.write(content)

if __name__ == '__main__':
    main()