function prompt() {
    printf "Guess a number between 0 and 100: "
    fflush()
}

BEGIN {
    srand()
    answer = int(rand() * 101)
    prompt()
}

{
    if ($0 !~ /^[[:space:]]*[0-9]+[[:space:]]*$/ || $0 + 0 > 100) {
        print "Enter an integer from 0 to 100."
    } else {
        guess = $0 + 0
        guesses++
        if (guess == answer) {
            print "Correct!"
            print "Guesses taken:", guesses
            exit
        }
        print (guess < answer ? "Too low!" : "Too high!")
    }
    prompt()
}
