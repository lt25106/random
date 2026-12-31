REBOL [Title: "Guess the number"]
random/seed now/precise
secret: subtract random 101 1
count: 0
until [
    guess: attempt [to-integer ask "Guess 0 to 100: "]
    if integer? guess [
        count: count + 1
        case [
            guess < secret [print "Too low!"]
            guess > secret [print "Too high!"]
        ]
    ]
    guess = secret
]
print ["Correct! Guesses taken:" count]
