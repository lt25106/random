module guessing_game;
    integer answer, guess, attempts, seed, status;
    reg [8*128-1:0] line;
    reg [7:0] extra;
    initial begin
        if ($value$plusargs("seed=%d", seed))
            status = $urandom(seed);
        answer = $urandom_range(100, 0);
        attempts = 0;
        forever begin
            $write("Guess a number between 0 and 100: ");
            $fflush();
            if (!$fgets(line, 32'h8000_0000)) $finish;
            if ($sscanf(line, "%d %s", guess, extra) == 1 &&
                !$isunknown(guess) && guess >= 0 && guess <= 100) begin
                attempts = attempts + 1;
                if (guess == answer) begin
                    $display("Correct! Guesses taken: %0d", attempts);
                    $finish;
                end else if (guess < answer) $display("Too low!");
                else $display("Too high!");
            end
        end
    end
endmodule
