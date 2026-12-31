init
	var answer = Random.int_range (0, 101)
	var tries = 0
	while true
		stdout.printf ("Guess 0 to 100: ")
		var line = stdin.read_line ()
		if line == null
			break
		var n = int.parse (line)
		if n < 0 or n > 100
			continue
		tries++
		if n == answer
			print "Correct! Guesses taken: %d", tries
			break
		if n < answer
			print "Too low!"
		else
			print "Too high!"
