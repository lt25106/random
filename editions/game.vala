void main () {
    int answer = Random.int_range (0, 101);
    int tries = 0;
    while (true) {
        stdout.printf ("Guess 0 to 100: ");
        string? line = stdin.read_line ();
        if (line == null) break;
        int n;
        if (!int.try_parse (line, out n) || n < 0 || n > 100) continue;
        tries++;
        if (n == answer) {
            stdout.printf ("Correct! Guesses taken: %d\n", tries);
            break;
        }
        stdout.printf (n < answer ? "Too low!\n" : "Too high!\n");
    }
}
