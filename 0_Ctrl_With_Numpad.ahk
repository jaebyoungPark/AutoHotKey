#Requires AutoHotkey v2.0
#SingleInstance Off

SoundDir := "E:\Programs\MyGits\AutoHotKey\Auto_HotKey\Sounds"

OnSound  := SoundDir "\notify_Amplified.wav"
OffSound := SoundDir "\Windows Critical Stop_Amplified.wav"

; ==================================================
; 실행 중인 동일 EXE가 있는지 확인
; ==================================================

DetectHiddenWindows true

for hwnd in WinGetList("ahk_exe " A_ScriptName)
{
    pid := WinGetPID("ahk_id " hwnd)
    currentPID := DllCall("GetCurrentProcessId", "UInt")

    if (pid != currentPID)
    {
        ; 기존 프로세스 종료
        ProcessClose(pid)

        ; 종료 사운드 (재생이 끝날 때까지 대기)
        SoundPlay(OffSound, true)

        ExitApp
    }
}

; 새로 켜지는 경우
SoundPlay(OnSound)


; ==================================================
; Numpad Hotkeys (크롬 창에서만 작동)
; ==================================================

#HotIf WinActive("ahk_exe chrome.exe")

Numpad1::CloseAllButFirst()

Numpad4::
{
    Send "{Left 2}"
    ShowTip("←")
}

Numpad6::
{
    Send "{Right 2}"
    ShowTip("→")
}

Numpad8::
{
    if InStr(WinGetTitle("A"), "Udemy")
        Send "+{Right}"
    else
        Send "Udemy:스피드업"

    ShowTip("→")
}

Numpad2::
{
    if InStr(WinGetTitle("A"), "Udemy")
        Send "+{Left}"
    else
        Send "+l"

    ShowTip("Udemy:스피드다운")
}

Numpad5::
{
    Send "{Space}"
    ShowTip("␣")
}

#HotIf


; ==================================================
; Functions
; ==================================================

ShowTip(text) {
    ToolTip text
    SetTimer () => ToolTip(), -500
}

CloseAllButFirst() {
    hwnd := WinExist("A")
    Loop 200 {  ; 무한 반복 방지
        if !WinActive(hwnd)
            return

        first := GoTab("^1", hwnd)
        if (GoTab("^2", hwnd) = first) {
            if (GoTab("^9", hwnd) = first)
                break
        }
        Send "^{F4}"
        Sleep 100
    }
    Send "^1"
}

GoTab(key, hwnd) {
    Send key
    Sleep 100
    return WinGetTitle(hwnd)
}