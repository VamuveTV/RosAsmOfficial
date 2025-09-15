TITLE ChecksumData



____________________________________________________________________________________________
____________________________________________________________________________________________

;;

    Functions used:

    ClearQwordCheckSum  CheckSum64  CheckSum16
    SaveCheckSumTable   RestoreCheckSumTable    SetQwordCheckSum    GetFromQwordCheckSum
    NoDuplication       CompareSymbols
    
    NewBuildWin32Equates
    VerifyEquatesFileConformity     BadEquateLine   NoDuplicationOfEquates
    ShowDumplicatedEquates  NewSearchForWinEquate   NewGetEquates       ReadWin32Equate
    
    TestRepartition

    External functions:
    
    NewBuildWin32Equates    OpenEquFiles    CountEquates
    AppendFileNameToPath    IsFileFound   CleanEquateIncMemory
    SetAllIncludeFilesExtension     IsItEquatesEqu      ReadOtherEquFiles
    IsitHexadecimalStringinLine

    See Also:

        PrepareStructuresFiles
        EquatesCompletion
        ReadEquatesEqu


;;
____________________________________________________________________________________________



;;
  The Symbolic Names are encoded into a qWord CheckSum. Then, this qWord is encoded
  into one another Word CheckSum. Let's call them 'CheckSum64' and 'CheckSum16'.
  __________________
  A two Stages Table is declared to hold 010000h (for storing the distributions
  of the Records) plus 010000h Records (for storing the Linked Records in case
  of identical CheckSum16).
  
  The CheckSum16 is used as a Index to point to the Records of the first stage
  of the Table.
  
  _______________
  Each Record is: [CheckSum64, Pointer, LinkedPointer]

  * 'Pointer' points to a Name, in one of the Assembler internal Lists. It is
    nothing but the Pointer transmitted to the 'SetQwordCheckSum' Procedure,
    when called. We do not need to do do any Name String Copy, as it is already
    there, in the concerned List ('LabelList', 'MacroList', 'EquateList').
    
  * If the second half of the Records Table is empty, 'LinkedPointer' points to
    the top of this Second half Table. Otherwise, in case several 'CheckSum64'
    achieve into the same 'CheckSum16', 'LinkedPointer' points to the next same
    'CheckSum16' Record, in the second half of the Table... and so on...
    
  * The first half of the Table is filled 'randomaly-like' (depending on the
    CheckSum16 value. The second half of the Table is filled in order (Top-Down),
    each time a Record of the First Half Table is found to not be empty.
    
  _________
  Routines:
  
  * 'ClearQwordCheckSum' zeroes the Records Table and sets
    'PointerToCheckSumsLinkedRecords' to the Top of the second half Table.
  
  * 'SetQwordCheckSum' is called with a Parameter pointing to the first Char
    of a Name - in its family List - to be recorded. It also call for:
    
  * 'NoDuplication' to make sure of unique Symbolics Declarations.
  
  * 'GetFromQwordCheckSum' is called with a Parameter pointing to a Name to
     be checked. If found, the Procedure returns the Pointers that was used
     when calling 'SetQwordCheckSum', that are nothing but Pointers to the
     Lists ('MacroList', 'EquateList', 'LabelList'), that hold all infos the
     Assembler needs for doing its job. If not found, it returns zero to the
     caller.
     
  * 'TestRepartition', is just a Dev-test for viewing how all of this goes.
  
  ______________________________
  How the Records Table is used:
  
  When calling 'SetQwordCheckSum', the CheckSum64 is computed from the given
  Name. Then, the CheckSum16 is computed from the given CheckSum64.
  
  CheckSum16 is used as an Indice to the first half of the Records Table.
  For example, if CheckSum16 is 25, we point to the 25th Record, that is
  (CheckSumsRecords + (25*(8+4+4))).
  
  If this record is found empty, it is written: CheckSum64 / Pointer / Link
  
  As long as there is nothing in the second half of the Table, 'Link' points
  to the empty Record at (CheckSumsRecords + (010000h*16) ).
  
  If the first half Table is not found empty, the 'Link' Pointer is read,
  and we jump there,... and so on...
  
  The chances for having two different Symbols achieving into the same CheckSum64
  are, of course, of 1 on 01_0000_0000_0000_0000h, for the second Name, of 1 on
  01_0000_0000_0000_0000h, for the third name, and so on... So, in the very unlikely
  coming out cases when two different Names are computed into the same CheckSum64,
  the new record is linked downward, the same way the Duplications of the CheckSum16
  are Linked.
  
  The reverse case is also theorically possible: For example, you do _not_ implement,
  say, some 'GetPointer' Macro, and you use it in a Statement. It is theorically
  not impossible that some other _declared_ Macro achieves into the same CheckSum64
  as would your non existing 'GetPointer'. In such -very unlikely coming out cases-,
  the 'GetFromQwordCheckSum' would return a pointer, instead of zero. So, when a
  valid CheckSum64 is found, 'GetFromQwordCheckSum' also calls for 'CompareSymbols',
  to make it 100% secure.
;;
____________________________________________________________________________________________

; Total size is 0300004 (3.145.732) bytes
; CheckSum64 / Pointer / Link

;;

        .If D$CheckSumsRecords+ecx = 0
            On D$CheckSumsRecords+ecx+4 <> 0, jmp L1>
            mov D$CheckSumsRecords+ecx eax
            mov D$CheckSumsRecords+ecx+4 ebx
            move D$CheckSumsRecords+ecx+8 edx
CheckSum64
Symbolic Names
[SYMBOLIC_NAMES:
 SymData.dwLowCheckSum64: D$ 0 ; eax CheckSum64
 SymData.dwHighCheckSum64: D$ 0 ; ebx checksum64
 SymData.LinkedValue: D$ 0 ; edx stored value
 SymData.Pointer: D$ 0 ; edx stored value CheckSumsLinkedRecords The start of data structure ?
 ]

; This, in fact is just a array of structures. The representation can be like this:

[SYMBOLIC_NAMES:

 ; 1st array position. Pos = 0
 SymData.dwLowCheckSum64.Data0: D$ 0    ; 0 = 0*16+0
 SymData.dwHighCheckSum64.Data0: D$ 0   ; 4 = 0*16+4
 SymData.LinkedValue.Data0: D$ 0        ; 8 = 0*16+8
 SymData.Pointer.Data0: D$ 0            ; 12 = 0*16+12
 
 ; 2nd array position. Pos = 1
 SymData.dwLowCheckSum64.Data1: D$ 0    ; 16 = 1*16+0
 SymData.dwHighCheckSum64.Data1: D$ 0   ; 20 = 1*16+4
 SymData.LinkedValue.Data1: D$ 0        ; 24 = 1*16*8
 SymData.Pointer.Data1: D$ 0            ; 28 = 1*16+12
 
 ; 3rd array position. Pos = 2
 SymData.dwLowCheckSum64.Data2: D$ 0    ; 32 = 2*16+0
 SymData.dwHighCheckSum64.Data2: D$ 0   ; 36 = 2*16+4
 SymData.LinkedValue.Data2: D$ 0        ; 40 = 2*16+8
 SymData.Pointer.Data2: D$ 0            ; 44 = 2*16+12
 
...

; The size of the structure array is 16
 ]

Equates are:

[SymData.dwLowCheckSum64Dis 0
 SymData.dwHighCheckSum64Dis 4
 SymData.LinkedValueDis 8
 SymData.PointerDis 12]

[Size_Of_SymData 16]


So, the formula to compute the position of a member of a structure inside a given array, is:

NewPos = (Pos*Size_Of_SymData)+SymData.dwLowCheckSum64Dis

;;

[MAX_SYMNAME 030000]

; CheckSum64 / Pointer / Link

[CheckSumsRecords: ? ? ? ? #010000    CheckSumsLinkedRecords: ? ? ? ? #020000
 PointerToCheckSumsLinkedRecords: ?   CheckSumsEnd: ]

;;
[CheckSumsRecords: ? ? ? ? #010000
 CheckSumsLinkedRecords: ? ? ? ? #020000
 PointerToCheckSumsLinkedRecords: ?
 CheckSumsEnd: ]
;;

;;
    On Data Set to Equates Set. This is giving an error:
[CheckSumsRecords: ? ? ? ? #010000
 CheckSumsLinkedRecords: ? ? ? ? #020000
 PointerToCheckSumsLinkedRecords: ?
 CheckSumsEnd: ]

It is not calculating the correct size. Its is calculating this:

[CheckSums.RecordsDis 0
 CheckSums.LinedRecordsDis 262156
 CheckSums.PtrCheckSumLinkedRecordsDis 786456
 CheckSums.EndDis 786460]
[Size_Of_CheckSums 786460]

When it should be this:

[CheckSums.RecordsDis 0
 CheckSums.LinedRecordsDis 1048576 ; 65536 * 4 * 4 (Multiple by 4 again, because we have 4 ?)
 CheckSums.PtrCheckSumLinkedRecordsDis 3145728 ; (131072 * 4 * 4) + (65536 * 4 * 4)
 CheckSums.EndDis 3145732] (131072 * 4 * 4) + (65536 * 4 * 4) + 4
[Size_Of_CheckSums 3145732] 

;;

[CheckSums.RecordsDis 0
 CheckSums.LinedRecordsDis 262156
 CheckSums.PtrCheckSumLinkedRecordsDis 786456
 CheckSums.EndDis 786460]
[Size_Of_CheckSums 786460]


; Equates are:

[SymData.dwLowCheckSum64Dis 0
 SymData.dwHighCheckSum64Dis 4
 SymData.LinkedValueDis 8
 SymData.PointerDis 12]

[Size_Of_SymData 16]

Proc ClearQwordCheckSum:
    Uses ecx

    mov ecx CheckSumsEnd | sub ecx CheckSumsRecords
    call 'RosMem.FastZeroMem' CheckSumsRecords, ecx

    mov D$PointerToCheckSumsLinkedRecords CheckSumsLinkedRecords

EndP

[CheckSumImage: ?]

Proc SaveCheckSumTable:
    Arguments @Input, @pOutput
    Uses ecx, esi, edi, eax

    mov ecx PointerToCheckSumsLinkedRecords | sub ecx CheckSumsRecords
    call 'RosMem.VMemAlloc' D@pOutput, ecx
    ;mov edi eax
    call 'RosMem.FastMemcpy' eax, D@Input, ecx

EndP

Proc RestoreCheckSumTable:
    Uses ecx, edx, esi, edi, eax

    mov ecx PointerToCheckSumsLinkedRecords | sub ecx CheckSumsRecords | shr ecx 2
    mov esi D$CheckSumImage, edi CheckSumsRecords | rep movsd

    call 'RosMem.VMemFree' D$CheckSumImage | mov D$CheckSumImage 0

EndP
____________________________________________________________________________________________

;;
    CheckSum64
        This function creates a 64bit signature from a RosAsm string

    Arguments
        InputString(in) - Pointer to a valid RosAsm string
        LowPart(out) - Pointer to a variable (dword) that will hold the lo part of the 64bit checksum data
        HiPart(out) - Pointer to a variable (dword) that will hold the hi part of the 64bit checksum data

    Return Value:
        The functon will return in eax the size of the string
;;


; eax = low part of checksum
; ebx = hi part of checksum
; ecx = lenght of string
Proc CheckSum64New:
    Arguments @InputString, @pLowPart, @pHiPart
    Uses edx, esi, ecx, ebx

    mov esi D@InputString
    ; esi -> Name
    mov eax 0, ebx 0, ecx 0, edx 0

    While B$esi > ' ' ;LowSigns
        rol eax 1 | lodsb | mul eax | xor ebx edx | inc ecx
    End_While
    add ebx ecx

    ; If eax equals 0 at the end of the process and ebx is also 0, eax is set to 1 to avoid having a zero checksum.
    If_And eax = 0, ebx = 0
        mov eax 1
    End_If

    mov esi D@pLowPart | mov D$esi eax
    mov esi D@pHiPart | mov D$esi ebx
    mov eax ecx

  ; ebx:eax = CheckSum64 // ecx = Length

EndP

;;
    CheckSum16
        This function converts the low and hi part of a 64bit checksum to a 16bit value that can be used as a offset
        displacement for the 64bit record
    
    Arguments
        LowPart(in): Pointer to a dword representing the LowPart of a 64bit record
        HiPart(in): Pointer to a dword representing the HiPart of a 64bit record
    
    Return Values
        On exit, the function will return the 16bit value in eax
;;

Proc CheckSum16_New:
    Arguments @LowPart, @HiPart
    Uses edx

    ; ebx:eax = CheckSum64 (not modified here))
    mov eax D@LowPart | xor eax D@HiPart | mov edx eax
    rol edx 16 | xor ax dx
    and eax 0FFFF | shl eax 4
    ; eax = CheckSum16, to be used as a Displacement to the matching Record
    ; (To 'CheckSumsRecords' first half part, 16 Bytes per Record)

