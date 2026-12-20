import time
import random
import sys

# Cite 쉽게 배우는 알고리즘 by 문병로, https://www.daleseo.com/ for external resources.

# ---- Sorting Algorithms ----
def insertion_sort(array):
    for i in range(1, len(array)):
        key = array[i]
        j = i - 1
        while j >= 0 and key < array[j]:
            array[j + 1] = array[j]
            j -= 1
        array[j + 1] = key
    return array

def merge_sort(array):
    if len(array) <= 1:
        return array
    mid = len(array) // 2
    l_arr = merge_sort(array[:mid])
    r_arr = merge_sort(array[mid:])
    merged_array = []
    l = r = 0
    while l < len(l_arr) and r < len(r_arr):
        if l_arr[l] <= r_arr[r]:
            merged_array.append(l_arr[l])
            l += 1
        else:
            merged_array.append(r_arr[r])
            r += 1
    merged_array += l_arr[l:]
    merged_array += r_arr[r:]
    return merged_array

def quick_sort(array):
    if len(array) <= 1:
        return array
    pivot = array[len(array) // 2]
    l_array = [num for num in array if num < pivot]
    e_array = [num for num in array if num == pivot]
    r_array = [num for num in array if num > pivot]
    return quick_sort(l_array) + e_array + quick_sort(r_array)


def dual_pivot_quick_sort(array):
    if len(array) <= 1:
        return array
    p_idx = random.sample(range(len(array)), 2)

    remaining_elements = list(array)
    v2 = remaining_elements.pop(max(p_idx))
    v1 = remaining_elements.pop(min(p_idx))

    p1, p2 = sorted((v1, v2))
    l, e, r = [], [], []
    # values equal to a pivot are counted, not recursed on
    p1_count, p2_count = 1, 1

    for x in remaining_elements:
        if x < p1:
            l.append(x)
        elif x > p2:
            r.append(x)
        elif x == p1:
            p1_count += 1
        elif x == p2:
            p2_count += 1
        else:
            e.append(x)
    return (dual_pivot_quick_sort(l) + [p1] * p1_count + dual_pivot_quick_sort(e)
            + [p2] * p2_count + dual_pivot_quick_sort(r))

# ---- Generating random arrays of different sorted levels ----
def random_array(n):
    return [random.randint(0, n * 10) for _ in range(n)]
def sorted_array(n):
    return list(range(n))
def reversed_array(n):
    return list(range(n, 0, -1))
def nearly_sorted_array(n):
    arr = list(range(n))
    unsorted = max(1, int(n * 0.10))
    for _ in range(unsorted):
        i1 = random.randint(0, n - 1)
        i2 = random.randint(0, n - 1)
        arr[i1], arr[i2] = arr[i2], arr[i1]
    return arr

# ---- Input.txt file read ----
def process_file():
    with open('input.txt', 'r') as f:
        n = int(f.readline())
        arr = [int(x) for x in f.readline().split()]
        if n != len(arr):
            print(f"Input Error: The first line indicates {n} elements, but {len(arr)} were found.")
            exit()

    # --- Performance/Time Measurement calls ---
        #Insertion Sort Time
        arr_copy1 = arr.copy()
        start_time = time.perf_counter()
        sorted_result = insertion_sort(arr_copy1)
        insertion_time = time.perf_counter() - start_time

        #Merge Sort Time
        arr_copy2 = arr.copy()
        start_time = time.perf_counter()
        merge_sort(arr_copy2)
        merge_time = time.perf_counter() - start_time

        #Quick Sort Time
        arr_copy3 = arr.copy()
        start_time = time.perf_counter()
        quick_sort(arr_copy3)
        quick_time = time.perf_counter() - start_time

        # Dual Pivot Quick Sort Time
        arr_copy4 = arr.copy()
        start_time = time.perf_counter()
        dual_pivot_quick_sort(arr_copy4)
        dual_time = time.perf_counter() - start_time

    # ---- Output.txt write ----
    with open('output.txt', 'w') as f:
        f.write(" ".join(map(str, sorted_result)) + '\n')
        f.write(f"Insertion Sort Time: {insertion_time:.6f} sec\n")
        f.write(f"Merge Sort Time: {merge_time:.6f} sec\n")
        f.write(f"Quick Sort Time: {quick_time:.6f} sec\n")
        f.write(f"Dual-Pivot Quick Sort Time: {dual_time:.6f} sec\n")

# ---- Testing with different lengths of random arrays ----
def performance_comparison():
    sizes = [1000, 10000, 100000]
    algorithms = {
        "Insertion Sort": insertion_sort,
        "Merge Sort": merge_sort,
        "Quick Sort": quick_sort,
        "Dual-Pivot Quick Sort": dual_pivot_quick_sort
    }
    input_generators = {
        "Random Array": random_array,
        "Sorted Array": sorted_array,
        "Reversed Array": reversed_array,
        "Nearly Sorted Array": nearly_sorted_array
    }
    for gen_name, generator in input_generators.items():
        print(f"\n--- Testing on {gen_name} ---")
        for size in sizes:
            original_array = generator(size)
            print(f"\nArray Size: n = {size}")
            for algo_name, sort_function in algorithms.items():
                array_to_sort = original_array.copy()
                start_time = time.perf_counter()
                sort_function(array_to_sort)
                duration = time.perf_counter() - start_time
                print(f"  {algo_name}: {duration:.6f} seconds")

if __name__ == "__main__":
    process_file()
    performance_comparison()
