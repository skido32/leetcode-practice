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
  count = 0
  node = head
  while head
    count += 1
    head = head.next
  end
  (count/2).times do
    node = node.next
  end
  return node
end
