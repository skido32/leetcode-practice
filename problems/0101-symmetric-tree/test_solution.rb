require "minitest/autorun"
require "timeout"
require_relative "solution"

class TestIsSymmetric < Minitest::Test
  def check(expected, arr, label = nil)
    root = Helpers.build_tree(arr)
    label ||= "root = #{arr.inspect}"
    before = Helpers.tree_to_a(root)
    result = Timeout.timeout(2) { is_symmetric(root) }
    assert_equal expected, result, label
    assert_equal before, Helpers.tree_to_a(root), "#{label}: もとの木を書き換えないでね"
  end

  # 満タンの左右対称な木（各段が回文）
  def symmetric_full(levels)
    arr = []
    levels.times do |k|
      w = 2**k
      arr.concat((0...w).map { |j| [j, w - 1 - j].min % 201 - 100 })
    end
    arr
  end

  def test_example_1
    check(true, [1, 2, 2, 3, 4, 4, 3])
  end

  def test_example_2
    check(false, [1, 2, 2, nil, 3, nil, 3])
  end

  def test_single_node
    check(true, [1])
  end

  def test_children_differ
    check(false, [1, 2, 3])
    check(false, [1, 2])
  end

  def test_shape_mirrored_but_values_not
    check(false, [1, 2, 2, 3, 4, 3, 4])
  end

  def test_values_ok_but_shape_not
    check(false, [1, 2, 2, 2, nil, 2])
    check(true, [1, 2, 2, nil, 3, 3, nil])
  end

  def test_large
    arr = symmetric_full(9) # 511 ノード
    check(true, arr, "(ノード #{arr.size} 個の左右対称な木)")
    broken = arr.dup
    broken[-1] = 100 if broken[-1] != 100
    broken[-1] = 99 if arr[-1] == 100
    check(false, broken, "(ノード #{arr.size} 個、一番右下の葉だけ値が違う)")
  end
end
