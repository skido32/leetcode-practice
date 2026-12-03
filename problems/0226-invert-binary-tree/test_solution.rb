require "minitest/autorun"
require "timeout"
require_relative "solution"

class TestInvertTree < Minitest::Test
  # 期待値: 別に作った木を、テスト側で鏡に映す
  def mirror(node)
    return nil if node.nil?
    TreeNode.new(node.val, mirror(node.right), mirror(node.left))
  end

  def all_nodes(root)
    out = []
    stack = [root]
    until stack.empty?
      n = stack.pop
      next if n.nil?
      return nil if out.size > 10_000 # 輪っか対策
      out << n
      stack << n.left << n.right
    end
    out
  end

  def check_tree(root, label)
    expected = Helpers.tree_to_a(mirror(root))
    original_nodes = all_nodes(root)
    result = Timeout.timeout(2) { invert_tree(root) }

    result_nodes = all_nodes(result)
    flunk "#{label}: 木が輪っかになっています（left / right のつなぎ方を確認しよう）" if result_nodes.nil?
    assert_equal expected, Helpers.tree_to_a(result), "root = #{label}"
    assert_equal original_nodes.size, result_nodes.size, "root = #{label}: ノードの数が変わっています"
    assert result_nodes.all? { |n| original_nodes.any? { |o| o.equal?(n) } },
           "root = #{label}: 新しいノードを作らず、もとのノードの left / right をつなぎ直そう"
  end

  def check(arr)
    check_tree(Helpers.build_tree(arr), arr.inspect)
  end

  def test_example_1
    check([4, 2, 7, 1, 3, 6, 9])
  end

  def test_example_2
    check([2, 1, 3])
  end

  def test_empty
    check([])
  end

  def test_single_node
    check([1])
  end

  def test_one_sided
    check([1, 2, nil, 3, nil, 4])
    check([1, nil, 2, nil, 3])
  end

  def test_uneven
    check([5, 3, 8, nil, 4, 7, nil, -1, nil, nil, 9])
  end

  def test_large
    root = Helpers.build_tree((1..100).map { |i| i - 50 })
    check_tree(root, "(ノード 100 個の木)")
  end
end
