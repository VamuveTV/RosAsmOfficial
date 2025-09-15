TITLE FunctionsCoolParser

________________________________________________________________________________________________________________________________________________________
;;
____________________________________________________________________________________________

v1.0
Original Contributor: Rikkert Wiggerink (EvilBro)
29-4-2003:  - This is the first version of the rewritten parsers in an official RosAsm release. 
              This is by no means the end of the revision. :)
  
 The philosophy behind the early revisions:
    The routines that previously cleaned up the source have been replaced and split up into  many different routines
    (duplicate actions were removed). This is done for maintainance purposes.
    Anyone who has taken a look at the old routines will see the importance of this split up (from a maintainance point of view anyway :) )
    
    A the time the routines were built some users think the clean up needed to be done in a single routine (Yes, I mean Kenny :) ).
    This didn´t worked. It is what Betov started with when the old routines were written (and we all know the hell that followed from that... at least I do).

    On the original versioons, all parsers EvilBro wrote expect the source to be in CodeSourceA. They was either modify the source in CodeSourceA
    directly or copy/modify the source to CodeSourceB. On exiting a routine the source will be in CodeSourceA. This was done for simplicity, buut along
    the years generated several problems, specially regarding maintainance.

    BTW 'Kill' means 'replace by spaces'. 'Strip' means 'replace by nothing'.
____________________________________________________________________________________________

v1.1
Current Author and main Maintainer of RosAsm project: Gustavo Trigueiros (Guga. aka: Beyond2000!)
2023 - This is the main and updated version of CoolParsers routines. All functions were updated. Removed annoying bugs, and forced the functions to use
Proc/EndP macros in order to keep readability, maintainance, speed, converting the functions to stdcall (with usage of Proc/EndP macros).
Almost all global variables were rebuilded and transformed in Local variables on what was possible. This was done to keep the code readabale and also avoid
that the same variable should be reused in several other places in the RosAsm source code. Keeping as local helps to avoid pointers problems or data reusage.
Since the source code becamme big, keeping the variables on their own functionsare neessary to avpid any programming errors.
Also, it takes the advantage to make the functions be ported to other formats, such as dlls etc.

I started cleaning the routines in more then a decade ago in 2007 in several private test files, but never had enough time to really finish and release it in the
official version of RosAsm. In 2023 i finally suceed to clean and rewrite the codes necessary to ta newer release.

;;
________________________________________________________________________________________________________________________________________________________

;;
    CoolParsers are all parsers that do not change the position of statements in the source.

    Main Routine:
        CoolParsers
            CheckTextDelimitersPairing      SkipSingleLineBlock     SkipMultilineBlock      ErrorUnpairedTextDelimiter
            KillMultiLineComments           DeleteSingleLineBlock   DeleteMultilineBlock
            NewKillVirtualCRLF              SyntaxErrorInMacro1
            KillMeaninglessCommas
            CheckandKillPreParsers          NewCheckPreparser       TakeNewEntryPoint

    Helper functions:
        SkipSpaces  SkipParagraphAndSpaces
        SkipSingleLineText  SkipMultiLineText   SearchStartOfLine   SkipMacroContent

    Error Management routines:
        ErrorUnpairedTextDelimiter
        SyntaxErrorInMacro1

    Notes:   CoolParsers function is called from: AsmMain, FromDataToStructure, EncodeDecode, LoadDialogFromClipBoard

    Functions that uses error managment routines and need later to return TRUE or FALSe in order to go back to the proper caller:
        CheckTextDelimitersPairing      NewKillVirtualCRLF


    Functions to be develped for this title that may not be used anylonger
        KillSingleLineComments  CheckBracketsPairing    CheckOpenCloseSignPairing

    See also: ReplaceParagraphByDollar  InternSearch
;;

________________________________________________________________________________________________________________________________________________________

;;
    CoolParsers
        This is the main function responsible to clean up the initial inputed code.
        CoolParser and it's derived functions do not change the position of statements in the source.
    
    Arguments:
        InputSrc(in/out) - The inputed source to be cleaned.
        SourceLenght(in) - A integer representing the lenght of the source.

    Return Value:
        If the function suceeds it returns &TRUE. If it fails it returns &FALSE

    Remarks:
        When sucess, the function will clean the code and save it directly in InputSrc. So the input is also used as output.
        When the function fails, it will throw in the screen the proper error message

    See Also:
        AsmMain, FromDataToStructure, EncodeDecode, LoadDialogFromClipBoard
