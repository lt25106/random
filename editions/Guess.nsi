!include "nsDialogs.nsh"
!include "LogicLib.nsh"
Name "Guess 0 to 100"
OutFile "Guess.exe"
RequestExecutionLevel user
Page custom Game
Var Answer
Var Tries
Var Hint
Var Entry

Function Game
  nsDialogs::Create 1018
  Pop $0
  System::Call 'kernel32::GetTickCount() i.r0'
  IntOp $0 $0 & 0x7FFFFFFF
  IntOp $Answer $0 % 101
  StrCpy $Tries 0
  ${NSD_CreateLabel} 0 0 100% 14u "Guess 0 to 100"
  Pop $Hint
  ${NSD_CreateNumber} 0 20u 50% 14u ""
  Pop $Entry
  ${NSD_CreateButton} 0 42u 50% 16u "Guess"
  Pop $0
  ${NSD_OnClick} $0 Check
  nsDialogs::Show
FunctionEnd

Function Check
  Pop $0
  ${NSD_GetText} $Entry $1
  ${If} $1 == ""
  ${OrIf} $1 > 100
    Return
  ${EndIf}
  IntOp $Tries $Tries + 1
  ${If} $1 = $Answer
    MessageBox MB_OK "Correct! Guesses taken: $Tries"
    Quit
  ${ElseIf} $1 < $Answer
    ${NSD_SetText} $Hint "Too low!"
  ${Else}
    ${NSD_SetText} $Hint "Too high!"
  ${EndIf}
FunctionEnd

Section
SectionEnd
