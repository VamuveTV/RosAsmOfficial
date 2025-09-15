TITLE AsmMacrosEquates

;;
    This title is related to all macros and equates parsers responsible to RosAsm to work.
    They were initially in the Assembler title, but i split them here to make easier to follow.
    Also, i listed here unused function that was made during the develoipment years. They will be deleted later

Functions and sections

    Equates_Functions
        StoreAllEquates StoreEquates    StoreBodyEquates
        ReplaceWin32Equates ReplaceWin32EquatesError

    Macros
        ResetForNewBrackets     IsMixed     ReOrganizeMacros    FillStatementsTable2

        StoreMacros (Watch here at GetStatementTextlenght)    StripZeros
        ReplaceOneMacro

    Paramacros
        ParaMacrosParser        UnfoldDataParameter     UnfoldMacroParameter

    Expression Parsers

        InitExpressionBuffers

        ExpressionParser
        NewBrackets         GetStatementTextlenght      CopyStatementText
                            CopyFullStatement           GetFullStatementlenght  GetFullStatementlenghtEx

    Helper functions
        ExchangPointers

    Structures
        EquateStructureFmt

Unused functions:
    StatementStep           CheckCRLFs
    SortEquatesAndMacrosLists       SortStrings     SortEquatesStringsBySize

Functions to be removed
    RemoveUneededDataCodeSource

Fucntions that contains error messages (to replace the stack thing and set the proper return values and callings on return)

Crashes on: ResetForNewBrackets NewReplaceMacAndEqu zReplaceEquOnly zExpressionParser
InternSearch

Need imediatelly to review
ComputeRealExpression
StoreOnRealExpression
ReWriteRealExpression
zExpressionParser
ExpressionParser
CheckBracketExpression
zExpressionParser
zReplaceEquOnly
NewReplaceMacAndEqu
@MergeEquate

I´m here:
    zExpressionParser

see also:
    uGroupIcon IsItFirstText
Stoped_Here

Pareei aqui  - StoreEquates (continuar para refazer) and NewBrackets

Notes:

  'MacroList': |NAME|dWord1 dWord2 Byte|
   dWord1: Ptr to MacroData // dWord2: Lenght of these Data // Byte: Done Flag


Todo: Instring
See:
https://mischasan.wordpress.com/2011/06/22/what-the-is-sse2-good-for-char-search-in-long-strings/
https://www.codeproject.com/Articles/383185/SSE-accelerated-case-insensitive-substring-search
http://0x80.pl/articles/simd-strfind.html
https://www.genivia.com/ugrep.html
https://github.com/WojciechMula/sse4-strstr/blob/master/sse2-strstr.cpp#L39

In godbolt.org, use this (x86-64 gcc 13.2 and the command -m32 to generate x86 insetad x64):

// Type your code here, or load an example.
int square(int num) {
    return num * num;
}
#include <immintrin.h>
#include <wmmintrin.h>

char const *ssechr(char const *s, char ch)
{
    __m128i zero = _mm_setzero_si128();
    __m128i cx16 = _mm_set1_epi8(ch); // (ch) replicated 16 times.
    while (1) {
        __m128i  x = _mm_loadu_si128((__m128i const *)s);
        unsigned u = _mm_movemask_epi8(_mm_cmpeq_epi8(zero, x));
        unsigned v = _mm_movemask_epi8(_mm_cmpeq_epi8(cx16, x))
                        & ~u & (u - 1);
        if (v) return s + __builtin_ctz(v) - 1;
        if (u) return  NULL;
        s += 16;
    }
}


;;
______________________________________________________________________________________________________________________________

;;
    All equates related to the used structures in macros, equates, list, labels, relies here
;;

______________________________________________________________________________________________________________________________

EquateStructureFmt:

