def bubble_sort(array)
  array = array.dup
  loop do
    swapped = false
    (array.length - 1).times do |i|
      if array[i] > array[i + 1]
        array[i], array[i + 1] = array[i + 1], array[i]
        swapped = true
      end
    end
    break unless swapped
  end
  array
end

if __FILE__ == $PROGRAM_NAME
  p bubble_sort([4, 3, 78, 2, 0, 2])
end
