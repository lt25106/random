// @flow
import { createInterface } from 'node:readline'
const answer /*: number */ = Math.floor(Math.random() * 101)
let attempts /*: number */ = 0
const lines = createInterface({ input: process.stdin })
console.log('Guess a number from 0 to 100')
for await (const line of lines) {
  const guess /*: number */ = Number(line)
  if (!line.trim() || !Number.isInteger(guess) || guess < 0 || guess > 100) continue
  attempts++
  if (guess === answer) {
    console.log('Correct! Guesses taken: ' + attempts)
    break
  }
  console.log(guess < answer ? 'Too low!' : 'Too high!')
}
