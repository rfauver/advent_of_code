chars = File.read("02.txt").chomp.chars

# part 1
seq = "oygbvr"
curr = seq
dist = 0

chars.each do |char|
  index = curr.chars.find_index(char)
  dist += index + 1
  curr = curr[(index + 1)..] + seq
end

p dist

# part 2
order = seq.chars.map.with_index { |char, i| [char, i] }.to_h
curr = seq
dist = 0

chars.sort_by { |char| -order[char] }.each do |char|
  index = curr.chars.find_index(char)
  dist += index + 1
  curr = curr[(index + 1)..] + seq
end

p dist
