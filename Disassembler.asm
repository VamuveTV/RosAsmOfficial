TITLE Disassembler

;;
  'StripSectionsZeroEnd', 'FlagApiProcedures'
  
  'DisDataTypeRouter', 'MarkSSEdata'
 
 'HLL_Strings_Table_notes'
 'FlagApiProcedures', 'SetApiProcedure', 'WriteDisCodeLabel', 
 'WriteOneDataLabel', 'WriteDisPointers'

 'SelectMainWindowProc'
 
 'ForcedFlagsProc' 'DisassembleProc' 'WriteForcedMapFiles'
 
 'ConditionalJumpsAnalyzes' 'IsConditionalShortJump' 'IsLoop'
 
 'DisImageBase' 'UnlikelyOut'
 
 'WriteOneDataChunk' >>> 'DisDataTypeRouter' 'FlagPointerToPointer'
  
 'Map'
 
 'PeDisassemble' 'ForceMenusExType' 'WriteDisRelative' 'EndWithDisByteRelative'
 'WritedWordPointers'
 'DisFail'
 'MarkEvocated' 'StoreDisSize' <<< for Size Markers
 'IsItCode' 'CheckAsciiData'
 'DisassembleForCodeRouting' 'TryToDisassembleEvocated' 'DisassembleAndWrite'
 'WriteDBandData' 'AlignRecognition' 'WriteOneDataChunk' >>> 'DisDataTypeRouter'
 'SearchMainWindowProc'
 'WriteDisRelative', 'FlagApiProcedures', 'StoreDisSize'
 'IsItCode'
 
  For Menus: EnableMenuItem
  
 'NamedIdSubstitution'  'WriteDisMenuIDs'
 
 'ST0ToAscii'
 
 'DisOp1'
