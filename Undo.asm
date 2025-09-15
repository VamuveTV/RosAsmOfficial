TITLE Undo

________________________________________________________________________________________
________________________________________________________________________________________
;;
  Undo feature; 2046 events are stored in UndoTable:
  
  Note: 'DoStoreBP' is in the DCBP TITLE and, as the 'UnDoStoreBP' job is done by
  'AdjustBpTable' and 'AdjustDownwardPointers', there is no 'UnDoStoreBP' Routine.
  
  ____________________
  Undo Table Routines:
  
  'InitUndo', 'KillUndo', 'ReInitUndo', 'ReadUndoRecord'
  
  ______________
  "DoStore" Routines:
  
  'DoStoreInsert', 'DoStoreOverWrite', 'DoStoreCharDelete'
  'DoStoreBlockPaste' (called from 'ControlV', 'AddWizardCode' -???!!!...-)
  'WriteUndoBlockFile' (caled from 'ControlX')
  
  'DoStoreBP' (in DCBP TITLE)
  
  ____________________
  Main "UnDo" Routine: 'ControlZ', calling for:
  
  'ReInsertDeletedChar', 'UndoBlockCopy', 'ReadUndoBlockFile'
  
  __________________________
  Files Managements Routines (for Blocks):
  
  'ResetUndoFileName', 'IncUndoFileName', 'DecUndoFileName', 'DeleteUndoFiles'
  'DeleteOldUndoFiles'
  _____________
  ReDo Routines:
  
  'ControlShiftZ' >>> 'ReInsertSource'

;;
________________________________________________________________________________________
________________________________________________________________________________________

[UndoPtr: 0    UndoMemory: 0] ; BuildTitleTable
;;
 The Undo Table is a rotary table 010000 sized for 2048 (0800h) records of 8 dWords:
;;

; Undo Flags:

[ACTION_INSERT 1, ACTION_OVERWRITE 2, ACTION_BLOCKCOPY 3, ACTION_BLOCKDELETE 4
 ACTION_DCBP 5, ACTION_DELDCBP 6, ACTION_DEL 7]

; These two wehere missing, need to implement it here: AdjustBpTable AdjustDownwardPointers ControlZ ControlShiftZ
; Neesdo use thse flags, rather then the pointers to the functions. See AdjustBpTable on the If Chains
[ACTION_UNDO 8
 ACTION_REDO 9]


;[UNO_N_CHARS ecx  UNDOCHAR ebx  UNDOBLOCKBEGIN ebx  UNDOBLOCKEND edx  UNDOFLAG eax]

; Displacements Equates for pointing into one 'UndoMemory' Record:
; 0FFFF
;[RECORD_CARET_ROW 0]
 ;RECORD_CARET_LINE 4]
 ;RECORD_CURRENTWRITINGPOS 8]
 ;RECORD_ACTUALTITLE 12]
 ;RECORD_UPPERLINE 16]
 ;RECORD_PARAM1 20]
 ;RECORD_PARAM2 24]
 ;RECORD_FLAG 28]

 ;UNDO_RECORD 32]

[UndoTblRecord.Caret_RowDis 0
 UndoTblRecord.Caret_LineDis 4
 UndoTblRecord.CurrentWrittingPosDis 8
 UndoTblRecord.ActualTitleDis 12
 UndoTblRecord.UpperLineDis 16
 UndoTblRecord.Param1Dis 20
 UndoTblRecord.Param2Dis 24
 UndoTblRecord.FlagDis 28]

[Size_Of_UndoTblRecord 32]

;;
    The undo table is a structure with this format

[UndoTblRecord:
 UndoTblRecord.Caret_Row: D$ 0
 UndoTblRecord.Caret_Line: D$ 0
 UndoTblRecord.CurrentWrittingPos: D$ 0
 UndoTblRecord.ActualTitle: D$ 0
 UndoTblRecord.UpperLine: D$ 0
 UndoTblRecord.Param1: D$ 0
 UndoTblRecord.Param2: D$ 0
 UndoTblRecord.Flag: D$ 0               ; The type if action to perform. ACTION_INSERT, ACTION_BLOCKDELETE
]

The equates displacement were rewritten as:

[UndoTblRecord.Caret_RowDis 0
 UndoTblRecord.Caret_LineDis 4
 UndoTblRecord.CurrentWrittingPosDis 8
 UndoTblRecord.ActualTitleDis 12
 UndoTblRecord.UpperLineDis 16
 UndoTblRecord.Param1Dis 20
 UndoTblRecord.Param2Dis 24
 UndoTblRecord.FlagDis 28]

[Size_Of_UndoTblRecord 32]
;;
____________________________________________________________________________________________
____________________________________________________________________________________________

; The Undo Buffer Managements:
; UNDO_RECORD

[MAX_UNDO_RECORDS 20048] ; Need to review and create a Counter to see if we are not extrapolating the total amount. Temporarilly set to 20048 undo records

Proc InitUndo:

    mov D$UndoPtr 0
    mov D$UndoMemory 0
    call 'RosMem.VMemAlloc' UndoMemory, (MAX_UNDO_RECORDS*Size_Of_UndoTblRecord)
    mov D$UndoPtr eax

EndP


Proc KillUndo:

   call 'RosMem.VMemFree' D$UndoMemory | mov D$UndoMemory 0
   mov D$PreviousPartIndex 0-1
   mov D$UndoPtr 0
   mov D$UndoMemory 0

EndP


Proc ReInitUndo:
    Uses ecx, edx

    If D$CfgData.CompletionWanted = &TRUE
        call 'RosMem.VMemFree' D$CompletionTable | mov D$CompletionTable 0
        call 'RosMem.VMemFree' D$CompletionPointers | mov D$CompletionPointers 0
    End_If
    call ClearF11F12
    mov D$TiTleTable 0, D$SrcEditor.CurrentTitle 0
    call ReInitUndoOnly

EndP

Proc ReInitUndoOnly:

    call DeleteUndoFiles
    call KillUndo
    call InitUndo
    call CloseTree
    call 'RosMem.VMemFree' D$BreakPointsTables | mov D$BreakPointsTables 0

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

; The centralized Storing Routines
;;
    Flag: The type if action to perform. ACTION_INSERT, ACTION_BLOCKDELETE etc
    Param1
    Param2 = Size of the data
;;

Proc StoreUserAction:
    Argument @Flag, @Param1, @Param2
    Uses eax, ecx, edi

    mov edi D$UndoPtr
    ; action_insert

    move D$edi+UndoTblRecord.Caret_RowDis D$SrcEditor.CaretRow
    move D$edi+UndoTblRecord.Caret_LineDis D$SrcEditor.CaretLine
    mov eax D$SrcEditor.CurrentWritingPos | sub eax D$SrcEditor.SourceStart
    mov D$edi+UndoTblRecord.CurrentWrittingPosDis eax
    move D$edi+UndoTblRecord.ActualTitleDis D$SrcEditor.CurrentTitle
    mov eax D$SrcEditor.UpperLine | sub eax D$SrcEditor.SourceStart | mov D$edi+UndoTblRecord.UpperLineDis eax

    move D$edi+UndoTblRecord.Param1Dis D@Param1
    move D$edi+UndoTblRecord.Param2Dis D@Param2

    move D$edi+UndoTblRecord.FlagDis D@Flag

    On D$BpOnTable <> 0, call AdjustBpTable D@Flag

    ; Prepare the Undo Table Pointer for next registration:
    mov edi D$UndoPtr | add edi Size_Of_UndoTblRecord | mov D$UndoPtr edi ; had an error here. It is edi and not di Outputted

    ; Clear the next Record:
    ;mov eax 0, ecx 8 | rep stosd
    call 'RosMem.FastZeroMem' edi, Size_Of_UndoTblRecord

EndP
____________________________________________________________________________________________

Proc DoStoreInsert:
    Arguments @Param1, @Param2

    ; The Callers set the Number of Chars into ebx. (Usefull for Tab Spaces):
    ;call StoreUserAction ACTION_INSERT, ebx, D$InsertedChar
    call StoreUserAction ACTION_INSERT, D@Param1, D@Param2

EndP
____________________________________________________________________________________________

Proc DoStoreOverWrite:
    Arguments @Param1, @Param2
    Uses ecx

    mov ecx D@Param1 | and ecx 0FF
    mov eax D@Param1 | and eax 0FF
    ; The Caller sets the overwritten Char into cl, and the new Char in al:
    ;and ecx 0FF | and eax 0FF
    call StoreUserAction ACTION_OVERWRITE, ecx, eax

EndP
____________________________________________________________________________________________

