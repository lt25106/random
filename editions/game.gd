extends Control

var answer := randi_range(0, 100)
var tries := 0
var input := LineEdit.new()
var hint := Label.new()

func _ready():
    var box := VBoxContainer.new()
    add_child(box)
    box.add_child(hint)
    box.add_child(input)
    hint.text = "Guess 0 to 100 and press Enter"
    input.text_submitted.connect(check_guess)
    input.grab_focus()

func check_guess(line: String):
    input.clear()
    if not line.is_valid_int() or int(line) < 0 or int(line) > 100:
        return
    tries += 1
    if int(line) == answer:
        hint.text = "Correct! Guesses taken: %d" % tries
        input.hide()
    else:
        hint.text = "Too low!" if int(line) < answer else "Too high!"
