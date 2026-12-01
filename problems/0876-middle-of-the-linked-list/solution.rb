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
  list = head
  count = 0
  while list
    count += 1
    list = list.next
  end
  (count/2).times do
    head = head.next
  end
  return head
end
