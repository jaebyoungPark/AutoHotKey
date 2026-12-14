#Requires AutoHotkey v2.0
#SingleInstance Force

SetTitleMatchMode 2

#HotIf WinActive("ahk_exe chrome.exe") && InStr(WinGetTitle("A"), "Udemy")

$Space::
{
    CoordMode "Mouse", "Screen"

    MouseGetPos &oldX, &oldY

    ; 현재 마우스가 위치한 모니터 확인
    MonitorGet MonitorGetPrimary(), &left, &top, &right, &bottom

    Loop MonitorGetCount()
    {
        MonitorGet A_Index, &left, &top, &right, &bottom

        if (oldX >= left && oldX < right && oldY >= top && oldY < bottom)
            break
    }

    BlockInput "MouseMove"

    MouseMove left + 22, top + 1058, 0
    Click "Left"

    MouseMove oldX, oldY, 0

    BlockInput "MouseMoveOff"

    ToolTip "Udemy 재생 / 일시정지"
    SetTimer () => ToolTip(), -300
}

#HotIf