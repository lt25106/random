int answer = int(random(101)), attempts;
String digits = "", hint = "Guess 0 to 100";
boolean won;

void setup() {
  size(480, 180);
  textSize(24);
}

void draw() {
  background(24);
  text(hint, 20, 65);
  if (!won) text(digits + "_", 20, 120);
}

void keyPressed() {
  if (won) return;
  if (key >= '0' && key <= '9' && digits.length() < 3) digits += key;
  if (key == BACKSPACE && digits.length() > 0) digits = digits.substring(0, digits.length()-1);
  if (key != ENTER && key != RETURN || digits.isEmpty()) return;
  int n = int(digits);
  digits = "";
  if (n > 100) return;
  attempts++;
  won = n == answer;
  hint = won ? "Correct! Guesses taken: " + attempts : n < answer ? "Too low!" : "Too high!";
}