;;

Proc CoolParsers:
    Arguments @pInput, @pOutput, @pInputLenght
    Local @InputSrc, @SourceLenght
    Uses ecx, eax

    mov eax D@pInput | mov ecx D$eax | mov D@InputSrc ecx
    mov eax D@pInputLenght | mov ecx D$eax | mov D@SourceLenght ecx

    call CheckTextDelimitersPairing D@InputSrc, D@SourceLenght
    call KillMultiLineComments D@InputSrc, D@SourceLenght
    call NewKillVirtualCRLF D@InputSrc, D@SourceLenght
    call KillMeaninglessCommas D@InputSrc, D@SourceLenght
    call CheckandKillPreParsers D@InputSrc, D@SourceLenght

    If B$ParseIncInclude = &TRUE
        call ClearIncludeStateMentsFromSource D@InputSrc, D@SourceLenght
    End_If
    If B$ParseAlternates = &TRUE
        call AlternatesPreparsers D@pInput, D@pOutput, D@pInputLenght
    End_If

    call KillTitles D@InputSrc, D@SourceLenght
    call CheckPairings D@InputSrc, D@SourceLenght
    call ReplaceParaMacrosBrackets D@InputSrc, D@SourceLenght

    ;call CheckMultilineEquates

EndP

________________________________________________________________________________________________________________________________________________________

;;
    CheckTextDelimitersPairing
        Checks for the delimiters of strings. All strings in RosAsm are surrogated by either a ' or ".
        The function checks if each string really ends wiuth a ' or "
    
    Arguments:
        InputSrc(in/out) - The inputed source to be checked.
        SourceLenght(in) - A integer representing the lenght of the source.

    Return Value:
        If the function suceeds it returns &TRUE. If it fails it returns &FALSE

    Remarks:
        When sucess, the function will clean the code and save it directly in InputSrc. So the input is also used as output.
        When the function fails, it will throw in the screen the proper error message from the function: ErrorUnpairedTextDelimiter

    See Also:
        CoolParsers SkipSingleLineBlock SkipMultilineBlock KillMultiLineComments
        CoolParsersOnInc    UpdateTitlesFromIncludeFiles
;;


Proc CheckTextDelimitersPairing:
    Arguments @InputSrc, @SourceLenght
    Local @SrcEnd, @SzErrorStart
    Uses esi, ecx, edx, edi

    mov esi D@InputSrc
    mov ecx D@SourceLenght | add ecx D@InputSrc | mov D@SrcEnd ecx

    .If W$esi = ';;'
         ; check weird, very weird situations of the start and end have only 2 bytes and itbe a multiline comment
        mov eax esi | add eax 2
        If eax >= D@SrcEnd ;  empty source
            call ErrorUnpairedTextDelimiter D@SzErrorStart
            ExitP
        Else_If W$esi+2 = CRLF
            call SkipMultilineBlock esi, D@SrcEnd
            add esi eax
        Else ; else, this is not a multiline comment, but a normal single line
            call SkipSingleLineBlock esi, D@SrcEnd
            add esi eax
        End_If
    .Else_If B$esi = ';'
        mov eax esi | inc eax
        If eax >= D@SrcEnd ;  empty source
            call ErrorUnpairedTextDelimiter D@SzErrorStart
            ExitP
        Else
            call SkipSingleLineBlock esi, D@SrcEnd
            add esi eax
        End_If
    .End_If

    .While esi < D@SrcEnd;ecx
        ..If B$esi = '"'
            mov D@SzErrorStart esi
            Do
                inc esi
                If esi >= D@SrcEnd ; Error: no closing delimiter found inside source.
                    call ErrorUnpairedTextDelimiter D@SzErrorStart
                    ExitP
                End_If
            Loop_Until B$esi = '"'
            inc esi
        ..Else_If B$esi = "'"
            mov D@SzErrorStart esi
            Do
                inc esi
                ; Error: no closing delimiter found inside source.
                ; or Error: ' isn't allowed to be multiline.
                If_Or esi >= D@SrcEnd, B$esi = CR
                    call ErrorUnpairedTextDelimiter D@SzErrorStart
                    ExitP
                End_If
            Loop_Until B$esi = "'"
            inc esi
        ..Else_If B$esi = ';'
            .If D$esi-1 = MLC
                call SkipMultilineBlock esi, D@SrcEnd | add esi eax
            .Else
                call SkipSingleLineBlock esi, D@SrcEnd | add esi eax
            .End_If
        ..Else
            inc esi
        ..End_If
    .End_While

