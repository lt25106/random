PROCEDURE Main()
   LOCAL nAnswer := hb_RandomInt( 0, 100 )
   LOCAL nAttempts := 0
   LOCAL cLine, nGuess
   DO WHILE .T.
      ACCEPT "Guess a number between 0 and 100: " TO cLine
      IF Empty( cLine )
         EXIT
      ENDIF
      nGuess := Val( cLine )
      IF nGuess < 0 .OR. nGuess > 100 .OR. nGuess != Int( nGuess )
         LOOP
      ENDIF
      nAttempts++
      IF nGuess == nAnswer
         ? "Correct! Guesses taken:", nAttempts
         EXIT
      ENDIF
      ? iif( nGuess < nAnswer, "Too low!", "Too high!" )
   ENDDO
RETURN
