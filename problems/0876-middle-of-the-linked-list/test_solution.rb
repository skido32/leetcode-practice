require "minitest/autorun"
require "timeout"
require_relative "solution"

class TestMiddleNode < Minitest::Test
  def check(arr)
    head = Helpers.build_list(arr)
    nodes = []
    node = head
    while node
      nodes << node
      node = node.next
    end
    expected_node = nodes[arr.size / 2]

    result = Timeout.timeout(2) { middle_node(head) }

    label = arr.size > 20 ? "(長さ #{arr.size} のリスト)" : arr.inspect
    refute_nil result, "head = #{label}: nil ではなくノードを返そう"
    assert_kind_of ListNode, result, "head = #{label}: 値ではなくノードを返そう"
    assert result.equal?(expected_node),
           "head = #{label}: 期待した真ん中は #{expected_node.val} のノード（前から #{arr.size / 2 + 1} 番目）、返ってきたのは #{result.val} のノード"
    assert_equal arr, Helpers.list_to_a(head), "head = #{label}: もとのリストを書き換えないでね"
  end

  def test_example_odd
    check([1, 2, 3, 4, 5])
  end

  def test_example_even
    check([1, 2, 3, 4, 5, 6])
  end

  def test_single_node
    check([7])
  end

  def test_two_nodes
    check([1, 2])
  end

  def test_same_values
    check([5, 5, 5, 5])
  end

  def test_max_length
    check((1..100).to_a)
    check((1..99).to_a)
  end
end
