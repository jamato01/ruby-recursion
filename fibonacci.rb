def fibs(num)
  result = [0, 1]
  if num == 1
    return [0]
  else
    (num-2).times do
      result << result[-1] + result[-2]
    end
  end
  result
end

def fibs_rec(num)
  if num == 1 
    return [0]
  elsif num == 2
    return [0, 1]
  else
    result = fibs_rec(num - 1)
    result << result[-1] + result[-2]
  end
  result
end

# Test both with num = 8
puts "fibs(8) == fibs_rec(8) returns #{fibs(8) == fibs_rec(8)}."