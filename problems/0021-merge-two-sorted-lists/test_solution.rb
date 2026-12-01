require "minitest/autorun"
require "timeout"
require_relative "solution"

class TestMergeTwoLists < Minitest::Test
  # つなぎ間違えて輪っか（無限ループ）になっても止まるように、たどる回数に上限を付ける
  def to_a_safe(head, limit)
    out = []
    node = head
    while node
      return nil if out.size > limit
      out << node
      node = node.next
    end
    out
  end

  def check(a, b)
    h1 = Helpers.build_list(a)
    h2 = Helpers.build_list(b)
    original_nodes = to_a_safe(h1, a.size) + to_a_safe(h2, b.size)
    total = a.size + b.size
    result = Timeout.timeout(2) { merge_two_lists(h1, h2) }

    nodes = to_a_safe(result, total)
    flunk "返したリストが輪っかになっています（どこかの next のつなぎ方を確認しよう）" if nodes.nil?

    label = total > 40 ? "(長さ #{a.size} と #{b.size} のリスト)" : "list1 = #{a.inspect}, list2 = #{b.inspect}"
    assert_equal (a + b).sort, nodes.map(&:val), label
    assert nodes.all? { |n| original_nodes.any? { |o| o.equal?(n) } },
           "#{label}: 新しいノードを作らず、もとのノードの next をつなぎ直そう"
  end

  def test_example_1
    check([1, 2, 4], [1, 3, 4])
  end

  def test_both_empty
    check([], [])
  end

  def test_one_empty
    check([], [0])
    check([5], [])
  end

  def test_one_side_all_smaller
    check([1, 2, 3], [10, 20, 30])
    check([10, 20, 30], [1, 2, 3])
  end

  def test_different_lengths
    check([2], [1, 3, 5, 7, 9])
  end

  def test_negative_and_duplicates
    check([-100, -5, -5, 0], [-5, -5, 100])
  end

  def test_large
    check((0...300).map { |i| i * 2 }, (0...300).map { |i| i * 2 + 1 })
  end
end
