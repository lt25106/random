answer = randomInteger (0, 100)
tries = 0
repeat
    beginPause: "Guess 0 to 100"
        integer: "Guess", 50
    clicked = endPause: "Check", 1
    tries += 1
    if guess < answer
        writeInfoLine: "Too low!"
    elsif guess > answer
        writeInfoLine: "Too high!"
    endif
until guess = answer
writeInfoLine: "Correct! Guesses taken: ", tries
