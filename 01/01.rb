require_relative "../input_processor"

lines = InputProcessor.read_lines("01.txt")
ids = {}
lines.each do |line|
  if ids.has_key?(line)
    ids[line] += 1
  else
    ids[line] = 1
  end
end

sorted = ids.sort_by { |key, value| -value}.to_h

first = sorted.keys[0]
second = sorted.keys[1]
third = sorted.keys[2]

puts "The product of the most common three ids is: #{first.to_i * second.to_i * third.to_i}"

last = sorted.keys[-1]
next_to_last = sorted.keys[-2]
next_to_next_to_last = sorted.keys[-3]

puts "The product of the least common three ids is: #{last.to_i * next_to_last.to_i * next_to_next_to_last.to_i}"