TITLE Alternates
____________________________________________________________________________________________
____________________________________________________________________________________________
;;
                             Pre-Parser (Alternate syntaxes).
____________________________________________________________________________________________

 None of these routines change the lenght of Data. Except, perhaps ImplicitSize
 None checks for any Error; Error are holded by downward computations.

    BToBS           BToBS                   ByteToBS    BytePtrToBS
    ImplicitSize    BracketsToPPBrackets    DbToBS      EqualToEquates
    EQUToEquates    ReWriteBrackets

see also: IsItaReg
;;

Proc AlternatesPreParsers:
    Arguments @pInput, @pOutput, @pInputLenght
    Local @InputSrc, @SourceLenght
    Uses ecx, eax

    mov eax D@pInput | mov ecx D$eax | mov D@InputSrc ecx
    mov eax D@pInputLenght | mov ecx D$eax | mov D@SourceLenght ecx

    call BToBS D@InputSrc, D@SourceLenght
    call ByteToBS D@InputSrc, D@SourceLenght
    call BytePtrToBS D@InputSrc, D@SourceLenght
    call ImplicitSize D@pInput, D@pOutput, D@pInputLenght
    call BracketsToPPBrackets D@InputSrc, D@SourceLenght
    call DbToBS D@InputSrc, D@SourceLenght
    call EqualToEquates D@InputSrc, D@SourceLenght
    call EQUToEquates D@InputSrc, D@SourceLenght
    call ReWriteBrackets D@InputSrc, D@SourceLenght

EndP
____________________________________________________________________________________________


; For Pre-Parser analyzes, we turn '[...]' for Data and Equates into:

[PP_OPEN_DATA 20    PP_CLOSE_DATA 21    PP_OPEN_EQU 22    PP_CLOSE_EQU 23]

