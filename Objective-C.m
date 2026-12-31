#include <objc/Object.h>
#include <stdio.h>
#include <stdlib.h>

@interface GuessingGame : Object
+ (void)play;
@end

@implementation GuessingGame
+ (void)play {
    int answer = arc4random_uniform(101);
    int guesses = 0;
    char line[128], extra;
    long guess;
    for (;;) {
        printf("Guess a number between 0 and 100: ");
        fflush(stdout);
        if (!fgets(line, sizeof line, stdin)) break;
        if (sscanf(line, "%ld %c", &guess, &extra) != 1 || guess < 0 || guess > 100)
            continue;
        guesses++;
        if (guess == answer) {
            printf("Correct! Guesses taken: %d\n", guesses);
            break;
        }
        puts(guess < answer ? "Too low!" : "Too high!");
    }
}
@end

int main(void) {
    [GuessingGame play];
    return 0;
}
