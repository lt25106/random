class Game {
    static function main() {
        var answer = Std.random(101);
        var count = 0;
        while (true) {
            Sys.print("Guess 0 to 100: ");
            var n = Std.parseInt(Sys.stdin().readLine());
            if (n == null || n < 0 || n > 100) continue;
            count++;
            if (n == answer) {
                Sys.println('Correct! Guesses taken: $count');
                break;
            }
            Sys.println(n < answer ? "Too low!" : "Too high!");
        }
    }
}
