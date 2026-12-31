using System;
class Program
{
    public static void Main()
    {
        let random = scope Random();
        int answer = random.Next(101);
        int attempts = 0;
        let line = scope String();
        while (true)
        {
            Console.Write("Guess 0 to 100: ");
            line.Clear();
            if (Console.ReadLine(line) case .Err) break;
            if (int.Parse(line) case .Ok(let n))
            {
                if (n < 0 || n > 100) continue;
                attempts++;
                if (n == answer)
                {
                    Console.WriteLine("Correct! Guesses taken: {}", attempts);
                    break;
                }
                Console.WriteLine(n < answer ? "Too low!" : "Too high!");
            }
        }
    }
}
