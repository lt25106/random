answer := Random value(0, 101) floor
attempts := 0
loop(
    line := File standardInput readLine("Guess a number between 0 and 100: ")
    if(line == nil, break)
    guess := line asNumber
    if(guess >= 0 and guess <= 100 and guess == guess floor,
        attempts = attempts + 1
        if(guess == answer,
            writeln("Correct! Guesses taken: ", attempts)
            break
        )
        writeln(if(guess < answer, "Too low!", "Too high!"))
    )
)
