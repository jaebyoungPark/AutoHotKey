#Requires AutoHotkey v2.0
#SingleInstance Force

SetTitleMatchMode 2

#HotIf WinActive("Course: Blender to Unreal Engine Character Creation ahk_exe chrome.exe")

$Space::
{
    CoordMode "Mouse", "Screen"

    ; 현재 마우스 위치 저장
    MouseGetPos &oldX, &oldY

    ; 마우스 이동 잠금
    BlockInput "MouseMove"

    ; Udemy 재생 / 일시정지 클릭
    MouseMove 22, 1058, 0
    Click "Left"

    ; 기존 마우스 위치로 복귀
    MouseMove oldX, oldY, 0

    ; 마우스 이동 잠금 해제
    BlockInput "MouseMoveOff"

    ToolTip "Udemy 재생 / 일시정지"
    SetTimer () => ToolTip(), -300
}

#HotIf