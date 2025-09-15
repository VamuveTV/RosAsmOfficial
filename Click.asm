TITLE Click
 _______________________________________________________________________________________
 _______________________________________________________________________________________

;;
 
    Functions related to this.
    
    WordEdge    ShowEquate  RightClick  InternalRightClick
 
 
 Not used:
 ViewClickedNumber2
 
;;



;;
 Search feature by right-clicking on text: We search for main Labels, macros or
 equates declarations, data declarations. This is to say that, if we are inside
 square brackets, any fitting first word, or odd word, or ':' ended word is good;
 if outside, only ':' ended words.
;;

[InsideText: ?  RCstart: ?  RCend: ?  DataDeclaration: ?    MacroDeclaration: ?]

;[OldEditData: ? #21]
;[PreviousSearch: ? #32]

;[OneWordChars: B$ '0123456789_abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ.' 0
; OneWordCharsLen: D$ len   Edge: B$ 0   OddWord: 0]

[Edge: B$ 0]
[BackAnyWhere: &TRUE]

________________________________________________________________________________________________________________________________


; WordEdge looks if a char is or not inside OneWordChars and tells if word edge or not.
; No more need to flag preservation, since we didn´t changed any flag on the new code which eventually was set on or off by caller

[WordEdgeTbl: D$ 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
              D$ 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 0, 0,
              D$ 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
              D$ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 1, 0, 0, 0,
              D$ 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1,
              D$ 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
              D$ 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
              D$ 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
              D$ 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
              D$ 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
              D$ 1, 1, 1, 1, 1, 1]

;;
    A complete review of wordedge function. Now we use a table to find the chars related to a wordedge.
    Chars from "0123456789_abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ." are flagged as &FALSE (0)
    Otherwise, they are flagged as &TRUE (1).
    The table is simply a set of 256 dwords used as a mask, where each dword represents the position/value of
    a byte (char in our case). So, if eax contains the letter 'A', we will look at the position (65 = 041 in hexa)
    since 65 is the value of char 'A' and so on.
;;

Proc WordEdge:
    Uses eax

    movzx eax al
    mov eax D$WordEdgeTbl+eax*4
    mov B$Edge al

EndP


Proc WordEdgeNew:
    Arguments @Input

    mov eax D@Input
    movzx eax B$eax;al
    mov eax D$WordEdgeTbl+eax*4
    ;mov B$Edge al

EndP
________________________________________________________________________________________________________________________________

Proc ShowEquate:
    Arguments @hWndMain, @pEquateName, @EquateValue
    Structure @TmpString 128, @pStringStartDis 0
    Uses ecx, edx, edi

    mov edi D@TmpString
    C_call 'FastCRT.FormatStr' edi, {B$ "%s = 0x%xh (%d)", 0}, D@pEquateName, D@EquateValue, D@EquateValue
    mov B$edi+eax 0
    call 'USER32.MessageBoxA' D@hWndMain, D@TmpString, {B$ 'Win Equate Value', 0}, &MB_SYSTEMMODAL

EndP
________________________________________________________________________________________________________________________________

;;
 I suppress OdWord testing for Equates pointing because it is much difficult work for
 NOP: Usually Equates are defined BEFORE they are used. A wrong pointing could only
 append if user define some Equate AFTER reusing it in Equates definitions (???!!!).
 Good for him!
;;

[PossibleWinApi: B$ ?   PossibleOpCode: ?   LocalSymbol: ?] [NumberDashLines: ?]

RightClick: ; 'InternSearch'
    mov B$ShiftBlockInside &FALSE

    push D$BlockInside
        call LeftButtonSimulation
        call LeftButtonUp
        mov eax D$SrcEditor.CurrentWritingPos
    pop D$BlockInside

    If_And D$BlockInside = &TRUE, eax >= D$BlockStartTextPtr, eax <= D$BlockEndTextPtr

        call RightClickOnBlock
        ret

    End_If

    call LeftButtonSimulation
    call LeftButtonUp
    call AskForRedraw
;;
    ; Save all 'EditData's is no longer needed
    mov eax EditDataEnd | sub eax EditData
    call 'RosMem.FastMemcpy' OldEditData, EditData, eax
;;

    mov esi D$SrcEditor.CurrentWritingPos

  ; Special Selections cases when Clicking exactely on '"' or '[':
    If B$esi = '"'
        call SelectDoubleQuotedText | ret
    Else_If B$esi = '['
        call SelectDataBlock | ret
    End_If

  ; Is it a Right-Click on 'blank' area for simply routing back?
  ; Or on a DashLine >>> do nothing.
    ;mov al B$esi
    If B$esi = '_'
        On B$esi+1 = '_', ret
        On B$esi-1 = '_', ret
    End_If

    ;call WordEdge
    call WordEdgeNew esi

    ;..If B$Edge <> &FALSE
    ..If eax = &TRUE;<> &FALSE
        .If B$esi <= ' '
            ;jmp BlankRightClick
            On B$BackAnyWhere = &TRUE, call BackClick | ret
        .Else_If B$esi = '&'
          ; '&' not considered in the WordEdge Routine, but valid here for Win32 Equates
        .Else
          ; Abort on alien Char that could be found, for example, in Strings:
            ret
        .End_If
    ..End_If

    mov B$PossibleWinApi &FALSE
    call InternalRightClick esi

ret
___________________________________________________________________________________________________________________________

[NewWinEquateLenght: ?]
[EquateFound: ?]
; Reused by 'SearchFromTreeListBox' and the Debugger 'DataView_ShowDeclaration':
; Note: Consider using the ColorMap to perform this seacrh thing. It maybe faster to locate if we are inside comments, brackets etc
; SEE ALSO SimpleStringCompare
; See Also urgent: SearchStartOfLine
Proc InternalRightClick:: ; 'InternSearch'
    Arguments @Input
    Local @FirstChar, @PrevEdge, @pSecondChar, @SrcEnd, @StringLenght,
          @pFirstChar, @StringLenghtFull, @ComparedSize
    Uses esi, edx, ecx

    mov B$InsideMLC &FALSE, B$InsideComment &FALSE

    mov esi D@Input

    ; Go to start of Clicked word:
    call GetWordEdgeStart esi | mov esi eax

    ; esi now points to the start of the word edge

    inc esi ; Skip start of word edge and point to the 1st char

    ; Special case for Numbers:
    call HandleNumbers esi
    On eax = 0, ExitP

    ; Special case of Tag Comment:
    call HandleTag esi
    On eax = 0, ExitP

    ; To differenciate for example a Click on 'mov' (if 'mov' is a Macro) from '[mov | ...':
    mov ebx esi
    dec ebx ; ebx now points back to the 1st edge char
    call HandlePossibleOpcode ebx
    mov D$PossibleOpCode eax

    ; Special case for OS Equates, plus, take care of Strings Delimiters for Api calls:
    call HandleEquates ebx
    On eax = 0, ExitP

    call HandlePossibleApi ebx
    mov D$PossibleWinApi eax

    ; First Char, Low Case into ah:
    mov D@pFirstChar esi
    movzx eax B$esi | or al 32 | mov D@FirstChar eax

    ; edx > second char (> edi)
    inc esi | mov D@pSecondChar esi

    ; Search for end of Clicked word:
    call GetWordEdgeEnd D@pFirstChar
    ; lenght of our string
    sub eax D@pFirstChar | mov D@StringLenghtFull eax

    ; validate size of the pattern
    If eax <s= 0
        ExitP
    Else_If_And eax <= 1, B$esi-1 <= '9' ; a isolated char cannot start with a number or invalid chars
        ExitP
    End_If
    ; lenght of the pattern - 1 .
    dec eax
    mov D@StringLenght eax

    ; Now, edi (edx) > start+1 of right clicked word; ebx = lenght-1. Search maching Symbol:
    mov esi D$SrcEditor.SourceStart
    mov ecx D$SrcEditor.SourceLen | mov D@SrcEnd esi | add D@SrcEnd ecx
    mov B$InsideBracket &FALSE
    mov B$InsideComment &FALSE

    ; this routine is similar to InternSearch
;L1:
    .While esi < D@SrcEnd
        movzx eax B$esi | or al 32
        .If eax = D@FirstChar
            If esi = D@pFirstChar ; if we are at th same address of the pattern, jump over the full string (including the endin edge, since we already founf it)
                add esi D@StringLenghtFull
                inc esi ; and skip the edge
            Else
                call HandlePossibleMatch esi, D@StringLenghtFull, D@pFirstChar, D@StringLenght, D@FirstChar
                On eax = 0, ExitP ; we found our text, no need to continue further. Jmp over
                mov esi eax
            End_If
        .Else_If B$esi = ';' ;   B$InsideComment = &TRUE
            If D$esi-1 = MLC
                call SkipMultilineBlock esi, D@SrcEnd | add esi eax
            Else
                call SkipSingleLineBlock esi, D@SrcEnd | add esi eax
            End_If
        .Else_If B$esi = "'"
            ; see InternSearch
            call SkipSingleLineText esi, D@SrcEnd
            add esi eax
        .Else_If B$esi = '"'
            call SkipMultiLineText esi, D@SrcEnd
            add esi eax
        .Else_If B$esi = '['
            inc esi ; skip '['
            call ScaningBracket esi, InsideBracket, DataDeclaration, MacroDeclaration, MacroNamePointer
            mov esi eax
            If B$esi = ' '
                call SkipSpaces esi, D@SrcEnd
                add esi eax
            End_If
        .Else_If B$esi = ']'
            mov B$InsideBracket &FALSE, B$DataDeclaration &FALSE, B$MacroDeclaration &FALSE
            inc esi
        .Else_If B$esi = '|'
            mov B$InsideBracket &FALSE
            inc esi
        .Else_If B$esi = ':'
            mov B$DataDeclaration &TRUE
            inc esi
        .Else
            inc esi
        .End_If
    .End_While

    call RightClickSrcApi D@FirstChar, D@pSecondChar, D@StringLenght, D@StringLenghtFull

EndP
________________________________________________________________________________________________________________________________

Proc HandlePossibleMatch:
    Arguments @Input, @StringLenghtFull, @pFirstChar, @StringLenght, @FirstChar
    Local @ComparedSize
    Uses esi

    mov esi D@Input

    lea eax D$esi-1 ; see if previous char is a edge
    call WordEdgeNew eax
    ..If eax = &TRUE
;        movzx eax B$Edge | mov D@PrevEdge eax
        mov D$NumberDashLines 0
        ; error here when trying to find function names. Ex: clickin on Winmain won´ go to Proc WinMain. see: F:\HD1_Fino\BackupHD IDE - ok\RosAsm\RosAsm\Examples\ImageView\Final2a - Copia.exe
        lea eax D@ComparedSize
        call RightClickStringCompare D@StringLenghtFull, D@pFirstChar, esi, eax;NumberDashLines
        .If eax = &TRUE;MACRO_CHECK
            call RightClickCheckMacro esi, D$MacroDeclaration, D$MacroNamePointer, D$DataDeclaration, D@ComparedSize
            If eax = &TRUE
                call RightClickFoundMacro esi, D@StringLenght, D@FirstChar
                xor esi esi
                ;ExitP
            Else
                add esi D@ComparedSize
            End_If
        .Else
            add esi D@ComparedSize
        .End_If
    ..Else
        inc esi
    ..End_If

    mov eax esi

EndP
________________________________________________________________________________________________________________________________

Proc HandlePossibleOpcode:
    Arguments @Input

    mov eax D@Input
    While B$eax = ' ' | dec eax | End_While

    If B$eax = '['
        mov eax &TRUE
    Else
        xor eax eax
    End_If

EndP
________________________________________________________________________________________________________________________________

Proc HandlePossibleApi:
    Arguments @Input

    mov eax D@Input
    If_Or B$eax = "'", B$eax = "'"
        mov eax &TRUE
    Else
        xor eax eax
    End_If

EndP
________________________________________________________________________________________________________________________________

Proc HandleEquates:
    Arguments @Input
    Local @EquateValue, @EquateSize
    Structure @OutputString 256, @OutputString.Data1Dis 0
    Uses esi, ecx, edi

    mov esi D@Input
    If B$esi = '&'
        ; see here if it is ok
        inc esi
        lea eax D@EquateValue
        lea ecx D@EquateSize
        call NewGetEquates esi, D@OutputString, ecx, eax, D$NewWinEquatesMem
        If eax = &TRUE
            call ShowEquate D$hwnd, D@OutputString, D@EquateValue
            xor eax eax
            ExitP
        End_If
    End_If
    mov eax D@Input

EndP
________________________________________________________________________________________________________________________________

Proc HandleTag:
    Arguments @Input

    mov eax D@Input
    mov eax D$eax | or eax 020202020
    .If eax = 'tag '
        dec eax
        call IsItTag eax
        If eax = &TRUE;, jmp TagParser
            mov eax D@Input | dec eax
            call TagParser eax
            xor eax eax
            ExitP
        End_If
    .End_If
    mov eax D@Input

EndP
________________________________________________________________________________________________________________________________

Proc HandleNumbers:
    Arguments @Input

    mov eax D@Input
    If_And B$eax >= '0', B$eax <= '9'
        ;inc eax
        call RightClickedNumber eax
        xor eax eax
    End_If

EndP
________________________________________________________________________________________________________________________________

Proc RightClickFoundMacro:
    Arguments @Input, @StringLenght, @FirstChar
    Uses esi, ecx, edx, ebx

    mov esi D@Input

    mov D$BlockStartTextPtr esi, D$RCstart esi                 ; RCstart/End used by
    add esi D@StringLenght | mov D$BlockEndTextPtr esi, D$RCend esi       ; 'BackClick'
    mov D$BlockInside &TRUE
    inc esi | mov D$SrcEditor.CurrentWritingPos esi

    ; search for start of line
    call SearchStartOfLine esi, D$SrcEditor.SourceStart
    mov ecx esi | sub ecx eax | On ecx <s 0, mov ecx 0; see here
    mov esi eax
;;
    std | mov ecx 0
;L5:
    Do
        lodsb | inc ecx
        ;cmp al LF | jne L5<
            ; search for start of line
    Loop_Until al = LF
    cld; | ;dec ecx
;;
    call StorePosInBackTable D$SrcEditor.UpperLine

    ; and set all needed
    ;add esi 2 | mov D$SrcEditor.UpperLine esi
    mov D$SrcEditor.UpperLine esi
    call UpOneLine SrcEditor.UpperLine, D$SrcEditor.SourceStart
    call UpOneLine SrcEditor.UpperLine, D$SrcEditor.SourceStart
    call UpOneLine SrcEditor.UpperLine, D$SrcEditor.SourceStart

  ; Would be a good thing... but doesn't work. The Block seems cleared by 'TryToMove'
  ; when it can't move any more upward... complicated... later...

  ;  call UpOneLine UpperLine D$CodeSource | call UpOneLine UpperLine D$CodeSource | call UpOneLine UpperLine D$CodeSource
  ;  call UpOneLine UpperLine D$CodeSource | call UpOneLine UpperLine D$CodeSource | call UpOneLine UpperLine D$CodeSource

    ; case user wish editing
    mov D$SrcEditor.CaretLine 3, D$SrcEditor.CaretRow ecx, D$SrcEditor.PhysicalCaretRow ecx
    call TryToMove D$SrcEditor.SourceStart, D$SrcEditor.SourceEnd
    mov D$SrcEditor.RightScroll 0 | call AskForRedraw

    If B$PossibleOpCode = &TRUE
        mov esi D$BlockStartTextPtr, ah B$esi, edx esi, ebx D$BlockEndTextPtr
        or ah 32 | inc edx | sub ebx esi
        ;@FirstChar
        movzx eax ah | mov D@FirstChar eax
        call SearchMneMonic D@FirstChar, edx, ebx
    End_If

L9:

EndP
________________________________________________________________________________________________________________________________

; the start of a edge can also be 0, 0D0A, space etc
Proc GetWordEdgeStart:
    Arguments @CurStringPos
    Uses esi

    mov esi D@CurStringPos
    Do
        ;movzx eax B$esi
        call WordEdgeNew esi
        dec esi
    Loop_Until eax = &TRUE
    inc esi
    mov eax esi

EndP
________________________________________________________________________________________________________________________________

; the end of a edge can also be 0, 0D0A, space etc
Proc GetWordEdgeEnd:
    Arguments @CurStringPos
    Uses esi

    mov esi D@CurStringPos
    ; Search for end of Clicked word:
    Do
        call WordEdgeNew esi
        inc esi
    Loop_Until eax = &TRUE
    dec esi
    mov eax esi

EndP
________________________________________________________________________________________________________________________________

Proc RightClickCheckMacro:
    Arguments @Input, @MacroDeclaration, @MacroNamePointer, @DataDeclaration, @ComparedSize
    Uses esi

    mov esi D@Input
    mov eax D@ComparedSize
    ..If_And B$MacroDeclaration = &TRUE, esi <> D$MacroNamePointer
        xor eax eax
    ..Else_if B$esi+eax = ':' ; Label?
        ;jmp L4>>
        mov eax &TRUE
    ..Else_If_And B$InsideBracket = &TRUE, B$DataDeclaration <> &TRUE
        .If B$MacroDeclaration = &FALSE
            call PairedEquate esi
            If B$ValidEquateOrMacro <> &FALSE
                ;jmp L4>>
                mov eax &TRUE
            Else
                xor eax eax
            End_If
        .Else
            mov eax &TRUE
            ;xor eax eax
        .End_If
    ..Else
        xor eax eax
    ..End_If

EndP
________________________________________________________________________________________________________________________________

;[MACRO_CHECK 0]
;[CHECK_L2 2]

;;
    RightClickStringCompare
        This function compares the string pointed by the user click and the string belonging to the source


    Return Values:
    TRUE if string matches
    FALSe if it don´t match
;;

;InternalRightClick2:
Proc RightClickStringCompare:
    Arguments @StringLenght, @pSecondChar, @ParsedSrc, @pComparedSize;NumberDashLines
    Uses ebx, ecx, edx, esi, edi

    mov esi D@ParsedSrc

    mov ebx D@pComparedSize
    mov ecx D@StringLenght
    mov edi D@pSecondChar

    .Do
        lodsb | mov ah B$edi | inc edi

        ; case insensitive comparison:
        If_And al >= 'A', al <= 'Z'
            or al 020
        End_If
        If_And ah >= 'A', ah <= 'Z'
            or ah 020
        End_If

        ; Edi is pointing to the clicked Word. Esi ---> Parsed Source:

        .If B$edi-1 <> '_'
            While B$esi-1 = '_'
                lodsb
                If_And al >= 'A', al <= 'Z'
                    or al 020
                End_If
                dec ecx | jz L1>
            End_While
        .End_If

        .If B$esi-1 <> '_'
            While B$edi-1 = '_'
                mov ah B$edi | inc edi
                If_And ah >= 'A', ah <= 'Z'
                    or ah 020
                End_If
                dec ecx | jz L1>
            End_While
        .End_If

        If ah <> al
            sub esi D@ParsedSrc | dec esi |  mov D$ebx esi
            xor eax eax | ExitP ; strings definitelly don´t match
        End_If

        dec ecx
    .Loop_Until ecx = 0

L1:
    ; strings1 matches with string2 (in the ParsedSrc), but
    ; we need to make sure, if thee´ no more data after ParsedSrc. Ex:
    ; String1 = Guga, String2 (ParsedSrc) = GugaNew
    call WordEdgeNew esi
    ;mov al B$esi | call WordEdge
    ;If B$Edge = &FALSE
    If eax = &FALSE
        sub esi D@ParsedSrc | mov D$ebx esi
        ;mov eax CHECK_L2 ; strings don´t match
        xor eax eax
    Else
        sub esi D@ParsedSrc | mov D$ebx esi
        ;mov eax MACRO_CHECK ; strings match
        mov eax &TRUE
    End_If

EndP
___________________________________________________________________________________________________________________________

; later remove ApiNameLenght and keep only ApiNameLenghtFull. This was a bug we have in the beginning that was causing the length
; to be 1 byte shorter due to the FirstChar thing. Same issue happened with ApiNameStart which does not starts at the 1st char

Proc RightClickSrcApi:
    Arguments @FirstChar, @ApiNameStart, @ApiNameLenght, @ApiNameLenghtFull

    .If B$PossibleWinApi = &TRUE
        call WinApiFirstPass D@ApiNameStart
    .Else
        mov B$MnemonicHelpFound &FALSE
        call SearchMneMonic D@FirstChar, D@ApiNameStart, D@ApiNameLenght ; Nothing found > it it a Mnemonic?
        If_And B$MnemonicHelpFound = &FALSE, D@ApiNameLenghtFull <= 4
            mov eax D@ApiNameStart | dec eax ; remove this crap later and replace it only with ApiNameStart
            call SearchForReg eax, D@ApiNameLenghtFull
        End_If
    .End_If

EndP

___________________________________________________________________________________________________________________________

Proc SearchForReg:
    Arguments @ApiNameStart, @ApiNameLenght
    Structure @TmpString 8, @TmpStringDataDis 0, @TmpStringDataExtraDis 4
    Uses edi

    xor eax eax
    ..If D@ApiNameLenght <= 4
        mov D@TmpStringDataDis 0
        mov D@TmpStringDataExtraDis 0
        call 'FastCRT.StringtoUpper' D@ApiNameStart, D@ApiNameLenght, D@TmpString
        .If eax <> 0
            call IsItaReg2 D@TmpString
            If eax <> 0
                call Help D$hwnd, CfgData.B_U_AsmName, {'Registers', 0}, ContextHlpMessage
            End_If
        .End_If
    ..End_If

EndP
____________________________________________________________________________________________

[ValidEquateOrMacro: ?]
;;
[LowSigns            31
    TextSign            30
;;

;;
  'PairedEquate' job is to make sure, for the Right-Click feature, that, the pointed
  word is really an Equate Declaration, and not an Evocation.
;;

; esi points to the Second Char of the pointed word.
Proc PairedEquate:
    Arguments @InputString
    Local @StringLenght, @pCodeSourceA, @CodeSourceA, @pCodeSourceB, @CodeSourceB
    Uses ecx, ebx, edx, esi, edi

    mov esi D@InputString

    While B$esi >= '0' | inc esi | End_While
    mov ecx 2
L0:
    While B$esi <> '[' | dec esi | inc ecx | End_While

    ; Case of '[' in Text or Comments:
    If esi > D$MacroNamePointer
        dec esi | inc ecx | jmp L0<
    End_If

    mov D@StringLenght ecx

    mov ecx D@StringLenght | shl ecx 1 ; double it just for safety
    mov D@pCodeSourceA 0 | lea eax D@pCodeSourceA
    call 'RosMem.VMemAlloc' eax, ecx
    mov D@CodeSourceA eax

    mov D@pCodeSourceB 0 | lea eax D@pCodeSourceB
    call 'RosMem.VMemAlloc' eax, ecx
    mov D@CodeSourceB eax

    ; The hotparsers routines, can point to a position before the start of the address.
    ; (in general a maximum of 2 bytes before) and also switch the memory address saved onto the local variables
    ; CodeSourceA and CodeSourceB
    ; Therefore we need only to adjust the starting point on each buffer to it be 4 bytes ahead
    ; No need toreadjust the pointers on exit, since VMemFree can handle the proper starting address of the loaded memory
    ; and delete it properly
    mov edi D@CodeSourceA | add edi 4 | mov D@CodeSourceA edi
    mov edi D@CodeSourceB | add edi 4 | mov D@CodeSourceB edi

    call 'RosMem.FastMemcpy' D@CodeSourceA, esi, D@StringLenght
    mov edi D@CodeSourceA | add edi D@StringLenght | mov D$edi CRLF2

    ; CoolParsers
    call KillMultiLineComments D@CodeSourceA, D@StringLenght
    call NewKillVirtualCRLF D@CodeSourceA, D@StringLenght
    call KillMeaninglessCommas D@CodeSourceA, D@StringLenght

    ; HotParsers
    lea ecx D@StringLenght
    lea ebx D@CodeSourceA
    lea edx D@CodeSourceB
    call StripUnderscore ebx, edx, ecx
    call TranslateAsciiToMyAscii ebx, ecx
    call RemoveDuplicatedSpaces ebx, edx, ecx; fixed by guga 23/08/2024
    call RemoveDuplicatedEOI ebx, edx, ecx ; fixed by guga 23/08/2024
    call StripUnneededSpaces ebx, edx, ecx
    call ConvertCommasToSpace ebx, ecx

    mov esi D@CodeSourceA, edx D@StringLenght | add edx esi

    While esi < edx
        If B$esi < Separators
            mov B$esi Space
        End_If
        inc esi
    End_While

    lea ecx D@StringLenght
    lea ebx D@CodeSourceA
    lea edx D@CodeSourceB
    call RemoveDuplicatedSpaces ebx, edx, ecx; fixed by guga 23/08/2024
    call StripUnneededSpaces ebx, edx, ecx

    mov esi D@CodeSourceA, edx D@StringLenght | add edx esi | dec edx
    mov D$ValidEquateOrMacro &FALSE

    ; Don't know why, but it seems that when stripping un-needed Spaces,
    ; the last one might be lost. Probably when followed by EOI:
    On B$edx <> Space, mov B$edx Space

    While esi < edx
        inc esi | On B$esi = Space, xor D$ValidEquateOrMacro &TRUE
        On B$esi = Space, inc eax ; what ???? inc eax is an error
    End_While

    call 'RosMem.VMemFree' D@CodeSourceA
    call 'RosMem.VMemFree' D@CodeSourceB

EndP
___________________________________________________________________________________________________________________________



;BlankRightClick:    On B$BackAnyWhere = &TRUE, call BackClick | ret


[MacroNamePointer: ?]

Proc ScaningBracket:
    Arguments @Input, @pInsideBracket, @pDataDeclaration, @pMacroDeclaration, @pMacroNamePointer
    Uses esi

    mov B$InsideBracket &TRUE, B$DataDeclaration &FALSE, B$MacroDeclaration &FALSE

    mov esi D@Input
    ; Verify that this is not an Alternate Syntax Instruction:
    mov al B$esi-2 | or al 020
    ...If_Or al = 'd', al = 'r'
        While B$esi > LF | inc esi | End_While
        mov eax esi
    ...Else
        ; Go to first word and keep pointer as required for final test (+1):
        While B$esi = ' ' | inc esi | End_While
        mov D$MacroNamePointer esi; | inc D$MacroNamePointer

        ; Skip first word:
        While B$esi > ' '
            inc esi
            If B$esi = '|'
                mov B$MacroDeclaration &TRUE
                mov eax D@Input | ExitP;jmp L9>
            End_If
        End_While

      ; What last Char in first word:
        ..If B$esi-1 = ':'
            mov B$DataDeclaration &TRUE; | jmp L9>
            ;mov eax D@Input | ExitP
        ..Else_If B$esi-1 = '|'
            mov B$MacroDeclaration &TRUE; | jmp L9>
            ;mov eax D@Input | ExitP
        ..Else
            ; What is next non space Char:
            While B$esi = ' ' | inc esi | End_While | lodsb
            If al = '|'
                mov B$MacroDeclaration &TRUE
            Else_If al = CR
                mov B$MacroDeclaration &TRUE
            Else_If al = ';'
                mov B$MacroDeclaration &TRUE
            End_If
            ;mov eax D@Input
        ..End_If
        mov eax D@Input
    ...End_If

EndP

____________________________________________________________________________________________

Proc SelectDoubleQuotedText:
    Local @IsTextGoingON, @TextLimiter

    ; Initialize the starting text pointer and move past the first character
    mov D$BlockStartTextPtr esi | inc D$BlockStartTextPtr
    ; Set initial text selection state to OFF (FALSE)
    mov D@IsTextGoingON &FALSE
    ; Initialize local text delimiter to 0
    mov D@TextLimiter 0

    ; Check if the current byte is a quote (double or single) to start text selection
    If_Or B$esi = '"', B$esi = "'"
        movzx eax B$esi         ; Load the current byte into eax without incrementing esi
        mov D@TextLimiter eax   ; Store the delimiter in the local variable @TextLimiter
        mov D@IsTextGoingON &TRUE   ; Turn text selection ON (TRUE)
    End_If

    inc esi ; Advance to the next byte

    ; Start the main loop to process the text
    .Do
        On esi >= D$SrcEditor.SourceEnd, ExitP  ; Exit if esi reaches or exceeds the source end
        movzx eax B$esi ; Load the current byte into eax without incrementing esi
        .If D@IsTextGoingON = &FALSE ; If text selection is OFF, test if it needs to be turned ON
            If_Or al = '"', al = "'"        ; Check if current byte is a quote to start text selection
                mov D@TextLimiter eax       ; Set the local delimiter to the current byte
                xor D@IsTextGoingON &TRUE   ; Toggle text selection to ON
            End_If
        .Else_If eax = D@TextLimiter ; If text selection is ON, test if the current byte matches the delimiter to turn it OFF
            xor D@IsTextGoingON &TRUE   ; Toggle text selection to OFF
        .End_If
        inc esi ; Advance to the next byte
    .Loop_Until D@IsTextGoingON <> &TRUE    ; Continue loop until text selection is OFF

    sub esi 2   ; Adjust pointer back by 2 bytes to mark the end of the text block
    mov D$BlockEndTextPtr esi, D$BlockInside &TRUE
    ; Request a redraw of the editor
    call AskForRedraw

EndP
___________________________________________________________________________________________________________________________
; see InternalRightClick  InternalRightClick

Proc SelectDataBlock:
    Local @IsTextGoingON, @TextLimiter, @SrcEnd

    mov eax esi | inc eax | mov D$BlockStartTextPtr eax
    mov eax D$SrcEditor.SourceEnd | mov D@SrcEnd eax
    mov D@IsTextGoingON &FALSE
    mov D@TextLimiter 0
    .While B$esi <> ']'
        .If B$esi = ';' ;   B$InsideComment = &TRUE
            If D$esi-1 = MLC
                call SkipMultilineBlock esi, D@SrcEnd | add esi eax
            Else
                call SkipSingleLineBlock esi, D@SrcEnd | add esi eax
            End_If
        .Else_If B$esi = "'"
            call SkipSingleLineText esi, D@SrcEnd
            add esi eax
        .Else_If B$esi = '"'
            call SkipMultiLineText esi, D@SrcEnd
            add esi eax
        .Else
            inc esi
        .End_If
    .End_While

    dec esi
    mov D$BlockEndTextPtr esi, D$BlockInside &TRUE
    call AskForRedraw

EndP
;;
SelectDataBlock_Original:
    inc esi | mov D$BlockStartTextPtr esi, B$TextGoingOn &FALSE
    .While B$esi <> ']'

        .If B$esi = ';'
            If D$esi-2 = MLC   ; (LF ; ; CR)
                Do
                    inc esi | On esi >= D$SrcEditor.SourceEnd, ret
                Loop_Until D$esi-2 = MLC
            Else
                While B$esi <> LF
                    inc esi
                End_While
            End_If
        .End_If

L1:
        lodsb
        On esi >= D$SrcEditor.SourceEnd, ret

        call IsItFirsttext | je L1<

    .End_While

L9: dec esi
    mov D$BlockEndTextPtr esi, D$BlockInside &TRUE
    call AskForRedraw
ret
;;

____________________________________________________________________________

; User selected a Block of text and then RightClick uppon it:

[FloatHandle: 0
 Float_Copy_String: B$ 'Copy', 0
 Float_Delete_String: 'Delete', 0
 Float_Replace_String: 'Replace', 0

 Float_SearchFromTop_String: 'Search from Top', 0
 Float_SearchUp_String: 'Search Up', 0
 Float_SearchDown_String: 'Search Down', 0

 Float_Unfold_String: 'Unfold', 0         Float_BookMark_String: 'BookMark', 0
 Float_UnBookMark_String: 'UnBookMark', 0 Float_Number_String: 'Number forms', 0
 Float_SelReplace_String: 'Replace in Selection', 0
 Float_BadDisLabel_String: 'Bad Disassembly', 0
 Float_Turn_Code_String: 'This should have been Code', 0]


[Float_Copy 5500    Float_SearchFromTop 5501    Float_SearchUp 5502    Float_SearchDown 5503
 Float_Unfold 5504  Float_BookMark 5505         Float_UnBookMark 5506  Float_Number 5507
 Float_ReArange 5508 Float_SelReplace 5509         Float_Delete 5510      Float_Replace 5511
 Float_BadDisLabel 5512]

; ClipCursorInSelected
[hFloatMenuHook: D$ 0]

Proc RightClickOnBlock:
    Structure @RECT 16, @RECT.leftDis 0,  @RECT.topDis 4,  @RECT.rightDis 8,  @RECT.bottomDis 12
    Uses ecx, edx

    ; Create and populate the context menu
    call 'USER32.CreatePopupMenu' | mov D$FloatHandle eax
    call 'USER32.AppendMenuA' D$FloatHandle &MF_STRING, Float_Copy, Float_Copy_String
    call 'USER32.AppendMenuA' D$FloatHandle &MF_STRING, Float_Delete, Float_Delete_String
    call 'USER32.AppendMenuA' D$FloatHandle &MF_STRING, Float_Replace, Float_Replace_String

    ; Add search-related menu items
    call 'USER32.AppendMenuA' D$FloatHandle &MF_SEPARATOR, &NULL, &NULL
    call 'USER32.AppendMenuA' D$FloatHandle &MF_STRING, Float_SearchFromTop, Float_SearchFromTop_String
    call 'USER32.AppendMenuA' D$FloatHandle &MF_STRING, Float_SearchUp, Float_SearchUp_String
    call 'USER32.AppendMenuA' D$FloatHandle &MF_STRING, Float_SearchDown, Float_SearchDown_String

    ; Add number-specific menu item if needed
    call IsItaNumber D$BlockStartTextPtr, D$BlockEndTextPtr
    If eax > 0
        call 'USER32.AppendMenuA' D$FloatHandle, &MF_SEPARATOR, &NULL, &NULL
        call 'USER32.AppendMenuA' D$FloatHandle, &MF_STRING, Float_Number, Float_Number_String
    End_If

    ; Add unfold menu item for macros or equals
    call IsItanEqual
    .If eax = &TRUE
        call 'USER32.AppendMenuA' D$FloatHandle, &MF_SEPARATOR, &NULL, &NULL
        call 'USER32.AppendMenuA' D$FloatHandle, &MF_STRING, Float_Unfold, Float_Unfold_String
    .Else
        call IsItaMacro
        If eax > 0
            call 'USER32.AppendMenuA' D$FloatHandle, &MF_SEPARATOR, &NULL, &NULL
            call 'USER32.AppendMenuA' D$FloatHandle, &MF_STRING, Float_Unfold, Float_Unfold_String
        End_If
    .End_If

    ; Add bookmark menu items for labels
    call IsItaLabel
    If eax = 1
        call 'USER32.AppendMenuA' D$FloatHandle, &MF_SEPARATOR, &NULL, &NULL
        call 'USER32.AppendMenuA' D$FloatHandle, &MF_STRING, Float_BookMark, Float_BookMark_String
    Else_If eax = 2
        call 'USER32.AppendMenuA' D$FloatHandle, &MF_SEPARATOR, &NULL, &NULL
        call 'USER32.AppendMenuA' D$FloatHandle, &MF_STRING, Float_UnBookMark, Float_UnBookMark_String
    End_If

    ; Add selective replace for large blocks when not debugging
    .If D$IsDebugging = &FALSE
        mov ecx D$BlockEndTextPtr | sub ecx D$BlockStartTextPtr
        If ecx > 50
            call 'USER32.AppendMenuA' D$FloatHandle, &MF_SEPARATOR, &NULL, &NULL
            call 'USER32.AppendMenuA' D$FloatHandle, &MF_STRING, Float_SelReplace, Float_SelReplace_String
        End_If
    .End_If

    ; Add disassembled label option if needed
    .If B$ThisSourceIsDisassembled = &TRUE
        call IsItDisassembledLabel
        If eax = &TRUE
            call 'USER32.AppendMenuA' D$FloatHandle, &MF_SEPARATOR, &NULL, &NULL
            call 'USER32.AppendMenuA' D$FloatHandle, &MF_STRING, Float_BadDisLabel, Float_BadDisLabel_String
        End_If
    .End_If

    ; Calculate menu position
    call 'USER32.GetWindowRect' D$hwnd, D@RECT
    mov eax D@RECT.leftDis | add eax 20 | add D$MousePosX eax
    mov eax D@RECT.topDis | add D$MousePosY eax

    ; Set up keyboard hook to handle ESC key
    call 'KERNEL32.GetCurrentThreadId'
    call 'USER32.SetWindowsHookExA' &WH_KEYBOARD, FloatMenuProc, &NULL, eax
    ;mov D$hHook eax
    mov D$hFloatMenuHook eax    ; Store globally

     ; Show the context menu
    mov eax D$MousePosX | add eax D$SrcEditor.BpMarginWidth
    call 'USER32.TrackPopupMenu' D$FloatHandle, 0, eax, D$MousePosY, 0, D$SrcEditor.EditWindowHandle, &NULL

    ; Clean up the keyboard hook
    ;call 'USER32.UnhookWindowsHookEx' D$hHook
    call 'USER32.UnhookWindowsHookEx' D$hFloatMenuHook
    mov D$hFloatMenuHook 0

EndP
___________________________________________________________________________________________________________________________

;;

    same as: https://learn.microsoft.com/en-us/windows/win32/winmsg/keyboardproc   KeyboardProc
    https://learn.microsoft.com/en-us/windows/win32/inputdev/about-keyboard-input
;;

Proc FloatMenuProc:
    Arguments @nCode, @vkCode, @lParam
    Uses ecx, edx

    .If D@nCode = &HC_ACTION ; HC_NOREMOVE
        If D@vkCode = &VK_ESCAPE
            mov D$BlockInside &FALSE
        End_If
    .End_If

    ; Forward to next hook or Windows (Added in 17/04/2025)
    call 'USER32.CallNextHookEx' D$hFloatMenuHook, D@nCode, D@vkCode, D@lParam
    mov eax &FALSE ; Forwarding

EndP
___________________________________________________________________________________________________________________________

Proc IsItDisassembledLabel:

    xor eax eax
    mov esi D$BlockEndTextPtr
    On B$esi+1 <> ':', ExitP;jmp L7>

    mov esi D$BlockStartTextPtr
    If D$esi = 'Code'
        mov D$DisLabelTypeWas CODEFLAG
        call GetDisLabelHexaValue
        xor B$GetHexaFromTextError &TRUE
        mov eax D$GetHexaFromTextError
    Else_If D$esi = 'Data'
        mov D$DisLabelTypeWas DATAFLAG
        call GetDisLabelHexaValue
        xor B$GetHexaFromTextError &TRUE
        mov eax D$GetHexaFromTextError
    End_If

EndP
___________________________________________________________________________________________________________________________


GetDisLabelHexaValue:
;;
  The "On B$esi = '_', jmp L1>" are for cases of Label that are appended with a "_Symbol"
  taken from the 'StringsMap'.
;;
    mov esi D$BlockStartTextPtr, edi CopyOfLabelHexa | add esi 4
    While B$esi <> ':'
        movsb | On B$esi = '_', jmp L1>
    End_While
L1: mov B$edi 0

    call GetHexaFromText CopyOfLabelHexa

    If B$GetHexaFromTextError = &TRUE
        mov D$DisAddressWas 0
    Else
        mov D$DisAddressWas eax
    End_If

    mov D$CopyOfNextLabelHexa 0
    mov eax D$CopyOfLabelHexa
    .While esi < D$SrcEditor.SourceEnd
        inc esi
        .If D$esi = eax
            mov ebx esi
            While B$esi <> ':'
                inc esi | On B$esi <= ' ', jmp L2>
            End_While

            mov esi ebx, edi CopyOfNextLabelHexa
            While B$esi <> ':'
                movsb | On B$esi = '_', jmp L1>
            End_While
L1:         mov B$edi 0
            push D$GetHexaFromTextError
                call GetHexaFromText CopyOfNextLabelHexa
                If B$GetHexaFromTextError = &TRUE
                    mov D$NextDisAddressWas 0, D$CopyOfNextLabelHexa 0
                Else
                    mov D$NextDisAddressWas eax
                End_If
            pop D$GetHexaFromTextError
        .End_If
L2: .End_While
ret
___________________________________________________________________________________________________________________________
___________________________________________________________________________________________________________________________


CopyFromFloatMenu:
    call 'USER32.DestroyMenu' D$FloatHandle
    call ControlC D$hwnd, D$BlockStartTextPtr, D$BlockEndTextPtr, D$BlockInside
ret
___________________________________________________________________________________________________________________________


Proc SetFloatSearch:
    Local @StringLen

    mov esi D$BlockStartTextPtr
    mov edi SearchString
    mov ecx D$BlockEndTextPtr
    sub ecx esi | inc ecx

    If ecx => MAX_STRING_SEARCH
        mov ecx (MAX_STRING_SEARCH-1) ; Limit it to we add the null termination byte
    End_If

    mov D$LenOfSearchedString ecx
    ;rep movsb

    ;mov edi eax
    call 'RosMem.FastMemcpy' edi, esi, D$LenOfSearchedString
    add edi D$LenOfSearchedString | mov B$edi 0
;ret
EndP
___________________________________________________________________________________________________________________________

Proc SearchUpFromFloatMenu:

    mov B$DownSearch &FALSE
    call SetFloatSearch
    call SetCaret SrcEditor, D$BlockStartTextPtr
    call StringSearch

EndP
___________________________________________________________________________________________________________________________

Proc SearchFromTopFromFloatMenu:

    mov B$DownSearch &TRUE
    call SetFloatSearch
    call FullUp | mov D$SrcEditor.CaretRow 1, D$SrcEditor.CaretLine 0 | move D$SrcEditor.CurrentWritingPos D$SrcEditor.SourceStart;CodeSource
    call StringSearch

EndP
___________________________________________________________________________________________________________________________

SearchDownFromFloatMenu:
    mov B$DownSearch &TRUE
    call SetFloatSearch | call StringSearch
ret
___________________________________________________________________________________________________________________________


Proc RightClickedNumber:
    Arguments @InputString
    Local @StartTxt, @EndTxt
    Uses esi

    mov esi D@InputString
    ;inc esi
    mov D@StartTxt esi

    ; Search for end of Clicked word:
    call GetWordEdgeEnd esi
    mov esi eax
;;
    Do
        movzx eax B$esi
        call WordEdge
        inc esi
    Loop_Until B$Edge = &TRUE
;;
    ;push D$BlockStartTextPtr, D$BlockEndTextPtr
        ;mov D$BlockStartTextPtr esi
;        push esi
;L0:
;;
    Do
        lodsb | call WordEdge
            ;cmp B$Edge &TRUE | jne L0<
    Loop_Until B$Edge = &TRUE
;;
    ;sub esi 2
    dec esi
    mov D@EndTxt esi
            ;mov D$BlockEndTextPtr esi
;        pop esi
;        call IsItaNumber D$BlockStartTextPtr, D$BlockEndTextPtr
    call IsItaNumber D@StartTxt, D@EndTxt
    ;pop D$BlockEndTextPtr, D$BlockStartTextPtr
    If eax <> &FALSE
        call ViewClickedNumber
    End_If

EndP
___________________________________________________________________________________________________________________________


[ClickedNumberValue:
 ClickedNumberValue.Conv32Bit: D$ 0
 ClickedNumberValue.Conv64Bit: D$ 0
 ClickedNumberValue.Conv96Bit: D$ 0]

;[HexaInBlock: ?];    BinaryInBlock: ?]

[NumberCopy: ? #25]

;[BlockPtrNegativeNumber: B$ 0]

Proc IsItaNumber:
    Arguments @pStartBlock, @pEndBlock
    Local @BlockPtrNegativeNumber, @BinaryInBlock, @HexaInBlock
    Uses esi, edi, ebx, ecx, edx

    mov eax 0
    mov esi D@pStartBlock
    mov D@HexaInBlock &FALSE, D@BinaryInBlock &TRUE
    mov D@BlockPtrNegativeNumber &FALSE

    mov D$ClickedNumberValue.Conv32Bit 0
    mov D$ClickedNumberValue.Conv64Bit 0
    mov D$ClickedNumberValue.Conv96Bit 0

    While esi <= D@pEndBlock
        .If B$esi <> ' '
            If B$esi = '-'
                inc D@BlockPtrNegativeNumber
            Else_If D@BlockPtrNegativeNumber > 1 ; invalid number format. Ex.: - - - 123456
                jmp L9>>
            Else
                jmp L1>
            End_If
        .End_If
        inc esi
    End_While

L1:
    mov edi esi ; update the ptr

    mov bl B$esi
    cmp bl '0' | jb L9>>
        cmp bl '9' | ja L9>>

L0: inc esi
    cmp B$esi '_' | je L1>
    cmp B$esi '0' | jb L2>  ; 010_0000_0000
    cmp B$esi 'F' | ja L2>
    cmp B$esi 'A' | jae L1>
    cmp B$esi '9' | ja L2>
L1: jmp L0<

L2: mov ecx esi | sub ecx edi
    If ecx > 50
        mov eax 0 | jmp L9>>
    End_If

    mov esi edi, edi NumberCopy

    While esi <= D@pEndBlock;$BlockEndTextPtr
L3:     lodsb
        If al >= 'a'
            On al <= 'f', sub al 32
        End_If

        If al = '_'
            jmp L3<
        Else_If al > 'F'
            mov eax 0 | jmp L9>>
        Else_If al < '0'
            mov eax 0 | jmp L9>>
        End_If

        On al > '9',  mov D@HexaInBlock &TRUE
        On al > '1', mov D@BinaryInBlock &FALSE

        On al <> '_', stosb
    End_While

   .If D@BlockPtrNegativeNumber <> 0 ; we can´t have negative hexadecimal or binary values
        xor eax eax
        On D@BinaryInBlock = &TRUE, jmp L9>>
        On D@HexaInBlock = &TRUE, jmp L9>>
   .End_If

    ;mov D$OldStackPointer esp
;    Ros_SaveStack
    mov B$edi 0
    mov esi NumberCopy
    ...If W$esi = '00'
        If D@BinaryInBlock = &TRUE
            call ClickBinary
        Else
            mov eax 0
        End_If
    ...Else_If B$esi = '0'
;;
        mov eax esi | inc eax
        call StrLenProc eax
        ..If_And eax > 8, eax <= 10 ; TenByte; Included the extra '0'
        ..Else_if_And eax > 4, eax <= 8 ; qword
            call atoi64 esi
            mov D$ClickedNumberValue.Conv32Bit eax
            mov D$ClickedNumberValue.Conv32Bit edx
            mov eax &TRUE
            ;todouble
        ..Else ; dword, word or byte
        ..End_if
;;
        call ClickHexa
        If eax = 0 ; set eax to true
            mov D$ClickedNumberValue eax
            inc eax
            ExitP
            ;ret
        End_If
    ...Else
        ..If D@HexaInBlock = &FALSE
            ;atoi64
            call ClickDecimal esi, D@BlockPtrNegativeNumber ; replace with atoi64 C:\masm32\qwordtests\gugaatoi64\Debug\Mygugaatoi64_New.EXE
;;
            .If D@BlockPtrNegativeNumber = &TRUE
                If edx <> 0
                    neg edx | neg eax
                    sbb edx 0
                Else
                    neg eax
                End_If
            .End_If
;;
            ;mov D$ClickedNumberValue+4 edx; the qword part
            ExitP;ret

        ..Else
            mov eax 0
        ..End_If
    ...End_If

  ; eax = Number if any (or 0):
L9: mov D$ClickedNumberValue eax
;ret
EndP
____________________________________________________________________________________________

; Numbers translations Routines without error report (no Menu Option on failure, instead)

ClickBinary:
    lodsw                                               ; clear first '00'
NackedClickBinary:
    mov ebx 0, edx 0, ecx 0
L0: lodsb | cmp al Closebracket | jbe L9>
    sub al '0' | shld edx ebx 1 | shl ebx 1 | or bl al
    cmp edx ecx | jb L8>
        mov ecx edx
            cmp al 2 | jb L0<
L8:             mov ecx D$BinTypePtr | jmp BadNumberFormat
L9: mov eax ebx
ret
___________________________________________________________________________________________________________________________


ClickHexa:
    lodsb                                               ; clear first '0'
NackedClickHexa:
    mov ebx 0,  edx 0, ecx 0
L0: lodsb | cmp al LowSigns | jbe L9>
        sub al '0' | cmp al 9 | jbe L2>
            sub al 7
L2: shld edx ebx 4 | shl ebx 4 | or bl al
    cmp edx ecx | jb L8>
        mov ecx edx
            cmp al 0F | jbe L0<
L8: mov ecx HexType | jmp BadClickFormat
L9: mov eax ebx
ret

Proc ClickHexa2:
    inc esi
    call NackedClickHexa2
EndP

Proc NackedClickHexa2:

    xor ebx ebx  ; Result
    xor ecx ecx  ; High nibble tracker

;@NextChar:
    Do
        mov al B$esi | inc esi
        If al <= LowSigns
            mov eax ebx | ExitP
        End_If
;        cmp al LowSigns | jbe @Done
        sub al '0'
        If al > 9
        ;cmp al 9 | jbe @IsDecimal
            sub al 7
;@IsDecimal:
        End_If
        shld ecx ebx 4 | jnz @Overflow
        shl ebx 4
        or bl al

;        test ecx ecx | jnz @Overflow
        ;cmp al 0F | jbe @NextChar
    Loop_Until al > 0F
@Overflow:
        mov ecx HexType
        jmp BadClickFormat

;@Done:
 ;   mov eax ebx

EndP

___________________________________________________________________________________________________________________________

;;
guga note

check BadNumberFormat and TranslateDecimal

v[teste: B$ 1234564564654654]

mov eax 5
push 0
call 'KERNEL32.ExitProcess'
;;

; error here. The function have 3 arguments
Proc ClickDecimal:
    Arguments @pString, @IsNegative

    call Asciito80 D@pString, ClickedNumberValue, D@IsNegative

EndP
___________________________________________________________________________________________________________________________

;;
 convert a decimal string to qword value
 number in edx:eax
 eax = lowpart
 edx = hipart
;;
Proc atoi64:
    Arguments @String

    mov ebx D@String

    xor esi esi ; HiQword
    xor ecx ecx ; LowQWord

    While B$ebx <> 0
        call alldecmul ecx, esi
        mov ecx eax
        mov esi edx

        movsx eax B$ebx
        sub eax '0' | jc L7>
        cmp eax 9 | ja L7>
        cdq
        add ecx eax
        adc esi edx

        inc ebx
        cmp B$ebx LowSigns | jbe L6>

    End_While

L6:
    mov eax ecx
    mov edx esi

    mov esi ebx ; to avoid error anywhere else

    jmp L8>
L7:
   mov ecx D$DecimalTypePtr
   mov esi ebx
   jmp BadNumberFormat

L8:

EndP
___________________________________________________________________________________________________________________________

;;
Multiply a Qword unsigned integer by 10

;;

Proc alldecmul:
    Arguments @ValA_Low, @ValA_Hi
    uses esi, ebx

    mov eax D@ValA_Hi
    mov ecx 10
    mov ebx D@ValA_Low

    cmp eax 0 | jne @Notzero
    mov eax ebx
    mul ecx
    ExitP

@Notzero:

    mul ecx

    mov esi eax
    mov eax ebx ; ValA_Low

    mul ecx
    add edx esi

EndP
___________________________________________________________________________________________________________________________

BadClickFormat:
    dec esi
L0: lodsb | On al = 'X', lodsb

    ..If al = 'H'
        cmp B$esi LowSigns | ja L7>
    ..Else_If al = 'D'
        cmp B$esi LowSigns | ja L7>
    ..Else_If al = 'B'
        cmp B$esi LowSigns | ja L7>
    ..Else
      ; Try to read a Type Marker at the end, and re-run if possible:
L7:     While B$esi > LowSigns | inc esi | End_While | dec esi | lodsb
        .If al = 'H'
            If ecx = HexType
                mov eax 0 | ret
            End_If
        .Else_If al = 'D'
            If ecx = DecimalType
                mov eax 0 | ret
            End_If
        .Else_If al = 'B'
            If ecx = BinType
                mov eax 0 | ret
            End_If
        .Else
            mov eax 0 | ret
        .End_If
    ..End_If

    dec esi
;;
 esi now points to the last Char of the Number. We overwrite it: We kill the Types Markers
 and we fill at the other end (start), with zeros:
;;
    push edi
        mov edi esi | dec esi | On B$esi = 'X', dec esi
        std
            While B$esi > LowSigns | movsb | End_While
        cld
        While B$edi > LowSigns | mov B$edi '0' | dec edi | End_While
    pop edi

    inc esi | While B$esi = '0' | inc esi | End_While

    If al = 'H'
        jmp NackedClickHexa
    Else_If al = 'D'
        ;jmp ClickDecimal
        call ClickDecimal esi, &FALSE
    Else  ; al = 'B'
        jmp NackedClickBinary
    End_If

ret
____________________________________________________________________________________________

[IDD_NUMBERBASE 32510]
[IDC_BASEDECIMAL 10]
[IDC_BASEHEXADECIMAL 11]
[IDC_BASEBINARY 12]
[IDC_BASEDECIMALSIGNED 13]
[IDC_BASEFLOAT32 14]
[IDC_BASEFLOAT64 15]
[IDC_BASEFLOAT80 16]

Proc ViewClickedNumber:
    Uses ecx, edx

    call 'USER32.DialogBoxParamA' D$hinstance, IDD_NUMBERBASE, &NULL, DlgClickedNumber, &NULL

EndP
___________________________________________________________________________________________________________________________


Proc DlgClickedNumber:
    Arguments @Adressee, @Message, @wParam, @lParam
    pushad

    ...If D@Message = &WM_COMMAND                  ; User action

    ...Else_If D@Message = &WM_INITDIALOG

       call 'USER32.LoadIconA' D$hInstance 1
       call 'USER32.SendMessageA' D@adressee &WM_SETICON &ICON_BIG eax

       call BinFormDisplayValues D@adressee, ClickedNumberValue, IDC_BASEDECIMAL
       call BinFormDisplayValues D@adressee, ClickedNumberValue, IDC_BASEDECIMALSIGNED
       call BinFormDisplayValues D@adressee, ClickedNumberValue, IDC_BASEHEXADECIMAL
       call BinFormDisplayValues D@adressee, ClickedNumberValue, IDC_BASEBINARY
       call BinFormDisplayValues D@adressee, ClickedNumberValue, IDC_BASEFLOAT32
       call BinFormDisplayValues D@adressee, ClickedNumberValue, IDC_BASEFLOAT64
       call BinFormDisplayValues D@adressee, ClickedNumberValue, IDC_BASEFLOAT80

    ...Else_If D@Message = &WM_CLOSE

        call 'user32.EndDialog' D@Adressee &NULL

    ...Else
        popad | mov eax &FALSE |  ExitP

    ...End_If

L9: popad | mov eax &TRUE
EndP
___________________________________________________________________________________________________________________________


[Size_Of_TextBuffer 256]
;[BinFormTextBuffer: B$ 0 #256]
; qWordToAscii TranslateAny

; tested number: 123456789123456123456
Proc BinFormDisplayValues:
    Arguments @Adressee, @value, @ControlID
    Structure @BinFormTextBufferDis (Size_Of_TextBuffer+4), @TextDataDis 0
    Uses edx, esi, edi

    call 'RosMem.ZeroMemory' D@BinFormTextBufferDis, (Size_Of_TextBuffer+4)
    ;lea edi D@TextDataDis
    mov edi D@BinFormTextBufferDis
    ;mov edi BinFormTextBuffer;DecimalBuffer
    mov esi D@value

    ..If D@ControlID = IDC_BASEDECIMAL

        If D$esi+8 <> 0 ; Is it a TeraByte ?
            call Dword80toAscii esi, edi, Size_Of_TextBuffer, &FALSE
            ;call PrintRadixUnsigned esi, Size_Of_TextBuffer, edi, &FALSE
            ;call HextoBinaryString esi, 80, edi, Size_Of_TextBuffer
        Else_If D$esi+4 <> 0 ; only for qwords
            call Dword64toAscii esi, edi, Size_Of_TextBuffer, &FALSE
        Else
            call Dword32toAscii esi, edi, Size_Of_TextBuffer, &FALSE
        End_If

        mov edi eax

    ..Else_If D@ControlID = IDC_BASEDECIMALSIGNED

        If D$esi+8 <> 0
            call Dword80toAscii esi, edi, Size_Of_TextBuffer, &TRUE
        Else_If D$esi+4 <> 0
            call Dword64toAscii esi, edi, Size_Of_TextBuffer, &TRUE
        Else
            call Dword32toAscii esi, edi, Size_Of_TextBuffer, &TRUE
        End_If

        If eax = 0
            ;mov edi BinFormTextBuffer
            push edi | push esi | zcopy {"This number is not signed", 0} | pop esi | pop edi
        Else
            mov edi eax
        End_If

    ..Else_If D@ControlID = IDC_BASEHEXADECIMAL

        mov eax esi

        mov ecx edi ; just to restore later

        If D$eax+8 <> 0
            mov eax D$eax+8
            call WriteEax
            mov eax esi ; restore eax
            mov W$edi '__' | inc edi | inc edi
        End_If

        If D$eax+4 <> 0
            mov eax D$eax+4
            call WriteEax
            mov eax esi ; restore eax
            mov W$edi '__' | inc edi | inc edi
        End_If

        mov eax D$eax
        call WriteEax
;;
        If_And D$eax+4 <> 0, D$eax = 0 ; example: 18446743631327920128 (0FFFFFF99__00000000)
            mov D$edi '0000' | mov D$edi+4 '0000'
            add edi 8
        Else
            mov eax D$eax
            call WriteEax
        End_If
;;
        mov B$edi 0
        mov edi ecx ; restore edi pointer

    ..Else_If D@ControlID = IDC_BASEBINARY

        call HextoBinaryString esi, 80, edi, Size_Of_TextBuffer

    ..Else_If D@ControlID = IDC_BASEFLOAT32
        ;finit

        ;fild F$esi
        ;call ST0ToAscii edi, 32

        mov ecx 4 | call toFloat

    ..Else_If D@ControlID = IDC_BASEFLOAT64
        mov ecx 8 | call toDouble
        ;finit
        ;fild R$esi
        ;call ST0ToAscii edi, 32

    ..Else_If D@ControlID = IDC_BASEFLOAT80
        mov ecx 10 | call toExtended
        ;finit
        ;fld T$esi
        ;call ST0ToAscii edi, 32
    ..End_If

    call 'USER32.SendDlgItemMessageA' D@Adressee D@ControlID &WM_SETTEXT 0 edi
    call 'USER32.SendDlgItemMessageA' D@Adressee D@ControlID &WM_GETTEXT 0 edi

EndP

___________________________________________________________________________________________________________________________

Proc PrintRadixUnsigned:
    Arguments @InputedValue, @BufferLen, @TextBuffer, @IsSigned

    mov edi D@TextBuffer
    add edi D@BufferLen
    mov eax D@InputedValue
    mov ecx D$eax
    mov ebx D$eax+4

    If D@IsSigned = &TRUE
    ;test ebx ebx | jns L1>
        ;mov D@Signed 1
        neg ebx
        neg ecx
        sbb ebx 0
    End_If

    mov esi 10

 ; If the high dword of the number is larger than the divisor, we
 ; have to do a 'long division' to prevent overflow.

    cmp ebx esi | jb @smallDiv

@longDiv:

    .Do

        ; Note that this is a 'long division' algorithm. It can easily be expanded to
        ; be able to divide any number by 32 bits. I only use it for 64 bits here to
        ; keep the CPU from getting an exception on overflow when the input is larger
        ; than ((2^32)-1)*divisor, so that printing any 64 bit number with any radix
        ; is possible.

        ; Divide high dword by divisor.
        mov eax ebx
        xor edx edx
        div esi

        ; Put remainder as high dword of the original dividend.
        mov ebx eax
        mov eax ecx
        div esi

        ; Convert the remainder to an ASCII char.
        add dl '0'
        dec edi | mov B$edi dl

        mov ecx eax

        If eax = 0
            If ebx = 0
                jmp @longDiv
            End_If
        End_If

    .Loop_Until ebx < esi

@smallDiv:

    ; Set EBX::ECX to EDX::EAX for a normal 64->32 division.
    mov edx ebx
    mov eax ecx

    Do
        div esi
        ; Convert the remainder to an ASCII char.
        add dl '0'
        dec edi | mov B$edi dl

        ; Clean out high dword for next division.
        xor edx edx
    Loop_Until eax = 0


    If D@IsSigned = &TRUE
        dec edi | dec edi
        mov W$edi '0-'
        ;dec edi
    End_If
EndP
___________________________________________________________________________________________________________________________


Proc PrintRadixSigned:
    Arguments @InputedValue, @BufferLen, @TextBuffer
    ;test ebx ebx | jns A0<  ; PrintRadixUnsigned

    mov B$edi '-'
    inc edi
    neg ebx
    neg ecx
    sbb ebx 0
    call PrintRadixUnsigned
    inc eax

EndP
___________________________________________________________________________________________________________________________

Proc HextoBinary2:
    Arguments @InputedValue, @BinBuffType, @BufferLen, @TextBuffer
    Uses edx

    mov edi D@TextBuffer
    mov esi D@InputedValue

    mov ecx D@BinBuffType
    add edi D@BufferLen


L0:     mov dl 1
        lodsb

L1:     mov ah '0'
        test al dl | jz L2>
        inc ah
L2:     dec edi | mov B$edi ah
        cmp dl 8 | jne L3> | dec edi | mov B$edi '_' | L3: ; did we reached 4 bytes at edi ? Ex.: 0000 0000
                                                           ; it is 8 to avoid we change the carry flag
        shl dl 1
        jnc L1<

        dec edi | dec edi | mov W$edi '__'
        dec ecx | js L3> | jne L0< | L3:
        ;loop L0<
        mov W$edi 0
        inc edi
        inc edi

EndP
___________________________________________________________________________________________________________________________


[ClickedNumberText: ClickedHexa: "

                                    

                                                               

                                                        



", 0

ClickedNumberTitle: 'Bases forms', 0]


ViewClickedNumber2:
    mov eax D$ClickedNumberValue | lea edi D$ClickedHexa+8

  ; Write Hexa form:
    call WriteEax
    mov al ' '
    While B$edi <> CR
        stosb
    End_While
    add edi 8

  ; Write Decimal form:
    mov eax D$ClickedNumberValue
    mov dl 0FF | push edx                       ; Push stack end mark
    mov ecx 10
L0: mov edx 0
    div ecx | push edx | cmp eax 0 | ja L0<     ; Push remainders
L2: pop eax                                     ; Retrieve Backward
    cmp al 0FF | je L9>                         ; Over?
       add al '0' | stosb | jmp L2<             ; Write
L9:
    mov al ' '
    While B$edi <> CR
        stosb
    End_While
    add edi 8

  ; Write Binary form:
    mov D$edi '00_ ' | add edi 3
    mov ebx D$ClickedNumberValue, ecx 4
L0: shl ebx 1 | mov al '0' | adc al 0 | stosb | loop L0<
    mov al '_' | stosb | mov ecx 4
L0: shl ebx 1 | mov al '0' | adc al 0 | stosb | loop L0<
    mov al '_' | stosb | mov ecx 4
L0: shl ebx 1 | mov al '0' | adc al 0 | stosb | loop L0<
    mov al '_' | stosb | mov ecx 4
L0: shl ebx 1 | mov al '0' | adc al 0 | stosb | loop L0<
    mov al '_' | stosb | mov ecx 4

    mov al '_' | stosb | stosb

L0: shl ebx 1 | mov al '0' | adc al 0 | stosb | loop L0<
    mov al '_' | stosb | mov ecx 4
L0: shl ebx 1 | mov al '0' | adc al 0 | stosb | loop L0<
    mov al '_' | stosb | mov ecx 4
L0: shl ebx 1 | mov al '0' | adc al 0 | stosb | loop L0<
    mov al '_' | stosb | mov ecx 4
L0: shl ebx 1 | mov al '0' | adc al 0 | stosb | loop L0<

    call 'USER32.MessageBoxA' D$hwnd, ClickedNumberText, ClickedNumberTitle, &MB_SYSTEMMODAL
ret
____________________________________________________________________________________________
____________________________________________________________________________________________

; Little feature for "Replace all" in Selected Block: Whole words / Case insensitive

; Tag Dialog 1050

[IDD_REPLACE_INSELECTION 1050]
[IDC_SEL_REPLACE_FROM 10]
[IDC_SEL_REPLACE_TO 11]
[IDC_SEL_REPLACE_WHOLE_WORD 51]
[IDC_SEL_REPLACE_CASE_SENSITIVE 50]

BlockReplaceAll:
    call 'USER32.DialogBoxParamA' D$hinstance, IDD_REPLACE_INSELECTION, D$hwnd, BlockReplaceAllProc, &NULL
ret
____________________________________________________________________________________________

[BlockFrCase: &TRUE    BlockWwSearch: &TRUE]

; Tag Dialog 1050

Proc BlockReplaceAllProc:
    Arguments @Adressee, @Message, @wParam, @lParam
    Local @StartOfBlock, @EndOfBlock

    pushad

    ...If D@Message = &WM_INITDIALOG
       ; call 'USER32.SendDlgItemMessageA' D@Adressee, 50, &BM_SETCHECK, D$BlockFrCase, 0
       ; call 'USER32.SendDlgItemMessageA' D@Adressee, 51, &BM_SETCHECK, D$BlockWwSearch, 0
        call 'USER32.GetDlgItem' D@Adressee, IDC_SEL_REPLACE_FROM
        call 'USER32.SetFocus' eax
        popad | mov eax &TRUE | ExitP

    ...Else_If D@Message = &WM_COMMAND

        mov eax D@wParam | and D@wParam 0FFFF | shr eax 16

        ..If D@wParam = &IDCANCEL
            call 'USER32.EndDialog' D@Adressee, 0

        ..Else_If D@wParam = &IDOK
            call 'USER32.SendDlgItemMessageA' D@Adressee, IDC_SEL_REPLACE_CASE_SENSITIVE, &BM_GETCHECK, 0, 0
            mov D$BlockFrCase eax

            call 'USER32.SendDlgItemMessageA' D@Adressee, IDC_SEL_REPLACE_WHOLE_WORD, &BM_GETCHECK, 0, 0
            mov D$BlockWwSearch eax

            call 'USER32.SendDlgItemMessageA' D@Adressee, IDC_SEL_REPLACE_FROM, &WM_GETTEXT, 80, SearchString
            call 'USER32.SendDlgItemMessageA' D@Adressee, IDC_SEL_REPLACE_TO, &WM_GETTEXT, 80, ReplaceWithString
            mov esi SearchString, ecx 0
            While B$esi > 0 | inc esi | inc ecx | End_While
            mov esi ReplaceWithString, D$LenOfReplaceString 0
            While B$esi > 0 | inc esi | inc D$LenOfReplaceString | End_While

            .If ecx > 0
                push D$SrcEditor.UpperLine, D$SrcEditor.CaretRow, D$SrcEditor.CaretLine
                push D$DownSearch, D$CaseSearch, D$WholeWordSearch
                    mov D$BlockInside &FALSE

                    mov D$LenOfSearchedString ecx
                  ; No 'String not found" Message at the end:
                    mov B$OnReplaceAll &TRUE
                    move D$NextSearchPos D$BlockStartTextPtr
                    move D$CaseSearch D$BlockFrCase, D$WholeWordSearch D$BlockWwSearch
                    mov B$DownSearch &TRUE
                    move D@StartOfBlock D$BlockStartTextPtr, D@EndOfBlock D$BlockEndTextPtr

L0:                 call StringSearch

                    If D$BlockInside = &TRUE
                        mov eax D@EndOfBlock | cmp D$BlockStartTextPtr eax | ja L1>
                        call StringReplace | jmp L0<
                    End_If

L1:                 mov B$OnReplaceAll &FALSE, B$Disassembling &FALSE, D$BlockInside &TRUE
                    move D$BlockStartTextPtr D@StartOfBlock, D$BlockEndTextPtr D@EndOfBlock
                pop D$WholeWordSearch, D$CaseSearch, D$DownSearch
                pop D$SrcEditor.CaretLine, D$SrcEditor.CaretRow, D$SrcEditor.UpperLine
                call AskForRedraw
            .End_If

            call 'USER32.EndDialog' D@Adressee, 0
        ..End_If

    ...Else
L8:     popad | mov eax &FALSE | ExitP

    ...End_If

    popad | mov eax &TRUE
EndP


____________________________________________________________________________________________
____________________________________________________________________________________________


; If user DoubleClick or RightClick on Block, we check if the pointed thing is a Macro
; evocation (to append an 'Unfold' Item in the Floating Menu). Called from
; 'RightClickOnBlock'.

IsItaMacro:
    mov esi D$BlockStartTextPtr

  ; Verify we are not pointing a Declaration:
    push esi
        While B$esi-1 = ' '
            dec esi
        End_While
        mov al B$esi-1
    pop esi
    If al = '['
        mov eax 0 | ret
    End_If

    mov edi D$SrcEditor.SourceStart, al '[', ecx D$SrcEditor.SourceLen
    mov edx D$BlockEndTextPtr | sub edx D$BlockStartTextPtr | inc edx

  ; Search for '[' in user Source:
L0: repne scasb | jne L8>
        push eax, ecx, esi, edi
            While B$edi = ' '
                inc edi                     ; Strip possible leading Space(s).
            End_While
            mov ecx edx
L1:         mov al B$esi, bl B$edi | inc esi | inc edi | dec ecx
            or al 020 | or bl 020 | cmp al bl | jne L2>          ; No case compare with Block.
            cmp ecx 0 | ja L1<
               jmp L9>
L2:
        pop edi, esi, ecx, eax

L3: cmp ecx 0 | ja L0<

L8: mov eax 0 | ret                         ; No mach found.

  ; Mach found, but is it a Macro?
L9: While B$edi = ' '
        inc edi                             ; strip trailing Space(s)
    End_While
    cmp B$edi CR | je L9>                   ; Macro.
    cmp B$edi '|' | je L9>                  ; Macro too.
    cmp B$edi ';' | je L9>                  ; Macro too with comment after symbol.
        pop edi, esi, ecx, eax | jmp L3<         ; Equate, Data or Macro with the same begining

L9: pop edi, esi, ecx, eax

    move D$InstructionToUnfold D$BlockStartTextPtr
    dec edi | mov eax edi, D$UnfoldedMacro eax
ret
____________________________________________________________________________________________

; Checks if we are pointing on an Equal PreParser line.


IsItAnEqual:
    mov esi D$BlockStartTextPtr, eax 0, B$UnfoldEqual &FALSE
    If B$esi-1 = GLOBAL_SYM_DOLLAR
        sub esi 2
    Else_If B$esi-1 = GLOBAL_SYM_SECTION
        sub esi 2
    End_If

    mov D$InstructionToUnfold esi

  ; Go to the start of the Statement:
L0: dec esi
    If B$esi = '|'
        jmp L1>
    Else_If B$esi = LF
        jmp L1>
    Else_If B$esi = ' '
        je L0<
    Else
        ret
    End_If

  ; OK, the Selection is the first Member of a Statement. Go to next Component:
L1: mov esi D$BlockEndTextPtr
L0: inc esi
    If B$esi = ' '
        jmp L1>
    Else_If B$esi = LF
        ret
    Else_If B$esi = ','
        ret
    End_If
    jmp L0<

L1: While B$esi = ' ' | inc esi | End_While

    .If B$esi = '='
        If B$esi+1 = ' '
            mov B$UnfoldEqual &TRUE
            move D$UnfoldedMacro D$SrcEditor.SourceStart;CodeSource
            dec D$UnfoldedMacro
            mov eax &TRUE | ret
        End_If
    .End_If
ret
____________________________________________________________________________________________

; Called by User DoubleLefClick. If the Block is a Label, the user can store it as
; BookMarked.

[BookMarks: ?    BookMarkLen: ?    BookMarkPtr: ?]
[ToBeBookMarked: ? #20]

IsItaLabel:
  ; If not a Label, we abort:
    mov esi D$BlockEndTextPtr
    If B$esi+1 <> ':'
        mov eax 0 | ret
    End_If

  ; Local Label, we abort:
    mov esi D$BlockStartTextPtr
    If B$esi+2 = ':' ; short local labels L2:  L9: etc
        mov eax 0 | ret
    End_If

  ; If It is a Local Symbol, we extend. If it is a Local Label we abort:
    mov esi D$BlockStartTextPtr, edi ToBeBookMarked

    If B$esi-1 = '@'
        push edi | call SearchUpperMainLabel | pop edi | On eax = 0, ret
        mov esi eax
        While B$esi <> ':'
            movsb
        End_While
        mov B$edi '@' | inc edi
        mov esi D$BlockStartTextPtr
    End_If

    While esi < D$BlockEndTextPtr | movsb | End_While | movsb | mov B$edi 0

    sub edi ToBeBookMarked | mov D$BookMarkLen edi
    mov esi ToBeBookMarked

  ; If the Block is aready BookMarked, we enable the [UnBookMark] option:
    If D$BookMarks > 0
        mov edi D$BookMarks, ecx D$BookMarkLen
        inc edi
L0:     push esi, edi, ecx
            mov D$BookMarkPtr edi
L1:         mov al B$esi, bl B$edi | or al 020 | or bl 020 | inc esi | inc edi
            cmp al bl | jne L2>
            loop L1<
        pop ecx, eax, esi                       ; Found.
        cmp B$edi ' ' | ja L3>
        mov eax 2 | ret                         ; Return for [UnBookMark] option.
L2:     pop ecx, eax, esi                       ; Not yet found.
L3:     mov edi eax
L3:     cmp B$edi 0 | je L4>
            inc edi | jmp L3<
L4:     inc edi | cmp B$edi 0 | jne L0<         ; Not yet end of Stored BookMarks.
    End_If

  ; If here, the Label is a Main label and is not yet BookMarked:
    mov eax 1
ret

____________________________________________________________________________________________
____________________________________________________________________________________________

SearchUpperMainLabel:
    mov edi D$BlockStartTextPtr
L0: dec edi
    While B$edi <> ':'
        dec edi
        If B$edi = '"'
            Do
                dec edi | on edi = D$SrcEditor.SourceStart, jmp L7>
            Loop_Until B$edi = '"'
            dec edi
        Else_If B$edi = "'"
            Do
                dec edi | on edi = D$SrcEditor.SourceStart, jmp L7>
            Loop_Until B$edi = "'"
            dec edi
        End_If
        on edi = D$SrcEditor.SourceStart, jmp L7>
    End_While
    While B$edi > ' '
        dec edi | on edi = D$SrcEditor.SourceStart, jmp L7>
    End_While
    inc edi
    If B$edi = '@'
        jmp L0<<
    Else_If B$edi+2 = ':'
        jmp L0<<
    Else
        mov eax edi | ret
    End_If

L7: mov eax 0
ret
____________________________________________________________________________________________

[FullBookMarks: 'No more room to store BookMarks', 0
 BookMarksTitle: '               ----------- BookMarks -----------', 0
 EndBookMarks:   '                 ------------- Tree --------------', 0]
[NumberOfBookMarks: 0]

StoreBookMark:
    call CreateTreeViewList
    If D$BookMarks = 0
        call 'RosMem.VMemAlloc' BookMarks, 01000 | mov D$NumberOfBookMarks 2
        call 'USER32.SendDlgItemMessageA' D$ShowTreeHandle, 100, &LB_INSERTSTRING, 0,
                                          EndBookMarks
        call 'USER32.SendDlgItemMessageA' D$ShowTreeHandle, 100, &LB_INSERTSTRING, 0,
                                          BookMarksTitle
    End_If
    mov edi D$BookMarks, al 0, ecx 01000
L0: repne scasb | cmp B$edi 0 | jne L0<
    push edi
        mov eax ToBeBookMarked
        While B$eax <> 0 | inc eax | End_While
        sub eax ToBeBookMarked
        If ecx <= eax
            call 'USER32.MessageBoxA' D$hwnd, FullBookMarks, Argh, &MB_SYSTEMMODAL
            pop edi | jmp L9>
        End_If
        mov ecx eax, esi ToBeBookMarked
        rep movsb
        mov al ' ' | stosb | mov al 0 | stosb
    pop edi

    call 'USER32.SendDlgItemMessageA' D$ShowTreeHandle 100  &LB_INSERTSTRING 1 edi
    inc D$NumberOfBookMarks
L9: ret
____________________________________________________________________________________________

Proc ReInsertBookMarks:

    mov D$NumberOfBookMarks 2
    call 'USER32.SendDlgItemMessageA' D$ShowTreeHandle 100  &LB_INSERTSTRING 0, EndBookMarks
    call 'USER32.SendDlgItemMessageA' D$ShowTreeHandle 100  &LB_INSERTSTRING 0, BookMarksTitle
    mov esi D$BookMarks | inc esi
    .While B$esi > 0
        call 'USER32.SendDlgItemMessageA' D$ShowTreeHandle 100  &LB_INSERTSTRING 1 esi
        inc D$NumberOfBookMarks
        While B$esi <> 0
            inc esi
        End_While
        inc esi
    .End_While

EndP
____________________________________________________________________________________________

DeleteBookMark:
    call CreateTreeViewList
    call 'USER32.SendDlgItemMessageA' D$ShowTreeHandle 100  &LB_FINDSTRING 0-1 D$BookMarkPtr
    call 'USER32.SendDlgItemMessageA' D$ShowTreeHandle 100  &LB_DELETESTRING eax 0
    mov edi D$BookMarkPtr, esi edi
    add esi D$BookMarkLen | While B$esi > 0 | inc esi | End_While | inc esi
    mov ecx D$BookMarks | add ecx 01000 | sub ecx esi | rep movsb

  ; Delete the 2 added titles if no more BookMarks, delete the .BKM File and release Mem:
    dec D$NumberOfBookMarks
    If D$NumberOfBookMarks = 2
        call 'USER32.SendDlgItemMessageA' D$ShowTreeHandle 100  &LB_DELETESTRING 0 0
        call 'USER32.SendDlgItemMessageA' D$ShowTreeHandle 100  &LB_DELETESTRING 0 0
        call DeleteBookMarkFile

        call 'RosMem.VMemFree' D$BookMarks | mov D$BookMarks 0
    End_If
ret
____________________________________________________________________________________________

DeleteBookMarkFile:
    mov D$NumberOfBookMarks 0
    mov edi SaveFilter, al 0, ecx 0-1 | repne scasb
    While B$edi <> '.'
        dec edi
    End_While

    push D$edi, edi
        mov D$edi '.BKM'

        call 'KERNEL32.FindFirstFileA' SaveFilter FindFileData

        .If eax <> &INVALID_HANDLE_VALUE
            call 'KERNEL32.FindClose' eax
            call 'KERNEL32.DeleteFileA' SaveFilter
        .End_If
    pop edi, D$edi
ret


____________________________________________________________________________________________
____________________________________________________________________________________________

EncodeBoxError:
    call ErrorMessageBox 0, D$ErrorMessagePtr
    ;mov esp D$OldStackPointer | sub esp 4
    ;Ros_RestoreStack ; | sub esp 4 ??? bug on esp 4 see EncodeError  movss edi XMM0
ret
____________________________________________________________________________________________

MarginRightClick:
    On D$BreakPointsTables = 0, call InitBreakPointsTables

    call MouseTextPos D$MousePosX, D$MousePosY, D$SrcEditor.FontWidth, D$SrcEditor.FontHeight, SrcEditor.CaretLine
    ;push ebx
    call SearchTxtPtr D$SrcEditor.UpperLine, D$SrcEditor.SourceEnd, eax, D$SrcEditor.CaretLine;ebx
    mov D$BreakPointLocation eax
    ;pop ebx

    mov D$SrcEditor.PhysicalCaretRow eax, D$SrcEditor.CaretRow eax, D$StartBlockCol eax, D$EndBlockCol eax
    mov ebx D$SrcEditor.CaretLine, D$StartBlockLine ebx, D$EndBlockLine ebx

    mov D$SrcEditor.CaretRow 1

    ;mov eax D$BreakPointLocation
    call IsEaxInBpOnTable D$BreakPointLocation

    call CreateBpMenu
ret
____________________________________________________________________________________________

Proc DoubleClick:

    call MouseTextPos D$MousePosX, D$MousePosY, D$SrcEditor.FontWidth, D$SrcEditor.FontHeight, SrcEditor.CaretLine

    mov D$SrcEditor.PhysicalCaretRow eax, D$SrcEditor.CaretRow eax, D$StartBlockCol eax, D$EndBlockCol eax
    mov ebx D$SrcEditor.CaretLine, D$StartBlockLine ebx, D$EndBlockLine ebx

    .If D$CfgData.DBPMenuOn = DOUBLE_CLICK_ACTION
        If B$ClickOnMargin = &TRUE
            call DoubleClickMarginAction D$SrcEditor.CaretRow, D$SrcEditor.CaretLine
            ExitP
        End_If
    .End_If

    call SearchTxtPtr D$SrcEditor.UpperLine, D$SrcEditor.SourceEnd, D$SrcEditor.CaretRow, D$SrcEditor.CaretLine
    mov esi eax
    ; see InternalRightClick
    ;mov al B$esi | call WordEdge | On B$Edge = &TRUE, ExitP;ret
    call WordEdgeNew esi | On eax = &TRUE, ExitP
    call GetWordEdgeStart esi
    inc eax ; Skip starting edge
    mov D$BlockStartTextPtr eax
    call GetWordEdgeEnd esi
    dec eax ; Skip ending edge
    mov D$BlockEndTextPtr eax

    mov D$BlockInside &TRUE
    call SetCaret SrcEditor, D$BlockEndTextPtr
    call AskForRedraw
    call RightClickOnBlock

EndP
____________________________________________________________________________________________

[MovingBack: ?]

Proc BackClick:

    mov eax D$SrcEditor.SourceStart | On D$SrcEditor.SourceEnd = eax, ExitP;ret

    If B$MovingBack = &FALSE              ; BackTable store old pos, not last new one.
      call StorePosInBackTable D$SrcEditor.UpperLine            ; here we add last new one to allow Forward
      sub bl 4                            ; moves completion.
      mov D$BackTablePtr ebx, B$MovingBack &TRUE
    End_If

    mov ebx D$BackTablePtr | sub bl 4
    If D$ebx = 0                          ; If Start pointer, lock on it
        call StartEdition | call AskForRedraw | ExitP
    End_If

;L1:
    mov eax D$ebx
    mov D$BackTablePtr ebx
    mov D$SrcEditor.UpperLine eax
    mov D$SrcEditor.CaretRow 1, D$SrcEditor.CaretLine 0, D$SrcEditor.CurrentWritingPos eax
    call TryToMove D$SrcEditor.SourceStart, D$SrcEditor.SourceEnd
    call ResetUpperline
    call AskForRedraw
;L9: ;ret

EndP
____________________________________________________________________________________________

Proc ForwardClick:

    mov eax D$SrcEditor.SourceStart | On D$SrcEditor.SourceEnd = eax, ExitP;ret
    mov ebx D$BackTablePtr | add bl 4
    mov eax D$ebx
    If eax <> 0
    ;cmp eax 0 | je L9>
        mov D$BackTablePtr ebx
        mov D$SrcEditor.UpperLine eax
        mov D$SrcEditor.CaretRow 1, D$SrcEditor.CaretLine 0, D$SrcEditor.CurrentWritingPos eax
        call TryToMove D$SrcEditor.SourceStart, D$SrcEditor.SourceEnd | call ResetUpperline | call AskForRedraw
;L9: ;ret
    End_If

EndP
____________________________________________________________________________________________

; If text lenght have change between two right-click moves, D$Upperline may point to
; any char in a line. We ensure start of line in D$Upperline:

Proc ResetUpperline:

    mov esi D$SrcEditor.Upperline
    While B$esi-1 <> LF
        dec esi
    End_While
    mov D$SrcEditor.Upperline esi
;;
L0: 
    cmp B$esi-1 LF | je L9>
        dec esi | jmp L0<
L9: 
    mov D$SrcEditor.Upperline esi
;;
;ret
EndP
____________________________________________________________________________________________
































































