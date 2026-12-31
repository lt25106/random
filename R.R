answer <- sample(0:100, 1)
guesses <- 0
input <- file("stdin", "r")
repeat {
  cat("Guess a number between 0 and 100: ")
  line <- readLines(input, n = 1, warn = FALSE)
  if (!length(line)) break
  guess <- suppressWarnings(as.numeric(line))
  if (!is.finite(guess) || guess < 0 || guess > 100 || guess != floor(guess)) next
  guesses <- guesses + 1
  if (guess == answer) {
    cat("Correct! Guesses taken:", guesses, "\n")
    break
  }
  cat(if (guess < answer) "Too low!\n" else "Too high!\n")
}
close(input)
