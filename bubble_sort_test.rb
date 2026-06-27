require "minitest/autorun"
require_relative "bubble_sort"

class BubbleSortTest < Minitest::Test
  def test_example_from_spec
    assert_equal [0, 2, 2, 3, 4, 78], bubble_sort([4, 3, 78, 2, 0, 2])
  end

  def test_empty_array
    assert_equal [], bubble_sort([])
  end

  def test_single_element
    assert_equal [1], bubble_sort([1])
  end

  def test_already_sorted
    assert_equal [1, 2, 3, 4, 5], bubble_sort([1, 2, 3, 4, 5])
  end

  def test_reverse_sorted
    assert_equal [1, 2, 3, 4, 5], bubble_sort([5, 4, 3, 2, 1])
  end

  def test_with_duplicates
    assert_equal [2, 2, 2, 2], bubble_sort([2, 2, 2, 2])
  end

  def test_negative_numbers
    assert_equal [-5, -1, 0, 3, 8], bubble_sort([3, -1, 8, -5, 0])
  end

  def test_does_not_mutate_input
    input = [3, 1, 2]
    bubble_sort(input)
    assert_equal [3, 1, 2], input
  end
end
