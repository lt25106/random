math.randomseed os.time!
answer = math.random 0, 100
tries = 0
print "Guess 0 to 100"
for line in io.lines!
  n = tonumber line
  if n and n >= 0 and n <= 100 and n == math.floor n
    tries += 1
    if n == answer
      print "Correct! Guesses taken: #{tries}"
      break
    print if n < answer then "Too low!" else "Too high!"
