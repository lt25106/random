Play := function()
    local a, n, tries, stream, line;
    stream := InputTextUser();
    a := Random(0, 100);
    tries := 0;
    while true do
        Print("Guess 0 to 100: ");
        line := ReadLine(stream);
        if line = fail then break; fi;
        n := Int(Chomp(line));
        if n <> fail and n in [0..100] then
            tries := tries + 1;
            if n = a then
                Print("Correct! Guesses taken: ", tries, "\n");
                break;
            elif n < a then Print("Too low!\n");
            else Print("Too high!\n"); fi;
        fi;
    od;
end;
Play();
QUIT;
