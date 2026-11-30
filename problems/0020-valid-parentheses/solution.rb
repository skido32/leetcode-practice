# @param {String} s
# @return {Boolean}
def is_valid(s)
  open_char = []
  s.each_char do |ch|
    if ch == "(" || ch == "{" || ch == "["
      open_char << ch
    elsif ch == ")" && open_char[-1] != "("
      return false
    elsif ch == "}" && open_char[-1] != "{"
      return false
    elsif ch == "]" && open_char[-1] != "["
      return false
    else
      open_char.pop
    end
  end
  if open_char.size == 0
    return true
  else
    return false
  end
end
