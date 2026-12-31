(* Caml Light uses a double underscore for module qualification. *)
random__init (read_int ());;
let answer = random__int 101;;
let rec play attempts =
  print_string "Guess a number between 0 and 100: ";
  flush std_out;
  let guess = read_int () in
  if guess < 0 or guess > 100 then play attempts
  else if guess = answer then begin
    print_string "Correct! Guesses taken: ";
    print_int (attempts + 1);
    print_newline ()
  end else begin
    print_endline (if guess < answer then "Too low!" else "Too high!");
    play (attempts + 1)
  end;;
play 0;;
