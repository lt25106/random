type stream
type rl
@module("node:readline") external make: {"input": stream} => rl = "createInterface"
@scope("process") @val external stdin: stream = "stdin"
@send external on: (rl, string, string => unit) => unit = "on"
@send external close: rl => unit = "close"
@scope("Math") @val external random: unit => float = "random"
let target = (random() *. 101.0)->Int.fromFloat
let attempts = ref(0)
let won = ref(false)
let input = make({"input": stdin})
Console.log("Guess 0 to 100")
on(input, "line", line => {
  switch Int.fromString(line) {
  | Some(n) if !won.contents && n >= 0 && n <= 100 =>
    attempts.contents = attempts.contents + 1
    if n == target {
      won.contents = true
      Console.log("Correct! Guesses taken: " ++ Int.toString(attempts.contents))
      close(input)
    } else {
      Console.log(n < target ? "Too low!" : "Too high!")
    }
  | _ => ()
  }
})
