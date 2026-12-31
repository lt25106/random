# 200 more guessing games

[Back to the TIOBE 100](../README.md#top-50) · [Five esoteric games](../README.md#five-esoteric-languages) · [Language table](#language-table)

The first 100 entries follow the December 2026 [TIOBE Index](https://www.tiobe.com/tiobe-index/). Its public table ends at 100. This extension is a **curated selection** of 200 additional languages, dialects and domain-specific systems, sorted by the `rank` field in the [PLDB data export](https://pldb.io/pldb.csv) retrieved on December 31, 2026. The numbers are [PLDB ranks](https://pldb.io/pages/the-rankings-algorithm.html) across its full database and have gaps. They are independent of TIOBE. The selection includes template languages, theorem provers and simulation tools alongside general-purpose languages.

## Play

Run commands from `editions/` unless marked **Existing**, which means the file and command belong at the repository root. A **Standalone** entry uses its own runtime or the indicated development environment. Some take a hidden first input from [seeded.mjs](../seeded.mjs). Use one integer from 0 through 100 per line unless the game prompts otherwise.

For example, with jq installed you can play directly.

```sh
jq -nr --unbuffered -f game.jq
```

**Hosted** entries use [play.py](play.py) with Python 3.10+ and the named compiler or interpreter. For example, with GNU sed installed, run

```sh
python3 play.py sed
python3 play.py sed --test
python3 play.py --list
```

The launcher selects a random target, validates input, tracks attempts and fills three numeric slots in a temporary copy of a source template. `@A@` is the answer, `@G@` is the guess, and `@N@` is the attempt number. The language runtime evaluates the guess and emits the hint or a signed result. The launcher prints the result and stops on a win. Compilation can make turns slower. The [engine settings](engines.json) list all commands, including second-stage runtimes.

For Jinja install `jinja2` in the Python environment. For Pug, EJS, Liquid, Twig, Sass, Stylus or Less, install the corresponding Node package in this directory. The package names are `pug`, `ejs`, `liquidjs`, `twig`, `sass`, `stylus` and `less`. The [Node adapter](render.cjs) delegates to their own renderers. AssemblyScript needs Node and the `asc` CLI. Each hosted check can be repeated with `python3 play.py LANGUAGE --test`.

## Language table

**Played** means a complete round produced a win and a count. **Six cases** means the hosted implementation passed exact guesses at both endpoints and low/high checks at the endpoints and around 31. **Typechecked** means the compiler checked the source without running it. **Untested** entries still need verification with the listed tools. Development environments and package versions vary.

| PLDB | Source | Mode | Check | Run or setup |
| ---: | --- | --- | --- | --- |
| 28 | [CoffeeScript](game.coffee) | Standalone | Played | `coffee game.coffee` |
| 41 | [CUDA](game.cu.in) | Hosted | Untested | `python3 play.py cuda` (nvcc) |
| 42 | [Racket](game.rkt) | Standalone | Played | `racket game.rkt` |
| 45 | [Nim](../Nim.nim) | Existing | Untested | `nim c -r Nim.nim` |
| 53 | [Crystal](game.cr) | Standalone | Typechecked | `crystal run game.cr` |
| 54 | [Reason](guess.re) | Standalone | Untested | `refmt --parse re --print ml guess.re > guess.ml && ocaml guess.ml` |
| 56 | [MySQL](mysql_game.sql) | Standalone | Untested | In an empty MySQL 8 test schema run SOURCE mysql_game.sql and repeat CALL number_game_guess(50);. It creates a stored procedure. |
| 57 | [Elm](Main.elm) | Standalone | Untested | elm init, elm install elm/random, then elm reactor and open Main.elm. |
| 58 | [Haxe](Game.hx) | Standalone | Played | `haxe -main Game --interp` |
| 60 | [Pug](hint.pug.in) | Hosted | Six cases | `python3 play.py pug` (node) |
| 61 | [Chapel](game.chpl) | Standalone | Untested | `chpl game.chpl -o game && ./game` |
| 62 | [Coq](Game.v.in) | Hosted | Untested | `python3 play.py coq` (coqc) |
| 63 | [Scheme](game.scm) | Standalone | Played | `guile game.scm` |
| 65 | [AWK](../AWK.awk) | Existing | Played | `awk -f AWK.awk` |
| 66 | [Gleam](game.gleam) | Standalone | Untested | Use as src/game.gleam in a Gleam project named game. Run gleam add gleam_erlang and gleam run. |
| 67 | [Tex](plain.tex.in) | Hosted | Untested | `python3 play.py tex` (tex) |
| 68 | [HCL](main.tf.in) | Hosted | Untested | `python3 play.py hcl` (terraform) |
| 69 | [SPSS](guess.sps.in) | Hosted | Untested | `python3 play.py spss` (pspp) |
| 71 | [LLVM IR](../LLVM%20IR.ll) | Existing | Untested | `clang "LLVM IR.ll" --target=x86_64-w64-windows-gnu -o game.exe && ./game.exe` |
| 73 | [ClojureScript](game.cljs) | Standalone | Played | `nbb game.cljs` |
| 75 | [Odin](game.odin.in) | Hosted | Untested | `python3 play.py odin` (odin) |
| 76 | [PureScript](Main.purs) | Standalone | Untested | Use as src/Main.purs in a Spago project with random, console, refs, integers, node-readline and node-process. |
| 77 | [Smalltalk](game.st) | Standalone | Untested | `gst game.st (GNU Smalltalk)` |
| 79 | [V](game.v) | Standalone | Untested | `v run game.v` |
| 80 | [Liquid](hint.liquid.in) | Hosted | Six cases | `python3 play.py liquid` (node) |
| 81 | [ReScript](Game.res) | Standalone | Untested | Build Game.res in a ReScript Node project and run the emitted JS file with Node. |
| 88 | [Idris](Main.idr.in) | Hosted | Untested | `python3 play.py idris` (idris2) |
| 89 | [CMake](game.cmake) | Standalone | Played | `cmake -P game.cmake (requires POSIX sh)` |
| 90 | [Forth](game.fs) | Standalone | Played | `gforth game.fs` |
| 99 | [C3](game.c3.in) | Hosted | Untested | `python3 play.py c3` (c3c) |
| 100 | [APL](guess.apl.in) | Hosted | Untested | `python3 play.py apl` (apl) |
| 103 | [Make](Game.mk) | Standalone | Played | `make -f Game.mk (GNU make, sh, awk)` |
| 108 | [LaTeX](latex.tex.in) | Hosted | Untested | `python3 play.py latex` (pdflatex) |
| 109 | [Mojo](game.mojo.in) | Hosted | Untested | `python3 play.py mojo` (mojo) |
| 111 | [OpenSCAD](game.scad.in) | Hosted | Untested | `python3 play.py openscad` (openscad) |
| 113 | [Lean](../Lean.lean) | Existing | Untested | `lean --run Lean.lean` |
| 114 | [Red](game.red) | Standalone | Untested | `red game.red` |
| 115 | [J](game.ijs.in) | Hosted | Untested | `python3 play.py j` (ijconsole) |
| 116 | [starlark](game.star.in) | Hosted | Untested | `python3 play.py starlark` (starlark) |
| 119 | [fish](game.fish) | Standalone | Played | `fish game.fish` |
| 122 | [RobotFramework](game.robot.in) | Hosted | Untested | `python3 play.py robotframework` (robot) |
| 123 | [BASIC](basic.bas) | Standalone | Untested | Load in a line-numbered BASIC interpreter with RANDOMIZE, then RUN. |
| 124 | [Arduino Programming Language](Guess.ino) | Standalone | Untested | Upload the sketch to an Arduino with A0 unconnected. Use Serial Monitor at 9600 baud and Newline. |
| 125 | [jq](game.jq) | Standalone | Played | `jq -nr --unbuffered -f game.jq` |
| 128 | [F*](Game.fst.in) | Hosted | Untested | `python3 play.py fstar` (fstar.exe) |
| 129 | [Maple](game.mpl) | Standalone | Untested | `maple game.mpl` |
| 130 | [Flow](flow.mjs) | Standalone | Played | `node flow.mjs (Flow annotations in comments)` |
| 132 | [Fennel](game.fnl) | Standalone | Untested | `fennel game.fnl` |
| 135 | [sed](hint.sed.in) | Hosted | Six cases | `python3 play.py sed` (sed) |
| 136 | [Dhall](hint.dhall.in) | Hosted | Untested | `python3 play.py dhall` (dhall) |
| 139 | [IDL](game.pro) | Standalone | Untested | In IDL compile game.pro and invoke game. |
| 140 | [Koka](game.kk.in) | Hosted | Untested | `python3 play.py koka` (koka) |
| 141 | [Stata](game.do) | Standalone | Untested | `do game.do in interactive Stata` |
| 142 | [Squirrel](game.nut.in) | Hosted | Untested | `python3 play.py squirrel` (squirrel) |
| 145 | [Sass](hint.scss.in) | Hosted | Six cases | `python3 play.py sass` (node) |
| 147 | [EJS](hint.ejs.in) | Hosted | Six cases | `python3 play.py ejs` (node) |
| 150 | [Pony](main.pony.in) | Hosted | Untested | `python3 play.py pony` (ponyc) |
| 152 | [Factor](game.factor.in) | Hosted | Untested | `python3 play.py factor` (factor-vm) |
| 154 | [Hy](game.hy) | Standalone | Untested | `hy game.hy` |
| 156 | [Ballerina](game.bal.in) | Hosted | Untested | `python3 play.py ballerina` (bal) |
| 158 | [Verilog](guess.v.in) | Hosted | Six cases | `python3 play.py verilog` (Icarus Verilog) |
| 160 | [Puppet](game.pp.in) | Hosted | Untested | `python3 play.py puppet` (puppet) |
| 161 | [Wren](game.wren.in) | Hosted | Untested | `python3 play.py wren` (wren) |
| 163 | [AutoHotkey](game.ahk) | Standalone | Untested | Run game.ahk with AutoHotkey v2. |
| 166 | [PostScript](game.ps.in) | Hosted | Untested | `python3 play.py postscript` (gs) |
| 168 | [Cython](game.pyx) | Standalone | Untested | `cythonize -i game.pyx && python -c "import game"` |
| 170 | [Less](hint.less.in) | Hosted | Six cases | `python3 play.py less` (node) |
| 171 | [NetLogo](game.nls) | Standalone | Untested | Paste into NetLogo Code and enter play in the Command Center. |
| 174 | [MUMPS](game.m) | Standalone | Untested | Load as routine game in YottaDB and run DO ^game. |
| 177 | [ColdFusion](guess.cfm) | Standalone | Untested | Open on a local CFML server with sessions enabled. |
| 183 | [Korn shell](game.ksh) | Standalone | Played | `ksh game.ksh` |
| 188 | [MoonBit](game.mbt.in) | Hosted | Untested | `python3 play.py moonbit` (moon) |
| 192 | [Eiffel](guess.e) | Standalone | Untested | Build class GUESS as an EiffelStudio console root with creation procedure make. |
| 201 | [SPARQL](game.rq.in) | Hosted | Untested | `python3 play.py sparql` (arq) |
| 202 | [MoonScript](game.moon) | Standalone | Untested | `moon game.moon` |
| 208 | [Janet](game.janet) | Standalone | Untested | `janet game.janet` |
| 209 | [Vala](game.vala) | Standalone | Untested | `valac game.vala && ./game` |
| 211 | [Coconut](game.coco) | Standalone | Untested | `coconut-run game.coco` |
| 213 | [ASP](guess.asp) | Standalone | Untested | Open in a local classic ASP site with sessions enabled. |
| 215 | [Jinja](hint.jinja.in) | Hosted | Six cases | `python3 play.py jinja` (python3) |
| 218 | [Dafny](game.dfy.in) | Hosted | Untested | `python3 play.py dafny` (dafny) |
| 219 | [Jsonnet](hint.jsonnet.in) | Hosted | Six cases | `python3 play.py jsonnet` (jsonnet) |
| 223 | [Zephir](game.zep) | Standalone | Untested | Build as Demo/Game.zep in a Zephir project. In PHP use $g = new Demo\Game(); then echo $g->guess(50); for each turn. |
| 224 | [M4](game.m4) | Standalone | Played | `node ../seeded.mjs m4 game.m4 (GNU m4)` |
| 225 | [Imba](game.imba.in) | Hosted | Untested | `python3 play.py imba` (imba) |
| 237 | [QML](Game.qml) | Standalone | Untested | `qml Game.qml (Qt 6)` |
| 245 | [Nextflow](game.nf.in) | Hosted | Untested | `python3 play.py nextflow` (nextflow) |
| 246 | [Futhark](game.fut.in) | Hosted | Untested | `python3 play.py futhark` (futhark) |
| 247 | [Terra](game.t) | Standalone | Untested | `terra game.t` |
| 253 | [Agda](Main.agda.in) | Hosted | Untested | `python3 play.py agda` (agda) |
| 255 | [GNU Octave](octave_game.m) | Standalone | Untested | `octave -qf octave_game.m` |
| 268 | [Svelte](Game.svelte) | Standalone | Untested | Mount the component in a Svelte app. |
| 271 | [Processing](Guess.pde) | Standalone | Untested | Open as sketch Guess in Processing 4. |
| 272 | [Vyper](game.vy) | Standalone | Untested | Compile in Vyper 0.4 and deploy to a local EVM. Call guess, then read hint and attempts. Redeploy to replay. |
| 275 | [unison](game.u.in) | Hosted | Untested | `python3 play.py unison` (ucm) |
| 277 | [Expect](game.exp) | Standalone | Played | `expect game.exp` |
| 283 | [ink](guess.ink) | Standalone | Played | Play in Inky. Use the choices to adjust the proposed number. |
| 284 | [Taichi](taichi_game.py) | Standalone | Untested | `python taichi_game.py (Taichi)` |
| 288 | [AMPL](guess.run.in) | Hosted | Untested | `python3 play.py ampl` (ampl) |
| 291 | [Beef](Program.bf) | Standalone | Untested | Use as the Program in a Beef console project. |
| 292 | [GAP](game.g) | Standalone | Untested | `gap -q game.g` |
| 294 | [VBA](GuessVBA.bas) | Standalone | Untested | Import the module into Office VBA and run PlayGuess. |
| 298 | [POV-Ray SDL](game.pov.in) | Hosted | Untested | `python3 play.py pov-ray-sdl` (povray) |
| 299 | [Mercury](game.m.in) | Hosted | Untested | `python3 play.py mercury` (mmc) |
| 300 | [Sage](game.sage) | Standalone | Untested | `sage game.sage` |
| 301 | [AssemblyScript](hint.ts.in) | Hosted | Six cases | `python3 play.py assemblyscript` (asc) |
| 307 | [Emacs Lisp](game.el) | Standalone | Untested | `emacs -Q -l game.el` |
| 316 | [Seed7](guess.sd7.in) | Hosted | Untested | `python3 play.py seed7` (s7) |
| 327 | [Twig](hint.twig.in) | Hosted | Six cases | `python3 play.py twig` (node) |
| 328 | [AspectJ](Guess.aj) | Standalone | Played | `ajc -1.8 Guess.aj && java Guess (include aspectjrt.jar on the classpath)` |
| 331 | [Rexx](game.rexx) | Standalone | Played | `regina ./game.rexx` |
| 333 | [Elvish](game.elv) | Standalone | Played | `elvish game.elv` |
| 334 | [JSP](guess.jsp) | Standalone | Untested | Open in a local Jakarta Servlet container such as Tomcat. |
| 335 | [Oberon](Guess.Mod) | Standalone | Untested | Import Guess in an Oakwood Oberon-2 program. Call Guess.Play with a hidden first line from node ../seeded.mjs followed by your guesses. |
| 336 | [Ceylon](game.ceylon) | Standalone | Untested | Run game() on the JVM in a Ceylon module importing java.base. |
| 344 | [QBasic](qbasic.bas) | Standalone | Untested | `qbasic /run qbasic.bas` |
| 350 | [GLSL](glsl.html) | Standalone | Untested | Open glsl.html in a browser with WebGL 2. The fragment shader evaluates each guess. |
| 358 | [Cue](hint.cue.in) | Hosted | Untested | `python3 play.py cuelang` (cue) |
| 359 | [Shen](game.shen.in) | Hosted | Untested | `python3 play.py shen` (shen) |
| 373 | [Clean](Game.icl.in) | Hosted | Untested | `python3 play.py clean` (clm) |
| 375 | [Scilab](game.sce) | Standalone | Untested | `scilab-cli -f game.sce` |
| 386 | [AutoIt](game.au3) | Standalone | Untested | AutoIt3.exe game.au3 |
| 387 | [Nemerle](Game.n.in) | Hosted | Untested | `python3 play.py nemerle` (ncc) |
| 394 | [Simula](game.sim.in) | Hosted | Untested | `python3 play.py simula` (cim) |
| 396 | [Golo](game.golo.in) | Hosted | Untested | `python3 play.py golo` (golo) |
| 397 | [Datalog](game.dl.in) | Hosted | Untested | `python3 play.py datalog` (souffle) |
| 412 | [BQN](game.bqn.in) | Hosted | Untested | `python3 play.py bqn` (bqn) |
| 415 | [Fantom](game.fan.in) | Hosted | Untested | `python3 play.py fantom` (fan) |
| 416 | [Boo](game.boo.in) | Hosted | Untested | `python3 play.py boo` (booi) |
| 424 | [chaiscript](game.chai.in) | Hosted | Untested | `python3 play.py chaiscript` (chai) |
| 430 | [Mirah](game.mirah.in) | Hosted | Untested | `python3 play.py mirah` (mirah) |
| 436 | [Meson](meson.build.in) | Hosted | Six cases | `python3 play.py meson` (Meson and Ninja) |
| 442 | [Arturo](game.art.in) | Hosted | Untested | `python3 play.py arturo` (arturo) |
| 444 | [REBOL](game.reb) | Standalone | Untested | `r3 game.reb` |
| 447 | [SuperCollider](game.scd.in) | Hosted | Untested | `python3 play.py supercollider` (sclang) |
| 466 | [X10](Game.x10.in) | Hosted | Untested | `python3 play.py x10` (x10c) |
| 473 | [pyret](game.arr.in) | Hosted | Untested | `python3 play.py pyret` (pyret) |
| 479 | [Raku](game.raku) | Standalone | Played | `raku game.raku` |
| 481 | [Civet](game.civet) | Standalone | Played | `civet -c --js game.civet -o game.mjs && node game.mjs` |
| 486 | [Modula-3](Main.m3) | Standalone | Untested | Build a CM3 console program called Main with the libm3 library. |
| 491 | [Nit](game.nit.in) | Hosted | Untested | `python3 play.py nit` (nit) |
| 493 | [Neko](game.neko.in) | Hosted | Six cases | `python3 play.py neko` (nekoc) |
| 495 | [Vim script](game.vim) | Standalone | Untested | In Vim run :source game.vim |
| 496 | [Gosu](game.gsp.in) | Hosted | Untested | `python3 play.py gosu` (gosu) |
| 499 | [Oz](Game.oz.in) | Hosted | Untested | `python3 play.py oz` (ozc) |
| 501 | [Gnuplot](game.gp.in) | Hosted | Six cases | `python3 play.py gnuplot` (gnuplot) |
| 511 | [Maxima](game.mac) | Standalone | Untested | `maxima -b game.mac` |
| 512 | [Pkl](hint.pkl.in) | Hosted | Untested | `python3 play.py pkl` (pkl) |
| 513 | [Modelica](game.mos.in) | Hosted | Untested | `python3 play.py modelica` (omc) |
| 519 | [Xtend](Guess.xtend) | Standalone | Untested | Run Guess.main as an Xtend Java application. |
| 523 | [SourcePawn](guess.sp) | Standalone | Untested | Compile with spcomp and load in a local SourceMod test server. Enter !guess 50 in chat. |
| 525 | [LiveScript](game.ls) | Standalone | Played | `lsc game.ls` |
| 527 | [ATS](game.dats.in) | Hosted | Untested | `python3 play.py ats` (patscc) |
| 532 | [Praat Script](game.praat) | Standalone | Untested | Run in the Praat script editor. |
| 533 | [Pawn](guess.p) | Standalone | Untested | Compile with pawncc and run with pawnrun and the console and core libraries. |
| 535 | [LFE](game.lfe.in) | Hosted | Untested | `python3 play.py lfe` (lfescript) |
| 536 | [Uiua](game.ua.in) | Hosted | Untested | `python3 play.py uiua` (uiua) |
| 539 | [ALGOL 68](game.a68.in) | Hosted | Six cases | `python3 play.py algol` (a68g) |
| 547 | [Stylus](hint.styl.in) | Hosted | Six cases | `python3 play.py stylus` (node) |
| 549 | [Nix](hint.nix.in) | Hosted | Untested | `python3 play.py nix` (nix-instantiate) |
| 557 | [MiniZinc](guess.mzn.in) | Hosted | Untested | `python3 play.py minizinc` (minizinc) |
| 558 | [Arc](game.arc.in) | Hosted | Untested | `python3 play.py arc` (arc) |
| 559 | [Pike](game.pike) | Standalone | Played | `pike game.pike` |
| 562 | [Rhai](game.rhai.in) | Hosted | Untested | `python3 play.py rhai` (rhai-run) |
| 567 | [NSIS](Guess.nsi) | Standalone | Untested | makensis Guess.nsi then open Guess.exe. The single dialog plays the game and installs nothing. |
| 571 | [NewLisp](game.lsp) | Standalone | Untested | `newlisp game.lsp` |
| 573 | [PL/pgSQL](postgres.sql) | Standalone | Untested | In a fresh psql session run \i postgres.sql and repeat SELECT pg_temp.guess(50); |
| 575 | [Logtalk](guess.lgt) | Standalone | Untested | Load with Logtalk on SWI-Prolog, then call guessing::play. Enter numbers followed by a period. |
| 582 | [Icon](game.icn) | Standalone | Played | `icont game.icn && ./game` |
| 597 | [Turing](game.tu) | Standalone | Untested | Run in Open Turing. |
| 598 | [Whiley](game.whiley.in) | Hosted | Untested | `python3 play.py whiley` (wy) |
| 613 | [Euphoria](game.ex) | Standalone | Untested | `eui game.ex` |
| 622 | [bc](game.bc) | Standalone | Played | `node ../seeded.mjs bc -q game.bc (GNU bc)` |
| 624 | [Objective C++](game.mm.in) | Hosted | Untested | `python3 play.py objective-cpp` (clang++) |
| 640 | [LiveCode](game.livecodescript) | Standalone | Untested | Use as a button script in LiveCode. Click to start. |
| 643 | [ABC](game.abc) | Standalone | Untested | Load into ABC and issue PLAY. |
| 644 | [PureBasic](game.pb) | Standalone | Untested | Compile as a console program in PureBasic. |
| 660 | [GDScript](game.gd) | Standalone | Untested | Attach to a Control node in an empty Godot 4 scene. |
| 663 | [Angelscript](guess.as) | Standalone | Untested | Run main with the AngelScript SDK command-line sample with string, print and getInput helpers. |
| 672 | [Jython](jvmgame.py) | Standalone | Played | `jython jvmgame.py` |
| 679 | [Cobra](game.cobra.in) | Hosted | Untested | `python3 play.py cobra` (cobra) |
| 702 | [HyperTalk](game.hypertalk) | Standalone | Untested | Place in a HyperCard button script and click it. |
| 708 | [BlitzBasic](game.bb) | Standalone | Untested | Run in BlitzBasic / Blitz3D. |
| 710 | [Ren'Py](game.rpy) | Standalone | Untested | Use in place of script.rpy in a new Ren’Py game. |
| 714 | [SNOBOL](game.sno.in) | Hosted | Untested | `python3 play.py snobol` (snobol4) |
| 778 | [AutoLISP](game_autocad.lsp) | Standalone | Untested | Load with APPLOAD and run GUESS in AutoCAD. |
| 821 | [Curry](Game.curry.in) | Hosted | Untested | `python3 play.py curry` (pakcs) |
| 827 | [PicoLisp](game.l) | Standalone | Untested | `pil game.l -bye` |
| 833 | [Genie](game.gs) | Standalone | Untested | `valac game.gs && ./game` |
| 887 | [PARI/GP](pari.gp.in) | Hosted | Six cases | `python3 play.py pari-gp` (gp) |
| 898 | [Linden Scripting Language](game.lsl) | Standalone | Untested | Add to an object in the Second Life sandbox. The owner guesses on channel 7 using /7 50. |
| 923 | [DM](game.dm) | Standalone | Untested | Compile in BYOND Dream Maker. Run locally and choose Guess. |
| 930 | [BeanShell](game.bsh) | Standalone | Played | `java -cp bsh.jar bsh.Interpreter game.bsh` |
| 950 | [MAXScript](game.ms) | Standalone | Untested | Evaluate in the 3ds Max MAXScript editor. |
| 992 | [Dc](game.dc) | Standalone | Played | `node ../seeded.mjs dc game.dc (GNU dc)` |
| 995 | [SMT-LIB](game.smt2.in) | Hosted | Six cases | `python3 play.py smt` (z3) |
| 1066 | [rc](game.rc) | Standalone | Untested | `node ../seeded.mjs rc game.rc (Plan 9 rc with read and expr)` |
| 1156 | [Gambas](game.gambas) | Standalone | Untested | `gbs3 game.gambas (Gambas 3)` |
| 1408 | [NetRexx](Game.nrx) | Standalone | Untested | Compile with NetRexxC and run Game with the NetRexx runtime on the classpath. |
| 1918 | [Luau](hint.luau.in) | Hosted | Six cases | `python3 play.py luau` (luau) |
