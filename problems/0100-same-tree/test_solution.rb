require "minitest/autorun"
require "timeout"
require_relative "solution"

class TestIsSameTree < Minitest::Test
  def check(expected, a, b, label = nil)
    p_root = a.is_a?(Array) ? Helpers.build_tree(a) : a
    q_root = b.is_a?(Array) ? Helpers.build_tree(b) : b
    label ||= "p = #{a.inspect}, q = #{b.inspect}"
    before = [Helpers.tree_to_a(p_root), Helpers.tree_to_a(q_root)]
    result = Timeout.timeout(2) { is_same_tree(p_root, q_root) }
    assert_equal expected, result, label
    assert_equal before, [Helpers.tree_to_a(p_root), Helpers.tree_to_a(q_root)], "#{label}: もとの木を書き換えないでね"
  end

  def test_example_1
    check(true, [1, 2, 3], [1, 2, 3])
  end

  def test_example_2
    check(false, [1, 2], [1, nil, 2])
  end

  def test_example_3
    check(false, [1, 2, 1], [1, 1, 2])
  end

  def test_both_empty
    check(true, [], [])
  end

  def test_one_empty
    check(false, [], [0])
    check(false, [0], [])
  end

  def test_extra_node_deep
    check(false, [1, 2, 3, 4], [1, 2, 3])
    check(false, [1, 2, 3], [1, 2, 3, nil, nil, nil, 5])
  end

  def test_large
    arr = (1..100).map { |i| i * 100 - 5000 }
    check(true, arr, arr.dup, "(ノード 100 個の同じ木)")
    changed = arr.dup
    changed[-1] = 9999
    check(false, arr, changed, "(ノード 100 個、一番最後の葉だけ値が違う)")
  end
end
