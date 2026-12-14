#Requires AutoHotkey v2.0
#SingleInstance Force

; 파일명 : UE_Orthographic.ahk
; Unreal Engine Viewport Orthographic

#HotIf WinActive("ahk_exe UnrealEditor.exe")

CapsLock & s::
{
    Send "!h"
    ToolTip "Front"
    SetTimer () => ToolTip(), -700
}

CapsLock & a::
{
    Send "!k"
    ToolTip "Left"
    SetTimer () => ToolTip(), -700
}

CapsLock & d::
{
    Send "!+k"
    ToolTip "Right"
    SetTimer () => ToolTip(), -700
}

CapsLock & w::
{
    Send "!j"
    ToolTip "Top"
    SetTimer () => ToolTip(), -700
}

CapsLock & x::
{
    Send "!+h"
    ToolTip "Bottom"
    SetTimer () => ToolTip(), -700
}

#HotIf