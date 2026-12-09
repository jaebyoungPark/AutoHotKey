#Requires AutoHotkey v2.0
#SingleInstance Force

SetWorkingDir A_ScriptDir

MainRunning := false

; =========================================================
; 여기 목록만 추가 / 삭제 / 수정하면 됩니다.
; =========================================================
TargetScripts := [
    A_ScriptDir "\0_Main.ahk",
    ;A_ScriptDir "\0_Ctrl_With_Numpad.ahk",
    A_ScriptDir "\0_Udemy_PlayMousePosition.ahk"
]

soundDir := A_ScriptDir "\Sounds\"
startSoundFile := soundDir "notify_Amplified.wav"
stopSoundFile  := soundDir "Windows Critical Stop_Amplified.wav"

; 사운드 파일 확인
if !FileExist(startSoundFile)
{
    MsgBox "사운드 파일을 찾을 수 없습니다!`n" startSoundFile, "파일 경로 오류", "Icon!"
}

; ---------------------------------------------------------
; 자동 실행
; ---------------------------------------------------------
if StartTargetScripts(TargetScripts, startSoundFile)
{
    MainRunning := true
    ToolTip "LAUNCHER START: SCRIPTS ON"
    SetTimer () => ToolTip(), -1500
}

; ---------------------------------------------------------
; F12 단축키
; ---------------------------------------------------------
$F12::
{
    global MainRunning, TargetScripts, startSoundFile, stopSoundFile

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
            if StartTargetScripts(TargetScripts, startSoundFile)
            {
                MainRunning := true
                ToolTip "SCRIPTS ON"
                SetTimer () => ToolTip(), -1200
            }
        }
        else
        {
            ; ON -> OFF
            StopTargetScripts(TargetScripts, stopSoundFile)
            MainRunning := false
            ToolTip "SCRIPTS OFF"
            SetTimer () => ToolTip(), -1200
        }

        KeyWait "F12"
    }
}

; ---------------------------------------------------------
; 공통 제어 함수 (경로가 늘어나도 수정 불필요)
; ---------------------------------------------------------
StartTargetScripts(scriptList, soundPath)
{
    missingList := ""

    for scriptPath in scriptList
    {
        if !FileExist(scriptPath)
        {
            missingList .= (missingList != "" ? "`n" : "") scriptPath
        }
    }

    if (missingList != "")
    {
        MsgBox "실행 파일을 찾을 수 없습니다.`n`n" missingList, "경로 오류", "Icon!"
        return false
    }

    if FileExist(soundPath)
        SoundPlay soundPath

    for scriptPath in scriptList
    {
        Run scriptPath
    }

    return true
}

StopTargetScripts(scriptList, soundPath)
{
    if FileExist(soundPath)
        SoundPlay soundPath

    DetectHiddenWindows true
    SetTitleMatchMode 2

    for scriptPath in scriptList
    {
        SplitPath scriptPath, &fileName
        WinClose fileName " ahk_class AutoHotkey"
    }
}