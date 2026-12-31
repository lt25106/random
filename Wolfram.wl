Module[{answer = RandomInteger[100], guesses = 0, line, guess},
  While[True,
    line = InputString["Guess a number between 0 and 100: "];
    If[line === EndOfFile, Break[]];
    line = StringTrim[line];
    If[!StringMatchQ[line, DigitCharacter ..], Continue[]];
    guess = FromDigits[line];
    If[guess > 100, Continue[]];
    guesses++;
    If[guess == answer,
      Print["Correct! Guesses taken: ", guesses]; Break[]
    ];
    Print[If[guess < answer, "Too low!", "Too high!"]]
  ]
]
