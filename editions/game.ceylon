import java.util { Random }

shared void game() {
    value answer = Random().nextInt(101);
    variable Integer tries = 0;
    print("Guess 0 to 100");
    while (exists line = process.readLine()) {
        if (exists n = parseInteger(line), 0 <= n <= 100) {
            tries++;
            if (n == answer) {
                print("Correct! Guesses taken: ``tries``");
                break;
            }
            print(n < answer then "Too low!" else "Too high!");
        }
    }
}
