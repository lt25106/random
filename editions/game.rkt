#lang racket
(define answer (random 101))
(let play ([n 1])
  (display "Guess 0 to 100: ")
  (flush-output)
  (define line (read-line))
  (unless (eof-object? line)
    (define guess (string->number line))
    (cond [(not (and (exact-integer? guess) (<= 0 guess 100))) (play n)]
          [(= guess answer) (printf "Correct! Guesses taken: ~a\n" n)]
          [else (displayln (if (< guess answer) "Too low!" "Too high!"))
                (play (add1 n))])))
