from java.lang import System
from java.io import BufferedReader, InputStreamReader
from java.util import Random

reader = BufferedReader(InputStreamReader(System.in))
answer = Random().nextInt(101)
tries = 0
while True:
    System.out.println("Guess 0 to 100:")
    line = reader.readLine()
    if line is None:
        break
    if not line.isdigit() or int(line) > 100:
        continue
    n = int(line)
    tries += 1
    if n == answer:
        print "Correct! Guesses taken:", tries
        break
    print "Too low!" if n < answer else "Too high!"