EndP
________________________________________________________________________________________________________________________________________________________

;;
    Here, the 1st byte of the Source starts with an ';'. So we are safe to kill it
    eax returns the lenght of the cleaned block
;;

Proc SkipSingleLineBlock:
    Arguments @InputSrc, @SrcEnd

    mov eax D@InputSrc
    inc eax ; kill 1st ';'
    Do
        If B$eax < ' ' ; including paragraphs
            jmp L1> ; we go out the loop
        Else
            inc eax
        End_If
    Loop_Until eax >= D@SrcEnd

L1:
    sub eax D@InputSrc

EndP
________________________________________________________________________________________________________________________________________________________

; eax returns the lenght of the cleaned block
Proc SkipMultilineBlock:
    Arguments @InputSrc, @SrcEnd
    Local @AlmostEnd
    Uses esi

    mov esi D@InputSrc
    mov eax D@SrcEnd | sub eax 4 | mov D@AlmostEnd eax
    add esi 2
    .Do
        ..If W$esi = CRLF
            .If_And W$esi+2 = ';;', esi <> D@AlmostEnd, W$esi+4 = CRLF ; TRUE end multiline comment found;MLC 0A0D3B3B
                add esi 4 | jmp L1> ; we go out the loop
            .Else_If_And W$esi+2 = ';;', esi = D@AlmostEnd
                If W$esi+4 = CRLF
                    add esi 4 | jmp L1> ; we go out the loop
                Else
                    call SkipSingleLineBlock esi, D@SrcEnd | add esi eax
                End_if
            .Else
                add esi 2
            .End_If
        ..Else
            call SkipSingleLineBlock esi, D@SrcEnd | add esi eax
        ..End_If
    .Loop_Until esi >= D@SrcEnd

L1:
    mov eax esi
    sub eax D@InputSrc

EndP
________________________________________________________________________________________________________________________________________________________

; Skip spaces. Eax return the length of the bypassed data (in bytes)
Proc SkipSpaces:
    Arguments @InputSrc, @SrcEnd

    mov eax D@InputSrc
    .If B$eax = ' '
        Do
            inc eax
            If B$eax <> ' ' ; including paragraphs
                jmp L1>
            End_If
        Loop_Until eax > D@SrcEnd
L1:
    .End_If
    sub eax D@InputSrc

EndP
________________________________________________________________________________________________________________________________________________________

; Skip spaces and paragraphs at once, thus searchng for null text. Eax return the length of the bypassed data (in bytes)
Proc SkipParagraphAndSpaces:
    Arguments @InputSrc, @SrcEnd
    Local @ThisEnd

    mov eax D@SrcEnd | sub eax 2 | add eax D@InputSrc | mov D@ThisEnd eax
    mov eax D@InputSrc
    .If_Or B$eax = ' ', W$eax = CRLF
        Do
            If B$eax = ' '
                inc eax
            Else_If W$eax = CRLF
                add eax 2
            Else
                jmp L1>
            End_If
        Loop_Until eax > D@ThisEnd;D@SrcEnd
L1:
    .End_If
    If_Or W$eax = CRLF, W$eax = '  '
        add eax 2
    Else_If B$eax = ' '
        inc eax
    End_If

    sub eax D@InputSrc

EndP
________________________________________________________________________________________________________________________________________________________

;;
    Need review the error cases, msgs and callers

    called from:
        CheckTextDelimitersPairing
;;

Proc ErrorUnpairedTextDelimiter:
    Arguments @InputText
    Uses esi, edi, ecx, edx

    mov esi D@InputText
    While B$esi > LF | dec esi | End_While
    mov edi CookedErrorMessage
    While B$esi <> CR
        movsb | On edi = EndOfCookedErrorMessage, jmp L2>
    End_While
L2: mov B$edi 0

    mov B$Errorlevel 9 | error D$OpenTextPtr

EndP

________________________________________________________________________________________________________________________________________________________
________________________________________________________________________________________________________________________________________________________


