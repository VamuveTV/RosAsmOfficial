TITLE Tab
____________________________________________________________________________________________
____________________________________________________________________________________________
;;
                  Main Editor's Upper Tab Control for TITLEd Chapters.

 When working with enTITLEd Sources, The Editor Copy/Paste the Actually edited Part
 at the very end of the Source Memory. Each time a new Part is activated, the previous
 one is copied back to its own room, and the new selected part is copied down in turn.

 At each event, a 'TitleTable' is build. This Table holds nothing but the Addresses
 of each 'TITLE' inside the Source.

 During Partial Edition, the Partial Source is substituted to the real Source. This
 means that all the KeyBoard features work like if the whole Source was nothing but
 the Partial Source. The modified behaviours are:

 * All KeyBoard actions (example: [Ctrl][PgDwn/PgUp] are limited to the Actual Part).
 * The ScrollBar, if any.
 * The Status Bar, if any.
 * The [Ctrl][S] feature is added a Dialog to choose between Whole/Part Saving.

 All of the Search Features (Right-Click / Tree View / SearchBox / ...) work the
 same as without TITLEs (upon the real whole Source).

 The goals of the feature are:

 * To make Part savings easier (for example, for reuse of wide Chuncks).
 * To accelerate the Source Editor, which, with uge Sources (1 Mega and more) may
   become slow on older Computers.
 * To make easy uge Source reorganisations.
;;
____________________________________________________________________________________________
____________________________________________________________________________________________

[TITLE_TC_ITEM:
 TITLE_TC_ITEM_imask: D$ &TCIF_TEXT__&TCIF_IMAGE
 TITLE_TC_ITEM_lpReserved1: D$ 0
 TITLE_TC_ITEM_lpReserved2: D$ 0
 TITLE_TC_ITEM_pszText: D$ 0
 TITLE_TC_ITEM_cchTextMax: D$ 0
 TITLE_TC_ITEM_iImage: D$ 0-1
 TITLE_TC_ITEM_lParam: D$ 0]


Proc SetPartialEditionFromPos:

    If D$PreviousPartialSourceLen = 0
        call SetPartialEdition
    End_If

EndP
____________________________________________________________________________________________

; Called when opening a new File, or by 'TitleWindowProc' (on user Tab Selection).
Proc SetPartialEdition:

    call BuildTitleTable

    If D$TiTleTable <> 0
        call GetActualPartFromPos
        call SetActualPartFromPos
    End_If

    mov D$SrcEditor.PreviousUpperLine 0-1 ; (To force remaping the Source Editor Colors)

    call AskForRedraw

    mov B$RealSourceRestored &FALSE

EndP
____________________________________________________________________________________________

[RealSourceRestored: ?]

;;
    Called by 
    UndoTitleMove KeyMessage    Security    Run Compile
    Main_OnWmLBtnDblClick   Main_OnWmRBtnUp Main_OnWmXBtnDown
    MainMenu_Command    MainWindowProc
    SearchForUnusedSymbol
;;

