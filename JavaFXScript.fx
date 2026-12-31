import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.lang.System;
import java.util.Random;

def reader = new BufferedReader(new InputStreamReader(System.in));
def answer = new Random().nextInt(101);
var attempts: Integer = 0;
while (true) {
    println("Guess a number between 0 and 100:");
    def line = reader.readLine();
    if (line == null) { break; }
    def guess = java.lang.Integer.parseInt(line);
    if (guess >= 0 and guess <= 100) {
        attempts++;
        if (guess == answer) {
            println("Correct! Guesses taken: {attempts}");
            break;
        }
        println(if (guess < answer) "Too low!" else "Too high!");
    }
}
