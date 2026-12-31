answer = rand(0..100)
count = 0
puts "Guess 0 to 100"
while line = gets
  next unless n = line.strip.to_i?
  next unless (0..100).includes?(n)
  count += 1
  if n == answer
    puts "Correct! Guesses taken: #{count}"
    break
  end
  puts n < answer ? "Too low!" : "Too high!"
end
