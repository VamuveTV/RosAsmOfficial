TITLE ControlKeyFunctions

;;
    Functions
        ProcessEditorCharInput
        HandleCtrlCombinations  GetCtrlKeyState     CheckCtrlKeyState
        WriteChecker
        HandleNormalChars
;;


;;

The following table shows the symbolic constant names, hexadecimal values, and mouse or keyboard equivalents for the virtual-key codes used by the system. The codes are listed in numeric order.

Constant               Value Description
&VK_LBUTTON             0x01 Left mouse button
&VK_RBUTTON             0x02 Right mouse button
&VK_CANCEL              0x03 Control-break processing
&VK_MBUTTON             0x04 Middle mouse button (three-button mouse)
&VK_XBUTTON1            0x05 X1 mouse button
&VK_XBUTTON2            0x06 X2 mouse button
-                       0x07 Undefined
&VK_BACK                0x08 BACKSPACE key
&VK_TAB                 0x09 TAB key
-                       0x0A-0B Reserved
&VK_CLEAR               0x0C CLEAR key
&VK_RETURN              0x0D ENTER key
-                       0x0E-0F Undefined
&VK_SHIFT               0x10 SHIFT key
&VK_CONTROL             0x11 CTRL key
&VK_MENU                0x12 ALT key
&VK_PAUSE               0x13 PAUSE key
&VK_CAPITAL             0x14 CAPS LOCK key
&VK_KANA                0x15 IME Kana mode
&VK_HANGUEL             0x15 IME Hanguel mode (maintained for compatibility; use &VK_HANGUL or &VK_KANA)
&VK_HANGUL              0x15 IME Hangul mode
&VK_IME_ON              0x16 IME On
&VK_JUNJA               0x17 IME Junja mode
&VK_FINAL               0x18 IME final mode
&VK_HANJA               0x19 IME Hanja mode
&VK_KANJI               0x19 IME Kanji mode
&VK_IME_OFF             0x1A IME Off
&VK_ESCAPE              0x1B ESC key
&VK_CONVERT             0x1C IME convert
&VK_NONCONVERT          0x1D IME nonconvert
&VK_ACCEPT              0x1E IME accept
&VK_MODECHANGE          0x1F IME mode change request
&VK_SPACE               0x20 SPACEBAR
&VK_PRIOR               0x21 PAGE UP key. Same as &VK_PGUP
&VK_NEXT                0x22 PAGE DOWN key Same as &VK_PGDN
&VK_END                 0x23 END key
&VK_HOME                0x24 HOME key
&VK_LEFT                0x25 LEFT ARROW key
&VK_UP                  0x26 UP ARROW key
&VK_RIGHT               0x27 RIGHT ARROW key
&VK_DOWN                0x28 DOWN ARROW key
&VK_SELECT              0x29 SELECT key
&VK_PRINT               0x2A PRINT key
&VK_EXECUTE             0x2B EXECUTE key
&VK_SNAPSHOT            0x2C PRINT SCREEN key
&VK_INSERT              0x2D INS key
&VK_DELETE              0x2E DEL key
&VK_HELP                0x2F HELP key
&VK_0                   0x30 0 key
&VK_1                   0x31 1 key
&VK_2                   0x32 2 key
&VK_3                   0x33 3 key
&VK_4                   0x34 4 key
&VK_5                   0x35 5 key
&VK_6                   0x36 6 key
&VK_7                   0x37 7 key
&VK_8                   0x38 8 key
&VK_9                   0x39 9 key
-                       0x3A-40 Undefined
&VK_A                   0x41 A key
&VK_B                   0x42 B key
&VK_C                   0x43 C key
&VK_D                   0x44 D key
&VK_E                   0x45 E key
&VK_F                   0x46 F key
&VK_G                   0x47 G key
&VK_H                   0x48 H key
&VK_I                   0x49 I key
&VK_J                   0x4A J key
&VK_K                   0x4B K key
&VK_L                   0x4C L key
&VK_M                   0x4D M key
&VK_N                   0x4E N key
&VK_O                   0x4F O key
&VK_P                   0x50 P key
&VK_Q                   0x51 Q key
&VK_R                   0x52 R key
&VK_S                   0x53 S key
&VK_T                   0x54 T key
&VK_U                   0x55 U key
&VK_V                   0x56 V key
&VK_W                   0x57 W key
&VK_X                   0x58 X key
&VK_Y                   0x59 Y key
&VK_Z                   0x5A Z key
&VK_LWIN                0x5B Left Windows key (Natural keyboard)
&VK_RWIN                0x5C Right Windows key (Natural keyboard)
&VK_APPS                0x5D Applications key (Natural keyboard)
-                       0x5E Reserved
&VK_SLEEP               0x5F Computer Sleep key
&VK_NUMPAD0             0x60 Numeric keypad 0 key
&VK_NUMPAD1             0x61 Numeric keypad 1 key
&VK_NUMPAD2             0x62 Numeric keypad 2 key
&VK_NUMPAD3             0x63 Numeric keypad 3 key
&VK_NUMPAD4             0x64 Numeric keypad 4 key
&VK_NUMPAD5             0x65 Numeric keypad 5 key
&VK_NUMPAD6             0x66 Numeric keypad 6 key
&VK_NUMPAD7             0x67 Numeric keypad 7 key
&VK_NUMPAD8             0x68 Numeric keypad 8 key
&VK_NUMPAD9             0x69 Numeric keypad 9 key
&VK_MULTIPLY            0x6A Multiply key
&VK_ADD                 0x6B Add key
&VK_SEPARATOR           0x6C Separator key
&VK_SUBTRACT            0x6D Subtract key
&VK_DECIMAL             0x6E Decimal key
&VK_DIVIDE              0x6F Divide key
&VK_F1                  0x70 F1 key
&VK_F2                  0x71 F2 key
&VK_F3                  0x72 F3 key
&VK_F4                  0x73 F4 key
&VK_F5                  0x74 F5 key
&VK_F6                  0x75 F6 key
&VK_F7                  0x76 F7 key
&VK_F8                  0x77 F8 key
&VK_F9                  0x78 F9 key
&VK_F10                 0x79 F10 key
&VK_F11                 0x7A F11 key
&VK_F12                 0x7B F12 key
&VK_F13                 0x7C F13 key
&VK_F14                 0x7D F14 key
&VK_F15                 0x7E F15 key
&VK_F16                 0x7F F16 key
&VK_F17                 0x80 F17 key
&VK_F18                 0x81 F18 key
&VK_F19                 0x82 F19 key
&VK_F20                 0x83 F20 key
&VK_F21                 0x84 F21 key
&VK_F22                 0x85 F22 key
&VK_F23                 0x86 F23 key
&VK_F24                 0x87 F24 key
-                       0x88-8F Unassigned
&VK_NUMLOCK             0x90 NUM LOCK key
&VK_SCROLL              0x91 SCROLL LOCK key
&VK_OEM_FJ_JISHO        0x92 The Dictionary key (OEM specific) Same as &VK_OEM_NEC_EQUAL
&VK_OEM_FJ_MASSHOU      0x93 The Unregister Word key (OEM specific)
&VK_OEM_FJ_TOUROKU      0x94 The Register Word key (OEM specific)
&VK_OEM_FJ_LOYA         0x95 The Left OYAYUBI key (OEM specific)
&VK_OEM_FJ_ROYA         0x96 The Right OYAYUBI key (OEM specific)
-                       0x97-9F Unassigned
&VK_LSHIFT              0xA0 Left SHIFT key
&VK_RSHIFT              0xA1 Right SHIFT key
&VK_LCONTROL            0xA2 Left CONTROL key
&VK_RCONTROL            0xA3 Right CONTROL key
&VK_LMENU               0xA4 Left ALT key
&VK_RMENU               0xA5 Right ALT key
&VK_BROWSER_BACK        0xA6 Browser Back key
&VK_BROWSER_FORWARD     0xA7 Browser Forward key
&VK_BROWSER_REFRESH     0xA8 Browser Refresh key
&VK_BROWSER_STOP        0xA9 Browser Stop key
&VK_BROWSER_SEARCH      0xAA Browser Search key
&VK_BROWSER_FAVORITES   0xAB Browser Favorites key
&VK_BROWSER_HOME        0xAC Browser Start and Home key
&VK_VOLUME_MUTE         0xAD Volume Mute key
&VK_VOLUME_DOWN         0xAE Volume Down key
&VK_VOLUME_UP           0xAF Volume Up key
&VK_MEDIA_NEXT_TRACK    0xB0 Next Track key
&VK_MEDIA_PREV_TRACK    0xB1 Previous Track key
&VK_MEDIA_STOP          0xB2 Stop Media key
&VK_MEDIA_PLAY_PAUSE    0xB3 Play/Pause Media key
&VK_LAUNCH_MAIL         0xB4 Start Mail key
&VK_LAUNCH_MEDIA_SELECT 0xB5 Select Media key
&VK_LAUNCH_APP1         0xB6 Start Application 1 key
&VK_LAUNCH_APP2         0xB7 Start Application 2 key
-                       0xB8-B9 Reserved
&VK_OEM_1               0xBA Used for miscellaneous characters; it can vary by keyboard. For the US standard keyboard, the ';:' key
&VK_OEM_PLUS            0xBB For any country/region, the '+' key
&VK_OEM_COMMA           0xBC For any country/region, the ',' key
&VK_OEM_MINUS           0xBD For any country/region, the '-' key
&VK_OEM_PERIOD          0xBE For any country/region, the '.' key
&VK_OEM_2               0xBF Used for miscellaneous characters; it can vary by keyboard. For the US standard keyboard, the '/?' key
&VK_OEM_3               0xC0 Used for miscellaneous characters; it can vary by keyboard. For the US standard keyboard, the '`~' key
-                       0xC1-D7 Reserved
-                       0xD8-DA Unassigned
&VK_OEM_4               0xDB Used for miscellaneous characters; it can vary by keyboard. For the US standard keyboard, the '[{' key
&VK_OEM_5               0xDC Used for miscellaneous characters; it can vary by keyboard. For the US standard keyboard, the '\|' key
&VK_OEM_6               0xDD Used for miscellaneous characters; it can vary by keyboard. For the US standard keyboard, the ']}' key
&VK_OEM_7               0xDE Used for miscellaneous characters; it can vary by keyboard. For the US standard keyboard, the 'single-quote/double-quote' key
&VK_OEM_8               0xDF Used for miscellaneous characters; it can vary by keyboard.
-                       0xE0 Reserved
&VK_OEM_AX              0xE1 The AX key on a Japanese AX keyboard (OEM specific)
&VK_OEM_102             0xE2 The <> keys on the US standard keyboard, or the \\| key on the non-US 102-key keyboard
&VK_ICO_HELP            0xE3 Help on Olivetti extended keyboard (OEM specific)
&VK_ICO_00              0xE4 On Olivetti extended keyboard (OEM specific)
&VK_PROCESSKEY          0xE5 IME PROCESS key
&VK_ICO_CLEAR           0xE6 Clear on Olivette extended keyboard (OEM specific)
&VK_PACKET              0xE7 Used to pass Unicode characters as if they were keystrokes. The VK_PACKET key is the low word of a 32-bit Virtual Key value used for non-keyboard input methods. For more information, see Remark in KEYBDINPUT, SendInput, WM_KEYDOWN, and WM_KEYUP
-                       0xE8 Unassigned
&VK_OEM_RESET           0xE9 Reset Nokia keyboards only (OEM specific)
&VK_OEM_JUMP            0xEA Jump Nokia keyboards only (OEM specific)
&VK_OEM_PA1             0xEB PA1 Nokia keyboards only (OEM specific)
&VK_OEM_PA2             0xEC PA2 Nokia keyboards only (OEM specific)
&VK_OEM_PA3             0xED PA3 Nokia keyboards only (OEM specific)
&VK_OEM_WSCTRL          0xEE WSCTRL Nokia keyboards only (OEM specific)
&VK_OEM_CUSEL           0xEF CUSEL Nokia keyboards only (OEM specific)
&VK_OEM_ATTN            0xF0 ATTN Nokia keyboards only (OEM specific) Same as &VK_DBE_ALPHANUMERIC
&VK_OEM_FINISH          0xF1 FINNISH Nokia keyboards only (OEM specific) Same as &VK_DBE_KATAKANA
&VK_OEM_COPY            0xF2 COPY Nokia keyboards only (OEM specific) Same as &VK_DBE_HIRAGANA
&VK_OEM_AUTO            0xF3 AUTO Nokia keyboards only (OEM specific) Same as &VK_DBE_SBCSCHAR
&VK_OEM_ENLW            0xF4 ENLW Nokia keyboards only (OEM specific) Same as &VK_DBE_DBCSCHAR
&VK_OEM_BACKTAB         0xF5 BACKTAB Nokia keyboards only (OEM specific) Same as &VK_DBE_ROMAN
&VK_ATTN                0xF6 Attn key Same as &VK_DBE_NOROMAN (Alter the keyboard to no roman chars)
&VK_CRSEL               0xF7 CrSel key Same as &VK_DBE_ENTERWORDREGISTERMODE (Activates the word registration dialog box)
&VK_EXSEL               0xF8 ExSel key Same as &VK_DBE_ENTERIMECONFIGMODE (Activates a dialog for creating an IME environment)
&VK_EREOF               0xF9 Erase EOF key Same as &VK_DBE_FLUSHSTRING (Deletes an indeterminate string without determining it)
&VK_PLAY                0xFA Play key Same as &VK_DBE_CODEINPUT (Changes input code mode)
&VK_ZOOM                0xFB Zoom key Same as &VK_DBE_NOCODEINPUT (Changes the no code input mode)
&VK_NONAME              0xFC Reserved Same as &VK_DBE_DETERMINESTRING
&VK_PA1                 0xFD PA1 key Same as &VK_DBE_ENTERDLGCONVERSIONMODE
&VK_OEM_CLEAR           0xFE Clear key

