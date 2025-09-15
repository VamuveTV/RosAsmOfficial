TITLE Parsers
____________________________________________________________________________________________
; Maintainer: Rikkert Wiggerink (EvilBro)
; Started: Somewhere in april 2003
; Email: r.wiggerink@student.utwente.nl
____________________________________________________________________________________________
;;
29-4-2003:
 This is the first version of the rewritten parsers in an official RosAsm release.
 This is by no means the end of the revision. :)
  
 The philosophy behind this revision:
    The routines that previously cleaned up the source have been replaced and split up into 
    many different routines (duplicate actions were removed). This is done for maintainance 
    purposes. Anyone who has taken a look at the old routines will see the importance of this 
    split up (from a maintainance point of view anyway :) )
    
    There will be some people who will think the clean up needs to be done in a single routine
    (Yes, I mean Kenny :) ). This will not work. It is what Betov started with when the old
    routines were written (and we all know the hell that followed from that... at least I do).
    There is also no need for the extra performance a single clean up routine would bring.
    On my Pentium 90 compilation of RosAsm takes 39.8 seconds with the new routines and 
    38.5 seconds with the old routines (average timing values used). That means that the new 
    routines are roughly a second slower (on a source like RosAsm). However, this second is 
    completely insignificant compared to the total compile time.

 All parsers I've written expect the source to be in CodeSourceA. They will either modify the 
 source in CodeSourceA directly or copy/modify the source to CodeSourceB. On exiting a routine
 the source will be in CodeSourceA. This is done for simplicity.

 Anyway, I expect that now this version is implemented in an official RosAsm release, errors 
 are bound to turn up. Just post them on the RosAsm forum or mail them directly to me and 
 I'll fix them.

 BTW 'Kill' means 'replace by spaces'. 'Strip' means 'replace by nothing'.
;;
____________________________________________________________________________________________
____________________________________________________________________________________________
; NewCopyToCodeSourceA replaces CopyToCodeSourceA which always used CodeSource as the <Source>.
; usage: call NewCopyToCodeSourceA <Source> <SourceLength>

Proc NewCopyToCodeSourceA:
    Arguments @InputPointer, @Output, @Length, @pCopyOfCodeLen
    Uses ecx

    mov ecx D@pCopyOfCodeLen
    If ecx <> 0
        mov eax D@Length | mov D$ecx eax
    End_If

    call 'RosMem.FastMemcpy' D@Output, D@InputPointer, D@Length

EndP

;;
 This was created specifically for the profiler. However i removed it completelly. We already have a profile library for RosAsm called Codetune
Proc InjectedCopyToCodeSourceA:
    Arguments @Input, @Output, @pLength
    Local @InitSize
    Uses esi, edi, ecx

    mov eax D@pLength | mov ecx D$eax | mov D@InitSize ecx

    mov esi InjectedTIME_COUNT
    mov edi D@Output
    mov ecx D$InjectedTIME_COUNT_Len; | mov D$StripLen ecx
    ;rep movsb
    call 'RosMem.FastMemcpy' edi, esi, ecx
    add edi ecx

    mov esi D@Input
    add ecx D@InitSize
    ;mov ecx D@InitSize | add D$StripLen ecx
    ;rep movsb
    call 'RosMem.FastMemcpy' edi, esi, ecx
    mov eax D@pLength | mov D$eax ecx

EndP
;;

____________________________________________________________________________________________
____________________________________________________________________________________________


Proc CoolParsersOnInc: ; CoolParsers
    Arguments @InputSrc, @SourceLenght

    call CheckTextDelimitersPairing D@InputSrc, D@SourceLenght
    call KillMultiLineComments D@InputSrc, D@SourceLenght ; and Comments
    ; call KillSingleLineComments D@InputSrc, D@SourceLenght
    call NewKillVirtualCRLF D@InputSrc, D@SourceLenght
    call KillMeaninglessCommas D@InputSrc, D@SourceLenght

EndP

____________________________________________________________________________________________

;;
    HotParsers are parsers that can change the position of statements in the source.
    Therefore, since many functions exchanges the pointers from Input (CodeSourceA) and Output (CodeSourceB)
    it is advisable to use long pointers to the memory buffers of input, output and lenght, rather then their direct
    addresses in memory.
    This is because when we swicth teh addresses we may loose the correct adddress we want to be used. Ex:
    1st Step
        CodeSourceA = Address10000
        CodeSourceB = Address20000
    2nd Step
        on switch they will become
        CodeSourceA = Address20000
        CodeSourceB = Address10000

    So, on or functions instead doing call Myfunction D$CodeSourceA, D$CodeSourceB, D$SrcLenght
    we need to use their long ointers to prevent loosing their address if other function swicthed their memory addresses, like this:
    call Myfunction CodeSourceA, CodeSourceB, SrcLenght
;;

Proc HotParsers:
    Arguments @pInput, @pOutput, @pInputLenght, @pInputStatementTbl, @pOutputStatementTbl, @pStatementDataStruct

    call TranslateAsciiToMyAscii D@pInput, D@pInputLenght
    call StripUnderscore D@pInput, D@pOutput, D@pInputLenght

    ;On B$ProfilerFlag = &TRUE, call InjectDashLines

    call RemoveDuplicatedSpaces D@pInput, D@pOutput, D@pInputLenght
    call RemoveDuplicatedEOI D@pInput, D@pOutput, D@pInputLenght
    ; check here later. See description, i posted an example that one thing that may crash rosasm
    call StripUnneededSpaces D@pInput, D@pOutput, D@pInputLenght
    call ConvertCommasToSpace D@pInput, D@pInputLenght

     ; see if we really need to add 2 extra EOI at the end here
    call StripUnneededEOI D@pInput, D@pOutput, D@pInputLenght
    call ConvertEOIinBracketsTOmeEOI D@pInput, D@pInputLenght
    call ExtendLocalSymbols D@pInput, D@pOutput, D@pInputLenght

    call IdentifyVirtualData D@pInput, D@pInputLenght

    ;call CheckDataIntegrity (Note on 09/03/2025) we definitelly need a data verification routine
    ; need a routine here to fix the error described in StripUnneededSpaces . See: StoreDatas
    call ReorderSource D@pInput, D@pOutput, D@pInputLenght, D@pInputStatementTbl, D@pOutputStatementTbl, D@pStatementDataStruct

EndP
____________________________________________________________________________________________

; Added on 18/07/2018. This is absolutelly mandatory. Don´ remove this. We must remove all duplications of EOI 1st to avoid them to be
; incorrectly removed from inside StripUnneededSpaces. See HotParsers and follow the example below:

;;

[FloatMatrix4x4a: F$   7
                  F$ 1,   D$ 2,  F$ 5,   10,
                       1.0,    0,   0, -1.0,
                         0,  1.0,   0,  1.0,
                      +1.0, -1.0, 1.0,    5
                      F$ 18 15.9,
                      W$ 17, B$ "guga"
                      R$ 18, D$ 15]

Main:

push FloatMatrix4x4a
ret

The older version was eating the EOI immediatelly after the word "guga" and on all other values that don´t have a comma separator inside the data chain
such as in the 2nd Float (F$) or after the 5 value

;;

Proc RemoveDuplicatedEOI:
    Arguments @pInput, @pOutput, @pInputLenght
    Local @OutputStart, @StringEnd
    Uses esi, edi

    mov eax D@pInput | mov esi D$eax
    mov eax D@pInputLenght | mov edi D$eax | add edi esi | mov D@StringEnd edi
    mov eax D@pOutput | mov edi D$eax | mov D@OutputStart edi

    ; Ensure that the source starts with an EOI
    .If B$esi <> EOI
        mov B$edi EOI
        inc edi
        If B$esi = space ; and if it starts with a space, bypass it
            inc esi
        End_If
    .End_If

    .While esi < D@StringEnd
        .If B$esi = TextSign
            call CopyStatementText esi, edi | add esi eax | add edi eax
            movsb
        .Else_If B$esi = EOI
            If B$edi-1 = EOI
                inc esi
            Else_If B$edi-1 = space ; cannot have spaces before or after EOI
                dec edi
                movsb
            Else
                movsb
            End_If
        .Else_If B$esi = space
            If B$edi-1 = EOI
                inc esi
            Else_If B$edi-1 = space ; cannot have spaces before or after EOI
                inc esi
            Else
                movsb
            End_If
        .Else
            movsb
        .End_If
    .End_While

    mov eax edi | sub eax D@OutputStart
    mov edi D@pInputLenght | mov D$edi eax ; save new lenght to buffer
    ; and switch. Copy the output contents to input and vice-versa.
    call ExchangPointers D@pInput, D@pOutput

EndP

; check to see if the data notations and values are ok:

;;
Necessary to fix things like this that was causing an error added on 18/07/2018

[FloatMatrix4x4a: F$   7,    2,   5,   10,
                       1.0,    0,   0, -1.0,
                         0,  1.0,   0,  1.0,
                      -1.0, -1.0, 1.0,    5]

Main:

push FloatMatrix4x4a
ret
;;

Proc RemoveDuplicatedSpaces:
    Arguments @pInput, @pOutput, @pInputLenght
    Local @OutputStart, @StringEnd
    Uses esi, edi

    mov eax D@pInput | mov esi D$eax
    mov eax D@pInputLenght | mov edi D$eax | add edi esi | mov D@StringEnd edi
    mov eax D@pOutput | mov edi D$eax | mov D@OutputStart edi

    .While esi < D@StringEnd
        .If B$esi = TextSign
            call CopyStatementText esi, edi | add esi eax | add edi eax
            movsb
        .Else_If_Or B$esi = space, B$esi = CommaSign
            If B$edi-1 = space
                inc esi
            Else_If B$edi-1 = CommaSign
                mov B$edi-1 space
                inc esi
            Else
                movsb
            End_If
        .Else
            movsb
        .End_If
    .End_While

    mov eax edi | sub eax D@OutputStart
    mov edi D@pInputLenght | mov D$edi eax ; save new lenght to buffer
    ; and switch. Copy the output contents to input and vice-versa.
    call ExchangPointers D@pInput, D@pOutput


