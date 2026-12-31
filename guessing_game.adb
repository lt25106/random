with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Guessing_Game is
   subtype Number is Integer range 0 .. 100;
   package Dice is new Ada.Numerics.Discrete_Random (Number);
   Gen : Dice.Generator;
   Answer, Guess : Number;
   Guesses : Natural := 0;
begin
   Dice.Reset (Gen);
   Answer := Dice.Random (Gen);
   loop
      Put ("Guess a number between 0 and 100: ");
      Flush;
      exit when End_Of_File;
      begin
         Guess := Number'Value (Get_Line);
         Guesses := Guesses + 1;
         if Guess = Answer then
            Put_Line ("Correct! Guesses taken:" & Natural'Image (Guesses));
            exit;
         elsif Guess < Answer then
            Put_Line ("Too low!");
         else
            Put_Line ("Too high!");
         end if;
      exception
         when Constraint_Error => Put_Line ("Enter an integer from 0 to 100.");
      end;
   end loop;
end Guessing_Game;
