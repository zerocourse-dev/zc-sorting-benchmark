# Sorting Algorithm Benchmark Suite

A ZeroCourse project for Course 3.2: Sorting and Searching (Week 4-6).

## What You'll Build

Implement 7 sorting algorithms in Ruby with a uniform interface. Benchmark all of them on random, sorted, reverse-sorted, and nearly-sorted arrays. Generate a markdown comparison table with timing data.

| Method | Description |
|--------|-------------|
| `bubble_sort(array)` | Compare adjacent elements, swap if out of order |
| `selection_sort(array)` | Find minimum, swap to front, repeat |
| `insertion_sort(array)` | Build sorted portion left-to-right |
| `merge_sort(array)` | Split in half, sort halves, merge |
| `quick_sort(array)` | Median-of-three pivot, partition, recurse |
| `heap_sort(array)` | Build max-heap, extract max repeatedly |
| `radix_sort(array)` | LSD base-10, non-negative integers only |
| `generate_test_arrays(size, seed:)` | Create random, sorted, reversed, nearly-sorted arrays |
| `benchmark_all(size, seed:)` | Time all algorithms on all array types |
| `generate_report(results)` | Markdown comparison table from benchmark results |

## Getting Started

1. Install dependencies:
   ```bash
   bundle install
   ```

2. Run the tests (they will all fail initially):
   ```bash
   bundle exec rspec
   ```

3. Open `lib/sorting_benchmark.rb` and implement each method.

4. Run the tests again to check your progress.

## Tips

- All sorting methods return a **new** sorted array — don't modify the original.
- Start with the simple O(n^2) sorts (bubble, selection, insertion), then tackle merge and quick.
- For `heap_sort`, build a max-heap in-place, then repeatedly extract the max.
- `radix_sort` processes digits from least significant to most significant (LSD).
- `generate_test_arrays` should use `Random.new(seed)` for deterministic output.
- `benchmark_all` uses `Benchmark.realtime { ... }` to measure each algorithm.

## Running Tests

```bash
bundle exec rspec                        # Run all tests
bundle exec rspec --format doc           # Verbose output
bundle exec rspec spec/ -e "merge_sort"  # Run only specific tests
```