EndP


________________________________________________________________________________________________

; eax returns the lenght of the cleaned block
Proc DeleteMultilineBlock:
    Arguments @InputSrc, @SrcEnd
    Local @AlmostEnd
    Uses esi

    mov esi D@InputSrc
    mov eax D@SrcEnd | sub eax 4 | mov D@AlmostEnd eax
    mov W$esi '  ' | add esi 2
    .Do
        ..If W$esi = CRLF
            .If_And W$esi+2 = ';;', esi <> D@AlmostEnd, W$esi+4 = CRLF ; TRUE end multiuline comment found;MLC 0A0D3B3B
                mov D$esi '    ' | add esi 4 | jmp L1> ; we go out the loop
            .Else_If_And W$esi+2 = ';;', esi = D@AlmostEnd
                If W$esi+4 = CRLF
                    mov D$esi '    ' | add esi 4 | jmp L1> ; we go out the loop
                Else
                    call DeleteSingleLineBlock esi, D@SrcEnd | add esi eax
                End_if
            .Else
                mov W$esi '  ' | add esi 2
            .End_If
        ..Else
            call DeleteSingleLineBlock esi, D@SrcEnd | add esi eax
        ..End_If
    .Loop_Until esi >= D@SrcEnd

L1:
    mov eax esi
    sub eax D@InputSrc

EndP

________________________________________________________________________________________________
;;
    Here, the 1st byte of the Source starts with an ';'. So we are safe to kill it
    eax returns the lenght of the cleaned block
;;
Proc DeleteSingleLineBlock:
    Arguments @InputSrc, @SrcEnd

    mov eax D@InputSrc

    mov B$eax ' ' | inc eax ; kill 1st ';'
    Do
        If B$eax < ' '
            ;mov B$eax ' '
            jmp L1> ; we go out the loop
        Else
            mov B$eax ' ' | inc eax
        End_If
    Loop_Until eax >= D@SrcEnd

L1:
    sub eax D@InputSrc

EndP

________________________________________________________________________________________________

; Titles are converted to spaces. and also convert the text data (single line and multiline texts are converted to TextSign)
; ConvertTextSigns

Proc KillTitles:
    Arguments @InputSrc, @SourceLength
    Local @SrcEnd
    Uses esi

    mov esi D@SourceLength | add esi D@InputSrc | mov D@SrcEnd esi
    mov esi D@InputSrc

    .While esi < D@SrcEnd
        .If B$esi = '"'
            mov B$esi TextSign
            Do | inc esi | Loop_Until B$esi = '"'
            mov B$esi TextSign
        .Else_If B$esi = "'"
            mov B$esi TextSign
            Do | inc esi | Loop_Until B$esi = "'"
            mov B$esi TextSign
        .Else_If_And D$esi = 'TITL', B$esi-1 = LF, W$esi+4 = 'E '
            Do | mov B$esi ' ' | inc esi | Loop_Until B$esi < ' '
        .End_If
        inc esi
    .End_While

EndP
________________________________________________________________________________________________


; See development CheckBracketsPairing
;;
    THis fucntion needs a complet review. It crashes if i do this:


    Pasting this will lead to a crash here CheckPairings inside FromDataToStructure
