var answer, n, count : int
randint (answer, 0, 100)
count := 0
loop
    put "Guess 0 to 100: " ..
    get n
    count += 1
    exit when n = answer
    if n < answer then
        put "Too low!"
    else
        put "Too high!"
    end if
end loop
put "Correct! Guesses taken: ", count
