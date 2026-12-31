Option Explicit
Dim answer, guesses, line, guess, digits
Randomize
answer = Int(Rnd * 101)
guesses = 0
Set digits = New RegExp
digits.Pattern = "^[0-9]{1,3}$"
Do
    WScript.StdOut.Write "Guess a number between 0 and 100: "
    If WScript.StdIn.AtEndOfStream Then Exit Do
    line = Trim(WScript.StdIn.ReadLine)
    If digits.Test(line) Then
        guess = CInt(line)
        If guess <= 100 Then
            guesses = guesses + 1
            If guess = answer Then
                WScript.Echo "Correct! Guesses taken: " & guesses
                Exit Do
            ElseIf guess < answer Then
                WScript.Echo "Too low!"
            Else
                WScript.Echo "Too high!"
            End If
        End If
    End If
Loop