____________________________________________________________________________________________
 
 For volunteers: 'OpenDev' / 'HLLAnalyzes' / ...

 Strategy:
 
   Once loaded, the target PE is re-mapped from File Alignement (usually 0200) to Memory
   alignement (usually 01000). The Name of this Target Table is yet 'UserPeStart'

   Then Tables are created, with the same length as the mapped PE. They are 'Flag Images'
   of the Target:
   
 * The 'SectionsMap' Table is for storing Sections Flags.
 * The 'RoutingMap' Table is for storing the routing Flags.
 * The 'SizesMap' Table is for the Sizes of evocated Data.
 
   These Table are duplicated , for the Negative Strategy, in 'InitDisTablesCopies'
   and friends.
 
 ________________ Positive Strategy ____________________
 (This is to say, searching, first, for all very highly probable Code and Data).
  
 * Mark 'Main'.
 
 * Search the EVOCATED Procedure (PUSH_EBP)
 
 * 'DisassembleForCodeRouting' for main and identified procedures
 
 * Search for Data Strings, Unicode Strings, PointersFlows, ...
 
 * (Sure Code marked CODEFLAG // Data Strings, Pointers and Sizes Marked >>> DATAFLAG)
 
 
 ________________ Negative Strategy ____________________
 (This is to say, everything left unflaged, that could be considerd Code will
 much likely kill something already identified valid, either as Code or as Data
 if it would not be interpreted as Data).

 * 'TryToDisassembleEvocated' >>> ItsItCode >>> Yes (it looks like valid Codes
   >>>> 'DisassemblingAttempt' >>> No Code broken // No Data in Disassembly 
   >>> Valid Code >>> Run 'DisassembleForCodeRouting' on all Evocated Location
   not yet Flaged as a Section.
 
 * All remaining zeroed Sections Flags to Data.
____________________________________________________________________________________________
____________________________________________________________________________________________
;;

[FirstDisVirtualData: ?]

; re-mapped target File:

;;
  All of these Tables are the same size as the PE to be disassembled.
  
  'SectionsMap' is simply for flaging the various sections. The Flags are the
  ones found at 'CODEFLAG'
  
  'RoutingMap' is mainly for flaging the Code Flow, as found by r=the Recognitions
  and by the various Disassembling passes. The Flags are the ones found at 'INSTRUCTION'.
  In this List of Equates, 'EVOCATED' is not only for Code, but is used as well for
  Data.
  
  'SizesMap' is for flaging the Memory accesses. The purpose is for pointing Data
  out. The Flags are the one at 'BYTE'
  
  'StringsMap' is a Table of dWords, where each dWord is a mirror of a Byte, in
  the PE, and where each dWord may be a Pointer to a Symbol String, located
  anywhere else.
  
  A Macro 'ToStringsMapFrom' is provided to help switching from any other Map, to
  the Strings Table. This Macro is used each time a Label is being written, so
  that the Symbolic Name could be given, in the outputed Source, with the usual
  synthetic Label.
;;

[SectionsMap: ?    EndOfSectionsMap: ?
 RoutingMap: ?     EndOfRoutingMap: ?
 SizesMap: ?       EndOfSizesMap: ?
 StringsMap: ?     EndOfStringsMap: ?]

;;
  Macro for switching from any Map to StringsMap:
  
  ToStringsMapFrom Map reg ; example:
  
  ToStringsMapFrom SectionsMap, ebx
;;

[ToStringsMapFrom | sub #2 D$#1 | shl #2 2 | add #2 D$StringsMap]

;;
  ToStringsMapFrom is evocated from: 'MarkEntryPoint', 'WriteOneDataLabel',
  'WriteDisPointers', 'SetWINDCLASSData', 'SetWINDCLASSEXData', 'SetApiProcedure',
  'WriteDisCodeLabel', 'SetProcStrings'
;;

; ('EndOf...' points the Byte *after* // All the Length are 'D$UserPeLen')

; Sections Flags:
[CODEFLAG 1, DATAFLAG 2, VIRTUALFLAG 4, IMPORTFLAG 8, RESOURCESFLAG 010
 EXPORTFLAG 040,  KILLFLAG 080, TEMPOFLAG 0FF]

[TWOTEMPOFLAGS 0FFFF TWODATAFLAGS 0202
 FOURCODEFLAGS 01010101    FOURDATAFLAGS 02020202    FOURTEMPOFLAGS 0FFFF_FFFF
 FOUR_RESOURCESFLAG 010101010]
[FOUR_VIRTUALFLAGS 04040404]

; 02 0A 01
; Routing Flags:  ; 01A (0A=EVOCATED+LABEL) 012 01F 010 09F 04A
[INSTRUCTION         1  ; > Start of an Instruction.
 EVOCATED        00_10  ; > little weight marker for any supposed evocation.
 NODE           00_100  ; > Directely CALLed or JMPed Location (+INSTRUCTION+LABEL)
 LABEL         00_1000  ; > Labelled Data Location.
 CHUNKEND      00_1000  ; > Location after a RET or a JMP (should be LABEL+NODE)
 ACCESSED    00_1_0000  ; > Marks a chunk of Instructions by direct call or jump.
 EXPORTNODE 00_10_0000  ; > Used for direct write of Exported Function Labels Names.
 INDIRECT  00_100_0000  ; > Data Reference to Code. No effect if not Instruction aligned.
 PUSH_EBP 00_1000_0000] ; > Futur NODE (typical CallBack entry-Point).

; 04A >  00_100_1010 EVOCATED LABEL INDIRECT
; 01F
; 016 >>> 10110
; 17    >>>   001_0001  ; Instruction / Accessed  //  0A EVOCATED+LABEL 012

; Sizes Flags: ; 014 045
[BYTE               1
 WORD           00_10
 DWORD         00_100
 FP4          00_1000
 FP8        00_1_0000
 FP10      00_10_0000
 POINTER  00_100_0000
 STRINGS 00_1000_0000]

[LeaInstruction: &FALSE]

Proc BuildCommentedCodeReference:
    Arguments @DataPointer
    Local @DataPos
    Uses edx, esi, ebx, eax

    mov ebx D@DataPointer

    ; Get the actual position of the data label.
    mov eax ebx
    sub eax D$RoutingMap
    mov D@DataPos eax

    Zcopy {W$ CRLF, B$ "; Referenced Routing Flags: Hex = ", 0}
    movzx eax B$ebx

    push eax
        call Writeeax
    pop eax

L1:     cmp al CHUNKEND | jnz L1>
            zCopy {' CHUNKEND +', 0} | jmp L2>>
L1:
        test eax INSTRUCTION | jz L1>
            zCopy {' INSTRUCTION +', 0}
L1:     test eax EVOCATED | jz L1>
            zCopy {' EVOCATED +', 0}
L1:     test eax NODE | jz L1>
            zCopy {' NODE +', 0}
L1:     test eax LABEL | jz L1>
            zCopy {' LABEL +', 0}
;L1:    test eax CHUNKEND | jz L1>
    ;       zCopy {' CHUNKEND +', 0}
L1:     test eax ACCESSED | jz L1>
            zCopy {' ACCESSED +', 0}
L1:     test eax EXPORTNODE | jz L1>
            zCopy {' EXPORTNODE +', 0}
L1:     test eax INDIRECT | jz L1>
            zCopy {' INDIRECT +', 0}
L1:     test eax PUSH_EBP | jz L1>
            zCopy {' PUSH_EBP +', 0}
L1:

L2:

    If W$edi-2 = ' +'
        sub edi 2
    End_If

    mov W$edi CRLF | add edi 2
EndP


Proc BuildCommentedDataReference:
    Arguments @DataPointer
    Local @DataPos
    Uses edx, esi, ebx, eax

        mov ebx D@DataPointer

      ; Get the actual position of the data label:
        mov eax ebx
        sub eax D$RoutingMap
        mov D@DataPos eax

        Zcopy {W$ CRLF, B$ "; Referenced Size Flag for next data: Hex = ", 0}
        movzx eax B$ebx

        push eax
            call WriteEax
        pop eax

        test eax STRINGS | jz L1>
            zCopy {' STRINGS +', 0}
L1:     test eax POINTER | jz L1>
            zCopy {' POINTER +', 0}
L1:     test eax FP10 | jz L1>
            zCopy {' FP10 +', 0}
L1:     test eax FP8 | jz L1>
            zCopy {' FP8 +', 0}
L1:     test eax FP4 | jz L1>
            zCopy {' FP4 +', 0}
L1:     test eax DWORD | jz L1>
            zCopy {' DWORD +', 0}
L1:     test eax WORD | jz L1>
            zCopy {' WORD +', 0}
L1:     test eax BYTE | jz L1>
            zCopy {' BYTE +', 0}
L1:

        If W$edi-2 = ' +'
            sub edi 2
        End_If

        mov W$edi CRLF | add edi 2
EndP

____________________________________________________________________________________________
____________________________________________________________________________________________

; For Disassembler developpements: Shows the Hexa of the various Dis Tables:

Proc ShowMaping:
    Argument @Map, @MapEnd, @Close

        ;mov D$DisViewPos 0

        mov esi D@Map, ecx D@MapEnd | sub ecx D@Map | shl ecx 6
        call 'RosMem.VMemAlloc' TempoMemPointer, ecx

S0:     mov edi D$TempoMemPointer, esi D@Map, ecx D@MapEnd
        sub ecx esi | dec ecx

        mov eax esi | sub eax D@Map | add eax D$DisImageBase
        call WriteEax | mov D$edi '    ' | add edi 4

L0:     lodsb | shr al 4 | add al '0' | On al > '9', add al 7 | stosb
        dec esi | lodsb | and al 0F | add al '0' | On al > '9', add al 7 | stosb
        mov al ' ' | stosb

        test ecx 00111 | jnz L1>
            mov al ' ' | stosb

        test ecx 001111 | jnz L1>
            sub esi 16
            push ecx
                mov ecx 16
T0:             lodsb | On al < ' ', mov al '.' | stosb | loop T0<
            pop ecx
            mov ax 0A0D | stosw
            mov eax esi | sub eax D@Map | add eax D$DisImageBase
            call WriteEax | mov D$edi '    ' | add edi 4
L1:     loop L0<
; Tag Dialog 1001
        call 'USER32.DialogBoxParamA' D$hInstance, 1001, &NULL, DisViewProc, &NULL

        .If D$ViewCommand = 11
            mov eax D$SectionsMap, D@Map eax
            mov eax D$EndOfSectionsMap, D@MapEnd eax
            jmp S0<<
        .Else_If D$ViewCommand = 12
            mov eax D$RoutingMap, D@Map eax
            mov eax D$EndOfRoutingMap, D@MapEnd eax
            jmp S0<<
        .Else_If D$ViewCommand = 13
            mov eax D$Sizesmap, D@Map eax
            mov eax D$EndOfSizesMap, D@MapEnd eax
            jmp S0<<
        .Else_If D$ViewCommand = 14
            mov eax D$UserPeStart, D@Map eax
            mov eax D$UserPeEnd, D@MapEnd eax
            jmp S0<<
        .Else_If D$ViewCommand = 15
;;
            ; No longer used
            If D$JumpsMap <> 0
                mov eax D$JumpsMap, D@Map eax
                mov eax D$EndOfJumpsMap, D@MapEnd eax
                jmp S0<<
            End_If
;;
        .End_If

        call 'RosMem.VMemFree' D$TempoMemPointer | mov D$TempoMemPointer 0

        mov B$SilentMap &TRUE
        If B@Close = &TRUE
;            jmp DisFail
            call DisFail
        End_If
EndP


[DisViewPos: ?    ViewCommand: ?]

Proc DisViewProc:
    Arguments @Adressee, @Message, @wParam, @lParam

    pushad

    .If D@Message = &WM_INITDIALOG
        mov D$EmptyDialogHandle eax
        call 'USER32.SetDlgItemTextA' D@Adressee, 100, D$TempoMemPointer
        If D$DisViewPos <> 0
            call 'User32.SendDlgItemMessageA' D@Adressee,100, &EM_LINESCROLL, 0, D$DisViewPos
        End_If

        call 'USER32.SetClassLongA' D@Adressee &GCL_HICON D$wc.hIcon
        mov eax &TRUE

    .Else_If D@Message = &WM_CLOSE
        mov D$DisViewPos 0, D$ViewCommand 0
        call 'User32.DestroyWindow' D@Adressee

    .Else_If D@Message = &WM_COMMAND
        If D@wparam < 11
            ;
        Else_If D@wparam > 15
            ;
        Else
            move D$ViewCommand D@wParam
            call 'User32.SendDlgItemMessageA' D@Adressee, 100, &EM_GETFIRSTVISIBLELINE, 0, 0
            mov D$DisViewPos eax
            call 'User32.DestroyWindow' D@Adressee
        End_If

    .Else_If D@Message = &WM_CTLCOLOREDIT
        call 'USER32.SendMessageA' D@lParam, &EM_SETSEL, 0-1, 0
        call 'GDI32.SetBkColor' D@wParam D$CfgData.DialogsBackColor

    .Else
        popad | mov eax &FALSE | jmp L9>

    .End_If

    popad | mov eax &TRUE

L9: EndP
____________________________________________________________________________________________
____________________________________________________________________________________________
;;
 Initialisation of the Disassembly:
 
 We clear all of the Disassembler internal data, from 'FirstDisVirtualData'
 to 'LastDisVirtualData', and free all of the Data that could have been for
 a previously loaded PE.
 
 We intialize The Truth Ascii Table, for Ascii and Unicode Recognitions, and
 initialize the ProgreesBar, for the Disassembly time.
;;

DisInitialise:
  ; Clear all Disassembler job Virtual Data:
    mov edi FirstDisVirtualData, eax 0

    While edi < LastDisVirtualData | stosd | End_While

    Align_On 4 D$UserPeLen

    mov B$Disassembling &TRUE

    call CloseTree | call ReInitUndo | call ReInitHeaderFormat
    call 'RosMem.VMemFree' D$BookMarks | mov D$BookMarks 0
    call ClearBackTable D$BackTable | call ReleaseResourceMemory

    call BuildTruthAsciiTable

    call CreateProgressBar PROGRESS_BAR_WIDTH, PROGRESS_BAR_HEIGHT;, Sz_RosAsmPBWindowName
    call SetDisPBText D$hDisProgressText, Sz_DisasmStart
;;
  The steping of the Progress Bar is just a simple evaluation. The Range is set
  (in 'InitDisProgressBar') at 0 to 128. So that we have to shr 7 for having the
  step size. But, as the Disassembler is run at least 4 times (2 or more for Pass1 /
  1 for Pass2 / 1 for Pass3), we estimate the number of Passes at 8 (> shl 3).
  So 7-3 > 4.
;;
    mov eax D$UserPeLen | shr eax 4 | or eax 1
    mov D$DisBarStep eax | move D$NextDisBarPos D$UserPeStart

; Modified by Guga
CheckStubMsg:
    ; This is a preparing for the sniff recognition

    mov eax D$UserPeStart | sub eax DosHeader | add eax StubMsg

    mov ecx D$DOS_StubLenght
    .While ecx <> 0

        .If D$eax = 'RosA' ; New RosAsm stub

            L2:
            Do

                If D$eax = 'nt T' ; New RosAsm stub
                    mov D$CompiledBy 'ROSA' | jmp L1>
                Else_If D$eax = ' wiz' ; Old RosAsm Stub
                    mov D$CompiledBy 'ROSA' | jmp L1>
                End_If

                inc eax
                dec ecx
            Loop_Until ecx = 0
            jmp L1>
        .Else_If D$eax = 'spit' ; Old RosAsm Stub
            jmp L2<
        .End_If

        inc eax
        dec ecx
    .End_While

;;
New RosAsm stub

This values may change if you modify the dos stub msg. Check it at StubMsg

StubMsg: B$ "---------32 Bit Error Message ------------------
Sorry, this file must run under 32 Bit only.

RosAsm Assembler Development Team.
http://www.rosasm.org.$" 0    


Obsolete RosAsm stub

B$ 'Spindoz 32 spit PEfile made wiz RosAsm Assembler.$'

;;

L1: mov D$DisMainWindowProc 0

ret
____________________________________________________________________________________________

; 'PeDisassemble' is called by 'OpenRosAsmPe' if no Source found inside and if the
; user wants it.

[DisWarningMessage: ' ... with Un-modified File Name.           ', 0
 DisWarningTitle: 'Take care!!!...', 0]

[EndOfDisData: ?    FromUserPeStartToMap: ?]
____________________________________________________________________________________________

Proc MarkRosAsmPeSections:
   Local @TotalSections, @TmpSize
   Uses ecx, edi, esi, edx

    GetPeHeader SectionsHeaders | mov esi eax

    mov ecx D$DisNumberOfSections
    mov D@TotalSections ecx

    .Do

        mov edi D$esi+IMAGE_SECTION_HEADER.VirtualAddressDis | add edi D$SectionsMap ; IMAGE_SECTION_HEADER.VirtualAddressDis
        mov ecx D$esi+IMAGE_SECTION_HEADER.MiscVirtualSizeDis | Align_On 01000 ecx

        mov eax D$esi

        .If eax = '.ida'
            mov eax IMPORTFLAG;+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24)
        .Else_If eax = '.rsr'
            mov eax RESOURCESFLAG;+(RESOURCESFLAG shl 8)+(RESOURCESFLAG shl 16)+(RESOURCESFLAG shl 24)
        .Else_If eax = '.dat'
            ;mov eax DATAFLAG;+(DATAFLAG shl 8)+(DATAFLAG shl 16)+(DATAFLAG shl 24)
            mov ecx D$esi+IMAGE_SECTION_HEADER.MiscVirtualSizeDis, edx D$esi+IMAGE_SECTION_HEADER.SizeOfRawDataDis
            On edx < ecx, xchg ecx edx
            Align_On 32 ecx
            mov D@TmpSize ecx
            call 'RosMem.FastMemFill' edi, ecx, DATAFLAG;eax
            add edi D@TmpSize

            mov ecx D$esi+IMAGE_SECTION_HEADER.MiscVirtualSizeDis, edx D$esi+IMAGE_SECTION_HEADER.SizeOfRawDataDis
            On edx > ecx, xchg ecx edx
            Align_On 01000 ecx | sub ecx D@TmpSize
            mov eax VIRTUALFLAG;+(VIRTUALFLAG shl 8)+(VIRTUALFLAG shl 16)+(VIRTUALFLAG shl 24)
        .Else_If eax = '.tex'
            ; Not CODEFLAG. It would kill the 'TryToDisassembleEvocated' job:
            ;mov eax 0
            mov ecx D$esi+IMAGE_SECTION_HEADER.MiscVirtualSizeDis, edx D$esi+IMAGE_SECTION_HEADER.SizeOfRawDataDis
            On edx < ecx, xchg ecx edx
            add ecx 7 ; Need to review this. Why adding 7, rather then align to 4 byte boundary ?
            mov D@TmpSize ecx
            call 'RosMem.FastMemFill' edi, ecx, 0
            add edi D@TmpSize

            mov ecx D$esi+IMAGE_SECTION_HEADER.MiscVirtualSizeDis, edx D$esi+IMAGE_SECTION_HEADER.SizeOfRawDataDis
            On edx > ecx, xchg ecx edx
            Align_On 01000 ecx | sub ecx D@TmpSize
            mov eax KILLFLAG;+(KILLFLAG shl 8)+(KILLFLAG shl 16)+(KILLFLAG shl 24)
        .Else_If eax = '.eda'
            mov eax EXPORTFLAG;+(EXPORTFLAG shl 8)+(EXPORTFLAG shl 16)+(EXPORTFLAG shl 24)
        .Else
            mov eax KILLFLAG;+(KILLFLAG shl 8)+(KILLFLAG shl 16)+(KILLFLAG shl 24)
        .End_If

        call 'RosMem.FastMemFill' edi, ecx, eax
        add esi Size_Of_IMAGE_SECTION_HEADER
        dec D@TotalSections
    .Loop_Until D@TotalSections = 0

EndP

____________________________________________________________________________________________

[OriginalDisPe: B$ ? #&MAX_PATH] [UserDisPeName: B$ ? #&MAX_PATH]

Proc SaveDisPeName:
    Argument @Destination
    Uses esi, edi

    mov esi MainName, edi D@Destination

    While B$esi <> 0 | movsb | End_While

    mov eax D$SavingExtension | stosd | mov B$edi 0

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

;call ShowMaping D$SectionsMap, D$EndOfSectionsMap, 1
;call ShowMaping D$RoutingMap, D$EndOfRoutingMap, 1
;call ShowMaping D$ApiBuffer, D$EndOfApiBuffer, 1
;call ShowMaping D$UserPeStart, D$UserPeEnd, 1
;call ShowMaping D$SizesMap, D$EndOfSizesMap, 1

[MapingBase: 050A007] ;407967]

[Map | call MapCall]

MapCall: MapView

[MapView |  If D$MapingBase <> 0
                mov eax D$MapingBase | sub eax D$DisImageBase | shr eax 4
                mov D$DisViewPos eax
            Else
                mov D$DisViewPos 0
            End_If

call ShowMaping D$SectionsMap, D$EndOfSectionsMap, 1]

[CompiledBy: ?    LastDisassemblyRoutingPass: ?]

_____________________________________________________________________________________________________________

;;

Sever error in atioglxx

Code069EDD606: K2:
    and D$ebp-04 0
    call 
    test eax eax | je M3>  ; Code069EDD61B

[<2 Data069EDD613: B$ 08B, 010, 06A]
[<Data069EDD616: B$ 01, 08B, 0C8, 0FF, 012]

Code069EDD61B: M3:
    and D$Virtual06A15CD54 0
    or D$ebp-04 0-01
    lea ecx D$ebp-0D
    call 
    call 
    ret
---

or in gdi32.dll
EnumObjects:: Code04D506FF0: E8:
; ext-ms-win-gdi-dc-l1-2-1.EnumObjects:
    jmp 'ext-ms-win-gdi-dc-l1-2-1.EnumObjects'
    
Code04D506FF6: F4:
    push ecx
    push edx
    push eax
    push 04D50C24C
    call 
    pop edx
    pop ecx
    jmp eax

;;

; Create a Jmp Table Map to avoid erros in string or data recvongition
[JmpTableMap: D$ 0]
[EndOfJmpTableMap: D$ 0]

; JmpMap Flags are:
[JMP_CALL_FROM                   1
 JMP_CALL_EVOCATED           00_10
 JMP_CALL_CODE_DATAFROM     00_100]

;;
[JMP_CALL_FROM                      1   ; > The code variable containing the call or jmp data pointer to the table. Ex: jmp off_40796E[edx*4].
                                        ; > The total size of this opcode is 7 bytes. The flag will be used in the 1st byte on a similar
                                        ; > way as the INSTRUCTION flag in the RoutingMap variable
 JMP_CALL_EVOCATED              00_10   ; > A flag that shows that the code (jmp or call) iss related to a table jmp. All 7 bytes of a jmp or call are flagged with this value
 JMP_CALL_CODE_DATAFROM         00_100  ; > This flag is seettled only in the Data section that was pointed to by the jmp Table Offset at jmp off_40796E[edx*4]
                                        ; > Ex: jmp off_40796E[edx*4]
                                        ; > off_40796E      dd offset loc_40798E ; <--- The flag will be settled here at the data address and not the code that is is pointed to
                                        ; >                 dd offset loc_4079BB ; < same as above. Also, since data is 4 bytes longs, the flag will be used 4 times, plus JMP_CALL_FROM at the very 1sft byte
                                        ; >                                      ; < So, in fact, the Dword at this address will contains. (JMP_CALL_FROM+JMP_CALL_DATAFROM) JMP_CALL_DATAFROM JMP_CALL_DATAFROM JMP_CALL_DATAFROM
                                        ; And it´ pointer will always be onto a location in the code section
 LABEL         00_1000  ; > Labelled Data Location.
 CHUNKEND      00_1000  ; > Location after a RET or a JMP (should be LABEL+NODE)
 ACCESSED    00_1_0000  ; > Marks a chunk of Instructions by direct call or jump.
 EXPORTNODE 00_10_0000  ; > Used for direct write of Exported Function Labels Names.
 INDIRECT  00_100_0000  ; > Data Reference to Code. No effect if not Instruction aligned.
 PUSH_EBP 00_1000_0000] ; > Futur NODE (typical CallBack entry-Point).
;;
_____________________________________________________________________________________________________________

; 'MSVBVM' 'OpenRosAsmPe', 'DisassembleProc'

PeDisassemble::
    mov B$LastDisassemblyRoutingPass &FALSE

    call SaveDisPeName OriginalDisPe
    ___________________________
  ; Initialise the Disassembly:
;;
  When loading a PE without Source, the 'OpenRosAsmPE' Routine jumps here.
  'UserPeStart' point to the Start of the PE load into Memory, and 'UserPeLen'
  holds the length of the PE. All of this is the PE as found on Disk.
;;
  ; For 'DisFail' short exit:
    ;mov eax esp, D$OldStackPointer eax
;    Ros_SaveStack
    mov D$CompiledBy 0

    call DisInitialise
    call FixMzParagraphsNumber D$hwnd, D$UserPeStart, D$UserPeLen, DisPeTagPointer
    On eax = &FALSE, ret
    mov D$DisPeOrigine eax
    call SetUserDosHeaderSize D$UserPeStart, eax, UserDosHeaderSize

  ; 'ReadResourcesRecord' seems to fail at pointing out GoAsm Resources.
  ; Not sure: To be verified.

    call LoadDisResources D$DisPeOrigine

    call StartNewDisFile
    call ReAlignPE UserPeStart, UserPeEnd | mov D$UserPeLen eax
    call AllocateDisTables

    ; 'OutputFormat'
    ; Hexprint D$SavingExtension | jmp DisFail
    ____________________________________________________________
;;
  The PE in Memory is now ready for analyzes.
;;
    ; We don't need .reloc and .debug:
    call KillPeHeader D$SectionsMap, D$FirstSection
    call KillSection RelocSectionTable
    call KillSection DebugDir
;map

    call KillBound_Import_Directory ; for safety, kill bound imports

  ; Check the secure Sections:
    call CheckImport | call CheckExport
;map

    call CheckDelayImport ; Need to check this in the updated test "RosAsm2055c3_GDIDebug2d - Copy4h - Copy" (or the latest GDIDebug test)


    call CheckResources
;map
    call CheckVirtualData | call CheckExtendedVirtual

    ; Image Load Config must be the last data directory to be killed, because the inner structres do finds code and data that maybe previously found
    call Kill_Load_Config_Directory

    call SmallBlanksToSameFlag
;map
    call KillSectionsExtensions
;map
    _____________________________________________________________

  ; If called from 'PeAnalyze' or from 'ReRunDisassembler':
    If B$WithForcedMapFile = &TRUE
        call ReadForcedRecordsFile
        On D$ForcedRecordsTable <> 0, call ForceRecordsToMaps
    Else
        call DeleteForcedFile
        call 'RosMem.VMemFree' D$ForcedRecordsTable | mov D$ForcedRecordsTable 0
    End_If

  ; Sniff Recognition should come here...
    If D$CompiledBy = 'ROSA'
        call MarkRosAsmPeSections
;map
    Else_If D$CompiledBy = 'MSVB'
        call MarkVbPe
    Else
      ; ...
    End_If
;map
    ;
    ____________________________________________________________
;;
    Guga D.I.S. Identification Plan:
  
    call GetDisPath | call LoadOneDisFile {'Pe', 0}, '.dis'
    
    ; LoadPeDisFile
    
    .If B$DisFileOk = &TRUE
        call 'RosMem.VMemAlloc' PeDisMatches 01000 | move D$PeDisMatchesPointer D$PeDisMatches
  
        call ParsePeDis
        call GetBiggerPeDisID
        
        VirtualFree D$PeDisMatches
        jmp DisFail
    .End_If
;;
    ____________________________________________________________
  ; Here we go for Code vs Data Recognitions:
    ______________________________________
  ; Positive Recognition for Data and Code:

  ; 'MarkEvocated' _MUST_ be kept _first_ Recognition.
    call MarkEvocated | call ConditionalJumpsAnalyzes
;map
    call MarkEntryPoint
    call MarkProcedures
    call MarkJumpsTables JmpTableMap, EndOfJmpTableMap
;map
    call MarkPointersFlows | call MarkAlternatedPointersFlows
;map
    call DisassembleForCodeRouting
;map
    call MarkVeryRepetitiveDataBytes D$UserPeStart, D$UserPeEnd, D$FirstSection, D$SectionsMap; (12 identical Bytes >>> Data)
;Map
    call MarkEvocatedSizes D$SizesMap, D$EndOfSizesMap, D$FirstSection, D$UserPeStart, D$SectionsMap
;map
    call MarkRepetitiveDataBytes D$UserPeStart, D$UserPeEnd, D$FirstSection, D$SectionsMap; (8 identical Bytes >>> Data)
;;;map
; Probably obsolete. Anyway, should not be at thins place:
    ;call ExtendStrings | call FillStringsSizes
;Map
    call UnEvocatedProcedures D$UserPeStart, D$UserPeEnd, D$FirstSection, D$SectionsMap, D$RoutingMap

    call DisassembleForCodeRouting

    mov B$Forced &TRUE
    ; This is utterly important to identify strings. Do not remove this routine here !!
    call AsciiRecognition 25, D$Forced | call UnicodeRecognition 25
    mov B$Forced &FALSE
;Map
    call SmallBlanksToSameFlag
;Map
    mov B$LastDisassemblyRoutingPass &TRUE
    call DisassembleForCodeRouting
    mov B$LastDisassemblyRoutingPass &FALSE

    call FlagTrueDataSection
;map
    call MarkIsolatedPointers
;map
    call SmallBlanksToSameFlag
;map
    call FlagsCleaner
;map
    ;call FlagTrueDataSection ; Better 4 lines above.
;map

    _________________________________________________________________
    ; Try&See recognitions of left Code // Negative Recognition of Data:
    call SetDisPBText D$hDisProgressText, PointersAnalyzes
;
    call CodeFromPointers

    If B$AttemptSuccess = &TRUE
        call DisassembleForCodeRouting
        call SmallBlanksToSameFlag
    End_If

    call SetDisPBText D$hDisProgressText, NegativeAnalyze

    call GetBiggerSectionsBlank | mov ecx D$BiggerZeroedSectionsChunk
;map
    ; An easier way to maintain Ascii/Unicode Recognition routine
    .Do
        call TuneCoding ecx
        call TunneStrings ecx
        shr ecx 1 | mov eax ecx | shr eax 1 | add ecx eax
    .Loop_Until ecx = 0

;map
    call FlagsCleaner

    call DisassembleForCodeRouting

    call SmallBlanksToSameFlag
;Map
    call DisAlign
;Map
    ;call RemoveNonAccessedEvocatedData
;Map
  ; All Code pointed out >>> Not flaged Chunks to Data:
    call FillDataSection | call StripSectionsZeroEnd

    call MarkIsolatedPointers ; Second call really helpfull
;map
    mov B$LastDisassemblyRoutingPass &TRUE

    call SetDisPBText D$hDisProgressText, Sz_CodeRouting
    call DisassembleForCodeRouting
;Map
    call CheckPointersInData

    call SplitBigData
;map
    call FlagsCoherency

    call FlagsCleaner
;map

    ________________________________________________________
    ________________________________________________________

  ; Recognitions are over: The real Disassembly output begins here.
    ________________________________________________________

    ; We must release the previous allocated memory for a temporary source code in AllocateDisTables (we allocated only 1024 bytes for this task)
    ; and allocate enough memory to save the true source. Consider making a flexible memory allocation in order to we check if teh source have enough room
    ; to be built specially if the user chooses to outpuut hexadecimal values, the disassmebled flags or comments or the future DIS System or PDB signatures
    ; release small data storage.
    ; Also review the opcode(s) that are causing the CodeSource to decrease 8 bytes. We definitily don´t need this kind of stuff going back and forward all the time.
    sub D$SrcEditor.SourceStart 8 ; Must deallocate memory decreasing it by 8. Why ? because we increased it on AllocateDisTables
    ; Since we recomputed the size of the file to only a few bytes, we need to clan it and create a new one
    call 'RosMem.VMemFree' D$SrcEditor.SourceStart | mov D$SrcEditor.SourceStart 0
    ; calculate the real size of the PE to we build our output. For this we count only CODE, Data and VirtualData Flags
    mov esi D$SectionsMap
    xor ecx ecx
    .While esi < D$EndOfSectionsMap
        ..If B$esi = VIRTUALFLAG ; For virtual flags we don´t need to compute byte by byte, because when we
                                 ; have repetited virtual data, the label is VirtualData: D$ ? #0454....
                                 ; So we only need to identify if the virtual data contains a label, and add, let´s say
                                 ; 50 bytes to it build the label and data (This size seems to be enough for each Virtual Label Name)
            mov eax esi
            sub eax D$SectionsMap
            add eax D$RoutingMap
            Test_If B$eax LABEL+EVOCATED
                add ecx 50
            Test_End
        ..Else_If B$esi <= DATAFLAG
            inc ecx
        ..End_If
        inc esi
    .End_While
    ; And widely evaluated disassembly Source:
    shl ecx 4 | add ecx 10_000_000 ; 0989680 10 Mb of memory allocated
    call 'RosMem.VMemAlloc' SrcEditor.SourceStart, ecx

    ; Now we write the Source. We need the original File Name. Save it first:
    mov edi D$SrcEditor.SourceStart | call WriteOriginalFileNameInSource


    ; then, Default Macros, and Data:

    mov D$NextDisTITLE edi | add D$NextDisTITLE (TITLE_MAX/2) | mov W$DisTitle+12 '01'

    call SetDisPBText D$hDisProgressText, WritingData
;Map
    mov D$DisTitleCount 1

    .If B$WithMacros = &TRUE
        If D$SavingExtension <> '.SYS'
            ;call WriteMacros
            call WriteMacros edi, D$DisTitleCount
            mov edi eax
        End_If
    .End_If

    mov D$EndOfDisData edi

  ; ... and then Code:
;Map
    mov D$NextDisBarPos 0 | call DisassembleAndWrite  ; <<<<<<<<<<<<<<<<<<<<<<<<<<<<<
;call TestStringsTable
    pushad
        call WriteMapFiles ; <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
        call WriteForcedRecordsFileBase
    popad

    ________________________________
  ; Preparing for the Source Editor:
    call SetDisSourceVariables

  ; Searching for 'MainWindowProc' Location:
   ;On D$SavingExtension <> '.DLL', call SearchMainWindowProc

    If B$MenuInside = &TRUE
         ; called from 'MenuIdsSubstitutions', 'PrepareDisMenuIDs' Builds the
           ; Table of Menu Ids Declarations
            call MenuIdsSubstitutions
            On B$WM_COMMAND_Found = &TRUE, call ResetMenusIDs MenuList
        End_If
    End_If

    call NamedIdSubstitution

    call 'RosMem.VMemFree' D$TruthAsciiTable | mov D$TruthAsciiTable 0
    call 'RosMem.VMemFree' D$ApiBuffer | mov D$ApiBuffer 0
    ;VirtualFree D$UserPeStart | move D$UserPeStart D$CodeSource
    call 'RosMem.VMemFree' D$UserPeStart | mov D$UserPeStart 0
    move D$UserPeStart D$SrcEditor.SourceStart
    ;VirtualFree D$SectionsMap, D$RoutingMap, D$SizesMap, D$StringsMap
    ;VirtualFree D$StringsMap
    call 'RosMem.VMemFree' D$StringsMap | mov D$StringsMap 0
    ; See also: DisFail
    call 'RosMem.VMemFree' D$SectionsMap | mov D$SectionsMap 0
    call 'RosMem.VMemFree' D$RoutingMap | mov D$RoutingMap 0
    call 'RosMem.VMemFree' D$SizesMap | mov D$SizesMap 0
    call 'RosMem.VMemFree' D$JmpTableMap | mov D$JmpTableMap 0
;;
  Because the 'normal' way to load a PE, in RosAsm, implements the 'CodeSource'
  pointer into the 'UserPeStart' Mem Chunk. Here, we do not define the Mem size
  depending on the File Source size, but we evaluate the size from the Code
  length after analyze of the PE.

  + If Resources saved by Name: Set ID Numbers ?????
;;
    ;SetWindowText
    call SetRosAsmWindowText D$hwnd, Sz_AppName, Sz_AppVersion, SaveFilter

    mov D$DestinationFile 0

    mov D$OpenPEStruc+(12*4) ChangeNameTitle
    mov esi SaveFilter
    While B$esi <> 0 | inc esi | End_While
    dec esi | lea edi D$esi+2
    std
        Do
            movsb | On B$esi = '\', jmp L1>
        Loop_Until esi < SaveFilter
L1:     inc esi | mov W$esi 'My'
    cld

    .If D$WithForcedMapFile = &FALSE
        call ChangeName | mov D$OpenPEStruc+(12*4) OpenPEFileTitle

        If eax = &FALSE
            call 'USER32.MessageBoxA' D$hwnd, DisWarningMessage, DisWarningTitle, &MB_SYSTEMMODAL__&MB_ICONSTOP
        End_If

        call SaveDisPeName UserDisPeName

    .Else
        call SaveNewFileName SaveFilter, MainName, D$SaveFileType, UserExtension
        mov D$OpenPEStruc+(12*4) OpenPEFileTitle
        call SaveDisPeName UserDisPeName
        ;SetWindowText
        call SetRosAsmWindowText D$hwnd, Sz_AppName, Sz_AppVersion, SaveFilter

    .End_If

    ; Start out Editor and Copy the CodeSource to UserPEStart Variable
;    call StartEdition | move D$UserPeStart D$SrcEditor.SourceStart

    mov B$Disassembling &FALSE, B$SourceReady &TRUE

    call CloseDisProgressBar

    mov B$ThisSourceIsDisassembled &TRUE
ret
____________________________________________________________________________________________

;;
  This inner loop is Bound to "jmp L9>", in 'TryToDisassembleEvocated'. When these
  are uncommented, the results tend to be a little bit better. The problem is that
  it all becomes way too slow:
;;

;;
  Therefore, we can expect that a more sophisticated way for choosing the biggest
  Chunks could perhaps be implemented.
;;

Proc TuneCoding:
    Arguments @Size
    Uses ecx

    call TryToDisassembleEvocated D@Size
    If B$AttemptSuccess = &TRUE
        call DisassembleForCodeRouting
        call SmallBlanksToSameFlag
    End_If

EndP
____________________________________________________________________________________________

;;
  To be watched: The tuning of these Strings jobs have impact on 3DFUN.EXE. Example,
  reducing the last (smaller) length, breaks the rebuilt. Remark: There is no need of
  scaning smaller Chunks here, as they should be assumed later, by 'DisDataTypeRouter'.
;;

Proc TunneStrings:
    Arguments @Size

    If_And D@Size > 50, D@Size < 100
        call AsciiRecognition 20, D$Forced | call UnicodeRecognition 20
    Else_If_And D@Size > 25, D@Size <= 50
        call AsciiRecognition 15, D$Forced | call UnicodeRecognition 15
    Else_If_And D@Size > 13, D@Size <= 25
        call AsciiRecognition 12, D$Forced | call UnicodeRecognition 12
    End_If

EndP
____________________________________________________________________________________________

; Simple Debug-Test for viewing what is inside:

TestStringsTable:
    pushad
        mov esi D$StringsMap

        .While esi < D$EndOfStringsMap
            If D$esi <> 0
                mov eax esi | sub eax D$StringsMap | shr eax 2 | add eax D$DisImageBase
                mov edi Trash | call WriteEax | mov D$edi ' -> ' | add edi 4
                push esi
                    mov esi D$esi
                    While B$esi <> 0 | movsb | End_While
                pop esi
                mov B$edi 0
                Showme Trash
            End_If

            add esi 4

        .End_While
    popad
ret
____________________________________________________________________________________________
____________________________________________________________________________________________

Proc SetDisSourceVariables:
    Uses ecx, edi

    mov D$SrcEditor.SourceEnd edi
    mov D$SrcEditor.SourceLen edi, eax D$SrcEditor.SourceStart | sub D$SrcEditor.SourceLen eax
    mov eax 0A0D0A0D, ecx 100 | rep stosd                            ; end security tail

    mov eax D$SrcEditor.SourceStart
    mov D$SrcEditor.CurrentWritingPos eax, D$SrcEditor.CaretLine 0, D$SrcEditor.CaretRow 1

    move D$SrcEditor.UpperLine D$SrcEditor.SourceStart

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

StartHllAnalyze:
    mov eax D$SrcEditor.SourceLen | add eax 1_000_000 | call 'RosMem.VMemAlloc' SymbolicCodeSource, eax

    mov esi D$SrcEditor.SourceStart, edi D$SymbolicCodeSource
    mov eax 0A0D0A0D | stosd | stosd | add D$SymbolicCodeSource 8
ret


CloseHllAnalyze:
    Exchange D$SymbolicCodeSource D$SrcEditor.SourceStart;CodeSource
    call 'RosMem.VMemFree' D$SymbolicCodeSource | mov D$SymbolicCodeSource 0
    call SetDisSourceVariables
ret


; Main of HllAnalyzes.

HLLAnalyzes:
  ;;; Analyze1.
    ; call StartHllAnalyze | call Analyze1 | call CloseHllAnalyze

  ;;; Analyze2.
    ; call StartHllAnalyze | call Analyze2 | call CloseHllAnalyze
  ;;; ...
    ; ...
ret

;;
 Example of specific Analyzes to be implemented.

 In: esi > D$CodeSource // edi > D$SymbolicCodeSource.

 A couple of Routines, Macros are already implemented for Source organisations (paging?):
 NextdisLine (Macro) / NextDataDisLine (Routine) / ...
;;

Analyze1:
  ; Must first write the required Macro(s) into the Source!!!

    .While esi < D$SrcEditor.SourceEnd
        ..If D$esi = 'call'
            If W$esi+4 = " '"
                call BuildApiCallMacro | On B$ApiMacroSuccess = &FALSE, movsb
            End_If

        ..Else
            movsb

        ..End_If

    .End_While
ret

[ApiMacroSuccess: ?]

BuildApiCallMacro:
    mov B$ApiMacroSuccess &FALSE
;;
   Good luck EveryBody :))

   Must ajust esi Pointer right after the original api call.
   Otherwise > infinite loop!!!

   Must set the 'B$ApiMacroSuccess' to &TRUE if performed!!!
;;
ret

____________________________________________________________________________________________
;;
  We read all through the PE and search for Pointers to PE Locations.
  3 Processes are done:
  * Simple Evocations >>> EVOCATED
  * Pointers to Code saying 'Push ebp | mov ebp esp' / 'Enter' >>> PUSH_EBP+EVOCATED
  * Pointer Lists >>> EVOCATED+NODE+ACCESSED
;;

[EntryPointName: "
Main:", 0]

Proc MarkEntryPoint:

    mov eax D$DisEntryPoint | sub eax D$DisImageBase | add eax D$RoutingMap
    or B$eax NODE+INSTRUCTION+ACCESSED+EVOCATED+LABEL
    sub eax D$RoutingMap | add eax D$SectionsMap | mov B$eax CODEFLAG

    ToStringsMapFrom SectionsMap, eax | mov D$eax EntryPointName

EndP
____________________________________________________________________________________________


;;
    We are going to analyze the PE up to the last dWord (mov eax D$esi >>> error!!!). So:

    EVOCATED is a 'little weight' Flag, just saying that some reference has been found
    to this Location. Nothing more. It may come from hazard. NODE / LABEL are stronger
    meaning (considered definitive significant Locations).
 
    Search for any reference (evocation) to a Code, Data or Virtual Data Location all 
    along the File being disassembled. When found, we mark the Routing Map Byte pointed
    by the evocation with EVOCATED:

;;

; Updated on 24/08/2020

Proc MarkEvocated:
    Local @EndFile
    Uses eax, ebx, esi

    mov eax D$UserPeEnd | sub eax 4 | mov D@EndFile eax

    mov esi D$UserPeStart | add esi D$FirstSection
    ; Relative:
    .While esi < D@EndFile
        mov eax esi | add eax 4 | add eax D$esi

        ...If_And eax > D$UserPeStart, eax < D@EndFile
            sub eax D$UserPeStart | add eax D$SectionsMap
            mov bl B$eax | and bl IMPORTFLAG+RESOURCESFLAG+EXPORTFLAG+KILLFLAG
            ..If bl = 0
                sub eax D$SectionsMap | add eax D$RoutingMap
                ; eax >>> "Pointed to" Location
                .If_Or B$esi-1 = 0E8, B$esi-1 = 0E9

                    Test_If B$eax EVOCATED
                        ; 1 chance on 400,000 * (2 or more) for both case:
                        ; 2 or more CALL Instructions to the same location:
                        or B$eax PUSH_EBP+NODE+INSTRUCTION+ACCESSED+EVOCATED+LABEL
                        mov ebx eax | sub ebx D$RoutingMap | add ebx D$SectionsMap
                        mov B$ebx CODEFLAG
                    Test_Else
                        or B$eax EVOCATED
                    Test_End

                .End_If
            ..End_If
        ...End_If

        inc esi
    .End_While

    mov esi D$UserPeStart | add esi D$FirstSection
  ; Absolute:
    .While esi < D@EndFile
        mov eax D$esi | sub eax D$DisImageBase | add eax D$UserPeStart
        .If_And eax > D$UserPeStart, eax < D@EndFile
            sub eax D$UserPeStart | add eax D$SectionsMap
            mov bl B$eax | and bl IMPORTFLAG+RESOURCESFLAG+EXPORTFLAG+KILLFLAG
            If bl = 0
                sub eax D$SectionsMap | add eax D$RoutingMap
                or B$eax EVOCATED
            End_If
        .End_If
        inc esi
    .End_While

EndP

____________________________________________________________________________________________


;;
 'Enter' and 'push ebp | mov ebp esp', Locations in Code, are Flaged PUSH_EBP, in
 the 'RoutingMap' Table. But, if they also are found as EVOCATED, we consider them
 valid and accessed Code Nodes:

;;

; Updated on 24/08/2020

Proc MarkProcedures:
    Local @EndFile, @CurRoutingMap, @CurSectionMap

    mov eax D$UserPeEnd | sub eax 4 | mov D@EndFile eax
    mov esi D$UserPeStart | add esi D$FirstSection

    .While esi < D@EndFile
        mov eax esi | sub eax D$UserPeStart | add eax D$RoutingMap | mov D@CurRoutingMap eax
        Test B$eax EVOCATED | jz L5>>

        mov eax esi | sub eax D$UserPeStart | add eax D$SectionsMap | mov D@CurSectionMap eax
        Test B$eax VIRTUALFLAG+IMPORTFLAG+RESOURCESFLAG+EXPORTFLAG+DATAFLAG | jnz L5>>

        ; 1 miss-interpretation chance on 0FFFFFF (16,777,215)
        ; * by number of "push ebp | mov ebp esp":

        ; OpCode for "push ebp"  Op55. And Op0F for No Escape Prefix wanted.
        ...If_And B$esi = 055, B$esi-1 <> 0F

            ; 08B 0EC =  "mov ebp esp". And 0E589 = Alternate for "mov ebp esp" op89 / op8B
            .If_Or W$esi+1 = 0EC8B, W$esi+1 = 0E589
                mov eax D@CurSectionMap
                If B$eax = 0
                    mov B$eax CODEFLAG
                    mov eax D@CurRoutingMap
                    or B$eax PUSH_EBP+NODE+INSTRUCTION+ACCESSED+EVOCATED+LABEL
                Else
                    mov eax D@CurRoutingMap
                    or B$eax EVOCATED+LABEL
                End_If
            .End_If

        ; 1 miss-interpretation chance on 0FF*(0FF-32) [* (256/8) for IsItPush case]
        ; 0FF-32 = 0CD // 0CD*FF = 0CC33 // (256/8) = 020 // 0CC33*020 = 1 on 1,672,800
        ; * by number of "Enter":

        ; Op0C8 = OpCode for 'enter'  OpC8 Op0F
        ; Op0F = No Escape Prefix wanted.
        ; 32 = Nested Levels Byte is from 0 to 31.
        ...Else_If_And B$esi = 0C8, B$esi-1 <> 0F, B$esi+3 < 32

            mov eax D@CurRoutingMap
            lea ebx D$eax+4 | call IsItPush ebx
            .If eax = &TRUE
                mov eax D@CurSectionMap
                If B$eax = 0
                    mov B$eax CODEFLAG
                    mov eax D@CurRoutingMap
                    or B$eax PUSH_EBP+NODE+INSTRUCTION+ACCESSED+EVOCATED+LABEL
                Else
                    mov eax D@CurRoutingMap
                    or B$eax EVOCATED+LABEL
                End_If
            .End_If

        ; 1 miss-interpretation chance on 0FF * (0FF/2) * (0FF/7) = 1 on 1,165,860
        ...Else_If B$esi = 0EC

            ..If B$esi-1 = 083         ; 083 0EC: OPcode for sub esp imm8
                mov eax D@CurRoutingMap
                lea ebx D$eax+2 | call IsItPushRegister ebx
                .If eax = &TRUE
                    mov eax D@CurSectionMap
                    If B$eax = 0
                        mov B$eax CODEFLAG
                        mov eax D@CurRoutingMap
                        or B$eax PUSH_EBP+NODE+INSTRUCTION+ACCESSED+EVOCATED+LABEL
                    Else
                        mov eax D@CurRoutingMap
                        or B$eax EVOCATED+LABEL
                    End_If
                .End_If
             ..Else_If B$esi-1 = 081    ; 081 EC: OPcode for sub esp imm32
                mov eax D@CurRoutingMap
                lea ebx D$eax+5 | call IsItPushRegister ebx
                .If eax = &TRUE
                    mov eax D@CurSectionMap
                    If B$eax = 0
                        mov B$eax CODEFLAG
                        mov eax D@CurRoutingMap
                        or B$eax PUSH_EBP+NODE+INSTRUCTION+ACCESSED+EVOCATED+LABEL
                    Else
                        mov eax D@CurRoutingMap
                        or B$eax EVOCATED+LABEL
                    End_If
                .End_If
             ..End_If

        ...End_If

L5:
        inc esi
    .End_While

EndP

____________________________________________________________________________________________

;;
 'Enter' and 'push ebp | mov ebp esp', Locations in Code, are Flaged PUSH_EBP, in
 the 'RoutingMap' Table. But, if they also are found as EVOCATED, we consider them
 valid and accessed Code Nodes:
;;
; updated 26/04/2025
Proc UnEvocatedProcedures:
    Arguments @UserPeStart, @UserPeEnd, @FirstSection, @SectionsMap, @RoutingMap
    Local @SafeEndPe, @Delta
    Uses esi, eax, edx, edi

    ; Initialize pointers and delta
    mov esi D@UserPeStart | add esi D@FirstSection | mov D@Delta esi
    mov eax D@UserPeEnd | sub eax 4 | mov D@SafeEndPe eax
    mov eax D@UserPeStart | sub D@Delta eax
    mov edx D@SectionsMap | add edx D@Delta
    mov edi D@RoutingMap | add edi D@Delta
    .While esi < D@SafeEndPe
        .Test_If_Not B$edx VIRTUALFLAG+IMPORTFLAG+RESOURCESFLAG+EXPORTFLAG
            ; Check for "push ebp" instruction
            ...If_And B$esi = 055, B$esi-1 <> 0F
                ; Check for "mov ebp, esp" instruction
                ..If_Or W$esi+1 = 0EC8B, W$esi+1 = 0E589
                    mov eax esi | add eax 50
                    call IsItCode esi, eax, 8
                    .If eax <> &FALSE
                        If B$edx = 0
                            or B$edi PUSH_EBP+NODE+INSTRUCTION+ACCESSED+EVOCATED+LABEL
                            mov B$edx CODEFLAG
                        Else_If B$edx = CODEFLAG
                            or B$edi PUSH_EBP+NODE+INSTRUCTION+ACCESSED+EVOCATED+LABEL
                        Else
                            ; Case of Map File reuse with Flag forced to Data (to follow up):
                            mov B$edi EVOCATED+LABEL
                        End_If
                    .End_If
                ..End_If
            ...End_If
        .Test_End
        inc esi
        inc edx
        inc edi
    .End_While

EndP
____________________________________________________________________________________________

; There is such a JMPs Table at Data043E188, in Teste.exe.
; Updated in 23/08/2020
Proc MarkJumpsTables:
    Arguments @pJmpTableStart, @pJmpTableEnd
    Local @CurMem, @EndOfFile, @ModMaskFlag, @JmpTableLenght
    Uses edx, esi, ebx

    mov esi D$EndOfSectionsMap | sub esi D$SectionsMap | mov D@JmpTableLenght esi
    mov D@CurMem 0 | lea eax D@CurMem
    call 'RosMem.VMemAlloc' eax, esi
    mov edi eax

    mov esi D$UserPeStart | add esi D$FirstSection
    mov eax D$UserPeEnd | sub eax 4 | mov D@EndOfFile eax

    .While esi < D@EndOfFile

        mov eax esi | sub eax D$UserPeStart | add eax D$SectionsMap
        .Test_If_Not B$eax VIRTUALFLAG+IMPORTFLAG+RESOURCESFLAG+EXPORTFLAG+DATAFLAG

            ; OpFF, 'Dis_rm32_rm16', 'WriteEffectiveAddressFromModRm'
            ...If B$esi = 0FF  ; 1 on 256
                movzx ebx B$esi+1 | DigitMask bl to al
                ; 0FF /2 >>> CALL r/m32 // 0FF /4 >>> JMP r/m32
                ..If_or al = 2, al = 4    ; 2 on 8 al = 2 = call. al = 4 = jmp
                    ; Dis32 inside ? With SIB ?
                    ; For JMP or CALL "D$Table+eax*4" and friends, the ModRm Byte must be:
                    ; mod = 0 and r/m = 4 (SIB + dis32)
                    ; similar to Dis_rm32_rm16
                    ModMask bl To al | movzx eax al | mov D@ModMaskFlag eax
                    RmMask bl To al
                    .If_And D@ModMaskFlag = 0, al = 4
                        call CheckPointersTable esi, edi ; 7967
                        If eax = &TRUE
                            ;mov D@IsJmpTablePresent &TRUE
                            add esi 7
                        End_If
                    .End_If
                ..End_If
            ...End_If

        .Test_End
        inc esi

    .End_While

    mov ebx D@pJmpTableStart
    mov edx D@pJmpTableEnd
    mov D$ebx edi
    add edi D@JmpTableLenght
    mov D$edx edi
;;
    If D@IsJmpTablePresent = &FALSE
        mov D$ebx 0
        mov D$edx 0
        call 'RosMem.VMemFree' edi
    Else
        mov D$ebx edi
        add edi D@JmpTableLenght
        mov D$edx edi
    End_If
;;

EndP
____________________________________________________________________________________________________

;;
  A flow of Bytes that could be, for example, for 'call D$Table+eax*4' has been found.
  Is this 'Table' really a flow of Pointers. If true, the Instruction is valid Code,
  the target is valid Data, the data contents are valid Pointers to Code and the Code
  pointed by these Pointers are valid entry-points.
;;
____________________________________________________________________________________________________

; Updated in 23/08/2020

Proc CheckPointersTable:
    Arguments @PEAddress, @pOutputJmpMapStart
    Local @EndOfFile, @CurPEPosFrom, @CurPEPosTo
    Uses edx, edi

    mov edi D@pOutputJmpMapStart
    mov eax D$UserPeEnd | sub eax 4 | mov D@EndOfFile eax
    mov edx D@PEAddress | mov eax D$edx+3 |  sub eax D$DisImageBase | add eax D$UserPeStart

    ...If_And eax > D$UserPeStart, eax < D@EndOfFile

        mov D@CurPEPosFrom eax
        sub eax D$UserPeStart | add eax D$SectionsMap
        Test_If B$eax IMPORTFLAG+RESOURCESFLAG+EXPORTFLAG+KILLFLAG
            mov eax &FALSE
            ExitP
        Test_End

        ; Ok: 'Label' is a valid Pointer to a supposed Jumps Table.
        ; Now, are the two first dWords valid Pointers ?
        mov eax D@CurPEPosFrom ; The original Data Pointer to the Array. Ex: jmp     off_40796E[edx*4]
        mov edx D$eax | sub edx D$DisImageBase | add edx D$UserPeStart
        ..If_And edx >= D$UserPeStart, edx <= D@EndOfFile
            mov edx D$eax+4 | sub edx D$DisImageBase | add edx D$UserPeStart
            .If_And edx >= D$UserPeStart, edx <= D@EndOfFile
                ; OK, this is a Table of Code Pointers. Flag everything:
L0:
                mov edx D$eax | sub edx D$DisImageBase | add edx D$UserPeStart
                mov D@CurPEPosTo edx
                If_And edx >= D$UserPeStart, edx <= D@EndOfFile
                    ; Flag the data pointers to jmp Table 1st
                    mov edx eax | sub edx D$UserPeStart | add edx D@pOutputJmpMapStart | mov D$edx (JMP_CALL_CODE_DATAFROM+JMP_CALL_FROM)+(JMP_CALL_CODE_DATAFROM shl 8)+(JMP_CALL_CODE_DATAFROM shl 16)+(JMP_CALL_CODE_DATAFROM shl 24)
                    mov edx eax | sub edx D$UserPeStart | add edx D$SizesMap
                    or B$edx POINTER
                    sub edx D$SizesMap | add edx D$SectionsMap
                    mov D$edx FOURDATAFLAGS

                    mov edx D@CurPEPosTo | sub edx D$UserPeStart | add edx D$SectionsMap
                    mov B$edx CODEFLAG
                    sub edx D$SectionsMap | add edx D$RoutingMap
                    mov B$edx PUSH_EBP+NODE+INSTRUCTION+ACCESSED+EVOCATED+LABEL
                    add eax 4 | jmp L0<
                Else
                    mov eax D@PEAddress | sub eax D$UserPeStart | add eax D@pOutputJmpMapStart
                    mov D$eax (JMP_CALL_EVOCATED+JMP_CALL_FROM)+(JMP_CALL_EVOCATED shl 8)+(JMP_CALL_EVOCATED shl 16)+(JMP_CALL_EVOCATED shl 24)
                    mov W$eax+4 (JMP_CALL_EVOCATED)+(JMP_CALL_EVOCATED shl 8)
                    mov B$eax+6 JMP_CALL_EVOCATED
                    mov eax &TRUE | ExitP
                End_If
            .End_If
        ..End_If
    ...End_If

    mov eax &FALSE

EndP

____________________________________________________________________________________________
____________________________________________________________________________________________
;;
  Analyzes of the Code Conditional Jumps

    Updated in 23/08/2020
;;

Proc ConditionalJumpsAnalyzes:
    Local @CurMem, @JmpMapSize, @JumpsMap, @JumpsMapEnd
    Uses esi, ebx, ecx, edx, edi

    ; Create a Temporary Table of Jumps to be mapped, where to flag the possible Addresses pointed to, by Conditional Jumps:
    mov eax D$EndOfSectionsMap | sub eax D$SectionsMap | mov D@JmpMapSize eax

    mov D@CurMem 0 | lea eax D@CurMem
    call 'RosMem.VMemAlloc' eax, D@JmpMapSize
    mov D@JumpsMap eax
    add eax D@JmpMapSize | mov D@JumpsMapEnd eax

    mov esi D$UserPeStart | add esi D$FirstSection
    mov ebx D$SectionsMap | add ebx D$FirstSection
    mov edx D@JumpsMap | add edx D$FirstSection
    ;mov eax 0

    ; Analyse the total amount of referenced conditional jmps on a pointer. If conditional jmp is found we count the referenees in JumpsMap
    .While esi < D$UserPeEnd
         ; Only analyse if the byte in SectionMap = 0 and the byte in PE is not zero
        ...If_And B$ebx = 0, B$esi <> 0
                ;inc D$DumbTest
                ;If D$DumbTest = 57869
                 ;   mov eax eax
                ;End_If
            call IsConditionalShortJump esi
            ..If eax = &TRUE
                inc esi, ebx, edx | movsx eax B$esi | inc esi, ebx, edx | add eax edx
                call IsShortJmpPointtoCode eax, D@JumpsMap
            ..Else
                call IsLoop esi
                If eax = &TRUE
                    inc esi, ebx, edx | movsx eax B$esi | inc esi, ebx, edx | add eax edx
                    call IsShortJmpPointtoCode eax, D@JumpsMap
                Else
                    inc esi, ebx, edx
                End_If
            ..End_If
        ...Else
            inc esi, ebx, edx
        ...End_If

    .End_While
;;
  16 Chance on 256 (1 on 16) for a given Byte to be a Jcc.
  
  This is to say, that in a Flow of Random Bytes, one given Byte has 1 chance on
  16 to be the target of a possible Jcc. [In fact, less than that, because the
  cases of "070", ... , "07F", are way less frequent than, say "0", in a real PE]
  
  So, randomaly, there would 1 chance on 256, for a given Byte, for being the target
  of 2 JCCs, if these Jcc would not be limited to a 256 Bytes scope.
  
  Plus 3 chances on 256*2 to be a loop.
  
  Then, with the IsItCode Identification, this is considered reliable.
  
  We now cross all of this with the previously done analyzes of 'MarkEvocated',
  that flaged any Absolute or Relative Evocation of a Location.
;;
    mov esi D$RoutingMap
    mov edi D@JumpsMap
    mov edx D$EndOfRoutingMap

    While esi < edx
        Test_If B$esi EVOCATED
            On B$edi <> 0, inc B$edi
        Test_End
        inc esi, edi
    End_While

    mov esi D@JumpsMap | add esi D$FirstSection
    mov edi D$SectionsMap | add edi D$FirstSection
    mov ebx D$RoutingMap | add ebx D$FirstSection
    mov edx D$EndOfSectionsMap

    While edi < edx
        If B$esi > 3
            On B$edi = 0, mov B$edi CODEFLAG
            On B$edi = CODEFLAG, mov B$ebx INSTRUCTION+EVOCATED+LABEL+ACCESSED+PUSH_EBP
            inc ecx
        End_If
        inc esi, edi, ebx
    End_While
;map

    call 'RosMem.VMemFree' D@JumpsMap

EndP
__________________________________________________________________________________________________

Proc IsShortJmpPointtoCode:
    Argument @pCurJmpMap, @JumpsMap
    Local @EndData
    Uses eax

    mov eax D@pCurJmpMap | sub eax D@JumpsMap | add eax D$UserPeStart
    mov D@EndData eax | add D@EndData 50
    call IsItCode eax, D@EndData, 0
    If eax <> &FALSE ; Possible jmp point to code was found
        mov eax D@pCurJmpMap | inc B$eax
    End_If

EndP
__________________________________________________________________________________________________

[BadCode: ?    GoodCode: ?]

;[LongJmpsOp: 0E8    ; Long call 'OpE8'
;             0E9]   ; Long jmp    'OpE9'
;           ; 0EB    ; jmp short 'OpEB'
;;'loop' ; E0, E1, E2     OpE3 >>> jecxz
;[ShortJccOp:
;    070, 071, 072, 073, 074, 075, 076, 077, 078, 079, 07A, 07B, 07C, 07D, 07E, 07F, 0E3]
;; 0F Prefix >>> Long
;[LongJccOp:
;    080 > 08F    Op80 Op8F

;[DisCodePointer: ?]

;;
  Op78, Op79, Op7A, Op7B, Op7C, Op7D
  
  If these next ones have a 0F Escape Prefix, they are other Mnemonics:
  
  Op70, Op71, Op72, Op73, Op74, Op75, Op76, Op77, (....above.....)  Op7E, Op7F
  
  OpE3 is JECXZ

  ; A conditional short jmp has a range of a maximum of 128 bytes long
  Updated on 10/11/2019
  
;;

Proc IsConditionalShortJump:    ; 21 random chances on 256
    Argument @Pointer
    Uses esi, edi, ebx

    mov esi D@Pointer, al B$esi, ebx &FALSE
    ..If al >= 070 ; Op70 to Op77 uses EscapePrefix
        .If al <= 07D ; Op78 to Op7D don´ use any escape prefix and are all True

            ; This is can be a Conditional Short Jump
            mov ebx &TRUE
            ; No Escape Prefix for some:
            If al <= 077
                On B$esi-1 = 0F, mov ebx &FALSE
            End_If

        .Else_If_And al >= 07E, al <= 07F ; Op7E

            mov ebx &TRUE
            ; No escape prefix for some
            On B$esi-1 = 0F, mov ebx &FALSE

        .Else_If al = 0E3 ; A bit less than 16 chances on 256, randomaly.
            ; OpE3 is JECXZ // DEC ecx: 049 // sub ecx 5: 083 0E9 05
            If B$esi-1 = 049
                mov ebx &TRUE
            Else_If W$esi-3 = 0E983
                mov ebx &TRUE
            Else
                mov ebx &FALSE
            End_If

            ; Max: (1 chance on 256) * (1 chance on 256) = 1 on 65,536
        .End_If
    ..End_If

    ..If ebx = &TRUE
        call IsshortJCCPointingtoItSelf esi
        .If eax = &FALSE
            ; It cannot be a jump to 0, -1, -2, -3, -4
            xor eax eax
            mov al B$esi+1 | neg al
            On al < 5, mov ebx &FALSE
        .Else
            mov ebx &FALSE
        .End_If
    ..End_If

    mov eax ebx

EndP
_________________________________________________________________________________________________

; added in 10/11/2019
Proc IsshortJCCPointingtoItSelf:
    Arguments @Address
    Local @SaveLastCodeRef
    Uses esi, ecx

    mov eax D$LastCodeRef | mov D@SaveLastCodeRef eax
    mov esi D@Address
    inc esi
    movsx eax B$esi | inc esi | mov D$LastCodeRef eax
    call RelativeToAbsolute
    mov ecx eax
    mov esi D@Address
    sub esi D$UserPeStart
    add esi D$DisImageBase
    xor eax eax
    On esi = ecx, inc eax

    ; restore lastcoderef
    mov ecx D@SaveLastCodeRef | mov D$LastCodeRef ecx

EndP
_________________________________________________________________________________________________
Proc IsLoop:     ; 18 random chances on 256 / by the 1 on 256 of the 0F Jcc prefix.
    Argument @Pointer
    Uses esi

        mov esi D@Pointer, eax D$UserPeEnd | dec eax | On esi <= eax, jmp L2>

        mov al B$esi

      ; Must be negative:
        Test B$esi+1 080 | jz L2>

        .If al = 0E0
            mov eax &TRUE
        .Else_If al = 0E1
            mov eax &TRUE
        .Else_If al = 0E2
            mov eax &TRUE
        .Else
L2:         mov eax &FALSE
        .End_If

  ; 3 chances on 256*2 to be a loop
EndP
____________________________________________________________________________________________

Proc IsItPush:
    Argument @Location
    uses esi
      ; 8 chances on 256
        mov esi D@Location
        sub esi D$RoutingMap | add esi D$UserPeStart | mov al B$esi

        If al = 060
            mov eax &TRUE       ; pushad
        Else_If al < 050
            mov eax &FALSE
        Else_If al < 058
            mov eax &TRUE       ; push reg (050 to 057)
        Else
            mov eax &FALSE
        End_If
EndP

Proc IsItPushRegister:
    Argument @Location
    uses esi
      ; 7 chances on 256
        mov esi D@Location
        sub esi D$RoutingMap | add esi D$UserPeStart | mov al B$esi

        If al < 050
            mov eax &FALSE
        Else_If al < 058
            mov eax &TRUE       ; push reg (050 to 057)
        Else
            mov eax &FALSE
        End_If
EndP
____________________________________________________________________________________________

; Force the small (smaller than 4) zeroed Bytes inside a Code/Data Section (SectionsMap)
; to CODEFLAG/DATAFLAAG:

SmallBlanksToSameFlag:
    mov esi D$SectionsMap | add esi D$FirstSection
    mov edx D$EndOfSectionsMap | sub edx 4

    While esi < edx
        .If B$esi = 0
            mov edi esi, bl B$esi-1, ecx 0
            lodsb
            lodsb | inc ecx | cmp al bl | je L1>
                              cmp al 0 | ja L1>
            lodsb | inc ecx | cmp al bl | je L1>
                              cmp al 0 | ja L1>
            lodsb | inc ecx | cmp al bl | jne L2>
L1:         If al = bl
                rep stosb | dec esi
            End_If
        .End_If

L2:     inc esi
    End_While
ret
____________________________________________________________________________________________

;;
  Search for Chunks with non zeroed Bytes in UserPeStart and zeroed Flags in SectionsMap.
  Check if this is Code or not.
;;
[PreviousFlag: ?    NextFlag: ?    NewCodeChunkFound: ?]


____________________________________________________________________________________________

[SymCallApi: "call '", 0    SymTrue: "&TRUE", 0]

;;
 This the Main of the Symbolic Analyze. We search for all occurences of "call '...."
 with 'DisSearch'. If found, we call for 'ApiAnalyze', in order to seek for the called
 Function in our internal List. If found again, instead of zero, the 'DisApiSymbolsTable'
 holds Pointer(s) to the Api Parameter(s) Name(s). Example, for:

>KERNEL32._hwrite(
> HFILE hFile, ; handle to file
> LPCSTR lpBuffer, ; write data buffer
> long lBytes ; number of bytes to write
>)

 'DisApiSymbolsTable' will hold 3 dWords pointing to:
 'hFile', 'lpBuffer', 'lBytes'.

 Instead of overwriting the Source all along the Ananyles (what would take no end time),
 'MarkDisSymbols' simply overwrite 'Dataxxxxxx' with a 1 Flag first (1ataxxxxxx) and
 store the Pointer to the found Parameter name after this Ascii 1 Char.

 Only when the whole File parsing is done, 'ReWriteTheSymbolicSource' does the real
 replacement writing job at once, searching for all "1", loading the Pointer to Symbolic
 Name and writing it.
;;

SymbolicAnalyzes:
    mov esi SymCallApi, edi D$EndOfDisData | call FirstDisSearch

    While edi < D$SrcEditor.SourceEnd
        push edi
            call ApiAnalyze
        pop edi

        On D$DisApiSymbolsTable <> 0, call MarkDisSymbols

        mov esi SymCallApi | call NextDisSearch

        call AdjustDisPBPos D$hDisProgress, edi, D$DisBarStep, NextDisBarPos

    End_While

    call ReWriteTheSymbolicSource
ret


; Searches esi zero ended String along edi (no reuse of available Search RosAsm features
; because here, the search is much simpler (perfectely ensured size, Case,... > faster):

[DisSearchLength: ?]

FirstDisSearch:
    mov ecx 0
    push esi
        While B$esi <> 0
            inc ecx | inc esi
        End_While
    pop esi
    sub ecx 4 | mov D$DisSearchLength ecx

NextDisSearch:
    mov eax D$esi | add esi 4

L1: While edi < D$SrcEditor.SourceEnd
        cmp D$edi eax | je L2>
            inc edi
    End_While
    ret

L2: push esi, edi
        add edi 4 | mov ecx D$DisSearchLength | repe cmpsb | jne L3>

    pop eax, eax               ; Found: edi at end of searhced String.
    ret

L3: pop edi, esi
    inc edi | jmp L1<
ret


[ApiCallCopy: ? #40]

; Searching for the encounted Api call inside SpÂsm 'Win32ApiList'.
; When in: edi is pointing to the First Char of DLL Name in an api:
; call 'DLLNAME.FunctionNAME'
; ------^

ApiAnalyze:
  ; First Make a zero ended copy:
    mov esi edi, edi ApiCallCopy

    While B$esi <> "'"
        movsb
    End_While
    movsb | mov al 0 | stosb

L0: mov D$DisApiSymbolsTable 0

    mov edi D$Win32ApiList

L0: mov esi ApiCallCopy, eax D$esi | cmp eax D$edi | jne L1>

        mov ecx 80 | repe cmpsb
        On B$esi-1 = 'A', inc esi
        On B$esi-1 = 'W', inc esi
        cmp B$edi-1 '(' | jne L1>
        cmp B$esi-1 "'" | jne L1>

          ; >>> Found:

          ; Writes a 'Done Byte' in the List for searching once only per Function.
          ; (We reload the 'Functions.api' File at each Api Analyze).
            mov B$edi-1 0FF

            call RegisterApiParametersPointers | ret

L1: While B$edi <> ')'
        inc edi
    End_While
    add edi 3 | cmp B$edi 0 | jne L0<
ret


; Fitting Api Function found in 'Win32ApiList' by 'ApiAnalyze'. edi-1 is at the '('.

[DisApiSymbolsTable: ? #20]

; A fitting Api has been found inside 'Win32ApiList'. We now store in 'DisApiSymbolsTable',
; as many Pointer to the Api Parameters Names, as discribed in the 'SymbolicAnalyzes' top
; comment:

RegisterApiParametersPointers:
    mov esi edi, edi DisApiSymbolsTable
    If D$esi = 'VOID'
        mov D$edi 0 | ret
    End_If
    add esi 2

L0: add esi 2
    While B$esi > ' '
        inc esi
        If B$esi = ')'
            mov D$edi 0 | ret
        End_If
    End_While
    inc esi

  ; This happends with unknown optional parameters (like for: wnsprintf, in 'Win32ApiList'):
    If B$esi = ';'
        mov D$edi 0 | ret
    End_If

    mov D$edi esi | add edi 4       ; <<<< Write the Pointer in 'DisApiSymbolsTable'.

    While B$esi > LF | inc esi | End_While
    While B$esi <= ' ' | inc esi | End_While
    cmp B$esi ')' | jne L0<
    mov D$edi 0
ret


[OneDisLineUp | While B$edi <> LF | dec edi | End_While
                While B$edi < ' ' | dec edi | End_While
                While B$edi <> LF | dec edi | End_While | inc edi
                While B$edi = ' ' | inc edi | End_While]

;;
 Here, we are at an Api call, and Valid Parameters Names have been found in 'Win32ApiList'.
 We step back line after line and search for possible, for example, "push D$Data0403024'.
 At eaxh Parameter push found, we call for 'DisMarkAll' to mark all of this Label
 evocations with the 1 Flag and with the Symbol Name Pointer:
;;

MarkDisSymbols:
    push edi
        mov ebx DisApiSymbolsTable

L0:     OneDisLineUp | cmp D$edi 'push' | jne L9>

            add edi 5 | On W$edi = 'D$', add edi 2

            move D$PointerToApiList D$ebx

            .If D$edi = 'Code'
                call DisMarkAll
            .Else_If D$edi = 'Data'
                call DisMarkAll
            .End_If

            sub edi 5 | add ebx 4 | cmp D$ebx 0 | ja L0<
L9: pop edi
ret


[LengthOfDisReplaceString: ?    PointerToApiList: ?]
;;
 Mark all the occurences of the found Api Parameter with Ascii 1 + dWord Pointer to
 to Parameter Name inside 'Win32ApiList':
;;
DisMarkAll:
    pushad
    push D$DisSearchLength
        mov esi edi, edi SearchString, ecx 11
        rep movsb | mov B$edi 0

        mov edi D$SrcEditor.SourceStart, D$DisSearchLength 7
      ; 11-4 (as we know the length, we don't need to call for 'FirstDisSearch' at all).

L0:     mov esi SearchString | call NextDisSearch
        While edi < D$SrcEditor.SourceEnd

            sub edi 11 |  mov al 1 | stosb
            mov eax D$PointerToApiList | stosd
          ; 'Data0404204' is now replaced by:
          ; 'xYYYY404204', where x is the Byte value 1, YYYY the Pointer to the Parameter
          ; found inside RosAsm 'Win32ApiList'.

            mov esi SearchString | call NextDisSearch
        End_While

L9:     mov B$OnReplaceAll &FALSE
    pop D$DisSearchLength
    popad
ret


[SymbolicCodeSource: ?]

; General rewrite of all the Source with the real symbolic Names at each Flag 1 + dWord
; Pointer, instead:

ReWriteTheSymbolicSource:
    mov ecx D$EndOfSourceMemory | sub ecx D$SrcEditor.SourceStart;CodeSource

    call 'RosMem.VMemAlloc' SymbolicCodeSource, ecx
    mov D$eax CRLF2, D$eax+4 CRLF2

    add D$SymbolicCodeSource 8

    mov esi D$SrcEditor.SourceStart, edi D$SymbolicCodeSource

    mov D$StartOfDisLine edi, D$AlignedComment edi | add D$AlignedComment 38

    .While esi < D$SrcEditor.SourceEnd
        lodsb
        .If al = 1
            lodsd
            push esi
                mov esi eax
                While B$esi > ' ' | movsb | End_While
                On B$edi-1 = ',', dec edi

                mov W$edi '_0' | add edi 2
            pop esi

        .Else_If al = ':'
            stosb

        .Else
            stosb
            If al = LF
                mov D$StartOfDisLine edi, D$AlignedComment edi | add D$AlignedComment 38
            Else_If al = ';'
                dec edi | On D$edi-3 <> '   ;', jmp L2>
                While edi > D$AlignedComment
                    On B$edi-2 <> ' ', jmp L2>
                    dec edi
                End_While
L2:             mov B$edi ';' | inc edi
            End_If

        .End_If
    .End_While

L9:
;;
  There is some Variable somewhere, that i am unable to point out, and that produces
  a hang, if i 'Exchange' the usual way, and restore all the wished Variables. So, i
  do it the very stupid way: Copying:
;;
    mov ecx edi | sub ecx D$SymbolicCodeSource
    mov esi D$SymbolicCodeSource, edi D$SrcEditor.SourceStart;CodeSource

    rep movsb

    mov D$SrcEditor.SourceEnd edi | sub edi D$SrcEditor.SourceStart | mov D$SrcEditor.SourceLen edi

    push edi
        call 'RosMem.VMemFree' D$SymbolicCodeSource | mov D$SymbolicCodeSource 0
    pop edi
ret

____________________________________________________________________________________________
____________________________________________________________________________________________

[DisNumberOfSections: ?
 DisDataMin: ?   DisDataMax: ?
 DisVirtualMin: ?   DisVirtualMax: ?
 DisCodeMin: ?   DisCodeMax: ?
 DisApiMin:  ?   DisApiMax:  ?
 LastCodeRef: ?    DisImageBase: ?    DisEntryPoint: ?    DisPeOrigine: ?
 DisRvaSectionAlignment: ?    DisFileSectionAlignment: ?
 DisBaseOfRsrc: ?]

[Disassembling: ?    ThisSourceIsDisassembled: ?]


; Used to switch from a RosAsm Data Label (for example, 'AppBaseOfCode') to the target
; File corresponding location:

[GetPeHeader | mov eax #1 | sub eax DosHeader | add eax D$DisPeOrigine
 add eax D$UserPeStart]

;;
  Here, we store several Data we need along Disassembling:
  The equivalents, in the UserPE of the Displacements found in our internal Stub;
  'PeHeader', 'SubSystem', 'NumberOfSections', 'ImageBase', Sections Alignment,
  EntryPoint ('AppRVAentryPoint').
;;

StartNewDisFile:
    ;Get PEHeaderPointer and remark the PEORigin
    mov eax D$DisPeTagPointer; DisPeOrigine
    sub eax D$UserPeStart
    sub eax D$PeHeaderPointer
    mov D$DisPeOrigine eax

  ; Pe Header found.

  ; Like in 'ReadHeaderFormat'.
  ; Copy / SubSystem / DllCharacteristics / AppStackMax / .... :
    GetPeHeader SubSystem | mov esi eax, edi SubSystem, ecx 5 | rep movsd

    GetPeHeader NumberOfSections | movzx eax W$eax
    If eax = 0
        ;jmp DisFail
        call DisFail
        ret
    End_If
    mov D$DisNumberOfSections eax

    GetPeHeader ImageBase | mov ebx D$eax, D$DisImageBase ebx, D$LinkerDllDefault ebx

    move D$DisRvaSectionAlignment D$eax+4, D$DisFileSectionAlignment D$eax+8

    GetPeHeader AppRVAentryPoint | mov eax D$eax | add eax D$DisImageBase
    mov D$DisEntryPoint eax
ret

____________________________________________________________________________________________

[TempoUserPeStart: ?    DisFlagsImage: ?    DisFlagsImageEnd: ?    DisRelocPointer: ?]

[FirstSection: ?    EndOfLastSection: ?]

;;
  Targetted File Mapping. Usually:

  The PE File alignment is on 0200 Bytes / Memory Image alignement is on 01000.
  In other words: On disk the Section are aligned on 0200h Boundaries // In
  Memory, the runing PE Sections are aligned on 01000h Boudaries, by the OS
  Launcher.
  
  The analyzes are made a bit easier by realigning the Sections the same way
  they are when runing in Memory.
;;


[FUNCTION_ALIGN 16] ; Or 4

;;
    pFileStart(in/out)
                Pointer to Variable that holds the start of file in memory. Where the "MZ" header begins
                On output the variable will hold the new aligned File

    pFileEnd(out/optional)
                Pointer to Variable that holds End of the aligned file
                This value can be zero, but the end of the aligned PE won´t be stored

    Return Value:
        Eax returns the Aligned File Len (Usually: UserPeLen)

    remarks
        FirstSection is retrieved here
;;

Proc ReAlignPE:
    Arguments @pFileStart, @pFileEnd
    Local @PESectionStart, @TmpfileMem, @pMem, @NewFileLen, @RelocPtr, @hFile

    mov eax D@pFileStart | mov eax D$eax
    mov D@hFile eax
    mov eax D@hFile | sub D$UserPEStartOfResources eax ; Gona switch...

    mov ecx D$DisNumberOfSections, D$FirstSection 0-1, D$EndOfLastSection 0
    call GetPeHeaderFromSection DosHeader, SectionsHeaders, D@hFile, D$DisPeOrigine
    mov D@PESectionStart eax ; Address of 'PE' header

    ; Search for the First Section RVA:
    .Do
        mov ebx D$eax+IMAGE_SECTION_HEADER.VirtualAddressDis
        On ebx < D$FirstSection, mov D$FirstSection ebx
        ; Search for the last Section RVA and adds its RVA Size:
        push ecx
            mov ecx D$eax+IMAGE_SECTION_HEADER.MiscVirtualSizeDis
            ; Some compiler (Watcom-C) may set the RVA to zero. So... :
            If ecx < D$eax+IMAGE_SECTION_HEADER.SizeOfRawDataDis
                mov ecx D$eax+IMAGE_SECTION_HEADER.SizeOfRawDataDis | Align_On_Variable D$DisRvaSectionAlignment ecx
                ; Fix it (just in case this would be needed later...):
                mov D$eax+IMAGE_SECTION_HEADER.MiscVirtualSizeDis ecx
            End_If
            On ebx > D$EndOfLastSection, mov D$EndOfLastSection ebx, edx ecx
            add eax Size_Of_IMAGE_SECTION_HEADER
        pop ecx
    .Loop_Until_Zero ecx

    add edx ebx | Align_On_Variable D$DisRvaSectionAlignment edx | mov D@NewFileLen edx

    lea eax D@TmpfileMem | mov D@TmpfileMem 0
    call 'RosMem.VMemAlloc' eax, edx
    mov D@pMem eax

    mov esi D@hFile | mov edi eax

    ; Copy the PE headers down to (including) 'SectionsHeaders':
    mov ecx D@PESectionStart | sub ecx D@hFile; | rep movsb
    call 'RosMem.FastMemcpy' edi, esi, ecx
    add esi ecx
    add edi ecx

    mov ecx D$DisNumberOfSections | imul ecx SizeOf_SectionsHeaders
    call 'RosMem.FastMemcpy' edi, esi, ecx
    add esi ecx
    add edi ecx

    ; copy all data from the end of the Dos header (After the last SectionsHeaders) untill the 1st section of the pe
    mov ecx D$FirstSection | add ecx D@hFile | sub ecx esi
    call 'RosMem.FastMemcpy' edi, esi, ecx
    add esi ecx
    add edi ecx

    ; Want to skip 'RelocSectionTable', if any:
    call GetPeHeaderFromSection DosHeader, RelocSectionTable, D@hFile, D$DisPeOrigine
    move D@RelocPtr D$eax

    ; Copy all Sections with Memory alignment:
    call GetPeHeaderFromSection DosHeader, SectionsHeaders, D@hFile, D$DisPeOrigine

    mov edx D$DisNumberOfSections
    While D$eax+IMAGE_SECTION_HEADER.VirtualAddressDis <> 0
        mov esi D$eax+IMAGE_SECTION_HEADER.PointerToRawDataDis | add esi D@hFile
        mov edi D$eax+IMAGE_SECTION_HEADER.VirtualAddressDis
        If edi <> D@RelocPtr
            add edi D@pMem
            mov ecx D$eax+IMAGE_SECTION_HEADER.SizeOfRawDataDis | Align_On FUNCTION_ALIGN ecx
            call 'RosMem.FastMemcpy' edi, esi, ecx
        End_If
        add eax Size_Of_IMAGE_SECTION_HEADER | dec edx | jz L2>
    End_While

L2:

    ;call ExchangPointers D@pInput, D@pOutput
    Exchange D@hFile D@pMem
    call 'RosMem.VMemFree' D@pMem

    ; save our new exchanged adress to output
    mov edi D@pFileStart | mov eax D@hFile | mov D$edi eax

    ;and save the end if the user wants
    mov edi D@pFileEnd
    If edi <> 0
        mov eax D@hFile | add eax D@NewFileLen | mov D$edi eax
    End_If

    mov eax D@NewFileLen

EndP
____________________________________________________________________________________________

;;
    This function is a replacemnent of the old GetPeHeader macro

    pRosStub = Pointer to the Main RosAsm stub that creates a file.
               It points to the beginning of a IMAGE_DOS_HEADER structure where RosAsm uses to create PE files.
               Always located at DosHeader
    pSection = Pointer to the section or any Address related to the RosAsm file starting at the structure DosHeader we want to retrieve
    FileStart = Pointer to File Start (MZ Header) of the file loaded in memory
                (either when you load a RosAsm or create a new file or when you are disassemble a new one)
                In general this was a pointer to D$DisPeOrigine in the old GetPeHeader macro
    PETagStart = Pointer to 'PE' Tag of the file loaded in memory
                (either when you load a RosAsm or create a new file or when you are disassemble a new one)
                In general this was a Pointer to D$UserPeStart in the old GetPeHeader macro
;;

Proc GetPeHeaderFromSection:
    Arguments @pRosStub, @pSection, @FileStart, @PETagStart

    mov eax D@pSection | sub eax D@pRosStub | add eax D@PETagStart
    add eax D@FileStart

EndP
____________________________________________________________________________________________
;;
  Allocations of 'SectionsMap', 'RoutingMap', 'SizesMap' (more comments there) Tables
  (All same length as the mapped File):
;;

Proc AllocateDisTables:
    Local @StringMaplen

    call 'RosMem.VMemAlloc' SectionsMap, D$UserPeLen
    call 'RosMem.VMemAlloc' RoutingMap, D$UserPeLen
    call 'RosMem.VMemAlloc' SizesMap, D$UserPeLen

    mov eax D$SectionsMap | add eax D$UserPeLen | mov D$EndOfSectionsMap eax
    mov eax D$RoutingMap | add eax D$UserPeLen | mov D$EndOfRoutingMap eax
    mov eax D$SizesMap | add eax D$UserPeLen | mov D$EndOfSizesMap eax

    If D$StringsMap = 0
        mov eax D$UserPeLen | shl eax 2 | mov D@StringMaplen eax
        call 'RosMem.VMemAlloc' StringsMap, eax
        add eax D@StringMaplen | mov D$EndOfStringsMap eax
    End_If

    ; And evaluate Some disassembly Source:
    ; at this point we don't need to widelly evaluate source. We only need a few bytes to hold
    ; the pre-disassembled data. For now there is no need to allocate all the source code size

    ; 1024 bytes is way more then enough for output small chunks of data untill we finish the whole process
    ; For now there is no need to allocate all the source code size
    ; Be aware that CodeSource is increasing by 8 bytes due to some manipulaton on the Opcode Tables. Review this later
    call 'RosMem.VMemAlloc' SrcEditor.SourceStart, 1024
    mov D$eax CRLF2, D$eax+4 CRLF2 | add D$SrcEditor.SourceStart 8
    mov eax D$SrcEditor.SourceStart | add eax 1024 | mov D$EndOfSourceMemory eax

    ; restore the true length (without the security tail):
    ; it was added at ReloadForDissassembler (Need to review this later)
    sub D$UserPeLen 01000

    call 'RosMem.FastDMemFill' D$SrcEditor.SourceStart, (100*4), CRLF2

    mov eax D$UserPeStart | add D$UserPEStartOfResources eax  ; Switch done...

EndP

HLL_Strings_Table_notes:

;;
  * Create one another paralel Table: 'SymbolsMap'
  
  * Symbol wanted at 'SomeRoom': Set the 'STRINGS' Flag.
  
  * Store the String, zero-ended, in a StringsTable.
  
  * Store the Pointer to the zero-ended String in a 'StringsPointersTable':
    Record: [... / SomeRoom, StringPointer / ...]
  
  'STRINGS' Flag encouted in 'SymbolsMap'
  >>> Search for the 'SomeRoom' Displacement, in the 'StringsPointersTable'
  >>> take the 'StringPointer'.
  
  Length? Why not using directly the String origine? Example the "Functions.api"
  File. Just a Pointer to the Name (>= ' ' ending).
;;
____________________________________________________________________________________________
____________________________________________________________________________________________

[DisImportPtr: ?    DisImportSize: ?]

;;
 Import Section looks like this:

[DirectoryTable:
 LookUpRVA: D$ 03050 TimeDate: 0 ForwarderChain: 0 NameRVA: 03136 AdressRVA: 030A8
 LookUpRVA: D$ 03060 TimeDate: 0 ForwarderChain: 0 NameRVA: 03164 AdressRVA: 030B8
 ...
 LookUp1: (03050:)
;;

[DisDllName: ?   StartOfDisImport: ?    EndOfDisImport: ?   FirstDisImportName: ?
 PointerToDisImportDirectory: ?    PointerToDisImportAddressTable: ?
 DisImportRVA: ?    DisImportFilePointer: ?    LastPointerInOurApiTable: ?
 DllMin: ?    DllMax: ?]

[DisNumberOfFunctions: ?    ApiBuffer: ?    EndOfApiBuffer: ?]

[End_Of_ApiBuffer_String: D$ 0]

CheckImport:

    ;call GetPeHeaderFromSection DosHeader, AppImportSize, D@hFile, D$DisPeOrigine
    GetPeHeader AppImportSize | mov eax D$eax
    If eax = 0
        ;call DisFail
        ret ;jmp DisFail
    End_If
  ; !!! 'AppImportSize' is _NOT_ the size of Import, but the one of the Import
  ; Header only !!! We can't use it for defining the 'ApiBuffer' size !!!
  ; Done at the end, based on the number of found Functions.

    GetPeHeader AppBaseOfImport | mov edx D$eax
    If edx = 0
        call DisFail
        ret
    End_If

    add edx D$UserPeStart
;;

  We first fill all the SectionsMap part of this Tree-like Structure with IMPORTFLAG:

  If either 'Import LookUp Table RVA (OriginalFirstThunk)' or 'Import Addresses Table RVA (FirstThunk)' are zeroed,
  we fill the one by the other, in order to save from no end Checking:
;;


    mov eax edx ; points to Import_Table_Adress
    xor ecx ecx ; our counter of array structures

    ; We need to go through all the array of IMAGE_IMPORT_DESCRIPTOR untill we found the Import Directory Terminator
L0:

    If_And D$eax+IMAGE_IMPORT_DESCRIPTOR.OriginalFirstThunkDis = 0, D$eax+IMAGE_IMPORT_DESCRIPTOR.OriginalFirstThunkDis = 0,
           D$eax+IMAGE_IMPORT_DESCRIPTOR.TimeDateStampDis = 0, D$eax+IMAGE_IMPORT_DESCRIPTOR.ForwarderChainDis = 0,
           D$eax+IMAGE_IMPORT_DESCRIPTOR.Name1Dis = 0, D$eax+IMAGE_IMPORT_DESCRIPTOR.FirstThunkDis = 0
        jmp L1> ; If we found Import Directory Terminator End the Looping
    Else_If D$eax+IMAGE_IMPORT_DESCRIPTOR.OriginalFirstThunkDis = 0
        move D$eax+IMAGE_IMPORT_DESCRIPTOR.OriginalFirstThunkDis D$eax+IMAGE_IMPORT_DESCRIPTOR.FirstThunkDis
    Else_If D$eax+IMAGE_IMPORT_DESCRIPTOR.FirstThunkDis = 0
        move D$eax+IMAGE_IMPORT_DESCRIPTOR.FirstThunkDis D$eax+IMAGE_IMPORT_DESCRIPTOR.OriginalFirstThunkDis
    End_If

    ; Check if it was compiled by VB.
    push edx
        mov edx D$eax+IMAGE_IMPORT_DESCRIPTOR.Name1Dis | add edx D$UserPeStart
        On D$edx = 'MSVB', mov D$CompiledBy 'MSVB'
    pop edx

    add eax Size_Of_IMAGE_IMPORT_DESCRIPTOR
    inc ecx
    jmp L0< ; Jmp Back to the next array of the structure

L1:

    push edx
        mov eax IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24)

        mov edi edx | sub edi D$UserPeStart | add edi D$SectionsMap

        ; Flag all the array of IMAGE_IMPORT_DESCRIPTOR structures including the Import Directory Terminator
        push ecx
            mov ebx ecx
            inc ebx ; include the Import Directory Terminator

            Do
                mov ecx 5 ; each IMAGE_IMPORT_DESCRIPTOR structure contains 5 Dwords
                rep stosd ; fill each structure with IMPORTFLAG (All 5 Dwords)
                dec ebx
            Loop_Until ebx = 0

        pop ecx

        ; now we flag the contents of OriginalFirstThunk (ImportLookUpTable), Name1 , FirstThunk

        ..While ecx <> 0
            call Flag_ImportLookUpTable edx, IMAGE_IMPORT_DESCRIPTOR.OriginalFirstThunkDis
            call Flag_NameRVA edx, IMAGE_IMPORT_DESCRIPTOR.Name1Dis
            call Flag_FirstThunk edx
            dec ecx ; decrease the array counter
            add edx Size_Of_IMAGE_IMPORT_DESCRIPTOR
        ..End_While

    pop edx

;;
  Once done, when we find a Pointer, and see 'IMPORTFLAG' in the relative 'SectionsMap'
  dWord / >>> We have the DLL Name Pointer in the relative 'RoutingMap' dWord and the
  the Pointer to the Function Name in the relative 'UserPeStart' dWord.
  
  Now, we make a Copy of 'DllName.FunctionName' into 'ApiBuffer', and replace all
  Address Table and LookUp Table dWords by Pointers to these new Strings:
  
  Search the Number of Functions, first, in order to guess what size for 'ApiBuffer'.
;;
    push esi, edx

        mov D$DisNumberOfFunctions 0

      ; Pointer to Functions Names Address Table in edx:
L0:     mov esi D$edx+IMAGE_IMPORT_DESCRIPTOR.FirstThunkDis | add esi D$UserPeStart
        While D$esi <> 0
            add esi 4 | inc D$DisNumberOfFunctions
        End_While

        add edx Size_Of_IMAGE_IMPORT_DESCRIPTOR | cmp D$edx+IMAGE_IMPORT_DESCRIPTOR.OriginalFirstThunkDis 0 | jne L0<<

    pop edx, esi

    ; Gte numbers of all possible delayed Import Functions if existant (See CheckDelayImport )
    call GetNumberOfDelayedFunctions
    mov ecx eax

  ; Large estimation: 128 Chars per Function:
    mov eax D$DisNumberOfFunctions | add eax ecx | shl eax 7
    pushad
        push eax
            call 'RosMem.VMemAlloc' ApiBuffer, eax
        pop ecx
        add ecx eax | mov D$EndOfApiBuffer ecx
    popad

  ; Now, fill the ApiBuffer:
    mov edi D$ApiBuffer

    .Do

    mov ebx D$edx+IMAGE_IMPORT_DESCRIPTOR.Name1Dis | add ebx D$UserPeStart    ; Pointer to DLL Name.
    mov esi D$edx+IMAGE_IMPORT_DESCRIPTOR.FirstThunkDis | add esi D$UserPeStart    ; Pointer to Functions Names Address Table.

        While D$esi <> 0

            mov ecx edi
            mov B$edi "'" | inc edi

            ; 'DllName.
            push ebx
                Do | mov al B$ebx | stosb | inc ebx | Loop_Until al = 0
                dec ebx | dec edi

                ; The import can have whatever extension and not only ".dll"
                Do | dec edi | Loop_Until B$edi = '.'
                inc edi ; bypass  the '.'
            pop ebx

            lodsd ; get the value from the IAT (IMAGE_IMPORT_DESCRIPTOR.FirstThunkDis)

            ; Check if it is imported by ordinal or by name.
            Test_If eax 08000_0000 ; Imported by Ordinal &IMAGE_ORDINAL_FLAG
                xor eax 08000_0000
                call WriteEax
            Test_Else
                push ebx
                    mov ebx eax | add ebx D$UserPeStart | add ebx 2
                    ; ....FunctionName'
                    Do
                        mov al B$ebx | stosb | inc ebx
                    Loop_Until al = 0
                    dec edi
                pop ebx
            Test_End

            mov B$edi "'" | inc edi | mov B$edi 0 | inc edi
;;
            ; Overwrite Address Table and LookUp Table dWords by Pointers to 'ApiBuffer':
            mov D$esi-4 ecx ; esi-4 = The IAT content. Copy the address of the dll name to it.
            ; do the same, but copy it to ILT
            mov eax esi
            sub eax D$edx+(4*4)
            add eax D$edx+IMAGE_IMPORT_DESCRIPTOR.OriginalFirstThunkDis
            mov D$eax-4 ecx
;;
            ; Overwrite Address Table and LookUp Table dWords by Pointers to 'ApiBuffer':
            mov D$esi-4 ecx ; esi-4 = The IAT content. Copy the address of the dll name to it.
            ; do the same, but copy it to ILT
            mov eax esi
            sub eax D$edx+IMAGE_IMPORT_DESCRIPTOR.FirstThunkDis
            add eax D$edx+IMAGE_IMPORT_DESCRIPTOR.OriginalFirstThunkDis
            mov D$eax-4 ecx



        End_While

        add edx Size_Of_IMAGE_IMPORT_DESCRIPTOR

    .Loop_Until D$edx = 0

    mov D$End_Of_ApiBuffer_String edi ; to be used in CheckDelayImport

    call KillBlankBytes AppImportSize, IMPORTFLAG
ret
_________________________________________________________

Proc Flag_ImportLookUpTable:
    Argument @Addresse, @Equate ; pointer to the offset to IMAGE_IMPORT_DESCRIPTOR

    pushad

    mov edx D@Addresse
    mov ecx D@Equate
    mov edi D$edx+ecx;IMAGE_IMPORT_DESCRIPTOR.OriginalFirstThunkDis
    If ecx = IMAGE_DELAY_DESCRIPTOR.pINTDis
        sub edi D$DisImageBase
    End_If
    mov ebx edi
    add edi D$SectionsMap | add ebx D$UserPeStart

    .While D$ebx <> 0

        ; flag the Dword
        mov D$edi IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24)

        .Test_If_Not D$ebx 08000_0000 ; If it is imported by name, flag it´s pointers
;;
[IMAGE_IMPORT_BY_NAME:
 Hint: W$ 0
 Name1: B$ 0]
;;
            push edi
                mov eax D$ebx
                .If ecx = IMAGE_DELAY_DESCRIPTOR.pINTDis
                    If D$Delay_grAttrs_RVA = 0
                        sub eax D$DisImageBase
                    End_If
                .End_If

                mov edi eax
                add eax D$UserPeStart
                add edi D$SectionsMap

                add eax 2 ; bypass the 1st Word
                mov W$edi IMPORTFLAG+(IMPORTFLAG shl 8)
                add edi 2

                Do
                    mov B$edi IMPORTFLAG
                    inc edi
                    inc eax
                Loop_Until B$eax = 0 ; Flag the whole null terminated string
                mov B$edi IMPORTFLAG ; Flag the null terminated byte
            pop edi

        .Test_End

        add ebx 4 ; point to the next dword
        add edi 4 ; point to the next dword on the SectionMap
    .End_While

     ; Flag the Null Terminated Dword
     mov D$edi IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24)

    popad

EndP

; the amount of Bound IAT is the same of the IAT, plus the null terminator dword
; eax dword may points to a funtion related to the IMAGE_BOUND_IMPORT_DESCRIPTOR found in BoundIAT_Directory_Structures

Proc Flag_pBoundIAT:
    Argument @Addresse ; pointer to the offset to IMAGE_IMPORT_DESCRIPTOR

    pushad

    mov edx D@Addresse
    mov ecx D$IATCount
    inc ecx ; include the null terminator dword

    mov edi D$edx+IMAGE_DELAY_DESCRIPTOR.pBoundIATDis
    On edi = 0, jmp L1>

    ; In some cases, IMAGE_DELAY_DESCRIPTOR.grAttrsDis can be either 0 or 1. 0 is default,
    ; but it may happens tyo be 1 in windows10 or newer versions of dbghelp. In any case,
    ; we need to subtract DisImageBase to have acess to the proper pointer in the SectionsMap

;    If D$edx+IMAGE_DELAY_DESCRIPTOR.grAttrsDis = 0
 ;       sub edi D$DisImageBase
 ;   End_If
    sub edi D$DisImageBase
    add edi D$SectionsMap


    While ecx <> 0
        mov D$edi IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24)
        add edi 4
        dec ecx
    End_While

L1:
    popad

EndP


; the amount of Bound IAT is the same of the IAT, plus the null terminator dword

Proc Flag_pUnLoadIAT:
    Argument @Addresse ; pointer to the offset to IMAGE_IMPORT_DESCRIPTOR

    pushad

    mov edx D@Addresse
    mov ecx D$IATCount
    inc ecx ; include the null terminator dword

    mov edi D$edx+IMAGE_DELAY_DESCRIPTOR.pUnloadIATDis
    On edi = 0, jmp L1>

    ; In some cases, IMAGE_DELAY_DESCRIPTOR.grAttrsDis can be either 0 or 1. 0 is default,
    ; but it may happens tyo be 1 in windows10 or newer versions of dbghelp. In any case,
    ; we need to subtract DisImageBase to have acess to the proper pointer in the SectionsMap

    ;If D$edx+IMAGE_DELAY_DESCRIPTOR.grAttrsDis = 0
     ;   sub edi D$DisImageBase
    ;End_If

    sub edi D$DisImageBase

    add edi D$SectionsMap

    While ecx <> 0
        mov D$edi IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24)
        add edi 4
        dec ecx
    End_While

L1:
    popad

EndP


Proc Flag_NameRVA:
    Argument @Addresse, @Equate ; pointer to the offset to IMAGE_IMPORT_DESCRIPTOR


    pushad

        mov edx D@Addresse
        mov ecx D@Equate
        mov edi D$edx+ecx;IMAGE_IMPORT_DESCRIPTOR.Name1Dis

        .If edi <> 0

            If ecx = IMAGE_DELAY_DESCRIPTOR.szNameDis
                sub edi D$DisImageBase
            End_If

            mov ebx edi
            add edi D$SectionsMap | add ebx D$UserPeStart

            Do
                mov B$edi IMPORTFLAG
                inc edi
                inc ebx
            Loop_Until B$ebx = 0 ; Flag the whole null terminated string
            mov B$edi IMPORTFLAG ; Flag the null terminated byte

        .End_If

    popad

EndP

Proc Flag_FirstThunk:
    Argument @Addresse ; pointer to the offset to IMAGE_IMPORT_DESCRIPTOR


    pushad


        mov edx D@Addresse
        mov esi D$edx+IMAGE_IMPORT_DESCRIPTOR.OriginalFirstThunkDis
        mov edi D$edx+IMAGE_IMPORT_DESCRIPTOR.FirstThunkDis
        mov eax edi
        mov ebx edi
        add edi D$SectionsMap | add ebx D$UserPeStart

        ; Flag the array of Pointers until we found the Null Terminated Dword
        While D$ebx <> 0
            ; flag the Dword
            mov D$edi IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24)
            add edi 4
            add ebx 4
        End_While

        ; Flag the null terminated Dword
        mov D$edi IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24)

        ; The Import Address Table may be either empty or filled up with any value.
        ; we first recopy the LoockUp Table upon it:

        ; The IAT will be a copy of the Import LookUp Table found from Flag_ImportLookUpTable
        add esi D$UserPeStart | add eax D$UserPeStart
        mov edi eax
        While D$esi <> 0
            movsd
        End_While

    popad

EndP

____________________________________________________________________________________________

____________________________________________________________________________________________
____________________________________________________________________________________________

;;
structures used
[IMAGE_BOUND_IMPORT_DESCRIPTOR:
 TimeDateStamp: D$ 0
 OffsetModuleName: W$ 0
 NumberOfModuleForwarderRefs: W$ 0]

[IMAGE_BOUND_FORWARDER_REF:
 TimeDateStamp: D$ 0
 OffsetModuleName: W$ 0
 Reserved: W$ 0]

;;

KillBound_Import_Directory:

    GetPeHeader PeHeader.DataDirectory.BoundIAT | On D$eax = 0, ret
    mov ecx D$eax+4 ; ecx = BoundIATSize
    On ecx = 0, ret
    mov eax D$eax | mov edi eax | add eax D$UserPeStart
    mov esi eax

    add edi D$SectionsMap; | mov al KILLFLAG | rep stosb

    ; We need to go through all the array of IMAGE_BOUND_IMPORT_DESCRIPTOR until we found the Delay-Load Directory Terminator
L0:

    If_And  D$eax+IMAGE_BOUND_IMPORT_DESCRIPTOR.TimeDateStampDis = 0, W$eax+IMAGE_BOUND_IMPORT_DESCRIPTOR.OffsetModuleNameDis = 0,
            W$eax+IMAGE_BOUND_IMPORT_DESCRIPTOR.NumberOfModuleForwarderRefsDis = 0
        jmp L1> ; Delay-Load Directory Terminator End the Looping
    End_If

    ;mov ecx KILLFLAG+(KILLFLAG shl 8)+(KILLFLAG shl 16)+(KILLFLAG shl 24)
    mov ecx IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24)
    mov D$edi+IMAGE_BOUND_IMPORT_DESCRIPTOR.TimeDateStampDis ecx
    mov W$edi+IMAGE_BOUND_IMPORT_DESCRIPTOR.OffsetModuleNameDis cx
    mov W$edi+IMAGE_BOUND_IMPORT_DESCRIPTOR.NumberOfModuleForwarderRefsDis cx

    ; now we flag the null terminated string
    push ecx
        movzx ecx W$eax+IMAGE_BOUND_IMPORT_DESCRIPTOR.OffsetModuleNameDis
        add ecx esi

        push edi
            mov edi ecx
            sub edi D$UserPeStart
            add edi D$SectionsMap

            Do
                mov B$edi IMPORTFLAG
                inc edi
                inc ecx
            Loop_Until B$ecx = 0 ; Flag the whole null terminated string
            mov B$edi IMPORTFLAG ; Flag the null terminated byte

        pop edi
    pop ecx


    add eax Size_Of_IMAGE_BOUND_IMPORT_DESCRIPTOR
    add edi Size_Of_IMAGE_BOUND_IMPORT_DESCRIPTOR

    ;inc ecx
    jmp L0< ; Jmp Back to the next array of the structure

