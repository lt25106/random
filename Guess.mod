MODULE Guess;
FROM InOut IMPORT WriteString, WriteLn, ReadInt, WriteInt;
FROM Random IMPORT Randomize, RandomInt;
VAR answer, guess, attempts: INTEGER;
BEGIN
  Randomize;
  answer := RandomInt(101);
  attempts := 0;
  REPEAT
    WriteString('Guess a number between 0 and 100: ');
    ReadInt(guess);
    IF (guess >= 0) AND (guess <= 100) THEN
      INC(attempts);
      IF guess < answer THEN
        WriteString('Too low!')
      ELSIF guess > answer THEN
        WriteString('Too high!')
      ELSE
        WriteString('Correct! Guesses taken: ');
        WriteInt(attempts, 1)
      END;
      WriteLn
    END
  UNTIL guess = answer
END Guess.
