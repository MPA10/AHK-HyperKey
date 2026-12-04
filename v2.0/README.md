# HyperKey v2.0 for Windows (AutoHotkey v2.0)

This is the **recommended script version** of HyperKey with modern AutoHotkey v2.0 syntax.

---

## What's New in v2.0

### Improvements
- **Modern Syntax**: AutoHotkey v2.0 compatible with cleaner, more maintainable code
- **Better Performance**: Optimized timer and key state management
- **Enhanced Error Handling**: More reliable operation

### Breaking Changes from v1.1
- Requires **AutoHotkey v2.0+** (not compatible with v1.1)
- Updated syntax throughout the script
- See [Migration Info](../docs/migration_info.md) for upgrade instructions

---

## Quick Start

1. Install [AutoHotkey v2.0](https://www.autohotkey.com/)
2. Run `HyperKey_v2.0.ahk`
3. See the [main documentation](../README.md) for all features and shortcuts

---

## Requirements

- **AutoHotkey v2.0+** (not compatible with v1.1)
- **Windows 10/11**
- **US-QWERTY layout** (recommended)

---

## Syntax Reference

This version uses modern AutoHotkey v2.0 syntax:
```autohotkey
#HotIf GetKeyState("CapsLock", "P")
key::Send("{command}")
#HotIf
```

### Customization Examples

**Adding new shortcuts:**
```autohotkey
#HotIf GetKeyState("CapsLock", "P")
yourKey::Send("yourCommand")
#HotIf
```

**App-specific shortcuts:**
```autohotkey
#HotIf GetKeyState("CapsLock", "P") && WinActive("ahk_exe YourApp.exe")
yourKey::Send("yourCommand")
#HotIf
```

---

## Advanced Features

- **Hotkey Blocking Mechanism**: App-specific `#HotIf` variants appear before the CapsLock blocklist so they take precedence when both conditions match. For example, HyperKey+D duplicates a line in VS Code and is blocked by the fallback in other apps without a binding for it. [AutoHotkey hotkey variants](https://doggy8088.github.io/AutoHotkeyDocs/docs/lib/Hotkey.htm#variant)

---

## Migrating from v1.1

1. **Backup** your current setup
2. **Install** AutoHotkey v2.0
3. **Test** v2.0 script before removing v1.1
4. **Update** auto-start configuration

For detailed instructions, see the [Migration Info](../docs/migration_info.md).

---

## Troubleshooting

### Script won't start
- Ensure AutoHotkey v2.0 is installed and set as default
- Right-click `.ahk` file → "Open with" → AutoHotkey v2.0

### Hotkeys not working
- Check for AutoHotkey icon in system tray
- Reload script: right-click tray icon → Reload Script

### Media seeking does nothing

- Background seeking uses the Windows media API, available on Windows 10 version 1809 and later.
- Start seekable playback in a supported browser and check that it appears in the Windows media controls. See [Media Controls](../README.md#background-seeking-v20) for details.

---

## Full Documentation

For all features, shortcuts, visual layout reference, and usage instructions, see the [main README](../README.md).

---

*HyperKey v2.0 - Modern AutoHotkey implementation*
