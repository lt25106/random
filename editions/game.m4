divert(-1)
define(`line', `patsubst(esyscmd(`IFS= read -r n && printf %s "$n"'), `[^0-9]', `')')
define(`answer', line)
define(`play', `errprint(`Guess 0 to 100: ')define(`n', line)ifelse(n, `', `', n, answer, `Correct! Guesses taken: $1', `errprint(ifelse(eval(n < answer), 1, `Too low!
', `Too high!
'))play(incr($1))')')
divert(0)dnl
play(1)
