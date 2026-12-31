#!/bin/sh
answer=$(awk 'BEGIN { srand(); print int(rand() * 101) }')
attempts=0
while printf 'Guess a number between 0 and 100: ' && read -r guess; do
    case "$guess" in
        ''|*[!0-9]*|????*) continue ;;
    esac
    [ "$guess" -le 100 ] || continue
    attempts=$((attempts + 1))
    if [ "$guess" -eq "$answer" ]; then
        echo "Correct! Guesses taken: $attempts"
        break
    elif [ "$guess" -lt "$answer" ]; then
        echo 'Too low!'
    else
        echo 'Too high!'
    fi
done
