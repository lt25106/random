package {
    import flash.display.Sprite;
    import flash.text.TextField;
    import flash.text.TextFieldType;
    import flash.events.KeyboardEvent;
    import flash.ui.Keyboard;

    public class GuessingGame extends Sprite {
        private var answer:int = Math.floor(Math.random() * 101);
        private var attempts:int = 0;
        private var hint:TextField = new TextField();
        private var input:TextField = new TextField();

        public function GuessingGame() {
            hint.width = 400;
            hint.text = "Guess 0 to 100 and press Enter";
            addChild(hint);
            input.y = 30;
            input.height = 24;
            input.border = true;
            input.type = TextFieldType.INPUT;
            input.restrict = "0-9";
            input.maxChars = 3;
            addChild(input);
            input.addEventListener(KeyboardEvent.KEY_DOWN, check);
        }

        private function check(event:KeyboardEvent):void {
            if (event.keyCode != Keyboard.ENTER || input.text == "") return;
            var guess:int = int(input.text);
            input.text = "";
            if (guess > 100) return;
            attempts++;
            if (guess == answer) {
                hint.text = "Correct! Guesses taken: " + attempts;
                input.visible = false;
                input.removeEventListener(KeyboardEvent.KEY_DOWN, check);
            } else {
                hint.text = guess < answer ? "Too low!" : "Too high!";
            }
        }
    }
}
