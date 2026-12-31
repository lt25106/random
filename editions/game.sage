from sage.misc.prandom import randint

answer = randint(0, 100)
attempts = 0
while True:
    try:
        guess = Integer(input("Guess 0 to 100: "))
    except EOFError:
        break
    except (ValueError, TypeError):
        continue
    if not 0 <= guess <= 100:
        continue
    attempts += 1
    if guess == answer:
        print("Correct! Guesses taken:", attempts)
        break
    print("Too low!" if guess < answer else "Too high!")
