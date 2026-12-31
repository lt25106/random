(seed (time))
(let (Target (rand 0 100) Tries 0)
   (loop
      (prin "Guess 0 to 100: ")
      (NIL (line T))
      (let N (format @)
         (when (and N (<= 0 N 100))
            (inc 'Tries)
            (cond
               ((= N Target) (prinl "Correct! Guesses taken: " Tries) (bye))
               ((< N Target) (prinl "Too low!"))
               (T (prinl "Too high!")) ) ) ) ) )