Reference: https://learn.microsoft.com/en-us/windows/win32/inputdev/virtual-key-codes

;;


____________________________________________________________________________________________

[OldBlockInside: ?]

Proc ProcessEditorCharInput:
    Argument @KeyCode
    Local @KeyState

    ; Early exit on ESCAPE
    mov eax D@KeyCode | On eax = &VK_ESCAPE, ExitP

    ; Handle CTRL key combinations first
    If B$KeyStateTable+&VK_CONTROL = &TRUE ; KeyStateTable
        call HandleCtrlCombinations
        ExitP
    End_If

    ; Debugger handling
    call KillDebugger D$DebugDialogHandle
    If eax = &IDNO
        mov eax &FALSE | ExitP
    End_If
    ; Block handling setup
    move D$OldBlockInside D$BlockInside
    mov D$BlockInside &FALSE

    ; Write checker for special characters
    .If D$CfgData.WriteCheckerWanted = &TRUE
        If_Or D@KeyCode = &VK_SPACE, D@KeyCode = &VK_RETURN, D@KeyCode = &VK_SNAPSHOT, D@KeyCode = &VK_BACK, D@KeyCode = &VK_TAB
            call WriteChecker D$SrcEditor.CurrentWritingPos, D@KeyCode
        End_If
    .End_If

    ; Check Normal Chars
    call HandleNormalChars D@KeyCode

