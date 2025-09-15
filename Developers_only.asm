TITLE Developers_only

;;
    All Routines made for development or testing only for checking errors etc etc, needs to be placed here to avoid polluting the source code.
    Therefore, they must be commented when releasing new versions of RosAsm

    
    InternalNextControl     SetTestSavingName       WriteDestination        ShowDumpedData
    TestStatementsTable
    KillSingleLineComments

    CheckBracketsPairing    CheckOpenCloseSignPairing
    CheckDataIntegrity      IsInsideData
    FillNewSource           GetRcData

    ScanSourceForBadChars
;;

___________________________________________________________________________________________________________________________


; Private developper control of what exactly is wrong (not zeroed):
InternalNextControl:
    mov esi D$LineStart, ecx 80

    Do
        lodsb | On al < 32, mov B$esi-1 '.'
        dec ecx
    Loop_Until ecx = 0
    mov B$esi 0
    pushad
        call 'USER32.MessageBoxA' D$hwnd, D$LineStart, ErrorMessageTitle, &MB_SYSTEMMODAL
    popad

ret

___________________________________________________________________________________________________________________________

[TestName: 'Test.a', 0]

SetTestSavingName:
    mov edi DestinationFile, ecx 262, al 0 | rep stosb
    mov edi DestinationFile, esi TestName
L0: lodsb | stosb | cmp al 0 | ja L0<
    mov B$edi 0
ret
___________________________________________________________________________________________________________________________

;;
 This is for developpements test:

 DANGER >>> Writes a 'Test.a' on the disk without warning.
 
 'WriteDestination' is used only by 'AsmMain' when you branch to it. All these commented
 lines are for tests along developpement giving ability, by calling it, to output
 internal tables for exemple, if we want to see what is in 'DllList', we route here with
 a 'jmp L7>' after 'BuildImport'; with "mov eax, 010000 | push eax" and "push D$DllList"
 uncommented.
;;
WriteDestination:
    call OpenDestinationFile

   ; hexprint D$StripLen
   ; showme DestinationFile

    push 0
    mov D$NumberOfReadBytes 0 | push NumberOfReadBytes

      mov eax, 0100

 ;;;; Just uncomment the one you want in 'Test.a':

    ; push D$LenOfCode, D$CodeSource
    ; push D$StripLen, D$CodeSourceB
     push D$StripLen, D$CodeSourceA
    ; push eax, D$EquateList
    ; push eax, D$MacroList
    ; push eax, D$PlainLabelList
    ; push eax, D$MacroData
    ; push eax, D$DataList
    ; push eax, D$LabelList
    ; push D$StripLen, D$Coderef
    ; push eax, D$DataRef
    ; push eax, D$DllList
    ; push eax, D$ApiListA
    ; push eax, D$ApiListB
    ; push eax, D$Relocation
    ; push eax, D$TreeList
    ; push eax, D$CodeList
    ; push eax, D$ExportListAPtr
;;
    mov esi D$StatementsTable | While D$esi > 0 | add esi 4 | End_While
    sub esi D$StatementsTable
    push esi, D$StatementsTable
;;

   ; mov eax D$EndOfSectionsMap | sub eax D$SectionsMap | push eax
;
 ;   push D$SectionsMap

    push D$DestinationHandle
    call 'KERNEL32.WriteFile'
ret

___________________________________________________________________________________________________________________________

;;

; development only (17/07/2018)- Don´ remove this !. This is to check the flaqs that contrains spaces after or before.
; Due to changed made in RosAsm it is necessary to see exactly where the proper flags are in case of errors
; This function is used inside HotParsers at StripUnneededSpaces but can be used on other routines as well.
; On StripUnneededSpaces the disposition of the flags are:

Flags:
2 = Don´t allow spaces before and after
4 = Allow Before and don´t allow after
1 = Allow After and don´t allow before
0 = Flags are not used on this stage.

Allow space     Value   Before  After
addSign           2        No    No
CloseBracket      2        No    No
CloseParaMacro    2        No    No
closeSign         2        No    No
CloseVirtual      0  
colonSign         2        No    No
CommaSign         0  
divSign           2        No    No
EOI               2        No    No
expSign           0  
IfNumSign         0  
LowSigns          0  
meEOI             0  
memMarker         2        No    No
mulSign           2        No    No
NoSpaceAfterThis  0  
NoSpaceBeforeThis 0  
numSign           4        Yes   No
OpenBracket       2        No    No
OpenParaMacro     4        Yes   No
openSign          2        No    No
OpenVirtual       0  
OperatorSigns     0  
PartEnds          0  
Separators        0  
Space             2        No    No
subSign           2        No    No
TextSign          1        No    Yes


;;

