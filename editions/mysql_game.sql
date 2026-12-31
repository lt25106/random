SET @target = FLOOR(RAND()*101), @tries = 0;
DELIMITER //
CREATE PROCEDURE number_game_guess(IN n INT)
BEGIN
  IF @target IS NULL THEN
    SELECT 'Start a new round by setting @target and @tries again' AS hint;
  ELSEIF n BETWEEN 0 AND 100 THEN
    SET @tries = @tries + 1;
    SELECT CASE WHEN n < @target THEN 'Too low!'
                WHEN n > @target THEN 'Too high!'
                ELSE 'Correct!' END AS hint, @tries AS attempts;
    IF n = @target THEN SET @target = NULL; END IF;
  END IF;
END//
DELIMITER ;
