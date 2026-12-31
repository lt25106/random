<?php
$answer = random_int(0, 100);
$guesses = 0;
while (true) {
    echo "Guess a number between 0 and 100: ";
    $line = fgets(STDIN);
    if ($line === false) break;
    $input = trim($line);
    if (!preg_match('/^[0-9]+$/', $input) || (int)$input > 100) continue;
    $guess = (int)$input;
    $guesses++;
    if ($guess === $answer) {
        echo "Correct! Guesses taken: $guesses\n";
        break;
    }
    echo $guess < $answer ? "Too low!\n" : "Too high!\n";
}
