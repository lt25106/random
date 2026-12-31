answer = randi(101) - 1;
attempts = 0;
while true
  line = input("Guess 0 to 100: ", "s");
  n = str2double(line);
  if (!isfinite(n) || n < 0 || n > 100 || fix(n) != n)
    continue;
  endif
  attempts += 1;
  if (n == answer)
    printf("Correct! Guesses taken: %d\n", attempts);
    break;
  endif
  disp(ifelse(n < answer, "Too low!", "Too high!"));
endwhile
