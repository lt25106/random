-- SQLite: .read SQL.sql, then INSERT INTO guesses VALUES (50);
DROP TRIGGER IF EXISTS temp.check_guess;
DROP VIEW IF EXISTS temp.guesses;
DROP TABLE IF EXISTS temp.game;

CREATE TEMP TABLE game (answer INTEGER, attempts INTEGER, hint TEXT);
INSERT INTO game VALUES (abs(random() % 101), 0, 'Guess a number between 0 and 100');
CREATE TEMP VIEW guesses (guess) AS SELECT NULL WHERE 0;

CREATE TEMP TRIGGER check_guess INSTEAD OF INSERT ON guesses
BEGIN
    SELECT CASE WHEN typeof(NEW.guess) != 'integer' OR NEW.guess NOT BETWEEN 0 AND 100
        THEN RAISE(ABORT, 'Enter an integer from 0 to 100.') END;
    UPDATE game SET attempts = attempts + 1,
        hint = CASE WHEN NEW.guess < answer THEN 'Too low!'
                    WHEN NEW.guess > answer THEN 'Too high!'
                    ELSE 'Correct!' END
    WHERE hint != 'Correct!';
END;
SELECT hint, attempts FROM game;