Proc RestoreRealSource:
    Local @AddedSize
    Uses esi, edi, ecx, eax

    On D$PreviousPartialSourceLen = 0, ExitP

   ; call DeleteUndoFiles
   ; call KillUndo
   ; call InitUndo

    mov eax D$SrcEditor.SourceEnd
    If W$eax-2 <> CRLF
        add D$SrcEditor.SourceEnd 2 | add D$SrcEditor.SourceLen 2
    End_If

    mov eax D$SrcEditor.SourceLen | sub eax D$PreviousPartialSourceLen
    mov D@AddedSize eax
    ; Move down (as many 'AddedSize') from Top of Actual Source Part to
    ; End of Actual Edition, to make room:
    .If eax = 0

        If D$SrcEditor.SourceLen >s 0
            ;call 'RosMem.FastMemcpy' D$SrcEditor.CurrentTitle, D$SrcEditor.SourceStart, D$SrcEditor.SourceLen
            call MemMove D$SrcEditor.CurrentTitle, D$SrcEditor.SourceStart, D$SrcEditor.SourceLen
        End_If

    .Else_If eax >s 0                ; Positive Number.

        mov esi D$SrcEditor.SourceEnd         ; End of Partial Edition
        mov edi esi | add edi D@AddedSize
        If B$edi = LF
            inc edi
        End_If
        mov ecx esi | sub ecx D$SrcEditor.NextTitle | inc ecx
        ; ecx = length from Source-Next-Title to End-of-Partial-Edition
        call MemMove edi, esi, ecx

        ; equal to the made up room
        mov esi D$SrcEditor.SourceStart | add esi D@AddedSize
        call MemMove D$SrcEditor.CurrentTitle, esi, D$SrcEditor.SourceLen

    .Else                           ; Negative Number.

        mov edi D$SrcEditor.CurrentTitle
        If D$SrcEditor.SourceLen >s 0
            call MemMove edi, D$SrcEditor.SourceStart, D$SrcEditor.SourceLen
            add edi D$SrcEditor.SourceLen
        End_If

        mov ecx D$SrcEditor.SourceStart | sub ecx D$SrcEditor.NextTitle
        If ecx >s 0
            call MemMove edi, D$SrcEditor.NextTitle, ecx
        End_If

    .End_If

    mov eax D$SrcEditor.CurrentWritingPos
    If eax = D$SrcEditor.SourceEnd
        Do
            dec eax
        Loop_Until B$eax => ' '
    End_If

    sub eax D$SrcEditor.SourceStart
    add eax D$SrcEditor.CurrentTitle | mov D$SrcEditor.CurrentWritingPos eax

    mov eax D$SrcEditor.CurrentTitle | sub eax D$SrcEditor.SourceStart    ; eax = adjustement to new Pos.

    add D$SrcEditor.UpperLine eax

    If D$BlockInside = &TRUE
        add D$BlockStartTextPtr eax
        add D$BlockEndTextPtr eax
    End_If

    move D$SrcEditor.SourceStart D$RealCodeSource
    move D$SrcEditor.SourceEnd D$RealSourceEnd
    move D$SrcEditor.SourceLen D$RealSourceLen
    mov eax D@AddedSize | add D$SrcEditor.SourceEnd eax | add D$SrcEditor.SourceLen eax

    mov D$PreviousPartialSourceLen 0

    mov B$RealSourceRestored &TRUE

EndP


____________________________________________________________________________________________

; Called when Mouse outside User area.

Proc ShowTitles:

    call RestoreRealSource
    call BuildTitleTable

    .If D$TitleTable > 0
        call CreateTitleTab
        call ShowTitleTab
        call SetActualTitle D$TitleWindowHandle, D$ActualPartIndex
        If D$CfgData.BlinkingCaretWanted = &TRUE
            call KillBlinkCursor D$hwnd
        End_If
    .End_If

    call SetPartialEditionFromPos

EndP
____________________________________________________________________________________________
[PreviousNumberOfTitles: ?]
; StartEdition SrcEditor.LinesPerPage comes from here
; CoolParsers SetColorsMap GetFullStatementlenghtEx CheckTextDelimitersPairing
Proc BuildTitleTable:
    Local @SrcStart, @EndSrc, @IsOpenBracket, @FirstMultiLineStart, @NumberOfTitles, @EndTitleTxt
    Uses esi, edi, ecx, edx

    call 'RosMem.FastZeroMem' TitleTable, (MAXTITLE*4)
    mov D@NumberOfTitles 0
    mov D@IsOpenBracket &FALSE
    mov esi D$SrcEditor.SourceStart | mov D@FirstMultiLineStart esi | add D@FirstMultiLineStart 2
    mov D@EndTitleTxt esi | add D@EndTitleTxt 6 ; A title is always 6 chars long (TITLE plus the space) 'TITLE '
    mov edx D$SrcEditor.SourceLen
    mov D@SrcStart esi
    add edx esi | mov D@EndSrc edx

    mov ebx TitleTable | mov eax D$SrcEditor.SourceStart | mov D$ebx eax | add ebx 4
    inc D@NumberOfTitles

    ; to skip if we start with spaces or paragraphs
    call SkipParagraphAndSpaces esi, D@EndSrc
    add esi eax

    .If_And D$esi = 'TITL', W$esi+4 = 'E '
        mov D$ebx-4 esi
        add esi 6
        call SearchEndOfLine esi, D@EndSrc
        add eax 2 ; skip CRLF
        mov esi eax
    .End_If


    .While esi < D@EndSrc
        ...If B$esi = "'"
            Do
                inc esi
                On esi = D@EndSrc, jmp L9>>
            Loop_Until B$esi = "'"
            inc esi
        ...Else_If B$esi = '"'
            Do
                inc esi
                On esi = D@EndSrc, jmp L9>>
            Loop_Until B$esi = '"'
            inc esi
        ...Else_If B$esi = '['
            mov D@IsOpenBracket &TRUE
            inc esi
        ...Else_If B$esi = ']'
            mov D@IsOpenBracket &FALSE
            inc esi
        ...Else_If B$esi = ';'
            .If_And esi > D@FirstMultiLineStart, D$esi-1 = MLC
                call SkipMultilineBlock esi, D@EndSrc
                add esi eax
                call SkipParagraphAndSpaces esi, D@EndSrc
                add esi eax
            .Else_If_And esi = D@FirstMultiLineStart, W$esi = ';;'
                call SkipMultilineBlock esi, D@EndSrc
                add esi eax
                call SkipParagraphAndSpaces esi, D@EndSrc
                add esi eax
            .Else
                call SkipSingleLineBlock esi, D@EndSrc
                add esi eax
                call SkipParagraphAndSpaces esi, D@EndSrc
                add esi eax
            .End_If
        ...Else_If D@IsOpenBracket = &FALSE
            mov ecx D@EndSrc | sub ecx esi
            ..If_And esi > D@FirstMultiLineStart, ecx >= 6, D$esi = 'TITL', W$esi+4 = 'E ', W$esi-2 = CRLF
                call TitleSize D$ebx-4, esi
                .If eax > D$SrcEditor.LinesPerPage
                ;End_If
                ;cmp eax D$SrcEditor.LinesPerPage | jna L2> ; always 28

                    mov eax esi | mov D$ebx eax | add ebx 4
                    inc D@NumberOfTitles
                    If D@NumberOfTitles >= MAXTITLE;ebx = TitleTableEnd
                        call 'USER32.MessageBoxA', 0, {'Too many TITLEs', 0}, {'BuildTitleTable', 0}, 0
                        sub ebx 4
                    End_If
                .End_If
                add esi 6
            ..Else
                inc esi
            ..End_If
        ...Else
            inc esi
        ...End_If
