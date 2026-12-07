grid = File.readlines("03.txt", chomp: true).map(&:chars)

# part 1
squares = 0

1.upto(grid.length - 1) do |dim|
  grid.each_with_index do |line, y|
    line.each_with_index do |char, x|
      next if char != '#'
      squares += 1 if [[y, x+dim], [y+dim, x], [y+dim, x+dim]].all? { |coord| grid.dig(*coord) == "#" }
    end
  end
end

p squares

# part 2
squares = 0

def negative?(point)
  point.first < 0 || point.last < 0
end

1.upto(grid.length - 1) do |dim|
  grid.each_with_index do |line, y|
    line.each_with_index do |char, x|
      next if char != '#'
      0.upto(dim-1) do |offset|
        corner_a = [y + offset, x + dim -offset]
        next if grid.dig(*corner_a) != "#" || negative?(corner_a)
        corner_b = [corner_a.first + dim - offset, corner_a.last - offset]
        next if grid.dig(*corner_b) != "#" || negative?(corner_b)
        corner_c = [y + dim - offset, x - offset]
        next if grid.dig(*corner_c) != "#" || negative?(corner_c)
        squares += 1
      end
    end
  end
end

p squares
