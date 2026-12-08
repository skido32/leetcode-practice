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
def middle_node(head)
  node = head
  while head && head.next
    head = head.next.next
    node = node.next
  end
  return node
end
