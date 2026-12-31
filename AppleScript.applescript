set targetNumber to random number from 0 to 100
set attempts to 0
set hint to "Guess a number between 0 and 100."
repeat
    set entered to text returned of (display dialog hint default answer "")
    try
        set guess to entered as integer
        if guess ≥ 0 and guess ≤ 100 then
            set attempts to attempts + 1
            if guess = targetNumber then
                display dialog "Correct! Guesses taken: " & attempts buttons {"OK"}
                exit repeat
            else if guess < targetNumber then
                set hint to "Too low! Try again."
            else
                set hint to "Too high! Try again."
            end if
        end if
    on error number -1700
        set hint to "Enter an integer from 0 to 100."
    end try
end repeat
