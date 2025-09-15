TITLE DCBP

;;
  "DCBP" stands for "Double-Click Break-Points"
  
   Left-Margin Double-Left-Click relative Routines:
  
  * User Double-Left-Click in the left Margin:
  
    'MarginAction', 'IsEaxInBpOnTable', 'BpMenu', 'InitBreakPointsTables'
  
  * User choice in the BP Float Menu:
  
    'SetBreakpoint', ('SortBpOnTable', 'DoStoreBP'),
    'DeleteBreakpoint', 'DeleteAllBreakpoints'
  
  * Routines call by the Sources Editor (factual Edition):
  
    'AdjustBpTable' ('AdjustDownwardPointers' // 'DeleteBpInBlock') are called by:
    'DoStoreInsert', 'DoStoreCharDelete', 'DoStoreBlockPaste',
    'WriteUndoBlockFile', 'ControlZ'
  
  * Routines called by the Source Editor output:
  
    'DrawOneBreakPoint'
  
  * Temporary example for Pointers translation at the attention of Ludwig:
  
    'GetcodeBreakPointPosFromSourcePointer'
  
  
  The two Tables, 'BpOnTable' and 'BpOffTable' are 512 dWords each (No security
  needed with one 01000 Bytes page).
  Each dword is a Pointer to the user Source: Not to the Code 'CodeListPtr'.
  
  The call to 'WriteBpOffTable' is actualy commented out for this Static version. 
  I suppose you will need it, for BP deleted by the user during the Debug session.
;;
____________________________________________________________________________________________

; Run by 'DoubleClick'.

[BreakPointLocation: ?]

Proc MarginAction:

    mov B$ReadyToRun &FALSE

    On D$BreakPointsTables = 0, call InitBreakPointsTables
;;
  eax and ebx have been set to 'MousePosX' and 'MousePosY' by a previous call to
  'MouseTextPos' in 'DoubleClick. 'SearchTxtPtr' is going to return the Source
  Pointer from these Screen Coordinates.
;;
    call SearchTxtPtr D$SrcEditor.UpperLine, D$SrcEditor.SourceEnd, eax, ebx
    mov D$BreakPointLocation eax | dec D$SrcEditor.CaretRow
  ; ('Dec' because 'SearchTxtPtr' forces Row 0 to 1, for usual actions)
  ; eax now the Pointer to Row 1 (Source Pointer form). Is it already recorded or not?

    .If B$KeyStateTable+&VK_SHIFT = &TRUE
        call DeleteAllBreakpoints

    .Else_If B$KeyStateTable+&VK_CONTROL = &TRUE
        call IsEaxInBpOnTable D$BreakPointLocation
        call CreateBpMenu
;;
  The BreakPoints Float Menu may generate call's to:
  'SetBreakpoint', 'DeleteBreakpoint', 'DeleteAllBreakpoints'
;;
        inc D$SrcEditor.CaretRow
    .Else
        call IsEaxInBpOnTable D$BreakPointLocation
        If B$InsideBpTable = &TRUE
            call DeleteBreakPoint | call DoStoreRemoveBP
        Else
            call SetBreakPoint | call DoStoreBP
        End_If
     .End_If
     mov B$KeyStateTable+&VK_SHIFT &FALSE, B$KeyStateTable+&VK_CONTROL &FALSE

EndP


Proc DoubleClickMarginAction:
    Arguments @Row, @Line

    On D$BreakPointsTables = 0, call InitBreakPointsTables
;;
  eax and ebx have been set to 'MousePosX' and 'MousePosY' by a previous call to
  'MouseTextPos' in 'DoubleClick. 'SearchTxtPtr' is going to return the Source
  Pointer from these Screen Coordinates.
;;
    call SearchTxtPtr D$SrcEditor.UpperLine, D$SrcEditor.SourceEnd, D@Row, D@Line;eax, ebx
    mov D$BreakPointLocation eax
    On D$SrcEditor.CaretRow >s 0, dec D$SrcEditor.CaretRow
  ; ('Dec' because 'SearchTxtPtr' forces Row 0 to 1, for usual actions)
  ; eax now the Pointer to Row 1 (Source Pointer form). Is it already recorded or not?

;;
  The Left Button Double-Click generates: WM_LBUTTONDOWN, WM_LBUTTONUP, WM_LBUTTONDBLCLK,
  and WM_LBUTTONUP. So forth, the 'LeftButton' stuff has already (wrongly) been
  executed and we have to reverse its effect:
;;
    call IsEaxInBpOnTable D$BreakPointLocation
    If B$InsideBpTable = &TRUE
        call DeleteBreakPoint | call DoStoreRemoveBP
    Else
        call SetBreakPoint | call DoStoreBP
    End_If

    xor B$InsideBpTable &TRUE
    mov D$SrcEditor.CaretRow 1
    call CreateBpMenu
;;
  The BreakPoints Float Menu may generate call's to:
  'SetBreakpoint', 'DeleteBreakpoint', 'DeleteAllBreakpoints'
;;
EndP

Proc IsBreakPointHere:
    Arguments @Row, @Line

    call RestoreRealSource
    call SearchTxtPtr D$SrcEditor.UpperLine, D$SrcEditor.SourceEnd, D@Row, D@Line
    While B$eax-1 <> LF | dec eax | End_While
    mov D$BreakPointLocation eax
    call IsEaxInBpOnTable eax
    If B$InsideBpTable = &TRUE
        call DeleteBreakPoint               ; Remove breakpoint if present
        call DoStoreRemoveBP                ; Store removal action
    Else
        call SetBreakPoint                  ; Set new breakpoint
        call DoStoreBP                      ; Store addition action
    End_If

EndP
____________________________________________________________________________________________

[FloatSetBp 5600    FloatDelBp 5601    FloatDelAllBp 5602]
[FloatSetBpString: B$ 'Set BreakPoint [F4]', 0 0 0 0 0
FloatDelBpString: 'Delete BreakPoint [F4]', 0 0 0 0 0
FloatDelAllBpString: 'Delete all BreakPoints [Shift]/[F4]', 0]

[FirstStrike: ?];  BpMousePos: ? ? BpMouseX: ? BpMouseY: ?]

