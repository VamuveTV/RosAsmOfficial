TITLE SearchNewFunctions



;;
    TITLE Search
;;




Proc StringSearchNew::
    Arguments @pSearchString

    mov B$ShiftBlockInside &FALSE, B$StringFound &TRUE

    On D$LenOfSearchedString = 0, ExitP
    mov D$BlockInside &FALSE

L0:
    mov edi D@pSearchString;SearchString
    mov esi edi
    mov edx D$LenOfSearchedString
    dec edx                                                     ; - first tested char
    If B$DownSearch = &TRUE
        mov ah B$edi | inc edi | mov ebx 1
    Else
        add edi edx | mov ah B$edi | dec edi | std | mov ebx 0-1; ebx > inc/dec edi in L4 loop
    End_If

    On B$CaseSearch = &FALSE, LowCase ah

    If D$NextSearchPos = 0
        mov esi D$SrcEditor.CurrentWritingPos
    Else
        mov esi D$NextSearchPos
        On esi > D$SrcEditor.SourceEnd, mov esi D$SrcEditor.CurrentWritingPos       ; case of massive block delete
    End_If

L2:
    cmp esi D$SrcEditor.SourceEnd | ja L8>>                               ; search for fitting first Char:
    cmp esi D$SrcEditor.SourceStart | jb L8>>
        lodsb | On B$CaseSearch = &FALSE, LowCase al
        cmp al ah | jne L2<

    ..If edx = 0                                                ; len = 1 > string found
        mov D$NextSearchPos esi
    ..Else
       mov ecx edx                                              ; first letter found:
       push eax, esi, edi
L4:      .If esi > D$SrcEditor.SourceEnd
             pop edi, esi, eax | jmp L8>>
         .Else_If esi < D$SrcEditor.SourceStart
             pop edi, esi, eax | jmp L8>>
         .Else
K0:          lodsb | mov ah al
             If B$SkipDashLines = &TRUE
                cmp ah '_' | je K0<
             End_If
K0:          mov al B$edi | add edi ebx
             If B$SkipDashLines = &TRUE
                cmp al '_' | je K0<
             End_If
             If B$CaseSearch = &FALSE
                LowCase ah
                LowCase al
             End_If
             If ah = al
                loop L4<
             Else
                 pop edi, esi, eax | jmp L2<<
             End_If
             mov D$NextSearchPos esi
         .End_If
L5:   pop edi, esi, eax
    ..End_If

    mov eax D$NextSearchPos                                 ; string found
    If B$DownSearch = &TRUE
        mov bl B$eax | dec eax | mov D$BlockEndTextPtr eax
        sub eax edx | mov D$SrcEditor.CurrentWritingPos eax | mov D$BlockStartTextPtr eax
        mov bh B$eax-1
    Else
        mov bl B$eax | inc eax | mov D$SrcEditor.CurrentWritingPos eax | mov D$BlockStartTextPtr eax
        mov D$NextSearchPos eax
        add eax edx | mov D$BlockEndTextPtr eax
        mov bh B$eax+1
    End_If

    .If B$WholeWordSearch = &TRUE
        mov al bl | call WordEdge
        If B$Edge = &TRUE
            mov al bh | call WordEdge
        End_If
        If B$Edge = &FALSE
            jmp L0<<
        End_If
    .End_If

    std
    mov D$BlockInside &TRUE, D$SrcEditor.RightScroll 0
;L6:
    Do
        lodsb; | cmp al LF | ja L6<
    Loop_Until al <= LF
    dec esi | mov ebx esi | add ebx 2                     ; for caret h. Pos. count
;L6:
    Do
        lodsb; | cmp al LF | ja L6<                              ; start printing 2 lines upper
    Loop_Until al <= LF
    dec esi
;L6:
    Do
        lodsb; | cmp al LF | ja L6<
    Loop_Until al <= LF
    add esi 2

    If esi >= D$SrcEditor.SourceStart
        mov D$SrcEditor.UpperLine esi
    Else
        move D$SrcEditor.UpperLine D$SrcEditor.SourceStart
    End_If

    call SetCaret SrcEditor, D$BlockEndtextPtr | jmp L9>

L8: cld
    If B$OnReplaceAll = &FALSE
        mov eax StringNotFound
        call MessageBox            ; if not found
        mov B$StringFound &FALSE
    End_If
    mov D$NextSearchPos 0

L9:
    cld
    On B$Disassembling = &FALSE, call AskForRedrawNow


EndP




















































