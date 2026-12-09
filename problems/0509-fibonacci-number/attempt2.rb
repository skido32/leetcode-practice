# @param {Integer} n
# @return {Integer}
def fib(n)
  @memo = {}
  fib_count(n)
end

def fib_count(n)
  if n == 0
    return 0
  elsif n == 1
    return 1
  elsif @memo.key?(n)
    return @memo[n]
  else
    return @memo[n] = fib_count(n - 1) + fib_count(n - 2)
  end
end
