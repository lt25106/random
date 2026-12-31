int main() {
    int target = random(101);
    int count = 0;
    while (1) {
        write("Guess 0 to 100: ");
        string line = Stdio.stdin->gets();
        if (!line) break;
        int n = (int)line;
        if (n < 0 || n > 100) continue;
        count++;
        if (n == target) {
            write("Correct! Guesses taken: %d\n", count);
            break;
        }
        write(n < target ? "Too low!\n" : "Too high!\n");
    }
    return 0;
}
