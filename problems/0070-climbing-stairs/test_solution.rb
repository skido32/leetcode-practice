require "minitest/autorun"
require "timeout"
require_relative "solution"

class TestClimbStairs < Minitest::Test
  def check(expected, n)
    result = Timeout.timeout(2) { climb_stairs(n) }
    assert_equal expected, result, "n = #{n}"
  end

  def test_example_1
    check(2, 2)
  end

  def test_example_2
    check(3, 3)
  end

  def test_one_step
    check(1, 1)
  end

  def test_small
    check(5, 4)
    check(8, 5)
  end

  def test_middle
    check(89, 10)
    check(10_946, 20)
  end

  def test_max
    check(1_836_311_903, 45)
  end
end
