#!/usr/bin/env escript
main(_) -> play(rand:uniform(101) - 1, 0).

play(Answer, Count) ->
    case io:get_line("Guess a number between 0 and 100: ") of
        eof -> ok;
        Line ->
            case string:to_integer(string:trim(Line)) of
                {Answer, []} ->
                    io:format("Correct! Guesses taken: ~B~n", [Count + 1]);
                {Guess, []} when Guess >= 0, Guess =< 100 ->
                    if Guess < Answer -> io:format("Too low!~n");
                       true -> io:format("Too high!~n")
                    end,
                    play(Answer, Count + 1);
                _ -> play(Answer, Count)
            end
    end.
