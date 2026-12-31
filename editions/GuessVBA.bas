Option Explicit
Public Sub PlayGuess()
    Dim target As Long, tries As Long, n As Long
    Dim s As String, prompt As String
    Randomize
    target = Int(Rnd * 101)
    prompt = "Guess 0 to 100"
    Do
        s = InputBox(prompt)
        If s = "" Then Exit Sub
        If Len(s) <= 3 And Not (s Like "*[!0-9]*") Then
            n = CLng(s)
            If n <= 100 Then
                tries = tries + 1
                If n = target Then
                    MsgBox "Correct! Guesses taken: " & tries
                    Exit Sub
                End If
                prompt = IIf(n < target, "Too low!", "Too high!")
            End If
        End If
    Loop
End Sub
