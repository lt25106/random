"""Run Brainfuck.bf with a random first byte and decimal console input."""

from pathlib import Path
from random import randrange
import sys


def inputs():
    yield randrange(101)
    for line in sys.stdin:
        value = line.strip()
        if value.isdecimal() and len(value) <= 3 and int(value) <= 100:
            yield int(value)
        else:
            print("Enter an integer from 0 to 100: ", end="", flush=True)


def run(program, data):
    stack, jumps = [], {}
    for i, command in enumerate(program):
        if command == "[":
            stack.append(i)
        elif command == "]":
            start = stack.pop()
            jumps[start], jumps[i] = i, start

    tape = bytearray(30000)
    pc = pos = 0
    while pc < len(program):
        command = program[pc]
        if command == ">":
            pos += 1
        elif command == "<":
            pos -= 1
        elif command == "+":
            tape[pos] = (tape[pos] + 1) % 256
        elif command == "-":
            tape[pos] = (tape[pos] - 1) % 256
        elif command == ".":
            print(chr(tape[pos]), end="", flush=True)
        elif command == ",":
            value = next(data, None)
            if value is None:
                return
            tape[pos] = value
        elif (command == "[" and not tape[pos]) or (command == "]" and tape[pos]):
            pc = jumps[pc]
        pc += 1


if __name__ == "__main__":
    run(Path(__file__).with_name("Brainfuck.bf").read_text(), inputs())
