# @param {Integer} n
# @return {Integer}
def climb_stairs(n)
  if n == 1 || n == 2
    n
  else
    x = [1,2]
    (3..n).each do |i|
      x[0],x[1] = x[1],x[0] + x[1]
    end
    x[1]
  end
end
