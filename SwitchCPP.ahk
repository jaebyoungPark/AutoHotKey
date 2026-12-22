#Requires AutoHotkey v2.0

;--------------------------------
; XButton2 (앞으로 버튼)
; 0.25초 ~ 0.8초 → VS, Rider, Chrome, GOM64 처리
;--------------------------------

XButton2:: {
start := A_TickCount

; 버튼을 뗄 때까지 대기
KeyWait "XButton2"

elapsed := A_TickCount - start

; 0.25초 이상 0.8초 미만
if (elapsed >= 250 && elapsed < 800) {

    ; ------------------------------
    ; Visual Studio / Rider
    ; ------------------------------
    if WinActive("ahk_exe devenv.exe")
    || WinActive("ahk_exe rider64.exe") {
        SendInput "^k^o"
        ToolTip "SwitchCpp"
        SetTimer () => ToolTip(), -500
    }

    ; ------------------------------
    ; Chrome
    ; ------------------------------
    else if WinActive("ahk_exe chrome.exe") {
        SendInput "f"
        ToolTip "전체 화면"
        SetTimer () => ToolTip(), -500
    }

    ; ------------------------------
    ; GOM64
    ; ------------------------------
    else if WinActive("ahk_exe GOM64.EXE") {
        Send "{Enter}"
        ToolTip "실행"
        SetTimer () => ToolTip(), -500
    }
}
else {
    ; 그 외 시간 → 기본 앞으로 가기
    Send "{XButton2}"
}

}