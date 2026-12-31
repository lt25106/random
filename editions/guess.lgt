:- object(guessing).
    :- public(play/0).

    play :-
        {random_between(0, 100, Answer)},
        play(Answer, 1).

    play(Answer, N) :-
        write('Guess 0 to 100: '), read(Guess),
        ( Guess == end_of_file -> true
        ; integer(Guess), Guess >= 0, Guess =< 100 ->
            ( Guess =:= Answer ->
                write('Correct! Guesses taken: '), write(N), nl
            ; (Guess < Answer -> write('Too low!'); write('Too high!')),
              nl, Next is N + 1, play(Answer, Next)
            )
        ; play(Answer, N)
        ).
:- end_object.
