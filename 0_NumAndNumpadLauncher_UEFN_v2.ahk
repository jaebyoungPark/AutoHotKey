#Requires AutoHotkey v2.0
#SingleInstance Force
#MaxThreadsPerHotkey 2
SetTitleMatchMode("RegEx")

; 파일명 : 0_NumAndNumpadLauncher_UEFN_v2.ahk
; 함수/전역 상태(actionToken 등)는 0_Func_Modules.ahk 에서 가져옴 (같은 폴더에 두기)
#Include "%A_ScriptDir%\0_Func_Modules.ahk"

; 이 스크립트 전용 설정: CapsLock 자동 꺼짐 대기 2.5초
; (0_Func_Modules.ahk 에 capsIdleMs 가 없으면 아래 참고 항목 확인)
capsIdleMs := 2500

; ==================================================
; 메인 파일 전용 함수
; ==================================================
VSCodeSmartLauncher() {
    if ProcessExist("Code.exe") || ProcessExist("code.exe") {
        if hwnd := WinExist("ahk_exe Code.exe") {
            if (WinGetMinMax("ahk_id " hwnd) = -1)
                WinRestore("ahk_id " hwnd)
            WinActivate("ahk_id " hwnd)
            return
        }
    }
    Run("cmd.exe /c start /b code", , "Hide")
}

; ==================================================
; 단축키 매핑 (프로그램 및 웹사이트)
; ==================================================

; --- 블렌더 단축키 ---
Numpad1:: {
    if KeyWait("Numpad1", "T0.27") {
        ActivateOrCycleEx("ahk_exe i)blender\.exe ahk_class GHOST_WindowClass", "blender.exe", true)
    } else {
        Run("blender.exe")
        KeyWait("Numpad1")
    }
}

1:: {
    if KeyWait("1", "T0.27") {
        ActivateOrCycleEx("ahk_exe i)blender\.exe ahk_class GHOST_WindowClass", "blender.exe", true)
    } else {
        Run("blender.exe")
        KeyWait("1")
    }
}

; --- VS Code 스마트 런처 ---
Numpad2:: VSCodeSmartLauncher()
2::        VSCodeSmartLauncher()

Numpad3:: OpenSite("Numpad3", "Udemy|유데미", "https://www.udemy.com/")
3::        OpenSite("3", "Udemy|유데미", "https://www.udemy.com/")

Numpad4:: OpenSite("Numpad4", "치지직|CHZZK", "https://chzzk.naver.com/")
4::        OpenSite("4", "치지직|CHZZK", "https://chzzk.naver.com/")
Numpad5:: OpenSite("Numpad5", "SOOP|아프리카|Afreeca", "https://www.sooplive.com/")
5::        OpenSite("5", "SOOP|아프리카|Afreeca", "https://www.sooplive.com/")
Numpad6:: OpenSite("Numpad6", "YouTube", "https://www.youtube.com/")
6::        OpenSite("6", "YouTube", "https://www.youtube.com/")

; --- Numpad7: 왼쪽 방향키 ---
Numpad7:: {
    Send("{Left}")
    ToolTip("◀")
    SetTimer(() => ToolTip(), -200)
}
7:: {
    Send("{Left}")
    ToolTip("◀")
    SetTimer(() => ToolTip(), -200)
}

; --- Numpad8: ChatGPT (Edge) ---
8::
Numpad8:: {
    global capsComboUsed := true
    OpenEdgeApp("ChatGPT (Edge)", "https://chatgpt.com/")
}

; --- Numpad9: 오른쪽 방향키 ---
Numpad9:: {
    Send("{Right}")
    ToolTip("▶")
    SetTimer(() => ToolTip(), -200)
}
9:: {
    Send("{Right}")
    ToolTip("▶")
    SetTimer(() => ToolTip(), -200)
}

NumLock:: OpenSite("9", "Epic Games Documentation|Epic Developer Community", "https://dev.epicgames.com/documentation/")

; ==================================================
; NumpadAdd (+) 키 (유튜브 환경에서 Shift + .)
; ==================================================
$NumpadAdd::
{
    if WinActive("YouTube") {
        Send("{Shift Down}{.}{Shift Up}")
        ToolTip("⏩ Faster (Shift + .)")
        SetTimer(() => ToolTip(), -200)
        return
    }

    if KeyWait("NumpadAdd", "T0.2") {
    } else {
        KeyWait("NumpadAdd")
    }
}
#HotIf GetKeyState("NumpadAdd", "P")
Numpad0::Send "{Numpad0}"
Numpad1::Send "{Numpad1}"
Numpad2::Send "{Numpad2}"
Numpad3::Send "{Numpad3}"
Numpad4::Send "{Numpad4}"
Numpad5::Send "{Numpad5}"
Numpad6::Send "{Numpad6}"
Numpad7::Send "{Numpad7}"
Numpad8::Send "{Numpad8}"
Numpad9::Send "{Numpad9}"
#HotIf

