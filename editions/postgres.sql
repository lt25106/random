CREATE TEMP TABLE number_game AS
SELECT floor(random() * 101)::integer AS target, 0 AS attempts;

CREATE FUNCTION pg_temp.guess(n integer) RETURNS text LANGUAGE plpgsql AS $$
DECLARE
    state pg_temp.number_game%ROWTYPE;
BEGIN
    IF n IS NULL OR n NOT BETWEEN 0 AND 100 THEN
        RETURN 'Enter an integer from 0 to 100.';
    END IF;
    UPDATE pg_temp.number_game SET attempts = attempts + 1 RETURNING * INTO state;
    IF n = state.target THEN
        UPDATE pg_temp.number_game SET target = floor(random() * 101), attempts = 0;
        RETURN format('Correct! Guesses taken: %s', state.attempts);
    END IF;
    RETURN CASE WHEN n < state.target THEN 'Too low!' ELSE 'Too high!' END;
END;
$$;
