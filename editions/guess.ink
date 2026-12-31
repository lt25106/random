VAR answer = 0
VAR n = 50
VAR attempts = 0
~ answer = RANDOM(0,100)
-> play

=== play ===
Your guess is {n}.
+ {n >= 10} [Subtract 10]
    ~ n = n - 10
    -> play
+ {n > 0} [Subtract 1]
    ~ n = n - 1
    -> play
+ {n < 100} [Add 1]
    ~ n = n + 1
    -> play
+ {n <= 90} [Add 10]
    ~ n = n + 10
    -> play
+ [Submit]
    ~ attempts++
    { n == answer:
        Correct! Guesses taken: {attempts}
        -> END
    }
    {n < answer:Too low!|Too high!}
    -> play
