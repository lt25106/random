LOCAL lnAnswer, lnGuess, lnAttempts, lcInput, lcHint
lnAnswer = INT(RAND(-1) * 101)
lnAttempts = 0
lcHint = ""
DO WHILE .T.
    lcInput = ALLTRIM(INPUTBOX(lcHint + "Guess a number between 0 and 100:"))
    IF EMPTY(lcInput)
        EXIT
    ENDIF
    IF NOT EMPTY(CHRTRAN(lcInput, "0123456789", ""))
        LOOP
    ENDIF
    lnGuess = VAL(lcInput)
    IF lnGuess > 100
        LOOP
    ENDIF
    lnAttempts = lnAttempts + 1
    IF lnGuess = lnAnswer
        MESSAGEBOX("Correct! Guesses taken: " + TRANSFORM(lnAttempts))
        EXIT
    ENDIF
    lcHint = IIF(lnGuess < lnAnswer, "Too low! ", "Too high! ")
ENDDO