DoStoreCharDelete:
  ; ebx set to BACK or FORTH by callers: 'BackSpace' 'StripOneChar'
    mov esi D$SrcEditor.CurrentWritingPos | movzx eax B$esi-1
  ; eax is the deleted Char:
    call StoreUserAction ACTION_DEL, eax, ebx
ret
____________________________________________________________________________________________

DoStoreBlockPaste:
    pushad
        mov ebx D$SrcEditor.CurrentWritingPos                       ; block start
        mov edx ebx | add edx D$ClipBoardLen | dec edx    ; block end
        sub ebx D$SrcEditor.SourceStart | sub edx D$SrcEditor.SourceStart
        call StoreUserAction ACTION_BLOCKCOPY, ebx, edx
        call WriteUndoBlockFileFromClipBoard
    popad
ret
____________________________________________________________________________________________

; The Undo Files Managements. (They are only used for the Blocks Selections Operations).

ResetUndoFileName:
    mov edi D$PointerToUndoNumber, al '0' | stosb | stosb | stosb
ret

____________________________________________________________________________________________

IncUndoFileName:
    mov eax D$PointerToUndoNumber
    inc B$eax+2 | cmp B$eax+2 '9' | jbe L9>
    mov B$eax+2 '0'
    inc B$eax+1 | cmp B$eax+1 '9' | jbe L9>
    mov B$eax+1 '0'
    inc B$eax
L9: ;Showme D$PointerToUndoNumber

    ret
____________________________________________________________________________________________

DecUndoFileName:
    ;call 'KERNEL32.DeleteFileA' UndoFile ; Keep it, now, for Redo!!!!
    mov eax D$PointerToUndoNumber
    dec B$eax+2 | cmp B$eax+2 '0' | jae L9>
    mov B$eax+2 '9'
    dec B$eax+1 | cmp B$eax+1 '0' | jae L9>
    mov B$eax+1 '9'
    dec B$eax
L9: ret
____________________________________________________________________________________________

[UndoFileHandle: ?]

WriteUndoBlockFileFromBlock: ; ControlV ControlX
L0: call IncUndoFileName | mov eax UndoFile
    call 'KERNEL32.CreateFileA' eax, &GENERIC_WRITE, 0, 0, &CREATE_ALWAYS,
                                &FILE_ATTRIBUTE_NORMAL, 0
    mov D$UndoFileHandle eax

    If eax = &INVALID_HANDLE_VALUE
        call KillUndo | call InitUndo
        call SetUndoDirectory | jmp L0<
    End_If

    mov ecx D$BlockEndTextPtr | sub ecx D$BlockStartTextPtr | inc ecx

    call 'KERNEL32.WriteFile' D$UndoFileHandle, D$BlockStartTextPtr, ecx, NumberOfReadBytes, 0
    call 'KERNEL32.CloseHandle' D$UndoFileHandle
ret

____________________________________________________________________________________________

WriteUndoBlockFileFromClipBoard: ; ControlV ControlX
L0: call IncUndoFileName | mov eax UndoFile
    call 'KERNEL32.CreateFileA' eax, &GENERIC_WRITE, 0, 0, &CREATE_ALWAYS,
                                &FILE_ATTRIBUTE_NORMAL, 0
    mov D$UndoFileHandle eax

    If eax = &INVALID_HANDLE_VALUE
        call KillUndo | call InitUndo
        call SetUndoDirectory | jmp L0<
    End_If
    call 'KERNEL32.WriteFile' D$UndoFileHandle, D$ClipBoardPtr, D$ClipBoardLen,
                              NumberOfReadBytes, 0

    call 'KERNEL32.CloseHandle' D$UndoFileHandle
ret
____________________________________________________________________________________________

[UndoBlockLen: ?]
;;
  Called from 'ControlZ'. A Selection has been Delete, and save into an Undo File. 
  we re-paste this Selection:
;;

