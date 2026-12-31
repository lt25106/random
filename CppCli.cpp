using namespace System;

int main() {
    Random^ rng = gcnew Random();
    int answer = rng->Next(101);
    int attempts = 0;
    while (true) {
        Console::Write("Guess a number between 0 and 100: ");
        String^ line = Console::ReadLine();
        if (line == nullptr) break;
        int guess;
        if (!Int32::TryParse(line, guess) || guess < 0 || guess > 100) continue;
        ++attempts;
        if (guess == answer) {
            Console::WriteLine("Correct! Guesses taken: {0}", attempts);
            break;
        }
        if (guess < answer) Console::WriteLine("Too low!");
        else Console::WriteLine("Too high!");
    }
    return 0;
}
