require random.fs
utime drop seed !
variable answer
variable tries
create line 32 allot
: turn ( n -- won )
  1 tries +!
  answer @ - dup 0= if
    drop ." Correct! Guesses taken: " tries @ . cr true exit
  then
  0< if ." Too low!" else ." Too high!" then cr false ;
: game
  101 random answer ! 0 tries !
  begin
    ." Guess 0 to 100: " line 32 stdin read-line throw 0= if drop exit then
    line swap 0. 2swap >number 2drop drop
    dup 101 u< if turn else drop false then
  until ;
game bye
