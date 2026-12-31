// The befunge93 package expects synchronous I/O callbacks.
const Befunge = require("befunge93")
const fs = require("node:fs")
const path = require("node:path")
const { randomInt } = require("node:crypto")

const game = new Befunge()
let first = true
game.onInput = () => {
  if (first) {
    first = false
    return String(randomInt(101))
  }
  const byte = Buffer.alloc(1)
  let line = ""
  while (fs.readSync(0, byte, 0, 1, null)) {
    if (byte[0] === 10) {
      if (/^\d+$/.test(line.trim()) && Number(line) <= 100) return line.trim()
      process.stdout.write("Enter an integer from 0 to 100: ")
      line = ""
    } else {
      line += String.fromCharCode(byte[0])
    }
  }
  process.exit(0)
}
game.onOutput = value => process.stdout.write(value)
const source = fs.readFileSync(path.join(__dirname, "Befunge.bf93"), "utf8")
game.run(source.replaceAll("\r", "")).then(() => console.log())
