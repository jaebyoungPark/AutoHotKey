#Requires AutoHotkey v2.0
#SingleInstance Force
; 파일명 : MediaSpeed.ahk
;^!+o 과 ^!+p 전부 있음. 


; 언리얼이나 비주얼스튜디오의 컴파일이나 저장은 절대 Main 의MouseOverExe 같은 커서인식으로 active 여부를 판별하지
; 말고, 너가 직접 마우스 클릭해서 활성화 시키고 winactive 로 실행해. 안그러면 저장 안될 가능성이 있어서 진짜 위험하다. 

; ⚠️ [중요] main.ahk에 선언된 외부 전역 변수 및 배열을 안전하게 참조하기 위해 상단 선언
global unrealExes

HandleCtrlAltShiftP()
{
    global unrealExes
    start := A_TickCount

    ; p 키가 실제로 눌려 있을 때만 최대 200ms 떼어짐 대기
    if GetKeyState("p", "P") {
        isReleased := KeyWait("p", "T0.2")
    } else {
        isReleased := true
    }
    elapsed := A_TickCount - start

    ; 🔍 마우스 커서 아래에 있는 창의 ID(Hwnd)와 타이틀을 정확히 가져옴
    MouseGetPos ,, &mouseHwnd
    try {
        title := WinGetTitle("ahk_id " mouseHwnd)
    } catch {
        title := ""
    }

    ; [최우선] 짧게 뗐을 때 -> 가상 잠금 즉시 토글 (경계값 230ms로 여유 확보)
    if (
        elapsed < 230
        && isReleased
        && !InStr(title, "Udemy")
        && !InStr(title, "YouTube")
        && !InStr(title, "블렌더")
        && !InStr(title, "콜로소")
        && !WinActive("ahk_exe GOM64.EXE")
        && !WinActive("ahk_class PotPlayer64")
        && !WinActive("ahk_exe PotPlayer64.exe")
    ) {
        ToggleVirtualLock()
        return
    }

    ; [PotPlayer64] c 두 번 입력
    if (WinActive("ahk_class PotPlayer64") || WinActive("ahk_exe PotPlayer64.exe")) {
        if (elapsed < 250) {
            SendInput "cc"
            ToolTip "▶ PotPlayer: cc"
            SetTimer(() => ToolTip(), -700)
            return
        }
    }

; [1] GOM64
if WinActive("ahk_exe GOM64.EXE") {
    if (elapsed < 250) {
        SendInput "+{SC028 2}"
        ToolTip "GOM64: Shift + '"
        SetTimer(() => ToolTip(), -700)
        return
    }
}

    ; [3] 콜로소 학습 페이지 (마우스 위치 창 활성화 -> 스피드업 ccc)
    if InStr(title, "콜로소") {
        EnsureWindowActive(mouseHwnd)
        ToolTip "▶ Speed Up 4(Colosso)"
        SetTimer(() => ToolTip(), -700)
        SendInput "ccc"
        return
    }

    ; [4] YouTube (마우스 위치 창 활성화 로직 반영)
    if InStr(title, "YouTube") {
        EnsureWindowActive(mouseHwnd)
        ToolTip "▶ Speed Up"
        SetTimer(() => ToolTip(), -700)
        SendInput "+."
        return
    }
    
    ; [5] Udemy (마우스 위치 창 활성화 로직 반영)
    if InStr(title, "Udemy") {
        EnsureWindowActive(mouseHwnd)
        ToolTip "▶ Speed Up"
        SetTimer(() => ToolTip(), -700)
        SendInput "+{Right}"
        return
    }

; [6] Visual Studio / VS Code / Rider 특정 기능
if WinActive("ahk_exe devenv.exe")
    || WinActive("ahk_exe Code.exe")
    || WinActive("ahk_exe rider64.exe") {

    if (elapsed >= 200 && elapsed < 550) {
        ToolTip "Header"
        SetTimer(() => ToolTip(), -600)
        Send "^!{F12}"
        return
    }
}
    
    ; [7] Unreal Engine 특정 기능 (Content Drawer 열기)
    isUnrealMouseOver := false
    for exe in unrealExes {
        if MouseOverExe(exe) {
            isUnrealMouseOver := true
            break
        }
    }

    if (isUnrealMouseOver) {
        if (elapsed >= 200 && elapsed < 450) {
            WinActivate("ahk_id " mouseHwnd)      
            CoordMode "Mouse", "Screen"
            ToolTip "Content Drawer"
            SetTimer(() => ToolTip(), -700)
            Send "^ "
            return
        }
    }
}

