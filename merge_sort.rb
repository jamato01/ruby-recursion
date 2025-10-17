def merge_sort(arr)
  n = arr.length
  m= n / 2
  #Base Case
  return arr if n < 2

  #Split n' Sort
  first_half = merge_sort(arr[0..m-1])
  second_half = merge_sort(arr[m..n])

  #Merge
  merge(first_half, second_half)
end

def merge(left, right)
  result = []
  until left.empty? || right.empty?
    result << (left[0] <= right[0] ? left.shift : right.shift)
  end
  result + left + right
end


arr1 = []
arr2 = [73]
arr3 = [1, 2, 3, 4, 5]
arr4 = [3, 2, 1, 13, 8, 5, 0, 1]
arr5 = [105, 79, 100, 110]
puts "#{arr1} is sorted to #{merge_sort(arr1)}"
puts "#{arr2} is sorted to #{merge_sort(arr2)}"
puts "#{arr3} is sorted to #{merge_sort(arr3)}"
puts "#{arr4} is sorted to #{merge_sort(arr4)}"
puts "#{arr5} is sorted to #{merge_sort(arr5)}"