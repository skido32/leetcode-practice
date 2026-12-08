require "set"
require_relative "../../lib/helpers"

# Definition for singly-linked list.
# class ListNode
#     attr_accessor :val, :next
#     def initialize(val)
#         @val = val
#         @next = nil
#     end
# end
# @param {ListNode} head
# @return {Boolean}
def has_cycle(head)
  s = Set.new
  node = head
  while node
    count_b = s.size
    s << node
    count_a = s.size
    if count_b == count_a
      return true
    end
    node = node.next
  end
  return false
end
