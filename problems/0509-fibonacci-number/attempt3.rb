# @param {Integer} n
# @return {Integer}
def fib(n)
  x = []
  (0..n).each do |i|
    if i == 0
      x << 0
    elsif i == 1
      x << 1
    else
      x << x[i - 1] + x[i - 2]
    end
  end
  return x[n]
end
