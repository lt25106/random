# Random number guessing games

Pick a language, guess a number in the range shown, and use the high or low hints to narrow it down. For a quick start, run `python Python.py` or try [Brainfuck](#five-esoteric-languages) with Python 3.

## Top 50

The order follows the [December 2026 TIOBE Index](https://www.tiobe.com/tiobe-index/). The index changes monthly. Each language links to its source. Run commands from the repository root with the corresponding tools installed.

| Rank | Language | How to play |
| ---: | --- | --- |
| 1 | [Python](Python.py) | `python Python.py` |
| 2 | [C](C.c) | `gcc C.c -o game && ./game` |
| 3 | [Java](Java.java) | `javac Java.java && java Java` |
| 4 | [C++](C++.cpp) | `g++ C++.cpp -o game && ./game` |
| 5 | [C#](C%23.cs) | `dotnet run --file "C#.cs"` |
| 6 | [JavaScript](JavaScript.js) | `node JavaScript.js` |
| 7 | [R](R.R) | `Rscript R.R` |
| 8 | [SQL](SQL.sql) | [SQLite](#sqlite) |
| 9 | [Rust](Rust.rs) | `rustc Rust.rs -o game && ./game` |
| 10 | [PHP](PHP.php) | `php PHP.php` |
| 11 | [Visual Basic](VisualBasic.vb) | `vbc VisualBasic.vb && VisualBasic.exe` |
| 12 | [Scratch](Scratch.sb3) | [Open in Scratch](#scratch) |
| 13 | [Go](Go.go) | `go run Go.go` |
| 14 | [MATLAB](MATLAB.m) | `run('MATLAB.m')` |
| 15 | [Perl](Perl.pl) | `perl Perl.pl` |
| 16 | [Swift](Swift.swift) | `swift Swift.swift` |
| 17 | [Fortran](Fortran.f08) | `gfortran -ffree-form Fortran.f08 -o game && ./game` |
| 18 | [Dart](Dart.dart) | `dart run Dart.dart` |
| 19 | [Assembly](Assembly.s) | `gcc Assembly.s -o game.exe && ./game.exe` |
| 20 | [Delphi / Object Pascal](ObjectPascal.pas) | `fpc ObjectPascal.pas && ./ObjectPascal` |
| 21 | [SAS](SAS.sas) | [SAS log](#sas) |
| 22 | [Classic Visual Basic](ClassicVisualBasic.bas) | [VB6](#vb6) |
| 23 | [Lua](Lua.lua) | `lua Lua.lua` |
| 24 | [Ada](guessing_game.adb) | `gnatmake guessing_game.adb && ./guessing_game` |
| 25 | [ABAP](zguess.prog.abap) | [SAP report](#abap) |
| 26 | [Julia](Julia.jl) | `julia Julia.jl` |
| 27 | [VBScript](VBScript.vbs) | `cscript //nologo VBScript.vbs` |
| 28 | [PL/SQL](PLSQL.sql) | [SQL*Plus](#oracle) |
| 29 | [Objective-C](Objective-C.m) | `gcc Objective-C.m -lobjc -o game && ./game` |
| 30 | [COBOL](COBOL.cbl) | `cobc -x COBOL.cbl -o game && ./game` |
| 31 | [Prolog](Prolog.pl) | `swipl -q Prolog.pl` |
| 32 | [Ladder Logic](LadderLogic.txt) | [Logix simulator](#ladder-logic) |
| 33 | [Ruby](Ruby.rb) | `ruby Ruby.rb` |
| 34 | [Lisp](Lisp.lisp) | `sbcl --script Lisp.lisp` |
| 35 | [Kotlin](Kotlin.kt) | `kotlinc Kotlin.kt -include-runtime -d game.jar && java -jar game.jar` |
| 36 | [ML](StandardML.sml) | `poly --script StandardML.sml` |
| 37 | [Scala](Scala.scala) | `scala Scala.scala` |
| 38 | [Wolfram](Wolfram.wl) | `wolframscript -file Wolfram.wl` |
| 39 | [D](D.d) | `dmd -run D.d` |
| 40 | [OCaml](OCaml.ml) | `ocaml OCaml.ml` |
| 41 | [Haskell](Haskell.hs) | `runhaskell Haskell.hs` |
| 42 | [TypeScript](TypeScript.ts) | `node TypeScript.ts` |
| 43 | [LabVIEW](LabVIEW.txt) | [Formula Node](#labview) |
| 44 | [Xojo](Xojo.xojo_code) | [Console project](#xojo) |
| 45 | [XSLT](XSLT.xsl) | [Saxon](#xslt) |
| 46 | [MS-DOS batch](Batch.bat) | `Batch.bat` |
| 47 | [Visual FoxPro](FoxPro.prg) | `DO FoxPro.prg` |
| 48 | [Transact-SQL](TransactSQL.sql) | [SQL Server](#sql-server) |
| 49 | [Solidity](Solidity.sol) | [Remix VM](#solidity) |
| 50 | [SystemVerilog](SystemVerilog.sv) | [Icarus Verilog](#systemverilog) |

Use Node.js 24+ for TypeScript and JavaScript, .NET 10+ for C# and a Windows Developer Command Prompt for Visual Basic. Assembly targets Windows x64 with MinGW. Objective-C uses GNU Objective-C on Linux with glibc 2.36+. Run the MATLAB and FoxPro commands in their respective consoles.

## Five esoteric languages

These are five selected examples. Enter whole numbers from 0 through 100. Each launcher supplies the secret as the first input where the language lacks a random number function. The game files handle guesses, comparisons and scoring.

| Language | How to play |
| --- | --- |
| [Brainfuck](Brainfuck.bf) | `python3 brainfuck.py` uses the included byte interpreter. The counter has four decimal digits. |
| [Befunge-93](Befunge.bf93) | Install `npm install --no-save befunge93` and run `node befunge.cjs`. The number after “Correct!” is the guess count. |
| [Emojicode](Emojicode.🍇) | `emojicodec Emojicode.🍇 && ./Emojicode` with 1.0 beta 2 |
| [LOLCODE](LOLCODE.lol) | `node seeded.mjs lci LOLCODE.lol` with lci 0.11.2 |
| [Whitespace](Whitespace.ws) | Install `npm install --no-save @susisu/whitespace-js` and run `node seeded.mjs node node_modules/@susisu/whitespace-js/bin/wspace Whitespace.ws`. Preserve all tabs, spaces and line breaks. |

## Setup for other environments

### SQLite

Start `sqlite3 :memory:` in a fresh session. Run `.read SQL.sql` to start or restart. Repeat the two statements below, changing 50 to your guess.

```sql
INSERT INTO guesses VALUES (50);
SELECT hint, attempts FROM game;
```

### Scratch

Open the [Scratch editor](https://scratch.mit.edu/projects/editor/) and choose **File → Load from your computer → Scratch.sb3**. Click the green flag. On Windows you can also install the desktop editor with `winget install -e --id MITMediaLab.Scratch.3`.

### SAS

Submit `SAS.sas` once. Submit `%guess(50)` with each new guess in the same session. The log shows the hint. A win starts a new round.

### VB6

Import the .bas module into a Standard EXE project, set the startup object to **Sub Main** and press F5. Cancel closes the game.

### ABAP

Create executable report ZGUESS in SE38 and paste in the source. Activate, enter a guess in P_GUESS and press F8 for each attempt.

### Oracle

In SQL*Plus, run the following setup once. Repeat `@PLSQL` for each guess. The next guess after a win starts another game.

```sql
SET SERVEROUTPUT ON
SET VERIFY OFF
VARIABLE answer NUMBER
VARIABLE attempts NUMBER
@PLSQL
```

### Ladder Logic

Use an offline Studio 5000 Logix Designer simulation. Paste each line as a separate rung in order using neutral text with the classic comparison mnemonics. Create DINT tags `Tick`, `Guess`, `Answer`, `Attempts` and BOOL tags `Start`, `StartMemory`, `NewGame`, `Playing`, `Submit`, `SubmitMemory`, `CheckGuess`, `TooLow`, `TooHigh`, `Correct`. Initialize them to zero.

Run the routine continuously. Pulse Start to sample the cycling counter. Enter Guess and pulse Submit for each try. Watch TooLow, TooHigh, Correct and Attempts. Pulse Start to replay.

### LabVIEW

The source is a [Formula Node](https://www.ni.com/docs/en-US/bundle/labview/page/formula-nodes.html) body. Create a VI with a While Loop and place the node inside. Wire **Random Number (0–1)** from outside the loop to `randomValue` so the answer stays fixed. Wire an integer control to `guess` and a latch-when-released button through Boolean to (0,1) to `submit`.

Use two shift registers initialized to zero. Wire their left sides to `previousCount` and `previousHint`, and return `count` and `hint` to their right sides and numeric indicators. Add the `answer` output and leave it unwired. Stop when `done` is nonzero. A hint of −1 means too low and 1 means too high. Add a 20 ms wait inside the loop.

### Xojo

Create a console project and paste the code into the App Run event. Run the project and enter one guess per line. A blank line exits.

### XSLT

Use Saxon-HE 10.9 with the JAR path adjusted as needed. Choose a seed for the round. Append guesses to the list and rerun with the same seed to replay the hints.

```sh
java -jar saxon-he-10.9.jar -xsl:XSLT.xsl -it seed=abc "guesses=50 75"
```

### SQL Server

Run the script in an empty query session in SSMS. In the same session, execute `EXEC #guess 50;` for each attempt. A win resets the temporary game.

### Solidity

Compile in Remix and deploy GuessingGame in the local Remix VM. Call `guess` with your number and read `hint` and `attempts`. Redeploy to replay. The answer is visible in the bytecode and the game is shared by all callers.

### SystemVerilog

```sh
iverilog -g2012 -o game SystemVerilog.sv
vvp game +seed=$(date +%s)
```

## More languages

| Language | Command |
| --- | --- |
| AWK | `awk -f AWK.awk` |
| Bash | `bash Bash.sh` |
| Groovy | `groovy Groovy.groovy` |
| Lean | `lean --run Lean.lean` |
| LLVM IR | `clang "LLVM IR.ll" --target=x86_64-w64-windows-gnu -o game.exe && ./game.exe` |
| Nim | `nim c -r Nim.nim` |
| PowerShell | `powershell.exe -File PowerShell.ps1` |
| Tcl | `tclsh Tcl.tcl` |
| WebAssembly | Work in progress in `WebAssembly.wat` |
| Zig | `zig run Zig.zig` |
