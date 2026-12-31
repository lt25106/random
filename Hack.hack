<<__EntryPoint>>
function main(): void {
  $answer = \random_int(0, 100);
  $attempts = 0;
  while (true) {
    echo "Guess a number between 0 and 100: ";
    $line = \fgets(STDIN);
    if ($line === false) return;
    $value = \trim($line);
    if (!\ctype_digit($value)) continue;
    $guess = (int)$value;
    if ($guess > 100) continue;
    $attempts++;
    if ($guess === $answer) {
      echo "Correct! Guesses taken: ".$attempts."\n";
      return;
    }
    echo ($guess < $answer ? "Too low!\n" : "Too high!\n");
  }
}