; --- F3 단축키 ---
$F3:: {
    if WinActive("ahk_exe i)blender\.exe ahk_class GHOST_WindowClass") {
        Send("{F3}")
    } else {
        OpenSite("F3", "Claude", "https://claude.ai/")
    }
}

; ==================================================
; NumpadSub (-) 키 (유튜브 환경에서 Shift + ,)
; ==================================================
NumpadSub:: {
    if WinActive("YouTube") {
        Send("{Shift Down}{,}{Shift Up}")
        ToolTip("⏪ Slower (Shift + ,)")
        SetTimer(() => ToolTip(), -200)
        return
    }

    OpenSite("NumpadSub", "Gemini", "https://gemini.google.com/")
}
F4::         OpenSite("F4", "Gemini", "https://gemini.google.com/")

; 스페이스바 / 전체화면
Numpad0:: {
    if KeyWait("Numpad0", "T0.27")
        Send("{Space}")
    else
        Send("{F11}"), KeyWait("Numpad0")
}

$NumpadDiv:: HandleCtrlShiftA() ; OpenBookmark.ahk 에 있음

NumpadMult:: {
    if KeyWait("NumpadMult", "T0.22") {
        if WinActive("ahk_exe ChatGPT.exe")
            return Send("{Down 2}")
        if WinActive("ahk_exe Photos.exe")
            return Send("{Right}")
        if WinActive("ahk_class UnrealWindow")
            return MoveMouseToOtherMonitor()

        Send("{Space}")
        ToolTip("␣ Space")
        SetTimer(() => ToolTip(), -200)
    } else {
        SendInput("^#/")
        ToolTip("⌨️ ^#/")
        SetTimer(() => ToolTip(), -200)
        KeyWait("NumpadMult")
    }
}

; ==================================================
; [CapsLock + 알파벳/숫자 단축키]
; (capsComboUsed, capsHeld, capsPrev, actionToken 은 0_Func_Modules.ahk 에 선언됨)
; ==================================================
;*CapsLock:: {
;    global capsComboUsed, capsHeld, capsPrev
;    if capsHeld
;        return
;    capsHeld := true
;    capsComboUsed := false
;    capsPrev := GetKeyState("CapsLock", "T")
;    SetCapsLockState(!capsPrev)
;
;    SetTimer(CheckAndTurnOffCapsLock, 0)
;}


;-------------------------------------------------------------------
; *CapsLock 을 사용하다가, 언리얼에디터에서 대소문자변경에 차질이 생겨 아래 CapsDown으로 개편함. 문제는 아직 보이지 않으나, 
; 문제 발생시 일단 위의 *CapsLock으로 돌아가고 이것을 주석처리. 

CapsDown(isNative) {
    global capsComboUsed, capsHeld, capsPrev
    if capsHeld
        return
    capsHeld := true
    capsComboUsed := false
    state := GetKeyState("CapsLock", "T")

    if isNative {
        ; 원래 키가 이미 전환했으므로 이전 상태는 반대값
        capsPrev := !state
    } else {
        capsPrev := state
        SetCapsLockState(!state)
    }

    SetTimer(CheckAndTurnOffCapsLock, 0)
}

; 언리얼/UEFN: 원래 CapsLock 입력을 그대로 전달
#HotIf WinActive("ahk_class UnrealWindow")
~*CapsLock:: CapsDown(true)

; 그 외 프로그램: 기존 방식
#HotIf
*CapsLock:: CapsDown(false)

;-------------------------------------------------------------------


*CapsLock up:: {
    global capsHeld
    capsHeld := false
    SetTimer(CheckAndTurnOffCapsLock, 250)
}
; UEFN 및 일반 Unreal Editor
#HotIf capsHeld

