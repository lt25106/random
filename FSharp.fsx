open System

let answer = Random().Next(101)

let rec play attempts =
    printf "Guess a number between 0 and 100: "
    match Console.ReadLine() with
    | null -> ()
    | line ->
        match Int32.TryParse line with
        | true, guess when guess = answer ->
            printfn "Correct! Guesses taken: %d" (attempts + 1)
        | true, guess when guess >= 0 && guess <= 100 ->
            printfn "%s" (if guess < answer then "Too low!" else "Too high!")
            play (attempts + 1)
        | _ -> play attempts

play 0
