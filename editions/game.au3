Local $answer = Random(0, 100, 1), $count = 0, $hint = "Guess 0 to 100"
While True
    Local $line = InputBox("Guess the number", $hint)
    If @error Then ExitLoop
    If Not StringRegExp($line, "^\d{1,3}$") Then ContinueLoop
    Local $n = Int($line)
    If $n > 100 Then ContinueLoop
    $count += 1
    If $n = $answer Then
        MsgBox(0, "Win", "Correct! Guesses taken: " & $count)
        ExitLoop
    EndIf
    $hint = ($n < $answer) ? "Too low!" : "Too high!"
WEnd
