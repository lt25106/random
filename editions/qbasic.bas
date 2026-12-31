DEFINT A-Z
Randomize Timer
answer = Int(Rnd * 101)
attempts = 0
Do
    Input "Guess 0 to 100: ", guess
    If guess >= 0 And guess <= 100 Then
        attempts = attempts + 1
        If guess = answer Then
            Print "Correct! Guesses taken: "; attempts
            Exit Do
        ElseIf guess < answer Then
            Print "Too low!"
        Else
            Print "Too high!"
        End If
    End If
Loop
