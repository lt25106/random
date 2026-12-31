ans = rand(1:100)
count = 1
while true
    print("Guess the number from 1 to 100: ")
    guess = parse(Int, readline())
    if guess < ans
        println("Too low!")
    elseif guess > ans
        println("Too high!")
    else
        println("Correct! Guesses taken: $count")
        break
    end
    global count += 1
end
