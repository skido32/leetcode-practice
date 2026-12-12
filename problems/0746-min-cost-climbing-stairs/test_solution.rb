require "minitest/autorun"
require "timeout"
require_relative "solution"

class TestMinCostClimbingStairs < Minitest::Test
  def check(expected, cost)
    result = Timeout.timeout(2) { min_cost_climbing_stairs(cost.dup) }
    assert_equal expected, result, "cost = #{cost.size > 12 ? "(#{cost.size}個)" : cost.inspect}"
  end

  def test_example_1
    check(15, [10, 15, 20])
  end

  def test_example_2
    check(6, [1, 100, 1, 1, 1, 100, 1, 1, 100, 1])
  end

  def test_two_steps_free
    check(0, [0, 0])
  end

  def test_two_steps
    check(3, [5, 3])
  end

  def test_small
    check(2, [1, 2, 3])
    check(3, [3, 2, 1, 5])
  end

  def test_all_same_large
    check(3500, [7] * 1000)
  end

  def test_large
    cost = (0...1000).map { |i| (i * 37 + 11) % 1000 }
    check(241_155, cost)
  end
end