[Data.addSign: D$ 0
Data.CloseBracket: D$ 0
Data.CloseParaMacro: D$ 0
Data.closeSign: D$ 0
Data.CloseVirtual: D$ 0
Data.colonSign: D$ 0
Data.CommaSign: D$ 0
Data.divSign: D$ 0
Data.EOI: D$ 0
Data.expSign: D$ 0
Data.IfNumSign: D$ 0
Data.LowSigns: D$ 0
Data.meEOI: D$ 0
Data.memMarker: D$ 0
Data.mulSign: D$ 0
Data.NoSpaceAfterThis: D$ 0
Data.NoSpaceBeforeThis: D$ 0
Data.numSign: D$ 0
Data.OpenBracket: D$ 0
Data.OpenParaMacro: D$ 0
Data.openSign: D$ 0
Data.OpenVirtual: D$ 0
Data.OperatorSigns: D$ 0
Data.PartEnds: D$ 0
Data.Separators: D$ 0
Data.Space: D$ 0
Data.subSign: D$ 0
Data.TextSign: D$ 0]

Proc ShowDumpedData:
    Uses edi, esi, eax
    ;call 'USER32.DialogBoxParamA' D$hinstance, 32520, &NULL, ScanLibFile, &NULL

    mov esi D$CodeSourceA, ecx D$StripLen | add ecx D$CodeSourceA
    call 'RosMem.FastZeroMem' Data.addSign, 112
    .While esi < ecx
        xor eax eax
        .If B$esi = meEOI
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.meEOI eax
        .Else_If B$esi = EOI
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.EOI eax
        .Else_If B$esi = Space
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.Space eax
        .Else_If B$esi = Separators
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.Separators eax
        .Else_If B$esi = expSign
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.expSign eax
        .Else_If B$esi = divSign
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.divSign eax
        .Else_If B$esi = mulSign
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.mulSign eax
        .Else_If B$esi = subSign
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.subSign eax
        .Else_If B$esi = addSign
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.addSign eax
        .Else_If B$esi = OperatorSigns
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.OperatorSigns eax
        .Else_If B$esi = closeSign
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.closeSign eax
        .Else_If B$esi = openSign
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.openSign eax
        .Else_If B$esi = colonSign
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.colonSign eax
        .Else_If B$esi = memMarker
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.memMarker eax
        .Else_If B$esi = PartEnds
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.PartEnds eax
        .Else_If B$esi = CloseBracket
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.CloseBracket eax
        .Else_If B$esi = OpenBracket
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.OpenBracket eax
        .Else_If B$esi = CloseVirtual
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.CloseVirtual eax
        .Else_If B$esi = OpenVirtual
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.OpenVirtual eax
        .Else_If B$esi = CommaSign
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.CommaSign eax
        .Else_If B$esi = CloseParaMacro
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.CloseParaMacro eax
        .Else_If B$esi = NoSpaceBeforeThis
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.NoSpaceBeforeThis eax
        .Else_If B$esi = OpenParaMacro
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.OpenParaMacro eax
        .Else_If B$esi = IfNumSign
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.IfNumSign eax
        .Else_If B$esi = numSign
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.numSign eax
        .Else_If B$esi = NoSpaceAfterThis
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.NoSpaceAfterThis eax
        .Else_If B$esi = TextSign
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.TextSign eax
        .Else_If B$esi = LowSigns
            If B$esi-1 = space
                or eax 00_100
            Else_If B$esi+1 = space
                or eax 00_001
            Else
                or eax 00_010
            End_If
            mov D$Data.LowSigns eax
        .End_If

        inc esi
    .End_While

    mov eax eax

EndP


___________________________________________________________________________________________________________________________

TestStatementsTable:
    mov ecx 25, esi D$StatementsTable

L0: lodsd

    If eax = 0
        hexprint 0 | jmp L9>
    Else_If eax < D$SrcEditor.SourceStart
        hexprint 0
    Else_If eax > D$SrcEditor.SourceEnd
        Hexprint 0-1
    Else
        mov ebx eax | add ebx 3
        mov dl B$ebx, B$OldChar dl, B$ebx 0, D$OldCharPos ebx

        pushad
            mov esi eax
            call SetDebuggeeText
            call AskForRedrawNow
        popad
        hexprint eax ; for viewing the source.
    End_If
  ; Uses '25',for partial testing of big Files:
  ; loop L0<
    jmp L0<

L9: ret


___________________________________________________________________________________________________________________________

; Singleline comments are converted to spaces.
; Warning: This routine will also kill ";;", so if it is run before MultiLineComment are killed
; then you can be pretty sure, you won't be able to strip MultiLineComments correctly.

Proc KillSingleLineComments:
    Arguments @InputSrc, @SourceLength
    Local @SrcEnd
    Uses esi

    mov esi D@SourceLength | add esi D@InputSrc | mov D@SrcEnd esi
    mov esi D@InputSrc

    ;mov esi D$CodeSourceA, ecx D$StripLen | add ecx D$CodeSourceA

    .While esi < D@SrcEnd
        .If B$esi = '"'
            Do | inc esi | Loop_Until B$esi = '"'
        .Else_If B$esi = "'"
            Do | inc esi | Loop_Until B$esi = "'"
        .Else_If B$esi = ';'
            Do | mov B$esi ' ' | inc esi | Loop_Until B$esi < ' '
        .End_If
        inc esi
    .End_While

EndP


___________________________________________________________________________________________________________________________


[InsideBrackets: D$ 0]

