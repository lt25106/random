include std/get.e
integer answer = rand(101) - 1
integer attempts = 0
while 1 do
    integer n = prompt_number("Guess 0 to 100: ", {0, 100})
    attempts += 1
    if n = answer then
        printf(1, "Correct! Guesses taken: %d\n", attempts)
        exit
    elsif n < answer then
        puts(1, "Too low!\n")
    else
        puts(1, "Too high!\n")
    end if
end while
