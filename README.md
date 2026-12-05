# ahk-winflow

A minimal, zero-bloat AutoHotkey v2 script for quick Windows window management: pinning windows on top, multi-monitor snapping, centering, and adjusting window opacity.

## Requirements

- Windows 10 or Windows 11
- [AutoHotkey v2.0+](https://www.autohotkey.com/)

## Hotkeys

| Shortcut | Action |
| --- | --- |
| `Ctrl + Alt + T` | Toggle Always-On-Top for the active window |
| `Ctrl + Alt + C` | Center active window at 80% of the current monitor work area |
| `Ctrl + Alt + Left` | Snap active window to the left half of the current monitor |
| `Ctrl + Alt + Right` | Snap active window to the right half of the current monitor |
| `Ctrl + Alt + Down` | Decrease active window opacity |
| `Ctrl + Alt + Up` | Increase active window opacity |
| `Ctrl + Alt + R` | Reset active window opacity to 100% |

## Usage

1. Install AutoHotkey v2.0 or newer.
2. Double-click `winflow.ahk` to run it in the system tray.
3. (Optional) Place a shortcut to `winflow.ahk` in `shell:startup` (`Win + R` -> `shell:startup`) to launch it automatically on login.

## License

MIT
