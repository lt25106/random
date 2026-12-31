use IO;
use Random;
var rng = new randomStream(int);
const answer = rng.next(0, 100);
var count, guess: int;
writeln("Guess 0 to 100");
while read(guess) {
  if guess < 0 || guess > 100 then continue;
  count += 1;
  if guess == answer {
    writeln("Correct! Guesses taken: ", count);
    break;
  }
  writeln(if guess < answer then "Too low!" else "Too high!");
}
