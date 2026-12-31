REPORT zguess.

PARAMETERS p_guess TYPE i.
DATA answer TYPE i.
DATA attempts TYPE i.

INITIALIZATION.
  answer = cl_abap_random_int=>create(
    seed = cl_abap_random=>seed( ) min = 0 max = 100 )->get_next( ).

AT SELECTION-SCREEN.
  CHECK sy-ucomm = 'ONLI'.
  IF p_guess NOT BETWEEN 0 AND 100.
    MESSAGE 'Enter an integer from 0 to 100.' TYPE 'E'.
  ENDIF.
  attempts = attempts + 1.
  IF p_guess < answer.
    MESSAGE 'Too low!' TYPE 'E'.
  ELSEIF p_guess > answer.
    MESSAGE 'Too high!' TYPE 'E'.
  ENDIF.

START-OF-SELECTION.
  WRITE: / 'Correct! Guesses taken:', attempts.
