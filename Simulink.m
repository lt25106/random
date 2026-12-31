function [hint, attempts, won] = game(guess, submit, randomValue)
% MATLAB Function block. A rising edge records one guess.
persistent answer count lastSubmit result finished
if isempty(count)
    answer = floor(randomValue * 101);
    count = 0;
    lastSubmit = false;
    result = 0;
    finished = false;
end
if submit && ~lastSubmit && ~finished && guess >= 0 && guess <= 100 && guess == floor(guess)
    count = count + 1;
    result = sign(guess - answer);
    finished = result == 0;
end
lastSubmit = logical(submit);
hint = result;
attempts = count;
won = finished;
end