[ DBG_Parameter2.Data: B$ 0 #256
 DBG_Parameter3.ParamType: D$ 0
 DBG_Parameter3.OpType: D$ 0
 DBG_Parameter3.DataSize: D$ 0
 DBG_Parameter3.Data: B$ 0 #256
;;
;[DummyCheck: D$ 0]

Proc CheckPairings:
    Arguments @InputSrc, @SourceLength
    Local @SrcEnd, @InsideBrackets, @OpenSignsCount, @FirstParenthesis, @FirstVirtualBracket, @FirstBracket, @VirtualBracketsCount
    Uses esi, ecx

    mov esi D@InputSrc | mov D@SrcEnd esi
    mov ecx D@SourceLength | add D@SrcEnd ecx

    mov D@InsideBrackets &FALSE
    mov D@OpenSignsCount 0, D@VirtualBracketsCount 0

    .While esi < D@SrcEnd
        ..If B$esi = TextSign
            call GetStatementTextlenght esi | add esi eax
            inc esi ; Bypass last text sign
        ..Else_If B$esi = '['
            If D@InsideBrackets = &TRUE
                call PairingError esi, D@OpenSignsCount, D@FirstParenthesis, D@FirstVirtualBracket, D@FirstBracket, D@VirtualBracketsCount
            Else_If D@VirtualBracketsCount <> 0
                call PairingError esi, D@OpenSignsCount, D@FirstParenthesis, D@FirstVirtualBracket, D@FirstBracket, D@VirtualBracketsCount
            Else_If D@OpenSignsCount <> 0
                call PairingError esi, D@OpenSignsCount, D@FirstParenthesis, D@FirstVirtualBracket, D@FirstBracket, D@VirtualBracketsCount
            Else
                mov D@InsideBrackets &TRUE, D@FirstBracket esi
            End_If
            inc esi
        ..Else_If B$esi = ']'
            If D@VirtualBracketsCount <> 0
                call PairingError esi, D@OpenSignsCount, D@FirstParenthesis, D@FirstVirtualBracket, D@FirstBracket, D@VirtualBracketsCount
            Else_If D@OpenSignsCount <> 0
                call PairingError esi, D@OpenSignsCount, D@FirstParenthesis, D@FirstVirtualBracket, D@FirstBracket, D@VirtualBracketsCount
            Else_If D@InsideBrackets = &FALSE
                call PairingError esi, D@OpenSignsCount, D@FirstParenthesis, D@FirstVirtualBracket, D@FirstBracket, D@VirtualBracketsCount
            End_If
            mov D@InsideBrackets &FALSE
            inc esi
        ..Else_If B$esi = '{'
            mov D@FirstVirtualBracket esi
            .If D@InsideBrackets = &FALSE
                If D@VirtualBracketsCount > 0
                    call PairingError esi, D@OpenSignsCount, D@FirstParenthesis, D@FirstVirtualBracket, D@FirstBracket, D@VirtualBracketsCount
                End_If
            .End_If
            inc D@VirtualBracketsCount
            inc esi
        ..Else_If B$esi = '}'
            dec D@VirtualBracketsCount
            If D@VirtualBracketsCount = 0-1
                call PairingError esi, D@OpenSignsCount, D@FirstParenthesis, D@FirstVirtualBracket, D@FirstBracket, D@VirtualBracketsCount
            End_If
            inc esi
        ..Else_If B$esi = '('
            On D@OpenSignsCount = 0, mov D@FirstParenthesis esi
            inc D@OpenSignsCount
            inc esi
        ..Else_If B$esi = ')'
            dec D@OpenSignsCount
            If D@OpenSignsCount = 0-1
                call PairingError esi, D@OpenSignsCount, D@FirstParenthesis, D@FirstVirtualBracket, D@FirstBracket, D@VirtualBracketsCount
            End_If
            inc esi
        ..Else
            inc esi
        ..End_If

    .End_While

    If D@InsideBrackets = &TRUE
        mov B$esi '['
        call PairingError esi, D@OpenSignsCount, D@FirstParenthesis, D@FirstVirtualBracket, D@FirstBracket, D@VirtualBracketsCount
    Else_If D@VirtualBracketsCount <> 0
        mov B$esi '{'
        call PairingError esi, D@OpenSignsCount, D@FirstParenthesis, D@FirstVirtualBracket, D@FirstBracket, D@VirtualBracketsCount
    Else_If D@OpenSignsCount <> 0
        mov B$esi ')'
        call PairingError esi, D@OpenSignsCount, D@FirstParenthesis, D@FirstVirtualBracket, D@FirstBracket, D@VirtualBracketsCount
    End_If

EndP

Proc PairingError:
    Arguments @InputSrc, @OpenSignsCount, @FirstParenthesis, @FirstVirtualBracket, @FirstBracket, @VirtualBracketsCount
    Local @BaseInput, @IsBaseSrc
    Uses esi

    mov esi D@InputSrc
    ; Pointing the unpairing error:
    .If B$esi = '['
        If D@VirtualBracketsCount <> 0
            mov esi D@FirstVirtualBracket
        Else_If D@OpenSignsCount <> 0
            mov esi D@FirstParenthesis
        Else
            mov esi D@FirstBracket
        End_If
    .Else_If B$esi = ']'
        If D@VirtualBracketsCount <> 0
            mov esi D@FirstVirtualBracket
        Else_If D@OpenSignsCount <> 0
            mov esi D@FirstParenthesis
        Else
            ;
        End_If
    .Else_If B$esi = '{'
        mov esi D@FirstVirtualBracket
    .Else_If B$esi = '}'
        ;
    .Else_If B$esi = '('
        mov esi D@FirstParenthesis
    .Else_If B$esi = ')'
        ;
    .End_If

    mov D@IsBaseSrc &TRUE
    mov eax D$CodeSourceA
    If D$SrcEditor.SourceStart = 0
       mov eax D$CodeSourceA
       mov D@IsBaseSrc &FALSE ; only when The CodeSource is not empty (cases of AsmMain for example and not encode/decode or data to structure)
    Else
        mov eax D$SrcEditor.SourceStart
    End_If
    mov D@BaseInput eax

    sub esi D$CodeSourceA | add esi D@BaseInput;D$CodeSource
    mov eax esi
    While B$esi > LF | dec esi | End_While | inc esi
    While B$eax > LF | inc eax | End_While | dec eax
    mov D$BlockStartTextPtr esi, D$BlockEndTextPtr eax, D$BlockInside &TRUE
    If D@IsBaseSrc = &TRUE
        mov D$SrcEditor.UpperLine esi
        call UpOneLine SrcEditor.UpperLine, D@BaseInput
        call UpOneLine SrcEditor.UpperLine, D@BaseInput
        call UpOneLine SrcEditor.UpperLine, D@BaseInput
    End_if

    mov esi D@InputSrc
  ; Set the Error Message Text:
    .If B$esi = '['
        If D@VirtualBracketsCount <> 0
            mov eax UnPairedNestedBrackets
        Else_If D@OpenSignsCount <> 0
            mov eax D$ParenthesisPtr
        Else
            mov eax D$OrphanBracketPtr
        End_If
    .Else_If B$esi = ']'
        If D@VirtualBracketsCount <> 0
            mov eax D$UnPairedNestedBracketsPtr
        Else_If D@OpenSignsCount <> 0
            mov eax D$ParenthesisPtr
        Else
            mov eax D$OrphanBracketPtr
        End_If
    .Else_If B$esi = '{'
        mov eax D$UnPairedNestedBracketsPtr
    .Else_If B$esi = '}'
        mov eax D$UnPairedNestedBracketsPtr
    .Else_If B$esi = '('
        mov eax D$ParenthesisPtr
    .Else_If B$esi = ')'
        mov eax D$ParenthesisPtr
    .Else
        mov eax D$unknownPtr
    .End_If

    mov edi CookedErrorMessage, esi D$BlockStartTextPtr
    While esi < D$BlockEndTextPtr
        movsb | On edi = EndOfCookedErrorMessage, jmp L2>
    End_While

L2: mov B$edi 0

    mov B$Errorlevel 9 | error eax

EndP
____________________________________________________________________________________________

Proc ReplaceParaMacrosBrackets:
    Arguments @InputSrc, @SourceLength
    Local @SrcEnd, @InsideParaMacro, @InsideBrackets
    Uses esi, ebx

    mov esi D@SourceLength | add esi D@InputSrc | mov D@SrcEnd esi
    mov esi D@InputSrc

    mov D@InsideBrackets &FALSE, D@InsideParaMacro &FALSE

    .While esi < D@SrcEnd
        ..If B$esi = TextSign
            call GetStatementTextlenght esi | add esi eax
            inc esi
        ..Else_If B$esi = '['
            mov D@InsideBrackets &TRUE
            inc esi
        ..Else_If B$esi = ']'
            mov D@InsideBrackets &FALSE
            inc esi
        ..Else_If B$esi = '{'
            inc esi
            .If D@InsideBrackets = &FALSE
                mov B$esi-1 OpenParaMacro
                mov D@InsideParaMacro &TRUE
            .Else
                mov ebx esi | dec ebx
                While B$ebx <> '['
                    dec ebx
                    If_Or B$ebx = '|', B$ebx = LF
                        jmp L2>
                    Else_If B$ebx > ' '
                        mov B$esi-1 OpenParaMacro
                        mov D@InsideParaMacro &TRUE | jmp L2>
                    End_If
                End_While
            .End_If
            L2:
        ..Else_If B$esi = '}'
            inc esi
            If D@InsideParaMacro = &TRUE
                mov B$esi-1 CloseParaMacro
                mov D@InsideParaMacro &FALSE
            End_If
        ..Else
            inc esi
        ..End_If
    .End_While

EndP
________________________________________________________________________________________________

;;
    NewCountStatements

    This function counts the total amount of statements and create the necessary memory tables for them
    The statements on this step is basically pointers to the main Source Code (loaded at the start in CodeSource) that may
    contains equates, macros, variables, operands etc.
    
    CodeSource is the file loaded directly embedded from a RosAsm file (The .src section) or a standard asm file.
    Generally it is loaded from functions such as: LoadMainFile 

    In the statement table we are storing the address of the statements in thee unaltered source (Generally CodeSource)
    which is the one that was opened at the start

    Parameters:
    
        InputSrc(in) - The inputed source. The original source opened. Generally it was labeled as CodeSource
        SrcFiltered(in) - The filtered source. This is the filtered (encoded) source. It is in fact a copy of InputSrc after passed through CoolParsers function
        FilteredSourceLength(in) - The lenght of the filtered source
        pStatementTbl1(out) - Pointer to a buffer that will store statement table structure from where the statements will be stored.
                              What is saved in the statement table structure is only a array of pointers to the original source (The inputed src) not filtered
                              generally, this was labeled as StatementsTable. The statement table is formed like this:
                                [StatementsTable.Data1: D$ CodeSourceAddress1
                                 StatementsTable.Data2: D$ CodeSourceAddress2
                                 StatementsTable.Data3: D$ CodeSourceAddress3
                                 StatementsTable.Data4: D$ CodeSourceAddress4
                                ...]
                              Where each address in the array element of the StatementsTable corresponds to a pointer to a statement in the original source (Codesource)
        pStatementTbl2(out) - A pointer to a buffer that will contains a copy of the statement table. Due to the several steps in RosAsm this buffer will be used
                              as a placeholder from where the true statement will be copied onto and later exchanged by the ongoing functions such as:
                              ReorderSource inside HotParsers function etc
        pStatementDataStruct(out/opt) - Pointer to a StatementTbl that will receive the information about the statements.

    If the function sucess, it returns TRUE. If Fails, return FALSE

    Remarks:
        We need also to count Equates and structures that comes on a form of multiline, such as:

        [BPTable.AddressDis 0
            BPTable.TypeDis 4
            BPTable.StateDis 5
            BPTable.ReservedDis 6
            BPTable.OverwrittenDis 7]



;;

; this structure holds all necessary information regarding the statements. Its is created in NewCountStatements and filled in ReorderSource
; Data/Equates/Macro, Virtual Data, Code

[StatementTblData:
 StatementTbl.Count: D$ 0   ; The total amount of statements found
 StatementTbl.Address: D$ 0 ; The starting address of the statement table in memory
 StatementTbl.Macros.Count: D$ 0
 StatementTbl.Macros.Address: D$ 0
 StatementTbl.VirtualData.Count: D$ 0
 StatementTbl.VirtualData.Address: D$ 0
 StatementTbl.Code.Count: D$ 0
 StatementTbl.Code.Address: D$ 0]


[StatementTbl.CountDis 0
 StatementTbl.AddressDis 4
 StatementTbl.Macros.CountDis 8
 StatementTbl.Macros.AddressDis 12
 StatementTbl.VirtualData.CountDis 16
 StatementTbl.VirtualData.AddressDis 20
 StatementTbl.Code.CountDis 24
 StatementTbl.Code.AddressDis 28]

[Size_Of_StatementTbl 32]

[Sz_NewCountStatements: B$ "NewCountStatements function:", 0]
[Sz_NCntStatEmptySrc: B$ "The Inputed Source is empty. You need to fill in the proper parameter of the function NewCountStatements
Please provide the inputed text (source code) on the InputSrc parameter", 0]



Proc NewCountStatements:
    Arguments @InputSrc, @SrcFiltered, @FilteredSourceLength, @pStatementTbl1, @pStatementTbl2, @pStatementDataStruct
    Local @SrcEnd, @StatementsCounter, @LinesCounter, @DontCountNext, @StatementSize, @Delta, @StartStatement
    Uses esi, edi, ecx, edx

    If D@InputSrc = 0
        call CloseProgressBar
        call 'USER32.MessageBoxA' 0, Sz_NCntStatEmptySrc, Sz_NewCountStatements, &MB_OK
        mov B$CompileErrorHappend &TRUE
        mov eax &FALSE | ExitP ; direct error. Abort, pop caller and return to Message Loop
    End_If

    mov esi D@FilteredSourceLength | add esi D@SrcFiltered | mov D@SrcEnd esi
    mov esi D@SrcFiltered

    ; How many statements:
    mov D@StatementsCounter 0
    mov D@LinesCounter 0
    mov D@DontCountNext &FALSE
    .While esi < D@SrcEnd
        ..If B$esi = TextSign
            call GetStatementTextlenght esi | add esi eax
            inc esi
        ..Else_If B$esi = LF
            mov D@DontCountNext &FALSE
            inc esi
        ..Else_If B$esi = '|'
            mov D@DontCountNext &FALSE
            inc esi
        ..Else_If B$esi = '['
            inc D@LinesCounter
            .Do
                If B$esi = TextSign
                    call GetStatementTextlenght esi | add esi eax
                    inc esi
                ;Else_If B$esi = LF ; for multiline equates or macros or data
                 ;   inc D@LinesCounter | inc esi
                Else
                    inc esi
                End_If
            .Loop_Until B$esi = ']'
            inc esi
            mov D@DontCountNext &FALSE
        ..Else_If B$esi > ' '
            .If B$esi <> '_'
                If D@DontCountNext = &FALSE
                    inc D@LinesCounter
                    mov D@DontCountNext &TRUE
                End_If
            .End_If
            inc esi
        ..Else
            inc esi
        ..End_If
    .End_While

; set mem tables:

L9: If D@LinesCounter = 0
        call CloseProgressBar
        call 'USER32.MessageBoxA' 0, {B$ "RosAsm can't compile empty files", 0}, {B$ 'Sorry', 0}, &MB_OK
        mov B$CompileErrorHappend &TRUE
        ;Ros_RestoreStack |
        mov eax &FALSE | ExitP ; direct error. Abort, pop caller and return to Message Loop
    End_If

    mov eax D@LinesCounter | add eax 20 | shl eax 3  ; 2 > dword +1 > security
    mov D@StatementSize eax
    call 'RosMem.VMemAlloc' D@pStatementTbl1, eax
    mov edi eax | mov D@StartStatement eax
    call 'RosMem.VMemAlloc' D@pStatementTbl2, D@StatementSize

    ; StoreStatements:
    ; The Statement table address is defined as:
    ; Statement = CurInput - Input + OriginalSrc
    ; Statement = CurInput + (Input - OriginalSrc); therefore Delta = Input - OriginalSrc
    ; Statement = CurINput+Delta
    ; New statement = Statement-CurINput = Delta.
    ; Therefore, NewStatement = esi(Current StatementPos) - Delta

    ; Ajust from CodeSource to CodeSourceA.
    mov eax D@SrcFiltered | sub eax D@InputSrc | mov D@Delta eax

    mov esi D@SrcFiltered
    mov D@DontCountNext &FALSE
    ; mov D$StatementsPtr edi ; No longer needed to get the pointer to the last statement
    mov eax esi | sub eax D@Delta
    mov eax D@InputSrc | mov D$edi eax

    .While esi < D@SrcEnd
        ..If B$esi = TextSign
            call GetStatementTextlenght esi | add esi eax
            inc esi
        ..Else_If B$esi = LF
            mov D@DontCountNext &FALSE
            inc esi
        ..Else_If B$esi = '|'
            mov D@DontCountNext &FALSE
            inc esi
        ..Else_If B$esi = '['

            mov eax esi | sub eax D@Delta | stosd ; store the address of the statement in the statement table array and increment the aarray index.
            .Do
                If B$esi = TextSign
                    call GetStatementTextlenght esi | add esi eax
                    inc esi
                Else
                    inc esi
                End_If
            .Loop_Until B$esi = ']'
            mov D@DontCountNext &FALSE
            inc esi
        ..Else_If B$esi > ' '
            .If B$esi <> '_'
                If D@DontCountNext = &FALSE
                    mov eax esi | sub eax D@Delta | stosd; | add D$StatementsPtr 4
                    mov D@DontCountNext &TRUE
                End_If
            .End_If
            inc esi
        ..Else
            inc esi
        ..End_If
    .End_While

    mov eax 0 | stosd
    mov edi D@pStatementDataStruct | mov eax D@LinesCounter | mov D$edi+StatementTbl.CountDis eax
    mov eax D@StartStatement | mov D$edi+StatementTbl.AddressDis eax

    mov eax &TRUE

EndP
________________________________________________________________________________________________
________________________________________________________________________________________________
; As of now a '_' outside a Win_equate is the same '' like it is supposed to be according to
; RosAsm help.
; See also StripZeros

Proc StripUnderscore:
    Arguments @pInput, @pOutput, @pInputLenght
    Local @OutputStart, @StringEnd
    Uses esi, edi

    mov eax D@pInput | mov esi D$eax
    mov eax D@pInputLenght | mov edi D$eax | add edi esi | mov D@StringEnd edi
    mov eax D@pOutput | mov edi D$eax | mov D@OutputStart edi


    .While esi < D@StringEnd
        .If B$esi = TextSign
            ;movsb
            call CopyStatementText esi, edi | add esi eax | add edi eax
            movsb
        .Else_If B$esi = '&'
            If B$esi+1 > '9'
                call CopyFullStatement esi, edi | add esi eax | add edi eax
            Else
                movsb
            End_If
        .Else_If B$esi = '_'
            call GetStringlenghtEx esi '_' | add esi eax
        .Else
            movsb
        .End_If
    .End_While

    mov eax edi | sub eax D@OutputStart
    mov edi D@pInputLenght | mov D$edi eax ; save new lenght to buffer
    ; and switch. Copy the output contents to input and vice-versa.
    call ExchangPointers D@pInput, D@pOutput

EndP
________________________________________________________________________________________________
; To simplify operations, the source is converted to a special format called MyAscii.

[LowSigns            31
    TextSign            30

  NoSpaceAfterThis    29
    numSign             28   ; #  01C
    IfNumSign           27   ; Substitute of # for the Conditional macros #If, ... 01B

    OpenParaMacro       26   ; { for ParaMacros  01A
  NoSpaceBeforeThis   25
    CloseParaMacro      24   ; } for ParaMacros

    CommaSign           23   ; ,

    OpenVirtual         22   ; [   016 (Macros expanded '[' -{-)
    CloseVirtual        21   ; ]   015 (Macros expanded ']' -}-) 019
    OpenBracket         20   ; [   014
    CloseBracket        19   ; ]   013
; 18, 17 >>> NewOpenBracket / NewCloseBracket
  PartEnds            16
    memMarker           15   ; $ or $  exemple: MOV B$MYVALUE 1
    colonSign           14   ; :
    openSign            13   ; (
    closeSign           12   ; )

  OperatorSigns       11
    addSign             10   ; +
    subSign              9   ; -
    mulSign              8   ; *
    divSign              7   ; /
    expSign              6   ; ^
; 5
  Separators          4
   ; Statement           0FF
    Space               3    ; space
    EOI                 2    ; |  End Of Instruction (separator)
    meEOI               1]   ; |  End Of Instruction in macro expansion
                             ; 0 is used as erase sign inside treatements


[MyAsciiTable: B$ 0,1,2,3,4,5,6,7,8,Space,EOI,11,12,EOI,14,15,16,17,18,19,20,21,
 22,23,24,25,26,27,28,29,30,31,Space,'!','"',NumSign,memMarker,'%','&',39,OpenSign,
 CloseSign, MulSign,AddSign,CommaSign,SubSign,'.',DivSign,48,49,50,51,52,53,54,
 55,56,57, ColonSign,';','<',61,'>','?','@'
 65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90 ; (A > Z)
 Openbracket,'\',Closebracket,expSign,95,96
 65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90 ; (A > Z)
 '{',EOI,'}',126,127,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143
 144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164
 165,166,memMarker,168,169,170,171,172,173,174,175,176,177,178,179,180,181,182,183,
 184,185,186,187,188,189,190,191,192,193,194,195,196,197,198,199,200,201,202,203,204,
 205,206,207,208,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223,224,225,
 226,227,228,229,230,231,232,233,234,235,236,237,238,239,240,241,242,243,244,245,246,
 247,248,249,250,251,252,253,254,255]

; ReplaceOneMacro

Proc TranslateAsciiToMyAscii:
    Arguments @pInput, @pInputLenght
    Local @OutputStart, @StringEnd
    Uses esi, edi, ebx

    mov eax D@pInput | mov esi D$eax
    mov eax D@pInputLenght | mov edi D$eax | add edi esi | mov D@StringEnd edi

    xor ebx ebx
    .While esi < D@StringEnd
        If B$esi = TextSign
            call GetStatementTextlenght esi | add esi eax
            inc esi
        Else
            mov bl B$esi
            mov al B$ebx+MyAsciiTable
            mov B$esi al
            inc esi
        End_If
    .End_While

EndP
________________________________________________________________________________________________
;;
This breaks rosasm (fixed)

[FloatMatrix4x4a: F$   7,    2,   5,   10,
                       1.0,    0,   0, -1.0,
                         0,  1.0,   0,  1.0,
                      -1.0, -1.0, 1.0,    5]

Main:

push FloatMatrix4x4a
ret

--------------

also this (not fixed). a message of bad real number shows up. see later the proper place to fix
 the error is being generated due to the convertion to qword inside the parenthesis (0-9):
[FloatMatrix4x4a: F$   7,    2,   5,   10,
                       1.0,    0,   0, -1.0,
                         0,  1.0,   0,  1.0,
                      -1.0, -1.0, 1.0,    5
                      (0-9), 0-18 0 - 18]

Main:

push FloatMatrix4x4a
ret



Example 2) Fixed

[mov | mov #1 #2 | #+2]

[SizeOf_Pointer         4
 SizeOf_DWord           4]

[iMemObject.Next 0]
[iMemObject.Size (iMemObject.Next+SizeOf_Pointer)]
[SizeOf_MemoryObject (iMemObject.Size + SizeOf_DWord)] ; the error was at the + sign that contained a space before. Also fixed for other soigns suuch as - / *

Main:
mov eax SizeOf_MemoryObject
            ret

;;
____________________________________________________________________________________________

Proc StripUnneededSpaces:
    Arguments @pInput, @pOutput, @pInputLenght
    Local @OutputStart, @StringEnd
    Uses esi, edi

    mov eax D@pInput | mov esi D$eax
    mov eax D@pInputLenght | mov edi D$eax | add edi esi | mov D@StringEnd edi
    mov eax D@pOutput | mov edi D$eax | mov D@OutputStart edi

    ; Ensure that the source starts with an EOI
    .If B$esi <> EOI
        mov B$edi EOI
        inc edi
        If B$esi = space ; and if it starts with a space, bypass it
            inc esi
        End_If
    .End_If

    .While esi < D@StringEnd

        ...If B$esi = TextSign
            call CopyStatementText esi, edi | add esi eax | add edi eax
            movsb
        ...Else_if_And B$esi <= NoSpaceBeforeThis, B$esi <> space
            mov al B$esi
            ..If_And B$edi-1 = al, al < Space ; cannot have duplicated spaces or EOI or spaces
                inc esi
            ..Else_If B$edi-1 = space ; cannot have space before neither after
                .If_And B$esi = openSign, B$edi-2 > NoSpaceBeforeThis ;  Ex: mov eax (Size_Of_Kernel*64)
                    movsb ; The exception is when we are dealign with "(" and 2 bytes before we have no other signs that prevents the space after them.
                .Else_If_And B$esi = openSign, B$edi-2 = CloseParaMacro ;  Ex: call GdipCreateTextInfo {GDIP_ARGB 255, 0, 0, 190}, (GDIP_FONT_STYLE_ITALIC+GDIP_FONT_STYLE_UNDERLINE)
                    movsb
                .Else_If_And B$esi = subSign, B$edi-2 > NoSpaceBeforeThis ;  Ex:   mov eax -1
                    movsb
                .Else_If_And B$esi = addSign, B$edi-2 > NoSpaceBeforeThis ;  Ex:   mov eax +1
                    movsb
                .Else
                    dec edi
                    movsb
                .End_If
            ..Else_If_And B$esi = openSign, B$edi-1 = CloseParaMacro ;  Ex: call GdipCreateTextInfo {GDIP_ARGB 255, 0, 0, 190}(GDIP_FONT_STYLE_ITALIC+GDIP_FONT_STYLE_UNDERLINE)
                ; missing a sign (+,- or space) between "}("
                call 'USER32.MessageBoxA' &NULL, {B$ "Invalid input. Missing a sign, or space in between the end of a bracket '}' and start of the '(' open sign", 0}, {B$ "Syntax Error", 0}, &MB_SYSTEMMODAL
                mov B$Errorlevel 9 | error D$OrphanPrefixPtr
            ..Else
                movsb
            ..End_If
        ...Else_if_And B$esi <= NoSpaceAfterThis, B$esi <> space
            mov al B$esi
            ..If_And B$edi-1 = al, al < Space ; cannot have duplicated spaces or EOI or spaces
                inc esi
            ..Else_If B$edi-1 <= NoSpaceBeforeThis ; cannot have space before neither after
                movsb
            ..Else
                movsb
            ..End_If
        ...Else_If B$esi = Space
            ..If B$edi-1 <= NoSpaceBeforeThis ; no paces before op after this one. Ex: OpenVirtual, colonSign etc. Must be isolated no spaces in between)
                If_And B$edi-1 = CloseParaMacro, B$edi-2 > NoSpaceBeforeThis ;     .If_And eax >s= {MAKE_HRESULT_IMM &SEVERITY_ERROR, &FACILITY_ITF, 512}, eax <s=  ({MAKE_HRESULT_IMM &SEVERITY_ERROR, (&FACILITY_ITF+1), 0} -1)
                    movsb
                Else_If_And B$edi-1 = closeSign, B$edi-2 > NoSpaceBeforeThis ;
                    movsb ; allow space after closesign
                Else_If_And B$edi-1 = closeSign, B$edi-2 = closesign, B$esi+1 > NoSpaceBeforeThis ; Ex: call 'ntdll.NtOpenDirectoryObject' BaseNamedObjectDirectory, (&DIRECTORY_ALL_ACCESS and (not(&DELETE__&WRITE_DAC__&WRITE_OWNER))), D@ObjAttrib
                    movsb ; allow space after 2 closesign and one data not rfelated to the private ones
                Else
                    inc esi
                End_If
            ..Else_If B$edi-1 <= NoSpaceAfterThis; cannot have space before neither after
                inc esi
            ..Else_If_And B$esi+1 >= divSign, B$esi+1 <= addSign ; fixed in 09/09/2023 See Example 2
                inc esi
            ..Else_If B$esi+1 = '}'
                inc esi
            ..Else_If B$esi-1 = '{'
                inc esi
            ..Else
                movsb
            ..End_If
        ...Else
            movsb
        ...End_If
    .End_While

    mov eax edi | sub eax D@OutputStart
    mov edi D@pInputLenght | mov D$edi eax ; save new lenght to buffer
    ; and switch. Copy the output contents to input and vice-versa.
    call ExchangPointers D@pInput, D@pOutput

EndP

____________________________________________________________________________
____________________________________________________________________________________________

; This function strips uneeded data from the end of the chunck during encoding

Proc RemoveUneededDataCodeSource:
    Arguments @SrcStart, @ActualSrcPos, @Srclen
    uses edi, ecx

    mov edi D@ActualSrcPos

    While B$edi <> 0
        mov B$edi 0
        inc edi
    End_While

EndP
____________________________________________________________________________________________

; Remaining some valid Comma. Example "mov eax, -1".

Proc ConvertCommasToSpace:
    Arguments @pInput, @pInputLenght
    Local @StringEnd
    Uses esi

    mov eax D@pInput | mov esi D$eax
    mov eax D@pInputLenght | mov edi D$eax | add edi esi | mov D@StringEnd edi

    While esi < D@StringEnd
        If B$esi = CommaSign
            mov B$esi Space
        End_if
        inc esi
    End_While

EndP
________________________________________________________________________________________________

Proc StripUnneededEOI:
    Arguments @pInput, @pOutput, @pInputLenght
    Local @OutputStart, @StringEnd
    Uses esi, edi

    mov eax D@pInput | mov esi D$eax
    mov eax D@pInputLenght | mov edi D$eax | add edi esi | mov D@StringEnd edi
    mov eax D@pOutput | mov edi D$eax | mov D@OutputStart edi

    ; Ensure that the source starts with an EOI
    .If B$esi <> EOI
        mov B$edi EOI
        inc edi
        If B$esi = space ; and if it starts with a space, bypass it
            inc esi
        End_If
    .End_If

    .While esi < D@StringEnd
        ..If B$esi = TextSign
            ;Do | movsb | Loop_Until B$esi = TextSign | movsb
            call CopyStatementText esi, edi | add esi eax | add edi eax
            movsb
        ..Else_If B$esi = EOI
            .If B$esi+1 = EOI
                inc esi
            .Else_If B$esi+1 = CloseBracket
                inc esi
            .Else_If B$esi+1 = OpenBracket
                If B$edi-1 = CloseBracket
                    inc esi
                Else
                    movsb
                End_If
            .Else
                movsb
            .End_If
        ..Else
            movsb
        ..End_If
    .End_While

    mov B$edi EOI,  B$edi+1 EOI | add edi 2;add D$Striplen 2
    ; call ShowDumpedData For development only. Don´ remove this comment. Changed in 18/07/2018
;    Exchange D$CodeSourceA D$CodeSourceB

    mov eax edi | sub eax D@OutputStart
    mov edi D@pInputLenght | mov D$edi eax ; save new lenght to buffer
    ; and switch. Copy the output contents to input and vice-versa.
    call ExchangPointers D@pInput, D@pOutput

EndP
____________________________________________________________________________________________

;;
    
    Convert EOI to MEOI. Usefull for distinguish variables in the same data set, such as structures or reguular data arrays etc, such as:

    [CfgData.NormalBackColor:  0_FF_FF_FF          ; white BackGround color (Default: light yellow)
        CfgData.StatementColor: 0                     ; black for instructions
        CfgData.BracketColor: 0A0                     ; [red] for Data / Equates / Macros
        CfgData.TextColor: 0_64_00                    ; 'green' for text
        CfgData.CommentColor: 0_82_00_00 ]            ; blue for comments
    
    See also: ReplaceParaMacrosBrackets
;;
Proc ConvertEOIinBracketsTOmeEOI:
    Arguments @pInput, @pInputLenght
    Local @StringEnd, @InsideBrackets
    Uses esi

    mov eax D@pInput | mov esi D$eax
    mov eax D@pInputLenght | mov edi D$eax | add edi esi | mov D@StringEnd edi
    ;mov esi D@SourceLength | add esi D@InputSrc | mov D@SrcEnd esi
    ;mov esi D@InputSrc
    mov D@InsideBrackets &FALSE

    .While esi < D@StringEnd
        .If B$esi = TextSign
            call GetStatementTextlenght esi | add esi eax
            inc esi
        .Else_if B$esi = OpenBracket
            mov D@InsideBrackets &TRUE
            inc esi
        .Else_if B$esi = CloseBracket
            mov D@InsideBrackets &FALSE
            inc esi
        .Else_if B$esi = EOI
            If D@InsideBrackets = &TRUE
                mov B$esi meEOI
            End_If
            inc esi
        .Else
            inc esi
        .End_If
    .End_While

EndP

____________________________________________________________________________________________
____________________________________________________________________________________________

;;
  Automatic Labels (created by the Assembler, for example, with the "&0" Macro Key,
  are 8 Bytes Long. Example: ZZZZZZZZ: (See 'NoMeanLabel').
  
  The user cannot make use of this form of Labels.
;;

Proc NoAutomaticLabel:
    Arguments @InputTxt, @InputLenght
    Local @StringEnd
    Uses esi

    mov esi D@InputTxt
    mov eax D@InputLenght | add eax esi | mov D@StringEnd eax

    .While esi < D@StringEnd
        .If B$esi = TextSign
            call GetStatementTextlenght esi | add esi eax
            inc esi ; Bypass last text sign
        .Else_If_And B$esi = 'Z', B$esi-1 < LowSigns, D$esi = 'ZZZZ', B$esi+8 <= LowSigns, B$esi+7 >= LowSigns,
                     B$esi+6 >= LowSigns, B$esi+5 >= LowSigns, B$esi+4 >= LowSigns
            ; We have something begining with 'ZZZZ'. Must 8 chars long: 'ZZZZZZZ'
            mov B$esi+9 0, B$Errorlevel 9
            error ZZZZreserved, esi
        .Else
            inc esi
        .End_If
    .End_While

EndP
________________________________________________________________________________________________
; The way local symbols are defined in the RosAsm syntax needs to be reviewed. Until that is
; properly done (somewhere in the future) this routine will have to do. :)

;;
  Beware: This Routine is called twice:
  
  First time from inside the HotParsers, to expand the 'normal' @Locals
  
  A second time for 'AsmMain', after the Equates and Macros Jobs, to expand the
  @Locals inserted by Macros Evocations.
;;

Proc ExtendLocalSymbols:
    Arguments @pInput, @pOutput, @pInputLenght
    Local @OutputStart, @StringEnd, @IsLocal
    Structure @LastFoundLabel &MAXPATH, @TmpStorageStringDataDis 0
    Uses esi, edi, ebx

    mov eax D@pInput | mov esi D$eax
    mov eax D@pInputLenght | mov edi D$eax | add edi esi | mov D@StringEnd edi
    mov eax D@pOutput | mov edi D$eax | mov D@OutputStart edi

    call 'RosMem.FastZeroMem' D@LastFoundLabel, &MAXPATH

   ; mov esi D$CodeSourceA, edi D$CodeSourceB, ecx D$StripLen | add ecx D$CodeSourceA

    mov ebx D@LastFoundLabel

    .While esi < D@StringEnd
        ...If B$esi = TextSign
            call CopyStatementText esi, edi | add esi eax | add edi eax
            movsb
        ...Else_If B$esi = ColonSign
            ; On '::' don't process (as the label is already stored):
            ..If B$esi-1 < LowSigns
                ; Error holded downward.
                mov eax eax
            ..Else_If B$esi-1 <> ColonSign
                ; nonlocal label, as local labels are always 2 characters:
                .If B$esi-3 > LowSigns
                    lea eax D@IsLocal
                    call IsLocalLable esi, eax
                    If D@IsLocal = &FALSE
                        mov esi eax
                        inc esi
                        ;mov ebx LastFoundLabel
                        call CopyStatementEx esi, ebx, ColonSign
                        mov B$ebx+eax 0
                        add esi eax
                    End_If
                .End_If
            ..End_If
            movsb
        ...Else_If B$esi = OpenBracket
            call GetFullStatementlenghtEx esi, LowSigns
            If B$esi+eax = meEOI
                call CopyStatementEx esi, edi, CloseBracket
                add esi eax | add edi eax
            End_If
            movsb
        ...Else_If B$esi = '@'
            If B$esi-1 < LowSigns
                ;mov ebx LastFoundLabel
                call 'FastCRT.StrCpyEx' edi, ebx | add edi eax
            Else_if B$esi-2 < LowSigns
                mov B$edi memMarker | inc edi
                ;mov ebx LastFoundLabel
                call 'FastCRT.StrCpyEx' edi, ebx | add edi eax
            End_If
            call CopyFullStatement esi, edi | add esi eax | add edi eax
            movsb
        ...Else
            movsb
        ...End_If
    .End_While

    mov eax edi | sub eax D@OutputStart
    mov edi D@pInputLenght | mov D$edi eax ; save new lenght to buffer
    ; and switch. Copy the output contents to input and vice-versa.
    call ExchangPointers D@pInput, D@pOutput

EndP

Proc IsLocalLable:
    Arguments @Input, @ReturnValue
    Uses esi, edi

    mov edi D@ReturnValue | mov D$edi &FALSE
    mov esi D@Input
    Do
        dec esi
        If B$esi = '@'
            mov D$edi &TRUE
        End_If
    Loop_Until B$esi < LowSigns
    mov eax esi

EndP
________________________________________________________________________________________________
; The checking routine for error in text was from ReplaceWin32Equates

[ShowWinEquateError: &TRUE]

Proc IdentifyVirtualData:
    Arguments @pInput, @pInputLenght
    Local @StringEnd, @VirtualDataFlag, @StartLimit
    Uses esi, edx

    mov eax D@pInput | mov esi D$eax | mov D@StartLimit esi
    mov eax D@pInputLenght | mov edi D$eax | add edi esi | mov D@StringEnd edi

    mov B$ShowWinEquateError &TRUE, B$ErrorLevel 8  ; 'error8'
    mov D@VirtualDataFlag &FALSE

    .While esi < D@StringEnd
        .If B$esi = TextSign
            If_And esi > D@StartLimit, B$esi-1 > LowSigns
                inc esi
                call ReplaceWin32EquatesError esi, D$MissingSeparator1Ptr
                ExitP
            End_If
            call GetStatementTextlenght esi | add esi eax
            If B$esi+1 > LowSigns ; examples. mov eax {'The Number should be HexaDecimal'25}. Moved it to IdentifyVirtualData
                inc esi
                call ReplaceWin32EquatesError esi, D$MissingSeparator1Ptr
                ExitP
            End_If
            inc esi
        .Else_If B$esi = OpenBracket
            mov edx esi
            mov D@VirtualDataFlag &FALSE
            .Do
                inc esi
                If B$esi = TextSign
                    call GetStatementTextlenght esi | add esi eax
                Else_If B$esi = '{'
                    call GetStatementlenghtEx esi, '}' | add esi eax
                Else_If B$esi = '?'
                    mov D@VirtualDataFlag &TRUE
                End_If
            .Loop_Until B$esi = CloseBracket

            If D@VirtualDataFlag = &TRUE
                mov B$edx OpenVirtual
                mov B$esi CloseVirtual
            End_If
            inc esi
        .Else
            inc esi
        .End_If
    .End_While

EndP
________________________________________________________________________________________________

; The source in CodeSourceA is reordered to: Data/Equates/Macro, Virtual Data, Code..
; StatementTbl.Count NewCountStatements FillStatementsTable2    ReOrganizeMacros

Proc ReorderSource:
    Arguments @pInput, @pOutput, @pInputLenght, @pInputStatementTbl, @pOutputStatementTbl, @pStatementDataStruct
    Local @InputStart, @OutputStart, @StringEnd, @StartInputStatementTbl, @StartOutputStatementTbl,
          @DataEquateMacroCount, @VirtualDataCount, @CodeCount
    Uses edi, ebx, ebx

    mov eax D@pInput | mov esi D$eax | mov D@InputStart esi
    mov eax D@pInputLenght | mov edi D$eax | add edi esi | mov D@StringEnd edi
    mov eax D@pOutput | mov edi D$eax | mov D@OutputStart edi


    mov eax D@pInputStatementTbl | mov eax D$eax | mov D@StartInputStatementTbl eax
    mov eax D@pOutputStatementTbl | mov eax D$eax | mov D@StartOutputStatementTbl eax | mov ebx eax

    ; Copy Data, Macro and Equate to CodeSourceB.
    lea eax D@DataEquateMacroCount
    call ReorderSrcForDataMacroEquate D@InputStart, D@StringEnd, edi, D@StartInputStatementTbl, ebx, eax
    mov edi eax

    ; Copy Virtual to CodeSourceB.
    mov eax D@DataEquateMacroCount | shl eax 2 | add ebx eax ; get pointer to the last stament array address

    lea eax D@VirtualDataCount
    call ReorderSrcForVirtualData D@InputStart, D@StringEnd, edi, D@StartInputStatementTbl, ebx, eax
    mov edi eax

    mov B$edi EOI | inc edi

    ; Copy Code (and other statements) to CodeSourceB.
    mov eax D@VirtualDataCount | shl eax 2 | add ebx eax ; get pointer to the last stament array address

    lea eax D@CodeCount
    call ReorderSrcForCode D@InputStart, D@StringEnd, edi, D@StartInputStatementTbl, ebx, eax
    mov edi eax

    mov eax D@CodeCount | shl eax 2 | add ebx eax ; get pointer to the last stament array address
    mov D$ebx 0

    ; save new lenght to buffer
    mov eax edi | sub eax D@OutputStart
    mov edi D@pInputLenght | mov D$edi eax

    ; and switch both Code and Statements. Copy the output contents to input and vice-versa.
    call ExchangPointers D@pInputStatementTbl, D@pOutputStatementTbl
    call ExchangPointers D@pInput, D@pOutput

    ; let's clean the output on the next function. But, since we exchange the pointers, therefore, what we will clean is pInput
    ; since now it is the unused data in the previous output. This is because now, InputStart = content of pOutput
    call 'RosMem.FastZeroMem' D@InputStart, D$edi

    ; fill the data to the StatementTbl Structure
    ; we exchanged earlier, so now the Input Statement is the output (the one that received the data) StatementsTable2
    ;mov eax D@pInputStatementTbl | mov eax D$eax | mov D@StartInputStatementTbl eax
    call FillReorderedStatementDataStruct D@StartOutputStatementTbl, D@pStatementDataStruct, D@DataEquateMacroCount, D@VirtualDataCount, D@CodeCount

    ; and finally strip uuneeded EOI and exchange pointers again
    call StripNewlyAddedUnneededEOI D@pInput, D@pOutput, D@pInputLenght

EndP

___________________________________________________________________________________________________________________________________________

Proc ReorderSrcForDataMacroEquate:
    Arguments @InputSrc, @StringEnd, @OutputSrc, @InputStatementTbl, @OutputStatementTbl, @pStatementCount
    Local @AutoLabelCheck, @IndexStatement, @DataEquateMacroCount
    Uses esi, edi, ecx, edx, ebx

    mov esi D@InputSrc
    mov edi D@OutputSrc

    ; this might be needed to skip first EOI if present.
    If B$esi = EOI
        inc esi
    End_If

    mov D@DataEquateMacroCount 0
    mov D@IndexStatement 0
    mov ecx D@InputStatementTbl
    mov ebx D@OutputStatementTbl
    .While esi < D@StringEnd
        .If B$esi = TextSign
            call GetStatementTextlenght esi | add esi eax
            inc esi
        .Else_If B$esi = OpenBracket
            mov eax D$esi+1 | mov D@AutoLabelCheck eax
            .Do
                If B$esi = TextSign
                    call CopyStatementText esi, edi | add esi eax | add edi eax
                End_If
                movsb
            .Loop_Until B$esi = CloseBracket
            movsb
            mov eax D@IndexStatement | mov eax D$ecx+eax*4 | mov edx D@DataEquateMacroCount | mov D$ebx+edx*4 eax | inc D@DataEquateMacroCount
            If D@AutoLabelCheck <> 'ZZZZ'
                inc D@IndexStatement
            End_If
        .Else_If B$esi = OpenVirtual
            .Do
                If B$esi = TextSign
                    call GetStatementTextlenght esi | add esi eax
                End_If
                inc esi
            .Loop_Until B$esi = CloseVirtual
            inc esi
            inc D@IndexStatement
        .Else_If B$esi = EOI
            If_or B$esi-1 = CloseBracket, B$esi-1 = CloseVirtual, B$esi-1 = EOI
            Else
                inc D@IndexStatement
            End_If
            inc esi
        .Else
            inc esi
        .End_If
    .End_While

    mov eax D@DataEquateMacroCount | mov ecx D@pStatementCount | mov D$ecx eax
    mov eax edi

EndP
___________________________________________________________________________________________________________________________________________

Proc ReorderSrcForVirtualData:
    Arguments @InputSrc, @StringEnd, @OutputSrc, @InputStatementTbl, @OutputStatementTbl, @pStatementCount
    Local @AutoLabelCheck, @IndexStatement, @VirtualDataCount
    Uses esi, edi, ecx, edx, ebx

    mov esi D@InputSrc
    mov edi D@OutputSrc

    ; this might be needed to skip first EOI if present.
    If B$esi = EOI
        inc esi
    End_If

    mov D@VirtualDataCount 0
    mov D@IndexStatement 0
    mov ecx D@InputStatementTbl
    mov ebx D@OutputStatementTbl
    .While esi < D@StringEnd
        .If B$esi = TextSign
            call GetStatementTextlenght esi | add esi eax
            inc esi
        .Else_If B$esi = OpenBracket
            .Do
                If B$esi = TextSign
                    call GetStatementTextlenght esi | add esi eax
                End_If
                inc esi
            .Loop_Until B$esi = CloseBracket
            inc esi
            inc D@IndexStatement
        .Else_If B$esi = OpenVirtual
            mov eax D$esi+1 | mov D@AutoLabelCheck eax
            .Do
                If B$esi = TextSign
                    call CopyStatementText esi, edi | add esi eax | add edi eax
                End_If
                movsb
            .Loop_Until B$esi = CloseVirtual
            movsb
            mov eax D@IndexStatement | mov eax D$ecx+eax*4 | mov edx D@VirtualDataCount | mov D$ebx+edx*4 eax | inc D@VirtualDataCount
            If D@AutoLabelCheck <> 'ZZZZ'
                inc D@IndexStatement
            End_If
        .Else_If B$esi = EOI
            If_or B$esi-1 = CloseBracket, B$esi-1 = CloseVirtual, B$esi-1 = EOI
            Else
                inc D@IndexStatement
            End_If
            inc esi
        .Else
            inc esi
        .End_If
    .End_While

    mov eax D@VirtualDataCount | mov ecx D@pStatementCount | mov D$ecx eax
    mov eax edi

EndP
___________________________________________________________________________________________________________________________________________

Proc ReorderSrcForCode:
    Arguments @InputSrc, @StringEnd, @OutputSrc, @InputStatementTbl, @OutputStatementTbl, @pStatementCount
    Local @AutoLabelCheck, @IndexStatement, @CodeCount
    Uses esi, edi, ecx, edx, ebx

    mov esi D@InputSrc
    mov edi D@OutputSrc

    ; this might be needed to skip first EOI if present.
    If B$esi = EOI
        inc esi
    End_If

    mov D@CodeCount 0
    mov D@IndexStatement 0
    mov ecx D@InputStatementTbl
    mov ebx D@OutputStatementTbl
    .While esi < D@StringEnd
        .If B$esi = TextSign
            call CopyStatementText esi, edi | add esi eax | add edi eax
            movsb
        .Else_If B$esi = OpenBracket
            .Do
                If B$esi = TextSign
                    call GetStatementTextlenght esi | add esi eax
                End_If
                inc esi
            .Loop_Until B$esi = CloseBracket
            inc esi
            inc D@IndexStatement
        .Else_If B$esi = OpenVirtual
            mov eax D$esi+1 | mov D@AutoLabelCheck eax
            .Do
                If B$esi = TextSign
                    call GetStatementTextlenght esi | add esi eax
                End_If
                inc esi
            .Loop_Until B$esi = CloseVirtual
            inc esi
            inc D@IndexStatement
        .Else_If B$esi = EOI
            If_or B$esi-1 = CloseBracket, B$esi-1 = CloseVirtual, B$esi-1 = EOI
            Else
                mov eax D@IndexStatement | mov eax D$ecx+eax*4 | mov edx D@CodeCount | mov D$ebx+edx*4 eax | inc D@CodeCount
                inc D@IndexStatement
            End_If
            movsb
        .Else
            movsb
        .End_If
    .End_While

    mov eax D@CodeCount | mov ecx D@pStatementCount | mov D$ecx eax
    mov eax edi

EndP
___________________________________________________________________________________________________________________________________________

Proc FillReorderedStatementDataStruct:
    Arguments @Input, @OutputStruct, @DataEquateMacroCount, @VirtualDataCount, @CodeCount
    Uses esi, edi, ebx

    xor ebx ebx
    mov edi D@OutputStruct
    mov esi D@Input
    mov D$edi+StatementTbl.AddressDis esi

    mov eax D@DataEquateMacroCount
    mov D$edi+StatementTbl.Macros.CountDis eax
    If eax <> 0
        mov D$edi+StatementTbl.Macros.AddressDis esi
    End_If
    add ebx D@DataEquateMacroCount

    mov eax D@VirtualDataCount
    mov D$edi+StatementTbl.VirtualData.CountDis eax
    If eax <> 0
        mov eax ebx | shl eax 2 | add eax esi
        mov D$edi+StatementTbl.VirtualData.AddressDis eax
    End_If
    add ebx D@VirtualDataCount

    mov eax D@CodeCount
    mov D$edi+StatementTbl.Code.CountDis eax
    If eax <> 0
        mov eax ebx | shl eax 2 | add eax esi
        mov D$edi+StatementTbl.Code.AddressDis eax
    End_If

EndP
____________________________________________________________________________________________

; called by 'ReorderSource' only. 'StripUnneededEOI' ('HotParsers') is a bit similar.

Proc StripNewlyAddedUnneededEOI:
    Arguments @pInput, @pOutput, @pInputLenght
    Local @OutputStart, @StringEnd
    Uses esi, edi

    mov eax D@pInput | mov esi D$eax
    mov eax D@pInputLenght | mov edi D$eax | add edi esi | mov D@StringEnd edi
    mov eax D@pOutput | mov edi D$eax | mov D@OutputStart edi

    .While esi < D@StringEnd
        .If B$esi = TextSign
            call CopyStatementText esi, edi | add esi eax | add edi eax
            movsb
        .Else_If B$esi = EOI
            If B$esi+1 = EOI
                inc esi
            Else
                movsb
            End_If
        .Else
            movsb
        .End_If
    .End_While

    ; Write the end mark '||'
    If B$edi-1 = EOI
        dec edi
    End_If
    mov B$edi EOI, B$edi+1 EOI | add edi 2
    mov B$edi 0

    ; call ShowDumpedData For development only. Don´ remove this comment. Changed in 18/07/2018

    mov eax edi | sub eax D@OutputStart
    mov edi D@pInputLenght | mov D$edi eax ; save new lenght to buffer
    ; and switch. Copy the output contents to input and vice-versa.
    call ExchangPointers D@pInput, D@pOutput

EndP
________________________________________________________________________________________________
____________________________________________________________________________________________

Proc NewPrepareExport:
    Arguments @InputSrc, @SourceLenght

    call 'RosMem.VMemFree' D$ExportListAPtr | mov D$ExportListAPtr 0
    call 'RosMem.VMemFree' D$ExportListBPtr | mov D$ExportListBPtr 0
    mov B$ExportsectionWanted &FALSE

    call NewHowManyExport D@InputSrc, D@SourceLenght, ExportListAPtr, ExportListBPtr, ExportSectionLen
    If eax <> 0;= &TRUE
    ;If B$ExportsectionWanted = &TRUE
        mov D$NumberOfExportedFunctions eax
        mov B$ExportsectionWanted &TRUE
        call NewStoreToExportListA D@InputSrc, D$ExportListAPtr, D@SourceLenght
        call NewSortExportListA ExportListAPtr, ExportListBPtr, D$NumberOfExportedFunctions
    End_If

EndP

;;
    If the function suceeds, return the total number of exported functions. If fails, returns 0
    NumberOfExportedFunctions
;;

Proc NewHowManyExport:
    Arguments @InputSrc, @SourceLenght, @pExportList1, @pExportList2, @pExportSectionSize
    Local @SrcEnd, @TotalExports
    Uses esi, edi, ebx, edx

    mov esi D@InputSrc
    mov eax D@SourceLenght | add eax D@InputSrc | mov D@SrcEnd eax

    mov ebx 0
    mov edx 0
    .While esi < D@SrcEnd
        .If W$esi = '::'
            mov B$ErrorLevel 9
            If B$esi+2 = ':'
                mov B$esi-1, EOI, B$esi+3 EOI
                error D$WhatIsThisPtr esi
            End_If
            While B$esi-1 > ' ' | dec esi | End_While
            While B$esi <> ':' | inc esi | inc ebx | End_While
            inc ebx
            inc edx
        .Else_If B$esi = TextSign
            Do | inc esi | Loop_Until B$esi = TextSign
       ; .Else_If B$esi = '['
       ;     .Do
       ;         If B$esi = TextSign
       ;             Do | inc esi | Loop_Until B$esi = TextSign
       ;         End_If
       ;         inc esi
       ;     .Loop_Until B$esi = ']'
        .End_If
        inc esi
    .End_While

    xor eax eax
    If edx <> 0
        mov D@TotalExports edx
        ;mov eax D@pNumberOfExports | mov D$eax edx
        ;mov D$NumberOfExportedFunctions edx
        add ebx Size_of_IMAGE_EXPORT_DIRECTORY                           ; Header
        add ebx 255                          ; name room . Since we can have decorated files as imports or exports, the maximum size of the name can be 4096
        shl edx 4                            ; pointers > n*16 (*10 would be enough..) nName from IMAGE_EXPORT_DIRECTORY.nName
        add ebx edx
        ;mov D$ExportSectionLen ebx
        call 'RosMem.VMemAlloc' D@pExportList1, ebx
        call 'RosMem.VMemAlloc' D@pExportList2, ebx
        mov eax D@pExportSectionSize | mov D$eax ebx
        mov eax D@TotalExports
    End_If

EndP

Proc NewStoreToExportListA:
    Arguments @InputSrc, @pOutput, @SourceLenght
    Local @SrcEnd
    Uses esi, edi

    mov esi D@InputSrc
    mov eax D@SourceLenght | add eax D@InputSrc | mov D@SrcEnd eax
    mov edi D@pOutput;D$ExportListAPtr

    ;mov esi D$CodeSourceA, edi D$ExportListAPtr
    ;mov ecx esi | add ecx D$StripLen

    ..While esi < D@SrcEnd
        ..If W$esi = '::'
            While B$esi-1 > ' ' | dec esi | End_While
            If B$esi = '@'
                mov B$esi-1 EOI
                While B$esi <> ':' | inc esi | End_While | mov B$esi+2 EOI
                mov B$ErrorLevel 9
                Error BadLabel, esi
            End_If
            While B$esi <> ':' | movsb | End_While
            mov al EOI | stosb

        ..Else_If B$esi = TextSign
            Do | inc esi | Loop_Until B$esi = TextSign

        ..Else_If B$esi = '['
            .Do
                .If B$esi = TextSign
                    Do | inc esi | Loop_Until B$esi = TextSign
                .Else_If W$esi = '::'
                    While B$esi-1 > ' ' | dec esi | End_While
                    If B$esi = '@'
                        mov B$esi-1 EOI
                        While B$esi <> ':' | inc esi | End_While | mov B$esi+2 EOI
                        mov B$ErrorLevel 9
                        Error BadLabel, esi
                    End_If
                    On B$esi = '[', inc esi
                    While B$esi <> ':' | movsb | End_While | movsb
                    mov al EOI | stosb
                    mov B$esi Space
                .End_If
                inc esi
            .Loop_Until B$esi = ']'

        ..End_If
        inc esi
    ..End_While

EndP

; EvilBro: I haven't actually rewritten this routine yet.
Proc NewSortExportListA:
    Arguments @pExportListAPtr, @pExportListBPtr, @TotalExport
    Local @CurExportCount, @Input, @Output
    Uses edi, ecx, edx, ebx

    mov eax D@pExportListAPtr | mov esi D$eax | mov D@Input esi
    mov eax D@pExportListBPtr | mov edi D$eax | mov D@Output edi
    ;mov edi D$ExportListBPtr
    mov ecx D@TotalExport;$NumberOfExportedFunctions
    mov D@CurExportCount ecx

;L0:
    ..Do
        ;push ecx
        mov esi D@Input; D$ExportListAPtr
        mov ecx D@TotalExport;$NumberOfExportedFunctions
        mov edx 0, bl 0FF
        .Do
            lodsb
            .If al = 0FF
                ; nop
            .Else_If al < bl
                mov bl al | lea edx D$esi-1
            .Else_If al = bl
                push ebx
                    push edx, esi
                        While al = bl
                            lodsb | inc edx | mov bl B$edx
                            cmp al EOI | je L2>
                        End_While
L2:                 pop esi, edx
                    On al < bl, lea edx D$esi-1
                pop ebx
            .End_If

            While B$esi > EOI
                inc esi
            End_While
            inc esi
            dec ecx
        .Loop_Until ecx = 0

        If edx > 0
            mov esi edx
            While B$esi > EOI
                movsb | mov B$esi-1 0FF
            End_While
            mov al EOI | stosb
        End_If

        dec D@CurExportCount
    ..Loop_Until D@CurExportCount <= 0

    call ExchangPointers D@pExportListAPtr, D@pExportListBPtr
    ;Exchange D$ExportListAPtr D$ExportListBPtr
    mov eax D@pExportListBPtr | mov edi D$eax;mov edi D$ExportListBPtr
    call 'RosMem.FastZeroMem' edi, Size_of_IMAGE_EXPORT_DIRECTORY

    mov eax D@TotalExport;$NumberOfExportedFunctions
    mov D$edi+IMAGE_EXPORT_DIRECTORY.NumberOfFunctionsDis eax
    mov D$edi+IMAGE_EXPORT_DIRECTORY.NumberOfNamesDis eax
;    mov eax 0 | stosd | stosd | stosd | stosd | stosd
;    mov eax D$NumberOfExportedFunctions | stosd | stosd ; IMAGE_EXPORT_DIRECTORY.NumberOfFunctionsDis

; IMAGE_EXPORT_DIRECTORY.CharacteristicsDis

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________
____________________________________________________________________________________________

[EncodeSourceLen: D$ ?]

EncodeDecode:
    mov B$WeAreInTheCodeBox &TRUE
;    push D$CodeSource, D$SourceLen, D$SourceEnd
      ; ('AsmMain' 'OutOnError')
        ;mov eax esp, D$OldStackPointer eax
        ;Ros_SaveStack
        mov B$CompileErrorHappend &FALSE

; What on earth is EncodeSource???
        mov eax EncodeSource ;, D$CodeSource eax
        While B$eax > 0
            inc eax
        End_While
        mov B$eax CR, B$eax+1 LF | add eax 2
        inc eax

;        mov D$SourceEnd eax |

        sub eax EncodeSource | mov D$EncodeSourceLen eax

        ;call GetAsmTables
        call GetAsmTables CodeSourceA, CodeSourceB, D$SrcEditor.SourceLen | add D$CodeSourceA 16 | add D$CodeSourceB 16
        call NewCopyToCodeSourceA EncodeSource, D$CodeSourceA, D$EncodeSourceLen, StripLen

        call Coolparsers CodeSourceA, CodeSourceB, StripLen;D$CodeSourceA, D$StripLen

        call NewCountStatements D$SrcEditor.SourceStart, D$CodeSourceA, D$StripLen, StatementsTable, StatementsTable2, StatementTblData

        call ClearQwordCheckSum

        On B$CompileErrorHappend = &TRUE, jmp L9>>

        call Hotparsers CodeSourceA, CodeSourceB, StripLen, StatementsTable, StatementsTable2, StatementTblData

        On B$CompileErrorHappend = &TRUE, jmp L9>>
        call InitIndex1 D$StripLen, StatementTblData | call InitIndex2 D$StripLen

        Exchange D$CodeSourceA D$CodesourceB
        push D$SrcEditor.SourceLen
            move D$SrcEditor.SourceLen D$EncodeSourceLen
            move D$AsmTablesLength D$SrcEditor.SourceLen
            call ReuseSourceAForCodeList D$CodeSourceA, CodeList, CodeListPtr, D$AsmTablesLength
        pop D$SrcEditor.SourceLen
        call InitIndex3

        call BuildData                          ; result 'CodeSourceB' > 'CodeSourceB'

        On B$CompileErrorHappend = &TRUE, jmp L9>>
        call InitDebugIpTable
        mov B$ErrorLevel 7                      ; For outOnError, Error

        call ReCodeLine D$CodeSourceB | On B$CompileErrorHappend = &TRUE, jmp L9>>

      ; Prepare Text to show in the Code Hexa view:
        mov esi D$CodeOrigine, edi HexaCodeText
        While esi < D$CodeListPtr
            movzx eax B$esi | inc esi
            mov ebx eax | shr ebx 4
            and eax 0F | and ebx 0F
            mov al B$HexaTable+eax, bl B$HexaTable+ebx
            shl eax 8 | or eax ebx | or eax 020200000 | stosd
        End_While
        mov D$edi 0

      ; Disassemble: (PeDisassemble)
        mov B$DisFlag 0, D$SegmentOverride 0, B$AddressSizeOverride 0
        mov B$OperandSizeOverride 0, W$DisSizeMarker 'D$'
        mov B$DisCodeDisplacement &FALSE, B$EscapePrefix &FALSE
        mov esi D$CodeOrigine, edi DecodeText
L0:     movzx eax B$esi | inc esi | call D$DisOp1+eax*4 ; see also DecodeOpCode
        On B$DisFlag = DISDONE, jmp L0<
        mov D$edi 0

      ; In case of text organisation (sub edi 6, for example), we reset:
        If D$DummyDecodeText+4 <> 0
            mov eax DecodeText
            While B$eax-1 > 0
                dec eax
            End_While
            mov ecx DecodeText | sub ecx eax
            mov esi DecodeText | add esi 160-1 | mov edi esi | sub esi ecx
            std
L0:             movsb | cmp edi DecodeText | jae L0<
            cld
            mov D$DummyDecodeText 0, D$DummyDecodeText+4 0
        End_If

L9:     call ReleaseAsmTables

;    pop D$SourceEnd, D$SourceLen, D$CodeSource
    mov B$WeAreInTheCodeBox &FALSE

    mov D$EncodeSecurity 0 ; Ensure the Buffer never overflows
ret


EncodeError:
;L0: mov ebx, esp | cmp ebx, D$OldStackPointer | jnb L1>
;    pop ebx | jmp L0<
;L1:
    ;Ros_FindRestoredStack
    ;sub esp 8 |
    call ErrorMessageBox 0, D$ErrorMessagePtr
ret
____________________________________________________________________________________________
____________________________________________________________________________________________
; Some routines I haven't got round to deleting. :)

[StripLen: ?]

;[StripLen: ?  TextDelimiter: ?  TextGoingOn: ?]
;;
IsItFirstText:
    cmp B$TextGoingOn &FALSE | je L1>            ; if OFF > test if ON  needed
L0:   cmp al B$TextDelimiter | jne L9>         ; if ON  > test if OFF needed
        jmp L3>
L1: cmp al '"' | je L2>
      cmp al "'" | jne L9>
L2: mov B$TextDelimiter al
L3: mov al TextSign | xor B$TextGoingOn &TRUE
L9: cmp B$TextGoingOn &TRUE
ret
;;


;;
; called by many routines after cleaner
Proc IsItText:

    If al = TextSign
        xor B$TextGoingOn &TRUE
    End_If
    cmp B$TextGoingOn &TRUE
ExitP
    cmp al TextSign | jne L9>
L2: xor B$TextGoingOn &TRUE
L9: cmp B$TextGoingOn &TRUE
;    ret
EndP
;;

;;
[IfItIsText | cmp al TextSign | jne M9>         ; macro a bit faster than 'call IsIttext'
 M0: stosb | lodsb | cmp al TextSign | jne M0<     ; when it fits
    jmp #1
 M9:]
;;



; same as IsItFirstText, but simplified: no error check, no modification of AL. This
; is for other text ruling routines:

____________________________________________________________________________________________
____________________________________________________________________________________________



