ReadUndoBlockFile: ; ControlX
    mov D$BlockStartTextPtr ebx, D$BlockEndTextPtr ecx

    call 'KERNEL32.CreateFileA' UndoFile, &GENERIC_READ, 0, 0, &OPEN_EXISTING, &FILE_ATTRIBUTE_NORMAL, 0

    .If eax <> &INVALID_HANDLE_VALUE
        mov D$UndoFileHandle eax, D$NumberOfReadBytes 0

        call 'KERNEL32.GetFileSize' eax, 0 | mov D$UndoBlockLen eax
        add D$SrcEditor.SourceLen eax | add D$SrcEditor.SourceEnd eax

        mov esi D$SrcEditor.SourceEnd | add esi 400 | mov edi esi | add edi eax
        mov ecx edi | sub ecx D$SrcEditor.CurrentWritingPos | std | rep movsb | cld
        call 'KERNEL32.ReadFile' D$UndoFileHandle, D$SrcEditor.CurrentWritingPos, D$UndoBlockLen, NumberOfReadBytes, 0
        call 'KERNEL32.CloseHandle' D$UndoFileHandle
    .End_If
ret
____________________________________________________________________________________________

; Try replacing above with:

;;
; The new routine don´t crash. Changed 07/08/2018
ReadUndoBlockFile: ; ControlX
    mov D$BlockStartTextPtr ebx, D$BlockEndTextPtr ecx

    call 'KERNEL32.CreateFileA' UndoFile, &GENERIC_READ, 0, 0, &OPEN_EXISTING,
                                &FILE_ATTRIBUTE_NORMAL, 0

    .If eax <> &INVALID_HANDLE_VALUE
        mov D$UndoFileHandle eax, D$NumberOfReadBytes 0

        call 'KERNEL32.GetFileSize' eax, 0 | mov D$UndoBlockLen eax
        add D$SourceLen eax | add D$SourceEnd eax | mov ebx eax
        call StrLenProc D$SourceEnd

        mov esi D$SourceEnd | add esi eax | mov edi esi | add edi ebx
        ;mov esi D$SourceEnd | add esi 400 | mov edi esi | add edi eax
        mov ecx edi | sub ecx D$CurrentWritingPos; | std | rep movsb | cld

        C_call 'msvcrt.memcpy' edi, esi, ecx

        call 'KERNEL32.ReadFile' D$UndoFileHandle, D$CurrentWritingPos,
                                 D$UndoBlockLen, NumberOfReadBytes, 0

        call 'KERNEL32.CloseHandle' D$UndoFileHandle
    .End_If
ret
;;

StoreUserActionOfBlockDeletion:
    push D$SrcEditor.CurrentWritingPos
        move D$SrcEditor.CurrentWritingPos D$BlockStarttextPtr
        mov eax D$BlockStarttextPtr | sub eax D$SrcEditor.SourceStart
        mov ebx D$BlockEndTextPtr | sub ebx D$SrcEditor.SourceStart

        call StoreUserAction ACTION_BLOCKDELETE, eax, ebx
    pop D$SrcEditor.CurrentWritingPos
ret


DeleteUndoFiles:
    mov eax D$PointerToUndoNumber | cmp D$eax '000.' | je L9>
L1:     call 'KERNEL32.DeleteFileA' UndoFile
            call DecUndoFileName
            mov eax D$PointerToUndoNumber | cmp D$eax '000.' | ja L1<
L9: ret


; Undo Files WIN32_FIND_DATA Structure:

[DelUndo:
 DelUndo.dwFileAttributes: D$ ?
 DelUndo.ftCreationTime.dwLowDateTime: D$ ?
 DelUndo.ftCreationTime.dwHighDateTime: D$ ?
 DelUndo.ftLastAccessTime.dwLowDateTime: D$ ?
 DelUndo.ftLastAccessTime.dwHighDateTime: D$ ?
 DelUndo.ftLastWriteTime.dwLowDateTime: D$ ?
 DelUndo.ftLastWriteTime.dwHighDateTime: D$ ?
 DelUndo.nFileSizeHigh: D$ ?
 DelUndo.nFileSizeLow: D$ ?
 DelUndo.dwReserved0: D$ ?
 DelUndo.dwReserved1: D$ ?]