; 윈도우에 키를 보내지 않고, 오직 스크립트 내부 상태만 토글하는 함수
ToggleVirtualLock() {
    global isVirtualDown, isComboTriggered
    
    isVirtualDown := !isVirtualDown 
    
    if (isVirtualDown) {
        isComboTriggered := false
        SoundPlay "C:\Windows\Media\Windows Notify System Generic.wav"
        ShowDebug("가상 잠금 ON (숫자 사용 가능)")
    } else {
        SoundPlay "C:\Windows\Media\Windows Critical Stop.wav"
        ShowDebug("가상 잠금 OFF (플랫폼 스위칭)")
    }
}

HandleCtrlAltShiftO()
{
global unrealExes
global magnifierOn1

start := A_TickCount
KeyWait "o"
elapsed := A_TickCount - start

; 마우스 커서 아래 창의 HWND 획득
MouseGetPos ,, &mouseHwnd

; [PotPlayer64] x 두 번 입력
if (WinActive("ahk_class PotPlayer64") || WinActive("ahk_exe PotPlayer64.exe")) {
    if (elapsed < 250) {
        SendInput "xx"
        ToolTip "◀ PotPlayer: xx"
        SetTimer(() => ToolTip(), -700)
        return
    }
}

; [1] GOM64
if WinActive("ahk_exe GOM64.EXE") {
    if (elapsed < 250) {
        Send "xx"
        return
    }
}

; [2] Notepad
if (WinActive("ahk_exe notepad.exe")
    || WinActive("ahk_exe Notepad.exe")
    || WinActive("ahk_class Notepad")) {
    if (elapsed < 200) {
        Send "^s"
        ToolTip "💾 저장 완료"
        SetTimer(() => ToolTip(), -500)
    }
    return
}



; 마우스 아래 창의 제목 획득
try {
    mouseTitle := WinGetTitle("ahk_id " mouseHwnd)
} catch {
    mouseTitle := ""
}

; [4] 콜로소
if InStr(mouseTitle, "콜로소") {
    EnsureWindowActive(mouseHwnd)
    ToolTip "◀ Speed Down (Colosso)"
    SetTimer(() => ToolTip(), -700)
    SendInput "xxx"
    return
}

; YouTube
if InStr(mouseTitle, "YouTube") {
    if (elapsed < 250) {
        SendInput "+,"
        return
    }
    else {
        SendInput "^#/"
        return
    }
}

; [6] Udemy
if InStr(mouseTitle, "Udemy") {
    EnsureWindowActive(mouseHwnd)
    ToolTip "◀ Speed Down"
    SetTimer(() => ToolTip(), -700)
    SendInput "+{Left}"
    return
}

; [7] Unreal Engine
isUnrealMouseOver := false

for exe in unrealExes {
    if MouseOverExe(exe) {
        isUnrealMouseOver := true
        break
    }
}

if (isUnrealMouseOver) {
    if (elapsed < 200) {
        WinActivate("ahk_id " mouseHwnd)

        if !WinWaitActive("ahk_id " mouseHwnd, , 1) {
            ToolTip "❌ 활성화 실패"
            SetTimer(() => ToolTip(), -1000)
            return
        }

        ToolTip "컴파일 후 저장. v2"
        SetTimer(() => ToolTip(), -700)

        Click "Left"
        Sleep 100
        Send "{F7}"
        Sleep 40
        Sleep 250
        Send "^+s"
        return
    }
}

; [8] Visual Studio / VS Code / Rider
if WinActive("ahk_exe devenv.exe")
    || WinActive("ahk_exe Code.exe")
    || WinActive("ahk_exe rider64.exe")
    || InStr(mouseTitle, "Visual Studio")
    || InStr(mouseTitle, "Visual Studio Code")
    || InStr(mouseTitle, "Rider") {

    ; 커서가 있는 창을 확실히 클릭해서 활성화
    EnsureWindowActive(mouseHwnd)

    if (elapsed < 200) {
        if WinActive("ahk_exe rider64.exe") || InStr(mouseTitle, "Rider") {
            ToolTip "💬 Rider: 블록 주석 토글 (Ctrl + Shift + /)"
            SetTimer(() => ToolTip(), -600)
            Send "^+/"
        }
        else {
            ToolTip "💬 주석 토글 (Ctrl + /)"
            SetTimer(() => ToolTip(), -600)
            Send "^/"
        }
    }
    else if (elapsed < 600) {
        ToolTip "Def"
        SetTimer(() => ToolTip(), -600)
        Send "{F12}"
    }
    return
}

; [9] Blender
if WinActive("ahk_exe blender.exe") {
    if (elapsed < 200) {
        Send "{Ctrl up}{Shift up}{Alt up}"
        Sleep 50
        SendEvent "{Alt down}p{Alt up}"

        ToolTip "🟧 Blender: Alt + P (Event 방식)"
        SetTimer(() => ToolTip(), -1000)
        return
    }
}

; [10] 위의 어떤 조건에도 해당하지 않으면 기본 동작
SendInput "^#/"

}

