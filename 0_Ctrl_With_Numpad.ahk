#Requires AutoHotkey v2.0
#SingleInstance Force

Numpad4::
{
    Send "{Left 2}"
    ToolTip "←"
    SetTimer () => ToolTip(), -500
}

Numpad6::
{
    Send "{Right 2}"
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
        Send "Udemy:스피드업"

    ToolTip "→"
    SetTimer () => ToolTip(), -500
}

Numpad2::
{
    if InStr(WinGetTitle("A"), "Udemy")
        Send "+{Left}"
    else
        Send "+l"

    ToolTip "Udemy:스피드다운"
    SetTimer () => ToolTip(), -500
}

Numpad5::
{
    Send "{Space}"
    ToolTip "␣"
    SetTimer () => ToolTip(), -500
}