EndP
___________________________________________________________________________________________________
;;
    Control Key Combinations
;;
___________________________________________________________________________________________________
; Control Key Combination Constants

; Text Editing
[VK_COMBINATION_A       01]    ; Ctrl+A (Select All - Bad habits)
[VK_COMBINATION_C       03]    ; Ctrl+C (Copy)
[VK_COMBINATION_D       04]    ; Ctrl+D (Delete)
[VK_COMBINATION_F       06]    ; Ctrl+F (Find)
[VK_COMBINATION_K       0B]    ; Ctrl+K (Backup Files)
[VK_COMBINATION_P       010]   ; Ctrl+P (Print)
[VK_COMBINATION_R       012]   ; Ctrl+R (Find/Replace)
[VK_COMBINATION_S       013]   ; Ctrl+S (Save Source Only)
[VK_COMBINATION_V       016]   ; Ctrl+V (Paste)
[VK_COMBINATION_X       018]   ; Ctrl+X (Cut)
[VK_COMBINATION_Y       019]   ; Ctrl+Y (Delete Line - Bad habits)
[VK_COMBINATION_Z       01A]   ; Ctrl+Z (Undo)
[VK_COMBINATION_SPACE   020]   ; Ctrl+Space (Completion)
[VK_COMBINATION_SHIFT_Z 01A]   ; Shift+Ctrl+Z (Redo)

