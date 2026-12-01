ids = File.readlines("01.txt").map(&:to_i)

# part 1
p ids.tally.sort_by { |(k, v)| -v }.first(3).map(&:first).inject(&:*)

# part 2
p ids.tally.sort_by { |(k, v)| v }.first(3).map(&:first).inject(&:*)
