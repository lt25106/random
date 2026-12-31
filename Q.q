/ Load in a q session and enter guess 50, etc.
answer:first 1?101
attempts:0
won:0b
guess:{[n]
  if[won;:"Game over."];
  if[not n in til 101;:"Enter an integer from 0 to 100."];
  attempts::attempts+1;
  if[n=answer;won::1b;:"Correct! Guesses taken: ",string attempts];
  $[n<answer;"Too low!";"Too high!"]
  }
