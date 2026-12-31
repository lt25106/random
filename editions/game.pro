pro game
  answer = floor(randomu(seed) * 101)
  attempts = 0L
  n = 0L
  repeat begin
    read, n, prompt='Guess 0 to 100: '
    attempts = attempts + 1
    if n lt answer then print, 'Too low!'
    if n gt answer then print, 'Too high!'
  endrep until n eq answer
  print, 'Correct! Guesses taken: ', attempts
end
