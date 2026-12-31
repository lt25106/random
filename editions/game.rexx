/* Guess the number */
answer = random(0,100)
attempts = 0
do forever
  say 'Guess 0 to 100:'
  pull n
  if n = '' then leave
  if datatype(n,'W') = 0 then iterate
  if n < 0 | n > 100 then iterate
  attempts = attempts + 1
  if n = answer then do
    say 'Correct! Guesses taken:' attempts
    leave
  end
  if n < answer then say 'Too low!'
  else say 'Too high!'
end
