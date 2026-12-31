PROGRAM GuessGame
VAR
    Start, Submit, LastStart, LastSubmit, Playing, Won : BOOL;
    Guess, Answer, Tick, Hint : INT;
    Attempts : DINT;
END_VAR

Tick := (Tick + 1) MOD 101;
IF Start AND NOT LastStart THEN
    Answer := Tick;
    Attempts := 0;
    Hint := 0;
    Playing := TRUE;
    Won := FALSE;
ELSIF Playing AND Submit AND NOT LastSubmit AND (Guess >= 0) AND (Guess <= 100) THEN
    Attempts := Attempts + 1;
    IF Guess < Answer THEN
        Hint := -1;
    ELSIF Guess > Answer THEN
        Hint := 1;
    ELSE
        Hint := 0;
        Won := TRUE;
        Playing := FALSE;
    END_IF;
END_IF;
LastStart := Start;
LastSubmit := Submit;
END_PROGRAM
