integer answer;
integer tries;
default {
    state_entry() {
        answer = (integer)llFrand(101.0);
        llListen(7, "", llGetOwner(), "");
        llOwnerSay("Guess 0 to 100 with /7 followed by a number.");
    }
    listen(integer channel, string name, key id, string message) {
        integer n = (integer)message;
        if ((string)n != message || n < 0 || n > 100) return;
        ++tries;
        if (n == answer) {
            llOwnerSay("Correct! Guesses taken: " + (string)tries);
            llResetScript();
        } else if (n < answer) llOwnerSay("Too low!");
        else llOwnerSay("Too high!");
    }
}
