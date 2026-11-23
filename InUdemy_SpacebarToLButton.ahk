#HotIf WinActive("ahk_exe chrome.exe") && InStr(WinGetTitle("A"), "Udemy")

$Space::
{
    SendEvent "{LButton down}"
}

$Space Up::
{
    SendEvent "{LButton up}"
}

#HotIf