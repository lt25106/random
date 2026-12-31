5 dummy% = RND(-TIME)
10 answer% = RND(101) - 1
20 attempts% = 0
30 REPEAT
40   INPUT "Guess a number between 0 and 100: " guess%
50   IF guess% >= 0 AND guess% <= 100 THEN attempts% = attempts% + 1
60   IF guess% < answer% THEN PRINT "Too low!"
70   IF guess% > answer% THEN PRINT "Too high!"
80 UNTIL guess% = answer%
90 PRINT "Correct! Guesses taken: "; attempts%
100 END
