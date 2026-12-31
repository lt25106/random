Random.self_init();
let answer = Random.int(101);
let rec play = count => {
  print_string("Guess 0 to 100: ");
  flush(stdout);
  switch (int_of_string_opt(read_line())) {
  | Some(n) when n >= 0 && n <= 100 =>
    if (n == answer) {
      Printf.printf("Correct! Guesses taken: %d\n", count + 1)
    } else {
      print_endline(n < answer ? "Too low!" : "Too high!");
      play(count + 1)
    }
  | _ => play(count)
  }
};
play(0);