CheckBracketsPairing:
    mov esi D$CodeSourceA, ecx D$StripLen | add ecx D$CodeSourceA

    mov B$InsideBrackets &FALSE

    .While esi < ecx
        .If B$esi = '"'
            Do | inc esi | Loop_Until B$esi = '"'
        .Else_If B$esi = "'"
            Do | inc esi | Loop_Until B$esi = "'"
        .Else_If B$esi = '['
            If B$InsideBrackets = &TRUE
                jmp L9>
            Else
                mov edx esi
                mov B$InsideBrackets &TRUE
            End_If
        .Else_If B$esi = ']'
            If B$InsideBrackets = &TRUE
                mov B$InsideBrackets &FALSE
            Else
                mov edx esi
                jmp L9>
            End_If
        .End_If
        inc esi
    .End_While

    On B$InsideBrackets = &TRUE, jmp L9>

L8: ret

L9: ;ERROR! Unpaired bracket
    mov esi edx
    While B$esi > LF | dec esi | End_While
    mov edi CookedErrorMessage
    While B$esi <> CR
        movsb | On edi = EndOfCookedErrorMessage, jmp L2>
    End_While
L2: mov B$edi 0

    mov B$Errorlevel 9 | error D$OrphanBracketPtr
ret


L8: ;ERROR! Unpaired open/close-sign
    mov esi edx
    While B$esi > LF | dec esi | End_While
    mov edi CookedErrorMessage
    While B$esi <> CR
        movsb | On edi = EndOfCookedErrorMessage, jmp L2>
    End_While
L2: mov B$edi 0

    mov B$Errorlevel 9 | error D$ParenthesisPtr
ret


________________________________________________________________________________________________


; This routine will be moved to Hotparsers at a later time.
[OpenSignsCount: D$ 0]

CheckOpenCloseSignPairing:
    mov esi D$CodeSourceA, ecx D$StripLen | add ecx D$CodeSourceA

    mov B$OpenSignsCount 0

    .While esi < ecx
        .If B$esi = '"'
            Do | inc esi | Loop_Until B$esi = '"'
        .Else_If B$esi = "'"
            Do | inc esi | Loop_Until B$esi = "'"
        .Else_If B$esi = '('
            If B$OpenSignsCount = 0
                mov edx esi
            End_If
            inc B$OpenSignsCount
        .Else_If B$esi = ')'
            If B$OpenSignsCount = 0
                jmp L9>
            End_If
            dec B$OpenSignsCount
        .End_If
        inc esi
    .End_While
L8: ret

L9: ;ERROR! Unpaired open/close-sign
    mov esi edx
    While B$esi > LF | dec esi | End_While
    mov edi CookedErrorMessage
    While B$esi <> CR
        movsb | On edi = EndOfCookedErrorMessage, jmp L2>
    End_While
L2: mov B$edi 0

    mov B$Errorlevel 9 | error D$ParenthesisPtr
ret
________________________________________________________________________________________________

; For tests only. Not used so far in 18/07/2018. I created it mainly to fix the errors at StripUnneededEOI
;;
Note 09/03/2025
We need a data integrity check to avoid errors like this:

[CHResult: D$ 0
CLResult: D$ 0
CXResult: D$ 0
Index: D$ ] <--- missing data here. This is not the same as a valid case to mark an ending such as Index:]
;;

Proc CheckDataIntegrity:
    Local @IsInsideBracket

    mov esi D$CodeSourceA, edi D$CodeSourceB, ecx D$StripLen | add ecx D$CodeSourceA

    mov D@IsInsideBracket &FALSE
    ..While esi < ecx

        ...If B$esi = OpenBracket
            mov D@IsInsideBracket &TRUE
            movsb
        ...Else
            ..If D@IsInsideBracket = &TRUE
                .If B$esi = colonSign
                    ; Ok, it seems we are inside a data variable. Let´s make sure.
                    movsb ; copy the 1st colon sign found and update the adddres before finishing the check
                    call IsInsideData esi, edi ecx
                    mov D@IsInsideBracket &FALSE
                .Else_If B$esi = CloseBracket
                    mov D@IsInsideBracket &FALSE
                    movsb
                .Else
                    movsb
                .End_If
            ..Else
                movsb
            ..End_If
        ...End_If

    ..End_While

    call RemoveUneededDataCodeSource D$CodeSourceB, edi, D$SrcEditor.SourceLen
    call RemoveUneededDataCodeSource D$CodeSourceA, esi, D$SrcEditor.SourceLen

    mov ecx edi | sub ecx D$CodeSourceB | mov D$StripLen ecx

    Exchange D$CodeSourceA D$CodeSourceB

EndP
________________________________________________________________________________________________