;;
    KillMultiLineComments
        Converts multiline and single line comments to spaces, thus 'killing' them.
    
    Arguments:
        InputSrc(in/out) - The inputed source to be converted.
        SourceLenght(in) - A integer representing the lenght of the source.

    Return Value:
        The fuction does not retuurns any value

    Remarks:
        This fucntion does not checks if the pairing of the delimiters are correct or not.
        Use CheckTextDelimitersPairing fucntion before the KillMultiLineComments if you need
        to check for some errros in the code.

    See Also:
        CoolParsers SkipSingleLineBlock SkipMultilineBlock KillMultiLineComments
        CoolParsersOnInc    UpdateTitlesFromIncludeFiles    PairedEquate
;;

Proc KillMultiLineComments:
    Arguments @InputSrc, @SourceLength
    Local @SrcEnd
    Uses esi

    mov esi D@SourceLength | add esi D@InputSrc | mov D@SrcEnd esi
    mov esi D@InputSrc

    .If W$esi = ';;'
         ; check weird, very weird situations of the start and end have only 2 bytes and itbe a multiline comment
        mov eax esi | add eax 2
        If W$esi+2 = CRLF
            call DeleteMultilineBlock esi, D@SrcEnd
            add esi eax
        Else ; else, this is not a multiline comment, but a normal single line
            call DeleteSingleLineBlock esi, D@SrcEnd
            add esi eax
        End_If
    .Else_If B$esi = ';'
        call DeleteSingleLineBlock esi, D@SrcEnd
        add esi eax
    .End_If

    .While esi < D@SrcEnd
        ..If B$esi = '"'
            Do | inc esi | Loop_Until B$esi = '"'
            inc esi
        ..Else_If B$esi = "'"
            Do | inc esi | Loop_Until B$esi = "'"
            inc esi
        ..Else_If B$esi = ';'
            .If D$esi-1 = MLC ; Possible multiine comment found
                call DeleteMultilineBlock esi, D@SrcEnd | add esi eax
            .Else
                call DeleteSingleLineBlock esi, D@SrcEnd
                add esi eax
            .End_If
        ..Else
            inc esi
        ..End_If
    .End_While

    ; The function might have killed the closing CRLF, thus it is restored.
    mov W$esi-2 CRLF

EndP
________________________________________________________________________________________________________________________________________________________


; VirtualCRLFs are converted to spaces.

[DisableWarning: B$ 0]

Proc NewKillVirtualCRLF:
    Arguments @InputSrc, @SourceLength
    Local @SrcEnd
    Uses esi, edi

    mov esi D@SourceLength | add esi D@InputSrc | mov D@SrcEnd esi
    mov esi D@InputSrc

    ..While esi < D@SrcEnd
        ...If B$esi = '"'
            Do | inc esi | Loop_Until B$esi = '"'
            inc esi
        ...Else_If B$esi = "'"
            Do | inc esi | Loop_Until B$esi = "'"
            inc esi
        ...Else_If B$esi = ','
            mov edi esi
            .While W$edi-1 <> CRLF
                dec edi
                .If_Or B$edi = '+', B$edi = '-', B$edi = '/', B$edi = '*', B$edi = '^'
                    If D$DisableWarning = &FALSE
                        ; consider rewritting the above to use the SyntaxErrorInMacro1A function
                        call SyntaxErrorInMacro1 edi, D$BadSyntaxBeforeCommaPtr, DisableWarning
                    End_If
                    mov B$edi ' '
                .Else_If B$edi = ' ' ; cases of ' , '  do nothing
                .Else ; any other char, exit
                    jmp L5>
                .End_If
            .End_While
            L5:
            inc esi
        ...Else_If B$esi = CR ; kill
            mov edi esi
            While B$edi <= ' '
                dec edi
                If edi <= D@InputSrc
                    inc esi | jmp L7> ; increment es and out the loop
                End_If
            End_While
            If B$edi = ','
                mov al ' '
                Do
                    stosb
                    On edi >= D@SrcEnd, ExitP
                Loop_Until B$edi > ' '
                inc esi
            Else
                inc esi
            End_If
            L7:
        ...Else
            inc esi
        ...End_If
    ..End_While

EndP
________________________________________________________________________________________________________________________________________________________

