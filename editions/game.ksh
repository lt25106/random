integer answer=$((RANDOM % 101)) tries=0
while read -r 'n?Guess 0 to 100: '; do
    [[ $n == +([0-9]) && ${#n} -le 3 ]] || continue
    (( n <= 100 )) || continue
    (( ++tries ))
    if (( n == answer )); then
        print "Correct! Guesses taken: $tries"
        break
    elif (( n < answer )); then
        print 'Too low!'
    else
        print 'Too high!'
    fi
done
