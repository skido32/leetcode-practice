require "minitest/autorun"
require "timeout"
require_relative "solution"

class TestHasCycle < Minitest::Test
  # arr からリストを作り、pos >= 0 なら最後のノードの next を pos 番目のノードへつなぐ
  def build(arr, pos)
    nodes = arr.map { |v| ListNode.new(v) }
    nodes.each_cons(2) { |a, b| a.next = b }
    nodes[-1].next = nodes[pos] if pos >= 0 && !nodes.empty?
    nodes
  end

  def check(expected, arr, pos)
    nodes = build(arr, pos)
    snapshot = nodes.map { |n| [n.val, n.next] }
    head = nodes[0]

    label = arr.size > 20 ? "(長さ #{arr.size} のリスト), pos = #{pos}" : "head = #{arr.inspect}, pos = #{pos}"
    result = begin
      Timeout.timeout(2) { has_cycle(head) }
    rescue Timeout::Error
      flunk "#{label}: 2秒たっても終わりません（輪っかの中を回り続けている？）"
    end

    assert_equal expected, result, label
    assert nodes.each_with_index.all? { |n, i| n.val == snapshot[i][0] && n.next.equal?(snapshot[i][1]) },
           "#{label}: もとのリスト（val や next）を書き換えないでね"
  end

  def test_example_1
    check(true, [3, 2, 0, -4], 1)
  end

  def test_example_2
    check(true, [1, 2], 0)
  end

  def test_example_3
    check(false, [1], -1)
  end

  def test_empty
    check(false, [], -1)
  end

  def test_self_loop
    check(true, [5], 0)
  end

  def test_same_values_no_cycle
    check(false, [7, 7, 7, 7], -1)
  end

  def test_large
    check(false, (1..10_000).to_a, -1)
    check(true, (1..10_000).to_a, 5_000)
    check(true, (1..10_000).to_a, 9_999)
  end
end