Proc SyntaxErrorInMacro1:
    Arguments @pInputSrc, @pErrorMsg, @pDisableWarning
    Local @CharToRestore, @RestorePos
    Structure @TmpStringBuff 256, @TmpStringBuffData1Dis 0
    Uses esi, edi, ecx, edx, ebx


    mov esi D@pInputSrc | inc esi | movzx eax B$esi | mov D@CharToRestore eax | mov D@RestorePos esi
    mov B$esi 0 | sub esi 20 ; 20 is the size of CookedErrorMessage message
    mov edi D@TmpStringBuff
    C_call 'FastCRT.FormatStr' edi, {'%s' 0}, esi
    mov B$edi+eax 0
    ; restore esi and it's char
    mov esi D@RestorePos | mov eax D@CharToRestore | mov B$esi al

    mov eax D@pErrorMsg | mov D$ErrorMessagePtr eax
    call ErrorMessageBox edi, D$ErrorMessagePtr
    call 'USER32.MessageBoxA' 0, {B$ "Disable previous warning ?", 0}, {B$ 'Syntax Error Found', 0}, &MB_SYSTEMMODAL__&MB_ICONEXCLAMATION__&MB_YESNO
    mov edi D@pDisableWarning
    If eax = &IDYES
        mov eax &TRUE
    Else
        xor eax eax
    End_If
    mov D$edi eax

EndP
________________________________________________________________________________________________________________________________________________________

; Meaningless commas are converted to spaces.
; Note: This routine will probably move to HotParsers in the future.

Proc KillMeaninglessCommas:
    Arguments @InputSrc, @SourceLength
    Local @SrcEnd
    Uses esi, edi

    mov esi D@SourceLength | add esi D@InputSrc | mov D@SrcEnd esi
    mov esi D@InputSrc

    .While esi < D@SrcEnd
        .If B$esi = '"'
            Do | inc esi | Loop_Until B$esi = '"'
        .Else_If B$esi = "'"
            Do | inc esi | Loop_Until B$esi = "'"
        .Else_If B$esi = ','
            mov edi esi
            Do
                inc edi
            Loop_Until B$edi <> ' '

            If B$edi = '+'
                mov esi edi
            Else_If B$edi = '-'
                mov esi edi
            Else
                mov B$esi ' '
            End_If
        .End_If
        inc esi
    .End_While

EndP
________________________________________________________________________________________________________________________________________________________

; Checks for PREPARSE statements, sets the right flags and then kills the PREPARSE statements.
; Note that any amount of PREPARSE statements can be used in the source with this new routine.

[ParseAlternates: B$ ?    ParseEqual: ?    ParseOOA: ?    ParseNew: ?
 ParseBinInclude: ?       ParseIncInclude: ?]
[Dynamic: ?]

Proc CheckandKillPreParsers:
    Arguments @InputSrc, @SourceLength
    Local @SrcEnd
    Uses esi, edi, ecx

    mov esi D@SourceLength | add esi D@InputSrc | mov D@SrcEnd esi
    mov esi D@InputSrc

    mov B$ParseAlternates &FALSE, B$ParseEqual &FALSE, B$ParseOOA &FALSE, B$Dynamic &FALSE

    .While esi < D@SrcEnd

        ..If B$esi = '"'
            Do | inc esi | Loop_Until B$esi = '"'

        ..Else_If B$esi = "'"
            Do | inc esi | Loop_Until B$esi = "'"

        ; PREPARSE
        ..Else_If_And D$esi = 'PREP', D$esi+4 = 'ARSE', B$esi-1 = LF, B$esi+8 = ' '

            call NewCheckPreparser esi
            Do
                mov B$esi ' '
                inc esi
            Loop_Until B$esi < ' '

        ; PREPARSE starting at the start of the file. Ex: IVT011Asm_Lesson_11_FPUMath.exe
        ..Else_If_And esi = D@InputSrc, D$esi = 'PREP', D$esi+4 = 'ARSE', B$esi+8 = ' '

            call NewCheckPreparser esi
            Do
                mov B$esi ' '
                inc esi
            Loop_Until B$esi < ' '

        ..End_If

        inc esi
    .End_While

EndP
________________________________________________________________________________________________________________________________________________________

; This routine is not really altered at this point compared to the old routine. This will be
; done in a future version as this version is really unreadable (and thus hard to maintain).

;;
PREPARSE Alternates
PREPARSE Equal
PREPARSE Includer
PREPARSE Alternates, Equal, Includer
PREPARSE Dynamic
;;

