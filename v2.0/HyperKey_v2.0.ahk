; 88  88 Yb  dP 88""Yb 888888 88""Yb 88  dP 888888 Yb  dP        db    88  88 88  dP     
; 88  88  YbdP  88__dP 88__   88__dP 88odP  88__    YbdP        dPYb   88  88 88odP      
; 888888   8P   88"""  88""   88"Yb  88"Yb  88""     8P   .o.  dP__Yb  888888 88"Yb      
; 88  88  dP    88     888888 88  Yb 88  Yb 888888  dP    `"' dP""""Yb 88  88 88  Yb   
;
; 88""Yb Yb  dP        o        8b    d8 88 88  dP 888888 88""Yb    db      .d  dP"Yb  
; 88__dP  YbdP      `8.8.8'     88b  d88 88 88odP  88__   88__dP   dPYb   .d88 dP   Yb 
; 88""Yb   8P       .8.8.8.     88YbdP88 88 88"Yb  88""   88"""   dP__Yb    88 Yb   dP 
; 88oodP  dP           "        88 YY 88 88 88  Yb 888888 88     dP""""Yb   88  YbodP  
;
; HyperKey Script Version: 2.1.3
; Compatible with AutoHotkey v2.0+
#Requires AutoHotkey v2.0
;
; ================================================================================================
; HYPERKEY WINDOWS SCRIPT v2.0 - Advanced Keyboard Productivity Enhancement
; ================================================================================================
;
; WHAT IS A HYPERKEY?
; -------------------
; A HyperKey transforms an underutilized key (CapsLock) into a powerful modifier key that unlocks
; a complete secondary keyboard layer. Think of it as Ctrl, Alt, or Shift - but better, because
; it's positioned on the home row and doesn't conflict with existing shortcuts.
;
; WHY USE A HYPERKEY?
; -------------------
; • Ergonomic: Keep your hands on the home row - no reaching for arrow keys or mouse
; • Efficient: Execute complex actions with simple key combinations
; • Consistent: Same shortcuts work across all applications with context-aware behavior
; • Powerful: Access unlimited custom shortcuts without memorizing complex key chords
;
; CORE FEATURES OF THIS SCRIPT:
; ------------------------------
; ✓ Vim-Inspired Navigation   - HyperKey + IJKL for cursor movement (no arrow keys needed)
; ✓ Smart Text Manipulation   - Duplicate lines, smart delete, word-by-word movement
; ✓ Context-Aware Shortcuts   - Same key does different things in different apps
; ✓ Smart Wrapping            - Auto-pair quotes, brackets, parentheses with cursor positioning
; ✓ Clipboard Operations      - Quick cut/copy/paste/select-all on home row
; ✓ Media Controls            - Play/pause, previous/next track, and browser media seeking
; ✓ Double-Tap Escape         - Quick double-tap on CapsLock sends Escape 
; ✓ App-Specific Enhancements - Custom shortcuts for VS Code, SSMS, Obsidian, Brave, and more
;
; KEYBOARD LAYOUT:
; ----------------
; Optimized for: US-ANSI/QWERTY layout
; Note: This script may behave unexpectedly on AZERTY or other QWERTY layouts - adjust accordingly.
;
; QUICK START GUIDE:
; ------------------
; 1. Hold CapsLock + J/K/L/I = Move cursor (Left/Down/Right/Up) 
; 2. Hold CapsLock + H/; = Jump word left/right
; 3. Hold CapsLock + U/O = Jump to start/end of line
; 4. Hold CapsLock + X/C/V = Cut/Copy/Paste (home row clipboard!)
; 5. Hold CapsLock + D = Duplicate current line (context-aware)
; 6. Hold CapsLock + N/M = Smart delete word/character left of cursor
; 7. Hold CapsLock + ,/. = Smart delete word/character right of cursor
; 8. Hold CapsLock + Volume Mute/Down/Up = Play/Pause, Previous/Next track
;    Add Shift to Volume Down/Up to seek backward/forward 10 seconds, even in another app
; 9. Double-tap CapsLock quickly = Send Escape key (sent instantly on second tap)
; 10. RShift + CapsLock = Toggle actual CapsLock on/off
;
; Add Shift to any navigation key to select while moving!
;
; INSTALLATION & SETUP:
; ---------------------
; 1. Install AutoHotkey v2.0+ from https://www.autohotkey.com/
; 2. Place this script in your startup folder to run on boot
; 3. Right-click the AHK tray icon and select "Reload Script" after making changes
;
; CUSTOMIZATION:
; --------------
; • Modify existing shortcuts to match your workflow
; • Add new app-specific sections using #HotIf WinActive("ahk_exe YourApp.exe") 
; • Block unused keys in the "Block Keys" section to prevent accidents
; • Use backtick (`) to escape special characters in send commands
;
; COMPATIBILITY:
; --------------
; • Windows 10/11 (PowerShell default)
; • AutoHotkey v2.0+
; • Works alongside other productivity tools
;
; AUTHOR: Mike Pattyn
; LICENSE: MIT - Free to use and modify
; VERSION: 2.1.2
; LAST UPDATED: December 2025
;
; ================================================================================================
; AutoHotkey v2.0 Syntax - MODIFIER KEYS REFERENCE 
; ================================================================================================
; Ctrl = ^  
; Alt = !  
; Shift = +  
; LShift = <+  
; RShift = >+  
; Win = #  
; AltGr = <^>! 
; CapsLock = CapsLock
;
; ================================================================================================
; APPLICATION VARIABLES
; ================================================================================================
; Define application executable names here for easy maintenance.
; To add a new app, simply add a new variable and use it in the #HotIf conditions.

