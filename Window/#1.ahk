#Requires AutoHotkey v2

; -----------------------------------------------------------------
; 활성 창이 Visual Studio 또는 Rider일 때만 작동
; -----------------------------------------------------------------
#HotIf (WinActive("ahk_exe devenv.exe") || WinActive("ahk_exe rider64.exe")) && !WinActive("ahk_exe blender.exe")

#1::
{
    StartTime := A_TickCount
    KeyWait "1"
    Elapsed := (A_TickCount - StartTime) / 1000.0

    if (Elapsed < 0.2)
    {
        SendText 'AB_LOG(LogTemp, Warning, TEXT(""));'
        Send "{Left 33}"
    }
    else if (Elapsed >= 0.2 && Elapsed < 0.55)
    {
        SendText 'AB_LOG(LogTemp, Warning, TEXT("[] : %s"), *.ToString());'
        Send "{Left 24}"
    }
    else if (Elapsed >= 0.55 && Elapsed < 1)
    {
        SendText 'Debug::Print(TEXT(""));'
        Send "{Left 4}"
    }
}

#HotIf

;이거 함수이름까지 출력되는 AB_LOG 사용 기본 로직임. 

;#define LOG_CALLINFO ANSI_TO_TCHAR(__FUNCTION__)
;#define AB_LOG(LogCat, Verbosity, Format, ...) \
;do \
;{ \
;    if (GWorld && GWorld->IsGameWorld()) \
;    { \
;        UE_LOG(LogCat, Verbosity, TEXT("%-70s %s"), \
;        LOG_CALLINFO, \
;        *FString::Printf(Format, ##__VA_ARGS__)); \
;    } \
;} while(0)


; -----------------------------------------------------------------
; Riot Client 전용
; ahk_class Chrome_WidgetWin_1
; ahk_exe Riot Client.exe
; -----------------------------------------------------------------
#HotIf WinActive("ahk_exe Riot Client.exe") && WinActive("ahk_class Chrome_WidgetWin_1")

#1::
{
    StartTime := A_TickCount
    KeyWait "1"
    Elapsed := (A_TickCount - StartTime) / 1000.0

    if (Elapsed < 0.2)
    {
        ; 짧게 누름
        SendText "qkrwoqud12345"
        Sleep 500
        Send "{Tab}"
        SendText "Pjb97541354@#"
    }
    else
    {
        ; 길게 누름
        SendText "Parkjaebyoung1"
        Sleep 500
        Send "{Tab}"
        SendText "Pjb97541354@#"
    }
}

#HotIf