EndP


; eax = low part of checksum
; ebx = hi part of checksum
; ecx = lenght of string
Proc CheckSum64:
    Arguments @InputString
    Uses edx, esi

    mov esi D@InputString
    ; esi -> Name
    mov eax 0, ebx 0, ecx 0, edx 0

    While B$esi > ' ' ;LowSigns
        rol eax 1 | lodsb | mul eax | xor ebx edx | inc ecx
    End_While
    add ebx ecx

    ; If eax equals 0 at the end of the process and ebx is also 0, eax is set to 1 to avoid having a zero checksum.
    If_And eax = 0, ebx = 0
        mov eax 1
    End_If
  ; ebx:eax = CheckSum64 // ecx = Length
EndP

Proc CheckSum16:
    Uses edx

    ; ebx:eax = CheckSum64 (not modified here))
    mov ecx eax | xor ecx ebx | mov edx ecx
    rol edx 16 | xor cx dx
    and ecx 0FFFF | shl ecx 4
    ; ecx = CheckSum16, to be used as a Displacement to the matching Record
    ; (To 'CheckSumsRecords' first half part, 16 Bytes per Record)

EndP


____________________________________________________________________________________________

; see also NewBuildWin32Equates

Proc SetQwordCheckSum:
    Argument @Pointer, @pCheckSumRecords, @pNextCheckSumLinkedRecord
    Local @pLowPart, @pHiPart
    Uses esi, ecx, edx, ebx, edi, eax

    mov esi D@Pointer

    If_And B$esi >= '0', B$esi <= '9'
        error D$NumerAsSymbolPtr, D@Pointer
    End_If

    lea eax D@pLowPart
    lea ecx D@pHiPart
    call CheckSum64New esi, eax, ecx
    ; bypass string and rosasm token (equivalent to a null terminated byte, but ending with a valid rosasm char
    call NoDuplicationNew D@Pointer, D@pLowPart, D@pHiPart, D@pCheckSumRecords
    call CheckSum16_New D@pLowPart, D@pHiPart
    mov ecx D@pCheckSumRecords | add ecx eax

    call FillCheckSumRecord ecx, D@pLowPart, D@pHiPart, D@Pointer, D@pNextCheckSumLinkedRecord;PointerToCheckSumsLinkedRecords

EndP
____________________________________________________________________________________________

Proc GetFromQwordCheckSum:
    Argument @Pointer, @List, @ListSize, @pCheckSumRecords
    Local @Limit, @pLowPart, @pHiPart
    Uses esi, edi, ebx, ecx, edx

    mov eax D@List | add eax D@ListSize | mov D@Limit eax

    lea eax D@pLowPart
    lea ecx D@pHiPart
    call CheckSum64New D@Pointer, eax, ecx
    call CheckSum16_New D@pLowPart, D@pHiPart

;    lea esi D$CheckSumsRecords+eax
    mov esi D@pCheckSumRecords | add esi eax

    .Do
        mov eax D@pLowPart
        mov ebx D@pHiPart
        mov edx D$esi+SymData.LinkedValueDis
        .If_And D$esi+SymData.dwLowCheckSum64Dis = eax, D$esi+SymData.dwHighCheckSum64Dis = ebx, edx >= D@List, edx <= D@Limit
            call CompareSymbols D@Pointer, edx
            If ecx = &TRUE
                mov eax edx
                ExitP
            End_If
        .End_If
        ; If no List Pointer, this is the first empty Record in the Linked Record Table:
        mov eax D$esi+SymData.PointerDis | On eax = 0, ExitP
        mov esi eax
    .Loop_Until D$esi+SymData.LinkedValueDis <= 0

    xor eax eax

EndP
____________________________________________________________________________________________

Proc NoDuplicationNew:
    Argument @Pointer, @LowPart, @HiPart, @pCheckSumRecords
    Uses eax, ebx, ecx, esi

    call CheckSum16_New D@LowPart, D@HiPart
    mov esi D@pCheckSumRecords | add esi eax

    mov eax D@LowPart
    mov ebx D@HiPart
    While D$esi+SymData.dwHighCheckSum64Dis <> 0

        If_And D$esi+SymData.dwLowCheckSum64Dis = eax, D$esi+SymData.dwHighCheckSum64Dis = ebx
            call CompareSymbols D@Pointer, D$esi+SymData.LinkedValueDis
            On ecx = &TRUE, error D$SymbolDupPtr
        End_If
        mov esi D$esi+SymData.PointerDis | On esi = 0, ExitP
    End_While

EndP
____________________________________________________________________________________________

Proc CompareSymbols:
    Argument @Source, @Destination
    Uses eax, esi, edi

    mov esi D@Source, edi D@Destination

    Do
        lodsb | cmp al LowSigns | jb L5>
        inc edi
    Loop_Until al <> B$edi-1

    mov ecx &FALSE | ExitP

L5:
    If B$edi < LowSigns
        mov ecx &TRUE
    Else
        mov ecx &FALSE
    End_If

EndP

____________________________________________________________________________________________

____________________________________________________________________________________________
;;
  Reuse of the CkeckSum64 Method for computing the Win32 Equates:
  
  The CheckSum64 Method is so fast, that it is now useless to save the computed
  Tables, 'Equates.nam' and 'Equates.num', like we did, before V.2.015c.
  
  So, each time RosAsm is started, it now loads the 'Equates.equ' File, and reuse
  the CheckSum64 Tables, to rebuild the search Table.
  
  The Records are used in different menner. Instead of "CheckSum64 / Pointer / Link",
  the 'CheckSumsRecords' for the Win32 Equates, are, "CheckSum64 / Value / Link",
  so that, - as the integrity is verified before usage of the Equates.equ File -,
  we can retrieve the Value immidiately from the CheckSum64 Table.
  
  Another difference is that the normal 'CheckSumsRecords' is Static, for the Symbols
  Jobs for the Assembler. We use it, as is, for building the Win32 Equates Table, but,
  once done, we copy this Table to a Dynamic Memory Chunk.
  
  'NewBuildWin32Equates':
  
      Build the Win32 Equates Table and saves it in 'NewWinEquatesMem'. This Routine
      includes two commented out calls to verify the conformity of the List:
    
      'VerifyEquatesFileConformity' and 'NoDuplicationOfEquates'
    
  'NewSearchForWinEquate' and 'NewGetEquates' are for retrieving the Value from
  an &EQUATE_NAME, from the Assembler ('ReplaceWin32Equates') and/or from 'RightClick'
  
  At Start-Up, you can see the Win32 Equates Table with
  [Tools] / [RosAsm Devs Tests] / [Show Symbols Repartition]
  
  Depending on the Processor, the speed improvement is between 1.5 and 5 %, compared
  to the previous Method, on an Auto-Compilation of RosAsm. For the Table built, it
  is many times faster (now, one second, on my old 95 Box with a generic Pentium, and
  the Click time on my Celeron 1.3).
;;
____________________________________________________________________________________________
____________________________________________________________________________________________


;[NewWinEquatesMem: ?
[dWordsLenOfEquatesList: ?]

; general Usage Equate Memory structure

[EQU_MEMORY:
 EQU_MEMORY.IncFileMem: EquateIncMemory: D$ 0
 EQU_MEMORY.IncMemSize: EquatesIncFileSize: D$ 0
 EQU_MEMORY.NewEquMem: NewWinEquatesMem: D$ 0
 EQU_MEMORY.IncludeFlag: D$ 0]

; constants used on the EQU_MEMORY structure
[EQU_MEMORY.IncFileMemDis 0
 EQU_MEMORY.IncMemSizeDis 4
 EQU_MEMORY.NewEquMemDis 8
 EQU_MEMORY.IncludeFlagDis 12]

[Size_of_EQU_MEMORY 16]

; Called from 'Main', each time RosAsm is started:

Proc NewBuildWin32Equates: ; 'CheckSumsRecords' call OpenEquFiles SetQwordCheckSum
    Local @EquatesCnt, @EquateSize, @pLowPart, @pHiPart, @EquMemSize

    call AppendFileNameToPath CfgData.EquatesName, IncludeFileName, EquatesEquFileName
    call OpenEquatesFiles 0, IncludeFileName, EquateIncMemory
    On eax = &FALSE, ExitP

    mov D$EQU_MEMORY.IncludeFlag &TRUE
    mov D$EquatesIncFileSize eax

    ;call VerifyEquatesFileConformity

    call CountEquates D$EquateIncMemory, D$EquatesIncFileSize ; >>> 'NumberOfEquates'
    mov D@EquatesCnt eax

    mov esi D$EquateIncMemory
    mov D$PointerToCheckSumsLinkedRecords CheckSumsLinkedRecords

    .Do
        mov ebx esi | While B$ebx > ' ' | inc ebx | End_While | mov B$ebx 0

        lea eax D@pLowPart
        lea ecx D@pHiPart
        call CheckSum64New esi, eax, ecx
        add esi eax | inc esi ; bypass string and rosasm token (equivalent to a null terminated byte, but ending with a valid rosasm char
        call CheckSum16_New D@pLowPart, D@pHiPart
        mov ecx CheckSumsRecords | add ecx eax

        lea edx D@EquateSize
        call RosdwToHexString esi, CR, edx
        add esi D@EquateSize | add esi 2 ; bypass CRLF

        call FillCheckSumRecord ecx, D@pLowPart, D@pHiPart, eax, PointerToCheckSumsLinkedRecords
        dec D@EquatesCnt
    .Loop_Until D@EquatesCnt = 0

    ; Now, store the Win32 Equates CheckSums Table into Memory:

    mov ecx D$PointerToCheckSumsLinkedRecords | add ecx Size_Of_SymData | sub ecx CheckSumsRecords
    mov D@EquMemSize ecx

    call 'RosMem.VMemAlloc' NewWinEquatesMem, ecx

    mov esi CheckSumsRecords, edi D$NewWinEquatesMem | shr ecx 2
    mov D$dWordsLenOfEquatesList ecx
    call 'RosMem.FastMemcpy' edi, esi, D@EquMemSize | add edi D@EquMemSize
;;
  Adjust all of the Linked Records Pointer (above, they are pointing for a Base
  of 'CheckSumsRecords'. Now, the Base must be inside 'NewWinEquatesMem'
;;
  ; Adjustement Value:
    mov eax CheckSumsRecords | sub eax D$NewWinEquatesMem

    mov ebx CheckSumsRecords | sub ebx eax
  ; edi still points to the End of the fresh copied 'NewWinEquatesMem':
    While ebx < edi
        On D$ebx+SymData.PointerDis <> 0, sub D$ebx+SymData.PointerDis eax
        add ebx Size_Of_SymData
    End_While

    ;call ClearQwordCheckSum
EndP
____________________________________________________________________________________________

;;
    FillCheckSumRecord
        This function fills a SymData structure used to build the CheckSumsRecords of RosAsm
        The CheckSumsRecords is a array of SymData structures
;;

Proc FillCheckSumRecord:
    Arguments @pCheckSumStruct, @LowPart, @HiPart, @LinkedValue, @pNextCheckSumLinkedRecord
    Uses esi, ecx

    mov esi D@pCheckSumStruct

    .If_Or D$esi+SymData.dwLowCheckSum64Dis <> 0, D$esi+SymData.dwHighCheckSum64Dis <> 0
        If D$esi+SymData.PointerDis <> 0
            mov esi D$esi+SymData.PointerDis
            While D$esi+SymData.PointerDis <> 0
                ;call NoDuplicationOfEquates
                mov esi D$esi+SymData.PointerDis
            End_While
                ;call NoDuplicationOfEquates
        End_If
        mov ecx D@pNextCheckSumLinkedRecord | mov eax D$ecx
        add D$ecx Size_Of_SymData
        mov D$esi+SymData.PointerDis eax

        mov esi D$esi+SymData.PointerDis
    .End_If

    mov eax D@LowPart | mov D$esi+SymData.dwLowCheckSum64Dis eax
    mov eax D@HiPart | mov D$esi+SymData.dwHighCheckSum64Dis eax
    mov eax D@LinkedValue | mov D$esi+SymData.LinkedValueDis eax

EndP
____________________________________________________________________________________________

Proc RosdwToHexString:
    Arguments @InputString, @CharLimit, @pStringLenght
    Uses esi, ebx, ecx

    mov esi D@InputString
    mov ecx D@CharLimit
    mov ebx 0
    Do
        lodsb | sub al '0' | On al > 9, sub al 7
        shl ebx 4 | or bl al
    Loop_Until B$esi <= cl
    sub esi D@InputString | mov ecx D@pStringLenght | mov D$ecx esi
    mov eax ebx

EndP
____________________________________________________________________________________________

VerifyEquatesFileConformity:
     mov esi D$EquateIncMemory, edx esi | add edx D$EquatesIncFileSize

     .While esi < edx
L0:   ; Read one Symbol;
        If W$esi = '__'
            jmp BadEquateLine
        Else_If B$esi = '_'
            ; Good
        Else_If B$esi < '0'
            jmp BadEquateLine
        Else_If B$esi > 'Z'
            jmp BadEquateLine
        End_If
        inc esi | cmp B$esi ' ' | ja L0<

      ; No trailing '_':
        On B$esi-1 = '_', jmp BadEquateLine

      ; One Space, followed by one single '0':
        inc esi
        On B$esi <> '0', jmp BadEquateLine
        On B$esi+1 = '0', jmp BadEquateLine

      ; One Hexa Value:
        While B$esi > ' '
            If B$esi < '0'
                jmp BadEquateLine
            Else_If B$esi > 'F'
                jmp BadEquateLine
            End_If

            inc esi
        End_While

      ; CRLF
        On W$esi <> CRLF, jmp BadEquateLine

        add esi 2
    .End_While
ret


[BadEquateLineMessage: "Bad Equate line in Equates.equ: 

"
 BadEquateLineLine: '                                                        ' ]

BadEquateLine:
    While B$esi > CR
        inc esi | On esi = edx, jmp L0>
    End_While

    mov D$esi 0

    dec esi

    While B$esi > LF
        dec esi | On esi = D$EquateIncMemory, jmp L0>
    End_While

L0: mov edi BadEquateLineLine
    While B$esi <> 0 | movsb | End_While | mov B$edi 0

    showme BadEquateLineMessage
ret

____________________________________________________________________________________________

[DuplicatedEquate: 'Duplicated Equates', 0]

NoDuplicationOfEquates:
    If D$edi = eax
        On D$edi+4 = ebx, call ShowDuplicatedEquates
    End_If
ret

________________________________________________________________________________________________________________________

[CheckSumEax: ?   CheckSumEbx: ?]

ShowDuplicatedEquates:
    pushad
        mov D$CheckSumEax eax, D$CheckSumEbx ebx
        mov esi D$EquateIncMemory

L0:     mov ebx esi | While B$ebx > ' ' | inc ebx | End_While | mov B$ebx 0

        push esi
        call CheckSum64 esi | add esi ecx
        pop edx
        ;mov edx esi

        .If eax = D$CheckSumEax
            If ebx = D$CheckSumEbx
                mov edi TrashString
                While B$edx <> 0 | mov al B$edx, B$edi al | inc edx | inc edi | End_While
                mov D$edi ' == ' | add edi 4
                jmp L0>
            End_If
        .End_If
        While B$esi > CR | inc esi | End_While
        add esi 2 | jmp L0<

L0:     mov ebx esi | While B$ebx > ' ' | inc ebx | End_While | mov B$ebx 0

        push esi
        call CheckSum64 esi | add esi ecx
        pop edx
        ;mov edx esi

        .If eax = D$CheckSumEax
            If ebx = D$CheckSumEbx
                While B$edx <> 0 | mov al B$edx, B$edi al | inc edx | inc edi | End_While
                mov B$edi 0
                jmp L0>
            End_If
        .End_If
        While B$esi > CR | inc esi | End_While
        add esi 2 | jmp L0<

L0: showme TrashString
    popad
ret

____________________________________________________________________________________________

Proc NewSearchForWinEquate:
    Arguments @InputString, @pEquateValue, @pEquateStructArray
    Local @OldEquateValue, @EquateSize
    Structure @OutputString 2048, @OutputString.Data1Dis 0
    Uses esi, edi, ecx, edx

    mov esi D@InputString
    mov edi D@OutputString
    mov edx D@pEquateValue | mov D$edx 0

    lea eax D@OldEquateValue
    lea ecx D@EquateSize
    call NewGetEquates esi, edi, ecx, eax, D@pEquateStructArray;$NewWinEquatesMem
    If eax = &FALSE
        mov esi edi | error D$BadWinEquPtr ; error8
    End_If
    mov eax D@OldEquateValue | or D$edx eax
    add esi D@EquateSize

    .While B$esi <> 0
        .If B$esi = addSign
            On B$esi+1 <> '&', jmp L2>
            inc esi
        .Else_If B$esi <> '&'
            While B$esi = '_'
                inc esi
            End_While
            On B$esi <> '&', jmp L2>
        .End_If
        inc esi
        lea eax D@OldEquateValue
        lea ecx D@EquateSize
        call NewGetEquates esi, edi, ecx, eax, D@pEquateStructArray;$NewWinEquatesMem
        If eax = &FALSE
            mov esi edi | error D$BadWinEquPtr ; error8
        End_If
        mov eax D@OldEquateValue | or D$edx eax
        add esi D@EquateSize
    .End_While
L2:
    mov eax esi | sub eax D@InputString

EndP


________________________________________________________________________________________________________________________

;;
    ReadWin32Equate
        This function check if a given string corresponds to a existent win32 equate
        
        Parameters:
        
            InputString(in) - A null terminated string to be checked
            pOutput(out) - The buuffer to hold the equate name filtered (converted to uppercase)
            pEquateStrSize(out/opt) - A variable to hold the size of the outputed string. If you don´ need the size of the string, set this member to &NULL.
            pEquateValue(out) - Pointer to a variable that will holds the value of the equate found
            pEquateStructArray(in) - Pointer to an array of SymData structures that stores information about the equates
                                     loaded in memory. The structure is defined as:
                                     [SymData.dwLowCheckSum64Dis 0
                                      SymData.dwHighCheckSum64Dis 4
                                      SymData.LinkedValueDis 8
                                      SymData.PointerDis 12]
                                      
                                      [Size_Of_SymData 16]

                                    See: ClearQwordCheckSum EQU_MEMORY  NewBuildWin32Equates
                                        This memory was a dword pointer caacting as a global variable
                                        called NewWinEquatesMem

        Return Valuue:
            If the function suceeeds, it returns &TRUE and also store in the pEquateValue parameter the value of the equate
            If the function fails, it returns &FALSE.

    Remarks: Called from the Assembler and from 'RightClick'
;;
________________________________________________________________________________________________________________________

Proc NewGetEquates:
    Arguments @InputString, @pOutput, @pEquateStrSize, @pEquateValue, @pEquateStructArray
    Uses esi, edi

    mov esi D@InputString
    mov edi D@pOutput
    While B$esi > ' '
        mov ax W$esi
        If_Or al = '+', al = '-', ax = '__', al = ',', al = ';', ax = '_&', al = '&', al = ']', al = ')'
            jmp L1>
        Else
            On al >= 'a', sub al 32
            mov B$edi al | inc esi | inc edi
        End_If
    End_While

L1:
    mov B$edi 0
    mov eax edi | sub eax D@pOutput
    mov edi D@pEquateStrSize
    If edi <> 0
        mov D$edi eax
    End_If

    ; Simplified 'GetFromQwordCheckSum':
    call ReadWin32Equate D@pOutput, D@pEquateValue, D@pEquateStructArray;D$NewWinEquatesMem

EndP
________________________________________________________________________________________________________________________

;;
    ReadWin32Equate
        This function check if a given string corresponds to a existent win32 equate
        
        Parameters:
        
            pInput(in) - A null terminated string to be checked
            pEquateValue(out) - Pointer to a variable that will holds the value of the equate found

        Return Valuue:
            If the fucntion suceeeds, it returns &TRUE and also store in the pEquateValue parameter the value of the equate
            If the function fails, it returns &FALSE.

;;
________________________________________________________________________________________________________________________
; CheckSum64New  CheckSum16New
Proc ReadWin32Equate:
    Arguments @pInputString, @pEquateValue, @pEquateStructArray
    Local @pLowPart, @pHiPart
    Uses esi, edi, ecx

    lea eax D@pLowPart | mov D$eax 0
    lea ecx D@pHiPart | mov D$ecx 0
    call CheckSum64New D@pInputString, eax, ecx
    call CheckSum16_New D@pLowPart, D@pHiPart

;    call CheckSum64 D@pInput
;    call CheckSum16

    mov esi D@pEquateStructArray | add esi eax
    mov edi D@pEquateValue | mov D$edi 0
    mov eax D@pLowPart
    mov ecx D@pHiPart

    Do
        If_And D$esi+SymData.dwLowCheckSum64Dis = eax, D$esi+SymData.dwHighCheckSum64Dis = ecx
            mov eax D$esi+SymData.LinkedValueDis
            mov D$edi eax | mov eax &TRUE | ExitP
        End_If
        mov esi D$esi+SymData.PointerDis
    Loop_Until esi = 0

    mov eax &FALSE

EndP

________________________________________________________________________________________________________________________


























































