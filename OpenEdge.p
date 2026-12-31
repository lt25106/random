DEFINE VARIABLE answer AS INTEGER NO-UNDO.
DEFINE VARIABLE attempts AS INTEGER INITIAL 0 NO-UNDO.
DEFINE VARIABLE guess AS INTEGER NO-UNDO.
answer = RANDOM(0, 100).
REPEAT:
    UPDATE guess LABEL "Guess a number between 0 and 100" FORMAT ">>9".
    IF guess = ? OR guess < 0 OR guess > 100 THEN NEXT.
    attempts = attempts + 1.
    IF guess = answer THEN DO:
        MESSAGE "Correct! Guesses taken:" attempts VIEW-AS ALERT-BOX.
        LEAVE.
    END.
    IF guess < answer THEN MESSAGE "Too low!" VIEW-AS ALERT-BOX.
    ELSE MESSAGE "Too high!" VIEW-AS ALERT-BOX.
END.
