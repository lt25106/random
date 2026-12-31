SuperStrict
Import BRL.StandardIO
Import BRL.Random

SeedRnd MilliSecs()
Local answer:Int = Rand(0, 100)
Local attempts:Int = 0
Repeat
    Local line:String = Input("Guess a number between 0 and 100: ")
    If line = "" Then Exit
    Local guess:Int = Int(line)
    If guess < 0 Or guess > 100 Then Continue
    attempts :+ 1
    If guess = answer Then
        Print "Correct! Guesses taken: " + attempts
        Exit
    ElseIf guess < answer Then
        Print "Too low!"
    Else
        Print "Too high!"
    End If
Forever