L2:
    .End_While
L9:

    mov D$ebx 0     ; 'TitleTable' End Mark.

  ; In case when Only one valid TITLE is found, we run no TITLE:
    If_And D$TitleTable > 0, D$TitleTable+4 = 0
        ;On D$TitleTable+4 = 0, mov D$TitleTable 0
        mov D$TitleTable 0
    End_If

    mov ecx D@NumberOfTitles
    If ecx <> D$PreviousNumberOfTitles
        call KillUndo
        call InitUndo
    End_If
    mov D$PreviousNumberOfTitles ecx

EndP
____________________________________________________________________________________________

; If the TITLE too smaller for the screen, skip over:
Proc TitleSize:
    Arguments @PreviousTitlePos, @CurrentPos
    Uses ecx, esi

    mov esi D@PreviousTitlePos
    xor eax eax
    While esi < D@CurrentPos
        On B$esi = CR, inc eax
        inc esi
    End_While

EndP
____________________________________________________________________________________________
;;
 Partial Edition is done inside the 1_000_000 Octets reserved space that
 RosAsm always sets at the end of User Source. In case User would be
 dividing for the first time a very uge source, and, for example, write
 only one TITLE statement at the Top of Source, and then try to see what
 happends by moving the mouse outside the Client Area, the Partial Edition
 would be unable to copy Megas inside the reserved space. In such cases,
 we abort, and wait until user cut the Source in smaller parts, with
 more TITLES.
;;

[TooLongTitle: 'Part too long:', 0]

[TITLE_MAX 1_000_000]


; Sets the Actual Part Variables, depending on the Writing Position.

[SrcEditor.CurrentTitle: ?    SrcEditor.NextTitle: ?    PreviousPartialSourceLen: ?
 ActualPartIndex: ?    PreviousPartIndex: ?]
Proc GetActualPartFromPos:
    Uses esi, ebx, edx

    mov esi TiTleTable
    mov ebx D$SrcEditor.CurrentWritingPos
    mov eax D$TiTleTable
    xor edx edx
    mov D$SrcEditor.CurrentTitle eax
    move D$SrcEditor.NextTitle D$esi+4

    mov D$ActualPartIndex 0-2
    ; 0-2 because Tab Index are zero based (> -1) and because we are
    ; Increasing until *next* Title found (> -1)

    While eax <= ebx
        inc D$ActualPartIndex
        mov edx eax | lodsd | On eax = 0, jmp L1>
    End_While

L1: On edx = 0, mov edx D$TiTleTable, eax D$TiTleTable+4
    On eax = 0, mov eax D$SrcEditor.SourceEnd

    mov D$SrcEditor.CurrentTitle edx, D$SrcEditor.NextTitle eax

