# @param {Integer[]} cost
# @return {Integer}
def min_cost_climbing_stairs(cost)
  n = cost.size
  dp = [0,0]
  (2..n).each do |i|
    dp[0],dp[1] = dp[1],[dp[0] + cost[i - 2],dp[1] + cost[i - 1]].min
  end
  dp[1]
end
