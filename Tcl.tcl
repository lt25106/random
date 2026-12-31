set answer [expr {int(rand() * 101)}]
set guesses 0

while {1} {
    puts -nonewline "Guess a number between 0 and 100: "
    flush stdout
    if {[gets stdin line] < 0} { break }

    set input [string trim $line]
    set guess [string trimleft $input 0]
    if {$guess eq ""} { set guess 0 }
    if {![regexp {^[0-9]+$} $input] || $guess > 100} {
        puts "Enter an integer from 0 to 100."
        continue
    }

    incr guesses
    if {$guess == $answer} {
        puts "Correct!"
        puts "Guesses taken: $guesses"
        break
    }
    puts [expr {$guess < $answer ? "Too low!" : "Too high!"}]
}