Proc HandleCtrlCombinations:
    Local @KeyState

    call GetCtrlKeyState
    mov D@KeyState eax
    ;mov ecx (&VK_C and 08001) 00__0100_0011 = 00__0100_0000
    ;mov eax (&VK_C xor 64)
    .If D@KeyState = VK_COMBINATION_C ; &VK_C
        call ControlC D$hwnd, D$BlockStartTextPtr, D$BlockEndTextPtr, D$BlockInside
        mov eax &FALSE
    .Else_If D@KeyState = VK_COMBINATION_V ; &VK_V = 056 00__0001_0110 = 00__0101_0110
        call ControlV
        mov eax &TRUE
        mov D$BlockInside &FALSE
    .Else_If D@KeyState = VK_COMBINATION_X;018
        call ControlX
        mov eax &TRUE
    .Else_If D@KeyState = VK_COMBINATION_D;04
        call ControlD
        mov eax &TRUE
    .Else_If D@KeyState = VK_COMBINATION_Z;01A
        If B$KeyStateTable+&VK_SHIFT = &TRUE
            call ControlShiftZ
            mov eax &FALSE ; ??? What use is this, here ???
        Else
            call ControlZ
            mov eax &TRUE  ; ???
        End_If
    .Else_If D@KeyState = VK_COMBINATION_A;1
        call ControlA
        mov eax &FALSE
    .Else_If D@KeyState = VK_COMBINATION_P;010
        call ControlP
        mov eax &FALSE
    .Else_If D@KeyState = VK_COMBINATION_R;012
        mov D$NextSearchPos 0
        call SetFindReplaceBox
        mov B$KeyStateTable+&VK_CONTROL &FALSE
        mov eax &TRUE
    .Else_If D@KeyState = VK_COMBINATION_S;013
        call ControlS
        mov eax &FALSE
        mov B$KeyStateTable+&VK_CONTROL &FALSE
    .Else_If D@KeyState = VK_COMBINATION_K;0B
        call ControlK
        mov eax &FALSE
        mov B$KeyStateTable+&VK_CONTROL &FALSE
    .Else_If D@KeyState = VK_COMBINATION_F;06
        mov D$NextSearchPos 0
        call SetSimpleSearchBox
        mov B$KeyStateTable+&VK_CONTROL &FALSE
        mov eax &FALSE
        mov B$KeyStateTable+&VK_CONTROL &FALSE
    .Else_If D@KeyState = VK_COMBINATION_Y;019 ; Ctrl+Y
        mov eax &FALSE
        If D$CfgData.CtrlYFlag = &TRUE
            call ControlY
            mov eax &TRUE
        End_If
    .Else_If D@KeyState = VK_COMBINATION_SPACE;020
        On B$Underline = &TRUE
        call Completion
        mov eax &TRUE
        mov B$KeyStateTable+&VK_CONTROL &FALSE
    .Else
        mov eax &FALSE
    .End_If

    call CheckCtrlKeyState D@KeyState
    mov D$OldBlockInside &FALSE

