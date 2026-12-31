terra compare(n : int, answer : int) : int
    if n < answer then return -1 end
    if n > answer then return 1 end
    return 0
end

math.randomseed(os.time())
local answer, count = math.random(0, 100), 0
print("Guess 0 to 100")
for line in io.lines() do
    local guess = tonumber(line)
    if guess and guess >= 0 and guess <= 100 then
        count = count + 1
        local result = compare(guess, answer)
        if result == 0 then print("Correct! Guesses taken:", count); break end
        print(result < 0 and "Too low!" or "Too high!")
    end
end