[DelUndo.cFileName: B$ ? #260]
[DelUndo.cAlternate: B$ ? #14]

[DelUndoHandle: ?]

DeleteOldUndoFiles:
    call 'KERNEL32.FindFirstFileA' AllUndoFiles2 DelUndo
    If eax <> &INVALID_HANDLE_VALUE
        mov D$DelUndoHandle eax
L0:     call 'KERNEL32.DeleteFileA' DelUndo.cFileName
        call 'KERNEL32.FindNextFileA' D$DelUndoHandle DelUndo
        cmp eax &TRUE | je L0<

        call 'KERNEL32.FindClose' D$DelUndoHandle
    End_If
    mov edi D$PointerToUndoNumber, eax '000.' | stosd
ret
____________________________________________________________________________________________
____________________________________________________________________________________________

; Main undo routine:

[ControlZreRunForCRLF: 0]
[BackOrForth: ?]

Proc ControlZ:

    mov D$BlockInside &FALSE

    call KillDebugger D$DebugDialogHandle
    On eax = &IDNO, ExitP;jmp L9>>
;;
    If D$DebugDialogHandle <> 0
        call KillDebugger D$DebugDialogHandle | On eax = &IDNO, ExitP
    End_If
;;
    ;mov ebx D$UndoPtr | sub bx UNDO_RECORD
    mov ebx D$UndoPtr | sub ebx Size_Of_UndoTblRecord ; bx ???
    If ebx < D$UndoMemory ; changed in 07/08/2018 to avoid crashes
        mov ebx D$UndoMemory
    End_If

    On D$ebx+UndoTblRecord.FlagDis = 0, ExitP   ; depend on flag > 0 > End
;    cmp D$ebx+UndoTblRecord.FlagDis 0 | je L9>>   ; depend on flag > 0 > End
    mov D$UndoPtr ebx

    If D$BpOnTable <> 0
        pushad
            ;call AdjustBpTable, ControlZ
            call AdjustBpTable ACTION_UNDO
        popad
    End_If

    call ReadUndoRecord

  ; >>> eax = RECORD_FLAG, ebx = RECORD_PARAM1, ecx = RECORD_PARAM2

    ...If eax = ACTION_INSERT
        mov ecx ebx, ebx D$SrcEditor.CurrentWritingPos
        if B$ebx-1 = LF
            call StripBackSpace
            ;mov ebx D$UndoPtr | sub bx 32 | mov D$UndoPtr ebx ; bx ??
            mov ebx D$UndoPtr | sub ebx 32 | mov D$UndoPtr ebx
            call StripBackSpace
            dec D$SrcEditor.CurrentWritingPos, D$SrcEditor.CaretRow
        Else
L1:         push ecx
                call StripBackSpace
            pop ecx
            dec D$SrcEditor.CaretRow
            loop L1<
        End_If

    ...Else_If eax = ACTION_OVERWRITE
        dec D$SrcEditor.CaretRow | mov edi D$SrcEditor.CurrentWritingPos, eax ebx | stosb

    ...Else_If eax = ACTION_DEL
; Why this complicated stuff around 'ControlZreRunForCRLF': We may have to undo a CR/LF
; arasement done either by [BackSpace] or by [Del]. With [backSpace], we have first arased
; the LF and then the CR. With [Del], we have arased in the other way.
        mov D$BackOrForth ecx
        .If_Or ebx = CR, ebx = LF
            dec D$SrcEditor.CurrentWritingPos | xor B$ControlZreRunForCRLF &TRUE
            call ReInsertDeletedChar
            If B$ControlZreRunForCRLF = &TRUE
                call ControlZ
                ExitP
            End_If
;;
        ..Else_If ebx = LF
            dec D$SrcEditor.CurrentWritingPos | xor B$ControlZreRunForCRLF &TRUE
            call ReInsertDeletedChar
            If B$ControlZreRunForCRLF = &TRUE
                call ControlZ
                ExitP
            End_If
;;
        .Else
            dec D$SrcEditor.CurrentWritingPos, D$SrcEditor.CaretRow | call ReInsertDeletedChar
        .End_If

        On D$BackOrForth = FORTH, dec D$SrcEditor.CurrentWritingPos, D$SrcEditor.CaretRow

    ...Else_If eax = ACTION_BLOCKDELETE
        add ebx D$SrcEditor.SourceStart | add ecx D$SrcEditor.SourceStart
        call ReadUndoBlockFile | call DecUndoFileName

    ...Else_If eax = ACTION_BLOCKCOPY
      ; 'DoStoreBlockPaste'
        add ebx D$SrcEditor.SourceStart | add ecx D$SrcEditor.SourceStart
        call UndoBlockCopy | call DecUndoFileName

    ...Else_If eax = ACTION_DCBP
      ; 'DoStoreBp', 'DoStoreInsert', 'ReadUndoRecord'
        mov D$BreakPointLocation ebx
        call DeleteBreakPoint

    ...Else_If eax = ACTION_DELDCBP
        mov D$BreakPointLocation ebx
        call SetBreakPoint
    ...End_If

    call AskForRedraw
;L9:; ret

EndP
____________________________________________________________________________________________
;;
All the Pointers in UndoPtr Table are turned into Displacements from the 'CodeSource'
origin. This origin is continuously moving when the Source increases or decreases.
;;
ReadUndoRecord:
    mov esi D$UndoPtr

  ; When storing BPs, the Sources Pos are the ones of the Real Source. So:
   ; If D$esi+RECORD_FLAG = ACTION_DCBP
   ;     mov ebx D$esi+RECORD_PARAM1, eax ACTION_DCBP | ret
   ; End_If

    mov eax D$SrcEditor.CurrentTitle

    If eax <> D$esi+UndoTblRecord.ActualTitleDis

        call RestoreRealSource
        mov eax D$esi+UndoTblRecord.CurrentWrittingPosDis
        add eax D$esi+UndoTblRecord.ActualTitleDis
        mov D$SrcEditor.CurrentWritingPos eax
        move D$SrcEditor.UpperLine D$esi+UndoTblRecord.UpperLineDis

        push esi
            call SetPartialEdition
        pop esi
    End_If

    move D$SrcEditor.CaretRow D$esi+UndoTblRecord.Caret_RowDis
    move D$SrcEditor.CaretLine D$esi+UndoTblRecord.Caret_LineDis
    mov eax D$esi+UndoTblRecord.CurrentWrittingPosDis | add eax D$SrcEditor.SourceStart | mov D$SrcEditor.CurrentWritingPos eax
    mov eax D$esi+UndoTblRecord.UpperLineDis | add eax D$SrcEditor.SourceStart | mov D$SrcEditor.UpperLine eax

    mov eax D$esi+UndoTblRecord.FlagDis
    mov ebx D$esi+UndoTblRecord.Param1Dis
    mov ecx D$esi+UndoTblRecord.Param2Dis
ret
____________________________________________________________________________________________

; Called by 'ControlZ':

ReInsertDeletedChar:
    ;RealCaretRow
    move D$SrcEditor.CaretRow D$SrcEditor.PhysicalCaretRow

    mov esi D$SrcEditor.SourceEnd | add esi 400 | mov edi esi      ; 400 is security 13/10/...
    mov ecx esi | sub ecx D$SrcEditor.CurrentWritingPos | inc ecx

    mov eax ebx

    cmp al tab | jne L1>
        cmp D$CfgData.TabSpacesSize 1 | jne L2>
L1:         inc edi
            std
                rep movsb | stosb
            cld
            mov ebx 1 | jmp L3>

L2:     mov ebx D$CfgData.TabSpacesSize | add edi ebx
        std
          rep movsb | mov al ' ', ecx ebx | rep stosb
        cld

L3: add D$SrcEditor.SourceLen ebx | add D$SrcEditor.CurrentWritingPos ebx | add D$SrcEditor.SourceEnd ebx

    mov eax D$SrcEditor.ColumnsPerLine

    cmp D$SrcEditor.CaretRow  eax | jae L4>
    add D$SrcEditor.CaretRow ebx | jmp L9>

L4: AlignOn RIGHT_FEED ebx | add D$SrcEditor.RightScroll ebx | sub D$SrcEditor.CaretRow ebx | dec D$SrcEditor.CaretRow

L9: ret


UndoBlockCopy:
    mov D$BlockStartTextPtr ebx, D$BlockEndTextPtr ecx
    mov D$BlockInside &TRUE
    call UndoControlV
ret
____________________________________________________________________________________________
____________________________________________________________________________________________

[BACK 1, FORTH 0]

Proc ControlShiftZ: ; ControlZ
    Local @iCounter

    call KillDebugger D$DebugDialogHandle
    On eax = &IDNO, ExitP
;;
    If D$DebugDialogHandle <> 0
        call KillDebugger D$DebugDialogHandle | On eax = &IDNO, jmp L9>>
    End_If
;;
    ;mov ebx D$UndoPtr | cmp D$ebx+UndoTblRecord.FlagDis 0 | je L9>>   ; depend on flag > 0 > End
    mov ebx D$UndoPtr | On D$ebx+UndoTblRecord.FlagDis = 0, ExitP
    mov D$UndoPtr ebx

    If D$BpOnTable <> 0
        call AdjustBpTable, ACTION_REDO
        ;pushad
         ;   call AdjustBpTable, ACTION_REDO
        ;popad
    End_If

    call ReadUndoRecord
  ; >>> eax = RECORD_FLAG, ebx = RECORD_PARAM1, ecx = RECORD_PARAM2

    ..If eax = ACTION_INSERT
      ; RECORD_PARAM1 = Number of Chars // RECORD_PARAM2 = Char
        dec D$SrcEditor.CaretRow | sub D$SrcEditor.CurrentWritingPos ebx
        mov al cl
        ;mov ecx ebx
        mov D@iCounter ebx

        .Do
            push eax ; what a hell ?
            If al = CR
                call ReInsertSource | mov al LF | add D$UndoPtr Size_Of_UndoTblRecord
            End_If
            call ReInsertSource
            pop eax
            dec D@iCounter
        .Loop_Until D@iCounter = 0

    ..Else_If eax = ACTION_OVERWRITE
      ; RECORD_PARAM1 = Overwritten Char // RECORD_PARAM2 = New Char
        mov edi D$SrcEditor.CurrentWritingPos, B$edi cl

    ..Else_If eax = ACTION_DEL ; 'DoStoreCharDelete' <<< 'BackSpace" // 'StripOneChar'
      ; RECORD_PARAM1 = Char // RECORD_PARAM2 = BACK, or FORTH
        .If ecx = FORTH
            If B$SrcEditor.CurrentWritingPos = CR
                call StripBackSpace
                call StripBackSpace
                add D$UndoPtr Size_Of_UndoTblRecord
            Else
                call StripBackSpace
                dec D$SrcEditor.CurrentWritingPos
            End_If
        .Else
            call StripBackSpace
            dec D$SrcEditor.CurrentWritingPos
            mov eax D$SrcEditor.CurrentWritingPos | dec eax
            If B$eax = CR
                mov D$SrcEditor.CurrentWritingPos eax
                call StripBackSpace
                call SetCaret SrcEditor, D$SrcEditor.CurrentWritingPos
                add D$UndoPtr Size_Of_UndoTblRecord
            End_If
        .End_If

    ..Else_If eax = ACTION_BLOCKDELETE
        add ebx D$SrcEditor.SourceStart | add ecx D$SrcEditor.SourceStart
        mov D$BlockStartTextPtr ebx, D$BlockEndTextPtr ecx
        call WriteUndoBlockFileFromBlock | call UndoControlV
        mov ecx D$BlockEndTextPtr | sub ecx D$BlockStartTextPtr | inc ecx
        sub D$SrcEditor.CurrentWritingPos ecx | sub D$SrcEditor.CaretRow ecx

    ..Else_If eax = ACTION_BLOCKCOPY
        add ebx D$SrcEditor.SourceStart | add ecx D$SrcEditor.SourceStart
        call IncUndoFileName | call ReadUndoBlockFile
        mov eax D$UndoBlockLen | add D$SrcEditor.CurrentWritingPos eax | add D$SrcEditor.CaretRow eax

    ..Else_If eax = ACTION_DCBP
        mov D$BreakPointLocation ebx
        call SetBreakpoint

    ..Else_If eax = ACTION_DELDCBP
        mov D$BreakPointLocation ebx
        call DeleteBreakpoint

    ..End_If

    add D$UndoPtr Size_Of_UndoTblRecord

    call AskForRedraw

EndP


; Simplified 'InsertSource':

ReInsertSource:
    mov esi D$SrcEditor.SourceEnd | add esi 400 | mov edi esi      ; 400 is security 13/10/...
    mov ecx esi | sub ecx D$SrcEditor.CurrentWritingPos | inc ecx

L1: inc edi
    std
        rep movsb | stosb
    cld
    mov ebx 1 | jmp L3>

L3: add D$SrcEditor.SourceLen ebx | add D$SrcEditor.CurrentWritingPos ebx | add D$SrcEditor.SourceEnd ebx

    mov eax D$SrcEditor.ColumnsPerLine

    cmp D$SrcEditor.CaretRow  eax | jae L4>
    add D$SrcEditor.CaretRow ebx | jmp L9>
L4: push ebx
        AlignOn RIGHT_FEED ebx | add D$SrcEditor.RightScroll ebx | sub D$SrcEditor.CaretRow ebx | inc D$SrcEditor.CaretRow
    pop ebx

L9: ret


