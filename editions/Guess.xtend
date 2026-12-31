import java.util.Random
import java.util.Scanner

class Guess {
    def static void main(String[] args) {
        val target = new Random().nextInt(101)
        val input = new Scanner(System.in)
        var count = 0
        println("Guess 0 to 100")
        while (input.hasNextInt) {
            val n = input.nextInt
            if (n >= 0 && n <= 100) {
                count++
                if (n == target) {
                    println("Correct! Guesses taken: " + count)
                    return
                }
                println(if (n < target) "Too low!" else "Too high!")
            }
        }
    }
}