L1:

    ; Flag the null terminated IMAGE_BOUND_IMPORT_DESCRIPTOR
    mov ecx IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24)
    mov D$edi+IMAGE_BOUND_IMPORT_DESCRIPTOR.TimeDateStampDis ecx
    mov W$edi+IMAGE_BOUND_IMPORT_DESCRIPTOR.OffsetModuleNameDis cx
    mov W$edi+IMAGE_BOUND_IMPORT_DESCRIPTOR.NumberOfModuleForwarderRefsDis cx

ret

____________________________________________________________________________________________

[Delay_grAttrs_RVA: D$ 0]

Proc CheckDelayImport:
    Local @hApiData

;;
    GetPeHeader PeHeader.DataDirectory.DelayID | On D$eax = 0, ret
    mov ecx D$eax+4
    On ecx = 0, ret
    mov eax D$eax | mov edi eax | add eax D$UserPeStart

    add edi D$SectionsMap | mov al IMPORTFLAG | rep stosb
;;

    GetPeHeader PeHeader.DataDirectory.DelayIDSize | mov eax D$eax | On eax = 0, ExitP
    GetPeHeader PeHeader.DataDirectory.DelayID | mov edx D$eax
    If edx = 0
         call DisFail
         ExitP
    End_If
    add edx D$UserPeStart

    mov eax edx ; points to Delay_Import_Address_Table_Structures
    xor ecx ecx ; our counter of array structures

    ; We need to go through all the array of IMAGE_DELAY_DESCRIPTOR until we found the Delay-Load Directory Terminator
