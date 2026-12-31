Red [Title: "Guess 0 to 100"]
random/seed now/precise
answer: (random 101) - 1
tries: 0
forever [
    n: attempt [to integer! ask "Guess 0 to 100: "]
    if all [integer? n n >= 0 n <= 100] [
        tries: tries + 1
        if n = answer [print ["Correct! Guesses taken:" tries] break]
        print either n < answer ["Too low!"]["Too high!"]
    ]
]
