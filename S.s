guess.game <- function() {
    answer <- floor(runif(1, 0, 101))
    attempts <- 0
    repeat {
        line <- readline("Guess a number between 0 and 100: ")
        if (line == "") break
        guess <- as.numeric(line)
        if (is.na(guess) || guess < 0 || guess > 100 || guess != floor(guess)) next
        attempts <- attempts + 1
        if (guess == answer) {
            cat("Correct! Guesses taken:", attempts, "\n")
            break
        }
        if (guess < answer) cat("Too low!\n") else cat("Too high!\n")
    }
}
guess.game()
