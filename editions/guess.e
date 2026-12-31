class GUESS
create make
feature
    make
        local
            rng: RANDOM
            clock: TIME
            answer, n, tries: INTEGER
            won: BOOLEAN
        do
            create clock.make_now
            create rng.set_seed (clock.milli_second + clock.second + 1)
            rng.start
            answer := rng.item \\ 101
            from until won loop
                io.put_string ("Guess 0 to 100: ")
                io.read_integer
                n := io.last_integer
                tries := tries + 1
                if n = answer then
                    won := True
                    io.put_string ("Correct! Guesses taken: " + tries.out + "%N")
                elseif n < answer then
                    io.put_string ("Too low!%N")
                else
                    io.put_string ("Too high!%N")
                end
            end
        end
end
