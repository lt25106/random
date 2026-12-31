game
 NEW answer,n,count
 SET answer=$RANDOM(101),count=0
 FOR  DO  QUIT:n=""!(n=answer)
 . READ !,"Guess 0 to 100: ",n
 . QUIT:n=""
 . SET count=count+1
 . IF n<answer WRITE !,"Too low!"
 . IF n>answer WRITE !,"Too high!"
 IF n'="" WRITE !,"Correct! Guesses taken: ",count,!
 QUIT
