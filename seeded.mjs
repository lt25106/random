// Supply a hidden first line to languages without a random number function.
import { spawn } from "node:child_process"
import { randomInt } from "node:crypto"

const [command, ...args] = process.argv.slice(2)
const child = spawn(command, args, { stdio: ["pipe", "inherit", "inherit"] })
child.on("error", error => {
  console.error(error.message)
  process.exitCode = 1
})
child.stdin.on("error", error => {
  if (error.code !== "EPIPE") throw error
})
child.stdin.write(randomInt(101) + "\n")
process.stdin.pipe(child.stdin)
child.on("close", code => {
  process.stdin.unpipe(child.stdin)
  process.stdin.pause()
  process.exitCode = code ?? 1
})
