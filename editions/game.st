| answer count n |
answer := (Random new next * 101) truncated.
count := 0.
[
    stdout nextPutAll: 'Guess 0 to 100: '; flush.
    n := stdin nextLine asInteger.
    count := count + 1.
    n < answer ifTrue: [ 'Too low!' displayNl ].
    n > answer ifTrue: [ 'Too high!' displayNl ].
    n = answer
] whileFalse.
('Correct! Guesses taken: ', count printString) displayNl.
