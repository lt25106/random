// Create event of an object in the starting room.
randomize();
var target_number = irandom(100);
var attempts = 0;
var hint = "Guess a number between 0 and 100.";
while (true) {
    var guess = get_integer(hint, -1);
    if (guess == -1) break;
    if (guess < 0 || guess > 100) continue;
    attempts++;
    if (guess == target_number) {
        show_message("Correct! Guesses taken: " + string(attempts));
        break;
    }
    hint = guess < target_number ? "Too low!" : "Too high!";
}
