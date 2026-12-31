public class GuessingGame {
    private Integer answer = Math.mod(Math.abs(Crypto.getRandomInteger() / 2), 101);
    private Integer attempts = 0;
    public Boolean won { get; private set; }
    public Integer entry { get; set; }
    public String hint { get; private set; }

    public GuessingGame() {
        won = false;
    }

    public PageReference submit() {
        hint = guess(entry);
        entry = null;
        return null;
    }

    public String guess(Integer n) {
        if (won) return 'Game over.';
        if (n == null || n < 0 || n > 100) return 'Guess from 0 to 100.';
        attempts++;
        if (n == answer) {
            won = true;
            return 'Correct! Guesses taken: ' + attempts;
        }
        return n < answer ? 'Too low!' : 'Too high!';
    }
}
