var answer = Math.floor(Math.random() * 101);
var attempts = 0;
while (true) {
    WScript.StdOut.Write("Guess a number between 0 and 100: ");
    if (WScript.StdIn.AtEndOfStream) break;
    var line = WScript.StdIn.ReadLine();
    if (!/^\d+$/.test(line) || Number(line) > 100) continue;
    var guess = Number(line);
    attempts++;
    if (guess === answer) {
        WScript.Echo("Correct! Guesses taken: " + attempts);
        break;
    }
    WScript.Echo(guess < answer ? "Too low!" : "Too high!");
}
