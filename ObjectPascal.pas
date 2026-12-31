program GuessingGame;
{$mode objfpc}{$H+}
uses SysUtils;
var
  answer, guess, guesses: Integer;
  line: String;
begin
  Randomize;
  answer := Random(101);
  guesses := 0;
  repeat
    Write('Guess a number between 0 and 100: ');
    Flush(Output);
    if EOF(Input) then Break;
    ReadLn(line);
    if not TryStrToInt(Trim(line), guess) then Continue;
    if (guess < 0) or (guess > 100) then Continue;
    Inc(guesses);
    if guess = answer then
    begin
      WriteLn('Correct! Guesses taken: ', guesses);
      Break;
    end;
    if guess < answer then WriteLn('Too low!') else WriteLn('Too high!');
  until False;
end.
