rand("seed", getdate("s"));
answer = floor(rand() * 101);
attempts = 0;
while %t
    line = input("Guess 0 to 100: ", "string");
    n = strtod(line);
    if isnan(n) | n < 0 | n > 100 | floor(n) <> n then continue; end
    attempts = attempts + 1;
    if n == answer then
        mprintf("Correct! Guesses taken: %d\n", attempts);
        break;
    elseif n < answer then
        disp("Too low!");
    else
        disp("Too high!");
    end
end