Proc KeyBoardProc:
    Arguments @nCode, @VKey, @lParam

    xor eax eax
    inc D$FirstStrike | On D$FirstStrike < 2, ExitP

    ...If D@nCode = &HC_NOREMOVE
        ..If_Or D@VKey = &VK_F4, D@VKey = &VK_RETURN
            If D@VKey = &VK_RETURN
                call 'USER32.GetMenuState' D$FloatHandle, 0, &MF_BYPOSITION
                Test_If_Not eax &MF_HILITE
                    xor eax eax
                    ExitP
                Test_End
            End_If
            call KillBpMenu D$SrcEditor.CaretRow, D$SrcEditor.CaretLine
            If B$InsideBpTable = &FALSE
                call SetBreakPoint | call DoStoreBP
            Else
                call DeleteBreakPoint | call DoStoreRemoveBP
            End_If
            mov eax &TRUE
            ExitP
        ..End_If
    ...End_If
    xor eax eax ; Forwarding

EndP

; see UpdateCaretAndClip
Proc KillBpMenu:
    Arguments @Row, @Line
    Local @pXPos, @pYPos
    Structure @RECT 16, @BpMouseXDis 0, @BpMouseYDis 4, @RECT.rightDis 8, @RECT.bottomDis 12
    Uses ecx, edx

    ; Forcing the Float Menu to close
    ; Simulate a Left-Click in the middle of the Window:
    call 'RosMem.ZeroMemory' D@RECT, Size_Of_RECT
    call 'USER32.GetClientRect' D$SrcEditor.EditWindowHandle, D@RECT
    shr D@BpMouseXDis 1 | shr D@BpMouseYDis 1
    lea eax D@BpMouseXDis
    call 'USER32.ClientToScreen' D$SrcEditor.EditWindowHandle, eax
    call BpClick D@BpMouseXDis, D@BpMouseYDis

    ; Restore the Caret initial Position:
    lea eax D@BpMouseXDis
    lea ecx D@BpMouseYDis
    call FromCaretPosToScreen D$SrcEditor.CaretRow, D$SrcEditor.CaretLine, eax, ecx
    call BpClick D@BpMouseXDis, D@BpMouseYDis

EndP