;;
    The EquateList and EquateList
    Sizes are defined in InitIndex1

    The EquateList works as follows:
        1st dword is the length of the equatelist, followed by a EOI  and array of equatelist itens and another EOI followed by 20 EOI at the end.

    Each Equate List item is defined as Name of the equate surrounded by  a EOI flag, followed by the address. Like this:
    EquateItem:
    Variable data size: Name of Equate+EOI
    EquateDataPtr: D$ 0 - Pointer to the equate data (generally in MacroData)
    EquateDataSize: D$ 0 - size of the data in macrodata
    EquateDataDoneFlag: B$ 0

    Therefore, the whole EquateList structure is as follows:

    [EquateList
     EquateList.Lenght: D$ 0
     EquateList.StartFlag: B$ EOI

EquateListItem.Name.Data1: B$ "Name of equate", EOI
EquateListItem.DataPtr.Data1: D$ 0 ; Pointer to the data in the MacroData structure
EquateListItem.DataSize.Data1: D$ 0 - size of the data in macrodata
EquateListItem.DoneFlag.Data1: B$ 0
EquateListItem.EndFlag.Data1: B$ EOI


EquateListItem.Name.Data2: B$ "Name of equate", EOI
EquateListItem.DataPtr.Data2: D$ 0 ; Pointer to the data in the MacroData structure. Points to a hexadecimal string representing the value of the equate
EquateListItem.DataSize.Data2: D$ 0 - size of the data in macrodata. Size of the string
EquateListItem.DoneFlag.Data2: B$ 0
EquateListItem.EndFlag.Data2: B$ EOI

; ending of EquateList
EquateListItem.EndFlag: B$ 0 #20 ; 20 EOI

The maximum lenght of the name of a equate was defined in NewSearchForWinEquate to only 80 bytes long (defined in the former TrashString variable).
Now, on this version, i extended it to 2048 bytes long (which is way more then enough for a label name

We can build displacement for make easier to follow. So, the start (header) can be defined as:

[EquateList.LenghtDis 0
 EquateList.StartFlagDis 4]

[Size_Of_EquateListStart 5]

And the itens can be defined as:

[EquateListItem.DataPtrDis 0
 EquateListItem.DataSizeDis 4
 EquateListItem.DoneFlagDis 8
 EquateListItem.EndFlagDis 9]

[Size_Of_EquateListItem 10]
;;

[EquateList.LenghtDis 0
 EquateList.StartFlagDis 4]

[Size_Of_EquateListStart 5]

[EquateListItem.DataPtrDis 0
 EquateListItem.DataSizeDis 4
 EquateListItem.DoneFlagDis 8
 EquateListItem.EndFlagDis 9]

[Size_Of_EquateListItem 10]


______________________________________________________________________________________________________________________________

[MacroListFmt.MacroDataPtrDis 0
 MacroListFmt.MacroDataLenghtDis 4
 MacroListFmt.DoneFlagDis 8]

[Size_Of_MacroListFmt 9]
______________________________________________________________________________________________________________________________
______________________________________________________________________________________________________________________________

Equates_Functions:
______________________________________________________________________________________________________________________________
______________________________________________________________________________________________________________________________


; Fixed in 03/09/2023. v. RosAsm2055b2022d2.exe

Proc ReplaceWin32Equates:
    Arguments @pInput, @pOutput, @pInputLenght, @pEquateStructArray
    Local @OutputStart, @StringEnd, @pEquateValue
    Uses esi, edi

    mov eax D@pInput | mov esi D$eax
    mov eax D@pInputLenght | mov edi D$eax | add edi esi | mov D@StringEnd edi
    mov eax D@pOutput | mov edi D$eax | mov D@OutputStart edi

    ;mov B$ShowWinEquateError &TRUE, B$ErrorLevel 8  ; 'error8'

    .While esi < D@StringEnd
        .If B$esi = '&'
            If B$esi+1 < 'A'
                movsb
            Else
                inc esi
                lea eax D@pEquateValue | mov D$eax 0
                call NewSearchForWinEquate esi, eax, D@pEquateStructArray;$NewWinEquatesMem
                add esi eax
                mov eax D@pEquateValue | call WriteEax
            End_If
        .Else_If B$esi = textSign
            ;If B$esi-1 > LowSigns . Moved it to IdentifyVirtualData
             ;   inc esi
              ;  call ReplaceWin32EquatesError esi, D$MissingSeparator1Ptr
               ; ExitP
            ;End_If
            call CopyStatementText esi, edi | add esi eax | add edi eax
            ;If B$esi+1 > LowSigns ; examples. mov eax {'The Number should be HexaDecimal'25}. Moved it to IdentifyVirtualData
             ;   inc esi
              ;  call ReplaceWin32EquatesError esi, D$MissingSeparator1Ptr
               ; ExitP
            ;End_If
            movsb
        ;...Else_If B$esi = 0
         ;   mov B$edi 0
          ;  jmp L9>
        .Else
            movsb
        .End_If
L2:
    .End_While
L9:

    mov B$edi 0
    mov eax edi | sub eax D@OutputStart
    mov edi D@pInputLenght | mov D$edi eax ; save new lenght to buffer
    ; and switch. Copy the output contents to input and vice-versa.
    call ExchangPointers D@pInput, D@pOutput

EndP
______________________________________________________________________________________________________________________________

Proc ReplaceWin32EquatesError:
    Arguments @pInputSrc, @pStrError
    Uses edx, ebx, esi

    mov esi D@pInputSrc
    mov edx D@pStrError
    mov B$Errorlevel 9, ebx esi
    While B$esi > EOI | dec esi | End_While | inc esi
    While B$ebx > EOI | inc ebx | End_While | mov B$ebx 0
    error edx, esi

EndP
______________________________________________________________________________________________________________________________


; Same as Above, but with some specific computing of newly added [] inside macros
; unfolded. To be restructured later: make the OpenBracket > OpenVirtual job a called
; routine for both here and uper treatements. Too hot now...

Proc ResetForNewBrackets:
    Local @StringEnd

    mov esi D$CodeSourceA
    mov edx esi
    add edx D$StripLen | mov D@StringEnd edx

    call CheckPairedNewBrackets esi, D@StringEnd
    call ReOrganizeMacros esi, D$CodesourceB, D$StripLen
    mov D$Striplen eax

    mov eax D$StatementsPtr2, D$eax 0
    call ExchangPointers StatementsTable, StatementsTable2
    call ExchangPointers CodeSourceA, CodeSourceB

EndP

; Unpaired {Nested} Brackets
______________________________________________________________________________________________________________________________

;;
    this function checks if the macro containg valid nested brackets and set the flags accordingly
    
    need to return TRUE or FALSe later and remove the error manegemtn (stack issue)
;;
Proc CheckPairedNewBrackets:
    Arguments @InputTxt, @EndingText
    Uses esi, ebx, ecx

    mov esi D@InputTxt
    .While esi < D@EndingText
        ..If B$esi = TextSign

            call GetStatementTextlenght esi | add esi eax
            inc esi ; Bypass last text sign
        ..Else_If_And B$esi = '?', B$esi+1 <= LowSigns, B$esi-1 <= LowSigns
            inc esi
            mov ebx esi
            While B$ebx <> OpenBracket
                If B$ebx = OpenVirtual
                    inc esi | jmp L1>
                End_If
                dec ebx
            End_While
            mov B$ebx OpenVirtual
            mov ecx ebx

            While B$esi <> CloseBracket
                inc esi
                If esi >= D@EndingText
                    error D$UnPairedNestedBracketsPtr, ecx
                End_If
            End_While
            mov B$esi CloseVirtual
            inc esi
        ..Else
            inc esi
        ..End_If
        L1:
    .End_While

EndP
______________________________________________________________________________________________________________________________

;;
 'ReorderSource' halas impossible, here.
 
 keeping instructions and brackets' declarations mixed together drives to many
 problems; so we now rewrite it all: at first all bracket declarations, then all
 Virtual Data and at last all EOI instructions text:
;;
; see also NewCountStatements
Proc ReOrganizeMacros:
    Arguments @InputTxt, @Output, @InputLenght
    Local @TextGoingOn, @EndingText
    Uses esi, edi, ecx, edx

    move D$StatementsPtr D$StatementsTable, D$StatementsPtr2  D$StatementsTable2

;    mov esi D$CodeSourceA,  edi D$CodesourceB
;    mov ecx esi | add ecx D$Striplen | sub ecx 3         ; end of source adress
    mov esi D@InputTxt
    mov edi esi | add edi D@InputLenght | mov D@EndingText edi
    mov edi D@Output
    call 'RosMem.FastZeroMem' edi, D@InputLenght ; maake sure the output is completelly zeroed
    mov D@TextGoingOn 0
    On B$esi = EOI, inc esi

    ..While esi < D@EndingText
        .If B$esi = TextSign

            call GetStatementTextlenght esi | add esi eax
            inc esi ; Bypass last text sign
        .Else_If_Or B$esi = OpenVirtual, B$esi = Openbracket
            call FillStatementsTable2 | add D$StatementsPtr 4
            movsb
            mov B$esi-1 0FF
            mov dl B$esi
            If dl = TextSign
                xor D@TextGoingOn 1
            End_If
            .While esi < D@EndingText
               If D@TextGoingOn <> &TRUE
                    On dl = CloseVirtual, jmp L1>
                    On dl = CloseBracket, jmp L1>
               End_If
               mov B$edi dl
               inc edi
               inc esi
               mov B$esi-1 0
               mov dl B$esi
                If dl = TextSign
                    xor D@TextGoingOn 1
                End_If
            .End_While
            L1:
            mov B$esi 0
            mov B$edi dl
            inc esi | inc edi

        .Else_If B$esi = EOI
            inc esi ; bypass EOI
            If B$esi = OpenVirtual
                call IsMixed esi | On eax = &TRUE, add D$StatementsPtr 4
            Else_If B$esi = OpenBracket
                call IsMixed esi | On eax = &TRUE, add D$StatementsPtr 4
            Else
                add D$StatementsPtr 4
            End_If
        .Else
            inc esi
        .End_If
    ..End_While

    ; Now we are ready to Restart the copy for Code Statements

    mov esi D@InputTxt;D$CodeSourceA
    move D$StatementsPtr D$StatementsTable

    ..While esi < D@EndingText
        .If B$esi = 0FF
            inc esi ; bypass 0FF
            While B$esi = 0
                inc esi
                If esi >= D@EndingText
                    jmp L1> ; out loop. Something really weird happened to it have thousands of zeroes until the end of the source
                End_If
            End_While ; skip all zeroes
            add D$StatementsPtr 4
        .Else_If B$esi = EOI
            inc esi ; Bypass EOI
            If B$edi-1 = EOI
                sub D$StatementsPtr 4 | sub D$StatementsPtr2 4
            Else
                mov B$edi EOI | inc edi
            End_If
            call FillStatementsTable2 | add D$StatementsPtr 4
        .Else_If B$esi = meEOI
            inc esi
            If_Or B$esi <> 0FF, B$esi-2 <> 0
                mov B$edi meEOI | inc edi
            End_If
        .Else
            movsb
        .End_If
    ..End_While
L1:
    movsb ; copy the last byte to edi
    mov B$edi 0 ; and clean the last byte

    mov eax edi | sub eax D@Output;D$CodeSourceB return the true lenght of the reorganized data

EndP
______________________________________________________________________________________________________________________________

; Does the Statement's unfold result in mixed chunks of normal Code and of Declarations?

Proc IsMixed:
    Arguments @InputTxt
    Uses esi

    mov esi D@InputTxt
    mov al B$esi
    If al = OpenVirtual
        mov ah CloseVirtual
    Else
        mov ah CloseBracket
    End_If

    While B$esi <> EOI
        inc esi
        .If B$esi = ah
            On B$esi+1 = meEOI, inc esi
            If B$esi+1 = EOI
                mov eax &FALSE | ExitP
            Else_If B$esi+1 = OpenVirtual
                mov ah CloseVirtual
            Else_If B$esi+1 = OpenBracket
                mov ah CloseBracket
            Else
                mov eax &TRUE | ExitP
            End_If
        .End_If
    End_While
    xor eax eax ; something went wrong if we ended here

EndP
______________________________________________________________________________________________________________________________

Proc FillStatementsTable2:
    Uses eax, ebx

    mov eax D$StatementsPtr, eax D$eax
    mov ebx D$StatementsPtr2, D$ebx eax
    add D$StatementsPtr2 4

EndP
______________________________________________________________________________________________________________________________
______________________________________________________________________________________________________________________________

;;
  Parser of the Parameters being declared as Macros (or direct Data with Automatic Labels).
  Example:
  
  > [Return | mov eax #1]

  > return {RGB 011,022,033}        ; Unfold as: mov eax 0332211
;;

;[ParaMacrosMaxLevel: ?]
;[ParaMacroLevel: ?]

;pInputInstruction = InstructionA
; pOutputInstruction = InstructionB
Proc ParaMacrosParser:
    Arguments @pInputInstruction, @pOutputInstruction, @pInputLenght, @pIsMacroModifiedExpression
    Local @InstructionEnd, @CurInput, @CurOutput, @MaxInputLenght, @ParaMacroLevel, @ParaMacrosMaxLevel
    Uses esi, edi, edx, ecx

    mov eax D@pInputInstruction | mov esi D$eax | mov D@CurInput esi
    mov eax D@pInputLenght | mov edi D$eax | mov D@MaxInputLenght edi | add edi esi | mov D@InstructionEnd edi
    mov eax D@pOutputInstruction | mov edi D$eax | mov D@CurOutput edi
    mov D@ParaMacrosMaxLevel 0, D@ParaMacroLevel 0

    While esi < D@InstructionEnd;edx
        On B$esi = CloseParaMacro, jmp L1>
        On B$esi = OpenParaMacro, inc D@ParaMacrosMaxLevel
        movsb
    End_While

    On D@ParaMacrosMaxLevel = 0, ExitP

L1:
    mov eax D@pIsMacroModifiedExpression | mov D$eax &TRUE
    ;mov B$MacroModifiedExpression &TRUE

    ;mov esi D$InstructionB, edi D$InstructionA
    mov esi D@CurInput
    mov edi D@CurOutput
    mov ecx D@ParaMacrosMaxLevel

    .While esi < D@InstructionEnd;edx
        ...If B$esi = OpenParaMacro
            inc D@ParaMacroLevel

            ..If D@ParaMacroLevel = ecx
                ;push edx
                inc esi     ; Strip 'OpenParaMacro' Char.
                If B$esi = TextSign
                    lea eax D@CurOutput
                    call UnfoldDataParameter esi, edi, D@InstructionEnd, eax
                    add esi eax | mov edi D@CurOutput
                    mov esi D@InstructionEnd ; weird we need to suddenly stopt it here See "C_call 'USER32.wsprintfW' 0, { U$ "%s%s", 0}, 0, eax"
                Else_If B$esi+1 = memMarker
                    lea eax D@CurOutput
                    call UnfoldDataParameter esi, edi, D@InstructionEnd, eax
                    add esi eax | mov edi D@CurOutput
                    mov esi D@InstructionEnd ; weird we need to suddenly stop it here
                Else
                    call UnfoldMacroParameter
                End_If
                mov B$MacroJobIsOver &FALSE
                ;pop edx
            ..Else
                movsb
            ..End_If

        ...Else_If B$esi = CloseParaMacro
            dec D@ParaMacroLevel
            movsb
        ...Else
            movsb
        ...End_If
    .End_While

    ;call RemoveUneededDataCodeSource D$InstructionB, esi, D$StripLen
    ;call RemoveUneededDataCodeSource D$InstructionA, edi, D$StripLen

    mov eax edi | sub eax D@CurOutput
    mov edi D@pInputLenght | mov D$edi eax
    ;Exchange D$InstructionA D$InstructionB
    ;Exchange D$InstructionAEnd D$InstructionBEnd
    call ExchangPointers D@pInputInstruction, D@pOutputInstruction

EndP
______________________________________________________________________________________________________________________________

Proc UnfoldDataParameter:
    Arguments @Input, @Output, @MaxInput, @pCurOutput
    Uses esi, edi

    mov edi D@Output
    call CreateNoMeanLabel NoMeanLabel, 7
    call WriteNoMeanLabel NoMeanLabel, edi

    mov esi D@Input
    inc esi | While B$esi <> CloseParaMacro | inc esi | End_While | inc esi

    While esi < D@MaxInput | movsb | End_While
    While B$edi-1 = EOI | dec edi | End_While

    mov B$edi meEOI, B$edi+1 '{' | add edi 2
    call WriteNoMeanLabel NoMeanLabel, edi | mov B$edi ColonSign | inc edi

    mov esi D@Input
    While B$esi <> CloseParaMacro | movsb | End_While
    mov B$edi '}', B$edi+1 EOI, B$edi+2 EOI | add edi 3

    mov eax D@pCurOutput | mov D$eax edi
    mov eax D@MaxInput | sub eax esi

EndP
______________________________________________________________________________________________________________________________

Proc UnfoldMacroParameter:
    push D$Striplen
        mov D$InstructionAptr esi, ebx esi, ecx 0

      ; clear all possible 'Done Flag's:
        While B$ebx <> CloseParamacro
            On B$ebx = 0, error D$ParaMacroPtr
            and B$ebx 00_0111_1111
            inc ecx | inc ebx
        End_While

      ; End Mark and 'Striplen', for the Macros Parser:
        mov B$ebx EOI | mov D$StripLen ecx

      ; Count the Macro Name Length for 'IsItInMacroList':
        mov ebx esi, D$OneWordLen 0
        While B$ebx > LowSigns
            inc D$OneWordLen | inc ebx
        End_While

        push esi
            push edi
                call GetFromQwordCheckSum esi, D$MacroList, D$MacroListSize, CheckSumsRecords
                On eax = 0, error D$ParaMacroPtr

                While B$eax > LowSigns | inc eax | End_While | inc eax
                mov esi D$eax, ecx D$eax+4

            pop edi

            mov D$InstructionBptr edi
            call ReplaceFromMacroData

        pop esi

        While B$esi <> EOI | inc esi | End_While | inc esi

    pop D$Striplen

EndP
______________________________________________________________________________________________________________________________
______________________________________________________________________________________________________________________________


;
; mov eax (((12*3) xor 001010101)+2)

[InsideExpression: ?    StartOfSourceExpression: ?    StartOfDestinationExpression: ?
 RealExpression: ?      RealHexaSize: ?]
;;
 Simply searches for '(', saves Pos and call for the translation after count of nested
 levels in ebx.

 In case of Real, i change the Mem Marker from 'R$/F$' to 'Q$/D$' because i store the
 computed Real in Hexa format (it would be far too complicated to rewrite them in
 Math Decimal notation).
;;

Proc ExpressionParser:
    mov edx esi | add edx D$Striplen
    mov B$InsideExpression &FALSE, B$RealHexaSize 0
    mov ebx 0, ecx 0

L0: .While esi < edx
        lodsb

        ..If al = TextSign
            stosb | While B$esi <> TextSign | movsb | End_While | movsb | jmp L0<
        ..Else_If al = OpenSign
            .If B$InsideExpression = &FALSE
                cmp B$esi-2 memMarker | jne L3>
                mov al B$esi-3 | and al 00_0111_1111 ; Mask Equates and Macros Done Flag.
                cmp al 'F' | jne L1>
                    mov B$edi-2 'D', B$RealHexaSize 8 | jmp L2>
L1:             cmp al 'R' | jne L3>
                    mov B$edi-2 'Q', B$RealHexaSize 16
L2:                 mov B$RealExpression &TRUE | jmp L4>
L3:             mov B$RealExpression &FALSE
L4:             mov ebx 0, ecx 0
                mov D$StartOfSourceExpression esi, D$StartOfDestinationExpression edi
            .End_If
            inc ebx | inc ecx | mov B$InsideExpression &TRUE

        ..Else_If al = CloseSign
            On ecx = 0, error D$ParenthesisPtr
            dec ecx

        ..Else_If al = OpenVirtual
            On B$InsideExpression = &TRUE, error D$ParenthesisPtr
            call CheckBracketExpression esi, edx

        ..Else_If al = Openbracket
            On B$InsideExpression = &TRUE, error D$ParenthesisPTR
            call CheckBracketExpression esi, edx

        ..Else_If al = EOI
            On B$InsideExpression = &TRUE, error D$ParenthesisPtr

        ..End_If

        ..If ebx > 0
            .If ecx = 0
                push edx
                    If B$RealExpression = &TRUE
                        call ComputeRealExpression esi, D$StartOfSourceExpression, ebx, D$ExpressionA, D$ExpressionB
                    Else
                        call ComputeExpression esi, D$StartOfSourceExpression, ebx, D$ExpressionA, D$ExpressionB
                    End_If
                    call WriteExpresionResult
                    mov ebx 0, ecx 0, B$InsideExpression &FALSE
                pop edx
                jmp L0<<
            .End_If
        ..End_If

        stosb
    .End_While

EndP
______________________________________________________________________________________________________________________________





;[DummyCounter: D$ 0]
____________________________________________________________________________________________
;;
  'NewBrackets' makes nested Declarations of '[...]' available for next Equates and
  Macros job pass. We have to replace all substitutes by the true signs ('{' > '[',
  and so on). But we have a difficult problem to solve first: These new Declarations
  will be move to top of 'file' by next treatements, and in case of user error search
  among these new created statements, we have to be able to point out the wrong
  original Statement (the user macro Evocation). So have we to add some source pointers
  in 'StatementsTable', with the same pointer value as the one of user Macro. One
  added difficulty is that, is some case, exemple:

  > [CreateEquatesMacro | {#1 #2} | +2]

  ... the original Macro was stored as a Code Statement into 'StatementsTable'. After
  unfolding, there is no more code at this place. So have we to strip one record for
  this, in such cases:
;;
[MoreBracket: ?]
; Fixed in 04/09/2023
; see also NewCountStatements
Proc NewBrackets:
    Arguments @pInput, @pOutput, @pInputLenght
    Local @TrueCodeInside, @InsideNewBracket
    Uses esi, ecx, ebx, edx

    mov esi D$CodeSourceA
    mov ecx esi | add ecx D$Striplen ; end of source adress

    move D$StatementsPtr D$StatementsTable, D$StatementsPtr2 D$StatementsTable2

    ..While esi < ecx

        ...If B$esi = TextSign

            call GetStatementTextlenght esi | add esi eax
            inc esi

        ...Else_If B$esi = '{'
            ; see here
            ; Possible "Bracket only" statement:
            ; On D$esi+15 = 'BIDO', int3
            ;inc esi
            ..If B$esi-1 = EOI
                sub D$StatementsPtr 4 | sub D$StatementsPtr2 4
                mov D@TrueCodeInside &FALSE
                ;inc esi
                .While B$esi <> EOI

                    .If B$esi = '{'
                        inc esi
                        mov ebx D$StatementsPtr, ebx D$ebx
                        mov edx D$StatementsPtr2, D$edx ebx | add D$StatementsPtr2 4
                        While B$esi <> '}'
                            If B$esi = textSign
                                call GetStatementTextlenght esi | add esi eax
                                inc esi
                            Else
                                inc esi
                            End_If
                        End_While
                        On B$esi = '}', inc esi ; bypass the last ']'

                    .Else_If B$esi = meEOI

                        If B$esi+1 = EOI
                            add esi 2 ; need to check here
                        Else_If B$esi+1 <> '{'
                            mov D@TrueCodeInside &TRUE
                            inc esi
                        Else
                            inc esi
                        End_If

                    .Else_If B$esi = TextSign
                        call GetStatementTextlenght esi | add esi eax
                        inc esi
                    .Else
                        inc esi
                    .End_If
L2:
                .End_While

               If D@TrueCodeInside = &TRUE
                   mov ebx D$StatementsPtr, ebx D$ebx
                   mov edx D$StatementsPtr2, D$edx ebx | add D$StatementsPtr2 4
               End_If
               add D$StatementsPtr 4

           ..Else
             ; (B$esi-2 = meEOI // al = '{') ---> code sure inside...
               sub D$StatementsPtr 4
               .While B$esi <> EOI
                   .If B$esi = '{'
                       inc esi
                       mov ebx D$StatementsPtr, ebx D$ebx
                       mov edx D$StatementsPtr2, D$edx ebx | add D$StatementsPtr2 4
                       While B$esi <> '}'
                            If B$esi = textSign
                                call GetStatementTextlenght esi | add esi eax
                                inc esi
                            Else
                                inc esi
                            End_If
                       End_While
                       On B$esi = '}', inc esi ; bypass the last ']'
                   .Else
                        inc esi
                   .End_If
L2:
               .End_While
               add D$StatementsPtr 4

           ..End_If

        ...Else_If B$esi = OpenBracket

            mov ebx D$StatementsPtr | mov ebx D$ebx | add D$StatementsPtr 4
            mov edx D$StatementsPtr2 | mov D$edx ebx | add D$StatementsPtr2 4
            inc esi

        ...Else_If B$esi = OpenVirtual

            mov ebx D$StatementsPtr | mov ebx D$ebx | add D$StatementsPtr 4
            mov edx D$StatementsPtr2 | mov D$edx ebx | add D$StatementsPtr2 4
            inc esi

        ...Else_If B$esi = EOI

            If_And B$esi+1 <> OpenVirtual, B$esi+1 <> OpenBracket
                mov ebx D$StatementsPtr | mov ebx D$ebx | add D$StatementsPtr 4
                mov edx D$StatementsPtr2 | mov D$edx ebx | add D$StatementsPtr2 4
            End_If
            inc esi
        ...Else
            inc esi
        ...End_If

    ..End_While

    mov eax D$StatementsPtr2, D$eax 0
    Exchange D$StatementsTable D$StatementsTable2


; Now, we simply replace substitutes by true Chars. Use of BL reg as a 'Level Counter'
; in order to allow infinite nestings.

    mov B$MoreBracket &FALSE, D@InsideNewBracket &FALSE
    mov esi D$CodeSourceA,  edi D$CodesourceB
    mov ebx 0

    .While esi < ecx
L0:
        ..If B$esi = TextSign
            ; Copy Text:
            ;movsb
            ;call CopyFullStatement esi, edi | add esi eax | add edi eax | On B$esi = TextSign, movsb
            call CopyStatementText esi, edi | add esi eax | add edi eax
            movsb
        ..Else_If B$esi = '{'
            inc bl
            .If bl > 1
                movsb ; need to see here how it reacts
            .Else
                xor D@InsideNewBracket &TRUE
                If B$esi+1 = Space
                    inc esi ; skip space
                End_If
                mov B$edi OpenBracket
                mov B$MoreBracket &TRUE
                inc esi
                inc edi
            .End_If
        ..Else_If B$esi = '}'

            dec bl
            .If bl <> 0
                movsb ; need to see here how it reacts
            .Else
                xor D@InsideNewBracket &TRUE
                If B$esi+1 = Space
                    inc esi
                End_If
                If B$edi-1 < Separators
                    dec edi
                End_If
                mov B$edi CloseBracket
                inc esi
                inc edi
            .End_If

        ..Else_If B$esi = '%'
            mov al '%'
           .If D@InsideNewBracket = &TRUE
               If_Or bl = 1, bl = 2
                    mov al NumSign
               End_If
           .End_If
           mov B$edi al
           inc esi | inc edi
        ..Else_If B$esi = 0
            ;mov B$edi 0
            jmp L1>
        ..Else
            movsb
        ..End_If

    .End_While

L1:

    mov eax ((EOI shl 24)+(EOI shl 16)+(EOI shl 8)+EOI) | stosd
    mov eax edi | sub eax D$CodeSourceB | mov D$Striplen eax
    mov B$edi 0

   ; call TestStatementsTable
    Exchange D$CodeSourceA D$CodeSourceB

EndP
______________________________________________________________________________________________________________________________

;;
    This function scans the source and finds the lenght of a text. Whatever is not a normal text. I.e: byte <= TextSign
    is counted fo the computation. It can be used to skip text as well.
    It will Slip all the data untill it find any flag smaller or equal to TextSign. So, it if he finds any byte
    smaller or equal to text the scan stops.

    Arguments:
        InputTxt(in) - The inputed encoded text to get the lenght from

    Return value:
        Eax returns the lenght of the text (In bytes). Not counting the textsign token. (Similar to what is done when we need to find null terminated strings)

    See Also: GetStatementTextlenght
;;

Proc GetFullStatementlenght:
    Arguments @InputTxt

    mov eax D@InputTxt
    Do
        inc eax
    Loop_Until B$eax <= TextSign

    sub eax D@InputTxt

EndP
______________________________________________________________________________________________________________________________

Proc GetFullStatementlenghtEx:
    Arguments @InputTxt, @FlagToReach
    Uses ecx

    mov ecx D@FlagToReach
    mov eax D@InputTxt
    Do
        inc eax
    Loop_Until B$eax <= cl

    sub eax D@InputTxt

EndP
______________________________________________________________________________________________________________________________

Proc GetStringlenghtEx:
    Arguments @InputTxt, @ByteToReach
    Uses ecx

    mov ecx D@ByteToReach
    mov eax D@InputTxt
    Do
        inc eax
    Loop_Until B$eax <> cl

    sub eax D@InputTxt

EndP
______________________________________________________________________________________________________________________________
;;
    This function Copies the source and finds the lenght of a text. Whatever is not a normal text. I.e: byte <= TextSign
    is counted to the computation. It can be used to skip text as well.
    It will copy all the data untill it find any flag smaller or equal to TextSign. So, it if he findfs any byte
    smaller or equal to text the copy stops.

    Arguments:
        InputTxt(in) - The inputed encoded text to get the lenght from
        Output(out) - The outputed encoded text to copy

    Return value:
        Eax returns the lenght of the text (In bytes). Not counting the textsign token. (Similar to what is done when we need to find null terminated strings)

    See Also:   CopyStatementText
;;

Proc CopyFullStatement:
    Arguments @InputTxt, @OutputText
    Uses esi, edi

    mov esi D@InputTxt
    mov edi D@OutputText
    Do
        movsb
    Loop_Until B$esi <= TextSign

    sub esi D@InputTxt
    mov eax esi

EndP
______________________________________________________________________________________________________________________________

;;
    This function Copies the source and finds the lenght of a text. It uses the TextSign token as a replacement of a null terminated zero.
    It can be used to skip text as well.

    Arguments:
        InputTxt(in) - The inputed encoded text to get the lenght from
        Output(out) - The outputed encoded text to copy

    Return value:
        Eax returns the lenght of the text (In bytes). Not counting the textsign token. (Similar to what is done when we need to find null terminated strings)

    See Also: CopyFullStatement

;;

Proc CopyStatementText:
    Arguments @InputTxt, @OutputText
    Uses esi, edi

    mov esi D@InputTxt
    mov edi D@OutputText
    Do
        movsb
    Loop_Until B$esi = TextSign

    sub esi D@InputTxt
    mov eax esi

EndP
______________________________________________________________________________________________________________________________
;;
    This function scans the source and finds the lenght of a text.It uses the TextSign token as a replacement of a null terminated zero.
    It can be used to skip text as well.

    Arguments:
        InputTxt(in) - The inputed encoded text to get the lenght from

    Return value:
        Eax returns the lenght of the text (In bytes). Not counting the textsign token. (Similar to what is done when we need to find null terminated strings)

    See Also: GetFullStatementlenght
;;

Proc GetStatementTextlenght:
    Arguments @InputTxt

    mov eax D@InputTxt
    Do
        inc eax
    Loop_Until B$eax = TextSign

    sub eax D@InputTxt

EndP

Proc CopyStatementEx:
    Arguments @InputTxt, @OutputText, @ByteToReach
    Uses esi, edi, ecx

    mov esi D@InputTxt
    mov edi D@OutputText
    mov ecx D@ByteToReach
    Do
        movsb
    Loop_Until B$esi = cl

    sub esi D@InputTxt
    mov eax esi

EndP

Proc CopyFullStatementEx:
    Arguments @InputTxt, @OutputText, @ByteToReach
    Uses esi, edi, ecx

    mov esi D@InputTxt
    mov edi D@OutputText
    mov ecx D@ByteToReach
    Do
        movsb
    Loop_Until B$esi <= cl

    sub esi D@InputTxt
    mov eax esi

EndP

Proc GetStatementlenghtEx:
    Arguments @InputTxt, @ByteToReach
    Uses ecx

    mov ecx D@ByteToReach
    mov eax D@InputTxt
    Do
        inc eax
    Loop_Until B$eax = cl

    sub eax D@InputTxt

EndP
______________________________________________________________________________________________________________________________
______________________________________________________________________________________________________________________________

;;
Proc StatementStep:

    mov ebx D$StatementsPtr, ebx D$ebx
    mov edx D$StatementsPtr2, D$edx ebx
    add D$StatementsPtr2 4

   ; mov edx D$StatementsPtr+4
   ; While D$edx = ebx
   ;     mov edx D$StatementsPtr2, D$edx ebx
   ;     add D$StatementsPtr 4 | add D$StatementsPtr2 4
   ;     add D$StatementsPtr 4
   ;     mov edx D$StatementsPtr
   ; End_While
EndP
;;
______________________________________________________________________________________________________________________________


;;
  It has happend that under some condition(s), it is possible that a wrong
  paring of CR/LF come out in a Source. For example "0D, 0D, 0A". As these
  conditions are unknown, a fix is done, here, at Write-Time:

    CorrectCRLFs

;;

;;
Proc CheckCRLFs:
    Arguments @Input, @Srclen
    Uses esi, edi, edx

    mov esi D@Input, edx esi, eax 0 | add edx D@Srclen

    While esi < edx
        If B$esi = CR
            On B$esi+1 <> LF, inc eax
        Else_If B$esi = LF
            On B$esi-1 <> CR, inc eax
        End_If
        inc esi
    End_While

EndP
;;

______________________________________________________________________________________________________________________________


[SortTempoMemory: ?]
;;
SortEquatesAndMacrosLists:
    mov eax D$EquateListPtr | sub eax D$EquateList | inc eax
    On eax = 6, jmp L9>>

    push eax
        call 'RosMem.VMemAlloc' SortTempoMemory, eax
    pop ecx
    push ecx
        mov edi D$SortTempoMemory, esi D$EquateList
        shr ecx 2 | inc ecx | rep movsd

        move D$SortSource D$SortTempoMemory | add D$SortSource 5
        move D$SortDestination D$EquateList | add D$SortDestination 5

        mov D$SortStringNumber 0 | mov esi D$SortDestination

L0:     lodsb | cmp al EOI | jne L0<
        add esi 11
        inc D$SortStringNumber
        cmp esi D$EquateListPtr | jb L0<

        call SortStrings

    pop ecx
    mov esi D$EquateList, edi D$SortTempoMemory
    shr ecx 2 | inc ecx | rep movsd

     move D$SortSource D$SortTempoMemory | add D$SortSource 5
     move D$SortDestination D$EquateList | add D$SortDestination 5

    call SortEquatesStringsBySize

    call 'RosMem.VMemFree' D$SortTempoMemory | mov D$SortTempoMemory 0
L9: ret
;;
______________________________________________________________________________________________________________________________
;;
 Source and Destination are Pointers to 2 Tables (same lenght). Source holds a set
 of zero ended strings to be sorted and stored in Destination. Source is overwritten
 with 0FF Bytes when finished.
;;
[SortSource: ?    SortDestination: ?    SortStringNumber: ?]
;;
SortStrings:
    mov ecx D$SortStringNumber, edi D$SortDestination

L0: push ecx

        mov esi D$SortSource, ecx D$SortStringNumber, edx 0, bl 0FF

L1:     lodsb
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
L2:             pop esi, edx
                On al < bl, lea edx D$esi-1
            pop ebx
        .End_If

        While B$esi > EOI
            inc esi
        End_While
        add esi 11 | loop L1<
; add esi 11, because:
; |EquateName| D$ .... .... B$ .|
;            >    >>>> >>>>    >>^

        If edx > 0
            mov esi edx
            While B$esi > EOI
                movsb | mov B$esi-1 0FF
            End_While
            movsb  ; |
            movsd  ; Ptr to MacroData
            movsd  ; MacroData record length
            movsb  ; Flag
            movsb  ; |
        End_If

    pop ecx | dec ecx | cmp ecx 0 | ja L0<<
ret
;;

______________________________________________________________________________________________________________________________

; Pointers by Sizes: Each dWord will be (possibily -0, if none-) a Pointer to the
; position of the first Equate Equate in the List having the 'given' number of Chars.
; ('given' by the Routine that will finally *search* for the Equate body:
[LabelsPointersBySizes: EquatesPointersBySizes: ? #100]
[MacrosPointersBySizes: ? #100]

[SortBySizeOver: ?]
;;
SortEquatesStringsBySize:
    mov edi EquatesPointersBySizes, eax 0, ecx 100 | rep stosd

    mov edi D$SortDestination, edx 1

L0: mov esi D$SortSource, ecx D$SortStringNumber, B$SortBySizeOver &TRUE

; There is something wrong in this: If i state 'While B$esi <> EOI' instead of
; 'While B$esi > EOI', it doesn't work. It should, and there is no reason for what
; D$esi could be = 0 (this is to say after the end of the Table -i suppose...)...

L1:     lodsb
        .If al = 0FF        ; Done
            While B$esi > EOI | inc esi | End_While
            add esi 11

        .Else
            push ecx
                mov eax esi, ecx 1
                While B$eax > EOI | inc ecx | inc eax | End_While
                If ecx = edx
                    mov al B$esi-1, B$esi-1 0FF
                    On D$EquatesPointersBySizes+edx*4 = 0,
                        mov D$EquatesPointersBySizes+edx*4 edi
                    stosb
                    dec ecx | jecxz L2>
                        rep movsb
L2:                 movsb  ; |
                    movsd  ; Ptr to MacroData
                    movsd  ; MacroData record length
                    movsb  ; Flag
                    movsb  ; |

                Else
                    lea esi D$eax+11
                End_If

            pop ecx
            mov B$SortBySizeOver &FALSE
        .End_If
    loop L1<

    inc edx | cmp B$SortBySizeOver &FALSE | je L0<<
ret
;;

______________________________________________________________________________________________________________________________































