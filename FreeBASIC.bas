Randomize Timer
Dim As Integer answer = Int(Rnd * 101), guess, attempts = 0
Do
    Input "Guess a number between 0 and 100: ", guess
    If guess < 0 OrElse guess > 100 Then Continue Do
    attempts += 1
    If guess = answer Then
        Print "Correct! Guesses taken: "; attempts
        Exit Do
    ElseIf guess < answer Then
        Print "Too low!"
    Else
        Print "Too high!"
    End If
Loop
