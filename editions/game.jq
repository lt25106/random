def play($answer; $n):
  "Guess 0 to 100:",
  (input as $g |
    if ($g | type) != "number" or $g < 0 or $g > 100 or ($g|floor) != $g
    then play($answer; $n)
    elif $g == $answer then "Correct! Guesses taken: \($n)"
    else (if $g < $answer then "Too low!" else "Too high!" end),
         play($answer; $n+1)
    end);
play((now * 1000000 | floor % 101); 1)
