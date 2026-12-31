-- SQL Server. Run once per session, then call EXEC #guess 50.
CREATE TABLE #game (answer int, attempts int);
INSERT INTO #game VALUES (FLOOR(RAND() * 101), 0);
GO
CREATE PROCEDURE #guess @value int
AS
BEGIN
    SET NOCOUNT ON;
    IF @value IS NULL OR @value NOT BETWEEN 0 AND 100
    BEGIN
        PRINT 'Enter an integer from 0 to 100.';
        RETURN;
    END;
    UPDATE #game SET attempts = attempts + 1;
    SELECT CASE WHEN @value < answer THEN 'Too low!'
                WHEN @value > answer THEN 'Too high!'
                ELSE 'Correct!' END AS hint, attempts
    FROM #game;
    UPDATE #game SET answer = FLOOR(RAND() * 101), attempts = 0
    WHERE answer = @value;
END;
GO