; For tests only. Not used so far in 18/07/2018. I created it mainly to fix the errors at StripUnneededEOI
Proc IsInsideData:
    Arguments @Input, @Output, @EndSource
    Local @InsideMath

    mov esi D@Input
    mov edi D@Output
    mov ecx D@EndSource
    mov D@InsideMath &FALSE

    ..While esi < ecx
        ...If B$esi = TextSign
            Do | movsb | Loop_Until B$esi = TextSign | movsb
        ...Else_If B$esi = CloseBracket ; ended check for the data
            movsb | ExitP
        ...Else_If B$esi = openSign
            movsb
            mov D@InsideMath &TRUE
        ...Else_If B$esi = closeSign
            movsb
            mov D@InsideMath &FALSE
        ...Else_If_And B$edi-1 >= '0', B$edi-1 <= '9', B$esi = subSign, D@InsideMath = &FALSE
            If_Or B$edi-2 = memMarker, B$esi-2 = space;, B$edi-2 >= NoSpaceAfterThis ; cases of isolated numbers such as; [AutoBlurValue: D$ 0-1]. Those are ok. Or labels such as: BIT31+10
                movsb
            Else
                mov B$edi space | inc edi
                movsb
            End_If
        ...Else_If_And B$edi-1 >= '0', B$edi-1 <= '9', B$esi = addSign, D@InsideMath = &FALSE
            If_Or B$edi-2 = memMarker, B$esi-2 = space;, B$edi-2 >= NoSpaceAfterThis ; cases of isolated numbers such as; [AutoBlurValue: D$ 0-1]. Those are ok. Or labels such as: BIT31+10
                movsb
            Else
                mov B$edi space | inc edi
                movsb
            End_If
        ...Else
            movsb
        ...End_If
    ..End_While

EndP
_______________________________________________________________________________________________________________________________________

;;
  ID in RcData (Files in E:\RosAsm\Start\):
  
  ID 1: Menu
    10: Low/LowStart/Menu      'LowStartMenu.exe'
    11: Low/LowStart           'LowStart.exe'
    20: StandardMacros
    21:     Standard/StandardStart/Menu
    22:     Standard/StandartStart/
    40: HllMacros <<<<<<<<<<<<<<<<<<<< Removed: Now Standard + PREPARSE Equal.
    41:     HLL/HllStart/Menu
    42:     HLL/HllStart
    50: Dll/Standard or HLL
    51: DLL/Low
;;

