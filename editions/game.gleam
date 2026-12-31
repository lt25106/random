import gleam/int
import gleam/io
import gleam/string
import gleam/erlang

pub fn main() {
  play(int.random(101), 0)
}

fn play(answer: Int, count: Int) -> Nil {
  case erlang.get_line("Guess 0 to 100: ") {
    Error(_) -> Nil
    Ok(line) ->
      case int.parse(string.trim(line)) {
        Ok(n) if n == answer -> io.println("Correct! Guesses taken: " <> int.to_string(count + 1))
        Ok(n) if n >= 0 && n <= 100 -> {
          case n < answer {
            True -> io.println("Too low!")
            False -> io.println("Too high!")
          }
          play(answer, count + 1)
        }
        _ -> play(answer, count)
      }
  }
}
