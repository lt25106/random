import { createInterface } from "node:readline"

const answer = Math.floor(Math.random() * 101)
let guesses = 0

function parseGuess(line: string): number | undefined {
  const input = line.trim()
  if (!/^\d+$/.test(input)) return undefined
  const value = Number(input)
  return value <= 100 ? value : undefined
}

const lines = createInterface({ input: process.stdin, crlfDelay: Infinity })
const prompt = "Guess a number between 0 and 100: "
process.stdout.write(prompt)

for await (const line of lines) {
  const guess = parseGuess(line)
  if (guess === undefined) {
    console.log("Enter an integer from 0 to 100.")
  } else {
    guesses++
    if (guess === answer) {
      console.log("Correct!")
      console.log("Guesses taken:", guesses)
      break
    }
    console.log(guess < answer ? "Too low!" : "Too high!")
  }
  process.stdout.write(prompt)
}
