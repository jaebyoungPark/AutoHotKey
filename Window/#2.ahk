#Requires AutoHotkey v2

; -----------------------------------------------------------------
; 활성 창이 Visual Studio 또는 Rider일 때만 작동
; -----------------------------------------------------------------
#HotIf (WinActive("ahk_exe devenv.exe") || WinActive("ahk_exe rider64.exe")) && !WinActive("ahk_exe blender.exe")

#2::
{
    StartTime := A_TickCount
    KeyWait "2"
    Elapsed := (A_TickCount - StartTime) / 1000.0

    if (Elapsed < 0.2)
    {
        SendText 'AB_LOG_SEPARATOR();'
        Send "{Left 33}"
    }
    else if (Elapsed >= 0.2 && Elapsed < 0.55)
    {
        SendText 'AB_LOG(LogTemp, Warning, TEXT("[] : %.2f"), );'
        Send "{Left 24}"
    }
    else if (Elapsed >= 0.55 && Elapsed < 1)
    {
        SendText 'Debug::Print(TEXT(""));'
        Send "{Left 4}"
    }
}

#HotIf

; -----------------------------------------------------------------
; Riot Client 전용
; -----------------------------------------------------------------
#HotIf WinActive("ahk_exe Riot Client.exe")

#2::
{
    StartTime := A_TickCount
    KeyWait "2"
    Elapsed := (A_TickCount - StartTime) / 1000.0

    if (Elapsed < 0.2)
    {
        SendText "qkwroqud123"
        Sleep 500
        Send "{Tab}"
        SendText "Pjb97541354@#"
    }
    else if (Elapsed >= 0.2 && Elapsed < 0.55)
    {
        ; 길게 누르기 동작은 비워둠
    }
}

#HotIf