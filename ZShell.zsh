#!/bin/zsh -f
integer answer=$(( RANDOM % 101 )) attempts=0
while read -r 'guess?Guess a number between 0 and 100: '; do
    [[ $guess == <0-100> ]] || continue
    (( ++attempts ))
    if (( guess == answer )); then
        print "Correct! Guesses taken: $attempts"
        break
    elif (( guess < answer )); then
        print 'Too low!'
    else
        print 'Too high!'
    fi
done
