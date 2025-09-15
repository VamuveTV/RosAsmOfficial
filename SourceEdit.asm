TITLE SourceEdit

 ____________________________________________________________________________________________________________________________________________________________________________

;;

  RosAsm Sources Editor
  
  - The Caret is Screen dependant. Not Text dependant.
  - The Editor is _not_ a Line-Oriented one.
  - The Main Routine called on WM_PAINT is 'PrintColorText'
  - Most minor Routines are called from 'CharMessage' or from 'KeyMessage'
  - The coloring is achieve through a parallel Table ('ColorsMap')
  ____________________________________________________________________________________________________________________________________________________________________________

  Overall mechanism: 
  
  This Editor is "File Oriented". This is to say, that, each time we insert or delete one single Char, all of the downward Text is moved. Over some size
  (depending on the Processor speed) the Editor looses its responsivity, once the Copy Operations are slower than the KeyBoard inputs speed.
  
  This was the first reason why a Mechanism of TITLEs was introduced, in order to divide the real monolitic user Source into "Sub-Sources": For Sources divided
  into TITLEs, the Editor makes a Copy of the Edited TITLE, at the End of the real Source, in Memory, and we always work on this isolated Part. This reduces the
  Copy operation to one smaller TITLE part, and the real Copy, into the real user Source is done only for each operation requiring to work with the real Source.
  
  The concerned Routines is 'RestoreRealSource' and, for going back to a TITLE Edition, 'SetPartialEditionFromPos'.

  ____________________________________________________________________________________________________________________________________________________________________________

  The user inputs:
  
  As said above ('CharMessage', 'KeyMessage') two imputs are considered:
  
  * &WM_CHAR, of course (Nothing special).  
  * &WM_KEYDOWN / &WM_KEYUP. For these ones, the Editor manages a 'Keys' Table, where each Key State (1/0 -On/Off-) is stored.    
  So, some Functionalities are driven from the &WM_CHAR, and some are driven from the &WM_KEYDOWN Messages.
  ____________________________________________________________________________________________________________________________________________________________________________  

    The output Routines:
    
    'XtoRow' 'RowToX' 'TroncatedXtoRow' 'YtoLine' 'LineToY' 'TruncatedYtoLine'    
    'InitPrintText' 'BlankRemainders'
        'PrintColorText'        
        'PrintCaretAndUnderline' 'GetLastCharPosOnScreen' 'AjustForRightScroll'
        'SetColorsMap' 'TextColorsMap'  'TextOutput'
        'InitPrintText'
  ____________________________________________________________________________________________________________________________________________________________________________

    Minor Routines:
   
    'MouseTextPos' 'SimpleMouseTextPos'    
    'DownOneLine' 'UpOneLine' 'FullDown' 'OnlyOnePageDown' 'FullUp' 'OnlyOnePageUp'    
    'AutoDeleteBlock'    
    'OverwriteSource' 'InsertSource' 'InsertDoubleByte'    
    'SetIndent' 'CarriageReturn'    
    'TryToMove'    
    'ResetCaretOnStripTab' 'StripBackSpace' 'BackSpace'    
    'KeyDown' 'KeyUp' 'StartOfLine' 'KeyLeft'    
    'SetPhysicalCaretRow'    
    'StartOfWord' 'EndOfLine' 'KeyRight' 'EndOfWord'    
    'KeyInsert' 'StripOneChar' 'KeyDelete'    
    'SearchTxtPtr'    
    'SetCaret' 'LeftButton'    
    'SetBlock'    
    'LeftButtonUp'    
    'ControlC' 'ControlY' 'ControlD' 'ControlX' 'UndoControlV'    
    'OpenClipBoard' 'ClipBordCleaner' 'KillTabs' 'CloseClipBoard'    
    'ControlV'    
    'ReMapSourceMemoryIfNeeded'    
    'DrawOneLine'
    
    ____________________________________________________________________________________________________________________________________________________________________________

    Undo features:
    
    'InitUndo' 'KillUndo' 'ReInitUndo' 'DoStoreInsert' 'DoStoreOverWrite'
    'DoStoreCharDelete' 'ReInsertDeletedChar' 'DoStoreBlockPaste'    
    'ResetUndoFileName' 'IncUndoFileName' 'DecUndoFileName'    
    'WriteUndoBlockFile'    
    'DeleteUndoFiles' 'DeleteOldUndoFiles'    
    'UndoBlockCopy' 'ReadUndoBlockFile'    
    'ControlZ' 'ReadUndoRecord'
    ____________________________________________________________________________________________________________________________________________________________________________    

    Main Redraw Routines:
    
    'AskForRedraw' 'AskForRedrawNow'

    ____________________________________________________________________________________________________________________________________________________________________________        

    Text Pos and searches:
    
    'TextPos' 'RedrawScrollBar' 'RePosFromScroll'    
    'KillTrailingSpaces'    
    'GetWheelInfo' 'WheelMsg'    
    'StartEdition' 'ReplaceParagraphByDollar'    
    'CloseHelp'    
    'InternSearch'
    'SavePosOnF11' 'SetPosOnF12' 'ClearF11F12' 'ClearF12'

    ____________________________________________________________________________________________________________________________________________________________________________

    Fonts (called from the Configuration Tab or from main
    
    'ChooseFontHook' 'SelectFont' 'LoadFont'


    New functions:
    SearchStartOfLine   SearchEndOfLine

;;
____________________________________________________________________________________________________________________________________________________________________________



; looks: Red , Green , Blue , 0  when bytes,     0/Blue/Green/Red  when dWord

[NormalTextColor: B$    0   0   0 0    ; color for Statements or brackets
 CaretColor:          150 150 150 0    ; (xor 00_01101001 for Insert Mode... avoid modifying)
 PreviousNormalColor:   0   0   0 0]

____________________________________________________________________________________________________________________________________________________________________________


; Structure related to the source editor

;;
    LinesPerPage:
        Stores the maximum number of visible text lines that fit vertically in the editor window based on:
        a) Current editor height.
        b) Font height (16 pixels as confirmed)
            It is the number of fully visible text lines in the editor client area
            Calculated as: (EditorHeightInPixels / FontHeight(16px)) - Margin(1)
            Used for vertical scrolling and screen buffer management

