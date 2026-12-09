barcodes = File.readlines("04.txt", chomp: true)

# part 1 (naive way)

def build_strings(pool, substr, barcode)
  current_char = barcode[substr.length]
  if pool.length == 0
    return 0.upto(barcode.length - substr.length).map { |ln| substr + ("x" * ln) }
  end
  return [] if current_char == "" || pool.length == 0
  if current_char == "?"
    return ((pool + ["x"]).flat_map do |char|
      new_pool = char == "x" ? pool : pool.dup.tap { |a| a.delete_at(a.index(char)) }
      [substr + char] + build_strings(new_pool, substr + char, barcode)
    end)
  elsif pool.include?(current_char)
    new_pool = pool.dup.tap { |a| a.delete_at(a.index(current_char)) }
    return [substr + current_char] + build_strings(new_pool, substr + current_char, barcode)
  else
    return []
  end
end

total = barcodes.map do |barcode|
  known_chars = barcode.gsub("?", "").chars
  next 1 if known_chars.length <= 1

  build_strings(known_chars, "", barcode).uniq.filter do |str|
    barcode.chars.each_with_index.all? do |char, i|
      char == "?" || char == str[i%str.length]
    end
  end.min_by { |str| str.length }.length
end.sum

p total

# part 1 (smart way)

def min_length(barcode)
  1.upto(barcode.length) do |len|
    sets = []
    barcode.chars.each_slice(len).each do |slice|
      slice.each_with_index do |char, i|
        sets[i] = [] if sets[i].nil?
        sets[i] << char
      end
    end

    return len if sets.all? { |set| (set - ["?"]).uniq.length <= 1 }
  end
end

p barcodes.map { |barcode| min_length(barcode) }.sum

# part 2

p min_length(barcodes.join)
