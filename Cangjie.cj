import std.random.*
import std.console.*

main() {
    let rng = Random()
    let answer = rng.nextInt64(101)
    var attempts: Int64 = 0
    while (true) {
        print("Guess a number between 0 and 100: ")
        let line = Console.stdIn.readln() ?? ""
        if (line.isEmpty()) { break }
        let guess = Int64.tryParse(line) ?? -1
        if (guess < 0 || guess > 100) { continue }
        attempts++
        if (guess == answer) {
            println("Correct! Guesses taken: ${attempts}")
            break
        }
        if (guess < answer) { println("Too low!") }
        else { println("Too high!") }
    }
}
