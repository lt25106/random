// ConsoleApplication.Run event body
Var answer As Integer = System.Random.InRange(0, 100)
Var attempts As Integer = 0
Var digits As New RegEx
digits.SearchPattern = "^[0-9]{1,3}$"
Do
  Print("Guess a number between 0 and 100:")
  Var line As String = Input.Trim
  If line = "" Then Exit
  If digits.Search(line) Is Nil Then Continue
  Var guess As Integer = Integer.FromString(line)
  If guess > 100 Then Continue
  attempts = attempts + 1
  If guess = answer Then
    Print("Correct! Guesses taken: " + attempts.ToString)
    Exit
  ElseIf guess < answer Then
    Print("Too low!")
  Else
    Print("Too high!")
  End If
Loop
Return 0
