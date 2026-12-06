require_relative "../../lib/helpers"

# Definition for singly-linked list.
# class ListNode
#     attr_accessor :val, :next
#     def initialize(val = 0, _next = nil)
#         @val = val
#         @next = _next
#     end
# end
# @param {ListNode} head
# @return {ListNode}
def reverse_list(head)
  prev = nil
  curr = head
  while curr
    nex = curr.next
    curr.next = prev
    prev = curr
    curr = nex
  end
  return prev
end