; See Also: UpdateCaretAndClip
Proc FromCaretPosToScreen:
    Arguments @Row, @Line, @pXPos, @pYPos
    Structure @RECT 16, @ScreenXPosDis 0, @ScreenYPosDis 4, @RECT.rightDis 8, @RECT.bottomDis 12
    Uses ecx, edx, ebx

    call 'RosMem.ZeroMemory' D@RECT, Size_Of_RECT
    call 'USER32.GetClientRect' D$SrcEditor.EditWindowHandle, D@RECT
    lea eax D@ScreenXPosDis
    call 'USER32.ClientToScreen' D$SrcEditor.EditWindowHandle, eax
    mov eax D@Line, ecx D$SrcEditor.FontHeight | mul ecx | mov ebx eax
    mov eax D@Row | mov ecx D$SrcEditor.FontWidth | mul ecx
    mov ecx D@pXPos | add eax D@ScreenXPosDis | mov D$ecx eax
    mov ecx D@pYPos | add ebx D@ScreenYPosDis | mov D$ecx ebx

EndP

Proc BpClick:
    Arguments @BPMouseXPos, @BPMouseYPos
    Uses ecx, edx

    call 'USER32.SetCursorPos' D@BPMouseXPos, D@BPMouseYPos
    call 'USER32.mouse_event' &MOUSEEVENTF_LEFTDOWN, D@BPMouseXPos, D@BPMouseYPos, 0, 0
    call 'USER32.mouse_event' &MOUSEEVENTF_LEFTUP, D@BPMouseXPos, D@BPMouseYPos, 0, 0

EndP


[BpMenuPOINT: ? ?]

Proc CreateBpMenu:
    Local @pXPos, @pYPos, @hBpMnu, @BpHook
    Uses ecx, edx, ebx

    ; Build the Foating Menu:
    call 'USER32.CreatePopupMenu'; | mov D$FloatHandle eax
    mov D@hBpMnu eax

    .If B$InsideBpTable = &FALSE
        call 'USER32.AppendMenuA' D@hBpMnu, &MF_STRING, FloatSetBp, FloatSetBpString
        mov eax D$BpOnTable
        If D$eax <> 0
            call 'USER32.AppendMenuA' D@hBpMnu, &MF_STRING, FloatDelAllBp, FloatDelAllBpString
        End_If
    .Else
        call 'USER32.AppendMenuA' D@hBpMnu, &MF_STRING, FloatDelBp, FloatDelBpString
        mov eax D$BpOnTable
        If D$eax+4 <> 0
            call 'USER32.AppendMenuA' D@hBpMnu, &MF_STRING, FloatDelAllBp, FloatDelAllBpString
        End_If
    .End_If
    call 'USER32.HiliteMenuItem' D$SrcEditor.EditWindowHandle, D@hBpMnu, 0, &MF_BYPOSITION__&MF_HILITE

    ; Create the KeyBoard Hook:
    mov eax D@hBpMnu | mov D$FloatHandle eax ; temporary solution
    mov D$FirstStrike 0
    call 'KERNEL32.GetCurrentThreadId'
    call 'USER32.SetWindowsHookExA' &WH_KEYBOARD, KeyBoardProc, &NULL, eax ; <<<<<<<<<<<
    mov D@BpHook eax
    ;mov D$hHook eax

    ; Menu Position:
    lea eax D@pXPos
    lea ebx D@pYPos
    call FromCaretPosToScreen 1, D$SrcEditor.CaretLine, eax, ebx
    call 'USER32.TrackPopupMenu' D@hBpMnu, &TPM_LEFTALIGN, D@pXPos, D@pYPos, 0, D$SrcEditor.EditWindowHandle, &NULL
    ;call 'USER32.UnhookWindowsHookEx' D$hHook
    call 'USER32.UnhookWindowsHookEx' D@BpHook
    call 'USER32.DestroyMenu' D@hBpMnu
    mov D$FloatHandle 0 ; necessary untill solve the KeyBoardProc issue. Internally it is using FloatHandle

EndP
____________________________________________________________________________________________

[InsideBpTable: ?]

Proc IsEaxInBpOnTable:
    Arguments @CurBpLocation

    mov eax D@CurBpLocation
    mov ebx D$BpOnTable
    While D$ebx <> 0
        If D$ebx = eax
            mov B$InsideBpTable &TRUE | ExitP
        End_If
        add ebx 4
    End_While

    mov B$InsideBpTable &FALSE

