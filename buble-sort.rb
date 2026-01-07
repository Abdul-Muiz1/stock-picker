def bubble_sort(array)
  # Return array immediately if it is empty or has only one element
  return array if array.size <= 1

  loop do
    swapped = false

    # Iterate through the array up to the second-to-last element
    (array.length - 1).times do |i|
      # Compare the current element with the next element
      if array[i] > array[i+1]
        # Swap them using parallel assignment
        array[i], array[i+1] = array[i+1], array[i]
        swapped = true
      end
    end

    # If no swaps occurred during this pass, the array is sorted
    break unless swapped
  end

  array
end

# Testing with the example provided
p bubble_sort([4,3,78,2,0,2])
# Output: [0, 2, 2, 3, 4, 78]
