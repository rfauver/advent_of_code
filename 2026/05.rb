buttons = File.read("05.txt").chomp.gsub(/[\[\]]/, "").split(" ")

# part 1

def press(button, value)
  if button == "bksp"
    value.to_s[0...-1].to_i
  elsif button == "oct"
    value.to_s(8).to_i
  elsif button.include?("*")
    value * button.gsub("*", "").to_i
  elsif button.include?("/")
    value / button.gsub("/", "").to_i
  elsif button.include?("->")
    from, to = button.split("->")
    value.to_s.gsub(from, to).to_i
  else
    (value.to_s + button).to_i
  end
end

seen = Set.new

0.upto(3) do |presses|
  buttons.repeated_permutation(presses) do |sequence|
    value = 0
    sequence.each do |button|
      value = press(button, value)
    end
    seen.add(value)
  end
end

p seen.to_a.sum

# part 2

def limited_press(button, value)
  new_value = press(button, value)
  new_value > 9999 ? value : new_value
end

values = Set.new([0])
prev_len = 0

while values.length != prev_len
  prev_len = values.length
  values.to_a.each do |value|
    buttons.each do |button|
      values.add(limited_press(button, value))
    end
  end
end

p values.to_a.sum
