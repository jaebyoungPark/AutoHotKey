#Requires AutoHotkey v2

ShowCtrl2Tip(msg)
{
    ToolTip msg
    SetTimer () => ToolTip(), -700
}

; Visual Studio 또는 Rider에서만 작동
#HotIf (WinActive("ahk_exe devenv.exe") || WinActive("ahk_exe rider64.exe")) && !WinActive("ahk_exe blender.exe")

$^2::
{
    start := A_TickCount
    KeyWait "2"
    elapsed := (A_TickCount - start) / 1000.0

    ; 0.2초 미만 → *.ToString()
    if (elapsed < 0.2)
    {
        ShowCtrl2Tip("⌨ *.ToString() 입력")
        SendText ", *.ToString()"
        Send "{Left 11}"
        return
    }

    ; 0.2 ~ 0.55초 → [] : %s
    if (elapsed <= 0.55)
    {
        ShowCtrl2Tip("⌨ [] : %s 입력")
        SendText ", [] : %s"
        Send "{Left 6}"
        return
    }
}

#HotIf