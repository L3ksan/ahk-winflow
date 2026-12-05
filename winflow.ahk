#Requires AutoHotkey v2.0
#SingleInstance Force

; ahk-winflow - Lightweight window management hotkeys for Windows

A_IconTip := "ahk-winflow (Window Helpers)"

SetupTray()

SetupTray() {
    tray := A_TrayMenu
    tray.Delete()
    tray.Add("ahk-winflow v0.1.0", (*) => ShowStatusTip("Running - use Ctrl+Alt shortcuts"))
    tray.Disable("ahk-winflow v0.1.0")
    tray.Add()
    tray.Add("Reload Script", (*) => Reload())
    tray.Add("Exit", (*) => ExitApp())
}

ShowStatusTip(msg, durationMs := 1200) {
    ToolTip(msg)
    SetTimer(() => ToolTip(), -durationMs)
}

GetActiveMonitorWorkArea(&left, &top, &right, &bottom) {
    hwnd := WinExist("A")
    if !hwnd {
        MonitorGetWorkArea(1, &left, &top, &right, &bottom)
        return false
    }
    WinGetPos(&wx, &wy, &ww, &wh, hwnd)
    cx := wx + ww // 2
    cy := wy + wh // 2

    count := MonitorGetCount()
    loop count {
        MonitorGet(A_Index, &ml, &mt, &mr, &mb)
        if (cx >= ml && cx <= mr && cy >= mt && cy <= mb) {
            MonitorGetWorkArea(A_Index, &left, &top, &right, &bottom)
            return true
        }
    }
    MonitorGetWorkArea(1, &left, &top, &right, &bottom)
    return true
}

; Ctrl + Alt + T: Toggle Always-On-Top for active window
^!t:: {
    hwnd := WinExist("A")
    if !hwnd
        return
    exStyle := WinGetExStyle(hwnd)
    isTop := (exStyle & 0x8) != 0
    WinSetAlwaysOnTop(!isTop, hwnd)
    ShowStatusTip(isTop ? "Always-On-Top: OFF" : "Always-On-Top: ON")
}

; Ctrl + Alt + C: Center active window (80% of monitor work area)
^!c:: {
    hwnd := WinExist("A")
    if !hwnd
        return
    if WinGetMinMax(hwnd) != 0
        WinRestore(hwnd)

    GetActiveMonitorWorkArea(&ml, &mt, &mr, &mb)
    mw := mr - ml
    mh := mb - mt
    w := Round(mw * 0.8)
    h := Round(mh * 0.8)
    x := ml + (mw - w) // 2
    y := mt + (mh - h) // 2
    WinMove(x, y, w, h, hwnd)
}

; Ctrl + Alt + Left: Snap active window to left half
^!Left:: {
    hwnd := WinExist("A")
    if !hwnd
        return
    if WinGetMinMax(hwnd) != 0
        WinRestore(hwnd)

    GetActiveMonitorWorkArea(&ml, &mt, &mr, &mb)
    w := (mr - ml) // 2
    h := mb - mt
    WinMove(ml, mt, w, h, hwnd)
}

; Ctrl + Alt + Right: Snap active window to right half
^!Right:: {
    hwnd := WinExist("A")
    if !hwnd
        return
    if WinGetMinMax(hwnd) != 0
        WinRestore(hwnd)

    GetActiveMonitorWorkArea(&ml, &mt, &mr, &mb)
    w := (mr - ml) // 2
    h := mb - mt
    WinMove(ml + w, mt, w, h, hwnd)
}

; Ctrl + Alt + Down: Decrease window opacity
^!Down:: {
    AdjustOpacity(-25)
}

; Ctrl + Alt + Up: Increase window opacity
^!Up:: {
    AdjustOpacity(25)
}

; Ctrl + Alt + R: Reset window opacity to 100%
^!r:: {
    hwnd := WinExist("A")
    if !hwnd
        return
    WinSetTransparent("Off", hwnd)
    ShowStatusTip("Opacity: 100%")
}

AdjustOpacity(delta) {
    hwnd := WinExist("A")
    if !hwnd
        return
    current := WinGetTransparent(hwnd)
    if (current = "")
        current := 255
    next := Max(90, Min(255, current + delta))
    if (next >= 255) {
        WinSetTransparent("Off", hwnd)
        ShowStatusTip("Opacity: 100%")
    } else {
        WinSetTransparent(next, hwnd)
        pct := Round((next / 255) * 100)
        ShowStatusTip("Opacity: " pct "%")
    }
}
