import os
import rand

fn main() {
    answer := rand.intn(101) or { panic(err) }
    mut attempts := 0
    for {
        line := os.input('Guess 0 to 100: ')
        if line == '' { break }
        n := line.int()
        if n < 0 || n > 100 { continue }
        attempts++
        if n == answer {
            println('Correct! Guesses taken: ${attempts}')
            break
        }
        println(if n < answer { 'Too low!' } else { 'Too high!' })
    }
}
