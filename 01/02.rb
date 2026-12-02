require_relative "../input_processor"


def calculate_distance_between(position1, position2)
  order = ['r','o','y','g','b','v']
  if position1 == position2
    6
  else
    (order.index(position2) - order.index(position1)) % 6
  end
end

def part_one(instructions)
  current_position = 'r'
  next_position = ''
  distance = 0

  for instruction in instructions.chars do
    distance += calculate_distance_between(current_position, instruction)
    current_position = instruction
  end

  puts "The total distance traveled is: #{distance}"
end

def part_two(instructions)
  distance = (instructions.size * 6) -5

  puts "The total distance traveled is: #{distance}"
end

instructions = InputProcessor.read_lines("02.txt")[0]
part_one(instructions)
part_two(instructions)