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
# @return {TreeNode}
def invert_tree(root)
  if root == nil
    return nil
  end
  copy_left = root.left
  root.left = invert_tree(root.right)
  root.right = invert_tree(copy_left)
  return root
end
