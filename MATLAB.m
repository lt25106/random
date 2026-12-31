rng('shuffle');
answer = randi([0 100]);
guesses = 0;
while true
    line = input('Guess a number between 0 and 100: ', 's');
    if isempty(regexp(strtrim(line), '^[0-9]+$', 'once'))
        continue
    end
    guess = str2double(line);
    if guess > 100
        continue
    end
    guesses = guesses + 1;
    if guess == answer
        fprintf('Correct! Guesses taken: %d\n', guesses);
        break
    elseif guess < answer
        disp('Too low!')
    else
        disp('Too high!')
    end
end
