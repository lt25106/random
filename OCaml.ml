let rec ask_guess ans count =
  print_string "Guess the number between 1 and 100: ";
  flush stdout;
  let guess = read_int () in
  if guess < ans then begin
    print_endline "Too low!";
    ask_guess ans (count + 1)
  end else if guess > ans then begin
    print_endline "Too high!";
    ask_guess ans (count + 1)
  end else
    Printf.printf "Correct! You took %d guesses." count

let () =
  Random.self_init ();
  let ans = Random.int 100 + 1 in
  ask_guess ans 1
