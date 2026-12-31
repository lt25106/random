set answer (random 0 100)
set tries 0
while read -P 'Guess 0 to 100: ' guess
    string match -qr '^[0-9]{1,3}$' -- "$guess"; or continue
    test "$guess" -le 100; or continue
    set tries (math $tries + 1)
    if test "$guess" -eq $answer
        echo "Correct! Guesses taken: $tries"
        break
    else if test "$guess" -lt $answer
        echo 'Too low!'
    else
        echo 'Too high!'
    end
end