EndP
____________________________________________________________________________________________

; 01000 Bytes (0400 dwords) >>> 2*512 dWords
; MAX_BREAKPOINT

[BreakPointsTables: BpOnTable: ?    BpOffTable: ?]

[BpOnTableDis 0
 BpOffTableDis 4]

[Size_of_BpOnTable 8]
; No need to ever clear, as, each time a new file is loaded, the Table is released
; by 'ReInitUndo', at the same time other features are reset.

Proc InitBreakPointsTables:
    Uses eax
 ;   pushad
    call 'RosMem.VMemAlloc' BreakPointsTables, (MAX_BREAKPOINT*Size_of_BpOnTable)
        ;add eax 0800 | mov D$BpOffTable eax
    add eax ((MAX_BREAKPOINT*Size_of_BpOnTable)/2) | mov D$BpOffTable eax
  ;  popad
;ret
EndP
____________________________________________________________________________________________
;;
  Routines called on user choice in the BP Float Menu
  
  We reuse 'DebugDialogHandle' (set to 1 in case of Mouse BP without Debugger Runing
  and to zero if none), in order to forbid editing Sources with Mouse defined BP inside
;;

Proc SetBreakpoint:

    call RestoreRealSource
; >>> UPDATED
    If D$BPAnteroom <> 0
        call AddBPToAnteroom D$BreakPointLocation &TRUE
    EndIf
; <<< UPDATED

    ;call DoStoreBP

    mov eax D$BreakPointLocation, edi D$BpOnTable

    While D$edi <> 0
        add edi 4
    End_While

  ; What we are storing is the real pos, in the real Source:

    stosd

    mov B$ReadyToRun &FALSE

    call SortBpOnTable

    call SetPartialEditionFromPos
;ret
EndP

Proc DeleteBreakpoint:

    call RestoreRealSource
; >>> UPDATED
    If D$BPAnteroom <> 0
        call AddBPToAnteroom D$BreakPointLocation &FALSE
    EndIf
; <<< UPDATED

    mov eax D$BreakPointLocation
    mov esi D$BpOnTable

    While D$esi <> eax
        add esi 4 | On D$esi = 0, ExitP;ret
    End_While

    mov edi esi | add esi 4
    While D$esi <> 0 | movsd | End_While
    mov D$edi 0
    mov B$ReadyToRun &FALSE

    call SetPartialEditionFromPos
;ret
EndP

Proc DeleteAllBreakpoints:

    mov edi D$BpOnTable
    While D$edi <> 0
        mov eax D$edi
        call StoreUserAction ACTION_DELDCBP, eax, &NULL
        mov D$edi 0 | add edi 4
    End_While

    mov B$ReadyToRun &FALSE
;ret
EndP

; For the Undo Feature:

Proc DoStoreBP:

    call StoreUserAction ACTION_DCBP, D$BreakPointLocation, &NULL
;ret
EndP

Proc DoStoreRemoveBP:

    call StoreUserAction ACTION_DELDCBP, D$BreakPointLocation, &NULL
;ret
EndP

;;
  The Undo is done without any need of some 'UnDoStoreBP' Routine, as this is done by:
  'AdjustBpTable' and 'AdjustDownwardPointers'.
;;


; This first one is called from 'SetBreakpoint' so that the Pointers are always sorted:

Proc SortBpOnTable:
  ; Sort BpOnTable:
    mov esi D$BpOnTable, ecx 0
    While D$esi <> 0
        add esi 4
        add ecx 4
    End_While
    call BubbleSort D$BpOnTable, ecx

  ; Init the Pointer to 'BpOnTable' for insertions:
  ;  move D$BpOnTablePtr D$BpOnTable
;ret
EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

;;
  If the user mofifies the Source with BreakPoints inside, we have to modify the
  Table Pointers accordingly.
  
  We make use of the Undo Table ('UndoMemory') Records to achieve this.
  
  This 'AdjustBpTable' Routine is called from:
  
  'DoStoreInsert', 'DoStoreCharDelete'
  'DoStoreBlockPaste', 'WriteUndoBlockFile'
  'ControlZ'
;;

; Called from 'StoreUserAction', 'ControlZ, 'ControlShiftZ'.