Key Visual Representation:
+------------------------------+
| Editor Window                |
|                              |  ^
| Line 1 (16px)                |  |
| Line 2                       |  | LinesPerPage = 3
| Line 3                       |  |
|                              |  v
+------------------------------+
<- ColumnsPerLine = 10 chars ->

    ColumnsPerLine:
        Stores the maximum number of visible text columns that fit horizontally in the editor window based on:

        a) Current editor width
        b) Font width (assumed to be 8 pixels wide, since you're using shr eax 3 which divides by 8)

            It is the Number of visible character columns per line in the editor window
            Calculated as: (EditorWidthInPixels / FontWidth(8px)) - Margin(1)
            Used for line wrapping and horizontal scroll calculations
;;

[SrcEditor:;EditData:
 ;SrcEditor.hFont: 0
 SrcEditor.CurrentWritingPos: 0 ; the address of the current writting position in the source.
 SrcEditor.ColumnsPerLine: 8
 SrcEditor.LinesPerPage: 0
 SrcEditor.SourceStart: 0
 SrcEditor.SourceEnd: 0
 SrcEditor.SourceLen: 0
 SrcEditor.CaretLine: 0
 SrcEditor.CaretRow: 1 ; used equates RIGHT_FEED
 SrcEditor.CaretRowValue: 8
 SrcEditor.PhysicalCaretRow: 1
 SrcEditor.Caret: 0
 SrcEditor.RightScroll: 0
 SrcEditor.CaretEndOfLine: 0 ; TRUE or FALSE
 SrcEditor.Overwrite: 0 ; TRUE or FALSE
 SrcEditor.UpperLine: 0
 SrcEditor.PreviousUpperLine: 0]

[SrcEditor.EditWindowHandle: D$ 0
 SrcEditor.BpWindowHandle: D$ 0]

;[EditorFontMetrics.EditFontHdc: D$ 0]
; For SOURCE EDITOR (Code Editor)
[SrcEditor.hFont: D$ 0          ; Main editor font (Courier New)
 SrcEditor.hDC: D$ 0            ; Measurement DC
 SrcEditor.FontHeight: D$ 16    ; Font height
 SrcEditor.FontWidth: D$ 8      ; Font width
 SrcEditor.LineSpacing: D$ 0    ; Height + leading ActualLineSpacing
 SrcEditor.CharHeight: D$ 16    ; tmHeight (backup)
 SrcEditor.ExtLeading: D$ 0     ; tmExternalLeading
]

[SrcEditor.ToolbarHeight: D$ 0]      ; Cached toolbar height
[SrcEditor.StatusbarHeight: D$ 0]    ; Cached statusbar height
[SrcEditor.ScrollbarWidth: D$ 0]     ; Cached scrollbar width

[SrcEditor.ScrollWindowHandle: D$ 0]

[SrcEditor.EditWindowX: D$ 0
 SrcEditor.EditWindowY: D$ 0
 SrcEditor.EditWindowW: D$ 0
 SrcEditor.EditWindowH: D$ 0]

[SrcEditor.BpMarginWidth: 0]

[SrcEditor.StatusbarHandle: D$ 0]

; See SrcEditor.BpMarginWidth
[BackGroundBrushHandle: ?]
[DialogsBackGroundBrushHandle: ?]
[CaretBrushHandle: ?]
[BracketBrushHandle: ?]

; insert title variables in SrcEditor structure as well. SrcEditor.FontHeight  SrcEditor.FontWidth SrcEditor.EditWindowHandle SrcEditor.BpWindowHandle

____________________________________________________________________________________________

; SourceEnd: points AFTER the last byte (so that D$SourceEnd-D$CodeSource = D$SourceLen).

[BlankLine: B$ 32 #200, 0] [TRANSPARENT 1]
____________________________________________________________________________________________

Proc XtoRow:
    Argument @X, @FntWidth
    Uses edx, ecx

    mov edx 0, eax D@X, ecx D@FntWidth | div ecx
    ; Round up:
    shr ecx 1 | On edx > ecx, inc eax

EndP
____________________________________________________________________________________________

Proc TruncatedXtoRow:
    Argument @X, @FntWidth, @pXRemainder
    Uses edx, ecx

    mov edx 0, eax D@X | div D@FntWidth
    mov ecx D@pXRemainder | mov D$ecx edx
    ;mov D$XRemainder edx

EndP
____________________________________________________________________________________________

Proc YtoLine:
    Argument @Y, @FntHeight
    Uses edx, ecx

    mov edx 0, eax D@Y, ecx D@FntHeight | div ecx
    ; No 'HalfWay' adjustement to do: The Hot Point of the default Edit-type Cursor
    ; seems to be at the bottom of its shape...

EndP
____________________________________________________________________________________________
;;
    calculate line per page
    
    In Windows RichEdit controls (and other editor controls), the "line page" refers to the number
    of text lines that are visible in the control's client area at once - essentially how many lines
    fit in one "page" of the control.
    The line page concept helps make scrolling behavior proportional to the actual visible content rather
    than using fixed values, which improves usability especially with variable font sizes.
;;

Proc TruncatedYtoLine:
    Argument @Y, @FntHeight, @pYRemainder
    Uses edx, ecx

    mov edx 0, eax D@Y | div D@FntHeight
    mov ecx D@pYRemainder | mov D$ecx edx

EndP

____________________________________________________________________________________________

Proc RowToX:
    Argument @Row, @FntWidth
    Uses edx

    mov eax D@Row | mul D@FntWidth

EndP
____________________________________________________________________________________________

Proc LineToY:
    Argument @Line, @FntHeight
    Uses edx

    mov eax D@Line | mul D@FntHeight

EndP
____________________________________________________________________________________________

; If the division of the writing area by the Font size is not exact (no remainder)
; redraw this background part.

Proc BlankRemainders:
    Arguments @hDC, @hEdit, @Xpos, @YPos
    Structure @EraseBackEdit 16, @EraseBackEdit.leftDis 0,  @EraseBackEdit.topDis 4,
                                 @EraseBackEdit.rightDis 8,  @EraseBackEdit.bottomDis 12
    Uses ecx, edx

    If D@Xpos <> 0
        mov D@EraseBackEdit.leftDis 0 | mov D@EraseBackEdit.topDis 0
        mov D@EraseBackEdit.rightDis 0 | mov D@EraseBackEdit.bottomDis 0

        call 'USER32.GetClientRect' D@hEdit, D@EraseBackEdit
        move D@EraseBackEdit.leftDis D@EraseBackEdit.rightDis
        mov eax D@Xpos | sub D@EraseBackEdit.leftDis eax
        On D@EraseBackEdit.leftDis <s 0, mov D@EraseBackEdit.leftDis 0
        call 'USER32.FillRect' D@hDC, D@EraseBackEdit, D$BackGroundBrushHandle
    End_If

    If D@YPos <> 0
        mov D@EraseBackEdit.leftDis 0 | mov D@EraseBackEdit.topDis 0
        mov D@EraseBackEdit.rightDis 0 | mov D@EraseBackEdit.bottomDis 0

        call 'USER32.GetClientRect' D@hEdit, D@EraseBackEdit
        move D@EraseBackEdit.topDis D@EraseBackEdit.bottomDis
        mov eax D@YPos | sub D@EraseBackEdit.topDis eax
        On D@EraseBackEdit.topDis <s 0, mov D@EraseBackEdit.topDis 0
        call 'USER32.FillRect' D@hDC, D@EraseBackEdit, D$BackGroundBrushHandle
    End_If

EndP

____________________________________________________________________________________________

Proc RemoveCaretAndUnderline:
    Arguments @hDC, @pCaretRect, @pUnderLineRect, @hBgBrush
    Uses ecx, edx, edi

    mov edi D@pCaretRect
    If D$edi+WINPOS.widthDis <> 0
        call 'USER32.FillRect' D@hDC, edi, D@hBgBrush
        mov D$edi+RECT.rightDis 0
    End_If

    mov edi D@pUnderLineRect
    If D$edi+WINPOS.widthDis <> 0
        call 'USER32.FillRect' D@hDC, edi, D@hBgBrush
    End_If

EndP
___________________________________________________________________________________________

[TabOldCaretRow: 1    Underline: &FALSE]

;[CaretRectangle: ? ? ? ?]
;[CaretBrushHandle: ?  BracketBrushHandle: ?]
;[UnderLineRectangle: ? ? ? ?]

; see also: PrintColorText  RemoveCaretAndUnderline
; or D$SrcEditor.CaretRow 00_111

[AlignToNextTab | or #1 00_111]
;;
Size_Of_WINPOS
 RECT.leftDis 0 X
 RECT.topDis 4 Y
 RECT.rightDis 8 Width
 RECT.bottomDis 12 Height Winpos
;;

Proc PrintCaretAndUnderline:
    Arguments @hDC, @pCaretArea, @pUnderlineArea
    Uses esi, ecx, ebx, edx

    ; Ensure CaretLine does not exceed total lines in the editor
    mov eax D$SrcEditor.LinesPerPage
    On D$SrcEditor.CaretLine > eax, mov D$SrcEditor.CaretLine eax

    ; Initialize esi to the start of the text buffer and ecx as line counter
    mov esi D$SrcEditor.UpperLine
    mov ecx 0
    While ecx <> D$SrcEditor.CaretLine
        If ecx > D$SrcEditor.LinesPerPage ; If we've exceeded total lines
            ExitP                          ; Exit procedure if CaretLine is out of bounds
        Else_If B$esi = LF                ; If current byte is a line feed (LF)
            inc ecx                        ; Increment line counter
        End_If
        inc esi
    End_While

    ; Initialize column counting and reset end-of-line flag
    mov B$SrcEditor.CaretEndOfLine &FALSE
    mov ecx 0                              ; Reset ecx as column counter
    On D$SrcEditor.RightScroll > 0, sub ecx D$SrcEditor.RightScroll ; Adjust for horizontal scroll

    ; Search for CaretRow position within the line
    .Do
        ..If ecx = D$SrcEditor.CaretRow     ; If current column matches CaretRow
            jmp L5>                        ; Exit loop and set caret position
        ..Else_If B$esi = TAB               ; If current byte is a tab character
            ; Handle tab alignment (tab stops every 8 columns)
            mov ebx D$SrcEditor.CaretRow   ; Current target column
            mov edx ecx                    ; Current column position
            AlignToNextTab ecx             ; Align to next tab stop (add 7 and clear lower 3 bits)
            inc ecx                        ; Move to next tab position
            .If ebx <= ecx
                inc edx                        ; Adjust CaretRow to next position after tab
                mov D$SrcEditor.CaretRow edx
                If edx = D$TabOldCaretRow     ; If adjusted position matches previous tab row
                    inc ecx                    ; Move one more column
                    mov D$SrcEditor.CaretRow ecx ; Update CaretRow for tab insertion
                    inc esi                    ; Skip tab character
                End_If
                jmp L5>                        ; Exit to set caret position
            .End_If
        ..Else_If B$esi <= CR               ; If current byte is CR or lower (end of line)
            mov B$SrcEditor.CaretEndOfLine &TRUE ; Mark end of line reached
            inc ecx                        ; Increment column for end position
            mov B$SrcEditor.Caret ' '      ; Set caret to space character
            mov ebx ecx                    ; Save column position
            mov D$SrcEditor.PhysicalCaretRow ebx ; Update physical caret row
            inc esi
            jmp L6>                        ; Exit to finalize caret position
        ..Else
            inc ecx                         ; Increment column counter
        ..End_If
        inc esi                            ; Move to the next byte
    .Loop_Until esi >= D$SrcEditor.SourceEnd ; Continue until end of source

L5:
    ; Set caret character and position
    movzx eax B$esi                        ; Load current character into eax
    mov B$SrcEditor.Caret al               ; Store current character as caret
    mov ebx D$SrcEditor.CaretRow           ; Get current CaretRow
    mov D$SrcEditor.PhysicalCaretRow ebx   ; Update physical caret row

L6:
    ; Finalize caret position and calculate screen coordinates
    dec esi                                ; Move pointer back one position
    mov D$SrcEditor.CurrentWritingPos esi  ; Store current writing position
    mov D$TabOldCaretRow ebx               ; Update previous tab row
    call LineToY D$SrcEditor.CaretLine, D$SrcEditor.FontHeight     ; Convert CaretLine to Y coordinate
    mov ecx eax                            ; Store Y coordinate in ecx
    call RowToX ebx, D$SrcEditor.FontWidth                        ; Convert CaretRow to X coordinate
    mov ebx eax                            ; Store X coordinate in ebx
    mov D$SrcEditor.CaretRowValue ebx      ; Save X coordinate value
    On esi >= D$SrcEditor.SourceEnd, mov B$SrcEditor.Caret ' ' ; Use space if at end

    ; Adjust caret rectangle coordinates
    If ecx > 0                            ; If Y coordinate is positive
        mov eax D$SrcEditor.FontHeight               ; Get font height
        shr eax 2                          ; Divide by 4 for top offset
        sub ecx eax                        ; Adjust Y position upward
    Else
        mov eax 0                          ; Set top offset to 0 if Y is not positive
    End_If

    mov esi D@pCaretArea
    mov D$esi+WINPOS.cxDis ebx               ; Set left X coordinate
    mov D$esi+WINPOS.cyDis ecx               ; Set top Y coordinate
    add ebx 3                              ; Width of caret (3 pixels)
    add ecx eax                            ; Adjust top Y with offset
    add ecx D$SrcEditor.FontHeight         ; Bottom Y = top + font height
    mov D$esi+WINPOS.widthDis ebx               ; Set width
    mov D$esi+WINPOS.heightDis ecx              ; Set height

    ; Adjust caret dimensions for overwrite mode
    If B$SrcEditor.Overwrite = &TRUE      ; If overwrite mode is active
        mov eax D$SrcEditor.FontWidth                ; Get font width
        add eax D$esi+WINPOS.cxDis           ; Extend right X coordinate by font width
        mov D$esi+WINPOS.widthDis eax         ; Update width
        mov eax D$SrcEditor.FontHeight               ; Get font height
        shr eax 2                          ; Divide by 4 for offset
        add D$esi+WINPOS.cyDis eax         ; Adjust top Y coordinate downward
    End_If

    ; Draw the caret rectangle if visible
    If D$ShowCaret = &TRUE
        call 'USER32.InvertRect' D@hDC, D@pCaretArea
    End_If

    ; Draw underline if enabled
    .If B$Underline = &TRUE
        ; Copy caret rectangle coordinates to underline rectangle
        call 'RosMem.FastMemcpy' D@pUnderlineArea, D@pCaretArea, Size_Of_RECT
        mov esi D@pUnderlineArea
        ; Adjust underline left position to start of word
        mov ebx D$SrcEditor.CurrentWritingPos
        dec ebx                            ; Move back one position
        mov eax D$SrcEditor.FontWidth                ; Get font width
        While B$ebx > ' '                 ; While character is not a space or lower
            dec ebx                        ; Move left one character
            sub D$esi+WINPOS.cxDis eax   ; Extend left X coordinate by font width
        End_While
        ; Adjust underline vertical position and size
        mov eax D$SrcEditor.FontHeight               ; Get font height
        inc eax                            ; Add 1 pixel for underline thickness
        add D$esi+WINPOS.cyDis eax              ; Move top Y downward
        sub D$esi+WINPOS.widthDis 6                     ; Reduce width by 6
        mov eax D$esi+WINPOS.cyDis                      ; Get top Y
        add eax 2                          ; Add 2 pixels for bottom Y
        mov D$esi+WINPOS.heightDis eax    ; Set bottom Y coordinate

        ; Fill the underline rectangle with the caret brush
        call 'USER32.FillRect' D@hDC, D@pUnderlineArea, D$CaretBrushHandle
    .End_If


EndP

____________________________________________________________________________________________

[RosAsmBracket: ?    MultiLinesComment: ?]

[MLC 0D3B3B0A] ; MLC: Multi-Lines Comment (LF ; ; CR). Set first in 'SearchForBrackets'.

____________________________________________________________________________________________
____________________________________________________________________________________________

[LastCharPosOnScreen: ?]

; LineNumber is zero based:
Proc GetLastCharPosOnScreen:

    mov eax D$SrcEditor.LinesPerPage
    inc eax
    mov esi D$SrcEditor.UpperLine

    .Do
        Do
            ..If B$esi < ' '
                .If B$esi = CR
                    If B$esi+1 <> LF
                        mov B$esi ' '
                    End_If
                .Else_If B$esi = LF
                    If B$esi-1 <> CR
                        mov B$esi ' '
                    End_If
                .Else_If B$esi = 0 ; end of file reached
                    mov D$LastCharPosOnScreen esi | ExitP
                .Else
                    mov B$esi ' '
                .End_If
            ..End_If
            inc esi
        Loop_Until B$esi = CR
    .Loop_Until_Zero eax

    inc esi
    mov D$LastCharPosOnScreen esi

EndP
____________________________________________________________________________________________



[COLORMAP_NORMAL 1]
[COLORMAP_BRACKET 2]
[COLORMAP_STRING 3]
[COLORMAP_COMMENT 4]
[COLORMAP_SELECTION 5]

Proc SetColorsMap:
    Argument @First, @Last, @Color

    mov esi D@First, edx D@Last | add edx 100
    mov edi esi | sub edi D$SrcEditor.SourceStart | add edi D$ColorsMap
    mov bl B@Color | On bl = 0, mov bl COLORMAP_NORMAL

L0:     .While esi < edx
            mov al B$esi

            ; Normal = 1 // Brackets = 2 // Strings = 3 // Comments = 4 // Selection 5
            ...If al = "'"
                Do
                    If B$esi >= ' '
                        mov B$edi COLORMAP_STRING
                    Else
                        mov B$edi 0
                    End_If
                    inc esi | inc edi | cmp esi edx | je L9>>
                Loop_Until B$esi = "'"
                mov B$edi COLORMAP_STRING | inc esi | inc edi | jmp L0<

            ...Else_If al = '"'
                mov eax esi
                Do
                    If B$esi >= ' '
                        mov B$edi COLORMAP_STRING
                    Else
                        mov B$edi 0
                    End_If
                    inc esi | inc edi | cmp esi edx | je L9>>
                Loop_Until B$esi = '"'
                mov B$edi COLORMAP_STRING | inc esi | inc edi | jmp L0<<

            ...Else_If al = '['
                mov bl COLORMAP_BRACKET, B$edi COLORMAP_BRACKET
                inc esi | inc edi | jmp L0<<

            ...Else_If al = ']'
                mov B$edi COLORMAP_BRACKET, bl COLORMAP_NORMAL
                inc esi | inc edi | jmp L0<<

            ...Else_If B$esi = ';'
                .If D$esi-1 = MLC
                    mov eax esi
                    Do
                        If B$esi < ' '
                            mov B$edi 0
                        Else
                            mov B$edi COLORMAP_COMMENT
                        End_If
                        inc esi | inc edi | cmp esi edx | je L9>>
                    Loop_Until D$esi = MLC
                    mov B$edi 0, W$edi+1 ((COLORMAP_COMMENT shl 8) or COLORMAP_COMMENT), B$edi+3 0
                    mov B@Color 0
                    add esi COLORMAP_COMMENT | add edi COLORMAP_COMMENT | jmp L0<<
                .Else
                    Do
                        mov B$edi COLORMAP_COMMENT
                        inc esi | inc edi | cmp esi edx | je L9>>
                    Loop_Until B$esi < ' '
                    mov B@Color 0
                    jmp L0<<
                .End_If

            ...Else_If al < ' '
                Do
                    mov B$edi 0
                    inc esi | inc edi | cmp esi edx | je L9>>
                Loop_Until B$esi >= ' '
                jmp L0<<

            ...Else_If al = 36 ; $ 036
                ;mov al D$CfgData.GlobalSymbolPrefix, B$esi al
                mov eax D$CfgData.GlobalSymbolPrefix
                mov B$esi al
                mov B$edi bl | On D$CfgData.WantSizeMarkerColor = &TRUE, xor B$edi COLORMAP_STRING;0011
                inc esi | inc edi | jmp L0<<

            ...Else_If al = 167 ; § 167
                ;mov al D$CfgData.GlobalSymbolPrefix, B$esi al
                mov eax D$CfgData.GlobalSymbolPrefix
                mov B$esi al
                mov B$edi bl | On D$CfgData.WantSizeMarkerColor = &TRUE, xor B$edi COLORMAP_STRING;0011
                inc esi | inc edi | jmp L0<<

            ...Else_If al = '@'
                mov B$edi bl
                On D$CfgData.WantSizeMarkerColor = &TRUE, xor B$edi COLORMAP_STRING;0011
                inc esi | inc edi | jmp L0<<

            ...Else
L1:             mov B$edi bl | inc esi | inc edi | jmp L0<<

            ...End_If

        .End_While

        ; erase any remaining color flag at the end of the last line
        mov ecx 100, al 0 | rep stosb

L9:     If D$BlockInside = &TRUE
            mov esi D@First, edx D@Last, eax D$BlockStartTextPtr, ebx D$BlockEndTextPtr

            On eax > ebx, xchg eax ebx

            On eax < esi, mov eax esi
            On ebx > edx, mov ebx edx

            sub eax D$SrcEditor.SourceStart | add eax D$ColorsMap
            sub ebx D$SrcEditor.SourceStart | add ebx D$ColorsMap | inc ebx

          ; Normal = 1 // Brackets = 2 // Strings = 3 // Comments = 4 // Selection 5
            While eax < ebx | On B$eax <> 0, mov B$eax COLORMAP_SELECTION | inc eax | End_While
        End_If
;;
        ..If B$WantSizeMarkerColor = &TRUE
            mov esi D@First, edx D@Last, eax esi, ebx edx

            sub eax D$CodeSource | add eax D$ColorsMap
            sub ebx D$CodeSource | add ebx D$ColorsMap

            .While esi < edx
                .If B$esi = 167     ; Paragraph Char
                    If B$eax = 1
                        mov B$eax 2
                    Else_If B$eax = 2
                        mov B$eax 1
                    End_If
                .Else_If B$esi = 36 ; Dollar Char
                    If B$eax = 1
                        mov B$eax 2
                    Else_If B$eax = 2
                        mov B$eax 1
                    End_If
                .Else_If B$esi = '@'
                    If B$eax = 1
                        mov B$eax 2
                    Else_If B$eax = 2
                        mov B$eax 1
                    End_If
                .End_If
                
                inc eax | inc esi
            .End_While
        ..End_If
;;
EndP
____________________________________________________________________________________________

[ColorsMap: ?    ColorMapSize: ?]

[BlockStartTextPtr: D$ ?  BlockEndTextPtr: ?  ReverseBlock: B$ ?]

Proc TextColorsMap:

    mov eax D$SrcEditor.SourceLen | add eax 300 | Align_On PAGESIZE eax

    If D$ColorMapSize < eax
        mov D$ColorMapSize eax
        call 'RosMem.VMemFree' D$ColorsMap | mov D$ColorsMap 0
        call 'RosMem.VMemAlloc' ColorsMap, D$ColorMapSize
    End_If

EndP
____________________________________________________________________________________________

Proc TextOutput:
    Arguments @hDC
    Local @CurLineNumber, @pCurColorMap, @nXStart, @nYStart

    mov esi D$SrcEditor.UpperLine
    mov ebx esi | sub ebx D$SrcEditor.SourceStart | add ebx D$ColorsMap | mov D@pCurColorMap ebx
    mov eax D$SrcEditor.FontWidth | mov D@nXStart eax
    mov D@nYStart 0

    mov eax D$SrcEditor.LinesPerPage | mov D@CurLineNumber eax

    inc D@CurLineNumber
    If D$SrcEditor.RightScroll <> 0
        call AjustForRightScroll
    End_If

    push ebx
        call 'GDI32.TextOutA' D@hDC, 0, D@nYStart, BlankLine, 1
    pop ebx

    ; Set the Color for a Chunk of Text:
    .Do
        movzx eax B$ebx
        If al <> COLORMAP_SELECTION
            mov eax D$CfgData.StatementColor+eax*4-4
            push esi, ebx
                push eax
                    call 'GDI32.SetBkColor' D@hDC D$CfgData.NormalBackColor
                pop eax
                call 'GDI32.SetTextColor' D@hDC, eax
            pop ebx, esi
        Else
            push esi, ebx
                call 'GDI32.SetBkColor' D@hDC D$CaretColor
                call 'GDI32.SetTextColor' D@hDC D$CfgData.NormalBackColor
            pop ebx, esi
        End_If

      ; How many Chars in that Color Chunk, into ecx:
        mov al B$ebx, ecx 0
        If al <> 0
            While B$ebx = al
                inc ebx | inc ecx
            End_While
        Else
          ; CR/LF:
            add ebx 2 | mov ecx 2 | dec D@CurLineNumber
        End_If

      ; Output:
        push esi, ebx, ecx
            ..If al <> 0
              ; Normal output:
                call RowToX ecx, D$SrcEditor.FontWidth
              ; > eax = Number of Pixels to output.
                push eax
                  ; Limit to the available number of Chars:
                    add eax D@nXStart
                    If eax > D$EditRightPixel
                        pop ecx
                            mov ecx D$EditRightPixel | sub ecx D@nXStart
                        push ecx
                        call XToRow ecx, D$SrcEditor.FontWidth | mov ecx eax
                    End_If
                    .If ecx <> 1
                        call 'GDI32.TextOutA' D@hDC, D@nXStart, D@nYStart, esi, ecx
                    .Else
                        If B$esi = '$';36
                            call 'GDI32.TextOutA' D@hDC, D@nXStart, D@nYStart, CfgData.GlobalSymbolPrefix, ecx
                        Else_If B$esi = '§';167
                            call 'GDI32.TextOutA' D@hDC, D@nXStart, D@nYStart, CfgData.GlobalSymbolPrefix, ecx
                        Else
                            call 'GDI32.TextOutA' D@hDC, D@nXStart, D@nYStart, esi, ecx
                        End_If
                    .End_If
                pop eax
                add D@nXStart eax

            ..Else
              ; CR/LF:
                mov eax D$EditRightPixel
                If eax > D@nXStart
                  ; Here we "blank" the End of Line:
                    sub eax D@nXStart | call XToRow eax, D$SrcEditor.FontWidth
                    push ecx
                        call 'GDI32.TextOutA' D@hDC, D@nXStart, D@nYStart, BlankLine, eax
                    pop ecx
                End_If

              ; And here, we Blank the next Row Zero (DCBP,...):
                move D@nXStart D$SrcEditor.FontWidth | mov eax D$SrcEditor.FontHeight | add D@nYStart eax
                On D@CurLineNumber > 0, call 'GDI32.TextOutA' D@hDC, 0, D@nYStart, BlankLine, 1

                If D$SrcEditor.RightScroll <> 0
                    pop ecx, ebx, esi
                        call AjustForRightScroll
                    push esi, ebx, ecx
                End_If

            ..End_If
        pop ecx, ebx, esi

        add esi ecx
    .Loop_Until D@CurLineNumber <= 0

EndP
____________________________________________________________________________________________

;;
  Outputs the Char under the Cursor. Usefull in case when the Blinking Cursor is
  set On, in Config, and that the partial redraw is called by 'BlinkProc',
  particulary in OverWrite Mode, that, otherwise, would leave this char blanked.
;;

Proc CharOutput:
    Arguments @hDC
    Local @TxtColor, @XPos, @YPos
    Uses ecx, edx, esi, ebx

    mov esi D$SrcEditor.UpperLine, eax 0, ebx 1, edx D$ColorsMap

    While esi < D$SrcEditor.CurrentWritingPos
        If B$esi = CR
            add esi 2 | add edx 2
            mov ebx 1 | inc eax
        Else
            inc ebx | inc esi | inc edx
        End_If
    End_While

    call LineToY eax, D$SrcEditor.FontHeight | mov D@YPos eax
    call RowToX ebx, D$SrcEditor.FontWidth | mov D@XPos eax

    If B$edx <> COLORMAP_SELECTION
        mov eax D$CfgData.StatementColor+eax*4-4 | mov D@TxtColor eax
        call 'GDI32.SetBkColor' D@hDC, D$CfgData.NormalBackColor
        call 'GDI32.SetTextColor' D@hDC, D@TxtColor
    Else
        call 'GDI32.SetBkColor' D@hDC, D$CaretColor
        call 'GDI32.SetTextColor' D@hDC, D$CfgData.NormalBackColor
    End_If

    If B$esi <> CR
        call 'GDI32.TextOutA' D@hDC, D@XPos, D@YPos, esi, 1
    End_If

EndP
____________________________________________________________________________________________

Proc AjustForRightScroll:

    mov eax D$SrcEditor.RightScroll
;;
    .If B$ebx <> 0
        Do
            On B$ebx = 0, ExitP
            inc esi | inc ebx
            dec eax
        Loop_Until eax <= 0
    .End_If
;;
L0:
    cmp B$ebx 0 | je L9>

    inc esi | inc ebx
    dec eax
    cmp eax 0 | ja L0<
L9: ;ret

EndP
;;
  We do not search directely for _the_ previous Color (far too complicated). We search
  for an upward Position that will give a proper start point for building the ColorMap.
  
  So, we:
  
  * exclude the Text Color (too many possible cases).
  
  * exclude the Comments cases (because of Multi-Lines Comments complications).
  
  We simply search for the next upper Line starting with either Statement or Data
  color. 'GetStartUpColorPos' return this Color (eax) and the according Pos in the
  user's SourceCode (esi). If Top of File is reached, we return the Statement Color.
;;

[PreviousStartUpColour: ?   PreviousStartUpColourPos: ?]

GetStartUpColorPos:
    mov esi D$SrcEditor.UpperLine | sub esi D$SrcEditor.SourceStart | add esi D$ColorsMap
    mov edx D$ColorsMap

  ; CRLF = 0 // Normal = 1 // Brackets = 2 // Strings = 3 // Comments = 4 // Selection 5
    While esi > edx
        .If B$esi = 0
            If B$esi+1 = 1
                mov eax 1 | jmp L5>
            Else_If B$esi+1 = 2
                mov eax 2 | jmp L5>
            End_If

L0:         dec esi
        .End_If

        dec esi
    End_While

  ; Top of File reached:
    move D$PreviousStartUpColourPos D$SrcEditor.SourceStart
    mov D$PreviousStartUpColour 1  | ret

  ; Start point found. Check cases of Local Symbols label at first Row:
L5: inc esi | mov ebx esi
    sub ebx D$ColorsMap | add ebx D$SrcEditor.SourceStart | On B$ebx = '@', jmp L0<

    sub esi D$ColorsMap | add esi D$SrcEditor.SourceStart
    mov D$PreviousStartUpColourPos esi
    mov D$PreviousStartUpColour eax | ret
____________________________________________________________________________________________
____________________________________________________________________________________________

; see DrawTheRedPlots SplashScreen

[UnderlineArea:
 UnderlineArea.XPos: D$ 0
 UnderlineArea.YPos: D$ 0
 UnderlineArea.Width: D$ 0
 UnderlineArea.Height: D$ 0]

[CaretArea:
 CaretArea.XPos: D$ 0
 CaretArea.YPos: D$ 0
 CaretArea.Width: D$ 0
 CaretArea.Height: D$ 0]


Proc PrintColorText:
    Arguments @hEdit
    Local @hDC, @ctx, @hOldFont
    Structure @PAINTSTRUCT 64, @PAINTSTRUCT.hdcDis 0
    Uses ecx, edx

    On B$SourceReady = &FALSE, ExitP

    call TextColorsMap
    call 'Rosmem.ZeroMemory' D@PAINTSTRUCT, Size_of_PAINTSTRUCT
    call 'User32.BeginPaint' D@hEdit, D@PAINTSTRUCT | mov D@hDC eax
    call 'GDI32.SaveDC' eax | mov D@ctx eax

    ; Select the font and store the original font handle in @hOldFont
    call 'GDI32.SelectObject' D@hDC, D$SrcEditor.hFont | mov D@hOldFont eax
    call 'GDI32.SetBkColor' D@hDC, D$CfgData.NormalBackColor

    call InitPrintText D@hEdit, D@hDC
    ..If D$SrcEditor.LinesPerPage =>s 1
        .If B$CaretOnlyRedraw = &TRUE
            call RemoveCaretAndUnderline D@hDC, CaretArea, UnderlineArea, D$BackGroundBrushHandle
            call CharOutput D@hDC
            call PrintCaretAndUnderline D@hDC, CaretArea, UnderlineArea
            mov B$CaretOnlyRedraw &FALSE
        .Else
            call GetLastCharPosOnScreen
            mov eax D$SrcEditor.PreviousUpperLine
            If eax <> D$SrcEditor.Upperline
                call SetColorsMap D$SrcEditor.SourceStart, D$LastCharPosOnScreen, 1
            Else
                call GetStartUpColorPos
                call SetColorsMap D$PreviousStartUpColourPos, D$LastCharPosOnScreen, D$PreviousStartUpColour
            End_If
            call RemoveCaretAndUnderline D@hDC, CaretArea, UnderlineArea, D$BackGroundBrushHandle
            call TextOutput D@hDC
            call PrintCaretAndUnderline D@hDC, CaretArea, UnderlineArea
            move D$SrcEditor.PreviousUpperLine D$SrcEditor.UpperLine
        .End_If
    ..End_If

    ; Restore the original font
    call 'GDI32.SelectObject' D@hDC, D@hOldFont
    call 'GDI32.RestoreDC' D@hDC, D@ctx
    call 'USER32.EndPaint' D@hEdit, D@PAINTSTRUCT

EndP
____________________________________________________________________________________________

[SourceEndReached: ?    EditRightPixel: ?    EditBottomPixel: ?]

Proc InitPrintText:
    Arguments @hEdit, @hDC
    Local @XRemainder, @Yremainder
    Uses ecx, edx

    mov D@XRemainder 0
    mov D@Yremainder 0

    lea eax D@XRemainder
    call TruncatedXtoRow D$SrcEditor.EditWindowW, D$SrcEditor.FontWidth, eax | mov D$SrcEditor.ColumnsPerLine eax
    call RowToX eax, D$SrcEditor.FontWidth | mov D$EditRightPixel eax


    lea eax D@YRemainder
    call TruncatedYtoLine D$SrcEditor.EditWindowH, D$SrcEditor.FontHeight, eax
    mov D$SrcEditor.LinesPerPage eax
    call LineToY eax, D$SrcEditor.FontHeight | dec eax | On eax <s 0, mov eax 0 | mov D$EditBottomPixel eax

    If B$CaretOnlyRedraw = &FALSE
        call BlankRemainders D@hDC, D@hEdit, D@XRemainder, D@YRemainder
    End_If

    dec D$SrcEditor.LinesPerPage | On D$SrcEditor.LinesPerPage <s 0, mov D$SrcEditor.LinesPerPage 0
    dec D$SrcEditor.ColumnsPerLine | On D$SrcEditor.ColumnsPerLine <s 0, mov D$SrcEditor.ColumnsPerLine 0

    ;mov B$TextGoingOn &FALSE |
    move D$NormalTextColor D$CfgData.StatementColor
    mov B$SourceEndReached &FALSE

EndP
____________________________________________________________________________________________

Proc PrintBp:
    Arguments @BpHandle

    If B$BpLineDrawn = &FALSE
        call DrawBpLine D@BpHandle
    End_If

    If D$BreakPointsTables <> 0
        call DrawTheRedPlots D@BpHandle
    Else
        call BlankMargin D@BpHandle
    End_If

EndP

____________________________________________________________________________________________

[BpLineDrawn: D$ 0]

Proc DrawBpLine:
    Arguments @BpHandle
    Local @hDC, @ctx
    Structure @ps 64, @ps.hdcDis 0, @ps.fEraseDis 4, @ps.rcPaint.leftDis 8, @ps.rcPaint.topDis 12, @ps.rcPaint.rightDis 16,
                      @ps.rcPaint.bottomDis 20, @ps.fRestoreDis 24, @ps.fIncUpdateDis 28, @ps.rgbReservedDis 32
    Uses ecx, edx

    call 'USER32.BeginPaint' D@BpHandle, D@ps
    mov D@hDC eax
    call 'GDI32.SaveDC' eax | mov D@ctx eax

    call DrawTheBpLine D@hDC, D@BpHandle

    call 'GDI32.RestoreDC' D@hDC, D@ctx
    call 'USER32.EndPaint' D@BpHandle, D@ps

    mov B$BpLineDrawn &TRUE

EndP
____________________________________________________________________________________________

; the vertical line on the left corner to hold the breakpoints

Proc DrawTheBpLine:
    Arguments @hDC, @BpHandle
    Structure @RECT 16, @RECT.leftDis 0,  @RECT.topDis 4,  @RECT.rightDis 8,  @RECT.bottomDis 12
    Uses ecx, edx

    call 'USER32.GetClientRect' D@BpHandle, D@RECT
    mov eax D@RECT.rightDis
    If eax <s 0
        mov eax 0
    Else
        dec eax
    End_If
    mov D@RECT.leftDis eax
    call 'USER32.FillRect' D@hDC, D@RECT, D$CaretBrushHandle

EndP
____________________________________________________________________________________________

;;
 Once user has set the caret, let us say, in the middle of a line, and then moves
 up or down, we do not want the caret horizontal position to be reset definitively
 at left if vertical movement crosses some empty lines (or to left if shorter). So:
 Caret has 2 possible horizontal positions: the one we see at screen (Physical)
 and a virtual one (or physical, if the same), that allow keeping a raw displacement
 while jumping on shorter lines. 'PhysicalCaretRow' is set by writing routine;
 'CaretRow' is set by actions routines. When user hits a key driving an horizontal
 mouvement, we clear this virtual difference if any:
;;

[MousePosX: ?   MousePosY: ?]
[ClickOnMargin: ?  DoubleClickOnMargin: ?]

Proc MouseTextPos:
    Arguments @XPos, @YPos, @FntWidth, @FntHeight, @pLine
    Uses ecx

    call YtoLine D@YPos, D@FntHeight
    mov ecx D@pLine | mov D$ecx eax
    call XtoRow D@XPos, D@FntWidth
    On eax = 0, mov eax 1
  ; > eax = Row from start of line // ebx = Line

EndP


; Same as above, but with no adjustement (this is for the Mouse Blocks Selections):
;;
Proc SimpleMouseTextPos:
    Arguments @XPos, @YPos, @FntWidth, @FntHeight

    call YtoLine D@YPos, D@FntHeight
    mov ebx eax
    call XtoRow D@XPos, D@FntWidth

    On eax = 0, inc eax
    ; > eax = col from start of line   ebx = line

EndP
;;

; see SearchStartOfLine
Proc DownOneLine:
    Arguments @pUpperLine, @SrcEnd, @LinesPerPage
    Uses eax, esi, edi

    mov edi D@pUpperLine               ; Point edi to the pUpperLine variable
    call SearchEndOfLine D$edi, D@SrcEnd
    On eax = 0, ExitP

    add eax 2
    mov esi eax
    .Do
        call SearchEndOfLine eax, D@SrcEnd
        On eax = 0, ExitP
        add eax 2
        dec D@LinesPerPage
    .Loop_Until D@LinesPerPage = 0
    mov D$edi esi

EndP

;;
    pUpperLine(in/out) - Pointer to a buffer where the upper line will be stored. The upper line is the previous line from bottom to top
    SrcStart(in) - The limit of the source to be scanned. This is the upper limit of the source, so the beggining of the while file or any other
                   line preceeding the one we are working with.
;;
; see SearchStartOfLine and InternSearch

Proc UpOneLine:
    Arguments @pUpperLine, @SrcStart
    Uses eax, edi

    ; Load the address of pUpperLine into edi and its current value into esi
    mov edi D@pUpperLine               ; Point edi to the pUpperLine variable
    mov eax D$edi
    If B$eax = LF
        dec eax
    End_If
    ; Find the start of the current line using optimized search
    call SearchStartOfLine eax, D@SrcStart
    If eax = 0 ; If string was not found
        mov eax D@SrcStart
    End_If
    ; Ensure esi is within the valid source range
    If eax >= D@SrcStart
        mov D$edi eax           ; Update pUpperLine with the new position
    Else
        move D$edi D@SrcStart   ; Set pUpperLine to the start if out of range
    End_If

EndP

Proc UpOneLine_Old:
    Arguments @pUpperLine, @SrcStart, @LinesPerPage
    Uses eax, edi, esi

    ; Load the address of pUpperLine into edi and its current value into esi
    mov edi D@pUpperLine               ; Point edi to the pUpperLine variable
    call SearchStartOfLine D$edi, D@SrcStart
    On eax = 0, ExitP

    mov esi eax
    .Do
        call SearchStartOfLine eax, D@SrcStart
        On eax = 0, ExitP
        dec D@LinesPerPage
    .Loop_Until D@LinesPerPage = 0
    mov D$edi esi

EndP
Proc FullDown:
    move D$SrcEditor.UpperLine D$SrcEditor.SourceEnd

  ; call OnlyOnePageUp
    mov ecx D$SrcEditor.LinesPerPage | On ecx > 1, dec ecx
    Do
        call UpOneLine SrcEditor.UpperLine, D$SrcEditor.SourceStart
        dec ecx
    Loop_Until ecx = 0

    call OnlyOnePageDown
EndP

Proc OnlyOnePageDown:

    mov ebx D$SrcEditor.LinesPerPage

    .If D$SrcEditor.CaretLine < ebx
        ;call DownLineToCaret D$SrcEditor.UpperLine, D$SrcEditor.SourceEnd, D$SrcEditor.LinesPerPage
        ;mov D$SrcEditor.CaretLine 0
        mov esi D$SrcEditor.UpperLine, ecx D$SrcEditor.LinesPerPage, ebx 0
        .Do
            Do
                lodsb | On esi > D$SrcEditor.SourceEnd, jmp L3>
            Loop_Until al = LF
            inc ebx
            dec ecx
        .Loop_Until ecx = 0
L3:
        mov D$SrcEditor.CaretLine ebx
    .Else
        mov ecx ebx | On ecx > 1, dec ecx
        Do
            call DownOneLine SrcEditor.UpperLine, D$SrcEditor.SourceEnd, D$SrcEditor.LinesPerPage
            dec ecx
        Loop_Until ecx = 0
    .End_If

EndP

Proc DownLineToCaret:
    Arguments @UpperLine, @SrcEnd, @LinesPerPage
    Uses eax, esi, edi

    mov eax D@UpperLine
    .Do
        call SearchEndOfLine eax, D@SrcEnd
        On eax = 0, ExitP
        add eax 2
        dec D@LinesPerPage
    .Loop_Until D@LinesPerPage = 0

EndP

Proc FullUp:

    move D$SrcEditor.UpperLine D$SrcEditor.SourceStart | mov D$SrcEditor.CaretLine 0
;ret
EndP

Proc OnlyOnePageUp:

    mov eax D$SrcEditor.LinesPerPage
    If D$SrcEditor.CaretLine > 0
        mov D$SrcEditor.CaretLine 0
    Else
        mov ecx eax | On ecx > 1, dec ecx
        Do
            call UpOneLine SrcEditor.UpperLine, D$SrcEditor.SourceStart
            dec ecx
        Loop_Until ecx = 0
    End_If
EndP



Proc AutoDeleteBlock:
    Uses eax

    .If_And B$OldBlockInside = &TRUE, B$SimulatedBlock <> &TRUE
        mov D$BlockInside &TRUE
        call ControlD
        call AskForRedrawNow
    .End_If

EndP

[RIGHT_FEED 8]

OverwriteSource:
    On D$CfgData.BlockAutoDelete = &TRUE, call AutoDeleteBlock

    mov edi D$SrcEditor.CurrentWritingPos
    ;On B$edi = CR, jmp InsertSource
    If B$edi = CR
        call InsertSource eax
        ret
    End_If
  ;  On eax = Tab, jmp TabCarret
    mov cl B$edi

    On al < 32, ret

    stosb

    push eax
        mov eax D$SrcEditor.ColumnsPerLine
        If D$SrcEditor.CaretRow < eax
            inc D$SrcEditor.CaretRow
        Else
            add D$SrcEditor.RightScroll RIGHT_FEED
            sub D$SrcEditor.CaretRow 7
        End_If
    pop eax

    call DoStoreOverWrite ecx, eax
ret


[InsertedChar: ?]

Proc InsertSource:
    Arguments @CharKey

    On D$CfgData.BlockAutoDelete = &TRUE, call AutoDeleteBlock
    call InsertSourceOnBlockIndent D@CharKey

EndP

Proc InsertSourceOnBlockIndent:
    Arguments @CharKey
    Uses ebx, ecx, esi, edi

    move D$SrcEditor.CaretRow D$SrcEditor.PhysicalCaretRow
    mov eax D@CharKey
    If_Or al = CR, al = LF, al = tab ; CR
    Else_If al < ' ';32
        ExitP
    End_If

    mov esi D$SrcEditor.SourceEnd | add esi 400 | mov edi esi      ; 400 is security 13/10/...
    mov ecx esi | sub ecx D$SrcEditor.CurrentWritingPos | inc ecx

    .If al = Tab
        mov B$InsertedChar ' '
        mov eax D$SrcEditor.CaretRow | add eax D$SrcEditor.RightScroll
        add eax D$CfgData.TabSpacesSize | dec eax
        mov ebx D$CfgData.TabSpacesSize | neg ebx | and eax ebx
        mov ebx eax
        sub ebx D$SrcEditor.CaretRow | sub ebx D$SrcEditor.RightScroll | inc ebx

        sub edi ecx | inc edi | add edi ebx
        sub esi ecx | inc esi
        ;call 'RosMem.FastMemcpy' edi, esi, ecx ; here and Strncpy does not allow the input and output on the same buffer
        call MemMove edi, esi, ecx ; here and Strncpy does not allow the input and output on the same buffer
        ;call 'FastCRT.Strncpy' edi, esi, ecx
        sub edi ebx
        call 'RosMem.FastMemFill' edi, ebx, ' '
    .Else
        mov B$InsertedChar al
        sub edi ecx | inc edi | inc edi
        sub esi ecx | inc esi
        ;call 'RosMem.FastMemcpy' edi, esi, ecx
        call MemMove edi, esi, ecx ; here and Strncpy does not allow the input and output on the same buffer
        ;call 'FastCRT.Strncpy' edi, esi, ecx
        movzx eax B$InsertedChar | mov B$edi-1 al | dec edi
        mov ebx 1
    .End_If

    add D$SrcEditor.SourceLen ebx | add D$SrcEditor.CurrentWritingPos ebx | add D$SrcEditor.SourceEnd ebx
    mov eax D$SrcEditor.ColumnsPerLine

    If D$SrcEditor.CaretRow < eax
        add D$SrcEditor.CaretRow ebx
    Else
        mov eax ebx
        Align_On RIGHT_FEED eax | add D$SrcEditor.RightScroll eax | sub D$SrcEditor.CaretRow eax | inc D$SrcEditor.CaretRow
    End_If

    call DoStoreInsert ebx, D$InsertedChar
    ; To prevent from runing when doing the Substitution:
    If_And D$CfgData.CompletionWanted = &TRUE, B$CompletionRuning = &FALSE
        call CodeComplete | mov B$CompletionRuning &FALSE
    End_If

EndP


;;
InsertSource:   ; eax = Char.
    On D$CfgData.BlockAutoDelete = &TRUE, call AutoDeleteBlock
InsertSourceOnBlockIndent:
    ;RealCaretRow
    move D$SrcEditor.CaretRow D$SrcEditor.PhysicalCaretRow

    Agree  al = 13, al = 10, al = tab
    Reject  al < 32  ;, al > 126

    mov esi D$SrcEditor.SourceEnd | add esi 400 | mov edi esi      ; 400 is security 13/10/...
    mov ecx esi | sub ecx D$SrcEditor.CurrentWritingPos | inc ecx

    If al = Tab
        mov B$InsertedChar ' ' | jmp L2>
    Else
        mov B$InsertedChar al
    End_If

L1: inc edi
    std
        rep movsb | stosb
    cld
    mov ebx 1 | jmp L3>

L2: mov eax D$SrcEditor.CaretRow | add eax D$SrcEditor.RightScroll
    add eax D$CfgData.TabSpacesSize | dec eax
    mov ebx D$CfgData.TabSpacesSize | neg ebx | and eax ebx
    mov ebx eax
    sub ebx D$SrcEditor.CaretRow | sub ebx D$SrcEditor.RightScroll | inc ebx
    add edi ebx
        std
            rep movsb | mov al ' ', ecx ebx | rep stosb
        cld

L3: add D$SrcEditor.SourceLen ebx | add D$SrcEditor.CurrentWritingPos ebx | add D$SrcEditor.SourceEnd ebx

    mov eax D$SrcEditor.ColumnsPerLine

    cmp D$SrcEditor.CaretRow  eax | jae L4>
      add D$SrcEditor.CaretRow ebx | jmp L9>
L4:   push ebx
      Align_On RIGHT_FEED ebx | add D$SrcEditor.RightScroll ebx | sub D$SrcEditor.CaretRow ebx | inc D$SrcEditor.CaretRow
      pop ebx

L9: call DoStoreInsert ebx, D$InsertedChar

    .If D$CfgData.CompletionWanted = &TRUE
      ; To prevent from runing when doing the Substitution:
        If B$CompletionRuning = &FALSE
            call CodeComplete | mov B$CompletionRuning &FALSE
        End_If
    .End_If

ret
;;
____________________________________________________________________________________________

InsertDoubleByte:
    cmp ah 0 | jne L1>
    call InsertSource
    ret

L1: mov esi D$SrcEditor.SourceEnd | add esi 400 | mov edi esi
    mov ecx esi | sub ecx D$SrcEditor.CurrentWritingPos | inc ecx

L2: add edi 2
        std
            rep movsb | stosb | mov al ah | stosb
        cld
        mov ebx 2

L3: add D$SrcEditor.SourceLen ebx | add D$SrcEditor.CurrentWritingPos ebx | add D$SrcEditor.SourceEnd ebx

    mov eax D$SrcEditor.ColumnsPerLine

    cmp D$SrcEditor.CaretRow  eax | jae L4>
    add D$SrcEditor.CaretRow ebx | jmp L9>
L4: push ebx
        Align_On RIGHT_FEED ebx | add D$SrcEditor.RightScroll ebx | sub D$SrcEditor.CaretRow ebx | dec D$SrcEditor.CaretRow
    pop ebx
L9: call DoStoreInsert ebx, D$InsertedChar
ret
____________________________________________________________________________________________

;;
 [Carriage Return] includes an indent feature. As many spaces may have to be added
 at once, we do not simply call to "InsertSource" for each but, instead insert all
 spaces at once for speed reasons (we make a move on the entire tail of file...):
;;

[AutoIndent: 0]

SetIndent:
    push eax
        mov D$AutoIndent 0, esi D$SrcEditor.CurrentWritingPos

L0:     dec esi | cmp B$esi LF | ja L0<

        inc esi                             ; Start of Current Line.

        .If B$esi+2 = ':'
            add esi 3 | mov D$AutoIndent 3
            If esi > D$SrcEditor.CurrentWritingPos
              ; Cases of CRLF from  a Pos before a Local Label:
                sub esi 3 | sub D$AutoIndent 3
            End_If
        .End_If

        While esi < D$SrcEditor.CurrentWritingPos
            lodsb | cmp al ' ' | jne L9>
                inc D$AutoIndent
        End_While
L9: pop eax
ret


CarriageReturn:
    .If D$CfgData.BlockAutoDelete = &TRUE
        If B$OldBlockInside = &TRUE
            call AutoDeleteBlock | ret
        End_If
    .End_If

    On D$CfgData.AutoIndentFlag = &TRUE, call SetIndent
    mov eax CR | call InsertSource | mov eax LF | call InsertSource

    If D$AutoIndent > 0                                ; instead of "InsertSource":
        mov esi D$SrcEditor.SourceEnd | add esi 400
        mov edi esi | add edi D$AutoIndent | mov ecx esi
        sub ecx D$SrcEditor.CurrentWritingPos | inc ecx
        std
            rep movsb | mov ecx D$AutoIndent, al ' ' | rep stosb
        cld
        mov eax D$AutoIndent
        add D$SrcEditor.SourceLen eax | add D$SrcEditor.CurrentWritingPos eax | add D$SrcEditor.SourceEnd eax
    End_If

    mov D$SrcEditor.RightScroll 0 | move D$SrcEditor.CaretRow D$AutoIndent
    inc D$SrcEditor.CaretRow | mov eax D$SrcEditor.LinesPerPage ;;;| mov D$AutoIndent 0   ; in case flag changed

    If D$SrcEditor.CaretLine = eax
        call DownOneLine SrcEditor.UpperLine, D$SrcEditor.SourceEnd, D$SrcEditor.LinesPerPage
    Else
        inc D$SrcEditor.CaretLine
    End_If

    mov ebx D$AutoIndent     ; If AutoIndent on, we have to memorize this event now
    If ebx > 0               ; (after CR/LF recording. Undo will hold 2 jobs for this:
        mov D$InsertedChar ' '
        call DoStoreInsert ebx, D$InsertedChar   ; one for undo indent and another for undo CR/LF).
    End_If
ret
____________________________________________________________________________________________

;;
 Instead of searching if end of text is on screen, we try to move one line up: if it
 is possible, we try to move one line down. If it is impossible, end of text is on
 screen and the one-line-up movement is validate:
;;

Proc TryToMove:
    Arguments @SrcStart, @SrcEnd
    Local @CanGoUp, @CanGoDown
    Uses edx

    ; Exit if there are no lines to move
    On D$SrcEditor.LinesPerPage <s 1, ExitP

    ; Main loop to attempt moving up one line
    .Do
        ; Initialize movement flags
        mov D@CanGoUp &FALSE
        mov D@CanGoDown &FALSE

        ; Try to move up one line
        call SearchStartOfLine D$SrcEditor.UpperLine, D@SrcStart ; CanGoUp = &FALSE when eax = 0 or eax <= D@SrcStart. In any of those conditions it will exit the loop
        .If_And eax <> 0, eax > D@SrcStart, eax <= D@SrcEnd ; In both cases (eax = 0, or eax <= D@SrcStart), CanGoUp = &FALSE, therefore we can out of the loop
            mov D@CanGoUp &TRUE              ; Mark that we can go up
            mov edx eax                          ; Save potential new UpperLine position
            ; Try to move down one line
            call SearchEndOfLine D$SrcEditor.UpperLine, D@SrcEnd ; CanGoDown = &TRUE when eax <> 0 and eax < D@SrcEnd. In any of those conditions it will exit the loop
            ; eax < D@SrcEnd then D@CanGoDown = &TRUE, Exit loop
            ; eax >= D@SrcEnd then D@CanGoDown = &FALSE. But, here, D@CanGoUp is already &TRUE, therefore, continue the loop
            ; eax = 0 then D@CanGoDown = &FALSE. But, here, D@CanGoUp is already &TRUE, therefore, continue the loop
            If_And eax <> 0, eax > D@SrcEnd  ; In both cases (eax = 0, or eax <= D@SrcStart), CanGoDown = &FALSE, therefore we can continue with our loop
            ;If_And eax <> 0, eax <= D@SrcEnd  ; In both cases (eax = 0, or eax <= D@SrcStart), CanGoDown = &FALSE, therefore we can continue with our loop
                ; Move up one line if conditions are met
                mov D$SrcEditor.UpperLine edx        ; Update UpperLine to previous line
                inc D$SrcEditor.CaretLine            ; Increment CaretLine
            Else
                mov D@CanGoUp &FALSE ; to exit the loop
            End_If

        .End_If

    .Loop_Until D@CanGoUp = &FALSE          ; Continue until we cannot go up anymore

EndP

____________________________________________________________________________________________

ResetCaretOnStripTab:
    pushad

        std
;L0:         lodsb | cmp al LF | jne L0<
        Do
            lodsb
        Loop_Until al = LF

        cld
        add esi 2 | mov ecx 0
L0:     lodsb | inc ecx | cmp al 255 | je L9>
            cmp al tab | jne L0<
                Align_on 8 ecx | jmp L0<
L9:     inc ecx
        mov D$SrcEditor.CaretRow ecx, D$SrcEditor.PhysicalCaretRow ecx
    popad
ret


StripBackSpace:
    mov esi D$SrcEditor.CurrentWritingPos
    If B$esi-1 = tab
        mov B$esi-1 255
        call ResetCaretOnStripTab
    End_If
    mov edi esi | dec edi, D$SrcEditor.CurrentWritingPos, D$SrcEditor.SourceLen, D$SrcEditor.SourceEnd
    mov ecx D$SrcEditor.SourceEnd | sub ecx D$SrcEditor.CurrentWritingPos | add ecx 0100 | rep movsb
ret


BackSpace:
    If_And D$CfgData.BlockAutoDelete = &TRUE, B$OldBlockInside = &TRUE, al <> Tab
        ;.If B$OldBlockInside = &TRUE
         ;   If al <> Tab
        call AutoDeleteBlock | ret
          ;  End_If
        ;.End_If
    End_If
EraseLastChar:
    move D$SrcEditor.CaretRow D$SrcEditor.PhysicalCaretRow | On D$SrcEditor.SourceLen = 0, ret
;    RealCaretRow | On D$SourceLen = 0, ret
    mov eax D$SrcEditor.CurrentWritingPos | On eax = D$SrcEditor.SourceStart, ret
    mov ebx BACK | call DoStoreCharDelete
    call StripBackSpace

    .If D$SrcEditor.RightScroll = 0
        dec D$SrcEditor.CaretRow
    .Else
        If D$SrcEditor.CaretRow = 1
            sub D$SrcEditor.RightScroll RIGHT_FEED
            add D$SrcEditor.CaretRow (RIGHT_FEED-1)
        Else
            dec D$SrcEditor.CaretRow
        End_If
    .End_If

    ..If D$SrcEditor.CaretRow = 0

        mov esi D$SrcEditor.CurrentWritingPos
        If D$SrcEditor.CaretLine = 0
            call UpOneLine SrcEditor.UpperLine, D$SrcEditor.SourceStart
            mov esi D$SrcEditor.UpperLine
        Else
            dec D$SrcEditor.CaretLine
        End_If
        call MoveAndCountColumns esi, D$SrcEditor.SourceStart
;;
        ; here starts going backwards
        std | lodsb                                        ; strip CR
L0:         lodsb | cmp al LF | jne L0<
        cld
        lodsw                                              ; strip CR/LF
L0:     lodsb | inc D$SrcEditor.CaretRow
        cmp al tab | jne L1>
        or D$SrcEditor.CaretRow 00_111 | inc D$SrcEditor.CaretRow | jmp L0<
L1:     cmp al CR | ja L0<
;;

        mov ebx BACK | call DoStoreCharDelete | call StripBackSpace
        call TryToMove D$SrcEditor.SourceStart, D$SrcEditor.SourceEnd

    ..Else_If_And B$KeyStateTable+&VK_SHIFT = &TRUE, B$OldBlockInside = &FALSE
;;
  When called from 'SimulateBlockForBackIndent' / 'IsItBlockIndent' / 'RetrieveBlockIndent'
  don't play: [Shift][Tab] is going on, not [Shift][BackSpace]. The 'OldBlockInside' Flag
  let us know of it:
;;
        ;..If_And B$KeyStateTable+&VK_SHIFT = &TRUE, B$OldBlockInside = &FALSE
            ;.If B$OldBlockInside = &FALSE
        mov eax D$SrcEditor.CaretRow | dec eax | mov ebx D$CfgData.TabSpacesSize | dec ebx | and eax ebx
        If eax <> 0
            call AskForRedrawNow
            mov eax D$SrcEditor.CurrentWritingPos
            On B$eax-1 = ' ', jmp BackSpace
        End_If
            ;.End_If
        ;..End_If
    ..End_If

ret

; Move to the start of the previous line and count columns
Proc MoveAndCountColumns:
    Arguments @Input, @SrcStart
    Local @TempPos
    Uses esi

    ; Move backward to the start of the previous line using optimized search
    ;call SearchStartOfLine D$SrcEditor.CurrentWritingPos, D@SrcStart;$SrcEditor.SourceStart
    call SearchStartOfLine D@Input, D@SrcStart;$SrcEditor.SourceStart
    mov D@TempPos eax                          ; Save the position of the line start
    ..If eax > 0                                ; Ensure a valid position was found
        mov esi eax                            ; Set esi to the start of the line
        add esi 2                              ; Skip past CRLF or LF to start of previous content

        ; Count columns forward
        .Do
            mov al B$esi                        ; Load next character manually
            inc D$SrcEditor.CaretRow            ; Increment column count
            .If al = TAB                        ; Check for tab
;                or D$SrcEditor.CaretRow 00_111  ; Align to next tab stop (add 7 and clear lower 3 bits)
                AlignToNextTab D$SrcEditor.CaretRow  ; Align to next tab stop (add 7 and clear lower 3 bits)
                inc D$SrcEditor.CaretRow         ; Move to next position
            .Else_If al <= CR                    ; Check for control characters (end of line)
                ExitP                            ; Exit if CR or less
            .End_If
            inc esi                              ; Move to next character
        .Loop_Until B$esi = 0                  ; Continue until end of string or buffer
    ..Else
        mov eax D@Input
    ..End_If

EndP

Proc KeyDown:

    mov eax D$SrcEditor.LinesPerPage

    If D$SrcEditor.CaretLine >= eax
        call DownOneLine SrcEditor.UpperLine, D$SrcEditor.SourceEnd, D$SrcEditor.LinesPerPage
    Else
        mov esi D$SrcEditor.CurrentWritingPos
L0:     lodsb | On esi > D$SrcEditor.SourceEnd, ExitP
        cmp al LF | ja L0<
            inc D$SrcEditor.CaretLine
    End_If

EndP

Proc KeyUp:

    If D$SrcEditor.CaretLine = 0
      call UpOneLine SrcEditor.UpperLine, D$SrcEditor.SourceStart
    Else
      dec D$SrcEditor.CaretLine
    End_If

EndP

StartOfLine:
    mov D$SrcEditor.RightScroll 0, eax 1

    mov esi D$SrcEditor.CurrentWritingPos | While B$esi-1 <> LF | dec esi | End_While

    .If B$esi+2 = ':'
        add esi 3 | add eax 3
        If B$esi = ':'
            inc esi | inc eax
        End_If
    .End_If
    While B$esi = ' ' | inc esi | inc eax | End_While

    If D$SrcEditor.CaretRow = 1
        mov D$SrcEditor.CaretRow eax
    Else_If D$SrcEditor.CaretRow = eax
        mov D$SrcEditor.CaretRow 1
    Else
        mov D$SrcEditor.CaretRow eax
    End_If
ret


KeyLeft:
    ;RealCaretRow
    move D$SrcEditor.CaretRow D$SrcEditor.PhysicalCaretRow
SimpleKeyLeft:
    .If D$SrcEditor.RightScroll > 0
        If D$SrcEditor.CaretRow = 1
            sub D$SrcEditor.RightScroll RIGHT_FEED
            add D$SrcEditor.CaretRow (RIGHT_FEED-1)
        Else
            dec D$SrcEditor.CaretRow
        End_If
    .Else_If D$SrcEditor.CaretRow > 1
        dec D$SrcEditor.CaretRow
    .End_If
ret
____________________________________________________________________________________________

; When user selects a Block with the KeyBoard, when he goes Down, and the start point of
; the selection is, say, at row 52, when he stops on a Line with 5 Chars, and hits the
; Left Arrow, he does not mean to wait that the Real Carret Col achieves moving back to
; the end of the 5 Chars Line, but, directely to unselect the 5th Char. For normal use,
; this complicated computation is done both by 'KeyLeft' and by 'PrintCaretAndUnderline',
; but, with Block Selection, there is no call to 'PrintCaretAndUnderline'? So:

; Fixed in 27/09/2023
Proc SetPhysicalCaretRow:

    mov esi D$SrcEditor.UpperLine, ecx 0

    ; search for Caret line (esi)
    .While ecx <> D$SrcEditor.CaretLine
        Do
            lodsb
        Loop_Until al = LF
        inc ecx
    .End_While

    mov ecx 0
    On D$SrcEditor.RightScroll > 0, sub ecx D$SrcEditor.RightScroll

    .While ecx <> D$SrcEditor.CaretRow
        ; search for Caret col (esi too)
        lodsb
        If al <= CR
            inc ecx
            mov D$SrcEditor.PhysicalCaretRow ecx; Caret at end of line
            ExitP
        End_If
        inc ecx
    .End_While

EndP

StartOfWord:  ; KeyLeft
    mov esi D$SrcEditor.CurrentWritingPos
    While B$esi-1 = ' ' | call SimpleKeyLeft | dec esi | End_While
    While B$esi-1 > ' ' | call SimpleKeyLeft | dec esi | End_While
    mov D$SrcEditor.CurrentWritingPos esi
ret



EndOfLine:
    mov esi D$SrcEditor.CurrentWritingPos | mov ecx D$SrcEditor.ColumnsPerLine

L0: While B$esi <> CR
        If D$SrcEditor.CaretRow < ecx
            inc D$SrcEditor.CaretRow
        Else
            inc D$SrcEditor.RightScroll
        End_If
        inc esi
    End_While

    Align_On RIGHT_FEED D$SrcEditor.RightScroll
ret


KeyRight:
    ;RealCaretRow
    move D$SrcEditor.CaretRow D$SrcEditor.PhysicalCaretRow

SimpleKeyRight:
    mov eax D$SrcEditor.ColumnsPerLine

    If D$SrcEditor.CaretRow < eax
        inc D$SrcEditor.CaretRow
    Else
        add D$SrcEditor.RightScroll RIGHT_FEED
        sub D$SrcEditor.CaretRow 7
    End_If

    If B$SrcEditor.CaretEndOfLine = &TRUE
        .If D$SrcEditor.RightScroll > 0
            If D$SrcEditor.CaretRow = 1
                sub D$SrcEditor.RightScroll RIGHT_FEED
            End_If
        .Else
            dec D$SrcEditor.CaretRow
        .End_If
    End_If
ret


EndOfWord:
    mov esi D$SrcEditor.CurrentWritingPos
    While B$esi = ' ' | call SimpleKeyRight | inc esi | End_While
    While B$esi > ' ' | call SimpleKeyRight | inc esi | End_While
    mov D$SrcEditor.CurrentWritingPos esi
ret


Proc KeyInsert:

    ;xor B$CaretColor 00_01101001 | xor B$SrcEditor.Overwrite &TRUE
    xor B$CaretColor 105 | xor B$SrcEditor.Overwrite &TRUE

EndP


StripOneChar:
    inc D$SrcEditor.CurrentWritingPos | mov ebx FORTH | call DoStoreCharDelete
    dec D$SrcEditor.CurrentWritingPos
    mov esi D$SrcEditor.CurrentWritingPos,  edi esi | inc esi | dec D$SrcEditor.SourceLen, D$SrcEditor.SourceEnd
    mov ecx D$SrcEditor.SourceEnd | sub ecx D$SrcEditor.CurrentWritingPos
    add ecx 0100 | rep movsb
ret


KeyDelete:
    .If D$CfgData.BlockAutoDelete = &TRUE
        If D$BlockInside = &TRUE
            call ControlD | ret
        End_If
    .End_If

    move D$SrcEditor.CaretRow D$SrcEditor.PhysicalCaretRow | On D$SrcEditor.SourceLen = 0, ret
    ;RealCaretRow | On D$SourceLen = 0, ret
    mov eax D$SrcEditor.CurrentWritingPos
    If eax < D$SrcEditor.SourceEnd
        call StripOneChar | mov esi D$SrcEditor.CurrentWritingPos
        On B$esi = LF, call StripOneChar
    End_If
ret

; (CaretPos to Source Pos).
; This is to translate screen line / col coordinates in one text pointer:
; input eax = Row; ebx = Line
; output eax = ptr
Proc SearchTxtPtr:
    Arguments @SrcStart, @SrcEnd, @Row, @Line
    Uses esi, ecx, ebx

    ; Initialize registers: esi to UpperLine, ecx to 0 (line counter), edx to SourceEnd
    mov esi D@SrcStart
    If esi = 0
        ExitP
    End_If
    ; Count lines until reaching the target Line (in @Line)
    mov ecx 0
    .Do
        If ecx = D@Line
            jmp L2>
        Else_If B$esi = LF
            ;call SkipSingleLineBlock esi, D@SrcEnd
            inc ecx
        End_If
        inc esi
    .Loop_Until esi >= D@SrcEnd
L2:
   ; Switch to column counting
    mov ebx D@Row                     ; Move Row to ebx
    mov ecx 0                        ; Reset ecx as column counter
    add ebx D$SrcEditor.RightScroll  ; Adjust ebx with RightScroll offset

    ; Count columns until reaching the target column or end of line/source
    .Do
        ; Exit if we've reached the end of the source
        On esi >= D@SrcEnd, jmp L9>
        ; Check if current byte is a line feed (LF)
        .If B$esi = LF
            ; End of line reached, adjust CaretRow and exit
            jmp L8>
        .Else
            ; Increment column counter
            inc ecx
            inc esi
            On ecx >= ebx, jmp L9>            ; Compare current column with target column
        .End_If
    .Loop_Until esi >= D@SrcEnd

L8: ; Adjust CaretRow if end of line is reached before target column
    sub ebx ecx                       ; Calculate remaining columns
    sub D$SrcEditor.CaretRow ebx      ; Adjust CaretRow backward
    inc D$SrcEditor.CaretRow          ; Correct for zero-based counting

L9: ; Final adjustments and return
    dec esi                           ; Move pointer back one position
    mov eax esi                       ; Return pointer in eax

    ; Ensure CaretRow is at least 1 and reset RightScroll if necessary
    If D$SrcEditor.CaretRow <s 1
        mov D$SrcEditor.CaretRow 1
        mov D$SrcEditor.RightScroll 0
    End_If

EndP

____________________________________________________________________________________________

; In fact, sets the Caret and the Current Writing Position at the next Char after
; the Parameter.

Proc SetCaret:
    Argument @pSrcEditor, @Location
    Uses esi

    mov esi D$SrcEditor.UpperLine
    mov D$SrcEditor.CaretRow 1
    mov D$SrcEditor.CaretLine 0

    ; Very rude and durty hak: There is a problem when the Search Box is running and the
    ; user Click on a TITLE Tab... (temporary security >> To do analyze step by step what
    ; is going on when crossing these two...).
    mov eax D@Location
    If eax < D$SrcEditor.SourceStart
        move D@Location D$SrcEditor.SourceStart
    Else_If eax > D$SrcEditor.SourceEnd
        move D@Location D$SrcEditor.SourceEnd
    End_If

    While esi < D@Location
        If B$esi = LF
            mov D$SrcEditor.CaretRow 1 | inc D$SrcEditor.CaretLine
        Else
            inc D$SrcEditor.CaretRow
        End_If
        inc esi
    End_While
    inc D$SrcEditor.CaretRow | mov D$SrcEditor.CurrentWritingPos esi

EndP


[UserClickAfterEnd: ?]


;;
    Simulates a left mouse button click in the source editor by updating the caret position.
    Resets selection flags and calculates the text position based on mouse coordinates, then
    adjusts the caret and confines the cursor to the editor window.

    Arguments:
        None (relies on global MousePosX, MousePosY, and SrcEditor structure).

    Returns:
        Nothing (modifies SrcEditor state via UpdateCaretAndClip).

    See also: DoubleClick
;;

Proc LeftButtonSimulation:

    ; Reset block and click flags
    mov D$BlockInside &FALSE, B$UserClickAfterEnd &FALSE
    ; Calculate text coordinates from mouse position
    call MouseTextPos D$MousePosX, D$MousePosY, D$SrcEditor.FontWidth, D$SrcEditor.FontHeight, SrcEditor.CaretLine
    mov D$SrcEditor.PhysicalCaretRow eax
    mov D$SrcEditor.CaretRow eax  ; Set physical and logical caret rows
    ; Update caret position and confine cursor
    call UpdateCaretAndClip eax, D$SrcEditor.CaretLine

EndP

;;
    Handles a left mouse button click in the source editor or breakpoint margin.
    Updates the caret position for editor clicks or toggles breakpoints for margin clicks.

    Arguments:
        Adressee(in) - Handle of the window where the click occurred (EditWindowHandle or BpWindowHandle).

    Returns:
        Nothing (modifies SrcEditor state or breakpoint tables).

;;

Proc LeftButton:
    Arguments @Adressee

    mov D$BlockInside &FALSE        ; Reset block selection flag
    mov B$UserClickAfterEnd &FALSE  ; Reset click-after-end flag
    mov B$ClickOnMargin &FALSE      ; Reset margin click flag

    mov eax D@Adressee              ; Get window handle
    .If eax = D$SrcEditor.EditWindowHandle  ; Click in editor window
        ; Calculate text coordinates
        call MouseTextPos D$MousePosX, D$MousePosY, D$SrcEditor.FontWidth, D$SrcEditor.FontHeight, SrcEditor.CaretLine
        mov D$SrcEditor.CaretRow eax            ; Set logical caret row
        mov D$SrcEditor.PhysicalCaretRow eax    ; Set physical caret row
        ; Update caret and confine cursor
        call UpdateCaretAndClip eax, D$SrcEditor.CaretLine
    .Else_If eax = D$SrcEditor.BpWindowHandle   ; Click in breakpoint margin
        mov B$ClickOnMargin &TRUE               ; Mark click as in margin
        ; Calculate text coordinates
        call MouseTextPos D$MousePosX, D$MousePosY, D$SrcEditor.FontWidth, D$SrcEditor.FontHeight, SrcEditor.CaretLine
        mov D$SrcEditor.CaretRow 1              ; Fixed row 1 for margin
        ;mov D$SrcEditor.PhysicalCaretRow 1 ; perhaps
        On D$BreakPointsTables = 0, call InitBreakPointsTables              ; Initialize breakpoint table if empty
        call IsBreakPointHere D$SrcEditor.CaretRow, D$SrcEditor.CaretLine   ; Check for existing breakpoint
        mov B$UserClickAfterEnd &TRUE           ; Mark click as processed
    .End_If

EndP

;;

    Updates the caret position in the source editor and confines the cursor to the editor window.
    Searches for the text position based on the caret row, prepares for block selection, and
    restricts cursor movement to the editor's client area.

    Arguments:
        None (relies on global SrcEditor structure and eax from previous MouseTextPos call).

    Returns:
        Nothing (modifies SrcEditor state and cursor confinement directly).

    See also: FromCaretPosToScreen
;;

Proc UpdateCaretAndClip:
    Arguments @Row, @Line
    Structure @RECT 16, @RECT.leftDis 0, @RECT.topDis 4, @RECT.rightDis 8, @RECT.bottomDis 12
    Uses ecx, edx

    call SearchTxtPtr D$SrcEditor.UpperLine, D$SrcEditor.SourceEnd, D@Row, D@Line
    mov D$ShiftDown eax  ; Ready for Block Selection

    If eax < D$SrcEditor.SourceEnd
        mov D$SrcEditor.CurrentWritingPos eax
    Else
        mov B$UserClickAfterEnd &TRUE
        call SetCaret SrcEditor, D$SrcEditor.SourceEnd
    End_If

    call 'RosMem.ZeroMemory' D@RECT, Size_Of_RECT
    call 'USER32.GetClientRect' D$SrcEditor.EditWindowHandle, D@RECT
    lea eax D@RECT.leftDis
    call 'USER32.ClientToScreen' D$SrcEditor.EditWindowHandle, eax
    lea eax D@RECT.rightDis
    call 'USER32.ClientToScreen' D$SrcEditor.EditWindowHandle, eax
    mov eax D$SrcEditor.FontWidth | sub D@RECT.leftDis eax
    call 'USER32.ClipCursor' D@RECT

EndP


[StartBlockCol: ?  StartBlockLine: ?  EndBlockCol: ?  EndBlockLine: ?
 BlockInside: ?  BlockRedraw: ?    ShiftBlockInside: ?]

[MovingBlock: ?    BlockMoveDelay: ?    BlockMoveTicks: ?]

[PreviousMouseLine: ?    PreviousMouseCol: ?    FirstBlockDraw: ?]

Proc SetBlock:
    Local @pLine, @Row, @PrevUpperLine

    mov D@pLine 0
    mov D@Row 0
    mov D@PrevUpperLine 0
    ; Slow down the Block moving up or down (by mouse action). Speed increases while moving:
    ..If B$MovingBlock = &TRUE
        .If D$BlockMoveTicks = 0
            call 'KERNEL32.GetTickCount'
            add eax D$BlockMoveDelay | mov D$BlockMoveTicks eax
        .Else
            Do
                call 'KERNEL32.GetTickCount'
            Loop_Until eax > D$BlockMoveTicks
            add eax D$BlockMoveDelay | mov D$BlockMoveTicks eax
            dec D$BlockMoveDelay; | jnz L0>
            If D$BlockMoveDelay <s= 0
                mov D$BlockMoveDelay 1
            End_If
        .End_If
    ..Else
        mov D$BlockMoveTicks 0, D$BlockMoveDelay 60
    ..End_If

    ; Set the new Block:
;L0:
    If D$BlockInside = &TRUE
        move D$SrcEditor.PhysicalCaretRow D$SrcEditor.CaretRow
        mov B$SrcEditor.CaretEndOfLine &FALSE
    Else
      ; D$ShiftDown is now set in 'LeftButton' (from WM_LBUTTONDOWN Case).
        mov eax D$SrcEditor.CurrentWritingPos
        mov D$BlockStartTextPtr eax, D$BlockEndTextPtr eax
        ;call SimpleMouseTextPos D$MousePosX, D$MousePosY, D$FontWidth, D$FontHeight
        call MouseTextPos D$MousePosX, D$MousePosY, D$SrcEditor.FontWidth, D$SrcEditor.FontHeight, SrcEditor.CaretLine
        mov D$SrcEditor.CaretRow eax
        mov D$PreviousMouseCol eax
        mov D$ShiftBlockCol eax
        mov eax D$SrcEditor.CaretLine
        mov D$PreviousMouseLine eax
        mov D$ShiftBlockLine eax
        mov B$FirstBlockDraw &TRUE, B$BlockRedraw &TRUE, D$BlockInside &TRUE; | ret
        ExitP
    End_If

    ; Do not run for nop with an empty Block:
    lea eax D@pLine
    ;call SimpleMouseTextPos D$MousePosX, D$MousePosY, D$FontWidth, D$FontHeight
    call MouseTextPos D$MousePosX, D$MousePosY, D$SrcEditor.FontWidth, D$SrcEditor.FontHeight, eax
    ;call SearchTxtPtr D$SrcEditor.UpperLine, D$SrcEditor.SourceEnd, eax, ebx
    call SearchTxtPtr D$SrcEditor.UpperLine, D$SrcEditor.SourceEnd, eax, D@pLine
    If eax = D$ShiftDown
        mov D$BlockInside &FALSE
        ExitP
    End_If

    mov D@pLine 0
    lea eax D@pLine
    ;call SimpleMouseTextPos D$MousePosX, D$MousePosY, D$FontWidth, D$FontHeight
    call MouseTextPos D$MousePosX, D$MousePosY, D$SrcEditor.FontWidth, D$SrcEditor.FontHeight, eax
    mov ebx D@pLine
    mov D$SrcEditor.PhysicalCaretRow eax
    mov D$SrcEditor.CaretRow eax
    mov D@Row eax

    ; Vertical Scrolling, if needed:
    ;push eax, ebx
    ..If ebx = 0
        mov eax D$SrcEditor.UpperLine | mov D@PrevUpperLine eax
        ;push D$SrcEditor.UpperLine
        call SearchStartOfLine D$SrcEditor.UpperLine, D$SrcEditor.SourceStart
        .If eax = 0 ; couldn´ find
            mov eax D$SrcEditor.UpperLine
        .End_If
        ;mov eax D@PrevUpperLine
        On eax < D@PrevUpperLine, mov B$MovingBlock &TRUE

;        call UpOneLine SrcEditor.UpperLine, D$SrcEditor.SourceStart
        ;pop eax
;        mov eax D@PrevUpperLine
;        On D$SrcEditor.UpperLine < eax, mov B$MovingBlock &TRUE
    ..Else_If ebx >= D$SrcEditor.LinesPerPage
        mov eax D$SrcEditor.UpperLine | mov D@PrevUpperLine eax
        ;push D$SrcEditor.UpperLine
        call DownOneLine SrcEditor.UpperLine, D$SrcEditor.SourceEnd, D$SrcEditor.LinesPerPage
        ;pop eax
        mov eax D@PrevUpperLine
        On D$SrcEditor.UpperLine > eax, mov B$MovingBlock &TRUE
    ..Else
        mov B$MovingBlock &FALSE
    ..End_If
    ;pop ebx, eax

    ; Don't redraw for moves after End-of-Line (lazy reuse of SearchTxtPtr to ajust Row):
    ;push ebx
    ;call SearchTxtPtr D$SrcEditor.UpperLine, D$SrcEditor.SourceEnd, eax, ebx
    ;call SearchTxtPtr D$SrcEditor.UpperLine, D$SrcEditor.SourceEnd, eax, D@pLine
    call SearchTxtPtr D$SrcEditor.UpperLine, D$SrcEditor.SourceEnd, D@Row, D@pLine
    ;pop ebx
    mov eax D$SrcEditor.CaretRow
    mov ebx D@pLine
    ; Compute and Redraw only if different:
    If B$FirstBlockDraw = &TRUE
        mov B$FirstBlockDraw &FALSE | jmp L1>
    Else_If B$MovingBlock = &TRUE
        jmp L1>
    Else_If eax <> D$PreviousMouseCol
        jmp L1>
    Else_If ebx <> D$PreviousMouseLine
L1:     mov D$PreviousMouseLine ebx
        mov D$PreviousMouseCol eax
        mov D$SrcEditor.CaretRow eax
        mov D$SrcEditor.CaretLine ebx
        call SetShiftBlock | mov B$ShiftBlockInside &FALSE
        mov B$BlockRedraw &TRUE
    Else
        mov B$BlockRedraw &FALSE
    End_If
;ret
EndP
____________________________________________________________________________________________

; "On B$ebx = CR, dec D$BlockEndTextPtr" is because when a block-end-pointer points
; to an empty line, it is right upon the CR of next line. I spent much time to understand
; that, but it is normal. If it was a simple Caret, this would really be the good place.

Proc LeftButtonUp:

    call 'USER32.IsMenu' D$FloatHandle
    On eax = &TRUE, call 'USER32.DestroyMenu' D$FloatHandle

    call 'USER32.ClipCursor' &NULL
    .If D$BlockInside <> &FALSE
;    On D$BlockInside = &FALSE, ExitP
        If B$UserClickAfterEnd = &TRUE
            mov D$BlockInside &FALSE
        Else
            mov B$MovingBlock &FALSE
        End_If
    .End_If

EndP
____________________________________________________________________________________________

; Block action routines:

[hBlock: ?]
[ClipBoardPTR: ?]
[ClipBoardLen: ?]

Proc ControlC:
    Arguments @hWndNewOwner, @TxtBlockStart, @TxtBlockEnd, @IsBlockInside
    Local @hMem, @TxtBlockSize
    Uses ecx, edx, edi

    On D@IsBlockInside = &FALSE, ExitP
    call 'USER32.OpenClipboard' D@hWndNewOwner
    On eax = 0, ExitP
    call 'USER32.EmptyClipboard'
    .If eax <> 0
        mov ecx D@TxtBlockEnd | sub ecx D@TxtBlockStart | inc ecx | mov D@TxtBlockSize ecx
        inc ecx
        call 'KERNEL32.GlobalAlloc' &GMEM_DDESHARE, ecx
        If eax <> 0
            mov D@hMem eax
            call 'KERNEL32.GlobalLock' eax
            mov edi eax
            call 'RosMem.FastMemcpy' edi, D@TxtBlockStart, D@TxtBlockSize
            add edi D@TxtBlockSize | mov B$edi 0
            call 'KERNEL32.GlobalUnlock' D@hMem
            call 'USER32.SetClipboardData' &CF_TEXT, D@hMem
        End_If
    .End_If
    call 'USER32.CloseClipboard'

EndP

Proc ControlY:

    call KillDebugger D$DebugDialogHandle
    On eax = &IDNO, ExitP;jmp L9>>
;;
    If D$DebugDialogHandle <> 0
        call KillDebugger D$DebugDialogHandle | On eax = &IDNO, jmp L9>>
    End_If
;;
    mov esi D$SrcEditor.CurrentWritingPos
    While esi > D$SrcEditor.SourceStart
        dec esi | cmp B$esi CR | je L1>
    End_While

L1: mov D$BlockStartTextPtr esi
    While esi < D$SrcEditor.SourceEnd
        inc esi | cmp B$esi CR | je L1>
    End_While

L1: dec esi | mov D$BlockEndTextPtr esi
    If esi > D$BlockStartTextPtr
        push D$SrcEditor.CaretRow
            mov D$BlockInside &TRUE | call ControlD | call KeyDown
        pop D$SrcEditor.CaretRow
    End_If
;ret
EndP

ControlD:
    cmp D$BlockInside &FALSE | je L9>>
    jmp L0>

ControlX:
    cmp D$BlockInside &FALSE | je L9>>
    call ControlC D$hwnd, D$BlockStartTextPtr, D$BlockEndTextPtr, D$BlockInside

L0:
    call KillDebugger D$DebugDialogHandle
    On eax = &IDNO, jmp L9>>
;;
    If D$DebugDialogHandle <> 0
        call KillDebugger D$DebugDialogHandle | On eax = &IDNO, jmp L9>>
    End_If
;;
    call WriteUndoBlockFileFromBlock | call StoreUserActionOfBlockDeletion

    mov eax D$SrcEditor.CaretRow, ebx D$SrcEditor.CaretLine
    call SearchTxtPtr D$SrcEditor.UpperLine, D$SrcEditor.SourceEnd, eax, ebx
    ...If eax <> D$BlockStartTextPtr
        std                                         ; reset cursor at "BlockStartText":
        mov esi D$BlockEndTextPtr
        .While esi <> D$BlockStartTextPtr
            lodsb
            ; do not DEC Caret Line if block bigger than screen "upward drawn" by user
            .If_And al = LF, esi < D$LastCharPosOnScreen
                dec D$SrcEditor.CaretLine
                If D$SrcEditor.CaretLine <s 0
                    mov D$SrcEditor.CaretLine 0
                End_If
            .End_If
        .End_While

;L2:
        mov D$SrcEditor.CaretRow 1 | dec esi              ; search for Col:

;L3:
        lodsb
        .While al <> LF
            ;lodsb | cmp al LF | je L4>              ; count how many chars between start of block
                ;cmp esi D$CodeSource | jbe L4>      ; and left edge
            If esi <= D$SrcEditor.SourceStart
                add D$SrcEditor.CaretRow 2 | jmp L4>
            End_If
            inc D$SrcEditor.CaretRow
                ;jmp L3<
            lodsb
        .End_While
L4:
        .If esi < D$SrcEditor.Upperline                   ; rePos screen if block greater than screen:
            mov eax D$SrcEditor.UpperLine
            If eax > D$SrcEditor.SourceStart
                add esi 2
                mov D$SrcEditor.Upperline esi
                mov D$SrcEditor.CaretLine 0
            Else
                inc D$SrcEditor.CaretRow
            End_If
        .End_If
        move D$SrcEditor.PhysicalCaretRow D$SrcEditor.CaretRow
        cld
        move D$SrcEditor.CurrentWritingPos D$BlockStartTextPtr

    ...End_If

    call UndoControlV
L9:
ret

; strip text:
Proc UndoControlV:

    mov edi D$BlockStartTextPtr, esi D$BlockEndTextPtr | inc esi

    mov eax esi | sub eax edi                   ; eax = Block-to-strip-out length
    push eax
        mov ecx D$SrcEditor.SourceEnd | add ecx 100 | sub ecx esi | rep movsb
    pop eax
    sub D$SrcEditor.SourceEnd eax | sub D$SrcEditor.SourceLen eax; | jnc L0>

    If D$SrcEditor.SourceLen <s 0
        mov D$SrcEditor.SourceLen 0
    End_If
  ; Should be no use. just to be absolutely sure no wrong CR/LF after End Of Source:
;L0:
    mov edi D$SrcEditor.SourceEnd | mov eax 0A0D0A0D, ecx 100 | rep stosd
    call TryToMove D$SrcEditor.SourceStart, D$SrcEditor.SourceEnd  ; ensure screen Pos in all cases.

    mov D$BlockInside &FALSE

;;
  This rebuild should be no use (???), and switches to the Next TITLE, in case of
  Block Deletions, probably, because the 'BlockEndTextPtr', of the deleted Chunk
  is at a virtual Pos in the next Tab (???) before the Redraw of the Caret (???).
  
  In case this Comment-Out, would produce some un-wished side-effect, restore it,
  and try to redefine the Caret Pos (line and Row), at the 'BlockStartTextPtr',
  immidiately after the Block Deletion, above, in 'ControlX'. It is already "done",
  but seems to be ineffective... :( :(( :(((
;;
;L9: ;call RestoreRealSource | call SetPartialEditionFromPos
;ret
EndP


Proc MyOpenClipBoard2:
    Arguments @pTxtOutput, @pTxtSize
    Local @hMem, @ClipTxtData
    Uses ecx, edx

    mov D@hMem 0
    call 'USER32.IsClipboardFormatAvailable' &CF_TEXT
    ...If eax <> 0
        call 'USER32.OpenClipboard' D$hwnd
        ..If eax <> 0
            call 'USER32.GetClipboardData' &CF_TEXT
            .If eax <> 0
                mov D@hMem eax
                call 'KERNEL32.GlobalLock' eax  ; > eax = pointer
                mov ecx D@pTxtOutput | mov D$ecx eax
                mov D@ClipTxtData eax
                call 'FastCRT.StrLen' eax
                mov ecx D@pTxtSize | mov D$ecx eax
                call TextBlockCleaner D@ClipTxtData, eax
            .Else
                call 'USER32.CloseClipboard'
                mov D@hMem 0
            .End_If
        ..End_If
    ...End_If
    mov eax D@hMem

EndP


Proc MyCloseClipBoard:
    Arguments @hClip
    Uses ecx, edx

    call 'KERNEL32.GlobalUnlock' D@hClip
    call 'USER32.CloseClipboard'

EndP


[TooLongClipBoard: "
  ClipBord size too big. The limit is 1,000,000 octets.
  Do this in several operations. After each paste, Compile,
  close RosAsm and re-run.", 0

NotEnoughMemLeft: "
  Not enough Memory left for pasting this CliBoard.
  Compile, if you want to save your work, Close
  RosAsm and re-run", 0

CloseToMemoryEnd: "
  After pasting this ClibBoard, Compile, to save your work,
  Close RosAsm and re-run, to enable more Memory", 0]

ControlV:
    call MyOpenClipBoard2 ClipBoardPtr, ClipBoardLen; | On D$ClipBoardLen = 0, jmp L7>>
    On eax = 0, jmp L7>>
    mov D$hBlock eax

    call KillDebugger D$DebugDialogHandle
    On eax = &IDNO, jmp L9>>
;;
    If D$DebugDialogHandle <> 0
        call KillDebugger D$DebugDialogHandle | On eax = &IDNO, jmp L9>>
    End_If
;;
    call ReMapSourceMemoryIfNeeded D$ClipBoardLen | On eax = &IDNO, jmp L7>>

    If D$CfgData.BlockAutoDelete = &TRUE
        On D$BlockInside = &TRUE, call ControlD
    End_If

    call DoStoreBlockPaste

  ; Make room inside our text:
    mov esi D$SrcEditor.SourceEnd | add esi 400
    mov edi esi | add edi D$ClipBoardLen
    mov ecx esi | sub ecx D$SrcEditor.CurrentWritingPos | inc ecx
    std | rep movsb | cld | inc esi

  ; Write from clipboard:
    mov edi esi, esi D$ClipBoardPtr, ecx D$ClipBoardLen
    pushad | rep movsb | popad

  ; Search for the new Caret Position:
    mov esi edi, ebx D$SrcEditor.CaretLine
L0: lodsb | inc D$SrcEditor.CaretRow | cmp al CR | jne L1>
        inc ebx | mov D$SrcEditor.CaretRow 1 | lodsb | dec ecx | jz L0>
L1: loop L0<

L0: cmp ebx D$SrcEditor.LinesPerPage | jna L6>
        mov esi D$SrcEditor.UpperLine | mov ecx ebx | sub ecx D$SrcEditor.CaretLine
L1:     lodsb | cmp al LF | ja L1<
            mov D$SrcEditor.UpperLine esi | dec ebx | jmp L0<

L6: mov D$SrcEditor.CaretLine ebx

    mov eax D$ClipBoardLen
    add D$SrcEditor.SourceLen eax | add D$SrcEditor.SourceEnd eax | add D$SrcEditor.CurrentWritingPos eax
L7: call 'KERNEL32.GlobalUnlock' D$hBlock
L8: call 'USER32.CloseClipboard'
L9: ret
____________________________________________________________________________________________

[ExtendMemoryString: "This operation requires more Memory than actually reserved:

Extend ?...", 0]

[UserPeStartEqualCodeSource: ?]

Proc ReMapSourceMemoryIfNeeded:
    Argument @Added
    [@TempoPointer: ?]

    shl D@Added 1
    ; (to care about Tabs-partial-editions !!!)

    mov eax D$SrcEditor.SourceStart, ebx D$UserPeStart
    and eax 0_FFFF_FFF0 | and ebx 0_FFFF_FFF0

    If eax = ebx
        mov B$UserPeStartEqualCodeSource &TRUE
    Else
        mov B$UserPeStartEqualCodeSource &FALSE
    End_If

    add eax D$SrcEditor.SourceLen | add eax D@Added | add eax 400

    ...If eax >= D$EndOfSourceMemory
        call 'USER32.MessageBoxA' D$hwnd, ExtendMemoryString, Argh, &MB_YESNO
        .If eax = &IDYES
                call RestoreRealSource

              ; New User PE Memory size:
                mov ecx D$EndOfSourceMemory | sub ecx D$UserPeStart
                add ecx D@Added | shl ecx 1 | add ecx 0100_000

                push ecx
                  ; Allocate to 'TempoPointer':
                    call 'RosMem.VMemAlloc' @TempoPointer, ecx

                  ; Copy it all:
                    mov esi D$UserPeStart, edi D@TempoPointer

                    If B$UserPeStartEqualCodeSource = &TRUE
                        mov D$edi CRLF2, D$edi+4 CRLF2 | add edi 4 | add D@TempoPointer 4
                    End_If

                    mov ecx D$EndOfSourceMemory | sub ecx D$UserPeStart
                    shr ecx 2 | rep movsd
                pop ecx
                add ecx D@TempoPointer | mov D$EndOfSourceMemory ecx

              ; New 'CodeSource', 'SourceEnd', 'CurrentWritingPos', 'UpperLine':
                mov eax D@TempoPointer | sub eax D$UserPeStart
                add D$SrcEditor.SourceStart eax
                add D$SrcEditor.CurrentWritingPos eax
                add D$SrcEditor.UpperLine eax
                add D$SrcEditor.SourceEnd eax

                push D$SrcEditor.CurrentWritingPos, D$SrcEditor.UpperLine, D$SrcEditor.CaretLine, D$SrcEditor.CaretRow

                  ; Release old Memory:
                    Exchange D$UserPeStart D@TempoPointer
                    call 'RosMem.VMemFree' D@TempoPointer | mov D@TempoPointer 0

                  ; SourceLen may be = 0, when pasting after a [File]/[New]:
                    On D$SrcEditor.Sourcelen > 0, call StartEdition

                    mov eax &IDOK

                pop D$SrcEditor.CaretRow, D$SrcEditor.CaretLine, D$SrcEditor.UpperLine, D$SrcEditor.CurrentWritingPos

                call SetPartialEditionFromPos

                mov eax &IDYES
        .End_If

          ; eax = &IDNO if not &IDYES

    ...Else
        mov eax &IDOK
    ...End_If
EndP
____________________________________________________________________________________________

; [F8] Separator Line

Proc DrawOneLine:

    ;RealCaretRow
    move D$SrcEditor.CaretRow D$SrcEditor.PhysicalCaretRow

    mov esi D$SrcEditor.SourceEnd | add esi 400 | mov edi esi      ; 400 is security 13/10/...
    mov ecx esi, ebx DRAWLINELEN | sub ecx D$SrcEditor.CurrentWritingPos | inc ecx

    add edi ebx
        std
          rep movsb
          mov al '_', ecx ebx | rep stosb
        cld

    add D$SrcEditor.SourceLen ebx | add D$SrcEditor.CurrentWritingPos ebx | add D$SrcEditor.SourceEnd ebx

    mov D$InsertedChar '_'

    call DoStoreInsert ebx, D$InsertedChar | call CarriageReturn

EndP
____________________________________________________________________________________________

Proc ControlA:

    If D$CfgData.WithControlA = &TRUE
        move D$BlockStartTextPtr D$SrcEditor.SourceStart
        move D$BlockEndTextPtr D$SrcEditor.SourceEnd
      ; SourceEnd is the Byte _after_ // BlockEndTextPtr is the last Byte:
        dec D$BlockEndTextPtr
        mov D$BlockInside &TRUE
    End_If
;ret
EndP
____________________________________________________________________________________________

Proc AskForRedraw:
    Uses ecx, edx

    mov B$CaretOnlyRedraw &FALSE
    call 'USER32.RedrawWindow' D$SrcEditor.BpWindowHandle, 0, 0, &RDW_INVALIDATE+&RDW_INTERNALPAINT
    call 'USER32.RedrawWindow' D$SrcEditor.EditWindowHandle, 0, 0, &RDW_INVALIDATE+&RDW_INTERNALPAINT
EndP

____________________________________________________________________________________________

Proc AskForRedrawNow:
    Uses ecx, edx

    mov B$CaretOnlyRedraw &FALSE
    call 'USER32.RedrawWindow' D$SrcEditor.BpWindowHandle, 0, 0, &RDW_INVALIDATE+&RDW_INTERNALPAINT+&RDW_UPDATENOW
    call 'USER32.RedrawWindow' D$SrcEditor.EditWindowHandle, 0, 0,&RDW_INVALIDATE+&RDW_INTERNALPAINT+&RDW_UPDATENOW

EndP

____________________________________________________________________________________________
____________________________________________________________________________________________

;                               Source Edition Routines.
____________________________________________________________________________________________

; The Source Editor does not use any concept of Line / Row for defining the actual
; editing Position. For Status Bar, we need them, and for ScrollBar, the Line too.

[StatusLine: 0   StatusCol: 0   TotalNumberOfLines: 0]

[TestCodeSource: ?]

[SCROLLINFO.cbSizeDis 0
 SCROLLINFO.fMaskDis 4
 SCROLLINFO.nMinDis 8
 SCROLLINFO.nMaxDis 12
 SCROLLINFO.nPageDis 16
 SCROLLINFO.nPosDis 20
 SCROLLINFO.nTrackPosDis 24]

[Size_Of_SCROLLINFO 28]

Proc PrintTextPos:
    Structure @VScroll 28, @VScroll.cbSizeDis 0, @VScroll.fMaskDis 4, @VScroll.nMinDis 8, @VScroll.nMaxDis 12,
                           @VScroll.nPageDis 16, @VScroll.nPosDis 20, @VScroll.nTrackPosDis 24
    Uses ecx, edx, edi, ebx

    call 'RosMem.FastZeroMem' D@VScroll, Size_Of_SCROLLINFO

    mov edi D$SrcEditor.SourceStart
    mov D$StatusLine 0
    mov D$StatusCol 0

    mov ebx D$SrcEditor.UpperLine
    If_Or ebx < D$SrcEditor.SourceStart, ebx > D$SrcEditor.SourceEnd
        move D$SrcEditor.UpperLine D$SrcEditor.SourceStart
        move D$SrcEditor.CurrentWritingPos D$SrcEditor.SourceStart
        mov D$SrcEditor.CaretRow 1
        mov D$SrcEditor.CaretLine 0
        mov D$SrcEditor.PhysicalCaretRow 1
    End_If

    Do
        inc D$StatusLine
        call SearchEndOfLine edi, D$SrcEditor.SourceEnd
        On eax = 0, mov eax D$SrcEditor.SourceEnd
        mov edi eax
        add edi 2 ; skip CRLF
    Loop_Until edi => D$SrcEditor.UpperLine

    move D$TotalNumberOfLines D$StatusLine
    mov eax D$SrcEditor.CaretLine | add D$StatusLine eax

    Do
        inc D$TotalNumberOfLines
        call SearchEndOfLine edi, D$SrcEditor.SourceEnd
        On eax = 0, mov eax D$SrcEditor.SourceEnd
        mov edi eax
        add edi 2 ; skip CRLF
    Loop_Until edi => D$SrcEditor.SourceEnd

    mov eax D$TotalNumberOfLines | dec eax

    mov D@VScroll.cbSizeDis Size_Of_SCROLLINFO
    mov D@VScroll.fMaskDis &SIF_ALL__&SIF_DISABLENOSCROLL
    mov D@VScroll.nMinDis 1
    mov D@VScroll.nMaxDis eax
    mov eax D$SrcEditor.LinesPerPage | mov D@VScroll.nPageDis eax
    mov eax D$statusLine | sub eax D$SrcEditor.CaretLine | inc eax
    mov D@VScroll.nPosDis eax

    ;RedrawScrollBar:
    If D$CfgData.ScrollBarWanted = &TRUE
        call 'USER32.SetScrollInfo' D$SrcEditor.ScrollWindowHandle, &SB_VERT, D@VScroll, &TRUE
    End_If

EndP

Proc RePosFromScroll:    ; called with eax = Line Number Wanted by user Bar Scrolling.
    Arguments @TrackPos
    Local @EndSrc
    Uses edi, edx, eax

    mov edi D$SrcEditor.SourceStart
    mov edx D$SrcEditor.SourceLen
    mov D@EndSrc edi | add D@EndSrc edx
    mov D$StatusLine 0
    mov D$StatusCol 0

    mov edx D@TrackPos
    .If edx <> 1
        Do
            call SearchEndOfLine edi, D@EndSrc
            If eax = 0
                mov edi D@EndSrc
                jmp L1>
            End_If
            add eax 2
            mov edi eax
            dec edx
        Loop_Until edx <= 1

L1:
    .End_If
    mov D$SrcEditor.UpperLine edi

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

[LineToWheelScroll: D$ 1] ; Default to 1 Line per Message. 'SM_MOUSEWHEELPRESENT' may
; return FALSE even if a Wheel Mouse *is* present.

Proc GetWheelInfo:
    Uses ecx, edx

    call 'USER32.GetSystemMetrics' &SM_MOUSEWHEELPRESENT
    .If eax = &TRUE
        call 'USER32.SystemParametersInfoA' &SPI_GETWHEELSCROLLLINES, 0, LineToWheelScroll, 0
        If D$LineToWheelScroll = 0
            mov D$LineToWheelScroll 3
        Else_If D$LineToWheelScroll > 30
            mov D$LineToWheelScroll 3
        End_If
    .End_If

EndP
____________________________________________________________________________________________

Proc WheelMsg:
    Arguments @WheelDelta
    Uses ecx, eax

    mov ecx D$LineToWheelScroll | on ecx = 0, ExitP
    mov eax D@WheelDelta
    ..If ax >s 0
        mov eax D$SrcEditor.SourceStart
        .If eax <> D$SrcEditor.UpperLine
            Do
                call UpOneLine SrcEditor.UpperLine, D$SrcEditor.SourceStart
                mov eax D$SrcEditor.SourceStart
                If eax = D$SrcEditor.UpperLine
                    call AskForRedraw
                    ExitP
                End_If
                dec ecx
            Loop_Until ecx = 0
        .End_If
    ..Else
        mov eax D$SrcEditor.SourceEnd
        .If eax <> D$SrcEditor.UpperLine
            Do
                call DownOneLine SrcEditor.UpperLine, D$SrcEditor.SourceEnd, D$SrcEditor.LinesPerPage
                dec ecx
            Loop_Until ecx = 0
        .End_If
    ..End_if
    call AskForRedraw

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

; Positioning Edition at 'MainWindowProc' or at 'Main' or at Top:

Proc StartEdition:

    call GetEditWindowClientRectangle D$SrcEditor.EditWindowHandle, SrcEditor.ColumnsPerLine, SrcEditor.LinesPerPage
    ;call ScanSourceForBadChars
   ; mov edx Tag_CallBackName, ebx D$Tag_CallBackNameLen

    ;call InternSearch
    ;call InternSearch edx, ebx, D$SrcEditor.SourceStart, D$SrcEditor.SourceLen
    call InternSearch Tag_CallBackName, D$Tag_CallBackNameLen, D$SrcEditor.SourceStart, D$SrcEditor.SourceLen

    If D$BlockInside <> &TRUE
        ;mov edx EntryPointLabel, ebx 0, eax edx
        ;While B$eax <> 0 | inc ebx | inc eax | End_While
        call 'FastCRT.StrLen' EntryPointLabel
        ;call InternSearch edx, ebx, D$SrcEditor.SourceStart, D$SrcEditor.SourceLen
        call InternSearch EntryPointLabel, eax, D$SrcEditor.SourceStart, D$SrcEditor.SourceLen
    End_If

    mov B$OnReplaceAll &FALSE
    mov D$BlockInside &FALSE
    mov B$DownSearch &TRUE
    mov B$ReadyToRun &FALSE
    call StorePosInBackTable D$SrcEditor.UpperLine

    mov D$TitleTable 0, D$PreviousPartialSourceLen 0

    call ReplaceParagraphByDollar D$SrcEditor.SourceStart, D$SrcEditor.SourceEnd

EndP

Proc GetEditWindowClientRectangle:
    Arguments @hEdit, @pColNumber, @pLineNum
    Structure @RECT 16, @RECT.leftDis 0, @RECT.topDis 4, @RECT.rightDis 8, @RECT.bottomDis 12
    Uses ecx, edx

    call 'RosMem.FastZeroMem' D@RECT, Size_Of_RECT
    call 'USER32.GetClientRect' D@hEdit, D@RECT

    mov ecx D@pColNumber
    mov eax D@RECT.rightDis | sub eax D@RECT.leftDis
    shr eax 3 | dec eax | mov D$ecx eax

    mov ecx D@pLineNum
    mov eax D@RECT.bottomDis | sub eax D@RECT.topDis    ; Get pure height in pixels
    or eax 00111 | xor eax 00111                        ; Round down to nearest 16px (assuming font height) See macro AlignToNextTab
    shr eax 4                                           ; Divide by 16 (typical font height + spacing)
    dec eax                                             ; Subtract 1 (likely for margin/status bar/padding)
    mov D$ecx eax                                       ; Store in SrcEditor.LinesPerPage

EndP

; see InternSearch
Proc ReplaceParagraphByDollar:
    Arguments @SrcStart, @SrcEnd

    ;mov eax D$SrcEditor.SourceStart, ecx D$SrcEditor.SourceEnd
    mov eax D@SrcStart

    .While eax < D@SrcEnd
      ; 167 = Code of Paragraph Char (yet available as keyboard input, but no more
      ; available as screen output).
        If D$eax = MLC
            add eax 4
            While D$eax <> MLC
                On eax = D@SrcEnd, ExitP
                inc eax
            End_While
            add eax 2
        Else_If B$eax = ';'
            While B$eax > CR
                inc eax | On eax = D@SrcEnd, ExitP
            End_While
        Else_If B$eax = '"'
            inc eax
            While B$eax <> '"'
                inc eax | On eax = D@SrcEnd, ExitP
            End_While
        Else_If B$eax = "'"
            inc eax
            While B$eax <> "'"
                inc eax | On eax = D@SrcEnd, ExitP
            End_While
        Else_If B$eax = 167
            mov B$eax '$'
        End_If
        inc eax
    .End_While

;L9:; ret

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

; We close B_U_Asm if run from RosAsm:

Proc CloseHelp:
    Local @hHelp
    Uses ecx, edx

    ; Someone ?
    call 'KERNEL32.CreateMutexA' &NULL, &TRUE, {B$ 'BaseMutexName', 0};HelpMutexName
    call 'KERNEL32.GetLastError'
    .If eax = &ERROR_ALREADY_EXISTS
        call 'User32.FindWindowA' {B$ 'RosAsmHelpEditClass',0}, &NULL
        mov D@hHelp eax
        call 'User32.GetWindowLongA' D@hHelp, &GWL_EXSTYLE
        If eax <> &WS_EX_WINDOWEDGE                                     ; WS_EX value if auto-run
            call 'User32.SendMessageA' D@hHelp,  &WM_CLOSE, 0, 0    ; If run from RosAsm
        End_If
    .End_If
EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

; Simplified version of 'RightClick' Search (used by 'StartEdition' to point out 'Main' or
; MainWindowProc:
; Completelly review this. It is crashing if we try to disassemble a file and press the cancel button before.
; Working version


; See also CheckTextDelimitersPairing
; Used in: CheckCyclicDependency    StartEdition DataView_ShowDeclaration SetSourceToForcedRecord

; call InternSearch TextToFind, ebx, TextFull, ecx
; call InternSearch edx, ebx, D$CodeSource, D$SourceLen
; See InternalRightClick

Proc InternSearch:
    Arguments @pFindTxt, @FindTxtSize, @pWithinTxt, @WithinTxtSize
    Local @WordLenght, @SrcEnd, @pDashLineCount, @InsideBracket, @ByteCount
    Uses ecx, edx, esi, ebx

    mov edx D@pFindTxt | xor ebx ebx | mov bh B$edx | or bh 020 ; convert char to lowercase
    inc edx ;  update the findtext pointer
    mov eax D@FindTxtSize | dec eax | mov D@WordLenght eax

    ; Now, edi (edx) > start+1 of right clicked word; ebx = len-1. Search fitting:

    mov esi D@pWithinTxt
    mov ecx D@WithinTxtSize | add ecx esi | mov D@SrcEnd ecx

    ..Do
        ....If B$esi = ';' ; jmp over comments

            If D$esi-1 = MLC
                call SkipMultilineBlock esi, D@SrcEnd | add esi eax
            Else
                call SkipSingleLineBlock esi, D@SrcEnd | add esi eax
            End_If

        ....Else_If B$esi = '['

            mov D@InsideBracket &TRUE
            inc esi
            If B$esi = ' '
                call SkipSpaces esi, D@SrcEnd
                add esi eax
            End_If

        ....Else_If B$esi = ']'

            mov D@InsideBracket &FALSE
            inc esi

        ....Else_If_And D@InsideBracket = &TRUE, B$esi = '|' ; we are in the body of a macro, bypass it all

            mov D@InsideBracket &FALSE
            call SkipMacroContent esi, D@SrcEnd
            add esi eax

        ....Else_If B$esi = ' '

            call SkipSpaces esi, D@SrcEnd
            add esi eax

        ....Else_If B$esi = "'" ; we are in a singleline text, skip it.

            call SkipSingleLineText esi, D@SrcEnd
            add esi eax

        ....Else_If B$esi = '"' ; we are in a multiline text, skip it.

            call SkipMultiLineText esi, D@SrcEnd
            add esi eax

        ....Else

            mov bl B$esi | or bx 02020 ; convert both to lowercase to insensitive comparition
            ...If bl = bh
                inc esi | mov al B$esi-2 | call WordEdge
                ..If B$Edge <> &FALSE; left edge?
                    lea eax D@pDashLineCount
                    call SimpleStringCompare esi, edx, D@WordLenght, eax
                    .If eax <> &FALSE
                        mov eax D@WordLenght | add eax D@pDashLineCount | mov D@ByteCount eax | lea ecx D$esi+eax
                        call SkipParagraphAndSpaces ecx, D@SrcEnd | add eax D@ByteCount
                        If_Or B$esi+eax = ':', D@InsideBracket = &TRUE ; Label?
                            jmp L4>>
                        End_If
                    .End_If
                ..End_If
            ...Else
                inc esi
            ...End_If
        ....End_If

    ..Loop_Until esi >= D@SrcEnd
    ExitP
L4:
    dec esi                                                    ; found Match
    mov D$BlockStartTextPtr esi, D$RCstart esi                 ; Set block start. RCstart/End used by
    add esi D@WordLenght ; we add WordLenght because the end of the block is at the last byte of the string and not one ahead.
                         ; In fact it is D@FindTxtSize - 1, since we decreased WordLenght by 1 byte at the start of the function
    mov D$BlockEndTextPtr esi, D$RCend esi       ; 'BackClick' Set block end
    mov D$BlockInside &TRUE
    inc esi | mov D$SrcEditor.CurrentWritingPos esi     ; Set writing position

    ; Find start of line using optimized search
    call SearchStartOfLine esi, D$SrcEditor.SourceStart
    If eax = 0
        mov eax D$SrcEditor.SourceStart
    End_If
    If W$eax = CRLF
        add eax 2 ; skip CRLF that was found.
    End_If
    ; and set all needed
    mov D$SrcEditor.UpperLine eax   ; Update UpperLine

    ; Calculate column and move up three lines
    mov ecx esi | sub ecx eax | inc ecx     ; Column count from line start

    mov ebx 3 ; Number of lines to move up
    Do
        call UpOneLine SrcEditor.UpperLine, D$SrcEditor.SourceStart
    ;call UpOneLine SrcEditor.UpperLine, D$SrcEditor.SourceStart
    ;call UpOneLine SrcEditor.UpperLine, D$SrcEditor.SourceStart           ; variables for Pos, in
        dec ebx
    Repeat_Until_Zero

    mov D$SrcEditor.CaretLine 3
    mov D$SrcEditor.CaretRow ecx
    mov D$SrcEditor.PhysicalCaretRow ecx  ; case user wish editing
    call TryToMove D$SrcEditor.SourceStart, D$SrcEditor.SourceEnd

EndP

____________________________________________________________________________________________

; Skip Macro content. Eax return the length of the bypassed data (in bytes)
Proc SkipMacroContent:
    Arguments @InputSrc, @SrcEnd
    Uses esi

    mov esi D@InputSrc
    .Do
        .If B$esi = ';'
            If D$esi-1 = MLC
                call SkipMultilineBlock esi, D@SrcEnd
            Else
                call SkipSingleLineBlock esi, D@SrcEnd
            End_If
            add esi eax
        .Else_If B$esi = "'"
            Do
                inc esi
                On esi > D@SrcEnd, jmp L1>
            Loop_Until B$esi = "'"
            inc esi
        .Else_If B$esi = '"'
            Do
                inc esi
                On esi > D@SrcEnd, jmp L1>
            Loop_Until B$esi = '"'
            inc esi
        .Else_If B$esi = ']'
            inc esi
            jmp L1>
        .Else
            inc esi
        .End_If
    .Loop_Until esi > D@SrcEnd
L1:

    sub esi D@InputSrc
    mov eax esi

EndP
____________________________________________________________________________________________
; Skip spaces. Eax return the length of the bypassed data (in bytes)
Proc SkipSingleLineText:
    Arguments @InputSrc, @SrcEnd

    mov eax D@InputSrc
    .If B$eax = "'"
        inc eax
        Do
            If B$eax <> "'" ; including paragraphs
                inc eax
            Else
                jmp L1>
            End_If
        Loop_Until eax > D@SrcEnd
L1:
    .End_If
    sub eax D@InputSrc
    inc eax

EndP
____________________________________________________________________________________________
; Skip spaces. Eax return the length of the bypassed data (in bytes)
Proc SkipMultiLineText:
    Arguments @InputSrc, @SrcEnd

    mov eax D@InputSrc
    .If B$eax = '"'
        inc eax
        Do
            If B$eax <> '"' ; including paragraphs
                inc eax
            Else
                jmp L1>
            End_If
        Loop_Until eax > D@SrcEnd
L1:
    .End_If
    sub eax D@InputSrc
    inc eax

EndP
____________________________________________________________________________________________

; return in eax the current adress of the start of the line

Proc SearchStartOfLine:
    Arguments @InputPos, @FileStart
    Local @pChar
    Uses ecx

    lea ecx D@pChar | mov W$ecx CRLF
    mov eax D@InputPos | sub eax D@FileStart
    call 'FastCRT.SIMD_BinaryScan_Backward' D@InputPos, eax, ecx, 2
    If eax = 0-1
        xor eax eax
    End_If

EndP

Proc SearchEndOfLine:
    Arguments @InputPos, @FileEnd
    Local @pChar
    Uses ecx

    lea ecx D@pChar | mov W$ecx CRLF
    mov eax D@FileEnd | sub eax D@InputPos
    call 'FastCRT.SIMD_BinaryScan' D@InputPos, eax, ecx, 2
    If eax = 0-1
        xor eax eax
    End_If

EndP

____________________________________________________________________________________________

Proc SimpleStringCompare:
    Arguments @String1, @String2, @Str2Size, @pDashLineCount
    Local @DashCount
    Uses esi, edi, ecx

    mov esi D@String1
    mov edi D@String2
    mov ecx D@Str2Size
    mov D@DashCount 0
    .Do

        inc esi
        .While B$esi-1 = '_'
            inc esi
            inc D@DashCount
        .End_While

        inc edi
        .While B$edi-1 = '_'
            inc edi
            dec ecx
            If ecx = 0
                mov eax D@DashCount | mov ecx D@pDashLineCount | mov D$ecx eax
                mov eax &TRUE | ExitP
            End_If
        .End_While
        mov al B$esi-1
        mov ah B$edi-1
        or ax 02020     ; case insensitive comparison
        If al <> ah
            mov eax D@DashCount | mov ecx D@pDashLineCount | mov D$ecx eax
            xor eax eax | ExitP
        End_If
        dec ecx
    .Loop_Until ecx <s= 0

    mov eax D@DashCount | mov ecx D@pDashLineCount | mov D$ecx eax

    call WordEdgeNew esi ; will naturally return only TRUE or FALSE. TRUE = edge found. FALSE = edge not found
;;
    If eax = &TRUE
        mov eax &TRUE
    Else
        xor eax eax
    End_If
;;
EndP

____________________________________________________________________________________________

; [F11] / [F12] instant BookMark feature

[F11Upperline: ?
 F11CurrentWritingPos: ?
 F11CaretLine: ?
 F11CaretRow: ?]

[F11_F11_KeyUpperlineDis 0
 F11_F11_CurrentWritingPosDis 4
 F11_F11_CaretLineDis 8
 F11_F11_CaretRowDis 12]

[Size_Of_F11_F12_BookMark 16]

Proc SavePosOnF11:

    call ClearF12
    call RestoreRealSource
    move D$F11Upperline D$SrcEditor.Upperline, D$F11CurrentWritingPos D$SrcEditor.CurrentWritingPos,
         D$F11CaretLine D$SrcEditor.CaretLine, D$F11CaretRow D$SrcEditor.CaretRow
    call SetPartialEditionFromPos

EndP

[F12Upperline: ?
 F12CurrentWritingPos: ?
 F12CaretLine: ?
 F12CaretRow: ?]

SetPosOnF12:
    ..If D$F11Upperline <> 0
        call RestoreRealSource

        mov eax D$SrcEditor.Upperline

      ; If we are not already at the saved F11 Pos, we go to it:
        .If eax <> D$F11Upperline
          ; Save first the actual F12 Pos for On-Off effect:
            move D$F12Upperline D$SrcEditor.Upperline, D$F12CurrentWritingPos D$SrcEditor.CurrentWritingPos,
                 D$F12CaretLine D$SrcEditor.CaretLine, D$F12CaretRow D$SrcEditor.CaretRow
          ; Go:
            move D$SrcEditor.Upperline D$F11Upperline, D$SrcEditor.CurrentWritingPos D$F11CurrentWritingPos,
                 D$SrcEditor.CaretLine D$F11CaretLine, D$SrcEditor.CaretRow D$F11CaretRow

        .Else
          ; Pos is the one save by F11: we switch back to the F12 previous Pos:
            If D$F12Upperline <> 0
                move D$SrcEditor.Upperline D$F12Upperline, D$SrcEditor.CurrentWritingPos D$F12CurrentWritingPos,
                     D$SrcEditor.CaretLine D$F12CaretLine, D$SrcEditor.CaretRow D$F12CaretRow
            End_If

        .End_If

        call SetPartialEditionFromPos

        mov esi D$SrcEditor.Upperline
        While B$esi-1 <> LF | dec esi | End_While
        mov D$SrcEditor.Upperline esi

    ..End_If
ret


Proc ClearF11F12:
    ; Size_Of_F11_F11_BookMark
    ;mov edi F11Upperline, eax 0, ecx 4 | rep stosd
    call 'RosMem.FastZeroMem' F11Upperline, Size_Of_F11_F12_BookMark
    call ClearF12

EndP

Proc ClearF12:

    ;mov edi F12Upperline, eax 0, ecx 4 | rep stosd
    call 'RosMem.FastZeroMem' F12Upperline, Size_Of_F11_F12_BookMark
;ret
EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

[EditorCHOOSEFONT:
 @lStructSize: D$ len
 @hwndOwner: D$ 0
 @hDC: D$ &NULL
 @lpLogFont: D$ CfgData.EditorLOGFONT
 @iPointSize: D$ 0
 @Flags: D$ &CF_FIXEDPITCHONLY__&CF_SCREENFONTS__&CF_INITTOLOGFONTSTRUCT__&CF_APPLY__&CF_ENABLEHOOK__&CF_NOSIMULATIONS
 @rgbColors: D$ 0
 @lCustData: D$ 0
 @lpfnHook: D$ ChooseFontHook
 @lpTemplateName: D$ 0
 @hInstance: D$ 0
 @lpszStyle: D$ 0
 @nFontType: W$ &SCREEN_FONTTYPE
 @Alignment: W$ 0
 @nSizeMin: D$ 0
 @nSizeMax: D$ 0]

; React to the [Apply] Button (&CF_APPLY__&CF_ENABLEHOOK, in EditorCHOOSEFONT@Flags):

Proc ChooseFontHook:
    Arguments @Adressee, @Message, @wParam, @lParam

    mov eax &FALSE
    If_And D@Message = &WM_COMMAND, D@wParam = &CF_ANSIONLY+&CF_PRINTERFONTS
        call LoadFontFromConfig D$SrcEditor.EditWindowHandle
        call AskForRedrawNow
        mov eax &TRUE
    End_If

EndP




Proc LoadNationalFont:
    Uses ecx, edx

    call 'GDI32.CreateFontIndirectA' CfgData.NATION_LOGFONT | mov D$NationalFontHandle eax

EndP




















































