; ==============================================================================
; 1. Ctrl+Alt+Shift+P 단축키 구역 (함수형 구조로 리팩토링)
; ==============================================================================
^!+p:: HandleCtrlAltShiftP()
#Space:: HandleCtrlAltShiftP() ;마우스말고 키보드로만 하고 싶을 때(스컬핑할때 펜으로 못하는 경우)
#s:: HandleCtrlAltShiftP()

; ==============================================================================
; 2. 한/영 키(vk15) 자체를 물리적으로 제어하는 구역
; ==============================================================================
~vk15:: {
    global isComboTriggered := false
}

~vk15 up:: {
    global isComboTriggered, isVirtualDown
}

; ==============================================================================
; 3. 조합 키 작동 구역
; ==============================================================================
#HotIf GetKeyState("vk15", "P") || isVirtualDown
$1:: HandleKey("1")
$2:: HandleKey("2")
$3:: HandleKey("3")
$4:: HandleKey("4")
$5:: HandleKey("5")
$6:: HandleKey("6")
$7:: HandleKey("7")
$8:: HandleKey("8")
$9:: HandleKey("9")
$0:: HandleKey("0")
#HotIf

; --- [구역 B] 넘패드 키 구역 ---
#HotIf isVirtualDown
$Numpad1::SendInput "{Blind}{Numpad1}"
$Numpad2::SendInput "{Blind}{Numpad2}"
$Numpad3::SendInput "{Blind}{Numpad3}"
$Numpad4::SendInput "{Blind}{Numpad4}"
$Numpad5::SendInput "{Blind}{Numpad5}"
$Numpad6::SendInput "{Blind}{Numpad6}"
$Numpad7::SendInput "{Blind}{Numpad7}"
$Numpad8::SendInput "{Blind}{Numpad8}"
$Numpad9::SendInput "{Blind}{Numpad9}"
$Numpad0::SendInput "{Blind}{Numpad0}"

$NumpadDiv::SendInput "{Blind}{NumpadDiv}"      ; /
$NumpadMult::SendInput "{Blind}{NumpadMult}"    ; *
$NumpadSub::SendInput "{Blind}{NumpadSub}"      ; -
$NumpadAdd::SendInput "{Blind}{NumpadAdd}"      ; +
#HotIf

HandleKey(num) {
    global isComboTriggered, isVirtualDown
    
    if (!isVirtualDown && !isComboTriggered) {
        Send("{vk15}") HandleCtrlAltShiftO()
        ShowDebug("숫자 입력 감지: 한/영 즉시 원상복구!")
    }
    
    isComboTriggered := true
    SendInput(num)
}

ShowDebug(message) {
    ToolTip("[디버깅] " message)
    SetTimer(() => ToolTip(), -1000)
}


; ==============================
; 4. Ctrl+Alt+Shift+O 구역
; ==============================

^!+o::
{
 HandleCtrlAltShiftO()
}
#a:: HandleCtrlAltShiftO()


;==============================================================================
; 5. Udemy 전용 단축키 (선호 버전 2 적용)
; ==============================================================================
$+,::
{
    if WinActive("ahk_exe chrome.exe") && InStr(WinGetTitle("A"), "Udemy") {
        ToolTip "◀ Speed Down"
        SetTimer(() => ToolTip(), -700)
        SendInput "+{Left}"
    } else {
        SendInput "+,"
    }
}

$+.::
{
    if WinActive("ahk_exe chrome.exe") && InStr(WinGetTitle("A"), "Udemy") {
        ToolTip "▶ Speed Up"
        SetTimer(() => ToolTip(), -700)
        SendInput "+{Right}"
    } else {
        SendInput "+."
    }
}