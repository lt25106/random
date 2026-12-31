OpenConsole()
Define answer.i = Random(100), tries.i, guess.i, line.s
Repeat
  Print("Guess 0 to 100: ")
  line = Input()
  If line = "" : Break : EndIf
  guess = Val(line)
  If guess < 0 Or guess > 100 : Continue : EndIf
  tries + 1
  If guess = answer
    PrintN("Correct! Guesses taken: " + Str(tries))
    Break
  ElseIf guess < answer
    PrintN("Too low!")
  Else
    PrintN("Too high!")
  EndIf
ForEver
CloseConsole()
