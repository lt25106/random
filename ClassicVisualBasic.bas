Attribute VB_Name = "GuessingGame"
Option Explicit

Public Sub Main()
    Dim answer As Integer, guess As Integer, guesses As Long
    Dim entry As String, hint As String
    Randomize
    answer = Int(Rnd * 101)
    Do
        entry = Trim$(InputBox(hint & "Guess a number between 0 and 100:"))
        If entry = "" Then Exit Sub
        If Len(entry) <= 3 And Not (entry Like "*[!0-9]*") Then
            guess = CInt(entry)
            If guess <= 100 Then
                guesses = guesses + 1
                If guess = answer Then
                    MsgBox "Correct! Guesses taken: " & guesses
                    Exit Sub
                End If
                hint = IIf(guess < answer, "Too low! ", "Too high! ")
            End If
        End If
    Loop
End Sub
