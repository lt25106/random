MODULE Guess;
IMPORT In, Out;
PROCEDURE Play*;
VAR answer, n, count: INTEGER;
BEGIN
  In.Open; In.Int(answer); count := 0;
  REPEAT
    Out.String("Guess 0 to 100: ");
    In.Int(n); INC(count);
    IF n < answer THEN Out.String("Too low!")
    ELSIF n > answer THEN Out.String("Too high!")
    ELSE Out.String("Correct! Guesses taken: "); Out.Int(count, 1)
    END;
    Out.Ln
  UNTIL n = answer
END Play;
END Guess.
