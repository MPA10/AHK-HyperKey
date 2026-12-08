# HyperKey Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## HyperKey [Unreleased]

### Planned
- Comment enhancements
- Additional application-specific features
- Second layer for advanced shortcuts

---

## HyperKey [2.2.2] - 2026-12-08

### Fixed

- In Obsidian, `CapsLock + E` returns to the note after revealing it with `CapsLock + Shift + E` from the File Explorer. The helper restores keyboard focus in editing mode and preserves reading mode.
- Bundled Obsidian helper updated to v1.0.5. Existing HyperKey installations can update the helper on its own.

---

## HyperKey [2.2.1] - 2026-12-07

### Fixed

- In Obsidian, `CapsLock + Shift + /` opens the File Explorer context menu for the note revealed with `CapsLock + Shift + E`.
- `Esc` and a second press of the menu shortcut close the File Explorer context menu and keep focus on the same row. With the menu closed, `Esc` returns to the note editor.
- Bundled Obsidian helper updated to v1.0.4. Existing HyperKey installations can update the helper on its own.

---

## HyperKey [2.2.0] - 2026-12-04

### Added

- CapsLock + Shift + Volume Down/Up seeks backward/forward 10 seconds through the Windows media session, including when another app has focus.
- ScrollLock controls for volume, mute, and track navigation, plus Pause for play/pause.
- Terminal-specific word selection and deletion shortcuts in Windows Terminal and compatible console windows.
- Obsidian shortcuts for bold, toggling File Explorer focus, revealing the current note, and opening the focused item’s context menu.
- Bundled the optional Obsidian helper plugin for File Explorer focus and context-menu shortcuts, with manual installation instructions.
- CapsLock + Ctrl + L accepts the next word of a visible inline suggestion in VS Code.

### Changed

- Brave back/forward navigation now uses CapsLock + Alt + J/L.

### Removed

- Removed the legacy AutoHotkey v1.1 script and the standalone migration guide from the active branch. Both are preserved under the `legacy-v1.1` tag.

---

## HyperKey [2.1.3] - 2025-12-21

### Added
- Media controls: CapsLock + Volume Mute/Down/Up for Play/Pause, Previous, Next track
- Feature documentation in script header (CORE FEATURES and QUICK START GUIDE)

### Changed
- `SmartDelete` helper function now uses `Send` instead of `SendInput` for better compatibility
- Improved code formatting and whitespace cleanup


---

## HyperKey [2.1.2] - 2025-12-02

### Fixed
- Fixed `InsertPair` reliability issues where paired characters weren't inserted correctly with text before cursor
- Replaced SendText/Send method with clipboard-based insertion for 100% reliability
- Optimized insertion timing (reduced from 50ms to 30ms)
- Added `#Requires AutoHotkey v2.0` directive for version compatibility checking

### Changed
- Moved `InsertPair` helper function to top of script with other helper functions for better organization

---

## HyperKey [2.1.1] - 2025-11-28

### Added
- Improved double-tap CapsLock responsiveness: Escape is now sent immediately on the second tap
- New `InsertPair` helper function for consistent quote and bracket handling

### Fixed
- Fixed duplicate hotkey error by separating single quote (`'::`) and double quote (`+'::`) into distinct hotkeys
- Removed SSMS-specific quote handler that caused conflicts with global quote handling

---

## HyperKey [2.1.0] - 2025-11-26

### Added
- New hotkey: HyperKey + E in VS Code to focus/unfocus Explorer (Ctrl+Shift+E)
- Moved all blocking hotkeys to the end of the script with detailed explanation for correct override behavior

### Changed
- Updated documentation with detailed hotkey blocking mechanism explanations
- Added version comments to all script files for clarity
- Fixed version references in script headers
- Improved changelog formatting and consistency

### Fixed
- Corrected incorrect version references in v1.1 script header

---

## HyperKey [2.0.0] - 2025-11-25

### Added
- AutoHotkey v2.0 compatibility
- Modern syntax implementation
- Project structure based on different AutoHotkey versions 
- Comprehensive migration documentation
- App-specific hotkey (HyperKey + E for VS Code Explorer focus/unfocus to switch quickly between editor and file explorer)

### Changed
- **BREAKING**: Requires AutoHotkey v2.0+
- Updated all hotkey syntax to v2.0 standards
- Improved timer management and key state detection
- Refactored clipboard operations for better reliability
- Moved all blocking hotkeys to the end of the script for correct override behavior. This ensures app-specific hotkeys always take precedence over global blocks.
- Refactored app executable names to use variables for easier maintenance
- Removed obsolete blocking section for cleaner code

### Deprecated
- AutoHotkey v1.1 support (moved to legacy v1.1 branch)

### Documentation
- Complete rewrite of documentation structure
- Added migration information
- New README with version comparison

---

## HyperKey [1.1.0] - 2024-XX-XX

### Added
- SQL Server Management Studio (SSMS) specific shortcuts
- Smart comment toggle for SQL queries
- SELECT-FROM-WHERE template insertion
- Enhanced clipboard history integration
- Improved Unicode quote handling for international layouts
- Context-aware bracket pairing
- File Explorer navigation shortcuts
- Browser navigation enhancements

### Changed
- Improved double-tap CapsLock detection
- Enhanced timer reliability
- Better app-specific hotkey isolation
- Optimized key blocking mechanism

### Fixed
- Resolved conflicts with VS Code auto-bracket features
- Improved reliability in high-CPU situations
- Better handling of rapid CapsLock presses
- Fixed edge cases in word deletion functions

### Documentation
- Added comprehensive feature documentation
- Enhanced visual layout reference
- Added practical examples and use cases

---

## HyperKey [1.0.0] - 2022-XX-XX

### Added
- Initial release of HyperKey-script for Windows
- CapsLock as HyperKey modifier
- Vim-inspired navigation (IJKL)
- Basic clipboard operations (XCV)
- Smart text wrapping for quotes and brackets
- Double-tap CapsLock for Escape
- Right Shift + CapsLock for CapsLock toggle
- App-specific enhancements for VS Code
- Context-aware behavior
- Key blocking mechanism
- Comprehensive documentation

---

## Version History Summary

| Version | Release Date | AutoHotkey | Status |
|---------|--------------|------------|--------|
| 2.2.2  | 2026-12-08  | v2.0+     | ✅ Current |
| 2.2.1  | 2026-12-07  | v2.0+     | ⚠️ Legacy |
| 2.2.0  | 2026-12-04  | v2.0+     | ⚠️ Legacy |
| 2.1.3  | 2025-12-21  | v2.0+     | ⚠️ Legacy |
| 2.1.2  | 2025-12-02  | v2.0+     | ⚠️ Legacy |
| 2.1.1  | 2025-11-28  | v2.0+     | ⚠️ Legacy |
| 2.1.0  | 2025-11-26  | v2.0+     | ⚠️ Legacy |
| 2.0.0  | 2025-11-25  | v2.0+     | ⚠️ Legacy |
| 1.1.0  | 2024-XX-XX  | v1.1+     | ⚠️ Legacy |
| 1.0.0  | 2022-XX-XX  | v1.1+     | ⚠️ Legacy |



