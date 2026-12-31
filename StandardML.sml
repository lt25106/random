(* Use the microsecond clock as a seed. *)
val seed = Time.toMicroseconds (Time.now ())
val answer = LargeInt.toInt ((seed * 48271 mod 2147483647) mod 101)

fun play count =
  (print "Guess a number between 0 and 100: ";
   TextIO.flushOut TextIO.stdOut;
   case TextIO.inputLine TextIO.stdIn of
     NONE => ()
   | SOME line =>
       let
         val digits = String.tokens Char.isSpace line
         val value = case digits of
             [s] => if List.all Char.isDigit (String.explode s)
                    then (Int.fromString s handle Overflow => NONE) else NONE
           | _ => NONE
       in
         case value of
           NONE => play count
         | SOME guess =>
             if guess > 100 then play count
             else if guess = answer then
               print ("Correct! Guesses taken: " ^ Int.toString (count + 1) ^ "\n")
             else
               (print (if guess < answer then "Too low!\n" else "Too high!\n");
                play (count + 1))
       end)

val _ = play 0
