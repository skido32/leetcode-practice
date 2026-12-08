require_relative "../../lib/helpers"

# Definition for a binary tree node.
# class TreeNode
#     attr_accessor :val, :left, :right
#     def initialize(val = 0, left = nil, right = nil)
#         @val = val
#         @left = left
#         @right = right
#     end
# end
# @param {TreeNode} root
# @return {Integer}
def diameter_of_binary_tree(root)
  @best = 0
  depth(root)
  return @best
end

def depth(node)
  if node == nil
    return 0
  end
  left = depth(node.left)
  right = depth(node.right)
  t = left + right
  if @best < t
    @best = t
  end
  [left,right].max + 1
end
