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
  s = Set.new()
  while head
    before_size = s.size
    s << head
    after_size = s.size
    if after_size == before_size
      return true
    end
    head = head.next
  end
  return false
end
