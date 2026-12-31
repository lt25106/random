import taichi as ti
ti.init(arch=ti.cpu)

@ti.kernel
def pick() -> ti.i32:
    return ti.cast(ti.random() * 101, ti.i32)

@ti.kernel
def compare(value: ti.i32, target: ti.i32) -> ti.i32:
    return (value > target) - (value < target)

answer = pick()
attempts = 0
while True:
    try:
        guess = int(input("Guess 0 to 100: "))
    except EOFError:
        break
    except ValueError:
        continue
    if not 0 <= guess <= 100:
        continue
    attempts += 1
    hint = compare(guess, answer)
    if hint == 0:
        print("Correct! Guesses taken:", attempts)
        break
    print("Too low!" if hint < 0 else "Too high!")
