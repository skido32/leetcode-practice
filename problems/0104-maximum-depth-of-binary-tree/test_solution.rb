require "minitest/autorun"
require "timeout"
require_relative "solution"

class TestMaxDepth < Minitest::Test
  def check(expected, root, label)
    before = Helpers.tree_to_a(root)
    result = Timeout.timeout(2) { max_depth(root) }
    assert_equal expected, result, "root = #{label}"
    assert_equal before, Helpers.tree_to_a(root), "root = #{label}: もとの木を書き換えないでね"
  end

  def check_arr(expected, arr)
    check(expected, Helpers.build_tree(arr), arr.inspect)
  end

  # 片側に一直線に伸びた木（深さ n）
  def chain(n, side)
    root = TreeNode.new(0)
    node = root
    (n - 1).times do |i|
      child = TreeNode.new(i % 200 - 100)
      side == :left ? node.left = child : node.right = child
      node = child
    end
    root
  end

  def test_example_1
    check_arr(3, [3, 9, 20, nil, nil, 15, 7])
  end

  def test_example_2
    check_arr(2, [1, nil, 2])
  end

  def test_empty
    check_arr(0, [])
  end

  def test_single_node
    check_arr(1, [0])
  end

  def test_deepest_on_left
    check_arr(4, [1, 2, 3, 4, nil, nil, nil, 5])
  end

  def test_zigzag
    check_arr(4, [1, 2, nil, nil, 3, 4])
  end

  def test_large
    check(1000, chain(1000, :left), "(左に一直線、深さ 1000)")
    check(1000, chain(1000, :right), "(右に一直線、深さ 1000)")
    full = Helpers.build_tree((1..8191).map { |i| i % 200 - 100 })
    check(13, full, "(ノード 8191 個の満タンの木)")
  end
end