1::
Numpad1:: {
    CapsCombo()
    ToolTip("Unreal Editor")
    SetTimer(() => ToolTip(), -300)

    ; UEFN이 실행 중이면 UEFN 활성화
    if WinExist("ahk_exe UnrealEditorFortnite-Win64-Shipping.exe") {
        ActivateUnrealClean("ahk_exe UnrealEditorFortnite-Win64-Shipping.exe")
    }
    ; DebugGame 빌드가 실행 중이면 활성화
    else if WinExist("ahk_exe UnrealEditor-Win64-DebugGame.exe") {
        ActivateUnrealClean("ahk_exe UnrealEditor-Win64-DebugGame.exe")
    }
    ; 일반 Unreal Editor가 실행 중이면 활성화
    else if WinExist("ahk_exe UnrealEditor.exe") {
        ActivateUnrealClean("ahk_exe UnrealEditor.exe")
    }
}

#HotIf

#HotIf GetKeyState("CapsLock", "P")

; CapsLock + 1 : UEFN
;1::
;Numpad1:: {
;    CapsCombo()
;    ToolTip("UEFN")
;    SetTimer(() => ToolTip(), -300)
;    ActivateUnrealClean("ahk_exe UnrealEditorFortnite-Win64-Shipping.exe")
;}

2::
Numpad2:: {
CapsCombo()

windows := []

; 실행 중인 IDE 창 수집
for exe in ["Code.exe", "devenv.exe", "rider64.exe"] {
    for hwnd in WinGetList("ahk_exe " exe) {
        windows.Push(hwnd)
    }
}

if (windows.Length = 0)
    return

; 현재 활성 창 확인
current := WinExist("A")
nextIndex := 1

; 현재 창 다음에 있는 창 선택
for index, hwnd in windows {
    if (hwnd = current) {
        nextIndex := Mod(index, windows.Length) + 1
        break
    }
}

; 선택한 창 활성화
target := windows[nextIndex]

if (WinGetMinMax("ahk_id " target) = -1)
    WinRestore("ahk_id " target)

WinActivate("ahk_id " target)

}

;2::
;Numpad2:: {
;    CapsCombo()
;    ActivateOrCycleEx("ahk_exe i)blender.exe ahk_class GHOST_WindowClass", "blender.exe", false)
;}


;3::
;Numpad3:: {
;    CapsCombo()
;    ActivateOrCycleEx("Patreon ahk_exe chrome.exe", 'chrome.exe --new-window "https://www.patreon.com/DruidMechanics/posts/s2-l8-tuples-167235312?collection=2331829"', false)
;}


3::
Numpad3:: {
    global actionToken
    CapsCombo()
    myToken := actionToken

ActivateOrCycleEx(
"Udemy ahk_exe chrome.exe",
'chrome.exe --new-window "https://www.udemy.com/"',
true
)

    ; 그 사이 다른 CapsLock 조합이 눌렸다면 마우스 이동 취소
    if (myToken != actionToken)
        return

    ; 활성화된 Udemy 창의 중앙으로 마우스 이동
    ;hwnd := WinExist("A")
    ;WinGetPos(&x, &y, &w, &h, "ahk_id " hwnd)
    ;CoordMode("Mouse", "Screen")
    ;DllCall("SetCursorPos", "Int", x + w / 2, "Int", y + h / 2)
}

4::
Numpad4:: {
    CapsCombo()
    ActivateOrCycleEx("ahk_exe notepad++.exe", "C:\Program Files\Notepad++\notepad++.exe", false)
}

5::
Numpad5:: {
    CapsCombo()
    OpenSite("5", "치지직|CHZZK", "https://chzzk.naver.com/")
}

6::
Numpad6:: {
    CapsCombo()
    OpenSite("6", "YouTube", "https://www.youtube.com/")
}

7::
Numpad7:: {
    CapsCombo()
    OpenSite("7", "GOOGLE|구글", "https://www.google.com/")
}

8::
Numpad8:: {
    CapsCombo()
    OpenSite("8", "Photos", "ms-photos:")
}

9::
Numpad9:: {
    CapsCombo()
    CenterMouseAndExecuteMacro()
}

0::
Numpad0:: {
    CapsCombo()
    WinMinimize("A")
}

;F1:: {
;    CapsCombo()
;    if hwnd := WinExist("ahk_exe FortniteClient-Win64-Shipping.exe") {
;        if (WinGetMinMax("ahk_id " hwnd) = -1)
;            WinRestore("ahk_id " hwnd)
;        WinActivate("ahk_id " hwnd)
;    }
;}
; CapsLock + F1 : Fortnite
F1:: {
    CapsCombo()
    ToolTip("Fortnite")
    SetTimer(() => ToolTip(), -300)
    ActivateUnrealClean("ahk_exe FortniteClient-Win64-Shipping.exe")
}

SC029:: {
    CapsCombo()
    OpenEdgeApp("ChatGPT (Edge)", "https://chatgpt.com/")
}

#HotIf