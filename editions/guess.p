#include <core>
#include <console>

main() {
    new target = random(101);
    new count = 0;
    for (;;) {
        print("Guess 0 to 100: ");
        new n = getvalue();
        if (n < 0 || n > 100) continue;
        count++;
        if (n == target) {
            printf("Correct! Guesses taken: %d\n", count);
            break;
        }
        if (n < target) print("Too low!\n");
        else print("Too high!\n");
    }
}