APP_VSCODE := "ahk_exe Code.exe"
APP_VISUAL_STUDIO := "ahk_exe devenv.exe"
APP_OBSIDIAN := "ahk_exe Obsidian.exe"
APP_EXPLORER := "ahk_exe explorer.exe"
APP_BRAVE := "ahk_exe brave.exe"
APP_SSMS := "ahk_exe Ssms.exe"
APP_WINDOWS_TERMINAL := "ahk_exe WindowsTerminal.exe"

; ================================================================================================
; HELPER FUNCTIONS
; ================================================================================================

; Check if Shift is pressed (simplified version)
IsShiftPressed()
{
    return GetKeyState("Shift")
}

; Smart delete function with selection check
SmartDelete(deleteCommand)
{
    if (IsShiftPressed())
    {
        Send("{Backspace}") ; Delete selection if there is a selection
    }
    else
    {
        Send(deleteCommand) ; Execute the specific delete command
    }
}

; ================================================================================================
; HYPERKEY CONFIGURATION (CapsLock as HyperKey)
; ================================================================================================
; CapsLock hold activates HyperKey functionality:
; - Hold (longer than 0.2s): Activates HyperKey functionality
; CapsLock Double-Tap for Escape Functionality:
; - One short tap: No action (prevents accidents)
; - Double tap (within 300ms): Sends Escape

; Global variables for tap counting and timer management
tapCount := 0
isHyperKeyActive := false
pendingMediaSeek := 0
mediaSeekRunning := false

; ================================================================================================
; THE ACTUAL SCRIPT STARTS HERE
; ================================================================================================

; Main CapsLock handler with v2.0 syntax
CapsLock::
{
    global tapCount, isHyperKeyActive
    if (!KeyWait("CapsLock", "T0.2")) {
        isHyperKeyActive := true
        tapCount := 0
        CleanupTimers()
        SetTimer(CheckCapsLock, 10)
    } else {
        tapCount += 1
        if (tapCount = 2) {
            Send("{Escape}")      ; Send Escape instantly on second tap
            tapCount := 0        ; Reset tap counter
            SetTimer(HandleDoubleTap, 0) ; Cancel timer if running
        } else {
            SetTimer(HandleDoubleTap, -300) ; Start 300ms timer for double-tap window
        }
    }
}

HandleDoubleTap()
{
    global tapCount
    tapCount := 0 ; Reset tap counter if timer expires (no double-tap)
}

; Monitor CapsLock state for HyperKey mode
CheckCapsLock()
{
    global isHyperKeyActive
    if (!GetKeyState("CapsLock", "P"))
    { 
        SetTimer(CheckCapsLock, 0) ; Turn off timer when CapsLock not pressed
        KeyWait("CapsLock") ; Wait for CapsLock to be released
        isHyperKeyActive := false
    }
}

; Cleanup function for timers
CleanupTimers()
{
    SetTimer(HandleDoubleTap, 0)
    SetTimer(CheckCapsLock, 0)
}

; Toggle between Obsidian's file navigation and the last focused editor.
; The helper plugin determines which pane currently has focus. This avoids
; stale state when the user switches panes with the mouse.
ObsidianFocusToggle()
{
    Send("^!e") ; Obsidian helper: Toggle File Explorer / last note
}

; Reveal the current note in Obsidian's file navigation.
ObsidianRevealCurrentFile()
{
    Send("^!w") ; Obsidian: Reveal current file in navigation
}