[PreParseEqual: "PREPARSE Equal


", 0]

FillNewSource:
    mov edi D$SrcEditor.SourceStart, bl B$FileTypeChoice+1
    If bl = 20
      ; Standart macros:
        call GetRcData 20 | rep movsb
    Else_If bl = 21
      ; HLL Macros:
        call GetRcData 20 | rep movsb
        mov esi PreParseEqual
        While B$esi <> 0 | movsb | End_While
    End_If

L1: mov al B$FileTypeChoice

      ; exe/Start/Menu:
        .If al = 10
          ; Menu:
            call GetRcData 1
            push esi, edi, ecx, ebx
                call 'RosMem.VMemAlloc' Trash, ecx
            pop ebx, ecx, edi, esi
            mov D$MenuList 2000, D$MenuList+4 eax, D$MenuList+8 ecx
            lea eax D$MenuList+12 | mov D$MenuListPtr eax

            push edi
                mov edi D$Trash | rep movsb
            pop edi

            If bl = 20
              ; Standard/StandardStart/Menu
                call GetRcData 21 | rep movsb
            Else_If bl = 21
              ; HLL/HllStart/Menu
                call GetRcData 41 | rep movsb
            Else
              ; Low/LowStart/Menu      'LowStartMenu.exe'
                call GetRcData 10 | rep movsb
            End_If

      ; exe/Start:
        .Else_If al = 11
            If bl = 20
              ; Standard/StandardStart
                call GetRcData 22 | rep movsb
            Else_If bl = 21
              ; HLL/HllStart
                call GetRcData 42 | rep movsb
            Else
              ; exe/LowStart
                call GetRcData 11 | rep movsb
            End_If

      ; exe (empty Source):
        .Else_If al = 12
            On bl = 22, jmp L9>>

      ; dll/StandartStart:
        .Else_If al = 13
            If bl = 22
                call GetRcData 51
            Else
                call GetRcData 50
            End_If
            rep movsb

      ; dll (empty Source)
        .Else_If al = 14
            ;
        .End_If

L1: mov D$edi CRLF2 | add edi 4 | mov D$SrcEditor.SourceEnd edi
    mov ecx edi | sub ecx D$SrcEditor.SourceStart | mov D$SrcEditor.SourceLen ecx

    mov eax CRLF2, ecx 100 | rep stosd

L9: call GetEditWindowClientRectangle D$SrcEditor.EditWindowHandle, SrcEditor.ColumnsPerLine, SrcEditor.LinesPerPage
    mov D$TitleTable 0, D$PreviousPartialSourceLen 0

    mov B$OnReplaceAll &FALSE, D$BlockInside &FALSE, B$DownSearch &TRUE, B$ReadyToRun &FALSE
    call StorePosInBackTable D$SrcEditor.UpperLine

L9: ret
_______________________________________________________________________________________________________________________________________


Proc GetRcData:
    Argument @ID
    Local @Handle
    Uses edi

        call 'KERNEL32.FindResourceA' D$hInstance, D@ID, &RT_RCDATA
        mov D@Handle eax
        call 'KERNEL32.SizeofResource' D$hInstance, D@Handle
        push eax
            call 'KERNEL32.LoadResource' D$hInstance, D@Handle
            call 'KERNEL32.LockResource' eax
            mov esi eax
        pop ecx
EndP

_______________________________________________________________________________________________________________________________________

; no longer used
ConvertTextSigns:
    mov esi D$CodeSourceA, edi D$CodeSourceB, ecx D$StripLen | add ecx D$CodeSourceA

    .While esi < ecx
        .If B$esi = '"'
            mov B$esi TextSign
            Do | inc esi | Loop_Until B$esi = '"'
            mov B$esi TextSign
        .ElseIf B$esi = "'"
            mov B$esi TextSign
            Do | inc esi | Loop_Until B$esi = "'"
            mov B$esi TextSign
        .End_If
        inc esi
    .End_While
ret
________________________________________________________________________________________________________________________________________________________________
; ViewCookedError
Proc ShowEquateResolved:
    Arguments @hEquateList, @EquateItemCount, @MaxExpressionSize
    Local @TmpMemory, @Output, @NameLenght
    Uses esi, edi, ecx, edx

    mov ecx D@MaxExpressionSize | imul ecx D@EquateItemCount
    shl ecx 3 ; double it just to make sure we have enough room
    lea eax D@TmpMemory | mov D$eax 0
    call 'RosMem.VMemAlloc' eax, ecx
    mov D@Output eax
    mov edi eax

    mov esi D@hEquateList | add esi Size_Of_EquateListStart
    mov ecx D@EquateItemCount
    ..Do
        If ecx = 1329
            mov ecx ecx
        End_If
        mov B$edi '[' | inc edi
        call GetFullStatementlenght esi | mov D@NameLenght eax
        call 'RosMem.FastMemcpy' edi, esi, eax
        add esi D@NameLenght | inc esi
        add edi D@NameLenght
        ;call CopyFullStatement esi, edi | add esi eax | add edi eax
        ;inc esi
        mov B$edi ' ' | inc edi
        ;mov edx D$esi+EquateListItem.DataPtrDis
        ;mov eax D$esi+EquateListItem.DataSizeDis
        call ConvertCookedText D$esi+EquateListItem.DataPtrDis, edi, D$esi+EquateListItem.DataSizeDis
        add edi D$esi+EquateListItem.DataSizeDis
        mov B$edi ']' | inc edi
        mov W$edi CRLF | add edi 2

        add esi Size_Of_EquateListItem
        dec ecx
    ..Loop_Until ecx = 0

    mov B$edi 0
    call 'USER32.DialogBoxParamA' D$hInstance, 1000, &NULL, ShowDevInfo, D@Output

    call 'RosMem.VMemFree' D@Output

EndP
________________________________________________________________________________________________________________________________________________________________

Proc ConvertCookedText:
    Arguments @Input, @Output, @Size
    Uses esi, edi, ecx

    mov esi D@Input
    mov edi D@Output
    mov ecx D@Size

    .Do
        .If B$esi = TextSign
            mov B$edi '"' | inc esi | inc edi
        .Else_If B$esi = numSign
            mov B$edi '#' | inc esi | inc edi
        .Else_If B$esi = CommaSign
            mov B$edi ',' | inc esi | inc edi
        .Else_If B$esi = OpenVirtual
            mov B$edi '{' | inc esi | inc edi
        .Else_If B$esi = CloseVirtual
            mov B$edi '}' | inc esi | inc edi
        .Else_If B$esi = Openbracket
            mov B$edi '[' | inc esi | inc edi
        .Else_If B$esi = Closebracket
            mov B$edi ']' | inc esi | inc edi
        .Else_If B$esi = memMarker
            mov B$edi '$' | inc esi | inc edi
        .Else_If B$esi = colonSign
            mov B$edi ':' | inc esi | inc edi
        .Else_If B$esi = openSign
            mov B$edi '(' | inc esi | inc edi
        .Else_If B$esi = closeSign
            mov B$edi ')' | inc esi | inc edi
        .Else_If B$esi = addSign
            mov B$edi '+' | inc esi | inc edi
        .Else_If B$esi = subSign
            mov B$edi '-' | inc esi | inc edi
        .Else_If B$esi = mulSign
            mov B$edi '*' | inc esi | inc edi
        .Else_If B$esi = divSign
            mov B$edi '/' | inc esi | inc edi
        .Else_If B$esi = expSign
            mov B$edi '^' | inc esi | inc edi
        .Else_If B$esi = Space
            mov B$edi ' ' | inc esi | inc edi
        .Else_If B$esi = EOI
            mov B$edi '|' | inc esi | inc edi
        .Else_If B$esi = meEOI
            mov B$edi '|'
        .Else
            movsb
        .End_If
        dec ecx
    .Loop_Until ecx = 0

    mov B$edi 0

EndP
________________________________________________________________________________________________________________________________________________________________

; ShowTypes

Proc ShowDevelopmentMessage:
    Arguments @SzDevInfo

    call 'USER32.DialogBoxParamA' D$hInstance, 1000, &NULL, ShowDevInfo, D@SzDevInfo;&NULL

EndP
________________________________________________________________________________________________________________________________________________________________


Proc ShowDevInfo:
    Arguments @Adressee, @Message, @wParam, @lParam
    Uses ebx, esi, edi, ecx, edx

    .If D@Message = &WM_COMMAND
         If D@wParam = &IDCANCEL
            mov D$ShowTypesDialogHandle 0
            call 'User32.EndDialog' D@Adressee 0
         End_If

    .Else_If D@Message = &WM_INITDIALOG
        move D$ShowTypesDialogHandle D@Adressee
        call 'USER32.SetClassLongA' D@Adressee &GCL_HICON D$wc.hIcon
        call 'USER32.SetDlgItemTextA' D@Adressee, 100, D@lParam;Win32Types
        call 'USER32.SendMessageA' D@Adressee &WM_SETTEXT &NULL TypesTitle
        mov B$FirstCTLCOLOREDIT &TRUE

    .Else_If D@Message = &WM_CTLCOLOREDIT
        If B$FirstCTLCOLOREDIT = &TRUE
            call 'USER32.SendMessageA' D@lParam &EM_SETSEL 0 0
            mov B$FirstCTLCOLOREDIT &FALSE
        End_If
        call 'GDI32.SetBkColor' D@wParam D$CfgData.DialogsBackColor
        mov eax D$DialogsBackGroundBrushHandle | ExitP

    .Else
        mov eax &FALSE | ExitP
    .End_If

    mov eax &TRUE

EndP



;;
https://medium.com/swlh/searching-gigabytes-of-data-per-second-with-simd-f8ab111a5f9c

FAster routine in SSE4 for char search
// Type your code here, or load an example.
int square(int num) {
    return num * num;
}
#include <iostream>    // For std::cout
#include <immintrin.h> // For SSE2 intrinsics
#include <cassert>     // For assert

//#include <iostream>    // For std::cout
//#include <immintrin.h> // For SSE2 intrinsics
#include <nmmintrin.h> // For _mm_popcnt_u32
//#include <cassert>     // For assert

size_t count_chars_128(const char* data, size_t size, const char ch)
{
 size_t total = 0;
 assert(size % 16 == 0);
 __m128i tocmp =  _mm_set1_epi8(ch);
 while (size) {
  int mask = 0;
  __m128i chunk = _mm_load_si128 ((__m128i const*)data);
  __m128i results =  _mm_cmpeq_epi8(chunk, tocmp);
  mask = _mm_movemask_epi8(results);
  // total += _popcnt32(mask);
        total += _mm_popcnt_u32(mask);  // Use _mm_popcnt_u32 instead of _popcnt32        
  data += 16;
  size -= 16;
 }
 return total;
}

----------

$SG58787 DB     'C', 00H, ':', 00H, '\', 00H, 'W', 00H, 'i', 00H, 'n', 00H
        DB      'd', 00H, 'o', 00H, 'w', 00H, 's', 00H, '\', 00H, 'T', 00H, 'E'
        DB      00H, 'M', 00H, 'P', 00H, '\', 00H, 'c', 00H, 'o', 00H, 'm', 00H
        DB      'p', 00H, 'i', 00H, 'l', 00H, 'e', 00H, 'r', 00H, '-', 00H, 'e'
        DB      00H, 'x', 00H, 'p', 00H, 'l', 00H, 'o', 00H, 'r', 00H, 'e', 00H
        DB      'r', 00H, '-', 00H, 'c', 00H, 'o', 00H, 'm', 00H, 'p', 00H, 'i'
        DB      00H, 'l', 00H, 'e', 00H, 'r', 00H, '2', 00H, '0', 00H, '2', 00H
        DB      '4', 00H, '7', 00H, '2', 00H, '3', 00H, '-', 00H, '4', 00H, '6'
        DB      00H, '1', 00H, '6', 00H, '-', 00H, '1', 00H, 'k', 00H, 'n', 00H
        DB      'b', 00H, 'x', 00H, 'p', 00H, 'b', 00H, '.', 00H, 'k', 00H, '9'
        DB      00H, 'u', 00H, 'e', 00H, '\', 00H, 'e', 00H, 'x', 00H, 'a', 00H
        DB      'm', 00H, 'p', 00H, 'l', 00H, 'e', 00H, '.', 00H, 'c', 00H, 'p'
        DB      00H, 'p', 00H, 00H, 00H
$SG58788 DB     's', 00H, 'i', 00H, 'z', 00H, 'e', 00H, ' ', 00H, '%', 00H
        DB      ' ', 00H, '1', 00H, '6', 00H, ' ', 00H, '=', 00H, '=', 00H, ' '
        DB      00H, '0', 00H, 00H, 00H
std::_Fake_allocator const std::_Fake_alloc ORG $+1         ; std::_Fake_alloc

_num$ = 8                                         ; size = 4
int square(int) PROC                                    ; square
        push    ebp
        mov     ebp, esp
        mov     eax, DWORD PTR _num$[ebp]
        imul    eax, DWORD PTR _num$[ebp]
        pop     ebp
        ret     0
int square(int) ENDP                                    ; square

_results$1 = -112                                 ; size = 16
$T2 = -96                                         ; size = 16
_tocmp$ = -80                                     ; size = 16
_chunk$3 = -64                                      ; size = 16
$T4 = -48                                         ; size = 16
$T5 = -32                                         ; size = 16
_mask$6 = -8                                            ; size = 4
_total$ = -4                                            ; size = 4
_data$ = 8                                          ; size = 4
_size$ = 12                                   ; size = 4
_ch$ = 16                                         ; size = 1
unsigned int count_chars_128(char const *,unsigned int,char) PROC                 ; count_chars_128
        push    ebx
        mov     ebx, esp
        sub     esp, 8
        and     esp, -16                      ; fffffff0H
        add     esp, 4
        push    ebp
        mov     ebp, DWORD PTR [ebx+4]
        mov     DWORD PTR [esp+4], ebp
        mov     ebp, esp
        sub     esp, 112                      ; 00000070H
        mov     DWORD PTR _total$[ebp], 0
        mov     eax, DWORD PTR _size$[ebx]
        xor     edx, edx
        mov     ecx, 16                             ; 00000010H
        div     ecx
        test    edx, edx
        je      SHORT $LN5@count_char
        push    17                                  ; 00000011H
        push    OFFSET $SG58787
        push    OFFSET $SG58788
        call    __wassert
        add     esp, 12                             ; 0000000cH
$LN5@count_char:
        movsx   eax, BYTE PTR _ch$[ebx]
        movd    xmm0, eax
        punpcklbw xmm0, xmm0
        punpcklwd xmm0, xmm0
        pshufd  xmm0, xmm0, 0
        movaps  XMMWORD PTR $T5[ebp], xmm0
        movaps  xmm0, XMMWORD PTR $T5[ebp]
        movaps  XMMWORD PTR _tocmp$[ebp], xmm0
$LN2@count_char:
        cmp     DWORD PTR _size$[ebx], 0
        je      SHORT $LN3@count_char
        mov     DWORD PTR _mask$6[ebp], 0
        mov     ecx, DWORD PTR _data$[ebx]
        movups  xmm0, XMMWORD PTR [ecx]
        movaps  XMMWORD PTR $T4[ebp], xmm0
        movaps  xmm0, XMMWORD PTR $T4[ebp]
        movaps  XMMWORD PTR _chunk$3[ebp], xmm0
        movaps  xmm0, XMMWORD PTR _chunk$3[ebp]
        pcmpeqb xmm0, XMMWORD PTR _tocmp$[ebp]
        movaps  XMMWORD PTR $T2[ebp], xmm0
        movaps  xmm0, XMMWORD PTR $T2[ebp]
        movaps  XMMWORD PTR _results$1[ebp], xmm0
        movaps  xmm0, XMMWORD PTR _results$1[ebp]
        pmovmskb edx, xmm0
        mov     DWORD PTR _mask$6[ebp], edx
        popcnt  eax, DWORD PTR _mask$6[ebp]
        add     eax, DWORD PTR _total$[ebp]
        mov     DWORD PTR _total$[ebp], eax
        mov     ecx, DWORD PTR _data$[ebx]
        add     ecx, 16                             ; 00000010H
        mov     DWORD PTR _data$[ebx], ecx
        mov     edx, DWORD PTR _size$[ebx]
        sub     edx, 16                             ; 00000010H
        mov     DWORD PTR _size$[ebx], edx
        jmp     SHORT $LN2@count_char
$LN3@count_char:
        mov     eax, DWORD PTR _total$[ebp]
        mov     esp, ebp
        pop     ebp
        mov     esp, ebx
        pop     ebx
        ret     0
unsigned int count_chars_128(char const *,unsigned int,char) ENDP                 ; count_chars_128
;;


;;
    Add more mnemonics to specific processor
    https://en.wikipedia.org/wiki/X86_instruction_listings
    https://en.wikipedia.org/wiki/AVX-512
    https://en.wikipedia.org/wiki/VEX_prefix
    https://www.felixcloutier.com/x86/pcmpistri
    https://synopse.info/fossil/vinfo/5447d35e1afd?diff=2
    http://synopse.info/fossil/info/5447d35e1afd
    https://blog.synopse.info/?post/2015/06/30/Faster-String-process-using-SSE-4.2-Text-Processing-Instructions-STTNI
;;



; not used. For development only
ScanSourceForBadChars:
    mov esi D$SrcEditor.SourceStart, edx D$SrcEditor.SourceEnd

    sub edx 100
    showme edx
ret

    While esi < edx
        lodsb

        If al < LF
           ; hexprint 1
        Else_If al > 127
            mov edi TrashString, ecx 100
            dec esi
            rep movsb
            showme TrashString
        End_If
    End_While
ret










Ssechr::;(char const*, char):
        push    ebp
        mov     ebp, esp
        push    esi
        push    ebx
        sub     esp, 256
        mov     eax, D$ebp+12
        mov     B$ebp-204, al
        pxor    xmm0, xmm0
        movaps  X$ebp-24, xmm0
        movsx   eax, B$ebp-204
        mov     B$ebp-65, al
        movsx   eax, B$ebp-65
        mov     D$ebp-208, eax
        movsx   esi, B$ebp-65
        mov     D$ebp-212, esi
        movsx   ecx, B$ebp-65
        mov     D$ebp-216, ecx
        movsx   ebx, B$ebp-65
        mov     D$ebp-220, ebx
        movsx   edx, B$ebp-65
        mov     D$ebp-224, edx
        movsx   eax, B$ebp-65
        mov     D$ebp-228, eax
        movsx   esi, B$ebp-65
        mov     D$ebp-232, esi
        movsx   ecx, B$ebp-65
        mov     D$ebp-236, ecx
        movsx   ebx, B$ebp-65
        mov     D$ebp-240, ebx
        movsx   edx, B$ebp-65
        mov     D$ebp-244, edx
        movsx   eax, B$ebp-65
        mov     D$ebp-248, eax
        movsx   esi, B$ebp-65
        mov     D$ebp-252, esi
        movsx   ebx, B$ebp-65
        movsx   ecx, B$ebp-65
        movsx   edx, B$ebp-65
        movsx   eax, B$ebp-65
        mov     B$ebp-66, al
        mov     B$ebp-67, dl
        mov     B$ebp-68, cl
        mov     B$ebp-69, bl
        movzx   eax, B$ebp-252
        mov     B$ebp-70, al
        movzx   eax, B$ebp-248
        mov     B$ebp-71, al
        movzx   eax, B$ebp-244
        mov     B$ebp-72, al
        movzx   eax, B$ebp-240
        mov     B$ebp-73, al
        movzx   eax, B$ebp-236
        mov     B$ebp-74, al
        movzx   eax, B$ebp-232
        mov     B$ebp-75, al
        movzx   eax, B$ebp-228
        mov     B$ebp-76, al
        movzx   eax, B$ebp-224
        mov     B$ebp-77, al
        movzx   eax, B$ebp-220
        mov     B$ebp-78, al
        movzx   eax, B$ebp-216
        mov     B$ebp-79, al
        movzx   eax, B$ebp-212
        mov     B$ebp-80, al
        movzx   eax, B$ebp-208
        mov     B$ebp-81, al
        movzx   edx, B$ebp-78
        movzx   eax, B$ebp-79
        sal     edx, 8
        or      edx, eax
        movzx   eax, B$ebp-80
        sal     edx, 8
        or      edx, eax
        movzx   eax, B$ebp-81
        sal     edx, 8
        mov     ebx, edx
        or      ebx, eax
        movzx   edx, B$ebp-74
        movzx   eax, B$ebp-75
        sal     edx, 8
        or      edx, eax
        movzx   eax, B$ebp-76
        sal     edx, 8
        or      edx, eax
        movzx   eax, B$ebp-77
        sal     edx, 8
        mov     ecx, edx
        or      ecx, eax
        movzx   edx, B$ebp-70
        movzx   eax, B$ebp-71
        sal     edx, 8
        or      edx, eax
        movzx   eax, B$ebp-72
        sal     edx, 8
        or      edx, eax
        movzx   eax, B$ebp-73
        sal     edx, 8
        mov     esi, edx
        or      esi, eax
        movzx   edx, B$ebp-66
        movzx   eax, B$ebp-67
        sal     edx, 8
        or      edx, eax
        movzx   eax, B$ebp-68
        sal     edx, 8
        or      edx, eax
        movzx   eax, B$ebp-69
        sal     edx, 8
        or      eax, edx
        movd    xmm1, esi
        movd    xmm2, eax
        punpckldq       xmm1, xmm2
        movd    xmm0, ebx
        movd    xmm3, ecx
        punpckldq       xmm0, xmm3
        punpcklqdq      xmm0, xmm1
        nop
        movaps  X$ebp-40, xmm0
@L15:
        mov     eax, D$ebp+8
        mov     D$ebp-188, eax
        mov     eax, D$ebp-188
        movdqu  xmm0, X$eax
        movaps  X$ebp-56, xmm0
        movdqa  xmm0, X$ebp-24
        movaps  X$ebp-168, xmm0
        movdqa  xmm0, X$ebp-56
        movaps  X$ebp-184, xmm0
        movdqa  xmm1, X$ebp-168
        movdqa  xmm0, X$ebp-184
        pcmpeqb xmm0, xmm1
        movaps  X$ebp-152, xmm0
        movdqa  xmm0, X$ebp-152
        pmovmskb        eax, xmm0
        nop
        mov     D$ebp-60, eax
        movdqa  xmm0, X$ebp-40
        movaps  X$ebp-120, xmm0
        movdqa  xmm0, X$ebp-56
        movaps  X$ebp-136, xmm0
        movdqa  xmm1, X$ebp-120
        movdqa  xmm0, X$ebp-136
        pcmpeqb xmm0, xmm1
        movaps  X$ebp-104, xmm0
        movdqa  xmm0, X$ebp-104
        pmovmskb        eax, xmm0
        nop
        mov     edx, eax
        mov     eax, D$ebp-60
        not     eax
        and     edx, eax
        mov     eax, D$ebp-60
        sub     eax, 1
        and     eax, edx
        mov     D$ebp-64, eax
        cmp     D$ebp-64, 0
        je      @L12
        xor     eax, eax
        rep bsf eax, D$ebp-64 ; tzcnt
        lea     edx, D$eax-1
        mov     eax, D$ebp+8
        add     eax, edx
        jmp     @L13
@L12:
        cmp     D$ebp-60, 0
        je      @L14
        mov     eax, 0
        jmp     @L13
@L14:
        add     D$ebp+8, 16
        jmp     @L15
@L13:
        add     esp, 256
        pop     ebx
        pop     esi
        pop     ebp
        ret
