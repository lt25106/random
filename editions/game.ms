try (destroyDialog guessingGame) catch()
rollout guessingGame "Guess 0 to 100" (
    local answer = random 0 100
    local attempts = 0
    spinner valueBox "Guess" range:[0,100,50] type:#integer
    button submit "Check"
    label hint "Enter a guess"
    on submit pressed do (
        attempts += 1
        if valueBox.value == answer then (
            hint.text = "Correct! Guesses taken: " + attempts as string
            submit.enabled = false
        ) else (
            hint.text = if valueBox.value < answer then "Too low!" else "Too high!"
        )
    )
)
createDialog guessingGame 300 120
