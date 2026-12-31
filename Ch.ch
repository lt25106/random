#include <stdio.h>
#include <stdlib.h>
#include <time.h>

srand((unsigned int)time(NULL));
int answer = rand() % 101;
int attempts = 0;
int guess;
while (1) {
    printf("Guess a number between 0 and 100: ");
    if (scanf("%d", &guess) != 1) break;
    if (guess < 0 || guess > 100) continue;
    ++attempts;
    if (guess == answer) {
        printf("Correct! Guesses taken: %d\n", attempts);
        break;
    }
    puts(guess < answer ? "Too low!" : "Too high!");
}