L0:

    If_And  D$eax+IMAGE_DELAY_DESCRIPTOR.grAttrsDis = 0, D$eax+IMAGE_DELAY_DESCRIPTOR.szNameDis = 0,
            D$eax+IMAGE_DELAY_DESCRIPTOR.phmodDis = 0, D$eax+IMAGE_DELAY_DESCRIPTOR.pIATDis = 0,
            D$eax+IMAGE_DELAY_DESCRIPTOR.pINTDis = 0, D$eax+IMAGE_DELAY_DESCRIPTOR.pBoundIATDis = 0,
            D$eax+IMAGE_DELAY_DESCRIPTOR.pUnloadIATDis = 0, D$eax+IMAGE_DELAY_DESCRIPTOR.dwTimeStampDis = 0
        jmp L1> ; Delay-Load Directory Terminator End the Looping
    Else_If D$eax+IMAGE_DELAY_DESCRIPTOR.pINTDis = 0
        move D$eax+IMAGE_DELAY_DESCRIPTOR.pINTDis D$eax+IMAGE_DELAY_DESCRIPTOR.pIATDis
    Else_If D$eax+IMAGE_DELAY_DESCRIPTOR.pIATDis = 0
        move D$eax+IMAGE_DELAY_DESCRIPTOR.pIATDis D$eax+IMAGE_DELAY_DESCRIPTOR.pINTDis
    End_If

    ; Check and fix possible attributespointers
    call CheckAttributes_grAttrs eax

    ; Check if it was compiled by VB.
    push edx
        ;mov edx D$eax+IMAGE_IMPORT_DESCRIPTOR.Name1Dis | add edx D$UserPeStart HERE have an error on winremote
        mov edx D$eax+IMAGE_DELAY_DESCRIPTOR.szNameDis | sub edx D$DisImageBase | add edx D$UserPeStart
        ;mov edx D$eax+IMAGE_DELAY_DESCRIPTOR.szNameDis | add edx D$UserPeStart
        On D$edx = 'MSVB', mov D$CompiledBy 'MSVB'
    pop edx

    add eax Size_Of_IMAGE_DELAY_DESCRIPTOR

    inc ecx
    jmp L0< ; Jmp Back to the next array of the structure

L1:

    push edx
        mov eax IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24)

        mov edi edx | sub edi D$UserPeStart | add edi D$SectionsMap

        ; Flag all the array of IMAGE_DELAY_DESCRIPTOR structures including the Delay-Load Directory Terminator
        push ecx
            mov ebx ecx
            inc ebx ; include the Import Directory Terminator

            Do
                mov ecx 8 ; each IMAGE_DELAY_DESCRIPTOR structure contains 8 Dwords
                rep stosd ; fill each structure with IMPORTFLAG (All 8 Dwords)
                dec ebx
            Loop_Until ebx = 0

        pop ecx

        ; now we flag the contents of OriginalFirstThunk (ImportLookUpTable), Name1 , FirstThunk
;;
[IMAGE_DELAY_DESCRIPTOR.grAttrsDis 0 ok
 IMAGE_DELAY_DESCRIPTOR.szNameDis 4 ok
 IMAGE_DELAY_DESCRIPTOR.phmodDis 8 ok
 IMAGE_DELAY_DESCRIPTOR.pIATDis 12 ok
 IMAGE_DELAY_DESCRIPTOR.pINTDis 16 ok
 IMAGE_DELAY_DESCRIPTOR.pBoundIATDis 20
 IMAGE_DELAY_DESCRIPTOR.pUnloadIATDis 24
 IMAGE_DELAY_DESCRIPTOR.dwTimeStampDis 28]
;;
        ..While ecx <> 0
            ;call CheckAttributes_grAttrs edx
            move D$Delay_grAttrs_RVA D$edx+IMAGE_DELAY_DESCRIPTOR.grAttrsDis
            call Flag_NameRVA edx, IMAGE_DELAY_DESCRIPTOR.szNameDis
            ; Flag Module module handle
            call Flag_ModuleHandle edx
            call Flag_pIAT edx
            call Flag_ImportLookUpTable edx, IMAGE_DELAY_DESCRIPTOR.pINTDis
            call Flag_pBoundIAT edx ; IMAGE_DELAY_DESCRIPTOR.pBoundIATDis
            call Flag_pUnLoadIAT edx ; IMAGE_DELAY_DESCRIPTOR.pUnloadIATDis
            dec ecx ; decrease the array counter
            add edx Size_Of_IMAGE_DELAY_DESCRIPTOR
        ..End_While

    pop edx

;;
  Once done, when we find a Pointer, and see 'IMPORTFLAG' in the relative 'SectionsMap'
  dWord / >>> We have the DLL Name Pointer in the relative 'RoutingMap' dWord and the
  the Pointer to the Function Name in the relative 'UserPeStart' dWord.
  
  Now, we make a Copy of 'DllName.FunctionName' into 'ApiBuffer', and replace all
  Address Table and LookUp Table dWords by Pointers to these new Strings:
  
  Search the Number of Functions, first, in order to guess what size for 'ApiBuffer'.
;;
    push esi, edx

        mov D$DisNumberOfFunctions 0

      ; Pointer to Functions Names Address Table in edx:
L0:
        mov esi D$edx+IMAGE_DELAY_DESCRIPTOR.pINTDis | sub esi D$DisImageBase | add esi D$UserPeStart
        While D$esi <> 0
            add esi 4 | inc D$DisNumberOfFunctions
        End_While

        add edx Size_Of_IMAGE_DELAY_DESCRIPTOR | cmp D$edx+IMAGE_DELAY_DESCRIPTOR.pINTDis 0 | jne L0<<

    pop edx, esi


  ; Now, fill the ApiBuffer:
    mov edi D$End_Of_ApiBuffer_String

    .Do

        move D$Delay_grAttrs_RVA D$edx+IMAGE_DELAY_DESCRIPTOR.grAttrsDis
        mov ebx D$edx+IMAGE_DELAY_DESCRIPTOR.szNameDis | sub ebx D$DisImageBase | add ebx D$UserPeStart    ; Pointer to DLL Name.
        mov esi D$edx+IMAGE_DELAY_DESCRIPTOR.pINTDis | sub esi D$DisImageBase | add esi D$UserPeStart    ; Pointer to Functions Names Address Table.

        mov eax D$edx+IMAGE_DELAY_DESCRIPTOR.pIATDis | sub eax D$DisImageBase | add eax D$UserPeStart
        mov ecx esi

        While D$esi <> 0

                ;mov ecx edi
                mov D@hApiData edi
                call WriteDll_FunctionName esi, edi, ebx, &TRUE

                ; Overwrite Address Table and LookUp Table dWords by Pointers to 'ApiBuffer':
                move D$eax D@hApiData
                move D$ecx D@hApiData
                add esi 4
                add eax 4
                add ecx 4

        End_While

        add edx Size_Of_IMAGE_DELAY_DESCRIPTOR

    .Loop_Until D$edx = 0


EndP
____________________________________________________________________________________________

; pointer to the offset to IMAGE_IMPORT_DESCRIPTOR

Proc CheckAttributes_grAttrs:
    Argument @Addresse
    Uses edx, edi, ecx

    mov edx D@Addresse
    mov edi D$edx+IMAGE_DELAY_DESCRIPTOR.grAttrsDis

    .If edi = 1
        mov ecx D$DisImageBase
        On D$edx+IMAGE_DELAY_DESCRIPTOR.szNameDis <> 0, add D$edx+IMAGE_DELAY_DESCRIPTOR.szNameDis ecx
        On D$edx+IMAGE_DELAY_DESCRIPTOR.phmodDis <> 0, add D$edx+IMAGE_DELAY_DESCRIPTOR.phmodDis ecx
        On D$edx+IMAGE_DELAY_DESCRIPTOR.pIATDis <> 0, add D$edx+IMAGE_DELAY_DESCRIPTOR.pIATDis ecx
        On D$edx+IMAGE_DELAY_DESCRIPTOR.pINTDis <> 0, add D$edx+IMAGE_DELAY_DESCRIPTOR.pINTDis ecx
        On D$edx+IMAGE_DELAY_DESCRIPTOR.pBoundIATDis <> 0, add D$edx+IMAGE_DELAY_DESCRIPTOR.pBoundIATDis ecx
        On D$edx+IMAGE_DELAY_DESCRIPTOR.pUnloadIATDis <> 0, add D$edx+IMAGE_DELAY_DESCRIPTOR.pUnloadIATDis ecx
    .End_If

EndP
____________________________________________________________________________________________

Proc WriteDll_FunctionName:
    Arguments @Input, @Output, @DLLName, @IsDelayDescriptor
    uses eax, esi

    mov esi D@Input
    mov edi D@Output
    mov ebx D@DLLName


            mov B$edi "'" | inc edi

            ; 'DllName.
            push ebx
                Do | mov al B$ebx | stosb | inc ebx | Loop_Until al = 0
                dec ebx | dec edi

                ; The import can have whatever extension and not only ".dll"
                Do | dec edi | Loop_Until B$edi = '.'
                inc edi ; bypass  the '.'
            pop ebx

            lodsd ; get the value from the IAT (IMAGE_IMPORT_DESCRIPTOR.FirstThunkDis)

            ; Check if it is imported by ordinal or by name.
            Test_If eax 08000_0000 ; Imported by Ordinal
                xor eax 08000_0000
                call WriteEax
            Test_Else
                push ebx
                    ;mov ebx eax | add ebx D$UserPeStart | add ebx 2
                    mov ebx eax
                    .If D@IsDelayDescriptor = &TRUE
                        If D$Delay_grAttrs_RVA = 0
                            sub ebx D$DisImageBase
                        End_If
                    .End_If
                    add ebx D$UserPeStart
                    add ebx 2

                    ; ....FunctionName'
                    Do
                        mov al B$ebx | stosb | inc ebx
                    Loop_Until al = 0
                    dec edi
                pop ebx
            Test_End

            mov B$edi "'" | inc edi | mov B$edi 0 | inc edi

EndP
____________________________________________________________________________________________

Proc GetNumberOfDelayedFunctions:
    Uses edx, esi

    GetPeHeader PeHeader.DataDirectory.DelayIDSize | mov eax D$eax | On eax = 0, ExitP
    GetPeHeader PeHeader.DataDirectory.DelayID | mov edx D$eax
    If edx = 0
        xor eax eax | ExitP
    End_If


    add edx D$UserPeStart
    xor eax eax

      ; Pointer to Functions Names Address Table in edx:
L0:     ;mov esi D$edx+IMAGE_DELAY_DESCRIPTOR.pINTDis | add esi D$UserPeStart
        ;mov esi D$edx+IMAGE_DELAY_DESCRIPTOR.pINTDis | sub esi D$DisImageBase | add esi D$UserPeStart
        ;mov esi D$edx+IMAGE_DELAY_DESCRIPTOR.pINTDis | add esi D$UserPeStart
        mov esi D$edx+IMAGE_DELAY_DESCRIPTOR.pINTDis

        If D$edx+IMAGE_DELAY_DESCRIPTOR.grAttrsDis = 1
            add esi D$UserPeStart
        Else
            sub esi D$DisImageBase | add esi D$UserPeStart
        End_If

        ;add esi D$UserPeStart

        While D$esi <> 0
            add esi 4 | inc eax
        End_While

        add edx Size_Of_IMAGE_DELAY_DESCRIPTOR | cmp D$edx+IMAGE_DELAY_DESCRIPTOR.pINTDis 0 | jne L0<<

EndP

____________________________________________________________________________________________

Proc Flag_ModuleHandle:
    Argument @Addresse; pointer to the offset to IMAGE_DELAY_DESCRIPTOR
    Uses edx, eax

    mov edx D@Addresse
    mov eax D$edx+IMAGE_DELAY_DESCRIPTOR.phmodDis
    on eax = 0, ExitP
    sub eax D$DisImageBase
    add eax D$SectionsMap
    ; The pointer is only used by Module Handle, we can Kill it
    mov D$eax KILLFLAG+(KILLFLAG shl 8)+(KILLFLAG shl 16)+(KILLFLAG shl 24)

EndP

____________________________________________________________________________________________

[IATCount: D$ 0] ; the amount of IAT (DLL functions) found per Dll. (To be used in Flag_pBoundIAT)

Proc Flag_pIAT:
    Argument @Addresse; pointer to the offset to IMAGE_DELAY_DESCRIPTOR

    pushad

    mov D$IATCount 0

    mov edx D@Addresse
    mov edi D$edx+IMAGE_DELAY_DESCRIPTOR.pIATDis
    sub edi D$DisImageBase
    mov ebx edi
    add edi D$UserPeStart
    add ebx D$SectionsMap

    ;call KIllDelayedFunctions edi, D$DisImageBase, D$UserPeStart, D$UserPeEnd, D$SectionsMap

    ; Replace the Data Existant in pIAt (That are pointers to code) with the data found in IMAGE_IMPORT_DESCRIPTOR.FirstThunkDis

    ; esi must point to ILT
    mov esi D$edx+IMAGE_DELAY_DESCRIPTOR.pINTDis
    sub esi D$DisImageBase
    add esi D$UserPeStart

    Do

        inc D$IATCount
        ; 1st we flag the pointer
        mov D$ebx IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24)
        add ebx 4

        ; Kill the delayed functions
        call KillDelayedFunctions edi, D$DisImageBase, D$UserPeStart, D$UserPeEnd, D$SectionsMap

        mov eax D$esi ; eax = the content of esi (The IAT data)
        If D$Delay_grAttrs_RVA <> 0
            add eax D$DisImageBase
        End_If
        mov D$edi eax
        add esi 4
        add edi 4

    Loop_Until D$esi = 0

    ; and flag the null terminated Dword
    mov D$ebx IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24)

    popad

EndP
____________________________________________________________________________________________

____________________________________________________________________________________________

[ResourcesTypesNumber: ?    DisResourcesOrigine: ?]

; Resources have be loaded by LoadDisResources . We now simply Flag the Resources Section.
; (Only the real Resources -not the whole Section that main contain anything else-).

CheckResources:
    GetPeHeader AppBaseOfRsrc | On D$eax = 0, ret

    mov eax D$eax | add eax D$UserPeStart | mov D$DisResourcesOrigine eax

    call FlagResourceTree eax

    call KillBlankBytes AppBaseOfRsrc, RESOURCESFLAG
ret

;;
  'FlagResourceTree' is a good example of Procedure calling itself, for moving along
  all branches of a tree.
;;

;;
Proc OldFlagResourceTree: ; 'ResourcesStub' For infos. 'NewFlagResourceTree'
    Argument @Pointer
    Local @N
    Uses esi

        mov esi D@Pointer | add esi 12
      ; By Name references:
        lodsw | mov W@N ax
      ; By ID number references:
        lodsw | add W@N ax

        mov ebx esi | sub ebx D$UserPeStart | add ebx D$SectionsMap
        mov D$ebx-16 FOUR_RESOURCESFLAG,
            D$ebx-12 FOUR_RESOURCESFLAG,
            D$ebx-8 FOUR_RESOURCESFLAG,
            D$ebx-4 FOUR_RESOURCESFLAG,
            D$ebx FOUR_RESOURCESFLAG,
            D$ebx+4 FOUR_RESOURCESFLAG

          ; esi now points to the Type/ID/Lang and Displacement dWords pairs.
          ; We Skip the ID and retrieve the Pointer:
