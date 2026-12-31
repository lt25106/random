namespace Demo;

class Game
{
    private answer;
    private count = 0;
    private won = false;

    public function __construct()
    {
        let this->answer = random_int(0, 100);
    }

    public function guess(int n) -> string
    {
        if this->won { return "Game over."; }
        if n < 0 || n > 100 { return "Guess 0 to 100."; }
        let this->count = this->count + 1;
        if n == this->answer {
            let this->won = true;
            return "Correct! Guesses taken: " . this->count;
        }
        if n < this->answer { return "Too low!"; }
        return "Too high!";
    }
}
