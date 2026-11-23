#Requires AutoHotkey v2.0
#SingleInstance Force

global OtdDataDir      := EnvGet("LOCALAPPDATA") "\OpenTabletDriver"
global OtdSettingsPath := OtdDataDir "\settings.json"
global DaemonExe       := "OpenTabletDriver.Daemon.exe"

; 실행 스크립트 기준 Blender 폴더 탐색
global BlenderDir := DirExist(A_ScriptDir "\Blender") ? (A_ScriptDir "\Blender") : A_ScriptDir

global PresetInkRel := BlenderDir "\settings_ink_rel.json"
global PresetRel    := BlenderDir "\settings_rel.json"
global DaemonPath   := BlenderDir "\OpenTabletDriver-0.6.8.1_win-x64\OpenTabletDriver.Daemon.exe"

global UseInkRelative := false

; Win + D 로 토글
#d::ToggleOtdRelativeMode()

ToggleOtdRelativeMode() {
    global UseInkRelative, OtdSettingsPath, PresetInkRel, PresetRel, DaemonExe, DaemonPath, BlenderDir

    UseInkRelative := !UseInkRelative
    srcFile := UseInkRelative ? PresetInkRel : PresetRel
    modeLabel := UseInkRelative ? "Windows Ink Relative Mode" : "Relative Mode"

    if !FileExist(srcFile) {
        foundList := GetJsonFileList(BlenderDir)
        msg := "프리셋 파일 없음 (" modeLabel ")`n찾은 경로: " srcFile "`n`n[" BlenderDir "] 내 JSON:`n" foundList
        ShowOtdToolTip(msg, 4500)
        return
    }

    if !FileExist(DaemonPath) {
        ShowOtdToolTip("데몬 없음:`n" DaemonPath, 3500)
        return
    }

    if ProcessExist(DaemonExe) {
        ProcessClose(DaemonExe)
        ProcessWaitClose(DaemonExe, 3)
    }

    FileCopy(srcFile, OtdSettingsPath, 1)
    Run('"' DaemonPath '"', , "Hide")

    ShowOtdToolTip("변경됨 → " modeLabel, 1500)
}

GetJsonFileList(dir) {
    if !DirExist(dir)
        return "(폴더 없음: " dir ")"
    list := ""
    Loop Files, dir "\*.json" {
        list .= "- " A_LoopFileName "`n"
    }
    return list != "" ? list : "(.json 파일 없음)"
}

ShowOtdToolTip(msg, durationMs := 1500) {
    ToolTip(msg)
    SetTimer(() => ToolTip(), -durationMs)
}