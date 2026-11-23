#Requires AutoHotkey v2.0
#SingleInstance Force

Numpad4::
{
    Send "{Left}"
    ToolTip "←"
    SetTimer () => ToolTip(), -500
}

Numpad6::
{
    Send "{Right}"
    ToolTip "→"
    SetTimer () => ToolTip(), -500
}

;Numpad1::
;{
;    Send "^+a"
;    ToolTip "CSA"
;    SetTimer () => ToolTip(), -500
;}

Numpad8::
{
    if InStr(WinGetTitle("A"), "Udemy")
        Send "+{Right}"
    else
        Send "+'"

    ToolTip "→"
    SetTimer () => ToolTip(), -500
}

Numpad2::
{
    Send "+l"
    ToolTip "L"
    SetTimer () => ToolTip(), -500
}

Numpad5::
{
    Send "{Space}"
    ToolTip "␣"
    SetTimer () => ToolTip(), -500
}