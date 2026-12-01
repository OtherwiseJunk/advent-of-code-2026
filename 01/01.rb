require_relative "../input_processor"

counts = InputProcessor.read_lines("01.txt").tally
sorted = counts.sort_by { |key, value| -value}.map { |key, value| key.to_i }

def product(numbers) = numbers.reduce(1, :*)

puts "The product of the most common three ids is: #{product(sorted.first(3))}"
puts "The product of the least common three ids is: #{product(sorted.last(3))}"