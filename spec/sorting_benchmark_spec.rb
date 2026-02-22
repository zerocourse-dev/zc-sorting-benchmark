# frozen_string_literal: true

RSpec.describe SortingBenchmark do
  subject(:suite) { described_class.new }

  let(:unsorted) { [38, 27, 43, 3, 9, 82, 10] }
  let(:sorted) { [3, 9, 10, 27, 38, 43, 82] }

  shared_examples "a sorting algorithm" do |method_name|
    it "sorts an unsorted array" do
      expect(suite.send(method_name, unsorted)).to eq(sorted)
    end

    it "handles an already sorted array" do
      expect(suite.send(method_name, sorted)).to eq(sorted)
    end

    it "handles a reverse-sorted array" do
      expect(suite.send(method_name, sorted.reverse)).to eq(sorted)
    end

    it "handles an empty array" do
      expect(suite.send(method_name, [])).to eq([])
    end

    it "handles a single-element array" do
      expect(suite.send(method_name, [42])).to eq([42])
    end

    it "handles duplicates" do
      expect(suite.send(method_name, [3, 1, 2, 1, 3])).to eq([1, 1, 2, 3, 3])
    end

    it "does not modify the original array" do
      original = unsorted.dup
      suite.send(method_name, unsorted)
      expect(unsorted).to eq(original)
    end
  end

  describe "#bubble_sort" do
    include_examples "a sorting algorithm", :bubble_sort
  end

  describe "#selection_sort" do
    include_examples "a sorting algorithm", :selection_sort
  end

  describe "#insertion_sort" do
    include_examples "a sorting algorithm", :insertion_sort
  end

  describe "#merge_sort" do
    include_examples "a sorting algorithm", :merge_sort
  end

  describe "#quick_sort" do
    include_examples "a sorting algorithm", :quick_sort
  end

  describe "#heap_sort" do
    include_examples "a sorting algorithm", :heap_sort
  end

  describe "#radix_sort" do
    include_examples "a sorting algorithm", :radix_sort

    it "raises ArgumentError for negative numbers" do
      expect { suite.radix_sort([3, -1, 2]) }.to raise_error(ArgumentError, /negative/i)
    end
  end

  describe "#generate_test_arrays" do
    let(:arrays) { suite.generate_test_arrays(100, seed: 42) }

    it "returns a hash with four array types" do
      expect(arrays.keys).to contain_exactly(:random, :sorted, :reversed, :nearly_sorted)
    end

    it "returns arrays of the correct size" do
      arrays.each_value do |arr|
        expect(arr.length).to eq(100)
      end
    end

    it "returns a sorted array that is sorted" do
      expect(arrays[:sorted]).to eq(arrays[:sorted].sort)
    end

    it "returns a reversed array that is reverse-sorted" do
      expect(arrays[:reversed]).to eq(arrays[:reversed].sort.reverse)
    end

    it "returns a nearly sorted array that is mostly sorted" do
      sorted_version = arrays[:nearly_sorted].sort
      mismatches = arrays[:nearly_sorted].zip(sorted_version).count { |a, b| a != b }
      expect(mismatches).to be <= (100 * 0.1).ceil
    end

    it "is deterministic with the same seed" do
      arrays2 = suite.generate_test_arrays(100, seed: 42)
      expect(arrays[:random]).to eq(arrays2[:random])
    end
  end

  describe "#benchmark_all" do
    let(:results) { suite.benchmark_all(100, seed: 42) }

    it "returns results for all 7 algorithms" do
      expect(results.keys).to contain_exactly(*SortingBenchmark::ALGORITHMS)
    end

    it "returns timings for all 4 array types per algorithm" do
      results.each_value do |timings|
        expect(timings.keys).to contain_exactly(:random, :sorted, :reversed, :nearly_sorted)
      end
    end

    it "returns positive numeric timings" do
      results.each_value do |timings|
        timings.each_value do |time|
          expect(time).to be_a(Numeric)
          expect(time).to be >= 0
        end
      end
    end
  end

  describe "#generate_report" do
    let(:results) do
      {
        bubble_sort: { random: 0.05, sorted: 0.01, reversed: 0.08, nearly_sorted: 0.02 },
        merge_sort: { random: 0.001, sorted: 0.001, reversed: 0.001, nearly_sorted: 0.001 }
      }
    end

    it "returns a string" do
      expect(suite.generate_report(results)).to be_a(String)
    end

    it "includes a markdown table header" do
      report = suite.generate_report(results)
      expect(report).to include("Algorithm")
      expect(report).to include("Random")
      expect(report).to include("Sorted")
      expect(report).to include("Reversed")
      expect(report).to include("Nearly Sorted")
    end

    it "includes algorithm names" do
      report = suite.generate_report(results)
      expect(report).to include("bubble_sort")
      expect(report).to include("merge_sort")
    end

    it "includes timing values" do
      report = suite.generate_report(results)
      expect(report).to include("0.05")
      expect(report).to include("0.001")
    end

    it "uses markdown table separators" do
      report = suite.generate_report(results)
      expect(report).to include("|")
      expect(report).to include("---")
    end
  end
end
