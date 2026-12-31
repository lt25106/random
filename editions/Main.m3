MODULE Main;
IMPORT IO, Random;
VAR
  rng := NEW(Random.Default).init();
  answer := rng.integer(0, 100);
  guess, tries: INTEGER := 0;
BEGIN
  REPEAT
    IO.Put("Guess 0 to 100: ");
    guess := IO.GetInt();
    INC(tries);
    IF guess < answer THEN IO.Put("Too low!\n")
    ELSIF guess > answer THEN IO.Put("Too high!\n")
    END;
  UNTIL guess = answer;
  IO.Put("Correct! Guesses taken: ");
  IO.PutInt(tries);
  IO.Put("\n");
END Main.
