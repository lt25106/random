long answer;
unsigned long attempts = 0;
bool won = false;

void setup() {
  Serial.begin(9600);
  randomSeed(analogRead(A0) ^ micros());
  answer = random(101);
  Serial.println("Guess 0 to 100");
}

void loop() {
  if (won || !Serial.available()) return;
  String line = Serial.readStringUntil('\n');
  line.trim();
  if (!line.length() || line.length() > 3) return;
  for (unsigned i = 0; i < line.length(); ++i)
    if (!isDigit(line[i])) return;
  long n = line.toInt();
  if (n > 100) return;
  ++attempts;
  won = n == answer;
  if (won) {
    Serial.print("Correct! Guesses taken: ");
    Serial.println(attempts);
  } else Serial.println(n < answer ? "Too low!" : "Too high!");
}
