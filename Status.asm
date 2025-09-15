TITLE Status
____________________________________________________________________________________________
____________________________________________________________________________________________

;                                   Status Bar Job.
;
; Mainly done by Pit (Peter Tuente).
____________________________________________________________________________________________
____________________________________________________________________________________________

[STATUSBAR_ID 999]

;[StatusbarHandle: D$ 0]
[StatusPartsPos: 0 100 200 300 400 500 600 700 800 900 1000]

[SbLine: B$ ? #256]

[SbLineTotalLineText: B$ ' Total Lines', 0
 SbLineOctetsText:       ' Bytes', 0
 SbLineModified:         'Modified', 0
 SbLineUnModified:       'Ready to Run', 0
 SbLineLinePos:          'Line: '
 SbLineLinePosNumber:    '           '
 SbLineRowPos:           'Row: '
 SbLineRowPosNumber:     '           '
 SbF9Off:                '[F9] Inspector Off', 0
 SbF9On:                 '[F9] Inspector On', 0 ]



; > input: eax = Number / edi = String Pointer

Proc FromBinaryToDecimalAscii:
    If eax = 0
        mov B$edi '0', B$edi+1 0 | ExitP
    Else
        mov ecx 10, edx 0-1
L0:     push edx | mov edx 0 | div ecx | cmp eax 0 | ja L0<
        mov al dl
L0:     add eax '0' | stosb | pop eax | cmp eax 0-1 | jne L0<
        mov al 0 | stosb
    End_If

EndP

____________________________________________________________________________________________

[PointZeroed: ?]

StatusBar:
    mov eax D$SrcEditor.CaretRowValue | shr eax 3 | add eax D$SrcEditor.RightScroll | mov D$StatusCol eax

  ; Name of the File, or of the TITLE:
    mov esi D$SrcEditor.CurrentTitle

    ..If esi <> 0
        On D$esi <> 'TITL', jmp L2>>

        While B$esi > ' ' | inc esi | End_While
        While B$esi = ' ' | inc esi | End_While
        mov edi esi
        While B$edi > ' ' | inc edi | End_While
        push D$edi, edi
            mov B$edi 0
            call 'USER32.SendMessageA' D$SrcEditor.StatusbarHandle, &SB_SETTEXT, 1, esi
        pop edi, D$edi
    ..Else
      ; eax: Simple flag for '.', because under some OS the .ext may be missing:
        mov eax &FALSE, B$PointZeroed &FALSE
        mov esi SaveFilter | On D$esi = 0, ret

        While B$esi <> 0 | inc esi | End_While
        While B$esi-1 <> '\'
            dec esi | On esi = SaveFilter, jmp L1>
            .If B$esi = '.'
                If B$PointZeroed = &FALSE
                    push D$esi, esi
                    mov B$esi 0
                    mov eax &TRUE, B$PointZeroed &TRUE
                End_If
            .End_If
        End_While
L1:     push eax
            call 'USER32.SendMessageA' D$SrcEditor.StatusbarHandle, &SB_SETTEXT, 1, esi
        pop eax
        If eax = &TRUE
            pop edi, D$edi
        End_If
    ..End_If
L2:
  ; Total Number of Sources Lines:
    mov edi SbLine
    C_call 'FastCRT.FormatStr' edi, {'%d Total Lines' 0}, D$TotalNumberOfLines
    mov B$edi+eax 0
    ;mov eax D$TotalNumberOfLines, edi SbLine | call FromBinaryToDecimalAscii
    ;mov esi SbLineTotalLineText | call SbLineAppend
    call 'USER32.SendMessageA' D$SrcEditor.StatusbarHandle, &SB_SETTEXT, 2, edi; SbLine

  ; Total Number of Bytes:
    mov eax D$SrcEditor.SourceEnd | sub eax D$SrcEditor.SourceStart
    C_call 'FastCRT.FormatStr' edi, {'%d Bytes' 0}, eax
    mov B$edi+eax 0
;    mov edi SbLine | call FromBinaryToDecimalAscii
;    mov esi SbLineOctetsText | call SbLineAppend
    call 'USER32.SendMessageA' D$SrcEditor.StatusbarHandle, &SB_SETTEXT, 3, edi;SbLine

  ; Line Pos:
    C_call 'FastCRT.FormatStr' edi, {'Line: %d' 0}, D$StatusLine
    mov B$edi+eax 0
    ;mov eax D$StatusLine, edi SbLineLinePosNumber | call FromBinaryToDecimalAscii
    call 'USER32.SendMessageA' D$SrcEditor.StatusbarHandle, &SB_SETTEXT, 4, edi;SbLineLinePos

  ; Row Pos:
    ;mov eax D$StatusCol, edi SbLineRowPosNumber | call FromBinaryToDecimalAscii
    C_call 'FastCRT.FormatStr' edi, {'Row: %d' 0}, D$StatusCol
    mov B$edi+eax 0
    call 'USER32.SendMessageA' D$SrcEditor.StatusbarHandle, &SB_SETTEXT, 5, edi;SbLineRowPos

  ; Source modified of ready to run:
    If B$ReadyToRun = &TRUE
        call 'USER32.SendMessageA' D$SrcEditor.StatusbarHandle &SB_SETTEXT 6 SbLineUnModified
    Else
        call 'USER32.SendMessageA' D$SrcEditor.StatusbarHandle, &SB_SETTEXT, 6, SbLineModified
    End_If
ret


[ModifiedRect: ? ? ? ?]
____________________________________________________________________________________________

[SbRECT: ScrollBarX: ?  ScrollBarY: ?  ScrollBarW: ?  ScrollBarH: ?]
;[ScrollWindowHandle: ?]
;[ScrollBarName: 'SCROLLBAR', 0]

Proc CreateScrollBar:

    call 'USER32.GetClientRect' D$hWnd ScrollBarX
    push D$ScrollBarW
        If D$CfgData.ToolBarWanted = &TRUE
            mov eax D$ToolBarPixelsHeight | add D$ScrollBarY eax | sub D$ScrollBarH eax
        End_If
        call 'USER32.GetSystemMetrics' &SM_CXVSCROLL | mov D$ScrollBarW eax
    pop ebx | sub ebx eax | mov D$ScrollBarX ebx
    mov eax D$SrcEditor.StatusBarHeight | sub D$ScrollBarH eax

    call 'USER32.CreateWindowExA' 0, EditClassName, &NULL,
                                  &WS_CHILD__&WS_VISIBLE__&WS_VSCROLL,
                                  D$ScrollBarX, D$ScrollBarY, D$ScrollBarW, D$ScrollBarH,
                                  D$hWnd, &NULL, D$hInstance, 0
    mov D$SrcEditor.ScrollWindowHandle eax

;call CalculateLinesPerPage

    call 'USER32.SetWindowLongA' D$SrcEditor.ScrollWindowHandle, &GWL_WNDPROC, ScrollBarProc

    ;call CalculateLinesPerPage
EndP









































































