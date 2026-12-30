import std/random
import strutils

randomize()

let ans = rand(1..100)
var
  guess: int
  att: int

while guess != ans:
  inc att
  echo("Guess a number between 1 and 100: ")
  guess = strutils.parseInt(readLine(stdin))
  if guess > ans:
    echo("Too high!")
  elif guess < ans:
    echo("Too low!")
  else:
    echo("You took ", att, " attempts.")