Proc AdjustBpTable:
    Argument @Type
    Uses esi, edi, eax

;    pushad
    mov esi D$UndoPtr, eax D@Type

    If eax = ACTION_INSERT
        mov eax D$esi+UndoTblRecord.CurrentWrittingPosDis
;;
  The calls to 'DoStoreInsert' are dones after the Insertion. So, we have to
  substract the Number of inserted Chars:
;;
        sub eax D$esi+UndoTblRecord.Param1Dis

    Else_If eax = ACTION_BLOCKCOPY
        mov eax D$esi+UndoTblRecord.CurrentWrittingPosDis
    Else_If eax = ACTION_BLOCKDELETE
        mov eax D$esi+UndoTblRecord.CurrentWrittingPosDis
    Else_If eax = ACTION_DEL
        mov eax D$esi+UndoTblRecord.CurrentWrittingPosDis
    ;Else_If eax = ControlZ ; ACTION_UNDO
    Else_If eax = ACTION_UNDO
        mov eax D$esi+UndoTblRecord.CurrentWrittingPosDis
    ;Else_If eax = ControlShiftZ ; ACTION_REDO
    Else_If eax = ACTION_REDO
        mov eax D$esi+UndoTblRecord.CurrentWrittingPosDis
    Else ; ACTION_OVERWRITE, ACTION_DCBP, ACTION_DELDCBP
        ;popad | ExitP
        ExitP
    End_If

    If D$SrcEditor.CurrentTitle <> 0
        add eax D$SrcEditor.CurrentTitle
    Else
        add eax D$SrcEditor.SourceStart
    End_If

    mov edi D$BpOnTable
    While D$edi <> 0
        If eax < D$edi
            call AdjustDownwardPointers D@Type | ExitP;popad | ExitP
        End_If
        add edi 4
    End_While
    ;popad

EndP


Proc AdjustDownwardPointers:
    Argument @Type
    Uses ecx, eax, esi, edi

    ; esi >>> last record in the UndoTable
    ; edi >>> first 'BpOnTable' Pointer coming downward from the 'CurrentWritingPos'
    ; Displacement Table are the ones from 'UndoPtr'

    mov eax D$esi+UndoTblRecord.FlagDis, ecx 0
    .If eax = ACTION_INSERT
        ;' n Chars':
        mov ecx D$esi+UndoTblRecord.Param1Dis
    .Else_If eax = ACTION_DEL
        call DeleteBpOnDelCRLF
        mov ecx 0-1
    .Else_If eax = ACTION_BLOCKDELETE
        call DeleteBpInBlock
        ; Selected Block length:
        mov ecx D$esi+UndoTblRecord.Param2Dis | sub ecx D$esi+UndoTblRecord.Param1Dis | inc ecx
        neg ecx
    .Else_If eax = ACTION_BLOCKCOPY
        ; 'ClipBoardLen' used in ControlV
        mov ecx D$esi+UndoTblRecord.Param2Dis | sub ecx D$esi+UndoTblRecord.Param1Dis | inc ecx
;;
    .Else_If eax = ACTION_DCBP
          ;; CurrentWritingPos:
          ;  mov eax D$esi+8
          ;  If D$TitleTable = 0
          ;      add eax D$CodeSource
          ;  Else
          ;      add eax D$ActualTitle
          ;  End_If
          ;  mov D$BreakPointLocation eax
          ;  call DeleteBreakpoint | ExitP
          
        ExitP
          
    .Else_If eax = ACTION_DELDCBP
        ExitP
;;
    .Else
        ExitP
    .End_If

    ; ControlZ cases:
    ;If D@Type = ControlZ ; what a hell ???? ACTION_UNDO
    If D@Type = ACTION_UNDO
        neg ecx
        mov eax D$SrcEditor.CurrentWritingPos | On B$eax-1 = LF, dec ecx
    End_If

    While D$edi <> 0
        add D$edi ecx | add edi 4
    End_While

EndP

;;
  The user is deleting a Selected Block with BreakPoints inside. Remove these BPs.
  
  The Selection Values are the real Edition ones. If TITLEs inside, we have to switch
  to the real Source. If no TITLE inside, the Values are the real Source ones and we
  have nothing to do, even though this Routine is called from:
  
  'StoreUserAction' >>> 'AdjustBpTable'  >>> 'AdjustDownwardPointers'
