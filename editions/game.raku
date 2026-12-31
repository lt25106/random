my $answer = (0..100).pick;
my $attempts = 0;
while defined(my $line = prompt "Guess 0 to 100: ") {
    next unless $line ~~ /^ \d+ $/ && +$line <= 100;
    ++$attempts;
    given +$line <=> $answer {
        when Less { say 'Too low!' }
        when More { say 'Too high!' }
        default { say "Correct! Guesses taken: $attempts"; last }
    }
}
