"""Console and random input for one-turn programs. Run with --list for dependencies."""
import argparse
import json
import os
from pathlib import Path
from secrets import randbelow
from shutil import which
from subprocess import run
from tempfile import TemporaryDirectory

ROOT = Path(__file__).resolve().parent
GAMES = json.loads((ROOT / "engines.json").read_text(encoding="utf-8"))
HINTS = ("Too low!", "Too high!", "Correct!")


def turn(game, answer, guess, count):
    # Only integers produced here are expanded, never raw terminal input.
    source = (ROOT / game["file"]).read_text(encoding="utf-8")
    for token, number in (("@A@", answer), ("@G@", guess), ("@N@", count)):
        source = source.replace(token, str(number))
    with TemporaryDirectory() as directory:
        work = Path(directory)
        path = work / game["file"][:-3]
        path.write_text(source, encoding="utf-8")

        env = os.environ.copy()
        env["NODE_PATH"] = os.pathsep.join([str(ROOT / "node_modules"), env.get("NODE_PATH", "")])
        for stage in ("cmd", "run"):
            if stage not in game:
                continue
            command = [part.replace("{file}", str(path)).replace("{root}", str(ROOT))
                       for part in game[stage]]
            if command[0].startswith("./"):
                command[0] = str(work / command[0])
            else:
                command[0] = which(command[0]) or command[0]
            result = run(command, cwd=work, input=game.get("stdin", ""), text=True,
                         capture_output=True, timeout=120, env=env)
            if result.returncode:
                raise RuntimeError((result.stderr or result.stdout)[-1500:])
        output = result.stdout + "\n" + result.stderr
        if "result" in game:
            output = (work / game["result"]).read_text(encoding="utf-8")
        if game["mode"] == "code":
            code = result.stdout.strip().splitlines()[-1].strip().replace("¯", "-").removesuffix("i32")
            return {"-1": HINTS[0], "1": HINTS[1], "0": HINTS[2]}[code]
        matches = [msg for msg in HINTS if msg in output]
        if len(matches) != 1:
            raise RuntimeError("Expected a single game hint. Output was " + output[-500:])
        return matches[0]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("language", nargs="?", choices=sorted(GAMES))
    parser.add_argument("--list", action="store_true")
    parser.add_argument("--test", action="store_true", help="check both hints, wins and endpoints")
    args = parser.parse_args()
    if args.list or not args.language:
        for name, game in sorted(GAMES.items()):
            print(name, " ".join(game["cmd"]))
        return
    game = GAMES[args.language]
    if args.test:
        for n, (a, g, expected) in enumerate(((100, 0, 0), (0, 100, 1),
                                               (0, 0, 2), (100, 100, 2), (31, 30, 0), (31, 32, 1)), 1):
            actual = turn(game, a, g, n)
            if actual != HINTS[expected]:
                raise RuntimeError(f"{a=}, {g=}: got {actual}, expected {HINTS[expected]}")
        print(args.language, "passed")
        return
    answer = randbelow(101)
    count = 0
    while True:
        try:
            value = input("Guess 0 to 100: ").strip()
        except EOFError:
            return
        if not value.isdecimal() or len(value) > 3 or int(value) > 100:
            print("Enter an integer from 0 to 100.")
            continue
        count += 1
        hint = turn(game, answer, int(value), count)
        print(hint)
        if hint == HINTS[2]:
            print("Guesses taken:", count)
            return


if __name__ == "__main__":
    from subprocess import TimeoutExpired
    try:
        main()
    except (OSError, RuntimeError, TimeoutExpired, KeyError, IndexError) as error:
        raise SystemExit(f"Game could not run: {error}")
