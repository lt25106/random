label start:
    $ answer = renpy.random.randint(0, 100)
    $ attempts = 0
    while True:
        $ line = renpy.input("Guess 0 to 100", allow="0123456789", length=3)
        if line and int(line) <= 100:
            $ attempts += 1
            if int(line) == answer:
                "Correct! Guesses taken: [attempts]"
                return
            elif int(line) < answer:
                "Too low!"
            else:
                "Too high!"