EndP

____________________________________________________________________________________________

;;
 The Code Source is always followed by 200 CR/LF (security) + 1_000_000
 octets reserved for Editing. We set the Partial Edition after the 200
 CR/LF.
;;

[RealCodeSource: ?    RealSourceEnd: ?    RealSourceLen: ?]

SetActualPartFromPos:
    On D$TiTleTable = 0, ret

    move D$RealCodeSource D$SrcEditor.SourceStart
    move D$RealSourceEnd D$SrcEditor.SourceEnd
    move D$RealSourceLen D$SrcEditor.SourceLen

    mov edi D$SrcEditor.SourceEnd | add edi 400
    mov D$SrcEditor.SourceStart edi
    mov esi D$SrcEditor.CurrentTitle, ecx D$SrcEditor.NextTitle | sub ecx esi

    mov D$PreviousPartialSourceLen ecx, D$SrcEditor.SourceLen ecx
    mov D$SrcEditor.SourceEnd edi | add D$SrcEditor.SourceEnd ecx | rep movsb
    If W$edi-2 <> CRLF
        mov eax eax
    End_If
    mov eax 0A0D0A0D, ecx 100 | rep stosd

    mov eax D$SrcEditor.SourceStart | sub eax D$SrcEditor.CurrentTiTle  ; eax = Displacement.

    add D$SrcEditor.CurrentWritingPos eax | add D$SrcEditor.UpperLine eax

    If D$BlockInside = &TRUE
        add D$BlockStarttextPtr eax | add D$BlockEndTextPtr eax
        move D$SrcEditor.CurrentWritingPos D$BlockEndTextPtr
        call SetCaret SrcEditor, D$SrcEditor.CurrentWritingPos
    End_If

    ; If user add or suppress a TITLE statement in the Partial Edition;
    ; all these Pointers are wrong. We reset at Top of Part:
    mov eax D$SrcEditor.CurrentWritingPos
    If eax >= D$SrcEditor.SourceEnd
L1:     move D$SrcEditor.CurrentWritingPos D$SrcEditor.SourceStart
        move D$SrcEditor.UpperLine D$SrcEditor.SourceStart
        ; see ShowTitleTab
        mov D$BlockInside &FALSE
        call AdjustTabControlLayout D$SrcEditor.EditWindowX, D$SrcEditor.EditWindowY, D$SrcEditor.EditWindowW, D$SrcEditor.EditWindowH, TabWindowY
        ret
    Else_If eax < D$SrcEditor.SourceStart
        jmp L1<
    End_If

    mov eax D$SrcEditor.UpperLine
    If eax >= D$SrcEditor.SourceEnd
        jmp L1<
    Else_If eax < D$SrcEditor.SourceStart
        jmp L1<
    End_If
ret
____________________________________________________________________________________________

Proc KillTitleTab:
    Uses ecx, edx

    call 'USER32.DestroyWindow' D$TitleWindowHandle
    mov D$TitleWindowHandle 0
    If D$CfgData.BlinkingCaretWanted = &TRUE
        call InitBlinkCursor D$hwnd
    End_If

EndP
____________________________________________________________________________________________

Proc SetActualTitle:
    Arguments @hTab, @SelectedTabIndex
    Uses ecx, edx

    call 'User32.SendMessageA' D@hTab, &TCM_SETCURSEL, D@SelectedTabIndex, 0
    call 'USER32.ShowWindow' D@hTab, &SW_SHOW

EndP
____________________________________________________________________________________________

