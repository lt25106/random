mob/verb/Guess()
    var/secret = rand(0, 100)
    var/tries = 0
    var/hint = "Guess 0 to 100"
    while (1)
        var/n = input(src, hint) as null|num
        if (isnull(n)) return
        if (n < 0 || n > 100 || n != round(n)) continue
        tries++
        if (n == secret)
            src << "Correct! Guesses taken: [tries]"
            return
        hint = n < secret ? "Too low!" : "Too high!"
