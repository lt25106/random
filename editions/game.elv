use math
var answer = (randint 0 101)
var tries = 0
while $true {
  echo 'Guess 0 to 100:'
  var n = (read-line)
  if (eq $n '') { break }
  set tries = (+ $tries 1)
  if (== $n $answer) {
    echo 'Correct! Guesses taken:' $tries
    break
  } elif (< $n $answer) {
    echo 'Too low!'
  } else {
    echo 'Too high!'
  }
}