[MAXTITLE 1000]
[TiTleTable: ? #MAXTITLE]
[TitleTableEnd: ?]
[DefaultTopTitle: 'Top', 0]

; One TiTleTable Record is: dWord = Top of Part Pointer
; (>>> "TITLE TitleName")

; CreateTitleTab
Proc ShowTitleTab:
    Local @EndTitleTxt, @TitleIndex
    Structure @TC_ITEM 28, @TC_ITEM.imaskDis 0, @TC_ITEM.lpReserved1Dis 4, @TC_ITEM.lpReserved2Dis 8,
                           @TC_ITEM.pszTextDis 12, @TC_ITEM.cchTextMaxDis 16, @TC_ITEM.iImageDis 20,
                           @TC_ITEM.lParamDis 24
    Uses esi, edx, ecx, ebx

    call 'RosMem.ZeroMemory' D@TC_ITEM, Size_Of_TC_ITEM
    mov D@TC_ITEM.imaskDis &TCIF_TEXT__&TCIF_IMAGE
    mov D@TC_ITEM.iImageDis 0-1

    mov esi TitleTable
    mov D@TitleIndex 0

    ; Add a [Top] Tab Item if user did not.
    mov eax D$esi
    If D$eax <> 'TITL'
        mov D@TC_ITEM.pszTextDis DefaultTopTitle
        call 'User32.SendMessageA' D$TitleWindowHandle, &TCM_INSERTITEM, D@TitleIndex, D@TC_ITEM
        inc D@TitleIndex
        move D$TiTleTable D$SrcEditor.SourceStart | add esi 4
        On esi = TitleTableEnd, sub esi 4
    End_If

    .While D$esi <> 0
        mov eax D$esi
        While B$eax = ' ' | inc eax | End_While  ; jump over 'TITLE'.
        While B$eax > ' ' | inc eax | End_While
        mov ebx eax | add ebx 20
        mov D@TC_ITEM.pszTextDis eax
        While B$eax = ' '
            inc eax | On eax > ebx, jmp L1>
        End_While
        ; Search for end of 'TitleName', to write a zero, in user source.
        While B$eax > ' '
            inc eax | On eax > ebx, jmp L1>
        End_While
L1:
        mov D@EndTitleTxt eax ; save last title name pos
        movzx ebx B$eax ; save last title name char
        mov B$eax 0
        call 'USER32.SendMessageA' D$TitleWindowHandle, &TCM_INSERTITEM, D@TitleIndex, D@TC_ITEM
        inc D@TitleIndex
        mov eax D@EndTitleTxt | mov B$eax bl ; restore last title name char

        add esi 4
    .End_While

    call AdjustTabControlLayout D$SrcEditor.EditWindowX, D$SrcEditor.EditWindowY, D$SrcEditor.EditWindowW, D$SrcEditor.EditWindowH, TabWindowY

EndP
____________________________________________________________________________________________

[POINT.xDis 0
 POINT.yDis 4]
[Size_Of_POINT 8]

[TabWindowY: D$ 0]

Proc AdjustTabControlLayout:
    Arguments @XPos, @YPos, @Width, @Height, @OutputTabYPos
    Local @TabHeight, @TabWindowW, @TabWindowX, @TabWindowY
    Structure @Rect 24 @TabLeftDis 0 @TabTopDis 4 @TabRightDis 8 @TabBottomDis 12, @BPPointXDis 16, @BPPointYDis 20
    Uses ecx, edx

    call 'RosMem.ZeroMemory' D@Rect, (Size_Of_RECT+Size_Of_POINT)


    ; This first 'MoveWindow' is to ensure that the Tab Control has the Width of the
    ; Window, before asking for how many Tab Rows:
    call 'USER32.MoveWindow' D$TitleWindowHandle,
                             D@XPos, D@YPos, D@Width, D@Height,
                             &FALSE

    ; Get the height of _one_ Tab, inside the Tabbed Control:
    call 'USER32.SendMessageA' D$TitleWindowHandle, &TCM_GETITEMRECT, 0, D@Rect
    mov eax D@TabBottomDis | sub eax D@TabTopDis | inc eax | mov D@TabHeight eax

    call 'USER32.SendMessageA' D$TitleWindowHandle, &TCM_GETROWCOUNT, 0, 0

    ; Now: ecx = Height of a Tab // eax Number of Rows
    mov ecx D@TabHeight
    mul ecx | mov D@TabHeight eax

    call 'USER32.GetSystemMetrics' &SM_CYDLGFRAME | shl eax 1 | add eax 4
    add D@TabHeight eax

    mov eax D@Height | sub eax D@TabHeight | mov D@TabWindowY eax
    mov eax D@XPos | mov D@TabWindowX eax

    lea eax D@BPPointXDis
    call 'USER32.ClientToScreen' D$SrcEditor.BpWindowHandle, eax

    mov eax D@Width | mov D@TabWindowW eax
    mov eax D@BPPointXDis | add D@TabWindowX eax
    mov eax D@BPPointYDis | add D@TabWindowY eax
    mov eax D$SrcEditor.BpMarginWidth | sub D@TabWindowX eax | add D@TabWindowW eax

    call 'USER32.MoveWindow' D$TitleWindowHandle,
                             D@TabWindowX, D@TabWindowY, D@TabWindowW, D@TabHeight,
                             &FALSE

    ; Set 'TabWindowY' to 'hwnd' coordinates, for firing 'KillTitleTab' on &WM_MOUSEMOVE:
    mov eax D@TabWindowX | mov D@BPPointXDis eax
    mov eax D@TabWindowY | mov D@BPPointYDis eax
    ; Adjust the "Dead-Point" if the ToolBar is [On]:
    If B$CfgData.ToolBarWanted = &TRUE
        mov eax D$ToolBarPixelsHeight | sub D@BPPointYDis eax
    End_If

    lea eax D@BPPointXDis
    call 'USER32.ScreenToClient' D$hwnd, eax

    mov ecx D@OutputTabYPos
    mov eax D@BPPointYDis
    mov D$ecx eax

EndP
____________________________________________________________________________________________

[ErrorInTab: 'Error in Tab Building:', 0
 MoreThanFive: 'More than 5 Rows encounted', 0
 ZeroTabRow:   'Zero Tab Row...', 0
 BadTabWidth: 'Bad Tab Width', 0]


[TitleWindowHandle: 0    TitleTabHeight: 60    TitleFontHandle: 0]

[TITLEWINDOWSTYLE &TCS_MULTILINE__&TCS_HOTTRACK__&TCS_TOOLTIPS__&WS_VISIBLE__&WS_TABSTOP__&WS_CLIPSIBLINGS]

Proc CreateTitleTab:
    Uses ecx, edx

    call 'USER32.CreateWindowExA' 0, {B$ 'SysTabControl32' 0}, &NULL,
                                  TITLEWINDOWSTYLE, 0, 0, 0, 0,
                                  D$hWnd, &NULL, D$hInstance, &NULL
    mov D$TitleWindowHandle eax

    call 'USER32.GetWindowLongA' D$TitleWindowHandle, &GWL_STYLE
    and eax (not &WS_CAPTION)
    call 'USER32.SetWindowLongA' D$TitleWindowHandle, &GWL_STYLE, eax

    If D$TitleFontHandle = 0
        call CreateFontForTitles Sz_Helv
        mov D$TitleFontHandle eax
    End_If
    call 'User32.SendMessageA' D$TitleWindowHandle, &WM_SETFONT, D$TitleFontHandle, &FALSE
    call 'USER32.SetWindowLongA' D$TitleWindowHandle, &GWL_WNDPROC, TitleWindowProc
    mov D$OriginalTitleBarProcedure eax

EndP
____________________________________________________________________________________________

Proc CreateFontForTitles:
    Arguments @pSzFontName
    Uses ecx, edx

    call 'GDI32.CreateFontA' 8, 4, 0, 0, &FW_REGULAR,
                             &FALSE, &FALSE, &FALSE,
                             &DEFAULT_CHARSET, &OUT_DEFAULT_PRECIS, &CLIP_DEFAULT_PRECIS,
                             &DEFAULT_QUALITY, &DEFAULT_PITCH, D@pSzFontName
EndP
____________________________________________________________________________________________

[OriginalTitleBarProcedure: D$ 0]

Proc TitleWindowProc:
    Arguments @Adressee, @Message, @wParam, @lParam
    Uses ecx, edx

    On B$SourceReady = &FALSE, jmp L8>>

L8:
    call 'USER32.CallWindowProcA' D$OriginalTitleBarProcedure, D$TitleWindowHandle, D@Message, D@wParam, D@lParam

    ; Make sure that something would likely work under whatever OS version.
    ; But makes it as short as possible, because this is re-intrant with...
    ; here! Risks of Stack overflow, with the Tab Messages.
    .If_And D@Message >= &WM_MOUSEFIRST, D@Message =< &WM_MOUSELAST ; (0209) // &WM_CAPTURECHANGED (0215)
        pushad
            call 'User32.SendMessageA' D$TitleWindowHandle, &TCM_GETCURSEL, 0, 0
            If eax <> D$ActualPartIndex
                mov D$BlockInside &FALSE
                call RestoreRealSource
                mov D$ActualPartIndex eax
                move D$SrcEditor.CurrentWritingPos D$TitleTable+eax*4
                call SetPartialEdition
                call AskForRedrawNow
                ; added in 21/09/2024. This was necessary to update the tab control whenever we click on a tab
                call 'USER32.RedrawWindow' D$TitleWindowHandle, 0, 0,&RDW_INVALIDATE+&RDW_INTERNALPAINT+&RDW_UPDATENOW
            End_If
        popad
    .End_If

EndP












































