#NoEnv
SendMode Input
SetWorkingDir %A_ScriptDir%
#Persistent

; === Variables ===
Running := false
Cooldown := 1000
KeysToPress := ""

; === GUI ===
Gui, Font, s10  ; Slightly bigger text

; Keys input
Gui, Add, Text, x10 y10, Keys to press (examples below):
Gui, Add, Edit, vKeysInput x10 y30 w430 h25, 

; Cooldown input
Gui, Add, Text, x10 y65, Cooldown (ms):
Gui, Add, Edit, vCooldownInput x10 y85 w100 h25, 1000

; Start/Stop button
Gui, Add, Button, gStartStop x10 y120 w100 h30, Start / Stop

; Scrollable instructions
Gui, Add, Edit, vInstructions x10 y160 w430 h280 ReadOnly +VScroll +WantCtrlA,
(
Enter = {Enter}
Space = {Space}
Tab = {Tab}
Escape = {Esc}
Ctrl = ^
Shift = +
Alt = !
F1-F12 = {F1} ... {F12}

Examples:
Single keys: a, b, 1, 9
Combinations: ^c (Ctrl+C), +a (Shift+A), !b (Alt+B)
Multiple modifiers: ^+!a (Ctrl+Shift+Alt+A)
Mouse clicks: {Click}, {Click right}
Sequences: a b c, {Enter} ^v
Ranges: a-z, 0-9
Shift + Space: +{Space}
)

; Show GUI
Gui, Show, w460 h460, Key Presser
Return

; === Start / Stop Button ===
StartStop:
    Gui, Submit, NoHide
    KeysToPress := KeysInput
    Cooldown := CooldownInput

    if (Running) {
        Running := false
        SetTimer, PressKeys, Off
        GuiControl,, StartStop, Start / Stop
    } else {
        Running := true
        SetTimer, PressKeys, %Cooldown%
        GuiControl,, StartStop, Stop
    }
Return

; === Press Keys Timer ===
PressKeys:
    if (Running) {
        Send, %KeysToPress%
    }
Return

GuiClose:
    ExitApp