EndP
___________________________________________________________________________________________________

Proc HandleNormalChars:
    Arguments @KeyCode

    mov eax D@KeyCode
    ...If eax = &VK_RETURN
        If D$CompletionListHandle <> 0
            call ToCompletionList &VK_RETURN | ExitP ; need some return here. Eiher false or mov D$OldBlockInside &FALSE, eax &TRUE
        End_If
        call CarriageReturn
    ...Else_If eax = &VK_BACK
        call BackSpace
    ...Else
        ;  167 = Paragraph Char (no more available).
        If_And al = &VK_BROWSER_FORWARD, D$CfgData.UseGlobalSym_Dollar = &TRUE
            mov al '$'
        End_If
        ; Block simulation for Shift key
        mov B$SimulatedBlock &FALSE
        If_And B$KeyStateTable+&VK_SHIFT = &TRUE, B$OldBlockInside = &FALSE
            call SimulateBlockForBackIndent
        End_If
        ..If_And B$OldBlockInside = &TRUE, al = &VK_TAB
            call IsItBlockIndent
            .If B$SimulatedBlock = &TRUE
                mov D$BlockInside &FALSE
                mov esi D$SrcEditor.CurrentWritingPos
                If B$esi-1 = LF
                    call StartOfLine
                Else
                    call StartOfLine
                    call AskForRedrawNow
                    call StartOfLine
                End_If
            .End_If
            If B$BlockIndent = &TRUE
                mov D$OldBlockInside &FALSE, eax &TRUE
                ExitP
            End_If
        ..End_If
        ; CheckOverwriteMode
        If B$SrcEditor.Overwrite = &TRUE
            call OverwriteSource
        Else
            call InsertSource eax
        End_If
    ...End_If
    mov D$OldBlockInside &FALSE
    mov eax &TRUE

