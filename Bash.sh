#!/usr/bin/env bash
answer=$((RANDOM % 101))
attempts=0
while read -r -p "Guess a number between 0 and 100: " guess; do
    [[ $guess =~ ^[0-9]{1,3}$ ]] || continue
    guess=$((10#$guess))
    (( guess <= 100 )) || continue
    (( ++attempts ))
    if (( guess == answer )); then
        echo "Correct! Guesses taken: $attempts"
        break
    elif (( guess < answer )); then
        echo "Too low!"
    else
        echo "Too high!"
    fi
done
