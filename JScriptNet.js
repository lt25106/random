import System;

var answer : int = (new Random()).Next(101);
var attempts : int = 0;
while (true) {
    Console.Write("Guess a number between 0 and 100: ");
    var line : String = Console.ReadLine();
    if (line == null) break;
    if (!/^\d{1,3}$/.test(line)) continue;
    var guess : int = Int32.Parse(line);
    if (guess > 100) continue;
    attempts++;
    if (guess == answer) {
        Console.WriteLine("Correct! Guesses taken: " + attempts);
        break;
    }
    Console.WriteLine(guess < answer ? "Too low!" : "Too high!");
}