; carefull here with he errors TakeNewEntryPoint
Proc NewCheckPreparser:
    Arguments @pInputCode
    Uses edi, esi

    mov esi D@pInputCode

    mov edi esi
    add edi 9

    .Do

        While B$edi = ' ' | inc edi | End_While

        mov eax D$edi | and eax (not 020202020)     ; Convert to uppercase.
        ...If eax = 'ALTE'                          ; ALTERNATES
            mov eax D$edi+4 | and eax (not 020202020)
            ..If eax = 'RNAT'
                mov ax W$edi+8 | and eax (not 02020)
                .If ax = 'ES'
                    If_Or B$edi+10 <= ' ',  B$edi+10 = ','
                        mov B$ParseAlternates &TRUE | add edi 11 | jmp L8>>
                    End_If
                .End_If
        ...Else_If eax = 'EQUA'                     ; EQUAL
            mov al B$edi+4 | and eax (not 020)
            .If al = 'L'
                If_Or B$edi+5 <= ' ',  B$edi+5 = ','
                    mov B$ParseEqual &TRUE | add edi 6 | jmp L8>>
                End_If
            .End_If
        ...Else_If eax = 'BINI'                     ; BinIncluder
            mov eax D$edi+4 | and eax (not 020202020)
            ..If eax = 'NCLU'
                mov eax D$edi+7 | and eax (not 020202020)
                .If eax = 'UDER'
                    If_Or B$edi+11 <= ' ',  B$edi+11 = ','
                        mov B$ParseBinInclude &TRUE | add edi 12 | jmp L8>>
                    End_If
                .End_If
            ..End_If
        ...Else_If eax = 'INCI'                     ; IncIncluder. Size = 11 + space or ','
            mov eax D$edi+4 | and eax (not 020202020)
            ..If eax = 'NCLU'
                mov eax D$edi+7 | and eax (not 020202020)
                .If eax = 'UDER'
                    If_Or B$edi+11 <= ' ',  B$edi+11 = ','
                        mov B$ParseIncInclude &TRUE | add edi 12 | jmp L8>>
                    End_If
                .End_If
            ..End_If
        ...Else_If ax = 'OO'                        ; OOA
            mov al B$edi+2 | and eax (not 020)
            .If al = 'A'
                If_Or B$edi+3 <= ' ',  B$edi+3 = ','
                    mov B$ParseOOA &TRUE | add edi 4 | jmp L8>>
                End_If
            .End_If
        ...Else_If ax = 'NE'                        ; Preparse New
            mov al B$edi+2 | and eax (not 020)
            .If al = 'W'
                If_Or B$edi+3 <= ' ',  B$edi+3 = ','
                    mov B$ParseNew &TRUE | add edi 4 | jmp L8>>
                End_If
            .End_If
        ...Else_If ax = 'EN'                        ; Preparse EntryPoint
            mov eax D$edi+2 | and eax (not 020202020)
            .If eax = 'TRYP'
                mov eax D$edi+6 | and eax (not 020202020)
                If eax = 'OINT'
                    call TakeNewEntryPoint | ExitP;ret   ; Must be separated on one line
                End_If
            .End_If
        ...Else_If eax = 'DYNA'                        ; Preparse Dynamic
            mov eax D$edi+3 | and eax (not 020202020)
            .If eax = 'AMIC'
                If_Or B$edi+7 <= ' ',  B$edi+7 = ','
                    mov B$Dynamic &TRUE | add edi 8 | jmp L8>
                End_If
            .End_If
;;
  ; Must be run before this time...
  
    ...Else_If eax = 'RESE'                        ; Preparse Reserve
        mov eax D$edi+3 | and eax (not 020202020)
        If eax = 'ERVE'
            call ReadMemoryReservation
            add edi 8 | jmp L8>
        End_If
;;

        ...End_If

        mov B$edi-1 0, esi edi
        While B$edi > ' ' | inc edi | End_While | mov B$edi 0
        mov B$ErrorLevel 9 | error D$BadPreParsePtr, esi

L8:


    .Loop_Until B$edi < ' '

; Possible add of multiple Pre-Parsers conflicts checking...

EndP

________________________________________________________________________________________________________________________________________________________


[BadEntryDef: 'Bad definition of EntryPoint in "Preparse EntryPoint"', 0]

Proc TakeNewEntryPoint: ; Preparse EntryPoint Name
    Uses esi, edi ecx

    mov esi edi | add esi 11 | mov edi EntryPointLabel, ecx 0

    While B$esi > ' '
        lodsb | and eax (not 020) | stosb | inc ecx
    End_While
    mov B$edi 0

    mov B$ErrorLevel 9
    mov D$EntryPointLabelLen ecx | On ecx = 0, error BadEntryDef


EndP

________________________________________________________________________________________________________________________________________________________































