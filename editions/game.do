local target = runiformint(0, 100)
local attempts = 0
while 1 {
    display "Guess 0 to 100: " _request(userguess)
    local n = real("$userguess")
    if inrange(`n', 0, 100) {
        local ++attempts
        if `n' == `target' {
            display "Correct! Guesses taken: `attempts'"
            continue, break
        }
        display cond(`n' < `target', "Too low!", "Too high!")
    }
}
