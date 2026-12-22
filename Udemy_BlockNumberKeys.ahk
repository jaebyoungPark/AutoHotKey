; ==================================================
; [Udemy 환경] 숫자키 1~6 비활성화
; ==================================================
#HotIf WinActive("ahk_exe chrome.exe") && InStr(WinGetTitle("A"), "Udemy")

1::Return
2::Return
3::Return
4::Return
5::Return
6::Return

#HotIf