require "minitest/autorun"
require "timeout"
require_relative "solution"

# LeetCode と同じく、is_bad_version はテスト側で用意する
$first_bad = nil
$n = nil
$calls = 0

def is_bad_version(version)
  unless version.is_a?(Integer) && version.between?(1, $n)
    raise "is_bad_version(#{version.inspect}) が呼ばれました。バージョンは 1〜#{$n} の整数です"
  end
  $calls += 1
  version >= $first_bad
end

class TestFirstBadVersion < Minitest::Test
  def check(n, bad)
    $n = n
    $first_bad = bad
    $calls = 0
    actual = Timeout.timeout(2) { first_bad_version(n) }
    limit = Math.log2(n).ceil + 2
    assert_equal bad, actual, "n = #{n}, 最初の bad = #{bad}"
    assert_operator $calls, :<=, limit,
                    "n = #{n}, 最初の bad = #{bad}: is_bad_version を #{$calls} 回呼んでいます（#{limit} 回以内にしたい）"
  end

  def test_example_1
    check(5, 4)
  end

  def test_example_2
    check(1, 1)
  end

  def test_first_is_bad
    check(10, 1)
  end

  def test_last_is_bad
    check(10, 10)
  end

  def test_two_versions
    check(2, 1)
    check(2, 2)
  end

  def test_every_position
    (1..17).each { |bad| check(17, bad) }
  end

  def test_huge_n
    n = 2**31 - 1
    check(n, 1)
    check(n, n)
    check(n, 1_702_766_719)
  end
end
