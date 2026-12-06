require_relative "../../lib/helpers"

# Definition for singly-linked list.
# class ListNode
#     attr_accessor :val, :next
#     def initialize(val = 0, _next = nil)
#         @val = val
#         @next = _next
#     end
# end
# @param {ListNode} list1
# @param {ListNode} list2
# @return {ListNode}
def merge_two_lists(list1, list2)
  dummy = ListNode.new(0)
  tail = dummy
  while list1 && list2
    if list1.val > list2.val
      tail.next = list2
      list2 = list2.next
      tail = tail.next
    else
      tail.next = list1
      list1 = list1.next
      tail = tail.next
    end
  end
  if list1 == nil
    tail.next = list2
  else
    tail.next = list1
  end
  return dummy.next
end