L0:         add esi 4 | lodsd

          ; If the Value include the High Bit (example: 0_80000020), this is a node)
          ; No High Bit, this is a leaf.

            .If eax >= 08000_0000
                xor eax 08000_0000 | add eax D$DisResourcesOrigine
                call FlagResourceTree eax

                If W@N > 1
                  ; Flag the next coming Type/ID/Lang and Displacement dWords pair:
                    mov ebx esi | sub ebx D$UserPeStart | add ebx D$SectionsMap
                    mov D$ebx FOUR_RESOURCESFLAG, D$ebx+4 FOUR_RESOURCESFLAG
                    dec W@N | jmp L0<
                End_If

            .Else
              ; Flag the leaf Pointer and size, and then the true Resources Data:
                add eax D$DisResourcesOrigine
                mov edi D$eax, ecx D$eax+4
                add edi D$DisResourcesOrigine
                GetPeHeader AppBaseOfRsrc | sub edi D$eax
                sub edi D$UserPeStart | add edi D$SectionsMap
                mov al RESOURCESFLAG | rep stosb

            .End_If
EndP

;;
____________________________________________________________________________________________
____________________________________________________________________________________________

; Guga proposition:

;;

Resource structures

[IMAGE_RESOURCE_DIRECTORY:
 Characteristics: D$ 0
 TimeDateStamp: D$ 0
 MajorVersion: W$ 0
 MinorVersion: W$ 0
 NumberOfNamedEntries: W$ 0
 NumberOfIdEntries: W$ 0]

[ImgResDir.CharacteristicsDis 0
 ImgResDir.TimeDateStampDis 4
 ImgResDir.MajorVersionDis 8
 ImgResDir.MinorVersionDis 10
 ImgResDir.NumberOfNamedEntriesDis 12
 ImgResDir.NumberOfIdEntriesDis 14]

[Size_Of_IMAGE_RESOURCE_DIRECTORY 16]

; followed by an array of XX IMAGE_RESOURCE_DIRECTORY_ENTRY. The total amount of elements
 on theg array are the sum of NumberOfNamedEntries + NumberOfIdEntries.

[IMAGE_RESOURCE_DIRECTORY_ENTRY:
 Name1: Id: D$ 0
 OffsetToData: D$ 0]
 
 Name1 = This field contains either an integer ID or a pointer to a structure that contains a string name.
         If the high bit (0x80000000) is zero, this field is interpreted as an integer ID.
         Th ID is the type of the resource, such as a dialog, an icon, an bitmap image etc. It can be one of the
         following equates (This member does not allow combination of the equates):
         &RT_CURSOR, &RT_BITMAP, &RT_ICON, &RT_MENU, &RT_DIALOG, &RT_STRING, &RT_FONTDIR, &RT_FONT, &RT_ACCELERATOR,
         &RT_RCDATA, &RT_GROUP_CURSOR, &RT_GROUP_ICON, &RT_MESSAGETABLE, &RT_VERSION, &RT_DLGINCLUDE, &RT_PLUGPLAY,
         &RT_VXD, &RT_ANICURSOR

            Ex.: 05 = the ID of the data resource. It is a dialog (&RT_DIALOG)
 
         If the high bit is nonzero, the lower 31 bits are an offset (relative to the start of the resources)
            to an IMAGE_RESOURCE_DIR_STRING_U structure.
            Ex.: 080000688 = 080000000+DataOffset-IMAGE_RESOURCE_DIRECTORY_ENTRY (The main one, that is the 1st found in the section)
                So, on the example we are at byte 0688 from the start of the resources section.
                At byte 0688 we will have a IMAGE_RESOURCE_DIR_STRING_U structure
            This structure contains a WORD character count, followed by a UNICODE string with the resource name.
            Yes, even PE files intended for non-UNICODE Win32 implementations use UNICODE here.
            To convert the UNICODE string to an ANSI string, use the WideCharToMultiByte function.
                [IMAGE_RESOURCE_DIR_STRING_U:
                    Length1: W$ 0   The length of the string
                    NameString: W$ 0] The unicode string. This string is non null terminated, but an additional word
                                      may be inserted after the string to make next field start on a dword boundary.

OffsetToData = This field is either an offset to another resource directory or a pointer to information about
               a specific resource instance.
               
               If the high bit (0x80000000) is set, this directory entry refers to a subdirectory.
                The lower 31 bits are an offset (relative to the start of the resources) to another IMAGE_RESOURCE_DIRECTORY.
                Ex.: 080000468 = 080000000+DataOffset-IMAGE_RESOURCE_DIRECTORY_ENTRY (The main one, that is the 1st found in the section)
                So, on the example we are at byte 0468 from the start of the resources section.
                At byte 0468 we will have another IMAGE_RESOURCE_DIRECTORY structure
               
               If the high bit isn't set, the lower 31 bits point to an IMAGE_RESOURCE_DATA_ENTRY structure.
               This is called as "leaf node".
                Ex.: 0EA0 = DataOffset-IMAGE_RESOURCE_DIRECTORY_ENTRY (The main one, that is the 1st found in the section)
                     At byte 0EA0 we will have an IMAGE_RESOURCE_DATA_ENTRY structure
                The IMAGE_RESOURCE_DATA_ENTRY structure contains the location of the resource's raw data, its size, and its code page.
                    [IMAGE_RESOURCE_DATA_ENTRY:
                        OffsetToData: D$ 0
                        Size1: D$ 0
                        CodePage: D$ 0
                        Reserved: D$ 0]

                OffsetToData = location of the actual resource data. Since this information is used primarily
                               by functions once the application has been loaded,
                               it makes more sense to make the OffsetToData field a relative virtual address.

                                This is precisely the case.
               
                                Interestingly enough, all other offsets, such as pointers from directory entries
                                to other directories, are offsets relative to the location of the root node.
                                Ex.: 0E1608 = DataOffset-ImageBase (The start of thge PE file)
               
                Size1 = size of the actual resource data.
               
                CodePage = Code page is the traditional IBM term used for a specific character encoding table:
                           a mapping in which a sequence of bits, usually a single octet representing integer values
                           0 through 255, is associated with a specific character. IBM and Microsoft often allocate a
                           code page number to a character set even if that charset is better known by another name.

                           Whilst the term code page originated from IBM's EBCDIC-based mainframe systems, the term is
                           most commonly associated with the IBM PC code pages. Microsoft, a maker of PC operating systems,
                           refers to these code pages as OEM code pages, and supplements them with its own "ANSI" code pages.

                           Most well-known code pages, excluding those for the CJK languages and Vietnamese, represent character
                           sets that fit in 8 bits and don't involve anything that can't be represented by mapping each code to a
                           simple bitmap, such as combining characters, complex scripts, etc.

                           The text mode of standard (VGA compatible) PC graphics hardware is built around using an 8 bit
                           code page, though it is possible to use two at once with some color depth sacrifice, and up to
                           8 may be stored in the display adaptor for easy switching).
                           
                           There were a selection of code pages that could be loaded into such hardware.
                           
                           However, it is now commonplace for operating system vendors to provide their own character encoding
                           and rendering systems that run in a graphics mode and bypass this system entirely.
                           
                           The character encodings used by these graphical systems (particularly Windows) are sometimes
                           called code pages as well.
                           
                            - Relationship to ASCII. -
                           The basis of the IBM PC code pages is ASCII, a 7-bit code representing 128 characters and control
                           codes. In the past, 8-bit extensions to the ASCII code often either set the top bit to zero,
                           or used it as a parity bit in network data transmissions.
                           When this bit was instead made available for representing character data, another 128 characters
                           and control codes could be represented. IBM used this extended range to encode characters used
                           by various languages.
                           No formal standard existed for these 'extended character sets'; IBM merely referred to the variants
                           as code pages, as it had always done for variants of EBCDIC encodings.
               
                            - IBM PC (OEM) code pages -

                            These code pages are most often used under MS-DOS-like operating systems;
                            they include a lot of box drawing characters. Since the original IBM PC code page (number 437)
                            was not really designed for international use, several incompatible variants emerged.
                            Microsoft refers to these as the OEM code pages. Examples include:

                                * 437 — The original IBM PC code page
                                * 737 — Greek
                                * 850 — "Multilingual (Latin-1)" (Western European languages)
                                * 852 — "Slavic (Latin-2)" (Eastern European languages)
                                * 855 — Cyrillic
                                * 857 — Turkish
                                * 858 — "Multilingual" with euro symbol
                                * 860 — Portuguese
                                * 861 — Icelandic
                                * 863 — French Canadian
                                * 865 — Nordic
                                * 866 — Cyrillic
                                * 869 — Greek

                            - Other code pages of note -

                                * 10000 — Macintosh Roman encoding (followed by several other Mac character sets)
                                * 10007 — Macintosh Cyrillic encoding
                                * 10029 — Macintosh Central European encoding
                                * 932 — Supports Japanese
                                * 936 — GBK Supports Simplified Chinese
                                * 949 — Supports Korean
                                * 950 — Supports Traditional Chinese
                                * 1200 — UCS-2LE Unicode little-endian
                                * 1201 — UCS-2BE Unicode big-endian
                                * 65001 — UTF-8 Unicode
                                * ASMO449+ — Supports Arabic

                            In modern applications, operating systems and programming languages, the IBM code pages
                            have been rendered obsolete by newer & better international standards, such as ISO 8859-1
                            and Unicode.

                            - Windows (ANSI) code pages -

                            Microsoft defined a number of code pages known as the ANSI code pages (as the first one, 1252
                            was based on an ansi draft of what became ISO 8859-1). Code page 1252 is built on ISO 8859-1
                            but uses the range 0x80-0x9F for extra printable characters rather than the C1 control codes
                            used in ISO-8859-1.
                            Some of the others are based in part on other parts of ISO 8859 but often rearranged to make
                            them closer to 1252.

                                * 1250 — East European Latin
                                * 1251 — Cyrillic
                                * 1252 — West European Latin
                                * 1253 — Greek
                                * 1254 — Turkish
                                * 1255 — Hebrew
                                * 1256 — Arabic
                                * 1257 — Baltic
                                * 1258 — Vietnamese

                Reserved = Reserved data. Do not use.
;;

;;
  'FlagResourceTree' is a good example of Procedure calling itself, for moving along
  all branches of a tree.
;;

; IMAGE_RESOURCE_DIRECTORY structure
;;
[ImgResDir.CharacteristicsDis 0
 ImgResDir.TimeDateStampDis 4
 ImgResDir.MajorVersionDis 8
 ImgResDir.MinorVersionDis 10
 ImgResDir.NumberOfNamedEntriesDis 12
 ImgResDir.NumberOfIdEntriesDis 14]
;;
;[Size_Of_IMAGE_RESOURCE_DIRECTORY 16]

; IMAGE_RESOURCE_DIRECTORY_ENTRY structure

;;
[ImgResDirEntry.Name1Dis 0
 ImgResDirEntry.OffsetToDataDis 4]
;;
;[Size_Of_IMAGE_RESOURCE_DIRECTORY_ENTRY 8]

; IMAGE_RESOURCE_DIR_STRING_U structure

;[ImgResDirStringU.Length1Dis 0]
; ImgResDirStringU.NameString the size of the unicode string depends of the value of Length1

; IMAGE_RESOURCE_DATA_ENTRY structure
;;
[ImgResDataEntry.OffsetToDataDis 0
 ImgResDataEntry.Size1Dis 4
 ImgResDataEntry.CodePageDis 8
 ImgResDataEntry.ReservedDis 12]
;;
;[Size_Of_IMAGE_RESOURCE_DATA_ENTRY 16]

Proc FlagResourceTree: ; 'ResourcesStub' For infos.
    Argument @Pointer
    Local @Array
    Uses esi, ebx, eax

    mov esi D@Pointer, eax 0

    push esi
      ; add ImgResDir.NumberOfNamedEntries to ImgResDir.NumberOfIdEntries
      ; and copy the result to N:
        add esi ImgResDir.NumberOfNamedEntriesDis
        lodsw | mov D@Array eax
        lodsw | add D@Array eax
    pop esi

    ; now we flag all IMAGE_RESOURCE_DIRECTORY
    mov ebx esi | sub ebx D$UserPeStart | add ebx D$SectionsMap
    mov eax RESOURCESFLAG+(RESOURCESFLAG shl 8)+(RESOURCESFLAG shl 16)+(RESOURCESFLAG shl 24)
    mov D$ebx+ImgResDir.CharacteristicsDis eax, D$ebx+ImgResDir.TimeDateStampDis eax,
    W$ebx+ImgResDir.MajorVersionDis ax, W$ebx+ImgResDir.MinorVersionDis ax,
    W$ebx+ImgResDir.NumberOfNamedEntriesDis ax, W$ebx+ImgResDir.NumberOfIdEntriesDis ax

    ; esi and ebx now points to the IMAGE_RESOURCE_DIRECTORY_ENTRY.
    add esi Size_Of_IMAGE_RESOURCE_DIRECTORY
    add ebx Size_Of_IMAGE_RESOURCE_DIRECTORY

          ; We need to see if we have a Unicode String Name or a ID
L0:         lodsd ; load the name ID to eax
            ; flag the Name1Dis member
            mov D$ebx+ImgResDirEntry.Name1Dis RESOURCESFLAG+(RESOURCESFLAG shl 8)+(RESOURCESFLAG shl 16)+(RESOURCESFLAG shl 24)
            ;add ebx ImgResDirEntry.OffsetToDataDis ; update ebx to it points to the offsettodata in the sectionmap

            Test_If eax 08000_0000 ; If it is a named ID, flag all the IMAGE_RESOURCE_DIR_STRING_U structure
                xor eax 08000_0000
                add eax D$DisResourcesOrigine ; eax is now at IMAGE_RESOURCE_DIR_STRING_U
                movzx ecx W$eax ; ecx now contains the lenght of our unicode string
                sub eax D$userpestart ; let´s point it to the proper location
                add eax D$SectionsMap ; in the section map
                ; flag the lenght member
                mov W$eax+ImgResDirStringU.Length1Dis RESOURCESFLAG+(RESOURCESFLAG shl 8)
                add eax 2 ; points to the begginning of the unicode string
                ; flag the unicode string
                mov edi eax
                mov ax RESOURCESFLAG+(RESOURCESFLAG shl 8) | rep stosw
            Test_End

            ; Now, load the OffsetToData and save it´s value at eax
            lodsd
            ; flag the OffsetToDataDis member
            mov D$ebx+ImgResDirEntry.OffsetToDataDis RESOURCESFLAG+(RESOURCESFLAG shl 8)+(RESOURCESFLAG shl 16)+(RESOURCESFLAG shl 24)
            add ebx Size_Of_IMAGE_RESOURCE_DIRECTORY_ENTRY ; update ebx

            .Test_If eax 08000_0000 ; If the high bit (0x80000000) is set this is a node
                xor eax 08000_0000 | add eax D$DisResourcesOrigine
                call FlagResourceTree eax

                If D@Array > 1
                  ; let´s flag the rest of the array IMAGE_RESOURCE_DIRECTORY_ENTRY.
                    dec D@Array | jmp L0<<
                End_If

            .Test_Else ; If the high bit (0x80000000) is not set this is a leaf
                ; Flag all the IMAGE_RESOURCE_DATA_ENTRY and their internal pointers
                add eax D$DisResourcesOrigine
                mov ebx eax
                sub ebx D$UserPeStart
                add ebx D$SectionsMap

                mov D$ebx+ImgResDataEntry.OffsetToDataDis RESOURCESFLAG+(RESOURCESFLAG shl 8)+(RESOURCESFLAG shl 16)+(RESOURCESFLAG shl 24)
                mov D$ebx+ImgResDataEntry.Size1Dis RESOURCESFLAG+(RESOURCESFLAG shl 8)+(RESOURCESFLAG shl 16)+(RESOURCESFLAG shl 24)
                mov D$ebx+ImgResDataEntry.CodePageDis RESOURCESFLAG+(RESOURCESFLAG shl 8)+(RESOURCESFLAG shl 16)+(RESOURCESFLAG shl 24)
                mov D$ebx+ImgResDataEntry.ReservedDis RESOURCESFLAG+(RESOURCESFLAG shl 8)+(RESOURCESFLAG shl 16)+(RESOURCESFLAG shl 24)

                ; flag the data contents
                mov edi D$eax+ImgResDataEntry.OffsetToDataDis
                mov ecx D$eax+ImgResDataEntry.Size1Dis
                add edi D$SectionsMap; edi points to the offset of the data in the sectinosmap
                mov al RESOURCESFLAG | rep stosb

            .Test_End
EndP

____________________________________________________________________________________________
____________________________________________________________________________________________

;;
 If no Virtual Data Section is found, the Application is allowed (RosAsm works like
 this, and many other Compilers), to consider as Virtual (uninitialized) Data the
 room left between the End of Data and the Virtual End of .Data section. In
 'SectionsHeaders', this is the difference between the first dWord (after the name)
 and the third dWord.

 Here, if we find no Virtual Data Section, we simply exit and let in the Values
 defined in upper 'ReadDataSection'.
;;

[VirtualIsRunable: ?]

Proc CheckVirtualData:
    GetPeHeader SectionsHeaders | mov ecx D$DisNumberOfSections

;L0:
    .While ecx <> 0
        push ecx

        test D$eax+SECTION_FLAG &IMAGE_SCN_CNT_UNINITIALIZED_DATA | jz L3>
            test D$eax+SECTION_FLAG &IMAGE_SCN_MEM_READ | jz L3>
                test D$eax+SECTION_FLAG &IMAGE_SCN_MEM_WRITE | jz L3>
                    Test_If D$eax &IMAGE_SCN_MEM_EXECUTE; | jz L2>
                        mov B$VirtualIsRunable &TRUE            ; See this pb later.
                    Test_End
            ; Regular Virtual Data Section found. Check the Bytes in 'SectionMap':
;L2:
            mov ebx D$eax+SECTION_RVA | add ebx D$SectionsMap
            mov edi D$SectionsMap | add edi D$eax+SECTION_RVA
            mov edx edi | add edx D$eax+SECTION_FILESIZE
            push edi
                While edi < edx | mov B$edi VIRTUALFLAG | inc edi | End_While
            pop edi
            ; Force the First Virtual Byte EVOCATED:
            sub edi D$SectionsMap | add edi D$RoutingMap | mov B$edi EVOCATED

L3:     pop ecx
        add eax SECTIONHEADERSIZE; | loop L0<
        dec ecx
    .End_While
;ret
EndP

Proc CheckExtendedVirtual:
    GetPeHeader SectionsHeaders | mov ecx D$DisNumberOfSections

    .While ecx <> 0
;L0:
        push ecx

        If D$eax+SECTION_RVA = 0
            mov D$eax+SECTION_RVASIZE 0 | jmp L3>>
        Else_If D$eax+SECTION_RVASIZE = 0
            mov D$eax+SECTION_RVA 0 | jmp L3>>
        End_If

        mov ecx D$eax+SECTION_RVASIZE, ebx D$eax+SECTION_FILESIZE
        Align_On_Variable D$DisRvaSectionAlignment ecx
        Align_On_Variable D$DisFileSectionAlignment ebx
        .If ecx > ebx
            Test_If D$eax+SECTION_FLAG &IMAGE_SCN_MEM_EXECUTE; | jz L2>
                mov B$VirtualIsRunable &TRUE            ; See this pb later.
            Test_End
;L2:
            mov edi D$SectionsMap | add edi D$eax+SECTION_RVA | add edi D$eax+SECTION_FILESIZE
            ; Don't touch Reloc and DebugInfo:
            If B$edi <> KILLFLAG
                ; Force the First Virtual Byte EVOCATED:
                mov edx edi | sub edx D$SectionsMap | add edx D$RoutingMap | mov B$edx EVOCATED

                push eax
                    mov ecx D$eax+SECTION_RVASIZE
                    Align_On_Variable D$DisRvaSectionAlignment ecx
                    sub ecx ebx | mov al VIRTUALFLAG | rep stosb
                pop eax
            End_If
        .End_If

L3:
        pop ecx

        add eax SECTIONHEADERSIZE; | cmp D$eax+SECTION_RVA 0 | ja L0<<
        dec ecx
    .End_While
;ret
EndP
____________________________________________________________________________________________

[NumberOfDisExportedFunctions: ?    DisExportFunctionsPointers: ?
 DisExportNamesPointers: ?    DisExportInside: ?    DisExportOrdinal: ?]

; 'ExportSectionComments'.

[NumberOfForwardedExport: ?]

