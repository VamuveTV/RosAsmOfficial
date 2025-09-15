TITLE SourceClean_Functions

;;
    On this Title we have the routine to clean the sourec code when it is opened on the 1st time, or appended text,
    pasted it from clipboard etc.


    KillTrailingSpaces  CorrectCRLFs    KillTabs

    Cleaning functions related to clipboard:
        TextBlockCleaner

;;


_________________________________________________________________________________________________________________________________________

;;
 The Editor may let no use Spaces (between the end of text and CR/LF. This happend,
 for example when you enter blanks Lines on Indentations.

 The first time i applied it on RosAsm Source, it retrieved 15046 no use Spaces. This
 is to say less than 1 per cent of the Source. So, i do not implement it in the Menu,
 and as this is fast enough i implement it when opening a file.
 (OpenSourceOnly / OpenRosAsmPE).
;;

Proc KillTrailingSpaces:
    Local @Start

    ;call CorrectCRLFs CodeSource, SourceEnd, SourceLen
    call CorrectCRLFs SrcEditor.SourceStart, SrcEditor.SourceLen
    On eax = 0, ExitP

    mov esi D$SrcEditor.SourceStart
    mov edi esi
    mov edx esi | add edx eax | mov D$SrcEditor.SourceEnd edx
    mov ecx 0
    ;mov edx D$SourceEnd
    mov D@Start edi

    .While esi <= edx
        lodsb

        .If al = '"'
L0:         stosb | lodsb | cmp esi edx | jae L9>>
            cmp al '"' | jne L0<    ; Allow blank Lines in Data Text.

        .Else_If al = "'"
L0:         stosb | lodsb | cmp esi edx | jae L9>>
            cmp al "'" | jne L0<

        .Else_If al = ';'
            If D$esi-2 = MLC   ; (LF ; ; CR)
                Do
                    stosb | lodsb | cmp esi edx | je L9>
                Loop_Until D$esi-2 = MLC
            Else
L0:             stosb | lodsb | cmp al CR | jne L0<
                    jmp L1>
            End_If

        .Else_If al = CR
L1:         While B$edi-1 = ' '
                dec edi | dec D$SrcEditor.SourceLen | dec D$SrcEditor.SourceEnd
                inc ecx
            End_While

        .End_If

        stosb

    .End_While

L9: If B$edi-1 = CR
        mov B$edi LF
        inc edi
        mov eax edi | sub eax D@Start
        mov D$SrcEditor.SourceEnd edi
        mov D$SrcEditor.SourceLen eax
    End_If

    shr ecx 2 | add ecx 10 | mov eax CRLF2 | rep stosd

EndP
_________________________________________________________________________________________________________________________________________

; CheckCRLFs
; eax returns the size of the file after being modified
Proc CorrectCRLFs:
    Arguments @pStart, @pSrcLen
    Local @StartCode, @pEnd
    Uses esi, edi;, edx

    mov esi D@pStart | mov esi D$esi | mov D@StartCode esi
    ;mov edx D@pEnd  | mov edx D$edx
    mov eax D@pSrcLen | mov eax D$eax | mov D@pEnd esi | add D@pEnd eax
    xor eax eax
    On B$esi =  0, ExitP

    While esi < D@pEnd;edx
        ..If B$esi = CR
            If B$esi+1 = 0
                mov B$esi 0
                jmp L9>
            Else_If B$esi+1 <> LF
                mov B$esi+1 LF
                inc esi
            End_If
        ..Else_If B$esi = LF
            .If W$esi-2 = CRLF
                If B$esi+1 = 0
                    mov B$esi 0
                    jmp L9>
                Else_If_Or B$esi+1 = CR, B$esi+1 = LF
                    mov W$esi CRLF
                    inc esi
                ;Else
                 ;   mov B$esi CR
                End_If
            .End_If
        ..Else_If B$esi = 0
            jmp L9>
        ..End_If

        inc esi
    End_While

L9:

    mov edi D@pSrcLen
    mov eax esi | sub eax D@StartCode | mov D$edi eax

EndP

_________________________________________________________________________________________________________________________________________

Proc KillTabs:
    Arguments @SrcInput, @SrcLenght
    Uses esi, ecx

    mov esi D@SrcInput
    mov ecx D@SrcLenght

    .Do
         ; It may happens that old RosAsm sources (In the Spam era) contains also 0 in the middle of the source
         ; So, we replace with a space any Tabs or zeros that eventually exists in the middle of the source
        If_Or B$esi = tab, B$esi = 0
            mov B$esi ' '
        End_If
        inc esi
        dec ecx
    .Loop_Until ecx = 0
    ; we can´t zero the last byte, because the source code was duplicated to aadjust to the backup of title
    ; and also due to the security 0D0A added

EndP

_________________________________________________________________________________________________________________________________________


Proc TextBlockCleaner:
    Arguments @InputTxt, @TxtSize
    Uses esi, ecx

    mov esi D@InputTxt
    mov ecx D@TxtSize
    Do
        lodsb
        .If al = CR
            On B$esi <> LF, mov B$esi-1 ' '
            inc esi | dec ecx; | jecxz L9>
            If ecx =<s 0
                ExitP
            End_If
        .Else_If al = LF
            mov B$esi-1 ' '
        .Else_If al < ' '
            mov B$esi-1 ' '
        .Else_If al = 255      ;> 127
            mov B$esi-1 ' '
        .End_If
        dec ecx
    Loop_Until ecx = 0

EndP














































