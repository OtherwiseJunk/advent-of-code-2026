require_relative "../input_processor"

RING = %w[r o y g b v].each_with_index.to_h.freeze 

def distance_between(from, to)
  (RING.fetch(from) - RING.fetch(to) -1) % 6 + 1
end

def part_one(instructions)
  ("r" + instructions)
    .each_char
    .each_cons(2)
    .sum { |from, to| distance_between(from, to) }
end

def part_two(instructions) = (instructions.size * 6) -5

instructions = InputProcessor.read_lines("02.txt")[0]
puts "Part one: #{part_one(instructions)}"
puts "Part two: #{part_two(instructions)}"