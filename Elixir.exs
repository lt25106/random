defmodule GuessingGame do
  def play(answer, attempts) do
    case IO.gets("Guess a number between 0 and 100: ") do
      :eof -> :ok
      line ->
        case Integer.parse(String.trim(line)) do
          {^answer, ""} -> IO.puts("Correct! Guesses taken: #{attempts + 1}")
          {guess, ""} when guess in 0..100 ->
            IO.puts(if guess < answer, do: "Too low!", else: "Too high!")
            play(answer, attempts + 1)
          _ -> play(answer, attempts)
        end
    end
  end
end

GuessingGame.play(Enum.random(0..100), 0)
