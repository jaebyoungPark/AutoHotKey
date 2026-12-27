^+!x:: {
    global blockedFile, downloadsDir
    mergedCount := SyncFromLatestDownload(downloadsDir, blockedFile)
    CleanDuplicateDownload(downloadsDir, "youtube_blocked_nicknames")
    CleanDuplicateDownload(downloadsDir, "youtube_blocked_nicknames_ONLY")
    if (mergedCount >= 0)
        ShowToast("동기화 및 중복 파일 정리 완료 (신규 " . mergedCount . "개)")
}

CleanDuplicateDownload(dlDir, baseName) {
    latestPath := ""
    latestTime := ""
    canonical := dlDir . "\" . baseName . ".txt"

    ; baseName.txt 와 baseName (1).txt 등만 정확히 매칭
    loop files, dlDir . "\" . baseName . "*.txt", "F" {
        if !(A_LoopFileName = baseName . ".txt" || RegExMatch(A_LoopFileName, "^" . baseName . " \(\d+\)\.txt$"))
            continue
        if (latestTime = "" || A_LoopFileTimeModified > latestTime) {
            latestTime := A_LoopFileTimeModified
            latestPath := A_LoopFileFullPath
        }
    }

    if (latestPath = "")
        return

    if (latestPath != canonical) {
        FileMove(latestPath, canonical, true)
    }

    loop files, dlDir . "\" . baseName . " (*).txt", "F" {
        if RegExMatch(A_LoopFileName, "^" . baseName . " \(\d+\)\.txt$")
            FileDelete(A_LoopFileFullPath)
    }
}