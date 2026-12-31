answer = random(100)
attempts = 0
while true
    see "Guess a number between 0 and 100: "
    give line
    if line = ""
        exit
    ok
    guess = number(line)
    if guess >= 0 and guess <= 100 and guess = floor(guess)
        attempts++
        if guess = answer
            see "Correct! Guesses taken: " + attempts + nl
            exit
        but guess < answer
            see "Too low!" + nl
        else
            see "Too high!" + nl
        ok
    ok
end
