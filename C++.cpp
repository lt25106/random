#include <iostream>
#include <cstdlib>
#include <ctime>
using namespace std;
int main() {
  srand(time(nullptr));
  int answer = rand() % 101;
  int count = 1;
  while (true) {
    cout << "Guess the number between 0 and 100: ";
    int guess;
    if (!(cin >> guess)) break;
    if (guess < answer)
      cout << "Too low\n";
    else if (guess > answer)
      cout << "Too high\n";
    else {
      cout << "Correct! Guesses taken: " << count;
      break;
    }
    count++;
  }
}
