#!/bin/csh -f
set answer = `awk 'BEGIN { srand(); print int(rand() * 101) }'`
set attempts = 0
while ( 1 )
    echo -n "Guess a number between 0 and 100: "
    set guess = "$<"
    if ( "$guess" == "" ) break
    if ( "$guess" !~ [0-9] && "$guess" !~ [0-9][0-9] && "$guess" !~ [0-9][0-9][0-9] ) continue
    if ( $guess > 100 ) continue
    @ attempts++
    if ( $guess == $answer ) then
        echo "Correct. Guesses taken: $attempts"
        break
    else if ( $guess < $answer ) then
        echo "Too low."
    else
        echo "Too high."
    endif
end
