SeedRnd MilliSecs()
answer = Rand(0,100)
tries = 0
Repeat
    n = Int(Input("Guess 0 to 100: "))
    tries = tries + 1
    If n < answer Then Print "Too low!"
    If n > answer Then Print "Too high!"
Until n = answer
Print "Correct! Guesses taken: " + tries
WaitKey
