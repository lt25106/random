(import random)
(setv answer (random.randrange 101) attempts 0)
(while True
  (try
    (setv guess (int (input "Guess 0 to 100: ")))
    (except [EOFError] (break))
    (except [ValueError] (continue)))
  (when (<= 0 guess 100)
    (+= attempts 1)
    (when (= guess answer)
      (print "Correct! Guesses taken:" attempts)
      (break))
    (print (if (< guess answer) "Too low!" "Too high!"))))
