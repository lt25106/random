# Guess the number in 300 languages and dialects

Pick a language, guess a number in the range shown, and use the high or low hints to narrow it down. For a quick start, run `python Python.py` or try [Brainfuck](#five-esoteric-languages) with Python 3.

| Collection | What you’ll find |
| --- | --- |
| [TIOBE 1–50](#top-50) | The first 50 in rank order |
| [TIOBE 51–100](#places-51100) | The second 50 in alphabetical order |
| [200 more languages and dialects](editions/README.md) | A curated extension sorted by PLDB rank, with run instructions and test status |
| [Five esoteric games](#five-esoteric-languages) | Brainfuck, Befunge-93, Emojicode, LOLCODE and Whitespace, counted separately |

TIOBE’s public list stops at 100. The other 200 entries use [PLDB](https://pldb.io/pages/the-rankings-algorithm.html) for ordering. The extension includes language variants and specialized systems. For 89 of these games, a shared [Python launcher](editions/play.py) manages the console and calls the target language for each guess.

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

## Places 51–100

TIOBE publishes this group alphabetically because the ratings are close. **Played** means a round reached the correct answer with a guess count. **Kernel only** means the compiled OpenCL code ran with a test harness. **Untested** entries need verification in the target environment.

| Language | How to play | Verification |
| --- | --- | --- |
| [ActionScript](GuessingGame.as) | Compile the AS3 document class with `mxmlc GuessingGame.as` and open the SWF in a compatible player. Click the field and press Enter. | Untested |
| [Apex](GuessingGame.cls) | In a Salesforce developer org create the class and its [Visualforce page](GuessingGame.page). Preview the page. | Untested |
| [AppleScript](AppleScript.applescript) | `osascript AppleScript.applescript` on macOS | Untested |
| [Bash](Bash.sh) | `bash Bash.sh` | Played |
| [BBC BASIC](BBCBasic.bas) | Paste into BBC BASIC and enter `RUN`. | Untested |
| [BlitzMax](BlitzMax.bmx) | `bmk makeapp -t console BlitzMax.bmx` and run the executable. | Untested |
| [Bourne shell](Bourne.sh) | `sh Bourne.sh` with awk available | Played |
| [C shell](CShell.csh) | `tcsh -f CShell.csh` with awk available | Played |
| [C++/CLI](CppCli.cpp) | `cl /clr /EHsc CppCli.cpp` in a Visual Studio developer prompt with C++/CLI support, then run `CppCli.exe`. | Untested |
| [Caml](CamlLight.ml) | Compile with Caml Light using `camlc -o camlgame CamlLight.ml`, then run `node seeded.mjs ./camlgame` to supply the seed. | Untested |
| [Cangjie](Cangjie.cj) | `cjc Cangjie.cj -o game && ./game` | Untested |
| [Ch](Ch.ch) | `ch Ch.ch` in the SoftIntegration Ch interpreter | Untested |
| [CLIPS](CLIPS.clp) | `clips -f2 CLIPS.clp` | Played |
| [Clojure](Clojure.clj) | `clojure -M Clojure.clj` with Clojure 1.11+ | Played |
| [Common Lisp](CommonLisp.lisp) | In a Common Lisp REPL use `(load "CommonLisp.lisp")`, then `(guess 50)`. Use `(restart-game)` to replay. | Played |
| [cT](Guess.ct) | Open in the legacy cT editor and run the unit named `guessgame`. | Untested |
| [Elixir](Elixir.exs) | `elixir Elixir.exs` | Played |
| [Erlang](Erlang.escript) | `escript Erlang.escript` | Played |
| [F#](FSharp.fsx) | `dotnet fsi FSharp.fsx` | Played |
| [FreeBASIC](FreeBASIC.bas) | `fbc FreeBASIC.bas && ./FreeBASIC` | Untested |
| [GML](GameMaker.gml) | Paste into a GameMaker object's Create event. Add an instance to the starting room and run the desktop game. | Untested |
| [Groovy](Groovy.groovy) | `groovy Groovy.groovy` | Played |
| [Hack](Hack.hack) | `hhvm Hack.hack` | Untested |
| [Inform](Inform.ni) | Paste into an Inform 7 project and click Go. Type `guess 50` to take a turn. | Played |
| [Io](Io.io) | `io Io.io` with the Random addon | Untested |
| [JavaFX Script](JavaFXScript.fx) | Use the legacy JavaFX 1.3 SDK with `javafxc JavaFXScript.fx` then `javafx JavaFXScript`. | Untested |
| [JScript](JScript.js) | `cscript //nologo JScript.js` on Windows | Played |
| [JScript.NET](JScriptNet.js) | `jsc JScriptNet.js && JScriptNet.exe` in a .NET Framework command prompt | Played |
| [Logo](Logo.lgo) | Load the file in Berkeley Logo with `load "Logo.lgo`. | Untested |
| [Modula-2](Guess.mod) | `gm2 -flibs=pim,log,iso,cor Guess.mod -o game && ./game` with GNU Modula-2 13 | Played |
| [MQL5](Guess.mq5) | Compile in MetaEditor as an Expert Advisor and attach to a demo chart. Type in the edit box and press Enter. The game has no order functions. | Untested |
| [OpenCL](OpenCL.cl) | Run `python opencl_game.py` with NumPy, PyOpenCL and an OpenCL runtime. The [host](opencl_game.py) handles terminal I/O. | Kernel only |
| [OpenEdge ABL](OpenEdge.p) | In an OpenEdge ABL procedure editor run `RUN OpenEdge.p.` | Untested |
| [PL/I](PLI.pli) | Compile with IBM Enterprise PL/I using free source format. Supply a list of integer guesses on SYSIN. | Untested |
| [PowerShell](PowerShell.ps1) | `pwsh -File PowerShell.ps1` | Played |
| [Programming Without Coding Technology](PWCT.ring) | Import the Ring source in [PWCT 2](https://github.com/PWCT/PWCT2), generate the steps tree and run the project. | Untested |
| [Q](Q.q) | Run `q Q.q` and enter `guess 50` at the q prompt. Reload to restart. | Untested |
| [RPG](RPG.sqlrpgle) | Compile as SQLRPGLE with `CRTSQLRPGI` on IBM i and call the program interactively. | Untested |
| [S](S.s) | Run `source("S.s")` in an interactive S-PLUS console. | Untested |
| [Simulink](Simulink.m) | [Wire the MATLAB Function block](#simulink). | Untested |
| [Structured Text](Guess.st) | [Run the IEC 61131-3 program](#structured-text) in a simulator. | Untested |
| [Tcl](Tcl.tcl) | `tclsh Tcl.tcl` | Played |
| [thinBasic](thinBasic.tbasic) | Run the script in thinAir with the Console module installed. | Untested |
| [VHDL](VHDL.vhd) | [Run a GHDL simulation](#vhdl). | Played |
| [WebAssembly](WebAssembly.wat) | `wat2wasm WebAssembly.wat -o game.wasm && wasmtime game.wasm` using WABT and a WASI runtime | Played |
| [X++](GuessGame.xpp) | Add the runnable class in Dynamics 365 Finance and Operations and start `GuessGame` in a development environment. | Untested |
| [xBase](xBase.prg) | `hbmk2 xBase.prg && ./xBase` with Harbour | Untested |
| [XQuery](XQuery.xq) | [Replay guesses with Saxon](#xquery). | Played |
| [Z shell](ZShell.zsh) | `zsh -f ZShell.zsh` | Played |
| [Zig](Zig.zig) | `zig run Zig.zig` with Zig 0.13 on Linux | Played |

### Simulink

Paste [Simulink.m](Simulink.m) into a MATLAB Function block in a discrete model. Connect tunable Constant blocks for `guess` and `submit` and a Uniform Random Number block for `randomValue` with minimum 0, maximum 1, and a different seed for each game. Use a sample time of 0.1 seconds, stop time `inf`, and simulation pacing at 1×. Connect Display blocks to the three outputs. Set `guess`, switch `submit` from 0 to 1 and back, and read `hint` (−1 low, 1 high), `attempts` and `won`.

### Structured Text

Import [Guess.st](Guess.st) as a cyclic program in an IEC 61131-3 simulator. Pulsing `Start` samples the cycling counter for a new answer. Set `Guess` and pulse `Submit` for each turn. Watch `Attempts`, `Hint` (−1 low, 1 high) and `Won`.

### VHDL

Run the simulation with GHDL. Use a different positive seed to play another round. The example uses the current Unix time in a POSIX shell.

```sh
ghdl -a --std=08 VHDL.vhd
ghdl -e --std=08 game
ghdl -r --std=08 game -gseed=$(date +%s)
```

### XQuery

Run Saxon-HE 10.9 with the following arguments. Append your next number to the guesses and rerun with the same seed. Change the seed to start another round.

```sh
java -cp saxon-he-10.9.jar net.sf.saxon.Query -q:XQuery.xq seed=abc "guesses=50 75"
```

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