;;

Proc DeleteBpInBlock:
    Local @CurBlockStart, @CurBlockEnd
    Uses esi, eax, edi

    ;pushad
    mov eax D$BlockStartTextPtr
    mov esi D$BlockEndTextPtr | inc esi


    If D$TitleTable <> 0
        sub eax D$SrcEditor.SourceStart | add eax D$SrcEditor.CurrentTitle
        sub esi D$SrcEditor.SourceStart | add esi D$SrcEditor.CurrentTitle
    End_If
    mov D@CurBlockStart eax
    mov D@CurBlockEnd esi

    mov esi D$BpOnTable
    .While D$esi <> 0
        lodsd
        ;.If_And eax >= ebx, eax <= edx
        .If_And eax >= D@CurBlockStart, eax <= D@CurBlockEnd
        ;.If eax >= ebx
         ;   If eax <= edx
            push esi
            ; Direct Delete of concerned BP:
            mov edi esi | sub edi 4
            While D$esi <> 0 | movsd | End_While
            mov D$edi 0
            pop esi
          ;  End_If
        .End_If
    .End_While
    ;popad
;ret
EndP
____________________________________________________________________________________________

; If the user [Del]s a CRLF followed by a DCBP, we remove it:

Proc DeleteBpOnDelCRLF:
    Uses esi, edi, ebx, eax

    mov ebx D$esi+UndoTblRecord.CurrentWrittingPosDis

    If D$TitleTable <> 0
        add ebx D$SrcEditor.CurrentTitle
    Else
        add ebx D$SrcEditor.SourceStart
    End_If

    inc ebx
    mov esi D$BpOnTable

    .While D$esi <> 0
        lodsd
        If eax = ebx
            ; Direct Delete of concerned BP:
            mov edi esi | sub edi 4
            While D$esi <> 0 | movsd | End_While
            mov D$edi 0 | ExitP
        End_If
    .End_While

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

; These are the Routines called by the Source Editor (at the end of 'TextOutput')

Proc DrawTheRedPlots:
    Arguments @BpHandle
    Local @hDC, @ctx, @RedPlotX, @RedPlotY, @RedPlotSize, @CurLinePos, @hOldFont
    Structure @PAINTSTRUCT 64, @PAINTSTRUCT.hdcDis 0
    Uses ecx, edx, esi

    mov eax D$SrcEditor.FontHeight | shl eax 1 | add eax D$SrcEditor.FontWidth | shr eax 2 | mov D@RedPlotSize eax
    mov eax D$SrcEditor.BpMarginWidth | sub eax D@RedPlotSize | shr eax 1 | mov D@RedPlotX eax

    call 'User32.BeginPaint' D@BpHandle, D@PAINTSTRUCT
    mov D@hDC eax
    call 'GDI32.SaveDC' eax | mov D@ctx eax

    call 'GDI32.CreateSolidBrush' {RGB 255,0,0}
    call 'GDI32.SelectObject' D@hDC, eax

    ; Select the font and store the original font handle
    call 'GDI32.SelectObject' D@hDC, D$SrcEditor.hFont | mov D@hOldFont eax
    call 'GDI32.SetBkColor' D@hDC, D$CfgData.DialogsBackColor

    mov ecx D$SrcEditor.LinesPerPage | add ecx 2 | mov D@CurLinePos ecx
    mov D@RedPlotY 0

    Do
        call 'GDI32.TextOutA' D@hDC, 0, D@RedPlotY, BlankLine, 2
        mov eax D$SrcEditor.FontHeight | add D@RedPlotY eax
    Loop_Until_Zero D@CurLinePos

    mov esi D$SrcEditor.UpperLine, D@RedPlotY 0
    While esi < D$LastCharPosOnScreen
        If B$esi-1 = LF
            call DrawIfEsiInBreakPointsTable D@hDC, esi, D@RedPlotX, D@RedPlotY, D@RedPlotSize
        End_If
        inc esi
        If B$esi = LF
            mov eax D$SrcEditor.FontHeight | add D@RedPlotY eax
        End_If
    End_While

    call DrawTheBpLine D@hDC, D@BpHandle

    ; Restore the original font
    call 'GDI32.SelectObject' D@hDC, D@hOldFont
    call 'GDI32.RestoreDC' D@hDC, D@ctx
    call 'USER32.EndPaint' D@BpHandle, D@PAINTSTRUCT