[ForwardedMessage: '     ', Forwarded: "Forwarded Exports found in this Module. 
   
 RosAsm Assembler does not assume this method.    
 The rebuilt Module will therefore not work
 like the original (missing Functions).", 0]
;;
[IMAGE_EXPORT_DIRECTORY.CharacteristicsDis 0
 IMAGE_EXPORT_DIRECTORY.TimeDateStampDis 4
 IMAGE_EXPORT_DIRECTORY.MajorVersionDis 8
 IMAGE_EXPORT_DIRECTORY.MinorVersionDis 10
 IMAGE_EXPORT_DIRECTORY.nNameDis 12
 IMAGE_EXPORT_DIRECTORY.nBaseDis 16
 IMAGE_EXPORT_DIRECTORY.NumberOfFunctionsDis 20
 IMAGE_EXPORT_DIRECTORY.NumberOfNamesDis 24
 IMAGE_EXPORT_DIRECTORY.AddressOfFunctionsDis 28
 IMAGE_EXPORT_DIRECTORY.AddressOfNamesDis 32
 IMAGE_EXPORT_DIRECTORY.AddressOfNameOrdinalsDis 36]
 
 IMAGE_DATA_DIRECTORY
;;
; Updated in 10/11/2019

Proc CheckExport:
    Local @NumberOfForwardedExport
    Uses edx, ecx, edi, ebx, esi

    GetPeHeader SectionTable | On D$eax = 0, ExitP

    mov D@NumberOfForwardedExport 0

    push eax
        mov edi D$eax+IMAGE_DATA_DIRECTORY.VirtualAddressDis
        mov ecx D$eax+IMAGE_DATA_DIRECTORY.isizeDis
        mov al EXPORTFLAG
        add edi D$SectionsMap | rep stosb
    pop eax

    mov edx D$eax+IMAGE_DATA_DIRECTORY.VirtualAddressDis | add edx D$UserPeStart
    mov eax D$edx+IMAGE_EXPORT_DIRECTORY.NumberOfFunctionsDis

    If D$edx+IMAGE_EXPORT_DIRECTORY.NumberOfNamesDis > eax
        mov eax D$edx+IMAGE_EXPORT_DIRECTORY.NumberOfNamesDis
    End_If

    mov D$NumberOfDisExportedFunctions eax

    ; 0476 = 1142 in wsock32.dll !!!   04B  Forwarded Functions (forwarded to other DLLs) !!!

    If D$NumberOfDisExportedFunctions = 0
        call KillBlankBytes SectionTable, EXPORTFLAG
        ExitP
    End_If

    mov eax D$edx+IMAGE_EXPORT_DIRECTORY.AddressOfFunctionsDis | add eax D$UserPeStart | mov D$DisExportFunctionsPointers eax
    mov eax D$edx+IMAGE_EXPORT_DIRECTORY.AddressOfNamesDis | add eax D$UserPeStart | mov D$DisExportNamesPointers eax
    mov eax D$edx+IMAGE_EXPORT_DIRECTORY.AddressOfNameOrdinalsDis | add eax D$UserPeStart | mov D$DisExportOrdinal eax

    ; Mark the Exported Functions as Nodes in the Code Routing Table:
    mov esi D$DisExportFunctionsPointers
    mov ecx D$NumberOfDisExportedFunctions

    .Do
        lodsd
        .If eax <> 0
            add eax D$SectionsMap
            If B$eax = EXPORTFLAG
                inc D@NumberOfForwardedExport
            Else
                sub eax D$SectionsMap | add eax D$RoutingMap
                or B$eax NODE+INSTRUCTION+EXPORTNODE+ACCESSED+EVOCATED+PUSH_EBP+LABEL
                sub eax D$RoutingMap | add eax D$SectionsMap | mov B$eax CODEFLAG
            End_If
        .End_If

        dec ecx
    .Loop_Until ecx = 0

    If D@NumberOfForwardedExport <> 0

        mov edi ForwardedMessage
        C_call 'FastCRT.FormatStr' edi, { B$ "%d %s", 0}, D@NumberOfForwardedExport, Forwarded
        add eax edi | mov B$eax 0
        call 'USER32.MessageBoxA', 0, ForwardedMessage, {B$ ' Warning', 0}, 0

    End_If

EndP
____________________________________________________________________________________________

;;
  The 'KILLFLAG' is simply for _not_ analysing these Sections that are no use for
  the Disassembling Process.
;;

; FirstSection variable is the size of the 1st section found and it was retrieved in ReAlignPE

Proc KillPeHeader:
    Arguments @pSectionMap, @BufferLenght

    ;call 'RosMem.FastMemFill' D$SectionsMap, D$FirstSection, KILLFLAG
    call 'RosMem.FastMemFill' D@pSectionMap, D@BufferLenght, KILLFLAG

EndP

____________________________________________________________________________________________

____________________________________________________________________________________________

Proc KillBlankBytes:
    Arguments @OptionalHeaderTable, @FLAG

        mov eax D@OptionalHeaderTable, esi D$eax, ecx D$eax+4
        Align_On_Variable D$DisRvaSectionAlignment ecx

        add esi D$UserPeStart | mov edx esi | add edx ecx
        mov ebx esi | sub ebx D$UserPeStart | add ebx D$SectionsMap

        While esi < edx
            On ebx >= D$EndOfSectionsMap, ExitP

            If B$ebx = 0
                On B$esi <> 0, ExitP
            End_If
            inc esi | inc ebx
        End_While

      ; OK. Only blank Bytes found, other than, for example, the normal Export Data:
        mov eax D@OptionalHeaderTable, esi D$eax, ecx D$eax+4
        Align_On_Variable D$DisRvaSectionAlignment ecx

        add esi D$UserPeStart | mov edx esi | add edx ecx
        mov ebx esi | sub ebx D$UserPeStart | add ebx D$SectionsMap

        While esi < edx
            On B$ebx = 0, mov B$ebx KILLFLAG
            inc esi | inc ebx
        End_While
EndP
____________________________________________________________________________________________


KillSectionsExtensions:
    GetPeHeader SectionsHeaders | mov esi eax

    mov ecx D$DisNumberOfSections

    .While ecx <> 0
;L0:
    push ecx
        mov edi D$esi+SECTION_RVA | add edi D$SectionsMap
        mov ecx D$esi+SECTION_RVASIZE
        mov eax D$esi+SECTION_FILESIZE
        On ecx > eax, mov eax ecx
        Align_On_Variable D$DisFileSectionAlignment eax
        mov ecx eax
        Align_On_Variable D$DisRvaSectionAlignment ecx
        sub ecx eax | jz L2>

            add edi eax | mov al KILLFLAG | rep stosb
L2: pop ecx

        add esi SECTIONHEADERSIZE; | loop L0<
        dec ecx
    .End_While
ret
____________________________________________________________________________________________

[DisFailText: 'Failure of Disassembly', 0]
[SilentMap: ?]

Proc DisFail:
    call CloseDisProgressBar

    ;VirtualFree D$UserPeStart, D$TruthAsciiTable, D$ApiBuffer
    call 'RosMem.VMemFree' D$TruthAsciiTable | mov D$TruthAsciiTable 0
    call 'RosMem.VMemFree' D$ApiBuffer | mov D$ApiBuffer 0
    call 'RosMem.VMemFree' D$UserPeStart | mov D$UserPeStart 0
    call 'RosMem.VMemFree' D$SrcEditor.SourceStart | mov D$SrcEditor.SourceStart 0
    call 'RosMem.VMemFree' D$SectionsMap | mov D$SectionsMap 0
    call 'RosMem.VMemFree' D$RoutingMap | mov D$RoutingMap 0
    call 'RosMem.VMemFree' D$SizesMap | mov D$SizesMap 0
    call 'RosMem.VMemFree' D$StringsMap | mov D$StringsMap 0
    call 'RosMem.VMemFree' D$JmpTableMap | mov D$JmpTableMap 0

    mov B$Disassembling &FALSE
    If B$SilentMap = &FALSE
        mov eax DisFailText | call MessageBox
    End_If
    mov B$SilentMap &FALSE

;L0: mov ebx, esp | cmp ebx, D$OldStackPointer | jnb L1>
 ;       pop ebx | jmp L0<
;L1:

    ;Ros_FindRestoredStack
    call StartNewFile
;ret
EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

[SubEdi6 | On B$WithCommentedHexa = &FALSE, call SubEdi6IfNoComment]

;;
 Try a minimal organisation of Jcc Instructions writing, under the form of:

 > cmp eax 2 | je K2<

 In case "Cmp eax 2" is followed by comments (either "Code0407050" or Commented
 Hexa Code), we abort the attempt:
;;

SubEdi6IfNoComment:
    push ebx
        mov ebx edi | sub ebx 7
        While B$ebx >= ' '
            dec ebx | On B$ebx = ';', jmp L9>
        End_While
        sub edi 6
L9: pop ebx
ret
____________________________________________________________________________________________

; The main Passes Analyzes of Disassembly.
____________________________________________________________________________________________

[DisEndOfChunk: ?]
[DisCodeDisplacement: ?    DisCodeBytes: ?]
[NewAccessedLocations: ?]

[TestLastLocation: ?  TestLastLineLocation: ?]
[MovInstruction: &FALSE]

; Updated in 10/11/2019
; See DisassemblingAttempt

Proc DisassembleForCodeRouting:
    Uses ecx, edx, esi, edi, ebx

    ..Do
        mov edi D$SrcEditor.SourceStart, esi D$UserPeStart
        add esi D$FirstSection
        mov D$NewAccessedLocations &FALSE, D$LastCodeRef 0

        NextDisLine

        .Do
            ; only full disassemble it after all passes are over
            mov edi D$SrcEditor.SourceStart ; added in 10/11/2019

            mov B$DisFlag 0, D$SegmentOverride 0, B$AddressSizeOverride 0
            mov B$OperandSizeOverride 0, W$DisSizeMarker 'D$'
            mov B$DisCodeDisplacement &FALSE, B$EscapePrefix &FALSE
            mov B$CALLInstruction &FALSE, B$LeaInstruction &FALSE
            mov D$UnLikelyCode 0 ; added in 10/11/2019
            ;mov D$GoodEffectiveAddressFromModRm &TRUE ; added in 10/11/2019. Note from 24/08/2020. Not used yet. Check if a flag of this will be usefull
            mov D$Prefixes 0 ; added in 10/11/2019

            ; Parse onlyCODEFLAGed (in SectionsMap) and ACCESSED (in RoutingMap) Locations:
L1:         mov eax esi | sub eax D$UserPestart | add eax D$SectionsMap
            Test B$eax CODEFLAG | jnz L2>
                inc esi | On esi = D$UserPeEnd, jmp L9>>
                jmp L1<

L2:         sub eax D$SectionsMap | add eax D$RoutingMap
            test B$eax ACCESSED | jnz L3>
                inc esi | On esi = D$UserPeEnd, jmp L9>>
                jmp L1<

            ; Call for the Disassembly Routines:
L3:         or B$eax INSTRUCTION

            mov D$TestLastLineLocation esi, D$TestLastLocation esi
            call DecodeOpCode esi, edi
            ;movzx eax B$esi

            ;mov D$TestLastLineLocation esi, D$TestLastLocation esi

            ;inc esi | call D$DisOp1+eax*4

            ; Loop immediately in case of simple Prefix:
            While B$DisFlag = DISDONE
                mov D$TestLastLocation esi
                call DecodeOpCode esi, edi
                ;movzx eax B$esi | inc esi | call D$DisOp1+eax*4
            End_While

            mov eax D$TestLastLineLocation | sub eax D$UserPeStart | add eax D$DisImageBase

            ; Clear any LABEL from inside the valid parsed Code:
            mov eax D$TestLastLineLocation, edx esi | inc eax
            sub eax D$UserPeStart | add eax D$RoutingMap
            sub edx D$UserPeStart | add edx D$RoutingMap

            Do
                If eax >= D$EndOfRoutingMap
                    jmp L4>>
                End_If

                and B$eax (not LABEL)
                If B$LastDisassemblyRoutingPass = &TRUE
                    and B$eax (not LABEL+INSTRUCTION+EVOCATED+NODE)
                End_If
                inc eax
            Loop_Until eax >= edx

            ; If a CALL or a JMP was Disassembed, the decoding Routines return this Flag set on.
            ; We mark the RoutingMap's according Byte as a new Entry Point:
            ..If B$CALLInstruction = &TRUE
                mov B$CALLInstruction &FALSE

                If B$EscapePrefix <> &TRUE
                    mov eax D$TestLastLocation
                    On B$eax = 0E8, call IsItNoReturnCall  ; OpE8
                End_If

                mov eax D$LastCodeRef
                sub eax D$DisImageBase | add eax D$SectionsMap
                If_And eax >= D$SectionsMap, eax < D$EndOfSectionsMap
                     .Test_If_Not B$eax VIRTUALFLAG+IMPORTFLAG+RESOURCESFLAG+EXPORTFLAG+DATAFLAG
                        mov B$eax CODEFLAG
                        sub eax D$SectionsMap | add eax D$RoutingMap
                        Test_If_Not B$eax ACCESSED
                            mov B$NewAccessedLocations &TRUE
                        Test_End
                        or B$eax NODE+INSTRUCTION+ACCESSED+EVOCATED+LABEL
                    .Test_End
                End_If
            ..End_If

            ; CHUNKEND Flag marks the first Byte *after* a RET or a JMP:
            ; Updated in 10/11/2019
L4:
            If esi >= D$UserPeEnd
                mov B$NewAccessedLocations 0
                jmp L9>>
            End_If

            mov eax esi | sub eax D$UserPeStart | add eax D$RoutingMap
            If B$DisEndOfChunk = &TRUE
                or B$eax CHUNKEND | dec eax | mov B$DisEndOfChunk &FALSE
            End_If

            ; Now Flaged *backward* 'ACCESSED' the Bytes of the new disassembled Instruction,
            ; including the very first Byte of the new coming Instruction, if this one is
            ; not a CHUNKEND (we have 'dec eax' up there in such cases):
            Test_If_Not B$eax ACCESSED
                mov D$NewAccessedLocations &TRUE
            Test_end
            mov ecx D$TestLastLineLocation | sub ecx D$UserPeStart | add ecx D$RoutingMap

            Do
                or B$eax ACCESSED
                mov ebx eax | sub ebx D$RoutingMap | add ebx D$SectionsMap

                Test_If_Not B$ebx VIRTUALFLAG+IMPORTFLAG+RESOURCESFLAG+EXPORTFLAG+DATAFLAG
                    mov B$ebx CODEFLAG
                Test_End
                dec eax
            Loop_Until eax < ecx

            ; Adjust the ProgressBar is wanted:
            call AdjustDisPBPos D$hDisProgress, esi, D$DisBarStep, NextDisBarPos

        .Loop_Until esi >= D$UserPeEnd
        ; Loop it all until no more new accessed Code Chunks are found:
L9:
        mov D$NextDisBarPos 0
        ; map
    ..Loop_Until B$NewAccessedLocations <> &TRUE

EndP

____________________________________________________________________________________________

IsItNoReturnCall:
  ; Escape, if the pointed Byte is already flaged valid Code, by some Code Reference:
    mov eax esi | sub eax D$UserPeStart | add eax D$RoutingMap
    test B$eax LABEL | jz L1>
        sub eax D$RoutingMap | add eax D$SectionsMap
        On B$eax = CODEFLAG, ret
;sub eax D$SectionsMap | add eax D$DisImageBase | On eax = 040188B, mov B$TestNow 1
L1: push esi, edi
        push D$DisEndOfChunk, D$LastCodeRef
            lea eax D$esi+50
            mov B$StopAtCall &TRUE
                call IsItCode esi, eax, 0
            mov B$StopAtCall &FALSE
        pop D$LastCodeRef, D$DisEndOfChunk
    pop edi, esi

;If B$TestNow = 1
;    mov eax D$LastUnAccessed | sub eax D$UserPeStart | add eax D$DisImageBase
;    hexprint eax
;End_If

    If eax = &FALSE ; Possible code was not found
        mov eax esi | sub eax D$UserPeStart | add eax D$SectionsMap | mov B$eax DATAFLAG
        sub eax D$SectionsMap | add eax D$RoutingMap | or B$eax EVOCATED
        mov D$DisEndOfChunk &TRUE | ;mov B$esi-5 0E9
        mov eax &FALSE

    Else
        ; Possible code found
        mov D$DisEndOfChunk &FALSE
    End_If
ret
____________________________________________________________________________________________

[FollowedByCode: ?  No0CC: ?]

; Updated in 23/08/2020

Proc CodeFromPointers:
    Local @HowManyBytesToPatch, @PEEndCopy

    call InitDisTablesCopies
    ; Save copies the Tables states for cases of failure: Do not change it here.
    ; I made changes in PatchDisTablesCopies and DisassemblingAttemptEx that makes the proces be way way faster.
    call SetDisTablesCopies

    mov B$AttemptSuccess &FALSE, B$No0CC &TRUE, B$StopAtEndOfChunk &TRUE

    mov esi D$SizesMap | add esi D$FirstSection

    .While esi < D$EndOfSizesMap
        test B$esi POINTER | jz L8>>

            mov D@HowManyBytesToPatch 0; Always initialze as zero.
            ; Get the Pointer:
            mov ebx esi | sub ebx D$SizesMap | add ebx D$UserPeStart
            mov eax D$ebx |; On eax = 047E3D4, int3
            sub eax D$DisImageBase | add eax D$UserPeStart

            ...If_Or eax < D$UserPeStart, eax > D$UserPeEnd
                xor B$esi POINTER
            ...Else
              ; If the Bytes flow begins with zero, this is probably not Code:
                On B$eax = 0, jmp L8>>

              ; Kill POINTERs to the special Sections:
                sub eax D$UserPeStart | add eax D$SectionsMap
                Test_If B$eax IMPORTFLAG+RESOURCESFLAG+EXPORTFLAG+KILLFLAG
                    xor B$esi POINTER
                    jmp L8>>
                Test_End

              ; The Section must not be flaged, yet:
                ..If B$eax = 0
                  ; Compute the size of the zeored Chunk:
                    mov ecx 0 | While B$eax+ecx = 0 | inc ecx | End_While
                    mov D@HowManyBytesToPatch ecx ;  Count how many bytes we want to patch once we know that it is a true code chunck or not

                    If B$eax+ecx = CODEFLAG
                        mov B$FollowedByCode &TRUE
                    Else
                        mov B$FollowedByCode &FALSE
                    End_If
                    push esi, ebx
                        lea ebx D$eax+ecx
                        sub eax D$SectionsMap | add eax D$UserPeStart
                        sub ebx D$SectionsMap | add ebx D$UserPeStart
                        call IsItCode eax, ebx, 1
                    pop ebx, esi

                    .If eax <> &FALSE ; Possible code found
                        mov D@HowManyBytesToPatch eax

                        If B$FollowedByCode = &FALSE
                            On B$DisEndOfChunkEncounted = &FALSE, jmp L7>>
                        End_If

                      ; Possible Code Candidate found. Give it a try:
;L4:
                        push esi, ebx

                            ; On eax = 047E3D4, int3
                            mov esi D$ebx | sub esi D$DisImageBase | add esi D$SectionsMap
                            If B$esi <> 0
                                pop ebx, esi | jmp L8>>
                            End_If
                            ; We don´t need to copy all over again. All we need is patch the affetcted bytes
                            call PatchDisTablesCopies esi, D$SectionsMap, D@HowManyBytesToPatch

                            mov B$esi CODEFLAG
                            sub esi D$SectionsMap | add esi D$RoutingMap
                            or B$esi NODE+INSTRUCTION+ACCESSED+EVOCATED+LABEL

                            sub esi D$RoutingMap | add esi D$SectionsMap

                            ; Try to disassemble only the necessary bytes that were previously patched and not the whole file
                            ; Make a copy of UserPEEnd
                            mov eax D$UserPeEnd | mov D@PEEndCopy eax
                            ; ... set new UserPEEnd
                            mov eax esi | sub eax D$SectionsMap | add eax D$UserPeStart
                            add eax D@HowManyBytesToPatch | mov D$UserPeEnd eax
                            call DisassemblingAttempt
                            ; ... and restore old USerPEEnd
                            mov eax D@PEEndCopy | mov D$UserPeEnd eax

                        pop ebx, esi

                      ; Restore the previous Tables versions on failure cases:
                        If B$DisFailure = &TRUE
                            ; Erase the effect of the previous 'SetDisTablesCopies':
                            sub esi D$SizesMap | add esi D$RoutingMap
                            call ExchangeDisTables
                            sub esi D$RoutingMap | add esi D$SizesMap
                            jmp L7>
                        Else
                            mov B$AttemptSuccess &TRUE
                        End_If

                    .Else
                       ; Kills the rebuilt of 3DFUN.exe:

L7:                    ; mov eax D$ebx | sub eax D$DisImageBase | add eax D$SectionsMap
                       ; mov B$eax DATAFLAG

                    .End_If
                ..End_If
            ...End_If
L8:     inc esi
    .End_While

    call ReleaseDisTablesCopies ; Mandatory to deallocate the memory allocated with InitDisTablesCopies

    mov B$No0CC &FALSE, B$StopAtEndOfChunk &FALSE

EndP
____________________________________________________________________________________________

[BiggerZeroedSectionsChunk: ?]

GetBiggerSectionsBlank:
    mov D$BiggerZeroedSectionsChunk 1

    mov esi D$SectionsMap, edx D$EndOfSectionsMap | add esi D$FirstSection
    mov ebx esi | sub ebx D$SectionsMap | add ebx D$UserPeStart

    .While esi < edx
        .If B$esi = 0
            mov ecx 0, eax &FALSE

            While B$esi = 0
                inc esi | inc ecx | On esi >= edx, jmp L2>
                On B$ebx <> 0, mov eax &TRUE
            End_While

            If eax = &TRUE
              ; (Don't consider zeroed Chunks, in the PE):
                mov eax &FALSE
L2:             On ecx > D$BiggerZeroedSectionsChunk, mov D$BiggerZeroedSectionsChunk ecx
            End_If
        .End_If

        inc esi, ebx

    .End_While
ret

____________________________________________________________________________________________
;;
  Everything EVOCATED but not yet Recognized may be either Code or Data.
  
  We first call for 'IsItCode' that says if, 'physicaly', a Chunk could be Code or not.
  
  If yes, run a Try&See Disassembly ('DisassemblingAttempt') on duplicated Dis Tables.
  
  If this attempt is _not_ valid Code, it will __much__ probably break something in the
  already found out Code and/or Data. Nothing broken >>> Run 'DisassembleForCodeRouting'
  for flaging Code.
;;

Proc CodeAttempt:

EndP

[Switch | sub #1 D$#2 | add #1 D$#2]

; See also: CodeFromPointers
; This 'Required' is the Number of Instructions. Not the number of Bytes.
Proc TryToDisassembleEvocated:
    Argument @Required
    Local @HowManyBytesToPatch, @PEEndCopy, @CurPEPos, @CurSectionMap
    Uses esi, ebx, ecx, edx, edi

    ; Allocate Temporary Buffers to deal with the data chunck
    call InitDisTablesCopies
    ; Save copies the Tables states for cases of failure: Do not change it here.
    ; I made changes in PatchDisTablesCopies and DisassemblingAttemptEx that makes the proces be way way faster.
    call SetDisTablesCopies

    mov B$AttemptSuccess &FALSE

    mov esi D$RoutingMap | add esi D$FirstSection

    .While esi < D$EndOfRoutingMap

        .Test_If B$esi EVOCATED+LABEL

            mov D@HowManyBytesToPatch 0 ; Always initialize with 0
            mov eax esi | sub eax D$RoutingMap | add eax D$SectionsMap
            mov ebx esi | sub ebx D$RoutingMap | add ebx D$SizesMap

            ..If_And B$eax = 0, B$ebx = 0

                ;push esi, ebx
                sub ebx D$SizesMap | add ebx D$UserPeStart
                call IsItCode ebx, D$UserPeEnd, D@Required
                ;pop ebx, esi

                .If eax <> &FALSE
                    mov D@CurPEPos ebx
                    sub ebx D$UserPeStart | add ebx D$SectionsMap | mov D@CurSectionMap ebx
                    ; Possible Code Candidate found. Give it a try:
                    mov D@HowManyBytesToPatch eax
                    push esi
                        ; The copies are for preserving the Tables states in cases of failure:
                        ; This is where it is taking forever to disassmble huge files
                        ;call SetDisTablesCopies
                        call PatchDisTablesCopies esi, D$RoutingMap, D@HowManyBytesToPatch
                        or B$esi NODE+INSTRUCTION+ACCESSED+EVOCATED+LABEL
                        sub esi D$RoutingMap | add esi D$SectionsMap
                        mov B$esi CODEFLAG
                        ;call DisassemblingAttempt

                        ; Try to disassemble only the necessary bytes that were previously patched and not the whole file
                        ; Make a copy of UserPEEnd
                        mov eax D$UserPeEnd | mov D@PEEndCopy eax
                        ; ... set new UserPEEnd
                        mov eax esi | sub eax D$SectionsMap | add eax D$UserPeStart
                        add eax D@HowManyBytesToPatch | mov D$UserPeEnd eax
                        call DisassemblingAttempt
                        ; ... and restore old USerPEEnd
                        mov eax D@PEEndCopy | mov D$UserPeEnd eax
                    pop esi

                    ; Restore the previous Tables versions on failure cases:
                    If B$DisFailure = &TRUE
                        ; Erase the effect of the previous 'SetDisTablesCopies':
                        call ExchangeDisTables
                    Else
                        mov B$AttemptSuccess &TRUE
                        ;jmp L9> ; (Bound to "pop ecx | jmp L0<", in the main calling loop)
                    End_If
                .End_If
            ..End_If
;L5:
        .Test_End
         inc esi
     .End_While

    ; Mandatory. The temporary memory must be deallocated
    call ReleaseDisTablesCopies

EndP


[SectionsMapCopy: ?    RoutingMapCopy: ?    SizesMapCopy: ?
 EndOfSectionsMapCopy: ?    EndOfRoutingMapCopy: ?    EndOfSizesMapCopy: ?]
[DisTableLength: ?]

; Updated in 24/08/2020

Proc InitDisTablesCopies:
    Uses ecx

    mov eax D$EndOfSectionsMap | sub eax D$SectionsMap
    mov D$DisTableLength eax


    mov D$SectionsMapCopy 0
    mov D$RoutingMapCopy 0
    mov D$SizesMapCopy 0

    call 'RosMem.VMemAlloc' SectionsMapCopy, D$DisTableLength
    call 'RosMem.VMemAlloc' RoutingMapCopy, D$DisTableLength
    call 'RosMem.VMemAlloc' SizesMapCopy, D$DisTableLength

    mov ecx D$DisTableLength
    mov eax D$SectionsMapCopy | add eax ecx | mov D$EndOfSectionsMapCopy eax
    mov eax D$RoutingMapCopy | add eax ecx | mov D$EndOfRoutingMapCopy eax
    mov eax D$SizesMapCopy | add eax ecx | mov D$EndOfSizesMapCopy eax

EndP

; Updated in 12/11/2019
Proc PatchDisTablesCopies:
    Arguments @Address, @ReferenceMap, @BytestoPatch
    Uses esi, edx, edi, ecx

    mov edx D@Address
    sub edx D@ReferenceMap

    ; 1st do the SectionsMap
    mov esi D$SectionsMap
    add esi edx
    mov edi D$SectionsMapCopy
    add edi edx
    mov ecx D@BytestoPatch
    L0:
        On esi >= D$EndOfSectionsMap, jmp L1>
        movsb
        dec ecx
        jnz L0<
    L1:

    ; 2nd do the same for RoutingMap
    mov esi D$RoutingMap
    add esi edx
    mov edi D$RoutingMapCopy
    add edi edx
    mov ecx D@BytestoPatch
    L0:
        On esi >= D$EndOfRoutingMap, jmp L1>
        movsb
        dec ecx
        jnz L0<
    L1:

    ; 3rd do the same for SizesMap
    mov esi D$SizesMap
    add esi edx
    mov edi D$SizesMapCopy
    add edi edx
    mov ecx D@BytestoPatch
    L0:
        On esi >= D$EndOfSizesMap, jmp L1>
        movsb
        dec ecx
        jnz L0<
    L1:

EndP

; Updated in 12/11/2019

;;
    FastMemcpy Api. Copies Data from Source to Destination
    
    pDest   - Pointer to the Destination Buffer Address 
    pSource - Pointer to theSource Buffer Address
    Length - Length of data to be copied (in Bytes)

    The Fast Api must be initialized with a call to SSECheck in the begining of your App
    In RosAsm it is located at Main:
;;

Proc SetDisTablesCopies:

    call 'RosMem.FastMemcpy' D$SectionsMapCopy, D$SectionsMap, D$DisTableLength
    call 'RosMem.FastMemcpy' D$RoutingMapCopy, D$RoutingMap, D$DisTableLength
    call 'RosMem.FastMemcpy' D$SizesMapCopy, D$SizesMap, D$DisTableLength

EndP


ExchangeDisTables:
    sub esi D$RoutingMap
    Exchange D$SectionsMap D$SectionsMapCopy
    Exchange D$RoutingMap D$RoutingMapCopy
    Exchange D$SizesMap D$SizesMapCopy
    Exchange D$EndOfSectionsMap D$EndOfSectionsMapCopy
    Exchange D$EndOfRoutingMap D$EndOfRoutingMapCopy
    Exchange D$EndOfSizesMap D$EndOfSizesMapCopy
    add esi D$RoutingMap
ret

; release the allocated memory woth VMemFree (A replacement of VirtualFree macro)
Proc ReleaseDisTablesCopies:

    ;VirtualFree D$SectionsMapCopy, D$RoutingMapCopy, D$SizesMapCopy
    call 'RosMem.VMemFree' D$SectionsMapCopy | mov D$SectionsMapCopy 0
    call 'RosMem.VMemFree' D$RoutingMapCopy | mov D$RoutingMapCopy 0
    call 'RosMem.VMemFree' D$SizesMapCopy | mov D$SizesMapCopy 0

EndP


; Code Recognitions over > Everything not yet Flaged is Data:

FillDataSection:
    mov esi D$SectionsMap | add esi D$FirstSection
    mov edx D$EndOfSectionsMap

;mov eax esi | sub eax D$SectionsMap | add eax D$DisImageBase
;    hexprint eax

    While esi < edx

        ;mov eax esi | sub eax D$SectionsMap | add eax D$UserPeStart | sub eax D$FirstSection
        ;On eax = 04081E4, hexprint DATAFLAG


        .If B$esi = 0
            mov B$esi DATAFLAG

          ; Force a dummy EVOCATED, at start of any Data Chunk, for the output:
            If B$esi-1 <> DATAFLAG
                mov ebx esi | sub ebx D$SectionsMap | add ebx D$RoutingMap
                or B$ebx EVOCATED+LABEL
            End_IF

        .End_If

        inc esi

    End_While

   ; mov eax esi | sub eax D$SectionsMap | add eax D$DisImageBase
   ; hexprint eax
ret
____________________________________________________________________________________________
____________________________________________________________________________________________

;;
    Code Recognition of a [Start --- End] un-accessed Code Chunk. Positive recognition
    occur when:
    
    * begins with a 'PUSH_EBP' Routing Flaged Instruction ('@PUSH_EBP')
    * end with a CHUNKEND ('@CHUNKEND')
    * not produce any 'DB' in Disassembly ('@DB')
    * have a positive Likely/Unlikely Code weight Value ('LikelyCode', 'UnLikelyCode')
    * have less than 20% of zeroed Bytes ('@Zeros')
    * be big enough for any bet ('@Size')
    
    Terrific problem of 'tuning', with all of this. So, the recognition tends to say
    it is really Code when it is very likely Code (better failing at flaging valid
    Code than flaging wrong Code as valid...).
;;

[LikelyCode: ?  UnLikelyCode: ? SimpleScan: ?
 StopAtCall: ?  StopAtEndOfChunk: ?  DisEndOfChunkEncounted: ?]

;;
    IsItCode
        This function checks if a data at specifi location is code or not.

    Parameters:
    
        Start(in) - The start Address of the PE File we want to check
        End(in) - The Ending Address of the PE File we want to check
        Required(In) - The total amount of instructions to check if they are code.
    
    Return Values:
        If the function succeds it returns the total amount of Bytes of the Chunk identified as Code.
        If the function fails, it returns &FALSE.

;;

Proc IsItCode:
    Arguments @Start, @End, @Required
    Local @OpNumber, @LastUnAccessed;, @UnlikelyCodeFoundAt
    Uses ecx, esi, edi, edx, ebx

    mov B$SimpleScan &TRUE ; Prevents 'WriteDisRelative' from modifying Routing Flags.
    mov B$DisEndOfChunkEncounted &FALSE

    mov D$LikelyCode 0, D$UnLikelyCode 0, B$DisEndOfChunk &FALSE, D@OpNumber 0

    mov eax D@Start | sub eax D$UserPeStart | add eax D$RoutingMap

    mov ecx D@End
    If ecx > D$UserPeEnd
        move D@End D$UserPeEnd
    End_If

    mov esi D@Start, edi D$SrcEditor.SourceStart
    .If B$esi = 0
        mov ecx esi
        add ecx 2
        If_Or ecx >= D$UserPeEnd, W$esi+1 = 0
            mov B$SimpleScan &FALSE
            mov eax &FALSE
            ExitP
        End_If
    .End_If


    .While esi < D@End
        mov edi D$SrcEditor.SourceStart ; added in 10/11/2019
        mov B$DisFlag 0

        mov D$SegmentOverride 0, B$AddressSizeOverride 0, B$OperandSizeOverride 0
        mov W$DisSizeMarker 'D$', B$DisCodeDisplacement &FALSE, B$EscapePrefix &FALSE
        mov D$LastCodeRef 0, B$LeaInstruction &FALSE, D$MovInstruction &FALSE, B$CALLInstruction &FALSE

        mov D@LastUnAccessed esi, D$Prefixes 0
;If B$TestNow = 1
;    mov eax esi | sub eax D$UserPeStart | add eax D$DisImageBase
;    On eax = 0401899, int3
;End_If

;L0:
        .Do
            call DecodeOpCode esi, edi
            inc D@OpNumber
            .If B$StopAtCall = &TRUE
                If B$CALLInstruction = &TRUE
                    mov eax D@LastUnAccessed | On B$eax = 0E8, mov B$DisEndOfChunk &TRUE
                End_If
            .End_If

            ..If D$UnLikelyCode > 0
                ;mov eax D@LastUnAccessed | sub eax D$UserPeStart | add eax D$DisImageBase | mov D@UnlikelyCodeFoundAt eax ; This line is only for development to see what was the last code in PE
                mov eax &FALSE | mov B$SimpleScan &FALSE | ExitP
            ..Else_If B$DisFlag = DISFAILED
                mov eax &FALSE | mov B$SimpleScan &FALSE | ExitP
            ..Else_If B$DisEndOfChunk = &TRUE
                mov B$DisEndOfChunkEncounted &TRUE
                On B$StopAtEndOfChunk = &TRUE, jmp L2>
                mov ecx D@Required | On D@OpNumber >= ecx, jmp L2>
            ..End_If
        .Loop_Until B$DisFlag <> DISDONE
        ;If B$DisFlag = DISDONE
        ;    jmp L0<<

        If B$LockPrefix = &TRUE
            mov B$LockPrefix &FALSE
            ;mov eax D@LastUnAccessed | sub eax D$UserPeStart | add eax D$DisImageBase | mov D@UnlikelyCodeFoundAt eax ; This line is only for development to see what was the last code in PE
            mov eax &FALSE | mov B$SimpleScan &FALSE | ExitP
        End_If

    .End_While

L2: mov eax &TRUE

    mov B$SimpleScan &FALSE
    mov eax esi | sub eax D@Start

;    If eax = &TRUE
;        mov eax esi | sub eax D@Start
;    End_If

EndP

____________________________________________________________________________________________

[StartOfDisLine: ?    AlignedComment: ?    NonAccessedByteWritten: ?]

[DisFailure: ?  DisFailureType: ?   EncountedFlag: ?  AttemptSuccess: ?]

; Updated in 12/11/2019. See: DisassembleForCodeRouting

Proc DisassemblingAttempt:
    Uses ebx, ecx, edx

    mov B$DisFailure &FALSE, D$DisFailureType 0, B$NewAccessedLocations &FALSE
    mov B$LockPrefix &FALSE

    ; esi > 'SectionsMap' new CODEFLAG attempt when called. So:
    sub esi D$SectionsMap | add esi D$UserPeStart

L0:
    mov edi D$SrcEditor.SourceStart, D$LastCodeRef 0
    mov B$DisFlag 0, D$SegmentOverride 0, B$AddressSizeOverride 0
    mov B$OperandSizeOverride 0, W$DisSizeMarker 'D$'
    mov B$DisCodeDisplacement &FALSE, B$EscapePrefix &FALSE
    mov B$CALLInstruction &FALSE, B$DisEndOfChunk &FALSE, B$LeaInstruction &FALSE, D$MovInstruction &FALSE


L1:
    ; Parse onlyCODEFLAGed (in SectionsMap) and ACCESSED (in RoutingMap) Locations:
    mov eax esi | sub eax D$UserPestart | add eax D$SectionsMap

    Test B$eax CODEFLAG | jnz L2>
        If B$eax <> 0
            ;On B$TestNow = 1, hexprint 1
            mov D$DisFailureType 1
            mov B$DisFailure &TRUE | ExitP
        End_If
        inc esi | On esi = D$UserPeEnd, jmp L9>>
            jmp L1<
L2:
    ; Is it still a new Location when comparing to the original Table? Yes > Quit:
    sub eax D$SectionsMap | add eax D$SectionsMapCopy | On B$eax = CODEFLAG, ExitP

    sub eax D$SectionsMapCopy | add eax D$RoutingMap
    test B$eax ACCESSED | jnz L3>
        inc esi | On esi = D$UserPeEnd, jmp L9>>
            jmp L1<
L3:

        ; Call for the Disassembly Routines:
        or B$eax INSTRUCTION

        mov D$TestLastLocation esi
        Do
            call DecodeOpCode esi, edi
        Loop_Until B$DisFlag <> DISDONE

        If B$LockPrefix = &TRUE
            mov B$LockPrefix &FALSE | add B$UnlikelyCode 50
        End_If

        ; The instruction must not cover a valid Label:
        mov eax D$TestLastLocation | inc eax
        mov ebx eax | sub ebx D$UserPeStart | add ebx D$RoutingMap
        While eax < esi
            Test_If B$ebx INSTRUCTION+NODE+LABEL
                mov D$DisFailureType 2 | mov B$DisFailure &TRUE | ExitP
            Test_End
            inc eax | inc ebx
        End_While

        ; If a CALL or a JMP was Disassembed, the decoding Routines return this Flag set on.
        ; We mark the RoutingMap's according Byte as a new Entry Point:
        ..If B$CALLInstruction = &TRUE
            mov B$CALLInstruction &FALSE

            If B$EscapePrefix <> &TRUE
                mov eax D$TestLastLocation
                On B$eax = 0E8, call IsItNoReturnCall ; OpE8
            End_If

            mov eax D$LastCodeRef | sub eax D$DisImageBase | add eax D$SectionsMap

            If_And eax >= D$SectionsMap, eax <= D$EndOfSectionsMap
                Test_If B$eax VIRTUALFLAG+IMPORTFLAG+RESOURCESFLAG+EXPORTFLAG+DATAFLAG
                    mov D$DisFailureType 3 | mov B$DisFailure &TRUE | ExitP
                Test_End
            Else
                mov D$DisFailureType 3 | mov B$DisFailure &TRUE | ExitP
            End_If

            mov ebx eax | sub ebx D$SectionsMap | add ebx D$RoutingMap
            .If_And B$eax = CODEFLAG, B$ebx <> 0
                Test_If_Not B$ebx INSTRUCTION+CHUNKEND
                    mov D$DisFailureType 4 | mov B$DisFailure &TRUE | ExitP
                Test_End
                mov eax ebx ; get back to the routing map
            .Else
                ; This is not out of logic to re-scan the Code: We are in Try&See actions.
                call DisAttemptCodeCheck eax
                On eax = 0, ExitP
                mov B$eax CODEFLAG | sub eax D$SectionsMap | add eax D$RoutingMap
                Test_If_Not B$eax ACCESSED
                    mov B$NewAccessedLocations &TRUE
                Test_End
            .End_If

            or B$eax NODE+INSTRUCTION+ACCESSED+EVOCATED+LABEL
        ..End_If

        ; CHUNKEND Flag marks the first Byte *after* a RET or a JMP:
L4:
        mov eax esi | sub eax D$UserPeStart | add eax D$RoutingMap
        If B$DisEndOfChunk = &TRUE
            or B$eax CHUNKEND | dec eax | mov B$DisEndOfChunk &FALSE | ExitP ; <<<< new
        End_If

        mov ebx eax | sub ebx D$RoutingMap | add ebx D$SectionsMap
        If B$ebx > CODEFLAG ; If the byte is no 0 or CODEFLAG, we have an error of the analysis.
            mov D$DisFailureType 6 | mov B$DisFailure &TRUE | ExitP
        End_If

        ; Now Flaged *backward* 'ACCESSED' the Bytes of the new disassembled Instruction,
        ; including the very first Byte of the new coming Instruction, if this one is
        ; not a CHUNKEND (we have 'dec eax' up there in such cases):
L4:     test B$eax ACCESSED | jnz L6>>
            mov ecx D$TestLastLocation | sub ecx D$UserPeStart | add ecx D$RoutingMap

L4:         or B$eax ACCESSED | mov D$NewAccessedLocations &TRUE
            mov ebx eax | sub ebx D$RoutingMap | add ebx D$SectionsMap
            .If B$ebx = 0
                mov B$ebx CODEFLAG
            .Else_If B$ebx <> CODEFLAG
                mov al B$ebx, B$EncountedFlag al
                mov D$DisFailureType 7 | mov B$DisFailure &TRUE | ExitP
            .End_If
            sub ebx D$SectionsMap | add ebx D$SizesMap
            If B$ebx <> 0
                mov D$DisFailureType 8 | mov B$DisFailure &TRUE | ExitP
            End_If

L5:         dec eax

            If eax >= ecx
                test B$eax ACCESSED | jz L4<<
            End_If

L6: If B$DisFlag = DISLINEOVER+DISDONE
        On esi < D$UserPeEnd, jmp L0<<
    Else_If B$DisFlag = DISFAILED
        mov D$DisFailureType 9 | mov B$DisFailure &TRUE | ExitP
    End_If

    ; Adjust the ProgressBar is wanted:
    call AdjustDisPBPos D$hDisProgress, esi, D$DisBarStep, NextDisBarPos

    ; Cases of B$DisFlag = DISDONE only (Prefixes, ...):
    On esi < D$UserPeEnd, jmp L1<<

  ; Loop it all until no more new accessed Code Chunks are found:
L9:
    mov D$NextDisBarPos 0
    If B$NewAccessedLocations = &TRUE
        mov edi D$SrcEditor.SourceStart, esi D$UserPeStart
        add esi D$FirstSection
        mov D$NewAccessedLocations &FALSE, D$LastCodeRef 0 | jmp L0<<
    End_If

EndP

____________________________________________________________________________________________

Proc DisAttemptCodeCheck:
    Arguments @pSectionMap
    Local @SaveEndChunck, @pMaxSection, @Return

    mov B$DisFailure &FALSE

    ; backup end of chunck
    mov eax D$DisEndOfChunk | mov D@SaveEndChunck eax

    mov eax D@pSectionMap | sub eax D$SectionsMap | add eax D$UserPeStart

    mov D@pMaxSection eax | add D@pMaxSection 100

    call IsItCode eax, D@pMaxSection, 1
    If eax = &FALSE
        mov D$DisFailureType 5 | mov B$DisFailure &TRUE
    Else
        mov eax D@pSectionMap
    End_If
    mov D@Return eax

    ; restore End of chunck
    mov eax D@SaveEndChunck | mov D$DisEndOfChunk eax

    mov eax D@Return

EndP
____________________________________________________________________________________________

[ZeroedEnd: ?    NextDisTITLE: ?   StartOfDataChunks: ?]

Proc DisassembleAndWrite:
    Local @NextPos

    mov B$NonAccessedByteWritten &FALSE, B$LabelWritten &FALSE, D$ZeroedEnd 0
    mov esi D$UserPeStart, D$TestLastLineLocation 0

    NextDisLine

L0: mov B$DisFlag 0, D$SegmentOverride 0, B$AddressSizeOverride 0
    mov B$OperandSizeOverride 0, W$DisSizeMarker 'D$'
    mov B$DisCodeDisplacement &FALSE, B$EscapePrefix &FALSE
    mov B$CALLInstruction &FALSE, B$LeaInstruction &FALSE, B$LabelWritten &FALSE
    mov D$LastCodeRef 0

    mov D$Prefixes 0

    ;On edi > D$NextDisTITLE, call WriteDisTITLE
    If edi > D$NextDisTITLE
        inc D$DisTitleCount
        call WriteDisTITLE edi, D$DisTitleCount
        mov edi eax
    End_If

    ; Parse only CODEFLAGed Chunks:
L1: mov eax esi | sub eax D$UserPestart | add eax D$SectionsMap

    If B$eax = DATAFLAG
        call WriteOneDataChunksAsFound eax | On esi >= D$UserPeEnd, jmp L9>>
        jmp L1<

    Else_If B$eax = VIRTUALFLAG
        call WriteOneDataChunksAsFound eax | On esi >= D$UserPeEnd, jmp L9>>
        jmp L1<

    Else
        mov D$StartOfDataChunks 0

    End_If

    Test B$eax CODEFLAG | jnz L2>
        inc esi | On esi = D$UserPeEnd, jmp L9>>
            jmp L1<<

L2: mov ebx esi | sub ebx D$UserPeStart | add ebx D$RoutingMap

    Test B$ebx EVOCATED | jz L3>
        push ebx
            call WriteDisCodeLabel
        pop ebx
        mov B$edi CR, B$edi+1 LF, D$edi+2 '    ' | add edi 6

      ; Just to force non ACCESSED DB here:
        mov B$NonAccessedByteWritten &FALSE, B$LabelWritten &TRUE

L3: test B$ebx ACCESSED | jnz L3>
        .If B$NonAccessedByteWritten = &FALSE
            If B$LabelWritten = &FALSE
                push ebx
                    call WriteDisCodeLabel | NextDisLine
                pop ebx
            End_If
            push ebx
                call WriteDBandData
            pop ebx
            cmp B$ItWasAlignment &TRUE | je L0<<
            cmp B$NonAccessedByteWritten &FALSE | je L4>
        .End_If
        mov B$edi-2 ';' | jmp L4>

L3: mov B$NonAccessedByteWritten &FALSE

L4: mov D$StartOfDisLine esi, D$AlignedComment edi | add D$AlignedComment 32

    mov eax esi | inc eax | mov D@NextPos eax
    call DecodeOpCode esi, edi
    ;movzx eax B$esi
    ;inc esi
    ;push esi
     ;   call D$DisOp1+eax*4
            While B$DisFlag = DISDONE
                ;movzx eax B$esi | inc esi | call D$DisOp1+eax*4
                call DecodeOpCode esi, edi
            End_While
    ;pop ebx
    mov ebx D@NextPos

  ; Was a real NODE eaten by the Decoding? If yes, go back and re-parse:
  ; Should be no more used since the implementation of upper 'DisAlignedToData':
    While ebx < esi
        mov eax ebx | sub eax D$UserPeStart | add eax D$RoutingMap
        Test_If B$eax NODE
            call FixBadDecoding eax ; added in 10/11/2019
            If eax = &TRUE
                NextDisLine
                jmp L0<<
            End_If
            call BadDecode | mov esi ebx
            push esi
                call WriteDisCodeLabel | NextDisLine
            pop esi
            jmp L0<<
        Test_End
        inc ebx
    End_While

    ; Adjust the ProgressBar is wanted:
    call AdjustDisPBPos D$hDisProgress, esi, D$DisBarStep, NextDisBarPos

    If B$DisFlag = DISLINEOVER+DISDONE
        On B$WithCommentedHexa = &TRUE, call CommentHexa
        NextDisLine

    Else_If B$DisFlag = DISDONE
        On esi < D$UserPeEnd, jmp L1<<

    Else_If B$DisFlag = DISFAILED
        push esi, eax
            mov esi D$StartOfDisLine
            call WriteDisCodeLabel
        pop eax, esi
        mov D$edi ' DB ' | add edi 4
        movzx eax al
        call WriteEax
        ;call LoadedOpToHexa | stosw
            NextDisLine
    End_If

    On esi < D$UserPeEnd, jmp L0<<

L9: If D$ZeroedEnd <> 0
        mov edi D$ZeroedEnd, D$edi 0
    End_If

EndP

____________________________________________________________________________________________

; Try to fix bad decoding
Proc FixBadDecoding:
    Arguments @Address
    uses ecx, esi, edx, ebx, edi

    mov ecx D@Address
    sub ecx D$RoutingMap
    add ecx D$DisImageBase

    ; The 1st fix is see if we have no Absolute address inside a valid code chunck whose fake pointer is breaking the valid code target
    mov esi D$UserPeStart
    mov ebx D$SectionsMap
    mov edx D$UserPeEnd
    sub edx 4
    mov edi 0
    .While esi <= edx
        ..If B$ebx = CODEFLAG
            mov eax D$esi
            If ecx = eax ; found the error
                sub eax D$DisImageBase
                add eax D$RoutingMap
                mov B$eax ACCESSED
                mov edi 1
            End_If
        ..End_If
        inc esi
        inc ebx
    .End_While

    mov eax edi

EndP
____________________________________________________________________________________________

[RegisterClassStructure: 'Data0403060' 0, 0, 0, 0
 LastRegisterClass: 0   ClassEx: 0]

; Searching downward for "call 'USER32.RegisterClassA'" (or ClassExA):

SearchRegisterClass:
    mov esi D$LastRegisterClass, D$ClassEx 0
  ; 'ClassEx' is for Searching by Structure (Ex >>> one more dWord first for Size).
    While esi < D$SrcEditor.SourceEnd
        ...If D$esi = 'Regi'
            ..If D$esi+4 = 'ster'
                .If D$esi-13 = 'call'
                    If D$esi+8 = 'Clas'
                        On W$esi+13 = 'Ex', mov D$ClassEx 4
                        mov D$LastRegisterClass esi | add D$LastRegisterClass 12 | jmp L9>
                    End_If
                .End_If
            ..End_If
        ...End_If
        inc esi
    End_While

    mov D$LastRegisterClass 0

L9: ret
____________________________________________________________________________________________

;;
  The preceeding Instruction may be "push Dataxxx". If found by the ".While", ok. If 
  not found (End of Line encounted), we give a try to previous Instructions in a scope
  of 1000 Bytes (Source Bytes...), that could eventually be some "mov eax Dataxxxx".
;;

[CodeToMainWindowProc: ?]

SearchUpperCodeToMainWindowProc: ret
  ; Upper Instruction was not "push Dataxxx".
  ; Example: push esp >>> try to find some upper 'Code0405060' (very rude...):

    mov esi D$LastRegisterClass

    While B$esi <> CR | dec esi | End_While

    mov ecx 0,  edx 1000 | On B$WithCommentedHexa = &TRUE, mov edx 3000

L0: .While esi > D$SrcEditor.SourceStart
        ..If D$esi = 'Code'
          ; Don't confuse with a call, a jump or a Comment:
            On B$esi-2 = ';', jmp L3>
            On D$esi-5 = 'call', jmp L3>
            On D$esi-4 = 'jmp ', jmp L9>

          ; Don't confuse with a Code Label Declaration:
            mov eax esi
            While B$esi <> ':'
L1:             inc esi
                .If B$esi <= ' '
                  ; Is the mainWindowProc candidate first Instruction "push ebp"?
                    call IsThisPushEbp
                    If B$ThisIsEbp = &TRUE
                        mov D$CodeToMainWindowProc eax | jmp L9>>
                    End_If
                .End_If
            End_While

L2:         mov esi eax
        ..End_If

L3:     dec esi | inc ecx | cmp ecx edx | ja L9>
    .End_While

L9: ret


[ThisIsEbp: ?]

IsThisPushEbp:
    mov B$ThisIsEbp &FALSE
    pushad
      ; eax points to the 'Codexxxx' (// esi is on the Byte after).
        add eax 4 | mov edi D$EndOfDisData

        .While edi < D$SrcEditor.SourceEnd
            ...If D$edi = 'Code'
                add edi 4 | mov esi eax, ecx 10
                repe cmpsb
                cmp B$edi-1 ':' | jne L2>
                cmp B$esi-1 ' ' | ja L2>
                    While B$edi <> LF | inc edi | End_While
                    While B$edi <= ' ' | inc edi | End_While
                    .If D$edi = 'push'
                        If D$edi+4 = ' ebp'
                            mov B$ThisIsEbp &TRUE | jmp L9>
                        End_If
                    .End_If
                    jmp L9>>
                ..End_If

            ...End_If

L2:         inc edi

        .End_While

L9: popad
ret


SearchMainWindowProc:
    mov esi D$EndOfDisData, ebx 4, D$LastRegisterClass esi, D$CodeToMainWindowProc 0,
            D$MainWindowProcIsThere 0

L0: call SearchRegisterClass

    ...If D$LastRegisterClass <> 0
      ; A "call 'USER32.RegisterClass...'" has been found.
      ; Is MainWindowProc written directely in the RegisterClass Structure?
        call GetMainWindowProcFromStructure

      ; If not, search for any possible 'Code0405060' in the close upper Lines:
        If D$CodeToMainWindowProc = 0
            call SearchUpperCodeToMainWindowProc
        End_If

        If D$CodeToMainWindowProc <> 0
            call WriteMainWindowProc
        Else
            jmp L0<
        End_If

    ...End_If
ret
____________________________________________________________________________________________

;;
  Menus: Usually, 0111 (&WM_COMMAND) in D$ebp+12 // ID in W$ebp+16. Failure Message if not.
;;

[WM_COMMAND_Found: ?]

MenuIdsSubstitutions:
    mov B$WM_COMMAND_Found &FALSE

    On D$MainWindowProcIsThere = 0, ret

  ; 'PrepareDisMenuIDs' Builds the Table of Menu Ids Declaration ready to insert:
    call PrepareDisMenuIDs | call WriteDisMenuIDs

    mov esi D$MainWindowProcIsThere, edx D$SrcEditor.SourceEnd

    .While esi < edx
          ; Search for a &WM_COMMAND:
;;
; Example:
  mov eax D$ebp+0C
    cmp eax 01
    
Code040112B: N9: | jne K0>  ; Code04011A4
;;
        ...If D$esi = 'p+0C'

            If D$esi+5 = '0111'
                add esi 5 | jmp L1>
            End_If
L0:         While D$esi <> 'cmp '
                inc esi | On esi >= edx, jmp L9>>
            End_While
            add esi 5
            While B$esi > ' '
                inc esi | On esi >= edx, jmp L9>>
            End_While
            inc esi

            ..If D$esi = '0111'
L1:             .If B$esi-1 <= ' '
                    If B$esi+4 <= ' '
                    ; Example:
                    ; Code0401230: I0:
                    ;     cmp eax 0111 | jne Code04018D1
                        mov ebx esi | sub ebx 2
                        While B$ebx > ' ' | dec ebx | End_While
                        On D$ebx-3 = 'cmp ', jmp L5>>
                    End_If
                .End_If

            ..Else
;;
                  ; Not a '0111' Case >>> Search the 'jne ' >>> Get the next Label:
                    While D$esi <> 'jne '
                        inc esi | On esi >= edx, jmp L9>>
                    End_While
                    While D$esi <> 'Code'
                        inc esi | On esi >= edx, jmp L9>>
                    End_While
                    add esi 7 | lodsd
        
L1:                 While D$esi <> eax
                        inc esi | On esi >= edx, jmp L9>>
                    End_While
                    add esi 4 | On B$esi <> ':', jmp L1<
;;
            ..End_If

            jmp L0<<

       ...End_If

        inc esi
    .End_While

    call 'USER32.MessageBoxA' D$hwnd, {"WM_COMMAND not found:
  
You cannot edit the Resources Main Menu, if any   ", 0},
                                {'Menu IDs substitution failure', 0}, 0
    ret

L5: push esi
        call SaveOriginalMenuIDs
    pop esi

    call DisReplace esi, 4, {'&WM_COMMAND', 0}, 11

    call SubstituteMainMenuIDs

    mov B$WM_COMMAND_Found &TRUE
L9: ret

;;
  Menu ID Equates in 'DataForClipEquates'
  Original Equates in 'OriginalMenuIDs'
  esi yet pointing '0111' (&WM_COMMAND) in the Source
;;
SubstituteMainMenuIDs:
;;
  esi yet pointing the &WM_COMMAND Location:
  
  cmp eax &WM_COMMAND | jne Code04018D1
      mov eax D$ebp+010
      cmp ax 0M00_Calculate_
    
Code0401242: J8: | jne Code040142B
;;
    While B$esi <> '|' | inc esi | End_While
    While W$esi <> ' j' | inc esi | End_While | inc esi

    If D$esi <> 'jne '
        call 'USER32.MessageBoxA' D$hwnd, {'Unexpected MainWindowProc Main Menu Messages Cases organisation', 0},
                                {'Failure of Main Menu IDs substitutions', 0}, 0
        ret
    End_If

  ; Store the end of the Label Name closing the &WM_COMMAND Case in edx ('Text'):
    add esi 9 | While B$esi > ' ' | inc esi | End_While
    mov edx D$esi-4

L0: ..While D$esi <> edx
        inc esi

        ...If D$esi = '$ebp'
            ..If D$esi+4 = '+010'
                If D$esi-5 = 'cmp '
                    add esi 8 | jmp A5>
                End_If
                add esi 8
L1:             While D$esi <> 'cmp '
                    inc esi | On esi = D$SrcEditor.SourceEnd, jmp L9>>
                End_While

                add esi 5 | On D$esi = '$ebp', jmp L1<

                While B$esi > ' ' | inc esi | End_While

A5:             .If W$esi = ' 0'
                    add esi 2 | mov ebx 0
                    push esi
L2:                     lodsb | cmp al ' ' | jbe L2>
                        sub al '0' | On al > 9, sub al 7
                        shl ebx 4 | or bl al | jmp L2<
L2:                 pop esi
                    dec esi

                  ; Possible ID in eax. Is it in 'OriginalMenuIDs':
                    If ebx <> 0
                        mov eax ebx, edi OriginalMenuIDs, ecx 100 | repne scasd
                    Else
                        mov ecx 0
                    End_If

                    If ecx > 0
                      ; One Based Indice of Menu ID in ecx (1 is M00_Menu):
                        sub ecx 100 | neg ecx
                        mov edi DataForClipEquates | inc edi

                        While ecx > 0
L3:                         inc edi | cmp B$edi ' ' | ja L3<    ; An Equate Name
L3:                         inc edi | cmp B$edi ' ' | jna L3<   ; Spaces
L3:                         inc edi | cmp B$edi ' ' | ja L3<    ; An Equate Value
L3:                         inc edi | cmp B$edi ' ' | jna L3<   ; Spaces
                            dec ecx
                        End_While

                      ; Length of Equate Name in ebx
                        mov ebx 0
                        While B$edi+ebx > ' ' | inc ebx | End_While
                        On B$edi+ebx-1 = ']', dec ebx
                      ; Length of Original Source Equate Value in ecx
                        mov ecx 0
                        While B$esi+ecx > ' ' | inc ecx | End_While

                        call DisReplace esi, ecx, edi, ebx
                    End_If
                .End_If

                While D$esi <> 'jne '
                    inc esi | On esi = D$SrcEditor.SourceEnd, jmp L9>>
                End_While
                While D$esi <> 'Code'
                    inc esi | On esi = D$SrcEditor.SourceEnd, jmp L9>>
                End_While

                While B$esi > ' ' | inc esi | End_While
                mov eax D$esi-4
L6:             While D$esi <> eax
                    inc esi | On esi = D$SrcEditor.SourceEnd, jmp L9>>
                End_While
                add esi 4 | cmp B$esi ':' | jne L6<

                jmp L1<<
            ..End_If
        ...End_If
    ..End_While

    add esi 4 | cmp B$esi ':' | jne L0<<
L9: ret


; For replacing small words on the fly:

Proc DisReplace:
    Arguments @SourcePos, @DelLength, @Insert, @InsertLength
    Uses esi, edi, ecx

        add D$SrcEditor.SourceLen 400 | add D$SrcEditor.SourceEnd 400
        mov eax D@InsertLength

        .If eax > D@DelLength
            mov esi D$SrcEditor.SourceEnd, edi esi
            add edi D@InsertLength | sub edi D@DelLength
            mov ecx esi | sub ecx D@SourcePos | std | rep movsb | cld

            mov esi D@Insert, edi D@SourcePos, ecx D@InsertLength
            rep movsb

        .Else
            mov esi D@Insert, edi D@SourcePos, ecx D@InsertLength
            rep movsb

            If eax < D@DelLength
                mov esi D@SourcePos | add esi D@DelLength
                mov ecx D$SrcEditor.SourceEnd | sub ecx esi
                rep movsb
            End_If

        .End_If

        mov eax D@InsertLength | sub eax D@DelLength
        sub D$SrcEditor.SourceLen 400 | add D$SrcEditor.SourceLen eax
        sub D$SrcEditor.SourceEnd 400 | add D$SrcEditor.SourceEnd eax
EndP


[OriginalMenuIDs: ? #100]
; 'uMenu' comments
; We read the original Menu Items IDs yet in the new MenuEx Table:

SaveOriginalMenuIDs: ; Original IDs at +8?   'PrepareDisMenuIDs'  'TurnThisMenuToExType'
    mov D$MenulistPtr MenuList, esi MenuList        ; (ID / Ptr / Size)

    mov eax D$esi, ecx D$esi+8, esi D$esi+4
    inc eax | mov D$FirstMenuId eax

    mov D$EndOfDisMenu esi | add D$EndOfDisMenu ecx

  ; Header:  'uMenu'
    add esi 8

    mov edi OriginalMenuIDs, eax 0, ecx 100 | rep stosd

    mov edi OriginalMenuIDs, edx 0, D$SeparatorsNumber 0, D$PopUpNumber 0

L0: movzx eax W$esi+8
    .If eax = 0             ; No ID >>> Separator or PopUp
        If W$esi+12 = 0     ; Separator (8 zeroed Words)
            add esi 16 | On esi < D$EndOfDisMenu, jmp L0<
                jmp L9>
        Else                ; PopUp (+4 is the Added 'HelpID' for Popups Items only)
            add esi 14
            While W$esi <> 0 | add esi 2 | End_While | add esi 2+4
            Align_On 4, esi
        End_If

    .Else
        stosd
L1:     add esi 14
        If esi < D$EndOfDisMenu
            While W$esi <> 0 | add esi 2 | End_While | add esi 2
            Align_On 4, esi
        Else
L9:         mov D$edi 0 | ret
        End_If

    .End_If

    On esi < D$EndOfDisMenu, jmp L0<

____________________________________________________________________________________________

[MenuCharsSet: B$ '&<>=?@0123456789_abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ.' 0
 MenuCharsLen: D$ len   MenuChar: B$ 0]

; Is a Char valid for Naming The Menu IDs?:

MenuChars:
        push ecx, edi
            mov ecx D$MenuCharsLen, edi MenuCharsSet, B$MenuChar &FALSE
            repne scasb | jnz L9>
                mov B$MenuChar &TRUE
L9:     pop edi, ecx
ret
____________________________________________________________________________________________

[MenuReadPointer: ?   EndOfDisMenu: ?    DisItemFlag: ?]

PrepareDisMenuIDs:  ; 'ClipEquates', 'ForceMenusExType', 'TurnThisMenuToExType'

    mov D$MenulistPtr MenuList, esi MenuList        ; (ID / Ptr / Size)

  ; Temporary consider the first Menu, the Main one.
  ; Add Checking for the Main Window Menu later.
    mov eax D$esi, ecx D$esi+8, esi D$esi+4

  ; Kill the High Bit saying that this is a Pointer to the name of a Named ID, if any:
    and eax 0FFFF

    inc eax | mov D$FirstMenuId eax

    mov D$EndOfDisMenu esi | add D$EndOfDisMenu ecx

    mov D$MenuEquateIndice 'M00_'
    mov eax D$MenulistPtr | sub eax MenuList
    mov ebx 12, edx 0 | div ebx                 ; > indice = 0, 1, 2, ...
    mov ebx 10, edx 0 | div ebx
    add B$MenuEquateIndice+2 dl
    mov edx 0 | div ebx
    add B$MenuEquateIndice+1 dl

  ; Header:  'uMenu'
    add esi 8 | mov D$MenuReadPointer esi

    mov edi DataForClipEquates, edx 0, D$SeparatorsNumber 0, D$PopUpNumber 0
    mov al '[' | stosb | mov D$StartOfItemsLine edi

    mov eax D$MenuEquateIndice | stosd | mov eax 'Menu' | stosd

    dec D$FirstMenuID | call WriteClipIDvalue | inc D$FirstMenuID

L0: push edi
        mov edi OneItemString, esi D$MenuReadPointer
        add esi 14
        movzx eax W$esi-2 | and eax (not &MF_END) | mov D$DisItemFlag eax

        .If esi < D$EndOfDisMenu
            While W$esi <> 0
L1:             lodsw
                    call MenuChars | On B$MenuChar = &FALSE, mov al '_'
                stosb
            End_While | lodsw | stosb
            On D$DisItemFlag <> 0, add esi 4
            Align_On 4, esi | mov D$MenuReadPointer esi
        .Else
            pop edi
            While B$edi-1 <= ' ' | dec edi | End_While
            mov al ']' | stosb | mov al 0 | stosb | ret
        .End_If
    pop edi

    mov esi OneItemString

    While B$esi = tab
        inc esi
    End_While
    If B$esi = 0
        inc D$SeparatorsNumber | inc edx | jmp L0<<
    End_If

    If D$DisItemFlag <> 0
        inc D$PopUpNumber | inc edx | jmp L0<<
    End_If

T0: mov esi OneItemString, eax D$MenuEquateIndice | stosd
    While B$esi <= ' '
        lodsb                                           ; strip leading tabs and spaces
    End_While

L3: lodsb | cmp al 0 | je L4>
        On al = '&', jmp L3<                            ; do not write '&'
        On al = tab  , jmp L4>                          ; do not write 'hot keys'
        On al < '0', mov al '_'
        If al = '_'
            On B$edi-1 = '_', jmp L3<                   ; only one '_' at a time
        End_If
        stosb | jmp L3<                                 ; name

L4: call WriteClipIDvalue | inc edx | jmp L0<<

____________________________________________________________________________________________

[TempoSource: ?]

; Writes the [Menus IDs] into the Source.

WriteDisMenuIDs:
    mov ecx D$SrcEditor.SourceLen | add ecx 1_000_000
    call 'RosMem.VMemAlloc' TempoSource, ecx

  ; Make a temporary Copy:
    mov esi D$SrcEditor.SourceStart, edi D$TempoSource, ecx D$SrcEditor.SourceLen

    Align_On 4 ecx | shr ecx 2 | rep movsd

  ; Now Tempo >>> Original Source (simpler than killing all associated Variables)
  ; (edx = How many added Bytes):

    mov edi D$MainWindowProcIsThere, esi edi
    sub esi D$SrcEditor.SourceStart | add esi D$TempoSource

  ; Start the Insert after a CRLF:
    While W$edi-2 <> CRLF | dec edi | dec esi | End_While

  ; Kep track of the original Source Last Chunk length:
    mov ebx D$SrcEditor.SourceEnd | sub ebx edi

    mov al '_'
    mov ecx DRAWLINELEN | rep stosb | mov W$edi CRLF | add edi 2
    mov ecx DRAWLINELEN | rep stosb | mov D$edi CRLF2 | add edi 4

    mov edx (DRAWLINELEN+2+DRAWLINELEN+4)

    push esi
        mov esi DataForClipEquates

        While B$esi <> 0 | movsb | inc edx | End_While
    pop esi

    mov D$edi CRLF2 | add edi 4 | add edx 4

    mov ecx ebx | add ecx 400       ; Security CRLFs Tail
    rep movsb

    add D$SrcEditor.SourceLen edx | add D$SrcEditor.SourceEnd edx

    call 'RosMem.VMemFree' D$TempoSource | mov D$TempoSource 0
ret

____________________________________________________________________________________________
;;
  See if the Line before "call 'USER32.RegisterClassA'" is some "push Dataxxxx", 
  wich would provide the Structure Pointer:
;;
GetMainWindowProcFromStructure:
    mov esi D$LastRegisterClass
    While B$esi <> CR | dec esi | End_While
    While B$esi <> LF | dec esi | End_While
    While B$esi <= ' ' | inc esi | End_While
    On D$esi <> 'push', jmp L9>>

    add esi 5 | mov edi RegisterClassStructure
    While B$esi > ' ' | movsb | End_While | mov B$edi 0
;;
  At this point we know the Structure is declared in Data or ?Data. It may either be
  filled at write time or at run time. See first if the second (or third) Member of
  the Structure provides directely the 'MainWindowProc' label:
;;
    mov esi RegisterClassStructure, edi D$SrcEditor.SourceStart
    call FirstDisSearch | On edi >= D$SrcEditor.SourceEnd, jmp L9>>
    inc edi
    If D$ClassEx = 4
        While B$edi <> ':' | inc edi | End_While | inc edi
    End_If
    While B$edi <> ':' | inc edi | End_While
    add edi 2
    If D$edi = 'Code'
        mov D$CodeToMainWindowProc edi | jmp L9>>
    End_If
;;
  The MainWindowProc Label was not written directely in the Structure. It is filled
  at run time. Is the Structure Record accessed from somewhere in the Source? We first
  Add 4 or 8 to the pushed Label found when calling 'USER32.RegisterClass...' 
  (RegisterClassEx Structure has one dword for size in first Pos), and re-run a search
  of this Label evocation in Code:
;;
    .If B$ClassEx = 4
        mov esi RegisterClassStructure | While B$esi+1 <> 0 | inc esi | End_While
L0:     mov al B$esi | sub al '0' | On al > 9, sub al 7 | add al B$ClassEx
        If al > 0F
            mov bl al | sub al 010 | mov bl 1
        Else
            mov bl 0
        End_If
        add al '0' | On al > '9', add al 7 | mov B$esi al
        If bl > 0
            dec esi | jmp L0<
        End_If
    .End_If

    mov esi RegisterClassStructure, edi D$EndOfDisData | call FirstDisSearch

    .While edi < D$SrcEditor.SourceEnd
        While B$edi <> ' ' | inc edi | End_While | inc edi

        If D$edi = 'Code'
            mov D$CodeToMainWindowProc edi | ret
        Else
            mov esi RegisterClassStructure | call NextDisSearch
        End_If
    .End_While
L9: ret


[MainWindowProcIsThere: ?]

WriteMainWindowProc:
L1: mov esi D$CodeToMainWindowProc, edi RegisterClassStructure
    While B$esi > ' ' | movsb | End_While
    On B$edi-1 = ']', dec edi
    mov B$edi ':', B$edi+1 0

    mov esi RegisterClassStructure, edi D$EndOfDisData | call FirstDisSearch

    mov D$MainWindowProcIsThere edi

  ; Make room for CRLF 'MainWindowProc: ':
    push edi
        mov esi D$SrcEditor.SourceEnd | add esi 400
        mov ecx esi | sub ecx edi | inc ecx
        mov edi esi | add edi 18
        std | rep movsb | cld
        add D$SrcEditor.SourceEnd 18 | add D$SrcEditor.SourceLen 18
    pop edi

    mov W$edi CRLF | add edi 2
    mov D$edi 'Main', D$edi+4 'Wind', D$edi+8 'owPr', D$edi+12  'oc: '

L9: ret
____________________________________________________________________________________________


Proc WriteDisTITLE:  ; 'DisTitle'
    Arguments @Output, @TitleCount
    Uses edi

    call UpdateDisTitle D@Output, D@TitleCount
    mov edi eax
    add eax (TITLE_MAX/2) | mov D$NextDisTITLE eax
    mov D$edi '    ' | add edi 4
    mov eax edi

EndP



____________________________________________________________________________________________
;;
  Problem: When Pointers to either Code or Data are found inside Data, we have to
  choose if they effectively are Pointers or not. It is statistically possible that
  what appears to possiblily be a Pointer, be nothing else but the result of random
  Needless to say, the bigger size the targetted File is, the more chances we have
  for a wrong interpretation.
  
  In such case, wrongly interpreting a random flow of Bytes as a Pointer is not
  catastrophic. The reverse is... : Say we have a dWord like 040301A that we suspect
  to be a Code Pointer. Now, if we do not validate the 'Code040301A' interpretation,
  the Application will hang after re-compilation, because what was located at 040301A
  in the original file has no chance to be at the same Address after re-compilation
  (because of Code size variations across various Compiler, because of PE Sections
  ordering, and so on...). I other words, once re-compiled, 'Code040301A' Value will
  not be 040301A (unless the targetted File had been builded with RosAsm).
  
  So, the better way is to validate those Pointers each time it is possible, when
  interpreting and writing the Data.
  
  For Data Pointers to Data, there is zero problem. In the worst cases, we may, for
  example, induce a no use Data Label, that will, fore example, cut a String presentation,
  into 2 sub-Strings, but this will not change a thing for the re-Compilation. Only
  the Data content (in place of that Pointer will be wrong, and user can restore it
  from the Label Name, if necesary, by hand).
  
  For Code, the problem is about not cutting into the middle of a valid Instruction.
  This is why, before runing 'CheckPointersInData', we have first run
  'DisassembleForIntructions' one shot (for having all Instructions Flaged INSTRUCTION).
  
  Here, we simply Flag the Data Part of RoutingMap, with INDIRECT, for making the 
  interpretations easier. We verify, also that any Pointer to Code does
  not break an Instruction into two. So, the possibilities for wrongly validating a 
  Pointer to Code is divided by 3 or 4...
;;

CheckPointersInData:
    mov esi D$SectionsMap, edx D$EndOfSectionsMap | sub edx 4
    add esi D$FirstSection

    .While esi < edx
    mov eax esi | sub eax D$SectionsMap | add eax D$DisImageBase

        ...If B$esi =  DATAFLAG
          ; We read the dWord Values of each Data in the PE:
L1:         mov eax esi | sub eax D$SectionsMap | add eax D$UserPeStart
            mov eax D$eax | sub eax D$DisImageBase | add eax D$UserPeStart
          ; Is it pointing somewhere inside the PE?
            ..If eax > D$UserPeStart
                .If eax < D$UserPeEnd
                    call IsItTruePointer | cmp eax 0 | je L5>>

                  ; Yes, say it in SizesMap:
                    mov ebx esi | sub ebx D$SectionsMap | add ebx D$SizesMap
                    or B$ebx POINTER

                  ; Yes > read the Pointer Section Flag:
                    sub eax D$UserPeStart | add eax D$SectionsMap
                    mov bl B$eax | and bl CODEFLAG+DATAFLAG+VIRTUALFLAG | jz L5>>
                        sub eax D$SectionsMap | add eax D$RoutingMap
                        or B$eax EVOCATED
                        If bl = CODEFLAG
                            test B$eax INSTRUCTION | jz L5> ; Do not kill a valid instruction.
                              ; Write the Code Routing Map:
                                or B$eax NODE+ACCESSED+LABEL
                              ; Write the Data Routing Map:
L2:                             mov eax esi |  sub eax D$SectionsMap | add eax D$RoutingMap
                                or B$eax INDIRECT
                                add esi 3       ; +1 down here > next dWord.
                        Else_If bl = DATAFLAG
                          ; Do not destroy a valid Data Type: ???
                            mov eax esi |  sub eax D$SectionsMap | add eax D$SizesMap
                          ;  cmp D$eax 0 | jne L5>
                            sub eax D$SizesMap | add eax D$RoutingMap
;;
  Problem: For Erde, it needs 'INDIRECT'. For the big File it needs 'EVOCATED'.
  This should indicate a problem in the Data outputing...
;;
                            or B$eax INDIRECT ;+EVOCATED+LABEL
                            add esi 3
                        End_If
                .End_If
            ..End_If
        ...End_If

L5:     inc esi
    .End_While

  ; Now, force a dummy Label to be outputed at the first and after last INDIRECT
  ; references (first and last of a flow of pointers, in order to ease the Data
  ; interpretations output, and group in one single set, flows of Pointers).
    mov esi D$SectionsMap | add esi D$FirstSection

    .While esi < edx
        If B$esi = DATAFLAG
            mov eax esi | sub eax D$SectionsMap | add eax D$RoutingMap

            test B$eax INDIRECT | jz L5>
                mov D$eax LABEL+EVOCATED+INDIRECT  ; 04A
L1:             add eax 4 | add esi 4
                test B$eax INDIRECT | jz L3>
                test B$eax LABEL+EVOCATED | jnz L3>
                    mov D$eax 0 | jmp L1<
L2:
L3:             or B$eax LABEL+EVOCATED

        Else
L5:         inc esi
        End_If

    .End_While
ret
____________________________________________________________________________________________

;;
  In RosAsm Assembler, the Table Sizes (usually zeroed Tables), are limited,
  on purpose (they could as well not be limited...), to push the users to good
  programming practices. So, in the Disassembler we need a Routine for splitting
  these too big Tables, by emitting (forcing) a dummy Label, that has no other
  purpose but forcing the Assembler to eat such demential Tables, and to kill the limitation.
;;

SplitBigData:
    mov esi D$SectionsMap, edx D$EndOfSectionsMap | add esi D$FirstSection
    mov ebx esi | sub ebx D$SectionsMap | add ebx D$RoutingMap

    .While esi < edx
        mov al B$esi

        .If al = DATAFLAG
            mov ecx 4
            While B$esi = al
                inc esi | inc ecx | inc ebx | On esi >= edx, ret
                test B$ebx EVOCATED+LABEL | jz L1>
                    mov ecx 4

L1:             If ecx >= LOOPDATAMAX
                    mov ebx esi | sub ebx D$SectionsMap | add ebx D$RoutingMap
                    or B$ebx LABEL+EVOCATED
                    ;sub ebx D$RoutingMap | add ebx D$DisImageBase | hexprint ebx
                    mov ecx 4
                End_If
            End_While

        .Else_If al = VIRTUALFLAG
            mov ecx 4
            While B$esi = al

                inc esi | inc ecx | inc ebx | On esi >= edx, ret
                test B$ebx LABEL | jz L1>
                    mov ecx 4

L1:             If ecx >= LOOPVDATAMAX
                    mov ebx esi | sub ebx D$SectionsMap | add ebx D$RoutingMap
                    or B$ebx LABEL+EVOCATED
                    ;sub ebx D$RoutingMap | add ebx D$DisImageBase | hexprint ebx
                    mov ecx 4
                End_If
            End_While

        .End_If

        inc esi | inc ebx

    .End_While
ret
____________________________________________________________________________________________

FlagsCoherency:
    mov esi D$SizesMap, edx D$EndOfSizesMap | add esi D$FirstSection
    mov ebx esi | sub ebx D$SizesMap | add ebx D$RoutingMap

    .While esi < edx
        mov eax ebx | sub eax D$RoutingMap | add eax D$SectionsMap
        On B$eax <> DATAFLAG, jmp L2>>

        test B$esi FP4 | jz L1>
            ;call IsLabelInsideFp 4
            and D$ebx 0FF
            mov D$esi 0, B$esi FP4 | jmp L2>>
            ;mov B$esi FP4 | jmp L2>>

L1:     test B$esi FP8 | jz L1>
            ;call IsLabelInsideFp 8
            and D$ebx 0FF | mov D$ebx+4 0
            mov D$esi 0, D$esi+4 0, B$esi FP8 | jmp L2>>

            ;mov B$esi FP8 | jmp L2>>

L1:     test B$esi FP10 | jz L1>
            ;call IsLabelInsideFp 10
            and D$ebx 0FF | mov D$ebx+4 0, W$ebx+8 0
            mov D$esi 0, D$esi+4 0, W$esi+8 0, B$esi FP10 | jmp L2>
           ;mov B$esi FP10 | jmp L2>>

L1:     test B$esi DWORD | jz L1>
            ;call IsDwordString | On eax = &TRUE, jmp L2>
            ;and D$ebx 0FF
            mov B$esi DWORD | jmp L2>

L1:     Test B$esi STRINGS | jz L1>
            mov al POINTER+DWORD | not al | and B$esi al

L1:     Test B$esi POINTER | jz L2>
;;
            push ebx
                sub ebx D$RoutingMap | add ebx D$UserPeStart | mov eax D$ebx
                sub eax D$DisImageBase | add eax D$SectionsMap
                On eax < D$SectionsMap, jmp L4>
                On eax > D$EndOfSectionsMap, jmp L4>
                   ; If B$eax = CODEFLAG
                   ;     sub eax D$SectionsMap | add eax D$RoutingMap
                   ;     test B$eax INSTRUCTION | jnz L3>

L4:                         ;pop ebx | push ebx
                            ;sub ebx D$RoutingMap | add ebx D$DisImageBase
                            ;hexprint ebx
                            ;mov D$MapingBase ebx
                            ;map

                            xor B$esi POINTER
                   ; End_If
L3:         pop ebx
;;
L2:     inc esi | inc ebx
    .End_While
ret


[LabelInsideFP: ?]

;;
  FP Data may be crossed over by Strings Recognitions.
  
  In such cases, the FP is Prevalent, and we push the String Label downward.
;;

Proc IsLabelInsideFp:
    Argument @N

        mov B$LabelInsideFP &FALSE

      ; ebx >>> RoutingMap, first FP Byte.
        mov eax 1, ecx D@N | dec ecx

L0:     test B$ebx+eax LABEL | jz L1>
            mov B$LabelInsideFP &TRUE
L1:     inc eax | loop L0<

        On B$LabelInsideFP = &TRUE, or B$ebx+eax LABEL
EndP
____________________________________________________________________________________________

Proc FlagsCleaner:
    Uses ecx, edx, esi, ebx, eax

    mov ecx D$SectionsMap, edx D$EndOfSectionsMap, esi D$RoutingMap, ebx D$SizesMap
    mov eax (not (INSTRUCTION+NODE+EXPORTNODE+PUSH_EBP))

    .While ecx < edx
        ; Data cannot assume any of these Routing Flags:
        If B$ecx = DATAFLAG
            xor al EXPORTNODE
            and B$esi al
            xor al EXPORTNODE
        ; Same for VirtualData:
        Else_If B$ecx = VIRTUALFLAG
            and B$esi al
        ; Code cannot assume any Size Flag:
        Else_If B$ecx = CODEFLAG
            mov B$ebx 0
        End_If

        inc ecx, esi, ebx

    .End_While

EndP
____________________________________________________________________________________________

;;
  eax points to a supposed Pointer in the PE data section.
  Might not be a true Pointer but, as well, a String, unicode String, or anything else.
;;

IsItTruePointer:
    pushad
      ; esi points to 'SectionsMap'. Read the real PE Value:
        sub esi D$SectionsMap | add esi D$UserPeStart | mov eax D$esi

      ; Do not break any Label:
        mov ebx esi | sub ebx D$UserPeStart | add ebx D$RoutingMap
        test D$ebx ((LABEL shl 24)+(LABEL shl 16)+(LABEL shl 8)) | jz L1>
            and B$ebx (not INDIRECT)
            popad | mov eax 0 | ret

      ; First, do not break any identifed Data Type:
L1:     mov ebx esi | sub ebx D$UserPeStart | add ebx D$SizesMap
        If D$ebx <> 0
            popad | mov eax 0 | ret
        End_If



      ; Do not break an Evocated Ascii String:
        mov edx D$TruthAsciiTable
        mov eax 0 | add esi 3 | add ebx 3 | mov al B$esi

        push esi, ebx
            While B$edx+eax = GOODASCII
                If B$ebx <> 0
                    test B$ebx BYTE | jz L2>
                        or B$ebx STRINGS
                        pop ebx, esi | popad | mov eax 0 | ret
                End_If

                dec esi | dec ebx
                mov al B$esi
            End_While

L2:     pop ebx, esi

      ; Do not break an Evocated Unicode String:
        mov al B$esi
        If al = 0
            dec esi | dec ebx
            mov al B$esi
        End_If

        While B$edx+eax = GOODASCII
            On B$esi+1 <> 0, jmp L2>

            If B$ebx <> 0
                test B$ebx WORD | jz L2>
                    or B$ebx STRINGS
                    popad | mov eax 0 | ret
            End_If

            sub esi 2
            dec ebx | cmp B$ebx 0 | jne L2>
            dec ebx

            mov al B$esi
        End_While

L2:
    popad
ret
____________________________________________________________________________________________


CheckZeroEndedString:
    push edx
        mov ebx eax | sub ebx D$SectionsMap | add ebx D$UserPeStart
        mov edx D$TruthAsciiTable, eax 0

        push ebx
L0:         mov al B$ebx | inc ebx
            cmp B$edx+eax GOODASCII | je L0<
        pop eax

        cmp B$ebx-1 0 | ja L9>
        sub ebx eax | cmp ebx 5 | jb L9>

          ; Valid String found: Flag the String:
            sub eax D$UserPeStart | add eax D$RoutingMap | or B$eax STRINGS+BYTE
          ; FLAG the Pointer:
            mov eax esi | sub eax D$SectionsMap | add eax D$RoutingMap | or B$eax POINTER

            add esi 3
L9: pop edx
ret
____________________________________________________________________________________________

WriteLabelFromEsi:
    On esi = D$LastWrittenLabel, ret
    mov ebx esi | sub ebx D$UserPeStart | add ebx D$DisImageBase
            push ebx
            mov ax 0A0D | stosw
            mov D$edi 'Code' | add edi 4
            push 0-1
L0:         mov eax ebx | shr ebx 4 | and eax 0F
            add eax '0' | On eax > '9', add eax 7
            push eax
            cmp ebx 0 | ja L0<
            mov B$edi '0' | inc edi
L0:         pop eax | cmp eax 0-1 | je L9>
            mov B$edi al | inc edi | jmp L0<
L9:         mov W$edi ': ' | add edi 2
        pop eax
        call WriteLocalLabelFromEax
ret


[ItWasAlignment: ?]

; In: ebx (> eax) > RoutingMap // esi > CodeTest // edi > CodeSource
WriteDBandData:
    mov B$ItWasAlignment &FALSE
  ; May be Valid Code, but not ACCESSED:
; (This first part should no more be of any use).
    test B$ebx PUSH_EBP | jz L1>
        push ebx
L0:         inc ebx | cmp ebx D$EndOfRoutingMap | je L0>
            test B$ebx ACCESSED | jnz L0>
                mov eax ebx | sub eax D$RoutingMap | add eax D$UserPestart
                .If B$eax = 05D                 ; pop ebp
                    If B$eax+1 = 0C3            ; ret
                        inc ebx
                        mov ecx ebx | pop ebx | call ReFlagNonaccessed ; | jmp L9>>
                        mov B$NonAccessedByteWritten &FALSE, B$LabelWritten &FALSE | ret
                    Else_If B$eax+1 = 0C2   ; ret n (n dWord aligned)
                        Test B$eax+2 00_11 | jnz L0>
                            add ebx 3
                            mov ecx ebx | pop ebx | call ReFlagNonaccessed ; | jmp L9>>
                            mov B$NonAccessedByteWritten &FALSE, B$LabelWritten &FALSE | ret
                    End_If
                .End_If
            jmp L0<
L0:     pop ebx

  ; May be a 'NOP' or 'Int 3', or... , Alignment:
L1: call AlignRecognition ebx, D$EndOfRoutingMap

    If B$ItWasAlignment = &TRUE
        mov D$edi 'Alig', W$edi+4 'n ' | add edi 6
        move D$edi D$Alignement | add edi 4
        mov D$StartOfDisLine esi | add esi D$Alignementlenght
        On B$WithCommentedHexa = &TRUE, call CommentHexa
        NextDisLine | jmp L9>>
    End_If

L2: mov eax ebx
    push esi
       ; If B$LabelWritten = &FALSE
            push eax
                call WriteLabelFromEsi | NextDisLine
            pop eax
       ; End_If
;;
pushad
mov eax esi | sub eax D$UserPeStart | add eax D$DisImageBase
On eax = 0401354, int3
popad
;;
        call WriteDisCodeLabel
      ; Durty: Need a version without the CRLFs:
        While B$edi <> ':' | dec edi | End_While | inc edi
        mov B$edi ' ' | inc edi

        mov edx eax, ecx 0
        mov D$edi 'DB  ' | add edi 3

L0:     test B$edx ACCESSED | jnz L5>  ; 01F
        test B$edx EVOCATED | jz L3>
            pushad
                call WriteDisCodeLabel
            popad
           ; mov B$edi CR, B$edi+1 LF, D$edi+2 '    ' | add edi 6

L3:         movzx eax B$esi | inc esi
            If eax < 010
                mov D$edi '    ' | inc edi
                On eax = 0, inc edi
            End_If
            call WriteEax
            mov B$edi ' ' | inc edi | inc ecx
            If ecx = 20
                mov B$edi-1 ','
                NextDisLine | mov D$edi '    ' | add edi 3
                mov ecx 0
            End_If
            inc edx
            If edx < D$EndOfRoutingMap
                test B$edx EVOCATED | jnz L5>
                jmp L0<
            End_If

L5:     On D$edi-3 = '    ', sub edi 3 ; <--- Probably stupid.
        NextDisLine
        mov ecx esi
    pop esi

    sub ecx esi | jecxz L9>
    mov ebx esi | call WriteCommentedAsciiData | NextDisLine
    .If B$ItWasReallyAscii = &FALSE
        If ecx > 3
            call WritedCommentedWordsData | NextDisLine
        End_If
    .End_If

L9: mov B$NonAccessedByteWritten &TRUE, B$LabelWritten &FALSE
ret

;;
[AlignNop: B$ 090
 AlignInt3: 0CC
 AddB_eaxAl: 0 0
 LeaEspLong: 08D 0A4 024 0 0 0 0    ; lea esp D$esp+00 >>> 8D A4 24 00 00 00 00
 LeaEsiLong: 08D 0B4 026 0 0 0 0    ; lea esi D$esi+00 >>> 8D B4 26 00 00 00 00
 LeaEsp: 08D 064 024 0              ; lea esp D$esp+00 >>> 8D 64 24 00 
 LeaEcx: 08D 049 0                  ; lea ecx D$ecx+00 >>> 8D 49 00 
 LeaEbx: 08D 09B 0 0 0 0            ; lea ebx D$ebx+00 >>> 8D 9B 00 00 00 00
 AddEax0: 05 0 0 0 0                ; add eax 0 >>> 05 00 00 00 00 
 MovEdiEdi: 08B 0FF                 ; mov edi edi >>> 8B FF 
 MovEsiEsi: 089 0F6                 ; mov esi esi >>> 89 F6 
 ]

[AlignTable: AlignNop 1, AlignInt3 1, AddB_eaxAl 2, LeaEspLong 7, LeaEsp 4, LeaEcx 3,
             LeaEbx 6, AddEax0 5, MovEdiEdi 2
             0 0]
;;

[AlignTablePointer: ?    Alignement: ?   Alignementlenght: ?]

Proc AlignRecognition:
    Arguments @RoutingMap, @EndOfRoutingMap
    Uses ecx, ebx

    mov B$ItWasAlignment &FALSE
    ; esi > UserPe
    ; ebx > RoutingMap . How many Bytes?

    ; Calculate number of unaccessed bytes
    mov ecx 0
    mov ebx D@RoutingMap
    .Do
        .Test_If B$ebx ACCESSED
            On ecx = 0, ExitP
            mov D$Alignementlenght ecx
            On ecx > 100, ExitP
            .If ecx > 080
                Test_If_Not ebx 00_1111_1111
                    mov D$Alignement '0100'
                    mov B$ItWasAlignment &TRUE
                Test_End
            .Else_If ecx > 040
                Test_If_Not ebx 00_0111_1111
                    mov D$Alignement '080 '
                    mov B$ItWasAlignment &TRUE
                Test_end
            .Else_If ecx > 020
                Test_If_Not ebx 00_0011_1111
                    mov D$Alignement '040 '
                    mov B$ItWasAlignment &TRUE
                Test_End
            .Else_If ecx > 010
                Test_If_Not ebx 00_0001_1111
                    mov D$Alignement '020 '
                    mov B$ItWasAlignment &TRUE
                Test_End
            .Else_If ecx > 08
                Test_If_Not ebx 00_1111
                    mov D$Alignement '010 '
                    mov B$ItWasAlignment &TRUE
                Test_End
            .Else_If ecx > 04
                Test_If_Not ebx 00_0111
                    mov D$Alignement '08  '
                    mov B$ItWasAlignment &TRUE
                Test_End
            .Else
                Test_If_Not ebx 00_0011
                    mov D$Alignement '04  '
                    mov B$ItWasAlignment &TRUE
                Test_End
            .End_If
            ;mov B$ItWasAlignment &TRUE
            ExitP
        .Test_End

        inc ecx | inc ebx
    .Loop_Until ebx >= D@EndOfRoutingMap

EndP

AlignRecognition_OLd:
    mov B$ItWasAlignment &FALSE
    pushad
      ; esi > UserPe
      ; ebx > RoutingMap . How many Bytes?
        mov ecx 0
L0:     test B$ebx ACCESSED | jnz L1>
            inc ecx | inc ebx | cmp ebx D$EndOfRoutingMap | jb L0<

L1:   ; ecx = How many Bytes unaccessed.
        On ecx = 0, jmp L9>>

        mov D$Alignementlenght ecx

        .If ecx > 0100
            jmp L9>>
        .Else_If ecx > 080
            test ebx 00_1111_1111 | jnz L9>>
                mov D$Alignement '0100'
        .Else_If ecx > 040
            test ebx 00_0111_1111 | jnz L9>>
                mov D$Alignement '080 '
        .Else_If ecx > 020
            test ebx 00_0011_1111 | jnz L9>>
                mov D$Alignement '040 '
        .Else_If ecx > 010
            test ebx 00_0001_1111 | jnz L9>>
                mov D$Alignement '020 '
        .Else_If ecx > 08
            test ebx 00_1111 | jnz L9>>
                mov D$Alignement '010 '
        .Else_If ecx > 04
            test ebx 00_0111 | jnz L9>>
                mov D$Alignement '08  '
        .Else  ; _If ecx > 0
            test ebx 00_0011 | jnz L9>>
                mov D$Alignement '04  '
        .End_If

        mov B$ItWasAlignment &TRUE
L9: popad
ret

;;
  Supposed no more use Instructions checking, because, at that stage, if no pointer
  has been found anywhere in the File to this Location, we can suppose this is neither
  Code nor Data, and that, anyway, even if it was not Alignment, this interpretation
  would not change a thing: The rebuilt would be wron,g in any case. So...
;;
L0:     lodsb

        ..If al = 090                   ; nop
            dec ecx | cmp ecx 0 | ja L0<

        ..Else_If al = 0CC              ; int 3
            dec ecx | cmp ecx 0 | ja L0<

        ..Else_If al = 0
            If B$esi = 0                ; add B$eax al >>> 0 0
                inc esi | sub ecx 2 | jc L9>>
                cmp ecx 0 | ja L0<
            End_If
           ; dec esi
           ; While B$esi = 0
           ;     inc esi | dec ecx | jc L9>>
           ; End_While
           ; cmp ecx 0 | ja L0<

        ..Else_If al = 08D              ; lea esp D$esp+00 >>> 8D A4 24 00 00 00 00
            .If D$esi = 024A4
                If W$esi+4 = 0
                    add esi 6 | sub ecx 7 | jc L9>>
                    cmp ecx 0 | ja L0<
                End_If

            .Else_If D$esi = 0B6       ; lea esi D$esi >>> 8D B6 00 00 00 00
                                       ; LeaEsiLong2 --> Guga
                If B$esi+4 = 0
                    add esi 5 | sub ecx 6 | jc L9>>
                    cmp ecx 0 | ja L0<<
                End_If
            .Else_If D$esi = 026B4      ; lea esi D$esi+00 >>> 8D B4 26 00 00 00 00
                If W$esi+4 = 0
                    add esi 6 | sub ecx 7 | jc L9>>
                    cmp ecx 0 | ja L0<<
                End_If
            .Else_If D$esi-1 = 024648D  ; lea esp D$esp+00 >>> 8D 64 24 00
                add esi 3 | sub ecx 4 | jc L9>>
                cmp ecx 0 | ja L0<<
            .Else_If D$esi = 09B        ; lea ebx D$ebx+00 >>> 8D 9B 00 00 00 00
                If B$esi+4 = 0
                    add esi 5 | sub ecx 6 | jc L9>>
                    cmp ecx 0 | ja L0<<
                End_If
            .Else_If W$esi = 049        ; lea ecx D$ecx+00 >>> 8D 49 00
                add esi 2 | sub ecx 3 | jc L9>>
                cmp ecx 0 | ja L0<<
            .Else_If W$esi = 040        ; lea eax D$eax+00 >>> 8D 40 00
                add esi 2 | sub ecx 3 | jc L9>>
                cmp ecx 0 | ja L0<<
            .End_If

        ..Else_If al = 05               ; add eax 0 >>> 05 00 00 00 00
            If D$esi = 0
                add esi 4 | sub ecx 5 | jc L9>>
                cmp ecx 0 | ja L0<<
            End_If

        ..Else_If al = 089              ; mov esi esi >>> 89 F6
            If B$esi = 0F6
                inc esi | sub ecx 2 | jc L9>>
                cmp ecx 0 | ja L0<<
            End_If

        ..Else_If al = 08B              ; mov edi edi >>> 8B FF
            If B$esi = 0FF
                inc esi | sub ecx 2 | jc L9>>
                cmp ecx 0 | ja L0<<
            Else_If B$esi = 0C0         ; mov eax eax >>> 8B C0
                inc esi | sub ecx 2 | jc L9>>
                cmp ecx 0 | ja L0<<
            End_If
        ..End_If

L5:     On ecx = 0, mov B$ItWasAlignment &TRUE

L9: popad
ret

____________________________________________________________________________________________

;;
  After having analyzed all possible Code, but, before the Negative Recogition,
  if a complete Section holds nothing but Data, we can bet that it is a true
  Data Section, without any Code inside.
  
  Seems to be of little help.
;;


Proc FlagTrueDataSection:

    If B$ForcedataSectiontoData = &TRUE
        call FlagFullTrueDataSection
    Else
        call FlagLimitedDataSection
    End_If

EndP

; Convert all data sections to pure data (Respecting, eventual REsources, Imports, Export Flags, in the middle of the section)

FlagFullTrueDataSection:
    mov ecx D$DisNumberOfSections

    GetPeHeader SectionsHeaders

L0: mov ebx D$eax+SECTION_FLAG | test ebx &IMAGE_SCN_MEM_EXECUTE | jnz L8>>

    ...If ebx = &IMAGE_SCN_CNT_INITIALIZED_DATA__&IMAGE_SCN_MEM_READ__&IMAGE_SCN_MEM_WRITE
        push eax, ecx
            mov esi D$eax+SECTION_RVA | add esi D$SectionsMap
            mov edx D$eax+SECTION_RVASIZE
            mov ebx D$eax+SECTION_FILESIZE
            On edx < ebx, xchg edx ebx
            add edx esi | add ebx esi

          ; If here, this Section holds nothing but data. Flag it all:
          ; but there are cases where a true data section may contains exported data or imported data
          ; or resources and so on that where pointed by the DataDirectory Section of the PE
          ; and also, eventually, if a byte was incorrectly flagged as Code, we need to reflag it as data.
          ; In all cases we must not touch any of the previously settled flags:VIRTUALFLAG, IMPORTFLAG,
          ; RESOURCESFLAG etc.
            .While esi < ebx
                If B$esi = 0 ; Only mark as data a byte that have no flag at all
                    mov B$esi DATAFLAG
                Else
                    ; In any other cases, see if eventually was flagged as code, we need to reset is as data, for precaution
                    Test_If B$esi CODEFLAG
                        mov B$esi DATAFLAG
                    Test_End
                End_If
                inc esi
            .End_While
            ; also, all the rest is virtual
            While esi < edx
                mov B$esi VIRTUALFLAG | inc esi
            End_While
        pop ecx, eax

    ...End_If

L8: add eax SECTIONHEADERSIZE | dec ecx | jnz L0<<
ret

; flag all data section when dataflag is found
FlagLimitedDataSection:
    mov ecx D$DisNumberOfSections

    GetPeHeader SectionsHeaders

L0: mov ebx D$eax+SECTION_FLAG | test ebx &IMAGE_SCN_MEM_EXECUTE | jnz L8>>

    ...If ebx = &IMAGE_SCN_CNT_INITIALIZED_DATA__&IMAGE_SCN_MEM_READ__&IMAGE_SCN_MEM_WRITE
        push eax, ecx
            mov esi D$eax+SECTION_RVA | add esi D$SectionsMap
            mov edx D$eax+SECTION_RVASIZE
            mov ebx D$eax+SECTION_FILESIZE
            On edx < ebx, xchg edx ebx
            add edx esi | add ebx esi

            push esi, ebx, edx
                .While esi < ebx
                    .If B$esi <> 0
                        If B$esi = DATAFLAG
                            ; OK.
                        Else_If B$esi = VIRTUALFLAG
                            ; OK.
                        Else
                            pop eax, eax, eax, ecx, eax | jmp L8>>
                        End_If
                    .End_If

                    inc esi

                .End_While

L5:         pop edx, ebx, esi

          ; If here, this Section holds nothing but data. Flag it all:
            While esi < ebx
                mov B$esi DATAFLAG | inc esi
            End_While
            While esi < edx
                mov B$esi VIRTUALFLAG | inc esi
            End_While

        pop ecx, eax

    ...End_If

L8: add eax SECTIONHEADERSIZE | dec ecx | jnz L0<<
ret

____________________________________________________________________________________________

DisAlign:
    mov esi D$SectionsMap | add esi D$FirstSection

    .While esi < D$EndOfSectionsMap
        ...If B$esi = CODEFLAG
            While B$esi = CODEFLAG
                inc esi | On esi >= D$EndOfSectionsMap, ret
            End_While

            ..If B$esi = 0
                mov ebx esi | inc esi
                While B$esi = 0
                    mov eax esi | sub eax D$SectionsMap | add eax D$RoutingMap
                    test B$eax LABEL | jnz L9>
                    inc esi | On esi >= D$EndOfSectionsMap, ret
                End_While

                .If B$esi = CODEFLAG
                    mov edx esi, ecx edx | sub ecx ebx

                    push esi, ebx
                        sub ebx D$SectionsMap | add ebx D$RoutingMap
                        mov esi ebx | sub esi D$RoutingMap | add esi D$UserPeStart
                        call AlignRecognition ebx, D$EndOfRoutingMap
                    pop ebx, esi

                    If B$ItWasAlignment = &TRUE
                        mov edi ebx, al CODEFLAG | rep stosb
                    End_If

                .End_If
            ..End_If
        ...End_If

L9:     inc esi
    .End_While
ret
____________________________________________________________________________________________

[NoDirectString: "; No direct Access found to this valid Code Chunk:
    "
 NoDirectStringLength: len]

ReFlagNonaccessed:
    push esi, ecx
        mov esi NoDirectString, ecx D$NoDirectStringLength
        sub edi 2 | rep movsb
    pop ecx, esi

  ; ebx > Start // ecx > End of Chunk that may be forced to ACCESSED, once the
  ; 'NoDirectString' Comment has been written:
    push edi
        sub ecx ebx | inc ecx | mov edi ebx, al ACCESSED | rep stosb
    pop edi
ret

____________________________________________________________________________________________
____________________________________________________________________________________________

[Prefixes: ?]

CommentHexa:
   ; mov al CR | stosb | mov al LF | stosb ;;; for Ret and ret n:
    If W$edi-2 = 0A0D
        sub edi 2
    End_If
    mov al ' ' | While edi < D$AlignedComment | stosb | End_While

    mov D$edi '  ; ' | add edi 4

    mov ebx D$StartOfDisLine ;| sub ebx D$Prefixes |
    mov D$Prefixes 0

    While ebx < esi
        movzx eax B$ebx | inc ebx
        mov ecx eax | shr ecx 4
        and eax 0F | and ecx 0F
        mov al B$HexaTable+eax, cl B$HexaTable+ecx
        shl eax 8 | or eax ecx | or eax 020200000 | stosd | dec edi
    End_While
ret
____________________________________________________________________________________________
____________________________________________________________________________________________

; StringsMap jobs

; Example: call GetStringsMap RoutingMap, esi

Proc GetStringsMapSymbol:
    Argument @Map, @Pointer
    Uses esi

    mov eax D@Pointer | sub eax D@Map | shl eax 2 | mov esi D$eax ; Wrong!!!

    If esi <> 0
        mov B$edi '_' | inc edi
        While B$esi > ' ' | movsb | End_While
    End_If

EndP























































