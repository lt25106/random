void main() {
    print("Enter a seed, or use another player to choose one:\n");
    uint seed = parseUInt(getInput());
    uint answer = (seed * 1664525 + 1013904223) % 101;
    uint attempts = 0;
    while (true) {
        print("Guess 0 to 100: ");
        uint n = parseUInt(getInput());
        if (n > 100) continue;
        attempts++;
        if (n == answer) {
            print("Correct! Guesses taken: " + attempts + "\n");
            return;
        }
        print(n < answer ? "Too low!\n" : "Too high!\n");
    }
}
