import Lean

def main : IO Unit := do
  let answer ← IO.rand 0 100
  let stdin ← IO.getStdin
  let mut count := 1
  repeat
    IO.print "Guess the number between 0 and 100: "
    let line ← stdin.getLine
    let some guess := line.trimAscii.toString.toNat? | continue
    if guess < answer then
      IO.println "Too low!"
    else if guess > answer then
      IO.println "Too high!"
    else
      IO.println s!"Correct! Guesses taken: {count}"
      break
    count := count + 1
