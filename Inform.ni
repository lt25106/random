"Guess the Number"

The Game Room is a room. "Type GUESS followed by an integer between 0 and 100."

The target is a number that varies.
The attempts is a number that varies.

When play begins:
	now the target is a random number from 0 to 100.

Guessing is an action applying to one number.
Understand "guess [number]" as guessing.

Check guessing:
	if the number understood is greater than 100 or the number understood is less than 0:
		say "Enter a number from 0 to 100." instead.

Carry out guessing:
	increment the attempts;
	if the number understood is the target:
		end the story finally saying "Correct! Guesses taken: [attempts]";
	otherwise if the number understood is less than the target:
		say "Too low!";
	otherwise:
		say "Too high!"