EndP
____________________________________________________________________________________________

; The "and eax 0FFFF" makes it work as well under 95 and 2000
; &VK_SHIFT, &VK_CONTROL, and &VK_MENU

;;

/* Flags for GetKeyState */
#define KEY_TOGGLED 0x0001
#define KEY_PRESSED 0x8000
https://github.com/selfrender/Windows-Server-2003
https://doxygen.reactos.org/dc/d5c/msgqueue_8c_source.html
;;

; Key State Flags (from WinUser.h)
[KEY_TOGGLED 01]    ; Key is toggled (like CapsLock)
[KEY_PRESSED 08000] ; Key is currently pressed

Proc GetCtrlKeyState:
    Uses ecx, edx, eax

    call 'USER32.GetKeyState' &VK_CONTROL ; &VK_LCONTROL
    ;LOWORD eax
    and eax 0FFFF; | mov D$CtrlKeyState eax &RIGHT_CTRL_PRESSED

EndP
____________________________________________________________________________________________

Proc CheckCtrlKeyState:
    Arguments @KeyState
    Uses eax

    call GetCtrlKeyState
    ;and eax 0FFFF
    If eax <> D@KeyState
        mov B$KeyStateTable+&VK_CONTROL &FALSE
    End_If

EndP
____________________________________________________________________________________________

; Optimized version for just Ctrl combinations
; https://chat.deepseek.com/a/chat/s/a509c3c3-d69c-495e-9d2a-a88e7e9f503d
Proc GetCtrlKeyState2:
    Uses ecx, edx

    ; Check left Ctrl
    call 'USER32.GetKeyState' &VK_LCONTROL
    and eax KEY_PRESSED
    .If eax <> 0
        mov eax &LEFT_CTRL_PRESSED
    .Else
        ; Check right Ctrl
        call 'USER32.GetKeyState' &VK_RCONTROL
        and eax KEY_PRESSED
        If eax <> 0
            or eax &RIGHT_CTRL_PRESSED
        End_If
    .End_If

EndP
____________________________________________________________________________________________

[CTRL_PRESSED (&LEFT_CTRL_PRESSED+&RIGHT_CTRL_PRESSED)]
[ALT_PRESSED (&LEFT_ALT_PRESSED+&RIGHT_ALT_PRESSED)]

Proc GetEnhancedKeyState:
    Uses ebx, ecx, edx

    xor eax eax  ; Clear result register

    ; Check regular Shift state (both left and right)
    call 'USER32.GetKeyState' &VK_SHIFT
    and eax KEY_PRESSED
    .If eax <> 0
        or eax &SHIFT_PRESSED
    .End_If

    ; Check left Control
    call 'USER32.GetKeyState' &VK_LCONTROL
    and eax KEY_PRESSED
    .If eax <> 0
        or eax &LEFT_CTRL_PRESSED
    .End_If

    ; Check right Control
    call 'USER32.GetKeyState' &VK_RCONTROL
    and eax KEY_PRESSED
    .If eax <> 0
        or eax &RIGHT_CTRL_PRESSED
    .End_If

    ; Combine results
    mov ebx eax  ; Store partial result

    ; Check for Alt keys (Menu in Windows terminology)
    call 'USER32.GetKeyState' &VK_MENU
    and eax KEY_PRESSED
    If eax <> 0
        or ebx ALT_PRESSED
    End_If

    ; Final combination
    mov eax ebx

EndP


; Specialized version for RosAsm's needs
Proc GetRosAsmKeyCombination:
    Uses ebx

    call GetCtrlKeyState2
    mov ebx eax  ; Store Ctrl state

    ; Check Shift (for combinations like Ctrl+Shift+Z)
    call 'USER32.GetKeyState' &VK_SHIFT
    and eax KEY_PRESSED
    .If eax <> 0
        or ebx &SHIFT_PRESSED
    .End_If

    ; Convert to RosAsm's internal combination codes
    .If ebx = (&LEFT_CTRL_PRESSED+&SHIFT_PRESSED)
        mov eax VK_COMBINATION_SHIFT_Z
    .Else_If ebx = &LEFT_CTRL_PRESSED
        mov eax VK_COMBINATION_C  ; Default Ctrl code
    .Else
        mov eax 0  ; No valid combination
    .End_If

EndP











































