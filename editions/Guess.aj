import java.util.Scanner;
import java.util.Random;

public aspect Guess {
    private int count;
    private int compare(int guess, int answer) {
        return Integer.compare(guess, answer);
    }
    before(): execution(int Guess.compare(int, int)) { count++; }

    public static void main(String[] args) {
        Scanner input = new Scanner(System.in);
        int answer = new Random().nextInt(101);
        Guess game = Guess.aspectOf();
        System.out.println("Guess 0 to 100:");
        while (input.hasNextInt()) {
            int n = input.nextInt();
            if (n < 0 || n > 100) continue;
            int result = game.compare(n, answer);
            if (result == 0) {
                System.out.println("Correct! Guesses taken: " + game.count);
                return;
            }
            System.out.println(result < 0 ? "Too low!" : "Too high!");
        }
    }
}
