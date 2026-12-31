library ieee;
use ieee.math_real.all;
use std.textio.all;

entity game is
    generic (seed : positive range 1 to 2147483562 := 1);
end entity;

architecture simulation of game is
begin
    process
        variable s1 : positive := seed;
        variable s2 : positive := 9127;
        variable sample : real;
        variable answer, guess, attempts : integer := 0;
        variable input_line : line;
        variable valid : boolean;
    begin
        uniform(s1, s2, sample);
        answer := integer(floor(sample * 101.0));
        loop
            write(output, string'("Guess a number between 0 and 100: "));
            flush(output);
            exit when endfile(input);
            readline(input, input_line);
            read(input_line, guess, valid);
            next when not valid or guess < 0 or guess > 100;
            attempts := attempts + 1;
            if guess = answer then
                write(output, "Correct! Guesses taken: " & integer'image(attempts) & LF);
                exit;
            elsif guess < answer then
                write(output, "Too low!" & LF);
            else
                write(output, "Too high!" & LF);
            end if;
        end loop;
        wait;
    end process;
end architecture;