; Open the actual context menu for the focused Obsidian Explorer item.
ObsidianContextMenu()
{
    Send("^!q") ; HyperKey + ?: HyperKey File Explorer Context Menu command
}

QueueMediaSeek(seconds)
{
    global pendingMediaSeek, mediaSeekRunning
    Critical()
    pendingMediaSeek += seconds
    if (!mediaSeekRunning)
        SetTimer(ApplyMediaSeek, -1)
}

ApplyMediaSeek()
{
    global pendingMediaSeek, mediaSeekRunning

    Critical()
    mediaSeekRunning := true
    ; Combine keypresses received while a seek is in progress.
    while (pendingMediaSeek != 0)
    {
        seconds := pendingMediaSeek
        pendingMediaSeek := 0
        Critical("Off")
        try BrowserMedia.Seek(seconds)
        catch Error as err {
            BrowserMedia.Manager := 0
            OutputDebug("HyperKey media seek: " err.Message)
            TrayTip("Could not control the Windows media session.", "HyperKey")
        }
        Critical()
    }
    mediaSeekRunning := false
}

; ================================================================================================
; GENERAL HYPERKEY COMBINATIONS (all programs)
; ================================================================================================
; Use #HotIf directive for v2.0 context-aware hotkeys
#HotIf GetKeyState("CapsLock", "P") ; When CapsLock is pressed, execute the following hotkeys

; SPECIAL CHARACTERS - Second layer of top row 1-9 for shift functionality
1::Send("+1") ; Send Shift + 1 for !
2::Send("+2") ; Send Shift + 2 for @
3::Send("+3") ; Send Shift + 3 for #
4::Send("+4") ; Send Shift + 4 for $
5::Send("+5") ; Send Shift + 5 for %
6::Send("+6") ; Send Shift + 6 for ^
7::Send("+7") ; Send Shift + 7 for &
8::Send("+8") ; Send Shift + 8 for *
0::Send("+0") ; Send Shift + 0 for )
-::Send("_") ; Underscore
=::SendText("+") ; Plus sign
`::Send("~") ; Tilde (hyperkey + `)

; ================================================================================================
; QUOTES - Layout-Independent (US/NL) & Context-Aware - Solves the "Dead Key" issue found in layouts like NL-QWERTY vs US-QWERTY.
; ================================================================================================
;
; The Problem:
; - NL-QWERTY: Quotes are "dead keys" (waiting for input to create accents like é/ë).
; - US-QWERTY: Quotes are immediate keys.
;
; The Solution:
; - HyperKey + ' or " bypasses layout specifics, ensuring consistent behavior.
; - Inserts paired quotes ('') and places cursor inside, regardless of active layout.
; - Context-Aware: Sends single character in apps with auto-close (VS Code, Obsidian).
; - Uses clipboard method for reliable insertion in all applications.
; - Native Behavior: Normal typing (without HyperKey) retains dead key functionality for accents.
;
; - VS Code & Obsidian: These apps have their own "auto-close" features, so we only send a single quote to avoid duplication.


; Insert a paired character (quotes, brackets, parentheses) depending on app context.
; In editors with auto-close (VS Code, Obsidian, Visual Studio), send only the opening
; char so the editor's auto-pairing works. Otherwise, insert both and place the cursor
; between them.


InsertPair(openChar, closeChar)
{
    if (WinActive(APP_VSCODE) || WinActive(APP_OBSIDIAN) || WinActive(APP_VISUAL_STUDIO))
    {
        ; In editors with auto-close, send only the opening character
        SendText(openChar)
    }
    else
    {
        ; In other apps, insert both characters and move cursor between them
        ; Use clipboard method for maximum reliability across all applications
        ClipSaved := A_Clipboard
        A_Clipboard := openChar . closeChar
        Send("^v")
        Sleep(30)
        Send("{Left}")
        A_Clipboard := ClipSaved
    }
}

':: InsertPair("'", "'") ; Single quote (') - pairs in non-editor contexts
+':: InsertPair("`"", "`"") ; Shift + ' (double-quote) - pairs as "" with cursor in non-editor contexts

; PARENTHESES - Context-aware behavior
9:: InsertPair("(", ")") ; Place parentheses and cursor inside (context-aware)

