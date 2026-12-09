require "minitest/autorun"
require "timeout"
require_relative "solution"

class TestFib < Minitest::Test
  def check(expected, n)
    result = Timeout.timeout(2) { fib(n) }
    assert_equal expected, result, "n = #{n}"
  end

  def test_example_1
    check(1, 2)
  end

  def test_example_2
    check(2, 3)
  end

  def test_example_3
    check(3, 4)
  end

  def test_zero
    check(0, 0)
  end

  def test_one
    check(1, 1)
  end

  def test_middle
    check(55, 10)
    check(6765, 20)
  end

  def test_max
    check(832_040, 30)
  end
end
