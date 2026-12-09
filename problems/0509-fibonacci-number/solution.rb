# @param {Integer} n
# @return {Integer}
def fib(n)
  if n == 0 || n == 1
    return n
  end
  x = [0,1]
  (2..n).each do |i|
    t = x[0] + x[1]
    x[0] = x[1]
    x[1] = t
  end
  x[1]
end
