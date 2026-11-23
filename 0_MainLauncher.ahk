#Requires AutoHotkey v2.0
#SingleInstance Force

SetWorkingDir A_ScriptDir

MainRunning := false

; 파일 경로
MainPath := A_ScriptDir "\0_Main.ahk"
NumpadPath := A_ScriptDir "\0_Ctrl_With_Numpad.ahk"

soundDir := A_ScriptDir "\Sounds\"
soundFile := soundDir "notify_Amplified.wav"

; 사운드 파일 확인
if !FileExist(soundFile)
{
    MsgBox "사운드 파일을 찾을 수 없습니다!`n" soundFile, "파일 경로 오류", "Icon!"
}

; ---------------------------------------------------------
; 자동 실행
; ---------------------------------------------------------

if FileExist(MainPath) && FileExist(NumpadPath)
{
    SoundPlay soundFile

    Run MainPath
    Run NumpadPath

    MainRunning := true

    ToolTip "LAUNCHER START: MAIN + NUMPAD ON"
    SetTimer () => ToolTip(), -1500
}
else
{
    MsgBox "실행 파일을 찾을 수 없습니다.`nMain: " MainPath "`nNumpad: " NumpadPath, "경로 오류", "Icon!"
}

; ---------------------------------------------------------
; F12 단축키
; ---------------------------------------------------------

$F12::
{
    global MainRunning
    global MainPath
    global NumpadPath
    global soundDir

    KeyReleased := KeyWait("F12", "T0.4")

    if (KeyReleased)
    {
        ; 짧게 누르면 원래 F12 전달
        SetKeyDelay -1
        Send "{Blind}{F12}"
    }
    else
    {
        if (!MainRunning)
        {
            ; OFF -> ON

            if FileExist(MainPath) && FileExist(NumpadPath)
            {
                SoundPlay soundDir "notify_Amplified.wav"

                Run MainPath
                Run NumpadPath

                MainRunning := true

                ToolTip "MAIN + NUMPAD ON"
                SetTimer () => ToolTip(), -1200
            }
            else
            {
                MsgBox "실행 파일을 찾을 수 없습니다."
            }
        }
        else
        {
            ; ON -> OFF

            SoundPlay soundDir "Windows Critical Stop_Amplified.wav"

            DetectHiddenWindows true
            SetTitleMatchMode 2

            WinClose "0_Main.ahk ahk_class AutoHotkey"
            WinClose "0_Ctrl_With_Numpad.ahk ahk_class AutoHotkey"

            MainRunning := false

            ToolTip "MAIN + NUMPAD OFF"
            SetTimer () => ToolTip(), -1200
        }

        KeyWait "F12"
    }
}