EndP

Proc BlankMargin:
    Arguments @BpHandle
    Local @hDC, @ctx, @CurLinePos, @CurYStart
    Structure @PAINTSTRUCT 64, @PAINTSTRUCT.hdcDis 0
    Uses ecx, edx

    call 'User32.BeginPaint' D@BpHandle, D@PAINTSTRUCT
    mov D@hDC eax
    call 'GDI32.SaveDC' eax | mov D@ctx eax

    call 'GDI32.SetBkColor' D@hDC, D$CfgData.DialogsBackColor
    call 'GDI32.SelectObject' D@hDC D$SrcEditor.hFont

    mov ecx D$SrcEditor.LinesPerPage | add ecx 2 | mov D@CurLinePos ecx
    mov D@CurYStart 0

    Do
        call 'GDI32.TextOutA' D@hDC, 0, D@CurYStart, BlankLine, 2
        mov eax D$SrcEditor.FontHeight | add D@CurYStart eax
    Loop_Until_Zero D@CurLinePos

    call DrawTheBpLine D@hDC, D@BpHandle

    call 'GDI32.RestoreDC' D@hDC, D@ctx
    call 'USER32.EndPaint' D@BpHandle, D@PAINTSTRUCT

EndP


Proc DrawIfEsiInBreakPointsTable:
    Arguments @hDC, @pSourcePos, @BpXPos, @BpYPos, @BPSize
    Local @Width, @Height
    Uses ebx, esi, ecx, edx

    mov ebx D$BpOnTable
    mov esi D@pSourcePos

    mov ecx D@BpXPos | add ecx D@BPSize | mov D@Width ecx
    mov edx D@BpYPos | add edx D@BPSize | mov D@Height edx

    .If B$RealSourceRestored = &FALSE
        If D$SrcEditor.CurrentTitle <> 0
            sub esi D$SrcEditor.SourceStart | add esi D$SrcEditor.CurrentTitle
        End_If
    .End_If

    .While D$ebx <> 0
        If D$ebx = esi
            call 'GDI32.Ellipse' D@hDC, D@BpXPos, D@BpYPos, D@Width, D@Height
        End_If
        add ebx 4
    .End_While

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

;;
  This is a fully _un-tested_ ;) example about the way to switch from a dword found in
  the BP Tables -in form of Pointer to User Source- to a dword pointing to the Debuggee
  App Address space Code.
;;

; UPDATED >>>

Proc GetcodeBreakPointPosFromSourcePointer:
    Arguments @BaseOfCode, @SourcePtr

        mov eax D@SourcePtr, esi D$StatementsTable, edx D$StatementsPtr
        mov ebx D@SourcePtr

      ; 'edx' (D$StatementsPtr) should still point to the last record of 'StatementsTable'
      ; it doesn't :?

        While D$esi <> 0
            On D$esi >= eax, jmp L1>
;;
  Why '>=', up there? This is because the registred Sources Pointers, in the BP Tables,
  may point, for example, to leading spaces, and such (cases of Indents, Blank lines,
  Square Brackets Declarations,...).
;;
            add esi 4
        End_While

;;
  At 'L1:', edi should point to the Record of the searched Location in the 
  'StatementsTable' dwords Pointers Table. Now, get the Matching Code one:
;;
L1:     sub esi D$StatementsTable | add esi D$IpTable | lodsd
;;
  'eax' should now be a Pointer to Code as viewed by the Encoder. There is an
  adjustement variable called 'DebugBaseOfCode' that should enable with the true
  location inside the Debuggee App real Address space. (It is computed by 'SetCodeRVA')
  To be verified by experiment, but i think you should now say:
;;

        ;If D$DebugBaseOfCode = 0
        ;    push eax
         ;   call 'Kernel32.OutputDebugStringA' {'Debug Base of Code not found !' 0}
         ;   pop eax
        ;End_If

        add eax D@BaseOfCode


      ; 'eax' should ready as Return value...
EndP

; <<<
____________________________________________________________________________________________
____________________________________________________________________________________________





