Proc BracketsToPPBrackets:
    Arguments @InputSrc, @SourceLength
    Local @SrcEnd
    Uses esi, ebx, ecx

    mov esi D@SourceLength | add esi D@InputSrc | mov D@SrcEnd esi
    mov esi D@InputSrc
    ;mov esi D$CodeSourceA, edx D$StripLen, cl 0 | add edx esi
    xor ecx ecx
    .While esi < D@SrcEnd
        ;xor ecx ecx

        ;...If al = ';' ; comments were already completelly removed in KillMultiLineComments
         ;   While al <> LF
          ;      lodsb | cmp esi D@SrcEnd | ja L9>>
           ; End_While
        ...If B$esi = "'"
            call GetStatementlenghtEx esi, "'" | add esi eax
            inc esi
        ...Else_If B$esi = '"'
            call GetStatementlenghtEx esi, '"' | add esi eax
            inc esi
        ...Else_If B$esi = '['

            mov ebx esi
            ; jump over possible leading spaces
            While B$ebx = ' ' | inc ebx | End_While
            ; go to end of first word
            While B$ebx > ' ' | inc ebx | End_While

            ..If B$ebx-1 = ':'
                mov B$esi PP_OPEN_DATA
                mov cl PP_OPEN_DATA
            ..Else   ; ( B$ebx = ' ' )
                ; Verify no [Symbol : (>Data) // CR/| (>Macro)
                While B$ebx = ' ' | inc ebx | End_While
                If B$ebx = ':'
                    mov B$esi PP_OPEN_DATA
                    mov cl PP_OPEN_DATA
                Else_If_Or B$ebx = CR, B$ebx = '|'
                Else
                    mov B$esi PP_OPEN_EQU
                    mov cl PP_OPEN_EQU
                End_If
                ; case of Macro (not used actually here...).
            ..End_If
            inc esi
        ...Else_If B$esi = ']'
            If cl = PP_OPEN_DATA
                mov B$esi PP_CLOSE_DATA
            Else_If cl = PP_OPEN_EQU
                mov B$esi PP_CLOSE_EQU
            End_If
            inc esi
            xor ecx ecx
        ...Else
            inc esi
        ...End_If

    .End_While

EndP

; Turns "DD / DW / DB"   into:   "D$ / W$ / B$":

Proc DbToBS:
    Arguments @InputSrc, @SourceLength
    Local @SrcEnd
    Uses edi, ecx

    mov edi D@SourceLength | add edi D@InputSrc | mov D@SrcEnd edi
    mov edi D@InputSrc
    ..While edi < D@SrcEnd
        call FastStrNchr edi, PP_OPEN_DATA, D@SourceLength
        ..If eax <> 0
            mov edi eax | inc edi
            .While B$edi <> PP_CLOSE_DATA
                mov eax D$edi | or eax 020202020
                .If B$edi = '"'
                    call GetStatementlenghtEx edi, '"' | add edi eax
                    On edi >= D@SrcEnd, ExitP
                .Else_If B$edi = "'"
                    call GetStatementlenghtEx edi, "'" | add edi eax
                    On edi >= D@SrcEnd, ExitP
                .Else_If eax = ' dd '
                    mov D$edi ' D$ '
                .Else_If eax = ' db '
                    mov D$edi ' B$ '
                .Else_If eax = ' dw '
                    mov D$edi ' W$ '
                .Else_If eax = ' dq '
                    mov D$edi ' Q$ '
                .Else_If eax = ' dr '
                    mov D$edi ' R$ '
                .Else_If eax = ' df '
                    mov D$edi ' F$ '
                .Else_If eax = ' dt '
                    mov D$edi ' T$ '
                .End_If
                inc edi
                On edi >= D@SrcEnd, ExitP
            .End_While
        ..Else
            inc edi
        ..End_If
    ..End_While

EndP

; Replaces:  "One EQU 1"   by:   "One     1":

Proc EQUToEquates:
    Arguments @InputSrc, @SourceLength
    Local @SrcEnd
    Uses edi, ecx

    mov edi D@SourceLength | add edi D@InputSrc | mov D@SrcEnd edi
    mov edi D@InputSrc
    ..While edi < D@SrcEnd
        call FastStrNchr edi, PP_OPEN_EQU, D@SourceLength
        ..If eax <> 0
            mov edi eax | inc edi
            .While B$edi <> PP_CLOSE_EQU
                mov eax D$edi | or eax 020202020
                .If B$edi = '"'
                    call GetStatementlenghtEx edi, '"' | add edi eax
                    On edi >= D@SrcEnd, ExitP
                .Else_If B$edi = "'"
                    call GetStatementlenghtEx edi, "'" | add edi eax
                    On edi >= D@SrcEnd, ExitP
                .Else_If eax = ' equ'
                    mov al B$edi+4 | or al 020
                    On al = ' ', mov D$edi '    '
                .End_If
                inc edi
                On edi >= D@SrcEnd, ExitP
            .End_While
        ..Else
            inc edi
        ..End_If
    ..End_While
EndP

; Replaces:  "One = 1"   by:   "One   1":

Proc EqualToEquates:
    Arguments @InputSrc, @SourceLength
    Local @SrcEnd
    Uses edi, ecx

    mov edi D@SourceLength | add edi D@InputSrc | mov D@SrcEnd edi
    mov edi D@InputSrc
    ..While edi < D@SrcEnd
        call FastStrNchr edi, PP_OPEN_EQU, D@SourceLength
        ..If eax <> 0
            mov edi eax | inc edi
            .While B$edi <> PP_CLOSE_EQU
                .If B$edi = '"'
                    call GetStatementlenghtEx edi, '"' | add edi eax
                    On edi >= D@SrcEnd, ExitP
                .Else_If B$edi = "'"
                    call GetStatementlenghtEx edi, "'" | add edi eax
                    On edi >= D@SrcEnd, ExitP
                .Else_If_And B$edi-1 = ' ', B$edi = '=', B$edi+1 = ' '
                    mov B$edi ' '
                .End_If
                inc edi
                On edi >= D@SrcEnd, ExitP
            .End_While
        ..Else
            inc edi
        ..End_If
    ..End_While

EndP

; Simple replace of 'Byte Ptr[Value]' by:
;                   'B$       Value '

Proc BytePtrToBS:
    Arguments @InputSrc, @SourceLength
    Local @SrcEnd
    Uses esi, edx, ebx

    mov esi D@SourceLength | add esi D@InputSrc | mov D@SrcEnd esi
    mov esi D@InputSrc

    .While esi < D@SrcEnd

        mov eax D$esi, bl B$esi+4 | or eax 020202020 | or bl 020
        xor edx edx
        .If B$esi = '"'
            call GetStatementlenghtEx esi, '"' | add esi eax
            inc esi
        .Else_If B$esi = "'"
            call GetStatementlenghtEx esi, "'" | add esi eax
            inc esi
        .Else_If eax = 'byte'
            mov dx 'B$'
            call BytePTRToBSInternal esi, D@SrcEnd, edx, 0
            inc esi
        .Else_If_And eax = 'dwor', bl = 'd'
            mov dx 'D$'
            call BytePTRToBSInternal esi, D@SrcEnd, edx, 1
            inc esi
        .Else_If eax = 'word'
            mov dx 'W$'
            call ByteToBSInternal esi, D@SrcEnd, edx, 0
            inc esi
        .Else_If_And eax = 'qwor', bl = 'd'
            mov dx 'Q$'
            call BytePTRToBSInternal esi, D@SrcEnd, edx, 1
            inc esi
        .Else_If eax = 'real'
            mov dx 'R$'
            call BytePTRToBSInternal esi, D@SrcEnd, edx, 0
            inc esi
        .Else_If_And eax = 'floa', bl = 't'
            mov dx 'F$'
            call BytePTRToBSInternal esi, D@SrcEnd, edx, 1
            inc esi
        .Else_If_And eax = 'tbyt', bl = 'e'
            mov dx 'T$'
            call BytePTRToBSInternal esi, D@SrcEnd, edx, 1
            inc esi
        .Else_If_And eax = 'twor', bl = 'd'
            mov dx 'T$'
            call BytePTRToBSInternal esi, D@SrcEnd, edx, 1
            inc esi
        .Else_If_And eax = 'owor', bl = 'd'
            mov dx 'O$'
            call BytePTRToBSInternal esi, D@SrcEnd, edx, 1
            inc esi
        .Else_If_And eax = 'xwor', bl = 'd'
            mov dx 'X$'
            call BytePTRToBSInternal esi, D@SrcEnd, edx, 1
            inc esi
        .Else
            inc esi
        .End_If

    .End_While

EndP

Proc BytePTRToBSInternal:
    Arguments @InputSrc, @SrcEnd, @Token, @ByteToAdd
    Uses esi, edx, ebx

    mov esi D@InputSrc
    mov edx D@Token

    ...If_Or B$esi-1 = ' ', B$esi-1 = ','
        mov eax esi | add esi 4 | add esi D@ByteToAdd
        ..If B$esi = ' '
            While B$esi = ' '
                inc esi | On esi > D@SrcEnd, ExitP
            End_While
            dec esi
            mov ebx D$esi | or ebx 020202020
            .If ebx = ' ptr'
                add esi 4
                While B$esi = ' '
                    inc esi | On esi > D@SrcEnd, ExitP
                End_While
                If B$esi = '['
                    mov W$eax dx | add eax 2
                    While B$eax <> '['
                        mov B$eax ' ' | inc eax | On B$eax = CR, ExitP
                    End_While
                    mov B$eax ' '
                    While B$eax <> ']'
                        inc eax | On B$eax = CR, ExitP
                    End_While
                    mov B$eax ' '
                End_If
            .End_If
        ..End_If
    ...End_If

EndP


; Simple replace of 'Byte [Value]' by:
;                   'B$    Value '

Proc ByteToBS:
    Arguments @InputSrc, @SourceLength
    Local @SrcEnd
    Uses esi, edx, ebx

    mov esi D@SourceLength | add esi D@InputSrc | mov D@SrcEnd esi
    mov esi D@InputSrc

    .While esi < D@SrcEnd

        mov eax D$esi, bl B$esi+4 | or eax 020202020 | or bl 020
        xor edx edx
        .If B$esi = '"'
            call GetStatementlenghtEx esi, '"' | add esi eax
            inc esi
        .Else_If B$esi = "'"
            call GetStatementlenghtEx esi, "'" | add esi eax
            inc esi
        .Else_If eax = 'byte'
            mov dx 'B$'
            call ByteToBSInternal esi, D@SrcEnd, edx, 0
            inc esi
        .Else_If_And eax = 'dwor', bl = 'd'
            mov dx 'D$'
            call ByteToBSInternal esi, D@SrcEnd, edx, 1
            inc esi
        .Else_If eax = 'word'
            mov dx 'W$'
            call ByteToBSInternal esi, D@SrcEnd, edx, 0
            inc esi
        .Else_If_And eax = 'qwor', bl = 'd'
            mov dx 'Q$'
            call ByteToBSInternal esi, D@SrcEnd, edx, 1
            inc esi
        .Else_If eax = 'real'
            mov dx 'R$'
            call ByteToBSInternal esi, D@SrcEnd, edx, 0
            inc esi
        .Else_If_And eax = 'floa', bl = 't'
            mov dx 'F$'
            call ByteToBSInternal esi, D@SrcEnd, edx, 1
            inc esi
        .Else_If_And eax = 'tbyt', bl = 'e'
            mov dx 'T$'
            call ByteToBSInternal esi, D@SrcEnd, edx, 1
            inc esi
        .Else_If_And eax = 'twor', bl = 'd'
            mov dx 'T$'
            call ByteToBSInternal esi, D@SrcEnd, edx, 1
            inc esi
        .Else_If_And eax = 'owor', bl = 'd'
            mov dx 'O$'
            call ByteToBSInternal esi, D@SrcEnd, edx, 1
            inc esi
        .Else_If_And eax = 'xwor', bl = 'd'
            mov dx 'X$'
            call ByteToBSInternal esi, D@SrcEnd, edx, 1
            inc esi
        .Else
            inc esi
        .End_If

    .End_While

EndP

Proc ByteToBSInternal:
    Arguments @InputSrc, @SrcEnd, @Token, @ByteToAdd
    Uses esi, edx

    mov esi D@InputSrc
    mov edx D@Token

    ..If_Or B$esi-1 = ' ', B$esi-1 = ','
        mov eax esi | add esi 4 | add esi D@ByteToAdd
        While B$esi = ' '
            inc esi | On esi > D@SrcEnd, ExitP
        End_While
        .If B$esi = '['
            mov W$eax dx | add eax 2
            While B$eax <> '['
                mov B$eax ' ' | inc eax | On B$eax = CR, ExitP
            End_While
            mov B$eax ' '
            While B$eax <> ']'
                inc eax | On B$eax = CR, ExitP
            End_While
            mov B$eax ' '
        .End_If
    ..End_If

EndP


; Replaces  mov eax [ebx]  by  mov eax D$ebx. It never changes the Source size because
; "mov eax [ebx]"  and  "mov eax D$ebx" are same text length.

Proc ImplicitSize:
    Arguments @pInput, @pOutput, @pInputLenght
    Local @OutputStart, @StringEnd
    Uses esi, edi

    mov eax D@pInput | mov esi D$eax
    mov eax D@pInputLenght | mov edi D$eax | add edi esi | mov D@StringEnd edi
    mov eax D@pOutput | mov edi D$eax | mov D@OutputStart edi

    .While esi < D@StringEnd
        .If B$esi = '"'
            call CopyStatementEx esi, edi, '"' | add esi eax | add edi eax
            movsb
        .Else_If B$esi = "'"
            call CopyStatementEx esi, edi, "'" | add esi eax | add edi eax
            movsb
        .Else_If B$esi = '['
            ;inc esi ; skip 1st '['
            call ImplicitSizeInternal esi, edi
            add edi eax | add esi eax
            ;inc esi ; skip previous ']'
        .Else
            movsb
        .End_If
     .End_While

    mov eax edi | sub eax D@OutputStart
    mov edi D@pInputLenght | mov D$edi eax ; save new lenght to buffer
    ; and switch. Copy the output contents to input and vice-versa.
    call ExchangPointers D@pInput, D@pOutput

EndP

; eax returns he total copied bytes in edi

Proc ImplicitSizeInternal:
    Arguments @InputSrc, @OutputSrc
    Uses ebx, ecx, esi, edi

    mov esi D@InputSrc
    mov edi D@OutputSrc

    mov ebx esi | dec ebx
    ...If_Or B$ebx = ' ', B$ebx = ','

        .Do
            Do
                dec ebx
            Loop_Until B$ebx <> ' '
        .Loop_Until B$ebx <> ','

        mov D$OneOperandwBit 0FF
        ..If B$ebx > ' ' ; mov eax [ebx]
            dec ebx
            ; Search start of 'eax'
            While B$ebx > ' ' | dec ebx | End_While
            .If B$ebx = ' '
                inc ebx
                call ImplicitSizeRegCheck ebx
                If D$OneOperandwBit <> 0FF
                    ;lea eax D@pCurInput | mov D$eax esi
                    ;lea ecx D@pCurOutput | mov D$ecx edi
                    inc esi ; skip '['
                    call ImplicitSizeOperandCheck esi, edi, D$OneOperandwBit
                    ;mov esi D@pCurInput
                    ;mov edi D@pCurOutput
                    ExitP
                End_If
            .End_If

            While B$ebx <> ']'
                inc ebx
                If B$ebx = CR
                    movsb | mov eax 1 | ExitP
                End_If
            End_While

            inc ebx
            If B$ebx <> ' '
                movsb | mov eax 1 | ExitP
            End_If

            While B$ebx = ' '
                inc ebx
            End_While

            call ImplicitSizeRegCheck ebx
            If D$OneOperandwBit = 0FF
                movsb
            Else
                ;lea eax D@pCurInput | mov D$eax esi
                ;lea ecx D@pCurOutput | mov D$ecx edi
                inc esi ; skip '['
                call ImplicitSizeOperandCheck esi, edi, D$OneOperandwBit
                ExitP
                ;mov esi D@pCurInput
                ;mov edi D@pCurOutput
            End_If
        ..Else
            movsb
        ..End_If
    ...Else
        movsb
    ...End_If

    mov eax 1 ; only 1 byte to add

EndP

Proc ImplicitSizeRegCheck:
    Arguments @InputSrc
    Structure @TmpStringBuff 256, @TmpStringBuffData1Dis 0
    Uses edi, esi, ecx, edx, ebx, eax

    call 'RosMem.FastZeroMem' D@TmpStringBuff, 256

    mov esi D@InputSrc
    mov edi D@TmpStringBuff
    xor ecx ecx
    While B$esi > ' '
        movsb | and B$edi-1 00_1101_1111 ; upper case
        On ecx >= 256, ExitP
    End_While   ; wanted for
    mov B$edi Space
    mov esi D@TmpStringBuff
    call IsItaReg ; IsItaReg

EndP

; eax returns he total copied bytes in edi
Proc ImplicitSizeOperandCheck:
    Arguments @InputSrc, @OutputSrc, @OperandwBitType
    Uses esi, edi

    ;mov eax D@pInputSrc | mov esi D$eax
    ;mov eax D@pOutputSrc | mov edi D$eax
    mov esi D@InputSrc
    mov edi D@OutputSrc

    ..If D@OperandwBitType = ByteSize
        ;mov ax 'B$' | stosw
        mov W$edi 'BS' | add edi 2
    ..Else_If D@OperandwBitType = WordSize
        ;mov ax 'W$' | stosw
        mov W$edi 'WS' | add edi 2
    ..Else_If D@OperandwBitType = DoubleSize
        ;mov ax 'D$' | stosw
        mov W$edi 'DS' | add edi 2
    ..Else
        movsb | jmp L2>
        ;mov eax D@pInputSrc | mov D$eax esi
        ;mov eax D@pOutputSrc | mov D$eax edi
        ;ExitP
    ..End_If
    ;inc esi
    Do
    ;While B$esi <> ']'
        If B$esi <= CR
            movsb | jmp L2>
         ;   mov eax D@pInputSrc | mov D$eax esi
          ;  mov eax D@pOutputSrc | mov D$eax edi
            ;ExitP
        End_If
        movsb
    ;End_While
    Loop_Until B$esi = ']'
    ;inc esi

L2:
    ;mov eax D@pInputSrc | mov D$eax esi
    ;mov eax D@pOutputSrc | mov D$eax edi
    sub edi D@OutputSrc | mov eax edi

EndP

Proc ImplicitSizeOperandCheck_Working:
    Arguments @pInputSrc, @pOutputSrc, @OperandwBitType
    Uses esi, edi

    mov eax D@pInputSrc | mov esi D$eax
    mov eax D@pOutputSrc | mov edi D$eax

    ..If D@OperandwBitType = ByteSize
        mov ax 'B$' | stosw
    ..Else_If D@OperandwBitType = WordSize
        mov ax 'W$' | stosw
    ..Else_If D@OperandwBitType = DoubleSize
        mov ax 'D$' | stosw
    ..Else
        movsb
        mov eax D@pInputSrc | mov D$eax esi
        mov eax D@pOutputSrc | mov D$eax edi
        ExitP
    ..End_If
    inc esi
    While B$esi <> ']'
        If B$esi <= CR
            movsb
            mov eax D@pInputSrc | mov D$eax esi
            mov eax D@pOutputSrc | mov D$eax edi
            ExitP
        End_If
        movsb
    End_While
    inc esi

    mov eax D@pInputSrc | mov D$eax esi
    mov eax D@pOutputSrc | mov D$eax edi

EndP


; Simple replace of 'B[Value]' by:
;                   'B$Value '
;                   'B [Value]' >>>

; CheckandKillPreParsers
Proc BToBS:
    Arguments @InputSrc, @SourceLength
    Local @SrcEnd
    Uses esi

    mov esi D@SourceLength | add esi D@InputSrc | mov D@SrcEnd esi
    mov esi D@InputSrc

    .While esi < D@SrcEnd
        .If B$esi = '"'
            call GetStatementlenghtEx esi, '"' | add esi eax
            inc esi
        .Else_If B$esi = "'"
            call GetStatementlenghtEx esi, "'" | add esi eax
            inc esi
        .Else_If B$esi = '['
            call ReplaceBToBSDataDelimiters esi
            inc esi
        .Else
            inc esi
        .End_If
    .End_While

EndP

Proc ReplaceBToBSDataDelimiters:
    Arguments @InputSrc
    Uses esi

    mov esi D@InputSrc
    dec esi
    While B$esi = ' '
        dec esi
    End_While
    ..If_Or B$esi-1 = ' ',  B$esi-1 = ','
        mov al B$esi | or al 020
        .If_Or al = 'd', al = 'b', al = 'w', al = 'b', al = 'q', al = 'r', al = 'f', al = 't', al = 'o', al = 'x'
            inc esi
            If B$esi = '['
                mov B$esi '$'
            Else
                mov B$esi '$'
                While B$esi <> '['
                    inc esi
                End_While
                mov B$esi ' '
            End_If
            While B$esi <> ']'
                inc esi
                On B$esi = CR, ExitP
            End_While
            mov B$esi ' '
        .End_If
    ..End_If

EndP

; Last routine:

Proc ReWriteBrackets:
    Arguments @InputSrc, @SourceLength
    Local @SrcEnd
    Uses esi

    mov esi D@SourceLength | add esi D@InputSrc | mov D@SrcEnd esi
    mov esi D@InputSrc

    .While esi < D@SrcEnd
        If B$esi = PP_OPEN_DATA
            mov B$esi '['
        Else_If B$esi = PP_CLOSE_DATA
            mov B$esi ']'
        Else_If B$esi = PP_OPEN_EQU
            mov B$esi '['
        Else_If B$esi = PP_CLOSE_EQU
            mov B$esi ']'
        End_If
        inc esi
    .End_While

EndP
_________________________________________________________________________________________________________________

































