; BRACKETS - Context-aware behavior
; Curly brackets {} with HyperKey
+[:: InsertPair("{", "}") ; Place curly brackets and cursor inside (context-aware)

; Square brackets [] with HyperKey
[:: InsertPair("[", "]") ; Place square brackets and cursor inside (context-aware)

; CLIPBOARD OPERATIONS
x::Send("^x") ; Cut with Hyperkey + X
c::Send("^c") ; Copy with Hyperkey + C
v::Send("^v") ; Paste with Hyperkey + V
+v::Send("#v") ; Open clipboard history (Win + V)
a::Send("^a") ; Select all with HyperKey

; UNDO & REDO
z::Send("^z") ; Undo with Hyperkey + Z (Ctrl + Z)
+z::Send("^y") ; Redo with Hyperkey + Shift + Z (Ctrl + Y)

; CONTEXT MENU (Right-click menu)
+/::ContextMenuHotkey() ; HyperKey + Shift + / / ?

ContextMenuHotkey()
{
    global APP_OBSIDIAN
    if (WinActive(APP_OBSIDIAN))
        ObsidianContextMenu()
    else
        Send("+{F10}")
}

; NAVIGATION KEYS LAYOUT REFERENCE
;           _______ _______ _______ 
;          |\     /|\     /|\     /|
;          | +---+ | +---+ | +---+ |     U = Home
;          | |   | | |   | | |   | |     I = Up Arrow ↑
;          | | U | | | I | | | O | |     O = End
;          | +---+ | +---+ | +---+ |
;          |/_____\|/_____\|/_____\|
;    _______ _______ _______ _______ _______ 
;    |\     /|\     /|\     /|\     /|\     /|
;    | +---+ | +---+ | +---+ | +---+ | +---+ |   H = Jump Word Left 
;    | |   | | |   | | |   | | |   | | |   | |   J = Left Arrow ←
;    | | H | | | J | | | K | | | L | | | ; | |   K = Down Arrow ↓ 
;    | +---+ | +---+ | +---+ | +---+ | +---+ |   L = Right Arrow →
;    |/_____\|/_____\|/_____\|/_____\|/_____\|   ; = Jump Word Right 
;          _______ _______ _______ _______ 
;        |\     /|\     /|\     /|\     /|
;        | +---+ | +---+ | +---+ | +---+ |     N = Delete Word Left
;        | |   | | |   | | |   | | |   | |     M = Delete Character Left
;        | | N | | | M | | | , | | | . | |     , = Delete Character Right
;        | +---+ | +---+ | +---+ | +---+ |     . = Delete Word Right
;        |/_____\|/_____\|/_____\|/_____\|
                                  
; NAVIGATION (Almost Vim-style)
j::Send("{Left}") ; Arrow left with Hyperkey + J
l::Send("{Right}") ; Arrow right with Hyperkey + L
i::Send("{Up}") ; Arrow up with Hyperkey + I
k::Send("{Down}") ; Arrow down with Hyperkey + K
h::Send("^{Left}") ; Word left with Hyperkey + H
`;::Send("^{Right}") ; Word right with Hyperkey + ;
u::Send("{Home}") ; Go to line start with Hyperkey + U
o::Send("{End}") ; Go to line end with Hyperkey + O

; Select text with Hyper + Shift & Navigation (same as navigation but with Shift pressed)
+j::Send("+{Left}") ; Select left with Hyperkey + Shift + J
+k::Send("+{Down}") ; Select down with Hyperkey + Shift + K
+i::Send("+{Up}") ; Select up with Hyperkey + Shift + I
+l::Send("+{Right}") ; Select right with Hyperkey + Shift + L 
+h::Send("^+{Left}") ; Select word left with Hyperkey + Shift + H
+`;::Send("^+{Right}") ; Select word right with Hyperkey + Shift + ;
+u::Send("+{Home}") ; Select to line start with Hyperkey + Shift + U
+o::Send("+{End}") ; Select to line end with Hyperkey + Shift + O

; Delete Characters/Words Left and Right of cursor, with selection check
n::SmartDelete("^{Backspace}") ; Delete WORD left or delete selection
.::SmartDelete("^{Delete}") ; Delete WORD right or delete selection
m::SmartDelete("{Backspace}") ; Delete CHARACTER left or delete selection    
,::SmartDelete("{Delete}") ; Delete CHARACTER right or delete selection

; MEDIA CONTROLS 
Volume_Mute::SendEvent("{Media_Play_Pause}") ; Play/Pause with Hyperkey + Volume Mute 
Volume_Down::SendEvent("{Media_Prev}") ; Previous track with Hyperkey + Volume Down
Volume_Up::SendEvent("{Media_Next}") ; Next track with Hyperkey + Volume Up

+Volume_Down::QueueMediaSeek(-10) ; Seek backward in browser media, regardless of focus
+Volume_Up::QueueMediaSeek(10) ; Seek forward in browser media, regardless of focus

; ================================================================================================
; VISUAL STUDIO CODE SPECIFIC COMBINATIONS
; ================================================================================================
#HotIf GetKeyState("CapsLock", "P") && WinActive(APP_VSCODE) ; VS Code active
d::Send("+!{Down}") ; HyperKey + D: Duplicate line (Like default shortcut Shift + Alt + Down)
/::Send("^/") ; HyperKey + /: Toggle comment (Ctrl + /)
!i::SendInput("{Alt Down}{Up}{Alt Up}") ; HyperKey + Alt + I: Move line up
!k::SendInput("{Alt Down}{Down}{Alt Up}") ; HyperKey + Alt + K: Move line down
e::Send("^+e") ; HyperKey + E: Focus Explorer (Ctrl+Shift+E)
^l::Send("^{Right}") ; HyperKey + Ctrl + L: Accept next word of inline IntelliSense/Copilot suggestion
#HotIf

; ================================================================================================
; VISUAL STUDIO SPECIFIC COMBINATIONS  
; ================================================================================================
#HotIf GetKeyState("CapsLock", "P") && WinActive(APP_VISUAL_STUDIO) ; Visual Studio active
d::Send("^d") ; HyperKey + D: Duplicate line (Ctrl + D)
/::Send("^/") ; HyperKey + /: Toggle comment (Ctrl + /)
!i::SendInput("{Alt Down}{Up}{Alt Up}") ; HyperKey + Alt + I: Move line up
!k::SendInput("{Alt Down}{Down}{Alt Up}") ; HyperKey + Alt + K: Move line down
#HotIf

; ================================================================================================
; OBSIDIAN SPECIFIC COMBINATIONS
; ================================================================================================
#HotIf GetKeyState("CapsLock", "P") && WinActive(APP_OBSIDIAN) ; Obsidian active
; Line operations
d::Send("^d") ; HyperKey + D: Duplicate line (Ctrl + D)
; Bold
b::Send("^b") ; HyperKey + B: Toggle bold (Ctrl + B)
+b::Send("^b") ; HyperKey + Shift + B: Toggle bold (Ctrl + B)
!i::Send("!{Up}") ; HyperKey + Alt + I: Move line up (Alt + Up)
!k::Send("!{Down}") ; HyperKey + Alt + K: Move line down (Alt + Down)

; Navigation
e::ObsidianFocusToggle() ; HyperKey + E: Toggle file navigation / file editor
+e::ObsidianRevealCurrentFile() ; HyperKey + Shift + E: Reveal current note in navigation
!j::Send("!{Left}") ; HyperKey + Alt + J: Previous header (Alt + Left)
!l::Send("!{Right}") ; HyperKey + Alt + L: Next header (Alt + Right)
^j::Send("^!{Left}") ; HyperKey + Ctrl + J: Navigate back (Ctrl + Alt + Left)
^l::Send("^!{Right}") ; HyperKey + Ctrl + L: Navigate forward (Ctrl + Alt + Right)

; Folding
^i::Send("^{Up}") ; HyperKey + Ctrl + I: Fold heading (Ctrl + Up)
^k::Send("^{Down}") ; HyperKey + Ctrl + K: Unfold heading (Ctrl + Down)

; Links
^Enter::Send("^{Enter}") ; HyperKey + Ctrl + Enter: Open link under cursor
+^Enter::Send("+^{Enter}") ; HyperKey + Shift + Ctrl + Enter: Open link in new tab
#HotIf

; ================================================================================================
; WINDOWS FILE EXPLORER SPECIFIC COMBINATIONS
; ================================================================================================
#HotIf GetKeyState("CapsLock", "P") && WinActive(APP_EXPLORER) ; File Explorer active
!i::Send("!{Up}") ; HyperKey + Alt + I: Up in folder structure (Alt + Up)
!k::Send("!{Down}") ; HyperKey + Alt + K: Down in folder structure (Alt + Down)
!j::Send("!{Left}") ; HyperKey + Alt + J: Navigate back (Alt + Left)
!l::Send("!{Right}") ; HyperKey + Alt + L: Navigate forward (Alt + Right)
#HotIf

; ================================================================================================
; BRAVE BROWSER SPECIFIC COMBINATIONS
; ================================================================================================
#HotIf GetKeyState("CapsLock", "P") && WinActive(APP_BRAVE) ; Brave browser active
!j::Send("!{Left}") ; HyperKey + Alt + J: Navigate back (Alt + Left)
!l::Send("!{Right}") ; HyperKey + Alt + L: Navigate forward (Alt + Right)
#HotIf

; ================================================================================================
; WINDOWS TERMINAL SPECIFIC COMBINATIONS
; ================================================================================================
; TERMINAL-SPECIFIC COMBINATIONS (Windows Terminal, console hosts, or titles matching TLI/opencode)
#HotIf GetKeyState("CapsLock", "P") && TerminalActive() ; Terminal active
; Select word: Ctrl+Shift+Left/Right (reliable through Windows Terminal, added to OpenCode config)
+h::Send("^+{Left}") ; HyperKey + Shift + H: Ctrl+Shift+Left (select word backward)
+`;::Send("^+{Right}") ; HyperKey + Shift + ;: Ctrl+Shift+Right (select word forward)
; Delete word left: select word backward (Ctrl+Shift+Left) then Delete - avoids all terminal/CapsLock issues
n::Send("^+{Left}{Delete}") ; HyperKey + N: select previous word then delete it
; Delete word right: Alt+Delete (confirmed working)
.::SendEvent("{Alt Down}{Delete}{Alt Up}") ; HyperKey + .: Alt+Delete (delete next word)
#HotIf

; ================================================================================================
; SQL SERVER MANAGEMENT STUDIO (SSMS) SPECIFIC COMBINATIONS
; ================================================================================================
#HotIf GetKeyState("CapsLock", "P") && WinActive(APP_SSMS) ; SSMS active

; Line manipulation
!i::SendInput("{Alt Down}{Up}{Alt Up}") ; HyperKey + Alt + I: Move line up
!k::SendInput("{Alt Down}{Down}{Alt Up}") ; HyperKey + Alt + K: Move line down

; Query execution
r::Send("{F5}") ; HyperKey + R: Execute query (F5)

; SQL snippet - HyperKey + Shift + 0 for SELECT-FROM-WHERE template
+0::
{
    SendInput("SELECT{Tab}")
    Sleep(50)
    SendInput("`nFROM{Tab}")
    Sleep(50)
    SendInput("`nWHERE{Tab}")
    Sleep(50)
    SendInput("{Up}") ; Move cursor back to FROM line
}

; Quotes - we rely on the global ':: handler above which handles Shift internally for both single and double quotes
; (Removed SSMS-specific ':: duplicate so global behavior applies across all apps)

; Smart comment toggle - HyperKey + /
/::
{
    ; Save current clipboard content safely
    ClipSaved := ClipboardAll()
    
    ; Clear clipboard and copy selection
    A_Clipboard := ""
    Send("^c")
    
    ; Wait for clipboard with timeout
    if (!ClipWait(1))
    {
        A_Clipboard := ClipSaved ; Restore clipboard if copy failed
        return
    }

    ; Check if we have content to work with
    if (A_Clipboard = "")
    {
        A_Clipboard := ClipSaved ; Restore clipboard
        return
    }

    ; Check if all selected lines start with "--" (SQL comments)
    if (RegExMatch(A_Clipboard, "m)^\s*--"))
    {
        ; Uncomment: Remove "--" from start of lines
        Send("^k")
        Sleep(50)
        Send("^u")
        Sleep(50)
        Send("+{End}")
    }
    else
    {
        ; Comment: Add "--" to start of lines
        Send("^k")
        Sleep(50)
        Send("^c")
        Sleep(50)
        Send("+{End}")
    }
    
    ; Always restore original clipboard
    A_Clipboard := ClipSaved
}
#HotIf

; ================================================================================================
; BLOCKING HOTKEYS (Placed at the end for correct override behavior)
; ================================================================================================
; All blocking hotkeys are defined below, inside a single #HotIf GetKeyState("CapsLock", "P") block.
; This is intentional: in AutoHotkey v2.0, the last hotkey definition takes precedence.
; By placing the blocklist last, app-specific hotkeys (such as for VS Code, Obsidian, etc.) always
; work as intended, and all other keys are blocked only when HyperKey is active.
; This change was made to ensure context-aware hotkeys are never accidentally overridden by global blocks.
; Example: HyperKey+D duplicates a line in VS Code, but is blocked in other apps.

; Block the following keys during HyperKey mode
#HotIf GetKeyState("CapsLock", "P") ; When CapsLock is pressed, block the following hotkeys
b::return
d::return
e::return
f::return
q::return
r::return
s::return
t::return
w::return
y::return
\::return
p::return
g::return
#::return

; Explicitly block all other keys during HyperKey mode with shift
+a::return
+b::return 
+d::return
+e::return
+f::return
+q::return
+r::return 
+s::return
+t::return
+w::return
+y::return
+m::return
+n::return
+,::return
+.::return
+\::return
+p::return
+g::return
+#::Return
#HotIf

; ================================================================================================
; SCROLLLOCK AUDIO CONTROLS 2 (global) 
; ================================================================================================
; As i have different keyboard Layouts, this is another way to control media.
; Scrollock isn't used as much like in the older days, so it's a good candidate for a secondary modifier key for media controls that works across all applications and layouts without conflicts.
; Tap ScrollLock to toggle mute. Hold ScrollLock and use arrows for volume/track control:
; - Hold + Up/Down -> Volume Up/Down
; - Hold + Left/Right -> Previous/Next track
; Pause key -> Play/Pause toggle

ScrollLock::
{
    ; If held longer than 200ms, treat as modifier (do nothing here)
    if (!KeyWait("ScrollLock", "T0.2"))
    {
        ; Held: wait for release so #HotIf mappings apply
        KeyWait("ScrollLock")
        return
    }
    else
    {
        ; Tap: toggle mute
        SendEvent("{Volume_Mute}")
    }
}

#HotIf GetKeyState("ScrollLock", "P") ; When ScrollLock is held, enable these hotkeys
Up::SendEvent("{Volume_Up}")
Down::SendEvent("{Volume_Down}")
Left::SendEvent("{Media_Prev}")
Right::SendEvent("{Media_Next}")
#HotIf

Pause::SendEvent("{Media_Play_Pause}") ; Pause button toggles play/pause



; ================================================================================================
; CAPSLOCK STATUS MANAGEMENT
; ================================================================================================
; Prevent CapsLock from turning on with modifier key combinations
+CapsLock::return  ; Disable Shift + CapsLock combination
!CapsLock::return  ; Disable Alt + CapsLock combination
^CapsLock::return  ; Disable Ctrl + CapsLock combination
<!^CapsLock::return  ; Disable Ctrl + Alt (AltGr) + CapsLock combination
<^>!CapsLock::return ; Disable AltGr + CapsLock combination
#CapsLock::return  ; Disable Win + CapsLock combination

; Use Right Shift + HyperKey (CapsLock) to toggle actual CapsLock on/off
>+CapsLock::
{
    SetCapsLockState(!GetKeyState("CapsLock", "T")) ; Toggle CapsLock state
}

; Detect common terminal windows (Windows Terminal, conhost, classic console, or titles containing TLI/opencode)
TerminalActive()
{
    Title := WinGetTitle("A")
    if (WinActive(APP_WINDOWS_TERMINAL))
        return true
    if (WinActive("ahk_class ConsoleWindowClass")) ; classic console windows
        return true
    if (WinActive("ahk_exe conhost.exe")) ; console host
        return true
    if (RegExMatch(Title, "(?i)TLI|opencode")) ; window title contains TLI or opencode (case-insensitive)
        return true
    return false
}

; Direct WinRT access to GlobalSystemMediaTransportControlsSessionManager.
; ComCall slot numbers follow the Windows SDK interfaces (six IInspectable slots).
class BrowserMedia
{
    static Manager := 0
    static Initialized := false
    static BrowserIds := "i)^(Brave|Chrome|MSEdge|Firefox|Mozilla\.Firefox|Opera(?:Stable|GXStable| GX Stable)?|Vivaldi|LibreWolf|Floorp|Zen)(\.|$)"

    static GetManager()
    {
        if (this.Manager)
            return this.Manager

        if (!this.Initialized)
        {
            ; AutoHotkey's main thread uses a single-threaded COM apartment.
            DllCall("combase\RoInitialize", "Int", 0, "HRESULT")
            this.Initialized := true
            OnExit(ObjBindMethod(this, "Shutdown"))
        }

        className := "Windows.Media.Control.GlobalSystemMediaTransportControlsSessionManager"
        iid := Buffer(16)
        DllCall("ole32\CLSIDFromString", "WStr", "{2050C4EE-11A0-57DE-AED7-C97C70338245}", "Ptr", iid, "HRESULT")
        name := 0
        DllCall("combase\WindowsCreateString", "WStr", className, "UInt", StrLen(className), "Ptr*", &name, "HRESULT")
        factory := ComValue(13, 0)
        try DllCall("combase\RoGetActivationFactory", "Ptr", name, "Ptr", iid, "Ptr*", factory, "HRESULT")
        finally DllCall("combase\WindowsDeleteString", "Ptr", name)

        operation := this.ReadObject(6, factory) ; RequestAsync
        this.Await(operation)
        this.Manager := this.ReadObject(8, operation) ; GetResults
        return this.Manager
    }

    static Shutdown(*)
    {
        this.Manager := 0
        DllCall("combase\RoUninitialize")
    }

    static Seek(seconds)
    {
        manager := this.GetManager()
        target := this.SelectSession(manager)
        ; A new video may take a moment to publish its seek range.
        Loop 3
        {
            if (target)
                break
            Sleep(125)
            target := this.SelectSession(manager)
        }
        if (!target)
            return false

        ComCall(10, target.Timeline, "Int64*", &position := 0) ; Position
        current := position
        if (target.Playing)
        {
            ComCall(11, target.Timeline, "Int64*", &updated := 0) ; LastUpdatedTime
            rate := 1.0
            if (rateRef := this.ReadObject(10, target.Playback)) ; PlaybackRate (nullable)
                ComCall(6, rateRef, "Double*", &rate) ; IReference<double>.Value
            DllCall("GetSystemTimePreciseAsFileTime", "Int64*", &now := 0)
            current += Round(Max(0, now - updated) * rate)
        }

        requested := Max(target.Min, Min(target.Max, current + seconds * 10000000))
        operation := this.ReadObject(24, target.Session, "Int64", requested) ; TryChangePlaybackPositionAsync
        this.Await(operation)
        ComCall(8, operation, "UChar*", &accepted := 0) ; GetResults
        if (!accepted)
            throw Error("The browser media session rejected the seek.")

        ; Serialize rapid keypresses until the browser publishes the new position.
        if (requested != position)
        {
            Loop 10
            {
                timeline := this.ReadObject(8, target.Session) ; GetTimelineProperties
                ComCall(10, timeline, "Int64*", &newPosition := 0)
                if (Abs(newPosition - requested) <= 7500000) ; 750 ms for playback progress/rounding
                    break
                Sleep(25)
            }
        }
        return true
    }

    static SelectSession(manager)
    {
        current := this.ReadObject(6, manager) ; GetCurrentSession
        if (target := this.ReadSeekableSession(current))
            return target

        sessions := this.ReadObject(7, manager) ; GetSessions
        ComCall(7, sessions, "UInt*", &count := 0) ; IVectorView.Size
        paused := 0
        Loop count
        {
            session := this.ReadObject(6, sessions, "UInt", A_Index - 1) ; IVectorView.GetAt
            if (target := this.ReadSeekableSession(session))
            {
                if (target.Playing)
                    return target
                if (!paused)
                    paused := target
            }
        }
        return paused
    }

    static ReadSeekableSession(session)
    {
        if (!session)
            return 0
        ComCall(6, session, "Ptr*", &appId := 0) ; SourceAppUserModelId
        try isBrowser := appId && StrGet(DllCall("combase\WindowsGetStringRawBuffer", "Ptr", appId, "Ptr", 0, "Ptr"), "UTF-16") ~= this.BrowserIds
        finally DllCall("combase\WindowsDeleteString", "Ptr", appId)
        if (!isBrowser)
            return 0

        playback := this.ReadObject(9, session) ; GetPlaybackInfo
        ComCall(7, playback, "Int*", &status := 0) ; PlaybackStatus
        if (status != 4 && status != 5) ; Playing or paused
            return 0
        controls := this.ReadObject(6, playback) ; Controls
        ComCall(20, controls, "UChar*", &canSeek := 0) ; IsPlaybackPositionEnabled
        if (!canSeek)
            return 0

        timeline := this.ReadObject(8, session) ; GetTimelineProperties
        ComCall(8, timeline, "Int64*", &first := 0) ; MinSeekTime
        ComCall(9, timeline, "Int64*", &last := 0) ; MaxSeekTime
        if (last <= first)
            return 0
        return {Session: session, Playback: playback, Playing: status = 4, Timeline: timeline, Min: first, Max: last}
    }

    static ReadObject(slot, source, args*)
    {
        result := ComValue(13, 0) ; Releases the returned IUnknown reference automatically.
        args.Push("Ptr*", result)
        ComCall(slot, source, args*)
        return result.Ptr ? result : 0
    }

    static Await(operation)
    {
        info := ComObjQuery(operation, "{00000036-0000-0000-C000-000000000046}") ; IAsyncInfo
        deadline := DllCall("GetTickCount64", "UInt64") + 2000
        Loop
        {
            ComCall(7, info, "Int*", &status := 0) ; Status
            if (status != 0) ; GetResults reports any async error.
                return
            if (DllCall("GetTickCount64", "UInt64") >= deadline)
                throw Error("Windows media operation timed out.")
            Sleep(10)
        }
    }
}
