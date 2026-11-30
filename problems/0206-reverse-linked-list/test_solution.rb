require "minitest/autorun"
require "timeout"
require_relative "solution"

class TestReverseList < Minitest::Test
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

  def check(arr)
    head = Helpers.build_list(arr)
    original_nodes = to_a_safe(head, arr.size)
    result = Timeout.timeout(2) { reverse_list(head) }

    nodes = to_a_safe(result, arr.size)
    flunk "返したリストが輪っかになっています（どこかの next が前のノードを指したまま？）" if nodes.nil?

    label = arr.size > 20 ? "(長さ #{arr.size} のリスト)" : arr.inspect
    assert_equal arr.reverse, nodes.map(&:val), "head = #{label}"
    assert original_nodes.reverse.zip(nodes).all? { |a, b| a.equal?(b) },
           "head = #{label}: 新しいノードを作らず、もとのノードの next をつなぎ直そう"
  end

  def test_example_1
    check([1, 2, 3, 4, 5])
  end

  def test_example_2
    check([1, 2])
  end

  def test_empty
    check([])
  end

  def test_single_node
    check([7])
  end

  def test_negative_and_duplicates
    check([-1, 0, -1, 5000, -5000])
  end

  def test_large
    check((1..5000).to_a)
  end
end
