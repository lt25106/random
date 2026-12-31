on mouseUp
   put random(101) - 1 into targetNumber
   put 0 into tries
   put "Guess 0 to 100" into prompt
   repeat
      ask prompt
      if it is empty then exit repeat
      put it into n
      if n is not an integer then next repeat
      if n < 0 or n > 100 then next repeat
      add 1 to tries
      if n = targetNumber then
         answer "Correct! Guesses taken:" && tries
         exit repeat
      else if n < targetNumber then
         put "Too low!" into prompt
      else
         put "Too high!" into prompt
      end if
   end repeat
end mouseUp
