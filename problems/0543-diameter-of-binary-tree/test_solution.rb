require "minitest/autorun"
require "timeout"
require_relative "solution"

class TestDiameter < Minitest::Test
  def check_tree(expected, root, label)
    before = Helpers.tree_to_a(root)
    result = begin
      Timeout.timeout(2) { diameter_of_binary_tree(root) }
    rescue Timeout::Error
      flunk "#{label}: 2秒たっても終わりません（計算量を見直そう）"
    end
    assert_equal expected, result, "root = #{label}"
    assert_equal before, Helpers.tree_to_a(root), "#{label}: もとの木を書き換えないでね"
  end

  def check(expected, arr)
    check_tree(expected, Helpers.build_tree(arr), arr.inspect)
  end

  # 片側に一直線に伸びた木（ノード n 個）
  def chain(n)
    root = TreeNode.new(0)
    node = root
    (n - 1).times { node.left = TreeNode.new(1); node = node.left }
    root
  end

  def test_example_1
    check(3, [1, 2, 3, 4, 5])
  end

  def test_example_2
    check(1, [1, 2])
  end

  def test_single_node
    check(0, [1])
  end

  def test_one_sided
    check(3, [1, 2, nil, 3, nil, 4])
  end

  def test_longest_path_skips_root
    #         1
    #        /
    #       2
    #      / \
    #     3   4
    #    /     \
    #   5       6
    #  /         \
    # 7           8
    check(6, [1, 2, nil, 3, 4, 5, nil, nil, 6, 7, nil, nil, 8])
  end

  def test_balanced
    check(6, (1..15).to_a)
  end

  def test_large
    check_tree(4999, chain(5000), "(一直線、ノード 5000 個)")
    full = Helpers.build_tree((1..8191).map { |i| i % 200 - 100 })
    check_tree(24, full, "(ノード 8191 個の満タンの木)")
  end
end
