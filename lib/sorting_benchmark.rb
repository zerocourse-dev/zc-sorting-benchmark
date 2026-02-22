# frozen_string_literal: true

require "benchmark"

# Sorting Algorithm Benchmark Suite
#
# Implement 7 sorting algorithms with a uniform interface,
# then benchmark them on various array types and generate a
# markdown comparison table.
#
# Hint: Start with the simple sorts (bubble, selection, insertion),
# then divide-and-conquer (merge, quick), then heap, then radix.
# Save benchmark_all and generate_report for last.

class SortingBenchmark
  ALGORITHMS = %i[
    bubble_sort
    selection_sort
    insertion_sort
    merge_sort
    quick_sort
    heap_sort
    radix_sort
  ].freeze

  # Sort using bubble sort (compare adjacent, swap if out of order, repeat).
  #
  # @param array [Array<Integer>] the array to sort
  # @return [Array<Integer>] a new sorted array
  #
  # Example:
  #   bubble_sort([3, 1, 2])  # => [1, 2, 3]
  def bubble_sort(array)
    raise NotImplementedError, "Implement bubble_sort"
  end

  # Sort using selection sort (find min, swap to front, repeat).
  #
  # @param array [Array<Integer>]
  # @return [Array<Integer>] a new sorted array
  def selection_sort(array)
    raise NotImplementedError, "Implement selection_sort"
  end

  # Sort using insertion sort (build sorted portion left-to-right).
  #
  # @param array [Array<Integer>]
  # @return [Array<Integer>] a new sorted array
  def insertion_sort(array)
    raise NotImplementedError, "Implement insertion_sort"
  end

  # Sort using merge sort (split in half, sort each half, merge).
  #
  # @param array [Array<Integer>]
  # @return [Array<Integer>] a new sorted array
  def merge_sort(array)
    raise NotImplementedError, "Implement merge_sort"
  end

  # Sort using quicksort (pick pivot, partition, recurse).
  # Use median-of-three pivot selection.
  #
  # @param array [Array<Integer>]
  # @return [Array<Integer>] a new sorted array
  def quick_sort(array)
    raise NotImplementedError, "Implement quick_sort"
  end

  # Sort using heap sort (build max-heap, extract max repeatedly).
  #
  # @param array [Array<Integer>]
  # @return [Array<Integer>] a new sorted array
  def heap_sort(array)
    raise NotImplementedError, "Implement heap_sort"
  end

  # Sort using radix sort (LSD, base 10).
  # Handles non-negative integers only.
  #
  # @param array [Array<Integer>]
  # @return [Array<Integer>] a new sorted array
  # @raise [ArgumentError] if array contains negative numbers
  def radix_sort(array)
    raise NotImplementedError, "Implement radix_sort"
  end

  # Generate test arrays of a given size.
  #
  # @param size [Integer] number of elements
  # @param seed [Integer] random seed for reproducibility
  # @return [Hash] { random:, sorted:, reversed:, nearly_sorted: }
  def generate_test_arrays(size, seed: 42)
    raise NotImplementedError, "Implement generate_test_arrays"
  end

  # Benchmark all algorithms on all array types for a given size.
  #
  # @param size [Integer] array size
  # @param seed [Integer] random seed
  # @return [Hash] { algorithm_name => { array_type => time_in_seconds } }
  #
  # Example return:
  #   { bubble_sort: { random: 0.05, sorted: 0.01, reversed: 0.08, nearly_sorted: 0.02 } }
  def benchmark_all(size, seed: 42)
    raise NotImplementedError, "Implement benchmark_all"
  end

  # Generate a markdown comparison table from benchmark results.
  #
  # @param results [Hash] output of benchmark_all (or merged results from multiple sizes)
  # @return [String] markdown table
  #
  # Example:
  #   | Algorithm | Random | Sorted | Reversed | Nearly Sorted |
  #   |-----------|--------|--------|----------|---------------|
  #   | bubble_sort | 0.050s | 0.010s | 0.080s | 0.020s |
  def generate_report(results)
    raise NotImplementedError, "Implement generate_report"
  end
end
