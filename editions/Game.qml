import QtQuick
import QtQuick.Controls

ApplicationWindow {
    visible: true
    width: 360
    height: 180
    property int answer: Math.floor(Math.random() * 101)
    property int tries: 0
    Column {
        anchors.centerIn: parent
        spacing: 12
        Label { id: hint; text: "Guess 0 to 100 and press Enter" }
        TextField {
            focus: true
            validator: IntValidator { bottom: 0; top: 100 }
            onAccepted: {
                if (!acceptableInput) return
                let n = Number(text)
                clear()
                tries++
                enabled = n !== answer
                hint.text = enabled ? (n < answer ? "Too low!" : "Too high!") : "Correct! Guesses taken: " + tries
            }
        }
    }
}
