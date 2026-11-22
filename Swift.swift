let ans = Int.random(in: 1...100)
var count = 1;
while true {
  print("Guess the number between 1 and 100: ")
  if let tguess = readLine(), let guess = Int(tguess) {
    if guess < ans {
        print("Too low!")
    } else if guess > ans {
        print("Too high!")
    } else {
        print("Correct! Guesses taken:",count)
      break
    }
  }
  count += 1
}
