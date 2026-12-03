require_relative "../input_processor"

grid = InputProcessor.read_lines("03.txt").map(&:strip).map(&:chars)
square_count = 0
rotated_square_count = 0

def is_square?(grid, x, y, size)
  grid[x + size][y] == "#" && # bottom left corner
         grid[x][y + size] == "#" && # top right corner
         grid[x + size][y + size] == "#" # bottom right corner
end

def is_rotated_square?(grid, x, y, size, shift)
  grid[x + shift][y + size - shift] == "#" &&      # right corner
    grid[x + size - shift][y - shift] == "#" &&    # left corner
    grid[x + size][y + size - 2 * shift] == "#"    # bottom corner
end

def square_search(grid, x, y)
  max_x = grid.size - 1
  max_y = grid[0].size - 1 
  square_count = 0

  max_square_size = [max_x - x, max_y - y].min  

  for size in 1..max_square_size do
    square_count += 1 if is_square?(grid, x, y, size)
  end

  square_count
end

def square_search_with_rotation(grid, x, y)
  max_x = grid.size - 1
  max_y = grid[0].size - 1
  rotated_square_count = 0

  max_rotated_square_size = [max_x - x, max_y].min

  for size in 1..max_rotated_square_size do
    for shift in 1...size do
      # Skip if the rotated square would go out of bounds; first check is "left" corner, second check is "right" corner
      next if shift > y or size - shift > max_y - y
      rotated_square_count += 1 if is_rotated_square?(grid, x, y, size, shift)
    end
  end

  rotated_square_count
end

for row, row_index in grid.each_with_index do
  for col, col_index in row.each_with_index do
    if col == "#"
      square_count += square_search(grid, row_index, col_index)
      rotated_square_count += square_search_with_rotation(grid, row_index, col_index)
    end
  end
end

puts "Total squares found: #{square_count}"
puts "Total squares found with rotation: #{rotated_square_count + square_count}"