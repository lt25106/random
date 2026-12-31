-- Oracle SQL*Plus: run @PLSQL once per guess in the same session.
-- Initialize the two bind variables as shown in the README.
ACCEPT guess NUMBER PROMPT 'Guess a number between 0 and 100: '
DECLARE
    n NUMBER := &guess;
BEGIN
    IF :answer IS NULL THEN
        :answer := TRUNC(DBMS_RANDOM.VALUE(0, 101));
        :attempts := 0;
    END IF;
    IF n != TRUNC(n) OR n NOT BETWEEN 0 AND 100 THEN
        DBMS_OUTPUT.PUT_LINE('Enter an integer from 0 to 100.');
        RETURN;
    END IF;
    :attempts := :attempts + 1;
    IF n = :answer THEN
        DBMS_OUTPUT.PUT_LINE('Correct! Guesses taken: ' || :attempts);
        :answer := NULL;
    ELSIF n < :answer THEN
        DBMS_OUTPUT.PUT_LINE('Too low!');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Too high!');
    END IF;
END;
/
