readline = require 'node:readline'
answer = Math.floor (Math.random! * 101)
attempts = 0
lines = readline.createInterface input: process.stdin
console.log 'Guess a number from 0 to 100'
lines.on 'line', (line) ->
  return if lines.closed or not /^\d+$/.test line
  guess = Number line
  return if guess > 100
  attempts += 1
  if guess == answer
    console.log "Correct! Guesses taken: #attempts"
    lines.close!
  else
    console.log if guess < answer then 'Too low!' else 'Too high!'
