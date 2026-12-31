:- use_module(library(readutil)).
:- use_module(library(random)).
:- initialization(main, main).

main :-
    random_between(0, 100, Answer),
    play(Answer, 0).

play(Answer, Count) :-
    write('Guess a number between 0 and 100: '), flush_output,
    read_line_to_string(user_input, Line),
    ( Line == end_of_file -> true
    ; number_string(Guess, Line), integer(Guess), between(0, 100, Guess) ->
        Next is Count + 1,
        ( Guess =:= Answer -> format('Correct! Guesses taken: ~d~n', [Next])
        ; ( Guess < Answer -> writeln('Too low!') ; writeln('Too high!') ),
          play(Answer, Next)
        )
    ; play(Answer, Count)
    ).
