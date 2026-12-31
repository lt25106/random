#Requires AutoHotkey v2.0
answer := Random(0, 100)
tries := 0
hint := "Guess 0 to 100"
Loop {
    reply := InputBox(hint, "Guess the number")
    if reply.Result != "OK"
        break
    if !RegExMatch(reply.Value, "^\d{1,3}$") || reply.Value > 100
        continue
    n := Integer(reply.Value)
    tries++
    if n = answer {
        MsgBox "Correct! Guesses taken: " tries
        break
    }
    hint := n < answer ? "Too low!" : "Too high!"
}
