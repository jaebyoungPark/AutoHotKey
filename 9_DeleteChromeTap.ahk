#Requires AutoHotkey v2.0
#SingleInstance Force

#HotIf WinActive("ahk_exe chrome.exe")
Numpad1::CloseAllButFirst()
#HotIf

CloseAllButFirst() {
    hwnd := WinExist("A")
    Loop 200 {  ; 무한 반복 방지
        if !WinActive(hwnd)
            return

        first := GoTab("^1", hwnd)          ; 첫 번째 탭 제목
        if (GoTab("^2", hwnd) = first) {    ; 2번 탭이 없거나 제목이 같음
            if (GoTab("^9", hwnd) = first)  ; 마지막 탭도 같으면 종료
                break
        }
        Send "^{F4}"                        ; 현재 탭 닫기
        Sleep 100
    }
    Send "^1"
}

GoTab(key, hwnd) {
    Send key
    Sleep 100
    return WinGetTitle(hwnd)
}