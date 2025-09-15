TITLE Assembler

;;

  'EncodeLines' 'NewSearchApiName'
____________________________________________________________________________________________
____________________________________________________________________________________________

 This part holds the various Routines envolved in the general Assembly process. No
 overall description can be given for them. The simpler way to understand the Assembler
 organisation is to start at 'AsmMain', and to follow up with Right-Click.

 At a TITLE point of vue, the Assembler is dispatched into 4 TITLEs:
 
 [Parsers] / [Assembler] / [AsmMain] / [Encoder]


 Just a quick description:
 
 Encodage of an instruction is done in 4 steps.

 In the first one, parameters are analyzed by '...ParameterAnalyze's routines. They
 tell us how many parameters, what kind of parameter each and if they are 'complex'
 (for exemple if SIB is needed); all needed variables and flags are set.

 In 'Encode', (second step) we do nothing else than 'routing' the more stupid way
 according with mnemonics and parameters. I did this this way to give the easiest
 access for new mnemonics adding. Killing to write but blazing fast and simple to
 maintain.

 When jumping out 'Encode', a third party performs ending fitting controls and writes
 true code in CodeList. This is this collection of small routines which names discribe
 the critical Intel significants like 'op_op_modReg2Rm_imm8'. I cut encodage itself
 in second and third steps just to make source shorter but these two steps are, in fact,
 one and same operation.

 At the very end of assembly job, a 'FillSymbol' routine fullfills the zeroed part of
 code with whished labels' adresses, either absolute or relative (at coding time these
 values may be unknown, and we work one pass. RosAsm is, as far as i know, the only
 one assembler that do it this way, with respect of user defined sizes).
____________________________________________________________________________________________
____________________________________________________________________________________________
;;


;;
    Main Functions
    
    OpenRosAsmPE
    ClearSaveFilter
    ClearChoosenFile
;;


[PAGESIZE 4096]

; some basic equates:
                    ; > (As concerned tables have 3 dwords per pointed resource),
                    ; > Allow 100 differents...

[MAXDIALOG 2100]     ; ... Dialogs.
[MAXMENU 2100]       ; ... Menus.
[MAXBITMAP 2100]     ; ... BitMaps
[MAXSTRINGS 65535]    ; ... In windows, the The maximum allowed number of strings resources are 65535
[MAXFONT 2100]
[MAXWAVE 2100]
[MAXAVI 2100]
[MAXRCDATA 2100]
[MAXCURSOR 2100]
[MAXICON 2100]
[MAXMANIFEST 2100]

[MAXRESOURCE 3500]   ; Allow, as a whole, 1000 different resources in one PE


[LINKERDEFAULT 0400000, DRIVERDEFAULT 010000]    [LinkerDllDefault: 0_1000_0000]

[tab 9]
[CR 13]
[LF 10]
[CRLF 0A0D]
[CRLF2 0A0D0A0D]
 ;PageMask 00_1111_0000_0000_0000   ; to check if a pointer reach next page
[PageMask 0FFFF_F000]
[ByteHighbit  080]
[WordHighbit  08000]
[dWordHighBit 08000_0000]

; For Encoding of reg field:
[regEax  00_0000  regAx   00_0000  regAl   00_0000  regEcx  00_0001  regCx   00_0001
 regCl   00_0001  regEdx  00_0010  regDx   00_0010  regDl   00_0010  regEbx  00_0011
 regBx   00_0011  regBl   00_0011  regEsp  00_0100  regSp   00_0100  regAh   00_0100
 regEbp  00_0101  regBp   00_0101  regCh   00_0101  regEsi  00_0110  regSi   00_0110
 regDh   00_0110  regEdi  00_0111  regDi   00_0111  regBh   00_0111]

; For Encoding of the Segment Register (sreg) Field:
[regEs  0000_0000  regCs  0000_1000  regSs  0001_0000  regDs  0001_1000
 regFs  0010_0000  regGs  0010_1000]

; For Encoding of Special-Purpose Register (eee) Field
; (Control Registers and Debug Registers cannot be used in applications. There need
;  privilege 0 and are for system - not implemented in 'Encode:' MOV to/from Debug/Control
;  registers))
[regCr0  00_0000  regCr2  00_0010  regCr3  00_0011  regCr4  00_0100
 regDr0  00_0000  regDr1  00_0001  regDr2  00_0010
 regDr3  00_0011  regDr6  00_0110  regDr7  00_0111]

; For encoding of FPU regs:
[regST0 0  regST1 1  regST2 2  regST3 3  regST4 4  regST5 5  regST6 6  regST7 7]

; For encoding of MMX registers:
[regMM0 0  regMM1 1  regMM2 2  regMM3 3  regMM4 4  regMM5 5  regMM6 6  regMM7 7]


; For Encoding of Operand Size (w) Bit

[ByteSize    0000        ; true wBit, when encoding, can only be 0 (byte size) or
 wordSize    0011        ; 1 (full size). Word / Double size discrimination
 doubleSize  0001        ; will be done by Operand-size override (066 if bit 2 set)
 QuadSize  000100        ; for FPU
 TenSize   001000        ; for FPU
 HalfSize  001111        ; for Packed BCD
 FPUsize   001010        ; for 108 bytes of FPU image > now X$ !!!!!
 OctoSize 0010000        ; for XMM memories
 Xsize        0FF]       ; for 'Fitting' with specific unregular size Opcodes
;;
 following are to fill 'Operands', which is a global image of what operands in a line.
 in some unregular cases, AL, AX and EAX may have specific encodage we can't' guess
 while analysing parameters. having symbols in order allow tests like:
    cmp Operands, RegToMem | ja >L1    instead of:
    cmp operands, RegToMem | je >L1    which solves this problem in case of no use
 of possible Areg by an instruction encodage.
;;
[RegToReg  1
 MemToReg  2
 RegToMem  3
 ImmToReg  4
 ImmToMem  5
 RegToImm  6  ; yes...: for 'out imm8, accum'
 ImmToImm  7  ; for ENTER and OUT
 ;;;  MemToMem  8  ; for FPU ???

 reg   1    ; for general registers
 sReg  2    ; for segment register
 cReg  3    ; for control registers
 dReg  4    ; for debug registers
 imm   5    ; immediate values
 mem   6    ; for memory symbolic adresses (.$ Labels)
 dis   7
 STreg 8    ; for FPU regs
 MMreg 9    ; for MMX regs
 XMMreg 10] ; for XMM regs

[bMem  'B'  ; byte sized memory
 uMem  'U'  ; Unicode string
 wMem  'W'  ; word size memory
 dMem  'D'  ; double word size memory
 qMem  'Q'  ; eight bytes size memory
 rMem  'R'  ; eight bytes size for FPU real numbers
 tMem  'T'  ; Ten bytes size  for FPU real numbers
 hMem  'H'  ; eight bytes size for FPU real numbers (to keep a while....)
 fMem  'F'  ; Four bytes size for FPU real numbers
 oMem  'O'  ; OctoWords XMM sizes
 xMem  'X'  ; Weird and XMM sizes

 NotFound 0FF]

; Where to jump:
[DownLong   00_1000    ; ja L9>>
 DownShort  00_0100    ; jmp L7>
 UpLong        0010    ; jz L0<<
 UpShort       0001]   ; loop L5<

; Labels flags:

[DataLabelFlag 00_0010
 CodeLabelFlag 00_0100
 DoneFlag      00_0001]

____________________________________________________________________________________________
____________________________________________________________________________________________

; Main asm memories:

[AsmTablesLength: ?]

Proc GetAsmTables:
    Arguments @pInput, @pOutput, @InputLenght

    call 'RosMem.VMemFree' D$IpTable | mov D$IpTable 0
    call 'RosMem.VMemFree' D$StatementsTable | mov D$StatementsTable 0
    call 'RosMem.VMemFree' D$StatementsTable2 | mov D$StatementsTable2 0
    call 'RosMem.VMemFree' D$PlainLabelList | mov D$PlainLabelList 0
    call 'RosMem.VMemFree' D$EquateList | mov D$EquateList 0
    call 'RosMem.VMemFree' D$MacroEquTxtData | mov D$MacroEquTxtData 0

    call GetResourcesSize

    add eax D@InputLenght | add eax 1_000_000 | mov D$AsmTablesLength eax
    call 'RosMem.VMemAlloc' D@pInput, eax; | add D$CodeSourceA 010
    call 'RosMem.VMemAlloc' D@pOutput, D$AsmTablesLength; | add D$CodeSourceB 010

EndP

; clear memory (CodeList now is a reuse of CodeSourceB):

Proc ReleaseAsmTables:

    call 'RosMem.VMemFree' D$CodeSourceA | mov D$CodeSourceA 0
    call 'RosMem.VMemFree' D$CodeSourceB | mov D$CodeSourceB 0
    call 'RosMem.VMemFree' D$LabelList | mov D$LabelList 0
    call 'RosMem.VMemFree' D$MacroList, | mov D$MacroList 0
    call 'RosMem.VMemFree' D$CodeRef | mov D$CodeRef 0
    call 'RosMem.VMemFree' D$DataRef | mov D$DataRef 0
    call 'RosMem.VMemFree' D$Relocation | mov D$Relocation 0
    call 'RosMem.VMemFree' D$ApiListA | mov D$ApiListA 0
    call 'RosMem.VMemFree' D$ApiListB | mov D$ApiListB 0
    call 'RosMem.VMemFree' D$DllList | mov D$DllList 0

    mov D$CookedErrorMessage 0

;;
    ; removed the profiler completelly. We already have a profile library for RosAsm called Codetune
    If B$ProfilerFlag = &TRUE
        call ReleaseProfilerTables
        mov B$ProfilerFlag &FALSE
    End_If
;;

EndP


Proc ReleaseMainFile:
    Arguments @pFileMem
    Uses edi

    mov edi D@pFileMem
    .If D$edi = 0
        mov D$SrcEditor.SourceStart 0
    .Else
        call 'RosMem.VMemFree' D$edi
        mov D$edi 0 | mov D$SrcEditor.SourceStart 0
    .End_If
    mov D$SrcEditor.CurrentTitle 0 ; needed to prevent crashing when replace the file or replace the source only or open again only the src


EndP

____________________________________________________________________________________________
____________________________________________________________________________________________

; Files access:
____________________________________________________________________________________________
____________________________________________________________________________________________

; 'Open File Name' Box:

[uFileFilter: ? #&MAX_PATH] [SaveFilter: ? #&MAX_PATH] [ChoosenFile: ? #&MAX_PATH]

[FilterPtr: 1  OpenFileTitle: 'Choose a file...' 0]

[UserPeStart: ?   UserPeLen: ?   UserPeEnd: ?]

[SourceHandle: 0
 ;SrcEditor.SourceLen: 0
 DestinationHandle: 0
 DestinationLen: 0
 NumberOfReadBytes: 0
 SourceFile: B$ 'Src.b', 0]  ;;  DestinationFile: 'Dest2.exe', 0, '                       ']

; All the second 0 in lists declarations are for mem size. We need it for 'VirtualFree'

[CodeSourceA: ? ? CodeSourceB: ? ?]

;;
  Beware: 'CodeSource' is *not* the Memory Chunk Pointer. 'CodeSource' is a Pointer to
  the Source inside 'UserPeStart'. See, for example 'ReleaseMainFile'.
  
  For a direct Allocation/Re-Allocation, it must be, for example:
  > call 'RosMem.VMemAlloc' UserPeStart 1_000_000 | move D$CodeSource D$UserPeStart
  
  The only case 'CodeSource' is a real Memory Chunk is while disassembling. The switch
  between the two pointer, with the wished release, is done when the Disassembly is 
  finished.
;;

[InstructionAptr: ?  InstructionBptr: ?]

;;
  'MacroList': |NAME|dWord1 dWord2 Byte|
  
  dWord1: Ptr to MacroData // dWord2: Lenght of these Data // Byte: Done Flag
;;

[EquateList: ? ?  MacroEquTxtData: ? ?  MacroList: ? ?  Relocation: ? ?  DataList: ? ?
 LabelList: ? ?   CodeList: ? ?   Coderef: ? ?    DataRef: ? ?     DllList: ? ?
 ApiListA: ? ?    ApiListB: ? ?]

; 'CodeRef' is: Dword | ... //... | Name | Dword1 dWord2 | // ....       ; 'CodeRefPtr'
;               ....|LabelName|........|LabelName|........|
; Where dWord is the Table Size.
; In the Records, Dword1 is a Pointer to CodeList and dWord2 a Pointer to Source.

; 'LabelList' is: Dword | ... // ...| Name | Dword1 Byte | // ....
; Where dWord is the Table Size.
; In the Records, Dword1 is the Pointer to CodeList, and Byte can be either/or:
; 'CodeLabelFlag', 'DataLabelFlag' , 'DoneFlag'

[EquateListSize: D$ 0]
[LabelListSize: D$ 0]
[MacroListSize: D$ 0]
[MacroDataSize: D$ 0]
[DataRefSize: D$ 0]

[EquateListPtr: ?]
[MacroEquTxtDataPtr: ?]
[MacroListPtr: ?]

[RelocationPtr: ?  DataListPtr: ?
 DataListPtrAtLastColon: ?
 LabelListPtr: ?   CodeListPtr: ?   CoderefPtr: ?    DataRefPtr: ?     DllListPtr: ?
 ApiListAPtr: ?    ApiListBPtr: ?]

[LenOfCode: ?  SourceReady: ?]

[SourceFilterPtr: 1  OpenSourceFileTitle: B$ 'Choose main asm file...' 0
                     OpenPEFileTitle: B$ 'Choose main RosAsm PE file...' 0
                     ChangeNameTitle: B$ 'Change the PE File Name...', 0
                     SaveDlgNameTitle: B$ 'Give the Dialog Template File Name', 0

 SourceFilesFilters: B$ 'Sources'     0  '*.asm'   0
                        'All'         0  '*.*'   0  0]

[PEFilesFilters: B$ 'Files (*.exe, *.dll, *.wll, *.vdf, *.ocx, *.drv, *.bpl, *.cpl, *.fon, *.mpd, *.vbx, *.vxd, *.sys, *.scr)', 0 '*.exe;*.dll;*.wll;*.vdf;*.ocx;*.drv;*.bpl;*.cpl;*.fon;*.mpd;*.vbx;*.vxd;*.sys;*.scr', 0
                 B$ 'Executable Files (*.exe)', 0 '*.exe', 0
                 B$ 'Dll Files (*.dll, *.wll)', 0 '*.dll;*.wll', 0
                 B$ 'Delphi Dll Files (*.bpl)', 0 '*.bpl', 0
                 B$ 'VirtualDub plugin Files (*.vdf)', 0 '*.vdf', 0
                 B$ 'Ocx Files (*.ocx)', 0 '*.ocx', 0
                 B$ 'Driver Files (*.drv)', 0 '*.drv', 0
                 B$ 'Cpl Files (*.cpl)', 0 '*.cpl', 0
                 B$ 'fon Files (*.fon)', 0 '*.fon', 0
                 B$ 'mpd Files (*.mpd)', 0 '*.mpd', 0
                 B$ 'vbx Files (*.ocx)', 0 '*.ocx', 0
                 B$ 'vbx Files (*.vbx)', 0 '*.vbx', 0
                 B$ 'vxd Files (*.vxd)', 0 '*.vxd', 0
                 B$ 'sys Files (*.sys)', 0 '*.sys', 0
                 B$ 'Screen Saver Files (*.scr)', 0 '*.scr', 0
                 B$ 'All Files', 0  '*.*', 0 0]

[OpenSourceStruc:
 OpenSourceStruc.lStructSize: D$ len
 OpenSourceStruc.hwndOwner: D$ 0
 OpenSourceStruc.hInstance: D$ 0
 OpenSourceStruc.lpstrFilter: D$ SourceFilesFilters
 OpenSourceStruc.lpstrCustomFilter: D$ uFileFilter
 OpenSourceStruc.nMaxCustFilter: D$ 260
 OpenSourceStruc.nFilterIndex: D$ 1
 OpenSourceStruc.lpstrFile: D$ SaveFilter
 OpenSourceStruc.nMaxFile: D$ 260
 OpenSourceStruc.lpstrFileTitle: D$ ChoosenFile
 OpenSourceStruc.nMaxFileTitle: D$ 260
 OpenSourceStruc.lpstrInitialDir: D$ 0
 OpenSourceStruc.lpstrTitle: D$ OpenSourceFileTitle
 OpenSourceStruc.Flags: D$ &OFN_LONGNAMES__&OFN_EXPLORER__&OFN_FILEMUSTEXIST__&OFN_PATHMUSTEXIST__&OFN_HIDEREADONLY
 OpenSourceStruc.nFileOffset: W$ 0
 OpenSourceStruc.nFileExtension: W$ 0
 OpenSourceStruc.lpstrDefExt: D$ 0
 OpenSourceStruc.lCustData: D$ 0
 OpenSourceStruc.lpfnHook: D$ 0
 OpenSourceStruc.lpTemplateName: D$ 0]

[OpenPEStruc:
 OpenPEStruc.lStructSize: D$ len
 OpenPEStruc.hwndOwner: D$ 0
 OpenPEStruc.hInstance: D$ 0
 OpenPEStruc.lpstrFilter: D$ PEFilesFilters
 OpenPEStruc.lpstrCustomFilter: D$ uFileFilter
 OpenPEStruc.nMaxCustFilter: D$ 260
 OpenPEStruc.nFilterIndex: D$ 1
 OpenPEStruc.lpstrFile: D$ SaveFilter
 OpenPEStruc.nMaxFile: D$ 260
 OpenPEStruc.lpstrFileTitle: D$ ChoosenFile
 OpenPEStruc.nMaxFileTitle: D$ 260
 OpenPEStruc.lpstrInitialDir: D$ 0
 OpenPEStruc.lpstrTitle: D$ OpenPEFileTitle
 OpenPEStruc.Flags: OpenPEStrucFlags: D$ &OFN_LONGNAMES__&OFN_EXPLORER__&OFN_FILEMUSTEXIST__&OFN_PATHMUSTEXIST__&OFN_HIDEREADONLY
 OpenPEStruc.nFileOffset: W$ 0
 OpenPEStruc.nFileExtension: W$ 0
 OpenPEStruc.lpstrDefExt: D$ 0
 OpenPEStruc.lCustData: D$ 0
 OpenPEStruc.lpfnHook: D$ 0
 OpenPEStruc.lpTemplateName: D$ 0]

; &OFN_NOCHANGEDIR
 _________________________________________________________________________________________

Proc SetRosAsmWindowText:
    Arguments @Address, @AppName, @AppVersion, @pFilePath
    Structure @OutputBuff 2048, @OutputBuffStringDis 0
    Uses ecx, edx, eax, edi

    mov edi D@OutputBuff
    .If D@pFilePath = 0
        C_call 'FastCRT.FormatStr' edi, {'%s - v: %s' 0}, D@AppName, D@AppVersion
    .Else
        mov eax D@pFilePath
        If B$eax = 0
            C_call 'FastCRT.FormatStr' edi, {'%s - v: %s' 0}, D@AppName, D@AppVersion
        Else
            C_call 'FastCRT.FormatStr' edi, {'%s - v: %s - %s' 0}, D@AppName, D@AppVersion, D@pFilePath
        End_If
    .End_If
    mov B$edi+eax 0
    call 'USER32.SetWindowTextA' D@Address, edi

EndP
_________________________________________________________________________________________

;;
  CreateFile is called by 'LoadSrc' 'ReplaceSourceOnly' 'OpenRosAsmPE',
                          'DirectMRUload', 'DirectLoad', 'LastMRULoading',
                          'ReloadForDissassembler'
;;

CreateFile:

    If D$SourceHandle > 0
        push esi
            call 'KERNEL32.CloseHandle' D$SourceHandle
        pop esi
    End_If

    call 'KERNEL32.CreateFileA' esi, &GENERIC_READ, &FILE_SHARE_READ__&FILE_SHARE_WRITE,
                                0, &OPEN_EXISTING, &FILE_ATTRIBUTE_NORMAL, &NULL


   .If eax = &INVALID_HANDLE_VALUE
        mov eax D$BusyFileptr | call MessageBox
        mov eax &INVALID_HANDLE_VALUE | ret

   .Else
        mov D$SourceHandle eax

   .End_If
   mov D$SrcEditor.SourceLen 0
   call 'KERNEL32.GetFileSize'  eax, 0 | mov D$SrcEditor.SourceLen eax
ret

____________________________________________________________________________________________________________________________________

; Opening file:

;;
    This function clears the save filter buffer loaded in memory
    
        Arguments
    
            pFilterBuffer(in): The buffer where it was stored the lpstrFile member of the OPENFILENAMEA structure

    Remarks:
        In RosAsm, the buffer was stored in the functions:
            OpenSourceOnly  IncludeSource   ReplaceSourceOnly using the structure OpenSourceStruc and OpenPEStruc
            ChangeName      NewEmptyFromMenu    PeDisassemble (after the line below SetWindowText on that same function)
            SaveNewFileName SetRosAsmWindowText
;;

Proc ClearSaveFilter:
    Arguments @pFilterBuffer

   call 'RosMem.ZeroMemory' D@pFilterBuffer, &MAX_PATH

EndP
____________________________________________________________________________________________________________________________________

;mov ecx (&MAX_PATH / 4), edi ChoosenFile, eax 0 | rep stosd
Proc ClearChoosenFile:
    Arguments @pFilterBuffer

    call 'RosMem.ZeroMemory' D@pFilterBuffer, &MAX_PATH

EndP
____________________________________________________________________________________________________________________________________

LoadSrc:
    call CreateFile
  ; > eax = D$SourceLen
    On eax = &INVALID_HANDLE_VALUE, ret

    add eax 1_000_000

    push eax
        call 'RosMem.VMemAlloc' UserPeStart, eax | move D$SrcEditor.SourceStart D$UserPeStart
    pop eax

    add eax D$UserPeStart | Align_On PAGESIZE eax | sub eax 32
    mov D$EndOfSourceMemory eax

    mov edi D$SrcEditor.SourceStart
      mov ax 0A0D, ecx 5
        rep stosw
          mov eax edi       ; security for back test like ESI or EDI - 2 (sys page fault)

    mov D$SrcEditor.SourceStart eax, D$NumberOfReadBytes 0

    call 'KERNEL32.ReadFile' D$SourceHandle eax,                ; eax = mem buffer start
                            D$SrcEditor.SourceLen NumberOfReadBytes 0

    call 'KERNEL32.CloseHandle' D$SourceHandle | mov D$SourceHandle 0

    mov edi D$SrcEditor.SourceStart | add edi D$SrcEditor.SourceLen | mov eax 0A0D0A0D, ecx 100 | rep stosd
    mov edi D$SrcEditor.SourceStart, ecx 5 | sub edi 10 | rep stosw
    mov eax D$SrcEditor.SourceStart | add eax D$SrcEditor.SourceLen | mov D$SrcEditor.SourceEnd eax
  ;  add eax 1_000_000 | mov D$EndOfSourceMemory eax
ret


; In case user wants to Load a Source Only and Resources are actually available, sends
; a warning Message:

[LosingResources: 'Delete actual Resources?', 0
 WarningTitle: ' Warning:', 0]

Proc LooseResources:
    Local @BmpCount

    mov eax D$BitMapList | On eax = 0, ExitP | mov eax D$eax+CustomListArray.CountDis | mov D@BmpCount eax

    mov B$KeepResources &FALSE, eax 0
    or eax D$CursorList | or eax D$IconList | or eax D$MenuList
    or eax D$DialogList | or eax D$StringsList | or eax D$WaveList
    or eax D$AviList | or eax D$RCdataList | or eax D@BmpCount
    or eax D$ManifestList

    On eax = 0, ExitP

    mov B$KeepResources &TRUE

    .If D$NoResourcesPE = &FALSE
        call 'USER32.MessageBoxA' D$hwnd, LosingResources, WarningTitle, &MB_SYSTEMMODAL__&MB_ICONSTOP__&MB_YESNO
        If eax = &IDYES
            mov B$KeepResources &FALSE
        End_If
    .Else
        mov B$KeepResources &FALSE
    .End_If

EndP

;[LoadSource | mov esi #1 | call LoadSrc]

[MainName: B$ ? #&MAXPATH]
[KeepResources: ?]

OpenSourceOnly:
    call ClearSaveFilter SaveFilter
    call 'Comdlg32.GetOpenFileNameA' OpenSourceStruc

    On D$SaveFilter = 0, ret

L0:
    If B$SourceReady = &TRUE
        ;call ReleaseMainFile D$UserPeStart
        call ReleaseMainFile UserPeStart
    Else
        call 'RosMem.VMemFree' D$UserPeStart | mov D$UserPeStart 0
    End_If
    ;VirtualFree D$UserPeStart
    ;call 'RosMem.VMemFree' D$UserPeStart | mov D$UserPeStart 0

    call ClearBackTable D$BackTable | On B$KeepResources = &FALSE, call ReleaseResourceMemory

    ;LoadSource SaveFilter
    mov esi SaveFilter | call LoadSrc
    ;StoreNameOnly SaveFilter
    call StoreChoosenName SaveFilter, MainName

    mov B$SourceReady &TRUE | move D$SrcEditor.UpperLine D$SrcEditor.SourceStart

    call KillTabs D$SrcEditor.SourceStart, D$SrcEditor.SourceLen | call KillTrailingSpaces

    ;SetWindowText
    call SetRosAsmWindowText D$hwnd, Sz_AppName, Sz_AppVersion, SaveFilter
    move D$SavingExtension D$ExeExtension

    call StartEdition
ret


[IncludeLen: ?]

IncludeSource:
    call ClearSaveFilter SaveFilter
    call 'Comdlg32.GetOpenFileNameA' OpenSourceStruc

    On D$SaveFilter = 0, ret

    call ClearBackTable D$BackTable

    call 'KERNEL32.CreateFileA' SaveFilter,
                                &GENERIC_READ, &FILE_SHARE_READ__&FILE_SHARE_WRITE,
                                0, &OPEN_EXISTING, &FILE_ATTRIBUTE_NORMAL, &NULL
    If eax = &INVALID_HANDLE_VALUE
        mov eax D$BusyFilePtr | call MessageBox | ret
    Else
        mov D$SourceHandle eax
    End_If

    call 'KERNEL32.GetFileSize' eax, 0 | mov D$IncludeLen eax

    call ReMapSourceMemoryIfNeeded D$IncludeLen

    If eax = &IDNO
        call 'KERNEL32.CloseHandle' D$SourceHandle | mov D$SourceHandle 0 | ret
    End_If

  ; Ensure the inclusion will not break an existing line in two parts:
    mov edi D$SrcEditor.CurrentWritingPos
    While B$edi-1 <> LF | inc edi | inc D$SrcEditor.CurrentWritingPos |  End_While

  ; Make room inside actual Source by copying backward:
  ; esi at Source End // edi at Source End + whished room:
    mov esi D$SrcEditor.SourceEnd | add esi 400
    mov edi esi | add edi D$IncludeLen | add edi 2      ; this '2' is for added CRLF at end.

  ; How many bytes to move = how many bytes between Source End and actual Pos:
    mov ecx D$SrcEditor.SourceEnd | add ecx 400 | sub ecx D$SrcEditor.CurrentWritingPos | inc ecx

    std | rep movsb | cld

    move D$BlockStartTextPtr D$SrcEditor.CurrentWritingPos

    mov D$NumberOfReadBytes 0
    call 'KERNEL32.ReadFile' D$SourceHandle, D$BlockStartTextPtr, D$IncludeLen, NumberOfReadBytes, 0
    call 'KERNEL32.CloseHandle' D$SourceHandle | mov D$SourceHandle 0

    mov edi D$SrcEditor.CurrentWritingPos | add edi D$IncludeLen | mov W$edi CRLF
    mov D$BlockEndTextPtr edi | dec D$BlockEndTextPtr

    mov eax D$IncludeLen | add eax 2 | add D$SrcEditor.SourceLen eax | add D$SrcEditor.SourceEnd eax
    mov D$BlockInside &TRUE

    mov esi D$BlockStartTextPtr, ecx D$BlockEndTextPtr | sub ecx esi
;    call BlockCleaner
    call TextBlockCleaner esi, ecx
ret


[OpeningSourceOnly: ?]

ReplaceSourceOnly:  ; 'ControlS'
    mov B$KeepResources &TRUE

    ..If D$TitleTable = 0
L1:     call OpenSourceOnly | call LoadBookMarks

    ..Else
        mov B$OpeningSourceOnly &TRUE
      ; Tag Dialog 26001
        call 'USER32.DialogBoxParamA' D$hinstance, 26001, &NULL, AllOrPartProc, &NULL
        mov B$OpeningSourceOnly &FALSE

        .If B$AllOrPart = 0-1
            call RestoreRealSource | mov D$TiTleTable 0 | jmp L1<

        .Else_If B$AllOrPart = 1   ; 'OpenSourceOnly'
            call ClearSaveFilter SaveFilter
            call 'Comdlg32.GetOpenFileNameA' OpenSourceStruc
            If D$SaveFilter <> 0
                mov esi SaveFilter | call CreateFile | On eax = &INVALID_HANDLE_VALUE, ret
                mov eax D$SrcEditor.SourceStart | add eax D$SrcEditor.SourceLen | mov D$SrcEditor.SourceEnd eax
                mov D$NumberOfReadBytes 0
                call 'KERNEL32.ReadFile' D$SourceHandle, D$SrcEditor.SourceStart, D$SrcEditor.SourceLen, NumberOfReadBytes 0

                call 'KERNEL32.CloseHandle' D$SourceHandle | mov D$SourceHandle 0

                call KillTabs D$SrcEditor.SourceStart, D$SrcEditor.SourceLen | call KillTrailingSpaces
            End_If
        .End_If

    ..End_If
ret


; In case of 'New' Internaly called because user attempted to load a 'no source inside'
; PE, we change the Saving File Name to 'NoName.exe':

[NoNameNewFile: 'NoName.exe' 0]
[NewFileBoxTitle: 'New File Name', 0]

[ActualDir: B$ ? #&MAXPATH]

Proc NewFileNameDialog:

    call GetDirectory ActualDir

    ; Tag Dialog 5
    call 'USER32.DialogBoxParamA' D$hInstance, 5, D$hwnd, NewFileType, 0
    mov eax D$FileTypeChoice
    .If eax = 0-1
        call SetDirectory ActualDir | ExitP;jmp L9>>
    .Else
        call GetBaseName
        mov edi D$BaseNamePointer
        mov ebx ActualDir
        While B$ebx <> 0 | inc ebx | End_While
        mov B$ebx '\' | inc ebx
        While B$esi <> 0
            mov al B$esi, B$edi al, B$ebx al
            inc esi, ebx, edi
        End_While
        mov B$edi 0, B$ebx 0
    .End_If

    call SetDirectory ActualDir
    call 'KERNEL32.CopyFileA', BaseFilesPath, ActualDir, &TRUE
    ..If eax = &FALSE
        call 'KERNEL32.GetLastError'
        .If eax = &ERROR_FILE_EXISTS
            call 'USER32.MessageBoxA' &NULL, {'Overwrite?', 0}, {'File already exist', 0}, &MB_YESNO
            If eax = &IDYES
                call 'KERNEL32.CopyFileA', BaseFilesPath, ActualDir, &FALSE
            Else
                ExitP
            End_If
        .Else
            call SetDirectory ActualDir
            ExitP
        .End_If
    ..End_If

    mov esi ActualDir, edi SaveFilter
    While B$esi <> 0 | movsb | End_While | movsb

    call DirectLoad
    call ChangeName
    mov B$SourceReady &TRUE
    call AskForRedraw
    call ReInitUndo
    call SetPartialEditionFromPos
    call EnableMenuItens D$MenuHandle
    call LoadBookMarks

EndP

ChangeName:
    or D$OpenPEStrucFlags &OFN_OVERWRITEPROMPT
    mov D$OpenPEStruc+(12*4) NewFileBoxTitle
    call 'Comdlg32.GetSaveFileNameA' OpenPEStruc
    mov D$OpenPEStruc+(12*4) &NULL
    On eax = &FALSE, ret

    xor D$OpenPEStrucFlags &OFN_OVERWRITEPROMPT | jmp L1>

AutoNew:

    ;mov edi SaveFilter, eax 0, ecx 65 | rep stosd
    call 'RosMem.FastZeroMem' SaveFilter, &MAX_PATH


    mov edi SaveFilter

;NewEmptyFromMenu:
    mov esi NoNameNewFile
    While B$esi > 0
        movsb
    End_While
    movsb

L1:
    ; for usage on the debugger
    call 'RosMem.FastZeroMem' DebugProcessData, Size_Of_DebugProcessData
    call 'RosMem.FastZeroMem' DllDebugName, &MAXPATH
    C_call 'FastCRT.FormatStr' DllDebugName, {'%s' 0}, ChoosenFile
    mov D$DebugProcessData.DLLName DllDebugName ; created in ReloadForDissassembler

    call SaveNewFileName SaveFilter, MainName, D$SaveFileType, UserExtension
    If eax = &FALSE
        call NewFileNameDialog
        ret
    End_If
    call SetRosAsmWindowText D$hwnd, Sz_AppName, Sz_AppVersion, SaveFilter
    ;push eax
     ;   SetWindowText
    ;pop eax
  ; (If here, eax = D$SourceLen)
    xor D$OpenPEStrucFlags &OFN_OVERWRITEPROMPT
    mov eax &TRUE
ret

____________________________________________________________________________________________

____________________________________________________________________________________________

[FileTypeChoice: ?  NewChoiceListHandle: ?]

; Tag Dialog 5

Proc NewFileType:
    Arguments @Adressee, @Message, @wParam, @lParam

    pushad

    ...If D@Message = &WM_COMMAND
        ..If D@wParam = &IDCANCEL
            mov D$FileTypeChoice 0-1
            call 'User32.EndDialog' D@Adressee, 0
        ..Else
            .If W@wParam = 10
                If W@wParam+2 = &LBN_DBLCLK
                    call 'USER32.SendMessageA' D$NewChoiceListHandle, &LB_GETCURSEL, 0, 0
                    inc eax | mov D$FileTypeChoice eax
                    call 'User32.EndDialog' D@Adressee, 0
                End_If
            .End_If
        ..End_If
    ...Else_If D@Message = &WM_INITDIALOG
        call 'USER32.SetClassLongA' D@Adressee &GCL_HICON D$wc.hIcon
        call 'USER32.GetDlgItem' D@Adressee, 10 | mov D$NewChoiceListHandle eax
        call SetBaseList
    ...Else
        popad | mov eax &FALSE | ExitP
    ...End_If
    popad | mov eax &TRUE

EndP


Proc SetNewChoice:
    Arguments @ListHandle, @Pointer
    Uses ecx, edx, eax

    call 'USER32.SendMessageA' D@ListHandle, &LB_ADDSTRING, 0, D@Pointer

EndP


[BaseFilesPath: ? #&MAXPATH]

[BaseNamePointer: 0

 BasesNames:
 Base_01.exe: B$ 'Base_01.exe', 0
 Base_02.exe: 'Base_02.exe', 0
 Base_10.exe: 'Base_10.exe', 0
 Base_11.exe: 'Base_11.exe', 0

 Base_03.dll: 'Base_03.dll', 0
 Base_04.dll: 'Base_04.dll', 0
 Base_05.dll: 'Base_05.dll', 0, 0]

[MissBaseTitle: 'Missing Bases Files', 0

 MissBase: "
 Download the Bases Files from RosAsm.org
 and save them in a folder called 'Bases',
 inside your 'RosAsmFiles' Folder.
 
 If you already have these Files at the
 proper Path, update them with the new
 Version.
 ", 0]

[BasesListHandle: ?  BaseListEnd: ?]

Proc SetBaseList:
    ;call SetNewChoice eax, NewEmpty

    call GetRosAsmFilesPath CfgData.EquatesName, RosAsmFilesPath

    mov esi RosAsmFilesPath, edi BaseFilesPath
    While B$esi <> 0 | movsb | End_While
    mov D$edi 'Base', D$edi+4 's\'
    add edi 6 | mov D$BaseNamePointer edi

    zCopy {'BasesList.txt', 0} | mov B$edi 0

    call 'KERNEL32.CreateFileA' BaseFilesPath, &GENERIC_READ,
                                &FILE_SHARE_READ+&FILE_SHARE_WRITE, 0, &OPEN_EXISTING,
                                &FILE_ATTRIBUTE_NORMAL, 0

    .If eax = &INVALID_HANDLE_VALUE
        mov eax 0-1 | ExitP

    .Else
        mov D$BasesListHandle eax
        call 'KERNEL32.GetFileSize' eax, 0
        mov D$BaseListEnd Trash | add D$BaseListEnd eax
        call 'KERNEL32.ReadFile' D$BasesListHandle, Trash, eax, NumberOfReadBytes, 0
        call 'KERNEL32.CloseHandle' D$BasesListHandle

        mov esi Trash
        .While esi < D$BaseListEnd
            While B$esi <> ' ' | inc esi | End_While
            mov edi TrashString
            While B$esi <> CR | movsb | End_While | mov B$edi 0 | add esi 2

            call SetNewChoice D$NewChoiceListHandle, TrashString
        .End_While

    .End_If

EndP

GetBaseName:
  ; eax = Indice (Indice zero assumed as 'NewEmpty' by 'SetBaseList').
    mov esi Trash, ecx 1

  ; Skip lines until indice matches:
    .While ecx < eax
        While B$esi <> CR | inc esi | End_While | add esi 2
        inc ecx
    .End_While

  ; Set a zero at the end of the File Name:
    push esi
        While B$esi <> ' ' | inc esi | End_While
        mov D$esi 0
    pop esi
ret


VerifyBasesFolder:
    call GetRosAsmFilesPath CfgData.EquatesName, RosAsmFilesPath

    mov esi RosAsmFilesPath, edi BaseFilesPath
    While B$esi <> 0 | movsb | End_While
    mov D$edi 'Base', D$edi+4 's\'
    add edi 6 | mov D$BaseNamePointer edi
    mov esi BasesNames

    .While B$esi <> 0
        push edi
            While B$esi <> 0 | movsb | End_While | movsb
            push esi
                call 'KERNEL32.FindFirstFileA' BaseFilesPath, FindFileData
                push eax
                    call 'KERNEL32.FindClose' eax
                pop eax
                If eax = &INVALID_HANDLE_VALUE
                    pop eax, eax
                    call 'USER32.MessageBoxA' &NULL, MissBase, MissBaseTitle, &MB_SYSTEMMODAL
                    mov eax &FALSE | ret
                End_If
            pop esi
        pop edi
    .End_While

    mov eax &TRUE
ret

____________________________________________________________________________________________

[BadNewExtension: 'Bad Extension', 0]

Proc SaveNewFileName:
    Arguments @Input, @Output, @FileType, @pUserExt
    Local @pExtensionBuff
    Uses esi, edi, ecx, edx

    mov esi D@Input
    mov edi D@Output
;    mov esi SaveFilter, edi MainName

L0: lodsb | stosb | cmp B$esi '.' | je L8>
    cmp B$esi 0 | jne L0<

L8: On B$esi+4 <> 0, jmp L0<

    mov B$edi 0

  ; Check extension:
    lodsd | or eax 020202000
    .If D@FileType = FILETYPE_GUI
        ;jmp L9>>
    .Else_If D@FileType = FILETYPE_SCREENSAVER
        ;jmp L9>>
    ;.Else_If D$SaveFileType = FILETYPE_ASM
        ;jmp L9>
    .Else_If D@FileType = FILETYPE_DLL
        ;jmp L9>
    .Else_If D@FileType = FILETYPE_DRIVER
        ;jmp L9>
    .Else
        If al = '.'
            ; OK
            ; Complete user given name (any use?...)
            ;mov D$SaveFileType FILETYPE_USER_DEFINED
        Else_If al = 0
            ; OK No extension was set, keep default as .exe
            sub esi 4 | mov edi esi
            mov eax '.exe' | stosd | mov B$edi 0   ; Complete user given name (any use?...)
            ;mov D$SaveFileType FILETYPE_GUI
        Else
            mov eax BadNewExtension | call MessageBox | mov eax &FALSE | ExitP
        End_If
    .End_If
    mov ecx D@pUserExt | mov D$ecx eax
    mov D@pExtensionBuff eax
    lea eax D@pExtensionBuff
    call LowerCase_Ex eax, 4
    sub esi 4 | mov edi esi
    mov eax D@pExtensionBuff
    stosd | mov B$edi 0   ; Complete user given name. Usefull if debugging a dll with non "dll" extension
    mov eax &TRUE
EndP

Proc StartNewFile:

    call ReInitUndo
    call ReInitHeaderFormat
    ;On B$SourceReady = &TRUE, call ReleaseMainFile D$UserPeStart
    On B$SourceReady = &TRUE, call ReleaseMainFile UserPeStart

    call ClearBackTable D$BackTable
    call ReleaseResourceMemory

    mov D$SrcEditor.SourceLen 0

    call 'RosMem.VMemAlloc' UserPeStart, 1_000_000
    move D$SrcEditor.SourceStart D$UserPeStart


    add D$SrcEditor.SourceStart 10     ; security for back test like ESI or EDI - 2 (no page fault)

    mov edi D$SrcEditor.SourceStart
    mov eax 0A0D0A0D, ecx 100 | rep stosd                            ; end security tail
    mov edi D$SrcEditor.SourceStart, ecx 5 | sub edi 10 | rep stosw
    mov eax D$SrcEditor.SourceStart
    mov D$SrcEditor.SourceEnd eax, D$SrcEditor.CurrentWritingPos eax, D$SrcEditor.CaretLine 0, D$SrcEditor.CaretRow 1
    add eax 1_000_000 | mov D$EndOfSourceMemory eax

    mov B$SourceReady &TRUE | move D$SrcEditor.UpperLine D$SrcEditor.SourceStart

    mov D$TitleTable 0, D$PreviousPartialSourceLen 0

    ; Clear possible previous resources:
    call ClearCustomList CustomListArray
    call AskForRedraw

EndP

[UserPEStartOfResources: ?    ResourcesSize: ?]

; see SearchDisPEstartOfResource
;;
    parameters:
        FileBaseAddress - Pointer to the Start of the File. The "MZ" tag
        pPEoriginTag - Pointer to the start of the Pe address. The "PE" tag
        pResRVA(out) - Pointer to the resources RVA in the PE
;;

Proc SearchPEstartOfResource:
    Arguments @FileBaseAddress, @pPEoriginTag, @pResRVA
    Uses ebx, esi, eax, ecx

    mov B$NoResourcesPE &FALSE
    mov D$UserPEStartOfResources 0

    mov esi D@pPEoriginTag

    ; read data in PeHeader:

    ; word record of section number
    movzx ecx w$esi+IMAGE_NT_HEADERS.FileHeader.NumberOfSectionsDis
    mov eax D$esi+IMAGE_NT_HEADERS.DataDirectory.ResourceDis
    If eax = 0
        mov B$NoResourcesPE &TRUE
        ExitP
    End_If
    mov ebx D@pResRVA | mov D$ebx eax
    mov ebx eax
    ;mov D$ResourcesRVA eax
    mov eax D$esi+IMAGE_NT_HEADERS.DataDirectory.ResourceSizeDis | mov D$ResourcesSize eax
    add esi Size_Of_IMAGE_NT_HEADERS

    Do
        If D$esi+IMAGE_SECTION_HEADER.VirtualAddressDis = ebx
            mov eax D$esi+IMAGE_SECTION_HEADER.PointerToRawDataDis
            add eax D@FileBaseAddress | mov D$UserPEStartOfResources eax
            ExitP
        End_If
        add esi Size_Of_IMAGE_SECTION_HEADER
        dec ecx
    Loop_Until ecx = 0

EndP


[EndOfSectionSearch: ?]

____________________________________________________________________________________________
____________________________________________________________________________________________
;;
 This is a little 'unregular' CheckSum stored in an 'unregular' place. It does *not*
 prevent final user from viruses. It is designed to protect RosAsm programmers who
 exchange files from dispatching corrupted files.

 The base idea is that we can hope that nobody will ever write any virus specifically
 designed to target RosAsm produced PEs. Not at all sophisticated, and very easy to
 overcome, but who would?

 As is, if infected, when you [Load] the file in RosAsm, you get a MessageBox to alert
 you. Nothing more, but i think that it is a very good solution to allow Asm communauty
 to exchange files without fearing.
;;
[CheckMessageTitle: 'Bad CheckSum', 0
 CheckInfo: "
 This File has been modified, either
 by an external Tool, or by a Virus.     ", 0]

;;
    FileStart - Pointer to the start of the file (MZ header etc), either a executable or a dll, sys etc
    FileLenght - The total lenght of the file
;;

Proc ReadCheckSum:
    Arguments @FileStart, @FileLenght
    Uses ecx, edx, eax

    ; If a real PE CheckSum has been written, it must be zeroed, before calculation
    ; because it was stored after 'MyCheckSum':
    mov ecx D@FileStart | add ecx CheckSum | sub ecx DosHeader
    mov D$ecx 0

    ; 'MyCheckSum' must not be considered:
    mov ecx D@FileStart | add ecx MyCheckSum | sub ecx DosHeader
    mov edx D$ecx, D$ecx 0

    .If edx <> 0
        call ComputeSecurityCheckSum D@FileStart, D@FileLenght
        If edx <> eax
            call 'USER32.MessageBoxA' D$hwnd, CheckInfo, CheckMessageTitle, &MB_SYSTEMMODAL__&MB_ICONEXCLAMATION
        End_If
    .End_If

EndP

Proc WriteCheckSum:

    mov eax 0, ebx 0, esi D$CodeList, ecx D$LenOfCode
L0: lodsb | add ebx eax | loop L0<

    If B$ExportsectionWanted = &TRUE
        mov esi D$ExportListBPtr, ecx D$ExportSectionLen
L0:     lodsb | add ebx eax | loop L0<
    End_If

    .If D$SavingExtension = '.SYS'
        jmp L0>
    .Else_If D$SavingExtension = '.DLL'
L0:     If D$RelocSectionSize > 8
            mov esi D$Relocation, ecx D$RelocSectionSize
L0:         lodsb | add ebx eax | loop L0<
        End_If
    .End_If

    mov esi D$SrcEditor.SourceStart, ecx D$SrcEditor.SourceLen
L0: lodsb | add ebx eax | loop L0<

    mov edi D$CodeList | add edi MyCheckSum | sub edi DosHeader
    mov D$edi ebx

EndP

;;
    FileStart - Pointer to the start of the file (MZ header etc), either a executable or a dll, sys etc
    FileLenght - The total lenght of the file

    Retuurn Value:
        It returns the checksum of the file
;;

Proc ComputeSecurityCheckSum:
    Arguments @FileStart, @FileLenght
    Uses esi, edi, ecx

    mov esi D@FileStart, ecx D@FileLenght

    xor eax eax
    Do
        movzx edi B$esi
        add eax edi
        inc esi
        dec ecx
    Loop_Until ecx = 0

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________
;;
  Regular PE CheckSum (original Source for csum.exe, from 'RudeBoy'):
  
  Will be needed for Drivers.


    mov edx 0, esi D$FilePointer, ecx D$FileLen | shr ecx 1

L0: lodsw
    add edx eax
    mov eax edx
    and edx 0ffff 
    shr eax 010
    add edx eax
    loop L0<

    mov eax edx
    shr eax 010
    add ax dx
    add eax dwFileLen
  
____________________________________________________________________________________________

Another one:

    mov ecx, D$Length, esi D$BufferPointer, eax 0
    shr ecx, 1              

    clc                                 
L0: adc ax W$esi+ecx*2-2 | dec ecx | jnz L0<
    
    adc eax D$Length
    
    
    
    
    MicrosoftCheckSum2              PROC C uses esi, buf:dword, len:dword
        mov             ecx, [len]           
        mov             edx, [buf]           
        shr             ecx, 1               
        xor             eax, eax             

        clc                                  
@@theLoop:
        adc ax, [edx + (ecx * 2) - 2]
        dec ecx
        jnz @@theLoop
        adc  eax, [len]
        ret
;;

WriteSysFile:
    call SetExeSavingName MainName, DestinationFile, UserExtension

    call OpenDestinationFile

    mov D$NumberOfReadBytes 0

    call EraseSourceHeader | call EraseCheckSum

    call WritePeCheckSum

    call 'KERNEL32.WriteFile' D$DestinationHandle, D$CodeList, D$LenOfCode,
                              NumberOfReadBytes, 0

    If B$ExportsectionWanted = &TRUE
        call 'KERNEL32.WriteFile' D$DestinationHandle, D$ExportListBPtr,
                                  D$FileAlignedExportSectionLen, NumberOfReadBytes, 0
    End_If

    If D$SavingExtension = '.SYS'
        jmp L1>
    Else_If D$SavingExtension = '.DLL'
L1:     On D$RelocSectionSize > 8, call 'KERNEL32.WriteFile' D$DestinationHandle,
                                   D$Relocation, D$FileAlignedRelocationSize,
                                   NumberOfReadBytes, 0
    End_If

  ;  call 'KERNEL32.WriteFile' D$DestinationHandle, D$CodeSource, D$SourceLen,
  ;                            NumberOfReadBytes, 0

    call 'KERNEL32.CloseHandle' D$DestinationHandle | mov D$DestinationHandle 0
ret


EraseSourceHeader:
    mov edi D$LocOfSourceHeader
    mov ecx 20, eax 0 | rep stosd
ret


EraseCheckSum:
    mov edi D$CodeList | add edi MyCheckSum | sub edi DosHeader
    mov D$edi 0
ret


WritePeCheckSum:
    mov esi D$CodeList, ecx D$LenOfCode, eax 0, ebx ecx
    shr ecx, 1

    clc
L0: adc ax W$esi+ecx*2-2 | dec ecx | jnz L0<
    adc ax 0

    If B$ExportsectionWanted = &TRUE
        mov esi D$ExportListBPtr, ecx D$FileAlignedExportSectionLen
        add ebx ecx
        shr ecx 1
        clc
L0:     adc ax W$esi+ecx*2-2 | dec ecx | jnz L0<
        adc ax 0
    End_If

    If D$RelocSectionSize > 8
        mov esi D$Relocation, ecx D$FileAlignedRelocationSize
        add ebx ecx
        shr ecx 1
        clc
L0:     adc ax W$esi+ecx*2-2 | dec ecx | jnz L0<
       ; adc ax 0
    End_If
;;
    mov esi D$CodeSource, ecx D$SourceLen
        add ebx ecx
        shr ecx 1
        clc
L0:     adc ax W$esi+ecx*2-2 | dec ecx | jnz L0<
;;
    adc eax ebx | call WriteEaxToPeCheckSum
ret


Proc WriteEaxToPeCheckSum:

    mov edi D$CodeList | sub edi DosHeader | add edi CheckSum
    mov D$edi eax

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

[BookMarksFileHandle: ?    BookMarksFileLen: ?]

[FindFileData:
 FindFileData.dwFileAttributes: D$ ?
 FindFileData.ftCreationTime.dwLowDateTime: D$ ?
 FindFileData.ftCreationTime.dwHighDateTime: D$ ?
 FindFileData.ftLastAccessTime.dwLowDateTime: D$ ?
 FindFileData.ftLastAccessTime.dwHighDateTime: D$ ?
 FindFileData.ftLastWriteTime.dwLowDateTime: D$ ?
 FindFileData.ftLastWriteTime.dwHighDateTime: D$ ?
 FindFileData.nFileSizeHigh: D$ ?
 FindFileData.nFileSizeLow: D$ ?
 FindFileData.dwReserved0: D$ ?
 FindFileData.dwReserved1: D$ ?]
[FindFileData.cFileName: B$ ? #&MAXPATH]
[FindFileData.cAlternate: B$ ? #14]

LoadBookMarks:
    mov D$NumberOfBookMarks 0
    mov edi SaveFilter, al 0, ecx 0-1 | repne scasb
    While B$edi <> '.'
        dec edi
    End_While
    push D$edi, edi

        mov D$edi '.BKM'

        call 'KERNEL32.FindFirstFileA' SaveFilter FindFileData
        .If eax = &INVALID_HANDLE_VALUE
            call 'RosMem.VMemFree' D$BookMarks | mov D$BookMarks 0 | pop edi, D$edi | ret
        .Else
            call 'KERNEL32.FindClose' eax
        .End_If

        call 'KERNEL32.CreateFileA' SaveFilter &GENERIC_READ,
                                    &FILE_SHARE_READ+&FILE_SHARE_WRITE, 0, &OPEN_EXISTING,
                                    &FILE_ATTRIBUTE_NORMAL, 0
   pop edi, D$edi

   .If eax = &INVALID_HANDLE_VALUE
        mov eax D$BusyFilePtr | call MessageBox
        pop eax | ret                       ; pop return adress of caller and ret to Callback
   .Else
        mov D$BookMarksFileHandle eax
   .End_If

    call 'KERNEL32.GetFileSize'  eax 0 | mov D$BookMarksFileLen eax

    call 'RosMem.VMemFree' D$BookMarks | mov D$BookMarks 0
    call 'RosMem.VMemAlloc' BookMarks, 01000

    call 'KERNEL32.ReadFile' D$BookMarksFileHandle D$BookMarks D$BookMarksFileLen,
                            NumberOfReadBytes 0
    call CreateTreeViewList
    call SetTreeDialogPos D$ShowTreeHandle

    call 'KERNEL32.CloseHandle' D$BookMarksFileHandle
ret



[EndOfSourceMemory: ?]

[IconSize: D$ 0]

[GugaTestPEDirSize: D$ 0]
[GugaTestVA: D$ 0]

; The main function to open a x86 file in rosasm. Either a Regular Pe (no source embedded) or a RosAsm pe (With source embeded)

Proc OpenRosAsmPE:
    Local @OldSourceReady

    move D@OldSourceReady D$SourceReady
    mov B$SourceReady &FALSE

    call ClearSaveFilter SaveFilter
    call ClearChoosenFile ChoosenFile
    call 'FastCRT.GetOpenFile' D$hwnd, SaveFilter, OpenPEFileTitle, PEFilesFilters, &NULL, &NULL
    If eax  = 0
        move D$SourceReady D@OldSourceReady
    Else
        call DirectLoad
    End_If

EndP


;;
    DirectLoad

;;


Proc DirectLoad:

    call ReleaseMainFile UserPeStart
    call StoreChoosenName SaveFilter, MainName
    call ClearBackTable D$BackTable
    call ReleaseResourceMemory
    ;call LastMRULoading
    call LoadMainFile

EndP
    ;VirtualFree D$UserPeStart
    ;call 'RosMem.VMemFree' D$UserPeStart | mov D$UserPeStart 0

;;
  The reason for allocating a twice (>>> shl eax 1) bigger Mem:
  
  When having TITLEs inside, the editor make a Copy of the edited TITLE, at the bottom
  of this Mem. Therefore, if the Source is made of two TITLEs, a very short one, say
  for Macros, and a very big one, for everything else, we need twice more Mem. Plus the
  additional Edition security, of course:
;;

Proc LoadMainFile:

    mov D$ImportDialogHandle 0 ; clear variable buffer for the import listings when reponening a file.
    call SetMainDirectoryPath MainName

    mov esi SaveFilter
    call CreateFile | On eax = &INVALID_HANDLE_VALUE, ExitP
    call GetFileNameFromPath SaveFilter, ChoosenFile
    ; > eax = source len

    ; Interesting see dumpPE
    ;call DumpDLL | mov D$UserPeStart eax | mov eax ecx

    mov D$UserPeEnd eax, D$UserPeLen eax | shl eax 1 | add eax 100_000

    push eax
        call 'RosMem.VMemAlloc' UserPeStart, eax
        add D$UserPeEnd eax
    pop eax

    Align_On PAGESIZE eax | sub eax 32 | add eax D$UserPeStart
    mov D$EndOfSourceMemory eax

    mov D$NumberOfReadBytes 0

    call 'KERNEL32.ReadFile' D$SourceHandle, D$UserPeStart, D$UserPeLen, NumberOfReadBytes, 0
    call 'KERNEL32.CloseHandle' D$SourceHandle | mov D$SourceHandle 0

    ; for usage on the debugger
    call 'RosMem.FastZeroMem' DebugProcessData, Size_Of_DebugProcessData
    call 'RosMem.FastZeroMem' DllDebugName, &MAXPATH
    C_call 'FastCRT.FormatStr' DllDebugName, {'%s' 0}, ChoosenFile

    call CheckPE_MZ D$hwnd, D$UserPeStart, D$UserPeLen, DisPeTagPointer
    ; on sucess copy what is in eax to D$UserPeStart (That is the address of the Real PE signature)
    If eax = &FALSE
        call AutoNew
        call StartNewFile
        ExitP
    End_If

    mov D$DisPeOrigine eax
    call SetUserDosHeaderSize D$UserPeStart, eax, UserDosHeaderSize

    ;call ImageDirEntryToDataFromPEHdr D$UserPeStart, D$DisPeOrigine, &IMAGE_DIRECTORY_ENTRY_RESOURCE, GugaTestPEDirSize, 0;GugaTestVA
    ;call 'Dbghelp.ImageDirectoryEntryToDataEx' D$UserPeStart, &TRUE, &IMAGE_DIRECTORY_ENTRY_IMPORT, GugaTestPEDirSize, GugaTestVA
    ;mov D$GugaTestVA eax

    mov B$ThisSourceIsDisassembled &FALSE

    ; The code below was necessary due to some changes i made in the DOS Stub messages etc.
    ; You will see in the information that you can make the code smaller or have more control
    ; on the DOS header.
    mov esi SectionsHeaders | sub esi PeHeader
    add esi D$UserDosHeaderSize ; esi = Full User PE Header Size. No matter how big or small is the DOS header (Dos stub etc)
    mov eax D$UserPeStart | add eax esi | mov esi eax

    add eax (10*SizeOf_SectionsHeaders) | mov D$EndOfSectionSearch eax             ; +(10*40) bytes per section

    call FindRosAsmSection esi, D$EndOfSectionSearch
    If eax = 0
        call PeAnalyze ; older TryDisassembly
        ExitP
    End_If
    mov esi eax

    move D$SrcEditor.SourceLen D$esi+SectionsHeaders.SrcMiscVirtualSizeDis ; AppSrcTrueSize
    mov eax D$esi+SectionsHeaders.PointerToRawDataDis   ; AppStartOfSrc

  ; eax = 0 based pointer to source

    ; 'MessageBox' messages could send a WM_PAINT before complete initializations:
    mov D$TiTleTable 0, D$SrcEditor.CurrentTitle 0

    call ReadCheckSum D$UserPeStart, D$UserPeLen
    call ReadHeaderFormat D$UserPeStart, D$UserDosHeaderSize
    If eax = 0
        call PeAnalyze ; older TryDisassembly
        ExitP
    End_If

    add eax D$UserPeStart | mov D$SrcEditor.SourceStart eax

    add eax D$SrcEditor.SourceLen
    call 'RosMem.FastDMemFill' eax, (100*4), 0A0D0A0D


    mov eax D$SrcEditor.SourceStart | add eax D$SrcEditor.SourceLen | mov D$SrcEditor.SourceEnd eax
   ; add eax 1_000_000 | mov D$EndOfSourceMemory eax
    move D$SrcEditor.UpperLine D$SrcEditor.SourceStart | mov B$SourceReady &TRUE

    call KillTabs D$SrcEditor.SourceStart, D$SrcEditor.SourceLen | call KillTrailingSpaces

    call SearchPEstartOfResource D$UserPeStart, D$DisPeOrigine, ResourcesRVA | On B$NoResourcesPE = &TRUE, jmp L9>>

    ; Upload icon:

    ; Icon storing more stand-alone because of feature for reading icon in other PEs. So does
    ; it again job done by 'SearchPEstartOfResource'. So, i make it set 'ResourcesRVA' value
    ; (very durty, but...).

    move D$iExePtr D$UserPeStart; | call ReadRosAsmPeIcon ; load icon with icon editor routine
    mov D$IconSize 0
    call 'IconEdit.ReadRosAsmPeIcon' D$iExePtr, IconSize, PeIconFound, NoResourcesPE
    If eax <> &FALSE
        ;mov D@IconData eax
        mov ebx eax
        call 'IconEdit.SetPEIcon' eax, D$IconSize ; Copying to icon editor buffer
        ;call 'RosMem.FastMemcpy' uIcon, D@IconData, D$IconSize ; And finally copy it to a compilable image
        call 'RosMem.FastMemcpy' uIcon, ebx, D$IconSize ; And finally copy it to a compilable image
        ; Copy data
        ;call 'RosMem.FastMemcpy' iIcon, eax, D$IconSize
    Else
        jmp L2>
;        call 'IconEdit.StartEdition' D$hwnd, B_U_AsmName
    End_If
;;
        If eax <> 0
            ; DisasmReadMainIcon
            sub eax D$ResourcesRVA  ; - RVA
            add eax D$iStartOfResources ; eax now points to true icon data
            mov D@IconData eax
            call 'IconEdit.SetPEIcon' eax, D$IconSize ; Copying to icon editor buffer
            call 'RosMem.FastMemcpy' uIcon, D@IconData, D$IconSize ; And finally copy it to a compilable image
            ;call 'RosMem.FastMemcpy' uIcon, iIcon, 02E8 ; and copy it to 'compilable' image
;            call 'IconEdit.StoreIcon' iIcon, uIcon
        End_If
;;


;    If B$PeIconFound = &TRUE
;        mov esi eax | mov edi iIcon | rep movsb         ; Copying to icon editor buffer
;         call StoreIcon                                  ; and copy it to 'compilable' image
;    End_If

    call ReadRosAsmResources
L2:

L9: mov edi D$SrcEditor.SourceStart, ecx 5, eax 0A0D | sub edi 10 | rep stosw ; security for back search
    mov D$DestinationFile 0

    call SetRosAsmWindowText D$hwnd, Sz_AppName, Sz_AppVersion, SaveFilter
    call StartEdition
;ret
EndP

;;
    FindRosAsmSection
        This function scans the section related to RosAsm files (.src) located from the start of the IMAGE_SECTION_HEADER structure
    
    pImgSecHdr(in) - Pointer to the Start of sections in the PE. The IMAGE_SECTION_HEADER structure mapped in memory
    pImgSecHdrEnd(in) - Pointer to the end of the sections to be scaanned. In general a RosAsm PE may contaains a maximum of 10 sections
                        So we scan this addresses completelly to try to find the proper RosAsm section. (Even older ones, like Spasm files.)

    Return Values:
        If the fuction suceeeds, it returns the mapped address of the RosAsm section header.
        If the function fails, it returns 0
;;

Proc FindRosAsmSection:
    Arguments @pImgSecHdrStart, @pImgSecHdrEnd

    mov eax D@pImgSecHdrStart
    While eax <= D@pImgSecHdrEnd
        On D$eax+SectionsHeaders.Name1Dis = '.src', ExitP
        add eax SizeOf_SectionsHeaders
    End_While

    xor eax eax

EndP

Proc SetMainDirectoryPath:
    Arguments @FilePath
    Uses ecx, edx, esi, ebx

    mov esi D@FilePath
    call 'FastCRT.StrLen' esi | add esi eax
    While B$esi <> '\' | dec esi | EndWhile

    movzx eax B$esi+1 | mov ebx eax
    mov B$esi+1 0
    call 'Kernel32.SetCurrentDirectoryA' D@FilePath
    mov B$esi+1 bl

EndP

; For 'FillExportSection':

Proc GetFileNameFromPath:
    Arguments @Input, @Output
    Uses esi, edi, eax

    mov esi D@Input
    mov edi esi
    call 'FastCRT.StrLen' esi | add esi eax
    While esi > edi
        dec esi
        On B$esi = '\', jmp L1>
    End_While
L1:
    inc esi
    call 'FastCRT.StrCpyEx' D@Output, esi

EndP

[DisChoice: ?]

[IDD_DISASSEMBLY 27000]
[IDC_CONVERT_INDIRECT_API 12]
[IDC_FIX_CONVERTED_API 17]
[IDC_FORCED_FLAGS_MAP 14]
[IDC_FORCE_DATA_SECTION 10]
[IDC_USE_3DNOW 16]

[IDC_COMMENTED_HEXCODE 11]
[IDC_USE_MACRO 15]
[IDC_DISASM_SHOW_FLAGS 71]

[IDC_DISASM_LABEL 50]
[IDC_DISASM_WARNING 70]
[IDC_DISASM_STATIC_LOGO 60]
[IDB_SMALL_LOGO 201]
[IDC_BTN_EXIT 2]
[IDC_BTN_GO 1]
[IDC_BTN_HELP 9]
;;
    older names: TryDisassembly (now: PeAnalyze)
                 DisMain (Now: PeDisassemble)
;;
;[SzDummyText: B$ "[hWarningMsgCtl: D$ 0] ; The warning message control handle", 0]
Proc PeAnalyze:
    Uses ecx, edx

    .If D$AddressToBeForced = &TRUE
        call PeDisassemble
    .Else
        call 'USER32.DialogBoxParamA' D$hInstance, IDD_DISASSEMBLY, D$hwnd, DisassembleProc, 0
        Test_If D$DisChoice 0_8000_0000
            and D$DisChoice 0FF
            call PeDisassemble ; there´s something really wrong happenning here causing the MainWndproc to be triggered 59 times. See MainWindowProc and UpdateTitlesFromIncludeFiles
;            mov D$SrcEditor.SourceStart SzDummyText
           ; C_call 'FastCRT.FormatStr' eax, {'%s', 0}, {B$ "Hello World", 0}
        Test_Else
            call AutoNew
            call StartNewFile
        Test_End
    .End_If

EndP
____________________________________________________________________________________________

[WithCommentedHexa: &FALSE   WithForcedMapFile: &TRUE  WithMacros: &TRUE   ForcedataSectiontoData: &TRUE
 ConvertIndirectApiCall: &FALSE     FixDirectApiConvertionCall: &FALSE      DisShowFlags: &FALSE]

; Tag Dialog 27000

[DisasmWarning_Default: B$ "Warning !!!
No embedded source inside your app.
Try disassembling it.", 0]

[hWarningMsgCtl: D$ 0] ; The warning message control handle

[RtfFmt:
 RtfFmt.cbSize: D$ len
 RtfFmt.dwMask: D$ 0
 RtfFmt.wNumbering: W$ 0
 RtfFmt.wEffects: W$ 0
 RtfFmt.dxStartIndent: D$ 0
 RtfFmt.dxRightIndent: D$ 0
 RtfFmt.dxOffset: D$ 0
 RtfFmt.wAlignment: W$ 0
 RtfFmt.cTabCount: W$ 0
 RtfFmt.rgxTabs: D$ 0 #&MAX_TAB_STOPS
 RtfFmt.dySpaceBefore: D$ 0
 RtfFmt.dySpaceAfter: D$ 0
 RtfFmt.dyLineSpacing: D$ 0
 RtfFmt.sStyle: W$ 0
 RtfFmt.bLineSpacingRule: B$ 0
 RtfFmt.bOutlineLevel: B$ 0
 RtfFmt.wShadingWeight: W$ 0
 RtfFmt.wShadingStyle: W$ 0
 RtfFmt.wNumberingStart: W$ 0
 RtfFmt.wNumberingStyle: W$ 0
 RtfFmt.wNumberingTab: W$ 0
 RtfFmt.wBorderSpace: W$ 0
 RtfFmt.wBorderWidth: W$ 0
 RtfFmt.wBorders: W$ 0]

[hDisasmLogoBitmap: D$ 0]

Proc DisassembleProc:
    Arguments @Adressee, @Message, @wParam, @lParam
    Local @hStaticCtrlImg
    Uses ecx, edx, ebx

    ...If D@Message = &WM_COMMAND   ; User action
        ..If D@wParam = &IDCANCEL   ; User clicks on upper right [X] SAME AS IDC_BTN_EXIT
            and D$DisChoice 0FF
            call 'gdi32.DeleteObject' D$hDisasmLogoBitmap
            call 'User32.EndDialog' D@Adressee, &NULL
            mov eax &TRUE   ; Processed
        ..Else_If D@wParam = &IDOK ; SAME AS IDC_BTN_GO
            or D$DisChoice 0_8000_0000
            call 'gdi32.DeleteObject' D$hDisasmLogoBitmap
            call 'User32.EndDialog' D@Adressee, &NULL
            mov eax &TRUE   ; Processed
        ..Else_If D@wParam = &IDHELP
            call Help D$hwnd, CfgData.B_U_AsmName, DisassemblerHelp, ContextHlpMessage
            mov eax &TRUE   ; Processed
        ..Else
            mov ebx &TRUE   ; Processed
            movzx eax W@wParam
            .If eax = IDC_FORCE_DATA_SECTION
                xor B$ForcedataSectiontoData &TRUE
                call ShowDisasmWarning D@Adressee
            .Else_If eax = IDC_COMMENTED_HEXCODE
                xor B$WithCommentedHexa &TRUE
            .Else_If eax = IDC_CONVERT_INDIRECT_API
                xor B$ConvertIndirectApiCall &TRUE
                If B$ConvertIndirectApiCall = &FALSE
                    mov B$FixDirectApiConvertionCall &FALSE
                    call 'USER32.CheckDlgButton' D@Adressee, IDC_FIX_CONVERTED_API, &FALSE
                End_If
                call ShowDisasmWarning D@Adressee
            .Else_If eax = IDC_FIX_CONVERTED_API
                xor B$FixDirectApiConvertionCall &TRUE
                If B$ConvertIndirectApiCall = &FALSE
                    mov B$ConvertIndirectApiCall &TRUE
                    call 'USER32.CheckDlgButton' D@Adressee, IDC_CONVERT_INDIRECT_API, &TRUE
                End_If
                call ShowDisasmWarning D@Adressee
             .Else_If eax = IDC_FORCED_FLAGS_MAP
                xor B$WithForcedMapFile &TRUE
            .Else_If eax = IDC_USE_MACRO
                xor B$WithMacros &TRUE
            .Else_If eax = IDC_USE_3DNOW
                xor B$AMDassumed &TRUE
            .Else_If eax = IDC_DISASM_SHOW_FLAGS
                xor B$DisShowFlags &TRUE
                call ShowDisasmWarning D@Adressee
            .Else_If eax = IDC_DISASM_WARNING
                call 'RosMem.FastZeroMem' RtfFmt, Size_Of_PARAFORMAT2
                mov D$RtfFmt.cbSize Size_Of_PARAFORMAT2
            .Else
                xor ebx ebx ; don't processed
            .End_If
            mov eax ebx
        ..End_If

    ...Else_If D@Message = &WM_INITDIALOG          ; Win ready to build the Dialog
        mov B$DisShowFlags &FALSE ; always initialize this flag to uncheck. (it is a developer tool)

        call 'USER32.GetDlgItem' D@Adressee IDC_DISASM_WARNING
        mov D$hWarningMsgCtl eax

        call 'USER32.GetDlgItem' D@Adressee IDC_DISASM_STATIC_LOGO
        mov D@hStaticCtrlImg eax
        call 'USER32.LoadBitmapA' D$hInstance, IDB_SMALL_LOGO
        mov D$hDisasmLogoBitmap eax

        call 'USER32.SendMessageA' D@hStaticCtrlImg, &STM_SETIMAGE, &IMAGE_BITMAP, D$hDisasmLogoBitmap

        call 'USER32.SetDlgItemTextA' D@Adressee, IDC_DISASM_LABEL, DisasmWarning_Default

        If B$WithCommentedHexa = &TRUE
            call 'USER32.CheckDlgButton' D@Adressee, IDC_COMMENTED_HEXCODE, &TRUE
        End_If

        If B$WithMacros = &TRUE
            call 'USER32.CheckDlgButton' D@Adressee, IDC_USE_MACRO, &TRUE
        End_If
        If B$ForcedataSectiontoData = &TRUE
            call 'USER32.CheckDlgButton' D@Adressee, IDC_FORCE_DATA_SECTION, &TRUE
        End_If

        call IsForcedMapFile
        .If eax = &TRUE
            call Enable D@Adressee, IDC_FORCED_FLAGS_MAP
            If B$WithForcedMapFile = &TRUE
                call 'USER32.CheckDlgButton' D@Adressee, IDC_FORCED_FLAGS_MAP, &TRUE
            End_If
        .Else
            call Disable D@Adressee, IDC_FORCED_FLAGS_MAP
        .End_If

        If B$AMDassumed = &TRUE
            call 'USER32.CheckDlgButton' D@Adressee, IDC_USE_3DNOW, &TRUE
        End_If

        If B$DisShowFlags = &TRUE
            call 'USER32.CheckDlgButton' D@Adressee, IDC_DISASM_SHOW_FLAGS, &TRUE
        End_If
        ; call ChangeEdit D$hWarningMsgCtl, &PFA_CENTER, &PFM_ALIGNMENT, 0, 0
        call ShowDisasmWarning D@Adressee
        mov eax &TRUE   ; Processed
    ...Else_If D@Message = &WM_DESTROY
;        and D$DisChoice 0FF
        call 'gdi32.DeleteObject' D$hDisasmLogoBitmap
        xor eax eax
;        call 'User32.EndDialog' D@Adressee, &NULL
    ...Else_If D@Message = &WM_CLOSE
        and D$DisChoice 0FF
        call 'gdi32.DeleteObject' D$hDisasmLogoBitmap
        call 'User32.EndDialog' D@Adressee, &NULL
        mov eax &TRUE   ; Processed
    ...Else
        mov eax &FALSE; | ExitP               ; Non processed
    ...End_If
    ;mov eax &TRUE                           ; Processed

EndP
____________________________________________________________________________________________
;;
[IDC_FORCE_DATA_SECTION 10]
[IDC_COMMENTED_HEXCODE 11]
[IDC_CONVERT_INDIRECT_API 12]
[IDC_FORCED_FLAGS_MAP 14]
[IDC_USE_MACRO 15]
[IDC_USE_3DNOW 16]
[IDC_FIX_CONVERTED_API 17]
[IDC_DISASM_LABEL 50]
[IDC_DISASM_STATIC_LOGO 60]
[IDC_DISASM_WARNING 70]
[IDC_DISASM_SHOW_FLAGS 71]
[IDB_SMALL_LOGO 201]
;;

; ForcedataSectiontoData

[DisMsgForceData: "Forcing data section to data is not recommended if the target app is self-modifiable", 0]
[DisMsgConvertIndirectData: "Converting Direct Api (call or jmp) to Indirect Api, may need a fix up, if you are disassembling a file using variable whose DataPointers are achieved by computation and not direct pointing. If you are sure, the target don´t use this, just uncheck the 'Fix Direct Api Convertion' button.", 0]
[DisMsgShowFlags: "Shows the Flags used during disassemblement process. (For developers, only).", 0]
[DisMsgMainWarning: "Disassembly warnings for specific decoding options.
RosAsm Development Team.
Set/2.008", 0]
[DisasmMsgBuffer: B$ 0 # 1000]

Proc ShowDisasmWarning:
    Arguments @Adressee
    Local @NewHandle
    Uses edi, esi, ecx, edx

    mov edi DisasmMsgBuffer
    mov B$edi 0

    move D@NewHandle D@Adressee

    ;call ChangeEdit D$hWarningMsgCtl, &PFA_LEFT

    If B$ForcedataSectiontoData = &TRUE
        mov esi DisMsgForceData
        push esi | zcopy esi | pop esi
        mov B$edi 0
        mov W$edi CRLF | add edi 2
        mov B$edi 0
    End_If

    If B$ConvertIndirectApiCall = &TRUE
        mov esi DisMsgConvertIndirectData
        push esi | zcopy esi | pop esi
        mov B$edi 0
        mov W$edi CRLF | add edi 2
        mov B$edi 0
    End_If

    If B$DisShowFlags = &TRUE
        mov esi DisMsgShowFlags
        push esi | zcopy esi | pop esi
        mov W$edi CRLF | add edi 2
        mov B$edi 0
    End_If

    If_And B$ForcedataSectiontoData = &FALSE, B$ConvertIndirectApiCall = &FALSE, B$FixDirectApiConvertionCall = &FALSE, B$DisShowFlags = &FALSE
        mov esi DisMsgMainWarning
        push esi | zcopy esi | pop esi
        mov B$edi 0
        On W$edi-2 = CRLF, mov W$edi-2 0


        ;call 'USER32.GetDlgItem' D@Adressee IDC_DISASM_WARNING
        ;mov D$hWarningMsgCtl eax

        call ChangeEdit D$hWarningMsgCtl, &PFA_CENTER, &PFM_ALIGNMENT, 0, 0
        mov D@NewHandle eax
        call 'USER32.SetDlgItemTextA' D@NewHandle, IDC_DISASM_WARNING, DisasmMsgBuffer
        ;ExitP

    Else
        On W$edi-2 = CRLF, mov W$edi-2 0
        call ChangeEdit D$hWarningMsgCtl, &PFA_JUSTIFY, &PFM_NUMBERING__&PFM_OFFSET, &PFN_BULLET, (TWIPS_PER_INCH / 8)
        call 'USER32.SetDlgItemTextA' D@NewHandle, IDC_DISASM_WARNING, DisasmMsgBuffer
    End_If

    ;call 'USER32.SetDlgItemTextA' D$hWarningMsgCtl, IDC_DISASM_WARNING, DisasmMsgBuffer
    ;call 'USER32.SetDlgItemTextA' D@Adressee, IDC_DISASM_WARNING, DisasmMsgBuffer

EndP

____________________________________________________________________________________________

; >>> peheader <<<
;;
    FileStart - Pointer to the start of the file (MZ header etc), either a executable or a dll, sys etc
    DosHdrSize - The total lenght of the Dos header size of the file.
;;


Proc ReadHeaderFormat:
    Arguments @FileStart, @DosHdrSize
    Local @SectionEnd
    Uses esi, ecx, edx, eax

    ; The code below was necessary due to some changes i made in the DOS Stub messages etc.
    ; You will see in the information that you can make the code smaller or have more control
    ; on the DOS header.
    mov esi SectionsHeaders |  sub esi PeHeader
    add esi D@DosHdrSize ; esi = Full User PE Header Size. No matter how big or small is the DOS header (Dos stub etc)
    mov eax D@FileStart | add eax esi | mov esi eax

    add eax (10*SizeOf_SectionsHeaders)
    ; +(10*40) bytes per section
    mov D@SectionEnd eax

    xor eax eax
    While esi <= D@SectionEnd
        If D$esi = '.dat'; Data Characteristics:
            move D$DataCharacteristics D$esi+SectionsHeaders.CharacteristicsDis
        Else_If D$esi = '.tex'; Code Characteristics:
            move D$CodeCharacteristics D$esi+SectionsHeaders.CharacteristicsDis
            mov eax &TRUE
        End_If
        add esi SizeOf_SectionsHeaders
    End_While

    .If eax = 0 ; If we don´t have any .text section on it, do error message
        call 'USER32.MessageBoxA', D$hwnd, D$NotPEPtr, {B$ "Error", 0}, &MB_SYSTEMMODAL
        xor eax eax
    .Else
        mov esi D$DisPeTagPointer
        ; SubSystem, DLL_characteristcs:
        mov eax D$esi+PeHeader.OptionalHeader.ImageBaseDis
        mov D$ImageBase eax, D$LinkerDllDefault eax

        move W$DllAttachDetach W$esi+PeHeader.OptionalHeader.SubsystemDis
        move W$SubSystem W$esi+PeHeader.OptionalHeader.SubsystemDis
        move W$DllCharacteristics W$esi+PeHeader.OptionalHeader.DllCharacteristicsDis
        move D$AppStackMax D$esi+PeHeader.OptionalHeader.SizeOfStackReserveDis
        move D$AppStackMin D$esi+PeHeader.OptionalHeader.SizeOfStackCommitDis
        move D$AppHeapMax D$esi+PeHeader.OptionalHeader.SizeOfHeapReserveDis
        move D$AppHeapMin D$esi+PeHeader.OptionalHeader.SizeOfHeapCommitDis

    .End_If

EndP


Proc ReInitHeaderFormat:
    Uses edi

    mov edi SubSystem
    mov eax &IMAGE_SUBSYSTEM_WINDOWS_GUI | stosd                       ; Subsystem GUI  //  DLL characteristics 0
    mov eax 0100000 | stosd                 ; AppStackMax
    mov eax   01000 | stosd                 ; AppStackMin
    mov eax 0100000 | stosd                 ; AppHeapMax
    mov eax       0 | stosd                 ; AppHeapMin
    mov D$CodeCharacteristics &IMAGE_SCN_MEM_READ__&IMAGE_SCN_MEM_EXECUTE__&IMAGE_SCN_CNT_CODE    ; readable, runable, code
    mov D$DataCharacteristics &IMAGE_SCN_MEM_READ__&IMAGE_SCN_MEM_WRITE__&IMAGE_SCN_CNT_INITIALIZED_DATA  ; readable, writeble, Data
    mov W$DllCharacteristics 0

EndP
 _______________________________

; Writing files:

[DestinationFile: ? #&MAX_PATH]

OpenDestinationFile:
    On D$DestinationHandle > 0, call 'KERNEL32.CloseHandle' D$DestinationHandle

    call 'KERNEL32.CreateFileA' DestinationFile, &GENERIC_WRITE,
                                &FILE_SHARE_READ__&FILE_SHARE_WRITE, 0,
                                &CREATE_ALWAYS, &FILE_ATTRIBUTE_NORMAL, 0
    If eax = &INVALID_HANDLE_VALUE
        mov eax D$BusyFilePtr | call MessageBox
        mov B$CompileErrorHappend &TRUE
      ; pop return adress of caller and ret to Callback:
        pop eax | ret

    Else
        mov D$DestinationHandle eax

    End_If
ret

____________________________________________________________________________________________

ControlS:
    ..If D$TitleTable = 0
        call SaveSource
        call 'USER32.MessageBoxA' D$hwnd, DestinationFile, {'Saved in actual Directory:', 0}, 0

    ..Else
        call 'USER32.DialogBoxParamA' D$hinstance, 26000, &NULL, AllOrPartProc, &NULL

        .If B$AllOrPart = 0-1
            call RestoreRealSource | call SaveSource
            call SetPartialEditionFromPos

        .Else_If B$AllOrPart = 1
            mov B$WeAreSavingPart &TRUE
            call SaveSource
            mov B$WeAreSavingPart &FALSE

        .Else_If B$AllOrPart = 9
            call 'USER32.MessageBoxA' D$hwnd, {"     Do you wish to save all the TITLEs
of this Application into as many asm Files?      ", 0}, {'Sure?', 0}, &MB_YESNO
            If eax = &IDYES
                mov B$WeAreSavingPart &TRUE
                call SaveActualPos
                call GetTitlesNumber

L0:             push ecx
                    call SelectTitle ecx | call SaveSource
                pop ecx
                loop L0<

                call 'USER32.MessageBoxA' D$hwnd, {'Done', 0}, 0, 0
                call RestoreActualPos
                mov B$WeAreSavingPart &FALSE
            End_If

        .End_If

    ..End_If
ret


[ActualPos: ?]

Proc SaveActualPos:

    move D$ActualPos D$SrcEditor.CurrentWritingPos

EndP


Proc SelectTitle:
    Argument @Indice

    call RestoreRealSource
    mov eax D@Indice
    dec eax
    mov D$ActualPartIndex eax
    move D$SrcEditor.CurrentWritingPos D$TitleTable+eax*4
    call SetPartialEdition

    mov esi D$SrcEditor.SourceStart, edi PartName

    If D$esi = 'TITL'
        add esi 5 | While B$esi = ' ' | inc esi | End_While
        While B$esi > ' ' | movsb | End_While | mov B$edi 0
    Else
        mov D$PartName 'Top'
    End_If

EndP


GetTitlesNumber:
    mov esi TitleTable, ecx 0
    While D$esi <> 0
        inc ecx | add esi 4
    End_While
ret


RestoreActualPos:
    move D$SrcEditor.CurrentWritingPos D$ActualPos
ret


[BackUpPathName: B$ ? #&MAXPATH][BackUpNewPathName: B$ ? #&MAXPATH]

[WIN32_FIND_DATA:
 dwFileAttributes: D$ 0
 ftCreationTime.dwLowDateTime: D$ 0
 ftCreationTime.dwHighDateTime: D$ 0
 ftLastAccessTime.dwLowDateTime: D$ 0
 ftLastAccessTime.dwHighDateTime: D$ 0
 ftLastWriteTime.dwLowDateTime: D$ 0
 ftLastWriteTime.dwHighDateTime: D$ 0
 nFileSizeHigh: D$ 0
 nFileSizeLow: D$ 0
 dwReserved0: D$ 0
 dwReserved1: D$ 0]
[cFileName: B$ 0 #&MAX_PATH]
[cAlternate: B$ 0 #80]

[BackUpFileHandle: ?    LastBackUpIndice: ?]

ControlK:
    On D$CfgData.MaxBackUp = '0000', ret

    If B$ReadyToRun = &FALSE
        call 'USER32.MessageBoxA' D$hwnd,
                                 {'You have to [Compile] or to [Run] before a PE BackUp', 0},
                                 {'[Ctrl][K] BackUp aborted:', 0}, 0
        ret
    End_If

    mov esi MainName, edi BackUpPathName

    While B$esi <> 0 | movsb | End_While
    While B$esi <> '\' | dec esi | dec edi | End_While

    push esi
        While B$esi <> 0 | movsb | End_While
        mov B$edi '\' | inc esi
        mov D$edi 'Back', D$edi+4 'Up\ ' | add edi 7
    pop esi

    inc esi | While B$esi <> 0 | movsb | End_While
    mov B$edi '*' | inc edi
    mov eax D$SavingExtension | stosd | mov B$edi 0

    push edi
        call 'KERNEL32.FindFirstFileA' BackUpPathName, WIN32_FIND_DATA
        mov D$BackUpFileHandle eax
    pop edi

    ...If eax = &INVALID_HANDLE_VALUE
        While B$edi <> '\' | dec edi | End_While | mov B$edi 0
        push edi
            call 'KERNEL32.CreateDirectoryA' BackUpPathName, 0
        pop edi
        mov B$edi '\'
        While B$edi <> '*' | inc edi | End_While
        mov D$edi '0000' | add edi 4
L0:     mov eax D$SavingExtension | stosd | mov B$edi 0
        mov esi MainName | While B$esi <> 0 | inc esi | End_While
        move D$esi D$SavingExtension | mov B$esi+4 0
        push esi
            call 'KERNEL32.CopyFileA' MainName, BackUpPathName, &FALSE
        pop esi
        mov B$esi 0

    ...Else
L2:     call 'KERNEL32.FindNextFileA' D$BackUpFileHandle, WIN32_FIND_DATA
        cmp eax &TRUE | je L2<

        call 'KERNEL32.FindClose' D$BackUpFileHandle

        mov esi cFileName
        While B$esi <> 0 | inc esi | End_While
        While B$esi <> '.' | dec esi | End_While
        call IncTextDwordBeforeEsi

        mov edi BackUpPathName
        While B$edi <> 0 | inc edi | End_While
        While B$edi <> '*' | dec edi | End_While
        mov eax D$esi-4, D$LastBackUpIndice eax | stosd | jmp L0<<

    ...End_If

    mov eax D$CfgData.MaxBackUp, ebx D$LastBackUpIndice | bswap eax | bswap ebx

    .If ebx >= eax
        mov esi BackUpPathName
        While B$esi <> 0 | inc esi | End_While
        While B$esi <> '.' | dec esi | End_While
        sub esi 4 | mov D$esi '0000'
        mov ebx esi | sub ebx BackUpPathName
        push ebx
            call 'KERNEL32.DeleteFileA' BackUpPathName
            mov esi BackUpPathName, edi BackUpNewPathName
            While B$esi <> 0 | movsb | End_While | mov B$edi 0
        pop ebx

L0:     lea esi D$BackUpPathName+ebx+4
        call IncTextDwordBeforeEsi
        mov eax D$CfgData.MaxBackUp, edx D$esi-4 | bswap eax | bswap edx | cmp edx eax | ja L9>
        push ebx
            call 'KERNEL32.MoveFileA' BackUpPathName, BackUpNewPathName
        pop ebx
        If eax = &TRUE
            lea esi D$BackUpNewPathName+ebx+4
            call IncTextDwordBeforeEsi
        End_If
        jmp L0<

L9:     mov esi BackUpNewPathName, edi BackUpPathName
        While B$esi <> 0 | movsb | End_While | mov B$edi 0
        lea esi D$BackUpPathName+ebx+4
        call DecTextDwordBeforeEsi

    .End_If

    call 'USER32.MessageBoxA' D$hwnd, BackUpPathName, {'Backup done to:', 0}, 0
ret

IncTextDwordBeforeEsi:
    inc B$esi-1
    ..If B$esi-1 > '9'
        mov B$esi-1 '0' | inc B$esi-2
        .If B$esi-2 > '9'
            mov B$esi-2 '0' | inc B$esi-3
            If B$esi-3 > '9'
                mov B$esi-3 '0' | inc B$esi-4
            End_If
        .End_If
    ..End_If
ret

decTextDwordBeforeEsi:
    dec B$esi-1
    ..If B$esi-1 < '0'
        mov B$esi-1 '9' | dec B$esi-2
        .If B$esi-2 < '0'
            mov B$esi-2 '9' | dec B$esi-3
            If B$esi-3 < '0'
                mov B$esi-3 '9' | dec B$esi-4
            End_If
        .End_If
    ..End_If
ret

____________________________________________________________________________________________



[PartName: ? #16] [WeAreSavingPart: ?    AllOrPart: ?]
[ReplaceSourceText: 'Load Source', 0]

; Tag Dialog 26000

Proc AllOrPartProc:
    Arguments @Adressee, @Message, @wParam, @lParam

    pushad

    ...If D@Message = &WM_INITDIALOG
            On B$OpeningSourceOnly = &TRUE,
                call 'USER32.SendMessageA' D@Adressee, &WM_SETTEXT, 0, ReplaceSourceText

            mov esi D$SrcEditor.CurrentTitle
            .If esi = D$RealCodeSource
                If D$esi <> 'TITL'
                    mov D$PartName 'Top ', B$PartName+3 0
                    call 'USER32.SetDlgItemTextA' D@Adressee, 1, DefaultTopTitle
                    jmp L8>>
                End_If
            .End_If

            While B$esi > ' ' | inc esi | End_While ; jump over 'TITLE'

            While B$esi = ' ' | inc esi | End_While ; >>> 'TitleName
            mov edi PartName
            While B$esi > ' ' | movsb | End_While
            mov al 0 | stosb
            call 'USER32.SetDlgItemTextA' D@Adressee, 1, PartName
            jmp L8>>

    ...Else_If D@Message = &WM_COMMAND
        mov eax D@wParam | and D@wParam 0FFFF | shr eax 16

        If D@wParam = &IDCANCEL
            mov B$AllOrPart 0

        Else_If D@wParam = &IDOK
            mov B$AllOrPart 1

        Else_If D@wParam = 3
            mov B$AllOrPart 0-1

        Else_If D@wParam = 4
            mov B$AllOrPart 9

        End_If

        call 'User32.DestroyWindow' D@Adressee

    ...Else
L8:     popad | mov eax &FALSE | jmp L9>

    ...End_If

    popad | mov eax &TRUE
L9: EndP


[IncSaveTitle: B$ 'Saving .inc or .asm ? ...', 0
 IncSaveBody: "
 
   Yes > Save the inc File in its original Directory      
   
   No  > Save the asm File in current Directory", 0]


SaveSource:
    .If B$WeAreSavingPart = &TRUE
        call RestoreRealSource

        call SearchForIncInclude

        If eax = &TRUE
            mov esi D$PointerToIncFileName, edi DestinationFile
            While B$esi > ' ' | movsb | End_While | mov B$edi 0
        End_If

        push eax
            call SetPartialEditionFromPos
        pop eax

        If eax = &TRUE
            call 'USER32.MessageBoxA' D$hwnd, IncSaveBody, IncSaveTitle, &MB_SYSTEMMODAL_&MB_YESNO
            On eax = &IDYES, jmp L2>
        End_If
    .End_If

    call SetAsmSavingName

L2: call OpenDestinationFile | mov D$NumberOfReadBytes 0
    call 'KERNEL32.WriteFile'  D$DestinationHandle, D$SrcEditor.SourceStart, D$SrcEditor.SourceLen, NumberOfReadBytes, 0

    call 'KERNEL32.CloseHandle' D$DestinationHandle | mov D$DestinationHandle 0
ret


SearchForIncInclude:
    mov esi D$SrcEditor.SourceStart, eax &FALSE

    .While esi < D$SrcEditor.SourceEnd
        call IsItPREPARSE
        .If eax = &TRUE
            add esi 9
L1:         While B$esi = ' ' | inc esi | End_While
            If B$esi = ','
                inc esi | jmp L1<
            End_If

            mov eax &FALSE | call IsItIncIncluder

            If eax = &TRUE
                mov eax &FALSE | call IsTheActualTitleIncluded | On eax = &TRUE, ret
            End_If
        .End_If

        inc esi

    .End_While

    mov eax &FALSE
ret


IsItPREPARSE:
    ..If D$esi = 'PREP'
        .If D$esi+4 = 'ARSE'
            If B$esi-1 < ' '
                On B$esi+8 = ' ', mov eax &TRUE
            End_If
        .End_If
    ..End_If
ret


IsItIncIncluder:
L0:
    mov ebx D$esi | or ebx 020202020
    ..If ebx = 'inci' ; IncIncluder
        mov ebx D$esi+4 | or ebx 020202020
        .If ebx = 'nclu'
            mov bx W$esi+8 | or bx 02020
            If bx = 'de'
                mov bl B$esi+10 | or bl 020 | On bl = 'r', mov eax &TRUE
            End_If
        .End_If
    ..End_If

    .If eax = &FALSE
L1:     While B$esi > ' ' | inc esi | End_While

        While B$esi = ' '  | inc esi | End_While

        If B$esi = ','
            inc esi | jmp L1<
        End_If

        On B$esi > ' ', jmp L0<
    .End_If
ret

IsTheActualTitleIncluded:
    push esi
        mov esi D$SrcEditor.SourceStart, eax &FALSE

        While esi < D$SrcEditor.SourceEnd
            ...If D$esi = 'INCI'  ; INCI NCLU DE
                ..If D$esi+4 = 'NCLU'
                    .If W$esi+8 = 'DE'
                        If B$esi-1 < ' '
                            On B$esi+10 = ' ', call IsThisTheActualTitle
                            On eax = &TRUE, jmp L9>
                        End_If
                    .End_If
                ..End_If
            ...End_If

            inc esi
        End_While
L9: pop esi
ret


[PointerToIncFileName: ?]

IsThisTheActualTitle:
    add esi 10
    While B$esi = ' ' | inc esi | End_While
    mov D$PointerToIncFileName esi

    mov edx &FALSE
    While B$esi <> CR | inc esi | End_While
    While B$esi <> '\' | dec esi | End_While | inc esi
    mov edi D$SrcEditor.CurrentTitle  ; TITLE xxxx
    add edi 6 | While B$edi = ' ' | inc edi | End_While

    While B$esi <> '.'
        mov al B$esi, bl B$edi | inc esi | inc edi | cmp al bl | jne L7>
    End_While

    .If B$esi = '.'
        If B$edi <= ' '
            mov edx &TRUE
        End_If
    .End_If

L7: mov eax edx
ret

____________________________________________________________________________________________


[ExportAjust: ?]    ; The value to turn an Export section Adress to RVA

PrepareDllVariables:
    mov eax D$AppStartOfCode
    add eax D$AppTrueCodeSize | Align_On 0200 eax | mov D$AppStartOfExp eax
    add eax D$ExportSectionLen | Align_On 0200 eax

    If D$RelocSectionSize > 8
        mov D$AppStartOfReloc eax | add eax D$RelocSectionSize | Align_On 0200 eax
    Else
        mov D$AppStartOfSrc eax | dec W$NumberOfSections
    End_If
    sub eax D$AppStartOfExp | add D$AppAllDataSize eax

    move eax D$ExportSectionLen , D$AppExpTrueSize eax
    Align_On 0200 eax | mov D$AppExpAlignedSize eax

    mov eax D$AppCodeRVAoffset
    add eax D$AppFileSizeOfCode | Align_On 01000 eax | mov D$AppBaseOfExp eax

    add eax D$AppExpAlignedSize | Align_On 01000 eax

    move D$SectionTable D$AppBaseOfExp
    move D$SectionTable+4 D$AppExpAlignedSize

  ; For ease of 'FillExportSection' job:
    mov eax D$AppBaseOfExp | sub eax D$ExportListBPtr | mov D$ExportAjust eax

    mov eax D$ExportSectionLen | Align_On 0200 eax | mov D$FileAlignedExportSectionLen eax
ret

;;
 Same for Resources (DLL cases, too).

StripResourcesHeader:
    mov edi ResourceSectionHeader | sub edi DosHeader | add edi D$CodeList
    mov esi DataSectionHeader | sub esi DosHeader | add esi D$CodeList
    mov ecx SourceSectionHeader | sub ecx DataSectionHeader

  ; Just because if we already stripped the Import Section in a DLL, all the records
  ; we are attempting to point to are one Section upward now:
    If D$ImportTrueSize = 0
        sub esi 40 | sub edi 40 | sub ecx 40
    End_If

    rep movsb
    mov ebx NumberOfSections | sub ebx DosHeader | add ebx D$CodeList
    dec W$ebx

  ; Clear the Image Base record for Resource RVA and Size:
    mov edi AppBaseOfRsrc | sub edi DosHeader | add edi D$CodeList
    mov eax 0 | stosd | stosd
ret
;;

WritePE:
    If D$SavingExtension = '.SYS'
        call SetSysSourceSavingName
    Else
        call SetExeSavingName MainName, DestinationFile, UserExtension
        mov eax 0 | call WriteEaxToPeCheckSum
    End_If

    call OpenDestinationFile

    mov D$NumberOfReadBytes 0

    call WriteCheckSum

    call 'KERNEL32.WriteFile' D$DestinationHandle, D$CodeList, D$LenOfCode,
                              NumberOfReadBytes, 0

    If B$ExportsectionWanted = &TRUE
        call 'KERNEL32.WriteFile' D$DestinationHandle, D$ExportListBPtr,
                                  D$FileAlignedExportSectionLen, NumberOfReadBytes, 0
    End_If

    If D$SavingExtension = '.SYS'
        jmp L1>
    Else_If D$SavingExtension = '.DLL'
L1:     On D$RelocSectionSize > 8, call 'KERNEL32.WriteFile' D$DestinationHandle,
                                   D$Relocation, D$FileAlignedRelocationSize,
                                   NumberOfReadBytes, 0
    End_If

    call 'KERNEL32.WriteFile' D$DestinationHandle, D$SrcEditor.SourceStart, D$SrcEditor.SourceLen, NumberOfReadBytes, 0
    call 'KERNEL32.CloseHandle' D$DestinationHandle | mov D$DestinationHandle 0

    On D$SavingExtension = '.SYS', call WriteSysFile
ret


SaveBookMarks:
    mov edi DestinationFile, ecx 0-1, al 0 | repne scasb
    While B$edi <> '.'
        dec edi
    End_While

    push D$edi, edi
        mov eax '.BKM' | stosd

        call OpenDestinationFile

        mov edi D$BookMarks, al 0, ecx 0-1
L0:     repne scasb | cmp B$edi 0 | ja L0<
        sub edi D$BookMarks | inc edi                    ; edi = lenght.

        call 'KERNEL32.WriteFile'  D$DestinationHandle, D$BookMarks, edi,
                                   NumberOfReadBytes, 0

        call 'KERNEL32.CloseHandle' D$DestinationHandle | mov D$DestinationHandle 0
    pop edi, D$edi
ret



[FILETYPE_GUI 0]
[FILETYPE_CONSOLE 1]
[FILETYPE_DLL 2]
[FILETYPE_ASM 3]
[FILETYPE_DRIVER 4]
[FILETYPE_SCREENSAVER 5]
[FILETYPE_USER_DEFINED 6]

[SaveFileType: D$ FILETYPE_GUI] ; default is  gui
[UserExtension: D$ 0]

Proc StoreChoosenName:
    Arguments @pFullFileNamePath, @pOutFileName


    mov edi D@pOutFileName
    call 'RosMem.ZeroMemory' edi, &MAX_PATH

    C_call 'FastCRT.FormatStr' edi, {'%s', 0}, D@pFullFileNamePath
    add edi eax
    Do
        dec edi
    Loop_Until B$edi = '.'
    mov eax D$edi
    mov B$edi 0

    or eax 020202000
    .If eax = '.exe'
        move D$SavingExtension D$ExeExtension
        mov D$SaveFileType FILETYPE_GUI ; default mode is a gui untill the user change it on "Output" format menu
    .Else_If eax = '.scr'
        move D$SavingExtension D$ScrExtension
        mov D$SaveFileType FILETYPE_SCREENSAVER
    .Else_If eax = '.asm'
        move D$SavingExtension D$ExeExtension
        mov D$SaveFileType FILETYPE_ASM
    .Else_If_Or eax = '.dll',  eax = '.wll',  eax = '.vdf',  eax = '.ocx'
        move D$SavingExtension D$DLLExtension
        mov D$SaveFileType FILETYPE_DLL
    .Else_If_Or eax = '.sys', eax = '.vxd', eax = '.drv'
        move D$SavingExtension D$SysExtension
        mov D$SaveFileType FILETYPE_DRIVER
    .Else
       ; hexxxprint 088888
       mov D$SavingExtension eax
       mov D$SaveFileType FILETYPE_USER_DEFINED
    .End_If

    mov D$UserExtension eax

EndP

______________________________________________________________________________________________________________________________

[SavingExtension: '.EXE'    ExeExtension: '.EXE'    ScrExtension: '.SCR'
 DLLExtension: '.DLL'       SysExtension: '.SYS']

; UserExtension
Proc SetExeSavingName:
    Arguments @Input, @Output, @pUserExt
    Uses edi, esi, ecx

    mov edi D@Output
    mov ecx 262, al 0 | rep stosb
    mov edi D@Output, esi D@Input
    If B$esi = 0
        mov ax W$DefaultFileName | stosw | jmp L9>
    End_If

L0:
    lodsb | cmp al 0 | je L9>
        stosb | jmp L0<
L9:

    call LowerCase_Ex D@pUserExt, 4
    mov eax D@pUserExt | mov eax D$eax
    stosd
    mov B$edi 0

EndP
______________________________________________________________________________________________________________________________

; UserExtension
SetSysSourceSavingName:
    mov edi DestinationFile, ecx 262, al 0 | rep stosb
    mov edi DestinationFile, esi MainName
    If B$esi = 0
        mov ax W$DefaultFileName | stosw | jmp L9>
    End_If
L0: lodsb | cmp al 0 | je L8>
        stosb | jmp L0<

L8: On W$edi-6 <> 'So', jmp L8>

    If D$edi-4 = 'urce'
        mov B$esi-7 0 | jmp L9> ; Guga. Fix this 18/07/2018
    End_If

L8: mov D$edi 'Sour', W$edi+4 'ce' | add edi 6

L9: mov eax D$SavingExtension | or eax 020202000 | stosd ; convert extention to lowercase
    mov B$edi 0
ret
______________________________________________________________________________________________________________________________

[DefaultFileName: 'PE.', 0]


; Revue: Does not work if the Path contains some '.' Period in a Folder Name (!!!!)....

[FullPartName: B$ ? #&MAXPATH]

SetAsmSavingName:
    mov edi DestinationFile, ecx 262, al 0 | rep stosb

    If B$WeAreSavingPart = &TRUE
        mov esi MainName, edi FullPartName, ecx &MAXPATH | rep movsb | dec edi

        While B$edi = 0 | dec edi | End_While
L0:     cmp B$edi '\' | je L1>
        cmp B$edi ':' | je L1>
            dec edi | jmp L0<

L1:     inc edi
        mov esi PartName
        While B$esi > 0 | movsb | End_While | movsb

        mov esi FullPartName

    Else
        mov esi MainName

    End_If

    mov edi DestinationFile

    If B$esi = 0
        mov ax W$DefaultFileName | stosw | jmp L9>
    End_If

L0: lodsb | cmp al 0 | je L9>
           ; cmp al '.' | je L9>
      stosb | jmp L0<

L9: On B$edi-4 = '.', sub esi 4  ; (RosAsm outputs are always with 3 Chars Extensions).

    mov eax '.asm' | stosd
ret

________________________________________________________________________________________
________________________________________________________________________________________

Stoped_Here:

____________________________________________________________________________________________
____________________________________________________________________________________________


;;
Due to the way the Expression Parser replaces Real by 'D$' / 'Q$' Hexa, all the
Components of a Data set with Real Expressions have to be given with a size marker.
The checking operations are repeatedly splitted for speed purpose.

See: ExpressionParser
;;

; To be reviewed entirely. There is something out of logic at "L1":
Proc CheckBracketExpression:
    Arguments @InputInstruction, @InputLimit
    Uses esi, ebx, eax

    mov esi D@InputInstruction
    ; Is there any Parenthesis???
    xor ebx ebx
    While esi < D@InputLimit
        .If B$esi = MemMarker
            mov bl B$esi-2 | and bl EQUATES_AND_MACRO_DONE_FLAG;00_0111_1111
        .Else_If B$esi = OpenSign
            If_Or bl = 'F', bl = 'R'
                call CheckRealExpressionInBracket D@InputInstruction, D@InputLimit
                ExitP
            End_If
        .End_If
        inc esi
    End_While

EndP
________________________________________________________________________________________________________________

; OK, OpenSign plus Real Marker inside >>> Want SizeMarkers everywhere. Not
; 'everywhere', in fact, but before and after the Expression... :

Proc CheckRealExpressionInBracket:
    Arguments @InputInstruction, @InputLimit
    Local @CurTxtPos
    Uses esi

    mov esi D@InputInstruction
    .While esi < D@InputLimit
        ..If B$esi = OpenSign
            ; MemMarker wanted before Real Expression:
            .If B$esi-1 <> numSign
                If B$esi-1 <> MemMarker
                    error D$MarkerBeforePtr
                End_If
            .End_If

            mov eax 1
            While eax <> 0
                inc esi
                If B$esi = OpenSign
                    inc eax
                Else_If B$esi = CloseSign
                    dec eax
                End_If
                On B$esi = CloseBracket, error D$ParenthesisPtr
                On B$esi = CloseVirtual, error D$ParenthesisPtr
            End_While

            ; Now, ebx at the end of Expression. CloseBracket >>> OK:
            On B$esi+1 = CloseBracket, ExitP
            On B$esi+1 = CloseVirtual, ExitP

            inc esi | On B$esi > Separators, error D$MarkerAfterPtr

            mov D@CurTxtPos esi
            inc esi
            While B$esi > PartEnds
                inc esi
            End_While
            .If B$esi = ColonSign
                If B$esi+2 <> MemMarker
                    error D$MarkerAfterPtr
                End_If
                ;On B$esi+2 <> MemMarker, error D$MarkerAfterPtr
            .Else_If B$esi <> MemMarker
                Error D$MarkerAfterPtr
            .End_If
            mov esi D@CurTxtPos
        ..Else
            inc esi ; was not here. It was below, without the else. But it does not seems any reason
        ..End_If

    .End_While

EndP

________________________________________________________________________________________________________________

[ExpressionA: ? ExpressionB: ?]
[ExpressionALimitSize: D$ 0]
[ExpressionBLimitSize: D$ 0]

[EXPRESSION_BUFFER_LIMIT PAGESIZE] ; PAGESIZE

Proc InitExpressionBuffers:

    mov eax EXPRESSION_BUFFER_LIMIT | add eax (2048*2)
    call 'RosMem.VMemAlloc' ExpressionA, eax
    mov D$ExpressionALimitSize EXPRESSION_BUFFER_LIMIT

    mov eax EXPRESSION_BUFFER_LIMIT | add eax (2048*2)
    call 'RosMem.VMemAlloc' ExpressionB, eax
    mov D$ExpressionBLimitSize EXPRESSION_BUFFER_LIMIT

EndP
________________________________________________________________________________________________________________

; Main parsing of one Expression. Calls for storage (in Binary) and for re-write after
; computation, from the more inside level to first one:

[OP_TYPE_OR 0]
[OP_TYPE_XOR 1]
[OP_TYPE_SHL 2]
[OP_TYPE_SHR 3]
[OP_TYPE_AND 4]
[OP_TYPE_NOT 5]
[OP_TYPE_ADD 6]
[OP_TYPE_SUB 7]
[OP_TYPE_MUL 8]
[OP_TYPE_DIV 9]
[OP_TYPE_OPEN_SIGN 10]
[OP_TYPE_NEG 11]
[OP_TYPE_MOD 12]

[ExpressionResult: ? ?]
[Operator: ?]
; pInputExpression = ExpressionA
; @pOutputExpression = ExpressionB

; Solve expressions inside an equate and replace with the compressed string.
; All registers must be preserved for the calling routine.
;   edx -> Start of expression
;   edi -> End of expression
;   ebx -> Number of bracket pairs '(...)'
;   (1+((2 shl 3)*0010011))
;   ^                      ^
;  edx     ebx=3          edi
; return in eax the lenght of the new expression

Proc ComputeExpression:
    Arguments @SrcExpressionEnd, @SrcExpressionStart, @OpenSignCount, @pInputExpression, @pOutputExpression
    Local @OperatorType, @CurOpenSign, @InputExpression, @OutputExpression
    Structure @ExpressionResult 8, @ExpressionResult.dwLowValueDis 0, @ExpressionResult.dwHighValueDis 4
    Uses esi, ecx, edi, edx, ebx

    mov eax D@pInputExpression | mov ecx D$eax | mov D@InputExpression ecx
    mov eax D@pOutputExpression | mov ecx D$eax | mov D@OutputExpression ecx
    mov eax D@OpenSignCount | mov D@OpenSignCount eax
    mov esi D@SrcExpressionEnd | mov ecx esi

    ;mov eax D@InPutInstr | mov ecx D$eax;.mov ecx esi
    ; copy the Expression to 'ExpressionA'.
    mov esi D@SrcExpressionStart
    mov edi D@InputExpression;D$ExpressionA
    dec esi | sub ecx esi; | rep movsb
    ;mov al 0 | stosb
    call 'RosMem.FastMemcpy' edi, esi, ecx | mov D$edi+ecx  0

    ..Do
        mov D@ExpressionResult.dwLowValueDis 0
        mov D@ExpressionResult.dwHighValueDis 0
        mov D@OperatorType OP_TYPE_OPEN_SIGN
        mov eax D@pInputExpression | mov esi D$eax
        mov eax D@pOutputExpression | mov edi D$eax | mov D@OutputExpression edi

        ;mov esi D$ExpressionA, edi D$ExpressionB
        mov edx 0
        mov ebx D@OpenSignCount
;L1:
        .Do
            While B$esi = OpenSign
                movsb
            End_While
            ;lodsb | stosb | cmp al OpenSign | jne L1<
            ;call CopyStatementEx esi, edi, OpenSign | add esi eax | add edi eax
            dec ebx; | jnz L1<
        .Loop_Until ebx = 0

        mov eax D@OutputExpression | add eax D$ExpressionBLimitSize
        If edi > eax
            call ExtendTableMemory D@pInputExpression, &NULL, ExpressionALimitSize
            call ExtendTableMemory D@pOutputExpression, &NULL, ExpressionBLimitSize
        End_If

        .Do
            On B$esi = Space, inc esi
            mov eax D$esi | and al 00_0111_1111     ; clear possible 'Done Flag'.
            ..If al >= 'A'
                .If ax = 'OR'
                    mov D@OperatorType OP_TYPE_OR | add esi 2 | On B$esi = Space, inc esi
                .Else_If_And ax = 'XO', B$esi+2 = 'R'
                    mov D@OperatorType OP_TYPE_XOR | add esi 3 | On B$esi = Space, inc esi
                .Else_If_And al = 'S', W$esi+1 = 'HL'
                    mov D@OperatorType OP_TYPE_SHL | add esi 3 | On B$esi = Space, inc esi
                .Else_If_And al = 'S', W$esi+1 = 'HR'
                    mov D@OperatorType OP_TYPE_SHR | add esi 3 | On B$esi = Space, inc esi
                .Else_If_And ax = 'AN', B$esi+2 = 'D'
                    mov D@OperatorType OP_TYPE_AND | add esi 3 | On B$esi = Space, inc esi
                .Else_If_And ax = 'NO', B$esi+2 = 'T'
                    mov D@OperatorType OP_TYPE_NOT | add esi 3 | On B$esi = Space, inc esi
                    ; see also how to perform modulus as described in: https://masm32.com/board/index.php?topic=1792.0
                    ; https://www.tutorialspoint.com/cprogramming/c_operators.htm
                    ; https://www.google.com/search?client=firefox-b-d&q=what+is+this+%25+sign+in+C+%3F+
                    ; also implement neg NOT - Reverse each bit of operand. NEG - Make operand negative (two's complement). Actually it reverses each bit of operand and then adds 1 to it. For example 5 will become -5, and -2 will become 2.
                .Else
                    xor eax eax ; error
                    ExitP
                .End_If

            ..Else_If al = AddSign

                mov D@OperatorType OP_TYPE_ADD | inc esi

            ..Else_If al = SubSign

                mov D@OperatorType OP_TYPE_SUB | inc esi

            ..Else_If al = MulSign

                mov D@OperatorType OP_TYPE_MUL | inc esi

            ..Else_If al = DivSign

                mov D@OperatorType OP_TYPE_DIV | inc esi

            ..Else_If al = OpenSign

                mov D@OperatorType OP_TYPE_OPEN_SIGN | inc esi

            ..Else_If al < '0'

                movzx eax al
                mov D@OperatorType eax | inc esi

            ..Else_If al <= '9'
                ;push ebx
                If ax = '00'
                    call TranslateBinary
                Else_If al = '0'
                    call TranslateHexa
                Else
                    and B$esi 00_0111_1111
                    call TranslateDecimal
                End_If
                dec esi
                call StoreOnExpression D@OperatorType, eax, edx, D@ExpressionResult
            ..Else
                xor eax eax ; error
                ExitP
            ..End_If

        .Loop_Until B$esi-1 = CloseSign
        On D@ExpressionResult.dwHighValueDis > 0, error D$TooMuchExpressionPtr
        ;On edx > 0, error D$TooMuchExpressionPtr
        call ReWriteExpression D@pInputExpression, D@pOutputExpression, D@ExpressionResult.dwLowValueDis, D@OpenSignCount
        ;dec ebx
        dec D@OpenSignCount
    ..Loop_Until D@OpenSignCount = 0

;L9:

EndP

;[ExpressionReal: R$ ?    RealExpressionResult: R$ ?]
;[NegativeMember: ?]

;;

Guga note on 18/04/2017

 "NegativeMember" make absolutelly no sense !!!!. BUT....Removing here will cause error when compiling things like: 

[FloatOne_255: R$ (1/255)]
[FloatOne_255a: F$ (1/255)]

fld R$FloatOne_255


That´ why i simply replace it to the [Expressionreal: R$ data array. making it be an extra data after RealExpressionResult

Need to review the full code that uses ExpressionReal and RealExpressionResult, because this extra NegativeMember is of no use

Need imediatelly to review
ComputeRealExpression
StoreOnRealExpression
ReWriteRealExpression

;;

[ExpressionReal: R$ ?    RealExpressionResult: R$ ?
 NegativeMember: ?]

; pInputExpression = ExpressionA
; @pOutputExpression = ExpressionB
Proc ComputeRealExpression:
    Arguments @InPutInstr, @SrcExpressionStart, @OpenSignCount, @pInputExpression, @pOutputExpression
    Local @iCount, @InputExpression, @OperatorType
    Structure @ExpressionResult 8, @ExpressionResult.dwLowValueDis 0, @ExpressionResult.dwHighValueDis 4
    Uses esi, ebx, ecx, edx

    mov ebx D@OpenSignCount
    mov D@iCount ebx

    On ebx > 1, error D$RealNotationPtr

;    push esi
    mov esi D@InPutInstr
    mov ecx esi
    mov esi D@SrcExpressionStart
    mov eax D@pInputExpression | mov edi D$eax | mov D@InputExpression edi;edi D$ExpressionA

    dec esi | sub ecx esi ;| rep movsb          ; copy the Expression to 'ExpressionA'.
    ; Since the Expression parser has moved in between the Equates and Macros jobs, we have to mask out the Byte HighBit (Done Flag):
    Do
        movsb | and B$edi-1 EQUATES_AND_MACRO_DONE_FLAG;00_0111_1111
        dec ecx
    Loop_Until ecx = 0
    mov B$edi 0 | inc edi

    ..Do

        mov D@ExpressionResult.dwLowValueDis 0
        mov D@ExpressionResult.dwHighValueDis 0
        mov D@OperatorType OP_TYPE_OPEN_SIGN;OpenSign
        mov eax D@pInputExpression | mov esi D$eax
        mov eax D@pOutputExpression | mov edi D$eax
        mov edx 0

        ; updated in 14/08/2024 Added 3rd parameter OpenSign in CopyStatementEx function below
        mov ebx D@OpenSignCount
        .Do
            call CopyStatementEx esi, edi, OpenSign | add esi eax | add edi eax
            dec ebx
        .Loop_Until ebx = 0

        .Do

            On B$esi = Space, inc esi

            .If B$esi = AddSign
                mov D@OperatorType OP_TYPE_ADD | inc esi
            .Else_If B$esi = SubSign
                mov D@OperatorType OP_TYPE_SUB | inc esi
            .Else_If B$esi = MulSign
                mov D@OperatorType OP_TYPE_MUL | inc esi
            .Else_If B$esi = DivSign
                mov D@OperatorType OP_TYPE_DIV | inc esi
            .Else_If B$esi = OpenSign
                mov D@OperatorType OP_TYPE_OPEN_SIGN | inc esi
            .Else_If B$esi < '0'
                movzx eax B$esi
                mov D@OperatorType eax | inc esi
            .Else_If B$esi <= '9'
                mov edi ExpressionReal
                ; Result in ST0
                call Assembler_atof
                dec esi
                call StoreOnRealExpression D@OperatorType, D$RealHexaSize, D@ExpressionResult;RealExpressionResult
            .Else
                error D$RealNotationPtr
            .End_If

        .Loop_Until B$esi = CloseSign
        call ReWriteRealExpression D@pInputExpression, D@pOutputExpression
        dec D@iCount
    ..Loop_Until D@iCount = 0

EndP


 ; this make absolutelly no sense !!!!. BUT....Removing here will cause error when compiling things like:
;;
[FloatOne_255: R$ (1/255)]
[FloatOne_255a: F$ (1/255)]

fld R$FloatOne_255
;;

;[NegativeMember: ?]

Proc StoreOnExpression:
    Arguments @OperatorType, @dwLowValue, @dwHighValue, @pExpressionResult
    Uses eax, edx, ecx, edi

    mov eax D@dwLowValue
    mov edx D@dwHighValue
    mov edi D@pExpressionResult

    ..If D@OperatorType = OP_TYPE_OR
        or D$edi+4 edx | or D$edi eax
    ..Else_If D@OperatorType = OP_TYPE_XOR
        xor D$edi+4 edx | xor D$edi eax
    ..Else_If D@OperatorType = OP_TYPE_SHL
        On edx > 0, error D$ExpressionSHRPtr
        On eax > 0FF, error D$ExpressionSHRPtr
        mov cl al
        shl D$edi+4 cl
        shl D$edi cl | adc D$edi+4 0
    ..Else_If D@OperatorType = OP_TYPE_SHR
        On edx > 0, error D$ExpressionSHRPtr
        On eax > 0FF, error D$ExpressionSHRPtr
        mov cl al
        shr D$edi cl
        shr D$edi+4 cl | adc D$edi 0
    ..Else_If D@OperatorType = OP_TYPE_AND
        and D$edi+4 edx | and D$edi eax
    ..Else_If D@OperatorType = OP_TYPE_NOT
        On D$edi > 0, error D$ExpressionNOTPtr
        On edx > 0, error D$ExpressionNOTPtr
        not eax | mov D$edi eax
    ..Else_If D@OperatorType = OP_TYPE_ADD
        add D$edi+4 edx | add D$edi eax
    ..Else_If D@OperatorType = OP_TYPE_SUB
        sub D$edi+4 edx | sub D$edi eax
    ..Else_If D@OperatorType = OP_TYPE_MUL
        On edx > 0, error D$TooMuchExpressionPtr
        On D$edi+4 > 0, error D$TooMuchExpressionPtr
        mov ecx eax | mov eax D$edi
        mul ecx | mov D$edi+4 edx | mov D$edi eax
    ..Else_If D@OperatorType = OP_TYPE_DIV
        ; need an error check for division by zero
        mov ecx eax, eax D$edi, edx D$edi+4
        div ecx | mov edx 0
        mov D$edi+4 0 | mov D$edi eax
    ..Else_If D@OperatorType = OP_TYPE_OPEN_SIGN
        mov D$edi+4 edx | mov D$edi eax
    ..Else
        error D$ExpressionSignPtr
    ..End_If

EndP


; The result of new computed Value is in ST0.

[TempoReal: Q$ ?]

Proc StoreOnRealExpression:
    Arguments @OperatorType, @RealHexaSize, @pExpressionResult
    Uses edi

    mov edi D@pExpressionResult
    ..If D@RealHexaSize = 8
        fstp F$TempoReal | fld F$edi
        .If D@OperatorType = OP_TYPE_ADD
            fadd F$TempoReal
        .Else_If D@OperatorType = OP_TYPE_SUB
            fsub F$TempoReal
        .Else_If D@OperatorType = OP_TYPE_MUL
            fmul F$TempoReal
        .Else_If D@OperatorType = OP_TYPE_DIV
            fdiv F$TempoReal
        .Else_If D@OperatorType = OP_TYPE_OPEN_SIGN
            fld F$TempoReal
        .Else
            error D$RealNotationPtr
        .End_If
        fstp F$edi
    ..Else
        fstp R$TempoReal | fld R$edi
        .If D@OperatorType = OP_TYPE_ADD
            fadd R$TempoReal
        .Else_If D@OperatorType = OP_TYPE_SUB
            fsub R$TempoReal
        .Else_If D@OperatorType = OP_TYPE_MUL
            fmul R$TempoReal
        .Else_If D@OperatorType = OP_TYPE_DIV
            fdiv R$TempoReal
        .Else_If D@OperatorType = OP_TYPE_OPEN_SIGN
            fld R$TempoReal
        .Else
            error D$RealNotationPtr
        .End_If
        fstp R$edi
    ..End_If

EndP

;[StartOfHexaExpression: ?]
; formatstr

; return in eax the lenght of the new expression
Proc ReWriteExpression:
    Arguments @pInputExpression, @pOutputExpression, @ExpressionResult, @BracketPairCount
    Local @StartOfHexaExpression, @StartOutput
    Uses ebx, ecx, esi, edi

    mov eax D@pInputExpression | mov esi D$eax
    mov eax D@pOutputExpression | mov edi D$eax | mov D@StartOutput edi
    mov ebx D@BracketPairCount
    .Do
        While B$esi = OpenSign
            movsb
        End_While
        dec ebx
    .Loop_Until ebx = 0

    dec edi                                         ; skip first '('.

    call dwtoHex_Ex2 D@ExpressionResult, edi, &TRUE
    add edi eax

    While B$esi-1 <> CloseSign
        inc esi                                     ; jmp over resolved part.
    End_While

    If B$esi > PartEnds
        mov al Space | stosb
    End_If


    ; no longer needed
    .If B$esi-1 > 0
        While B$esi-1 > 0
            movsb                       ; recopy remainder of expression.
        End_While
        dec edi
    .End_If

    sub edi D@StartOutput
    call ExchangPointers D@pInputExpression, D@pOutputExpression
    mov eax edi

EndP

[StartOfHexaExpression: D$ 0]

Proc ReWriteRealExpression:
    Arguments @InputExpressA, @OutputExpressB
    Uses ebx
;    push ebx
       ; On edx > 0, error TooMuchExpression ; ??????!!!!!!......
       mov esi D@InputExpressA
       mov edi D@OutputExpressB
        mov esi D$ExpressionA, edi D$ExpressionB

L1:     lodsb | stosb | cmp al OpenSign | jne L1<
                dec ebx | jnz L1<
        dec edi                                         ; skip first '('.

        mov ecx D$RealHexaSize, B$StartOfHexaExpression &TRUE

        If ecx = 16
            mov ebx D$RealExpressionResult+4
        Else
            mov ebx D$RealExpressionResult
        End_If

L0:     mov eax ebx | and eax 0_F000_0000 | shr eax 28
        add al '0' | On al > '9', add al 7
        shl ebx 4
        .If B$StartOfHexaExpression = &TRUE
            If al > '0'
                mov B$StartOfHexaExpression &FALSE
                mov B$edi '0' | inc edi
            End_If
        .End_If
        On ecx = 9, mov ebx D$RealExpressionResult
        On B$StartOfHexaExpression = &FALSE, stosb | loop L0<

        If B$StartOfHexaExpression = &TRUE              ; Case of result = 0
            mov B$edi '0' | inc edi
        End_If

        While B$esi-1 <> CloseSign
            inc esi                                     ; jmp over resolved part.
        End_While

        If B$esi > PartEnds
            mov al Space | stosb
        End_If

        While B$esi-1 > 0
            movsb                                       ; recopy remainder of expression.
        End_While
        Exchange D$ExpressionA D$ExpressionB
        Exchange D$ExpressionALimitSize D$ExpressionBLimitSize;ExpressionBLimit
;    pop ebx

EndP

; True final result rewrite in source:

Proc WriteExpresionResult:
    Uses esi
    ;push esi

    mov edi D$StartOfDestinationExpression, esi D$ExpressionA
    ; (Expression 'A' and not 'B' as source, because they are switched after each pass).
    ; SourceCleaner may leave one more SpAce when ",(" encounted >>> to review.
    .If B$edi-1 <> Space
        If B$edi-1 > NoSpaceAfterThis
            ; mov al Space | stosb
        End_If
    .End_If

    While B$esi > 0
        movsb
    End_While
;;
   ; For Analyzes:
  
        push edi
            mov B$edi 0
            mov edi D$StartOfDestinationExpression
            sub edi 3
            howme edi
            exprint D$edi
        pop edi
;;
    ;pop esi

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

;;
 Routines for adressing the lists used for data, data labels and code labels
 three main tables are used:
                              DataList, LabelList, CodeRef.
 DataList is a simple list of double words values. LabelList is a index for DataList
 (set of couples of name / adress pointing to DataList). CodeRef is an index
 (same couples structure), pointing to code symbols evocation (offset in code).

 The two index tables are sets of fields like this:
                             ...|MySymbol|000024A0...|...

 Tables will begin with a dWord for the size in bytes. (of little use)


 Filling certain heads words with zeros is usefull in case of error search
;;

;[ListsLength: ?]


;;
    LabelList need review. It can be found here: FixTableSizes
    
    It is, in fact:
    [LabelList:
     LabelList.Size: D$ 0 ; Size of label list as found in FixTableSizes
     LabelList.Separator: B$ 0] ; Token separator. EOI found on label list
    
    ; immediatelly followed a array of Structure  as found in StoreCodeLabel

    [LabelList.Name: B$ "guga", EOI ; String name ending with a EOI instead of zero
     Labeloffset: D$ 0 ; offset of the label
     FlagType: B$ 0 ; CodeLabelFlag, DataLabelFlag, DoneFlag
     LabelEnding: B$ EOI ; Ending value marker for our array

    StoreCodeLabel
    BuildPlainLabelList
    FillLabelList
    InitLabelListScanDwordPointer
    
;;

[LabelList.LenDis 0
 LabelList.SeparatorDis 4]

[Size_Of_LabelList 5]

[LabelContent.OffsetDis 0
 LabelContent.FlagTypeDis 4
 LabelContent.LabelEndingDis 5]

[Size_of_LabelContent 6]

[LabelList.LenghtDis 0
 LabelList.StartFlagDis 4]

[Size_Of_LabelListStart 5]
;;
[EquateListItem.DataPtrDis 0
 EquateListItem.DataSizeDis 4
 EquateListItem.DoneFlagDis 8
 EquateListItem.EndFlagDis 9]

[Size_Of_EquateListItem 10]
;;

;;
  None of these tables should be greater than stripLen.
  For a big file like RosAsm source, it makes about 3 Mo. for the 11 tables together could be much shorter, if any problem, mainly for last 4 tables.
  
  Though, because of Macros possibly creating Data Labels, for example, it is possible to overflow easily, particulary on very small files. So one Page is
  added to these Allocations.
  
  Also 'ListsLength', that is used in 'G'etFromQwordCheckSum' for controling the matching of a scanned Name with its proper List, must be aligned on its final
  - and not so predictable - size (Align_On 01000).
;;

;;
[LabelList: D$ 0
 EquateList: D$ 0
 MacroList: D$ 0
 MacroEquTxtData: D$ 0]
;;

Proc InitIndex1:
    Arguments @InputSrcLenght, @pStatementTblData
    Local @SourceSize
    Uses edi

    mov eax D@InputSrcLenght
    add eax PAGESIZE | mov D@SourceSize eax
    mov edi D@pStatementTblData
    mov eax D$edi+StatementTbl.Macros.CountDis

    ;.move D$ListsLength D@SourceSize | Align_On PAGESIZE D$ListsLength

    call 'RosMem.VMemAlloc' LabelList, D@SourceSize
    mov edi D$LabelList
    mov D$edi+LabelList.LenghtDis 0
    mov B$edi+LabelList.StartFlagDis EOI
    add edi Size_Of_LabelList | mov D$LabelListPtr edi
;    mov edi D$LabelList | mov eax 0 | stosd
;    mov al EOI | stosb | mov D$LabelListPtr edi
    mov eax D@SourceSize | sub eax TABLES_SECURITY | mov D$LabelListSize eax

    call 'RosMem.VMemAlloc' EquateList, D@SourceSize
    mov edi D$EquateList
    mov D$edi+EquateList.LenghtDis 0
    mov B$edi+EquateList.StartFlagDis EOI
    mov eax D@SourceSize | sub eax TABLES_SECURITY | mov D$EquateListSize eax

;;
    call 'RosMem.VMemFree' D$EquateSubstitutes | mov D$EquateSubstitutes 0
    call 'RosMem.VMemAlloc' EquateSubstitutes, D@SourceSize
    mov edi D$EquateSubstitutes | mov D$EquateSubstitutesPtr edi
    add edi D@SourceSize | sub edi TABLES_SECURITY
    mov D$EquateSubstitutesLimit edi
    ;move D$LastEquateList D$EquateList
;;

    call 'RosMem.VMemAlloc' MacroList, D@SourceSize
    mov edi D$MacroList
    mov D$edi+MacroList.LenghtDis 0
    mov D$edi+MacroList.StartFlagDis EOI
    mov eax D@SourceSize | sub eax TABLES_SECURITY | mov D$MacroListSize eax

    call 'RosMem.VMemAlloc' MacroEquTxtData, D@SourceSize
    move D$MacroEquTxtDataPtr D$MacroEquTxtData
    mov eax D@SourceSize | sub eax TABLES_SECURITY | mov D$MacroDataSize eax

EndP

;;
[Relocation: D$ 0
 ApiListA: D$ 0
 ApiListB: D$ 0
 DllList: D$ 0]
;;

Proc InitIndex2:
    Arguments @InputLenght

    ; Don't supress reloc table: Pointers needed for setting of other values:
    call 'RosMem.VMemAlloc' Relocation, D@InputLenght | move D$RelocationPtr D$Relocation
    call 'RosMem.VMemAlloc' ApiListA, D@InputLenght | move D$ApiListAPtr D$ApiListA
    call 'RosMem.VMemAlloc' ApiListB, D@InputLenght | move D$ApiListBPtr D$ApiListB
    call 'RosMem.VMemAlloc' DllList, D@InputLenght | move D$DllListPtr D$DllList

EndP

Proc InitIndex3:

    call 'RosMem.VMemFree' D$DllList | mov D$DllList 0
    call 'RosMem.VMemFree' D$ApiListB | mov D$ApiListB 0
    call 'RosMem.VMemFree' D$ApiListA | mov D$ApiListA 0

    call 'RosMem.VMemAlloc' CodeRef, D$StripLen

    mov edi D$CodeRef | mov eax 0 | stosd
    mov al EOI | stosb | mov D$CodeRefPtr edi

    call 'RosMem.VMemAlloc' DataRef, D$StripLen
    mov edi D$DataRef | mov eax 0 | stosd
    mov al EOI | stosb | mov D$DataRefPtr edi
    ;mov eax D$StripLen | add eax D$DataRef | sub eax TABLES_SECURITY | mov D$DataRefLimit eax ; DataRefSize
    mov eax D$StripLen | sub eax TABLES_SECURITY | mov D$DataRefSize eax

EndP
 ________________________________________________________________________________________
 ________________________________________________________________________________________
;;
 analyze of data declarations and macros (+ equates)

 Macros and equates bodies are all stored in MacroData. MacroList and EquateList
 could also be only one table, but i choose to separate them because i wanted to
 alternate the two replacement routines (see ReplaceEquatesAndMacros) for flow
 control (source goes forth and back between CodeSourceA and CodeSourceB) and
 because i wanted equate to be replaced in macro statement 'before' expanding job
 Third reason: A macro is always first word of a line / equates may be anywhere
 in a line; so, the job is different.
 ________________________________________________________________________________________

 MacroList looks  ....|name|dWord1 dWord2 Byte|....
                            dWord1 = adress in MacroData
                                  dWord2 = lenght of statement(s)
                                         byte is set to 0 when storing
 This byte is not for expanding control. It is only for end user can check if unsused
 macro are in his source file (The "Unused Symbols" thingie in the Statistics)

 EquateList looks the same.

 MacroData is a simple text list of what is to replace equates and macros without
 any separators.

 EquateList:
 MacroList:         ; storage of macros and equates ...|name|adr/len/flag|...
 MacroData:         ; raugh storage of macros and equates body(no lenght as first word)
;;
 _______________________________________________________________________________________

;[LoadAndClear | lodsb | mov B$esi-1 0]
 _______________________________________________________________________________________

; MacroList begin with a Dword for lenght of table followed by macro items.
 _______________________________________________________________________________________

;;
    ; Review this later
; also seee HalfOOA5a.exe
;Example that gives an error is:    
    
[Guga 8+2]

[SizeOf_Integer         4
 SizeOf_Pointer         4
 SizeOf_CallBack        4
 SizeOf_OwnerID         4
 SizeOf_Word            2
 SizeOf_DWord           4
 SizeOf_int64           8
 SizeOf_StyleFlags      4
 SizeOf_StateFlags      4
 SizeOf_Handle          4
 SizeOf_Brush           4
 SizeOf_Double          8
 SizeOf_ColorRef        4
 SizeOf_VirtualMethod   SizeOf_Pointer
 SizeOf_AlignMent       SizeOf_Dword
 SizeOf_WindowPointer   SizeOf_Pointer


 Point.X                0
 Point.Y                4
 ________________________

 SizeOf_Point           8

 Rect.Left             0
 Rect.Top              4
 Rect.Right            8
 Rect.Bottom           12
 _________________________

 SizeOf_Rect           16]
 
 [iMemObject.Next                0
  iMemObject.Size                iMemObject.Next       +   SizeOf_Pointer

  _____________________________________________________________________________

  SizeOf_MemoryObject            iMemObject.Size       +   SizeOf_DWord]


Main:

ret
    

;;


;;
    StoreEquates
        This function store the equates in the EquateList structure. It is used to store equates in macros, functions etc.
;;

; See also GetStatementTextlenght StoreAllEquates

Proc StoreEquates:
    Arguments @Input, @pEquateLstPtr, @pEquateList, @pEquateListSize, @pMacroData, @pCurMacroDataPtr, @pMacroDataSize
    Local @CurInput, @BodyEquateSize, @EquateListEnd, @CurEquateLstPtr, @DataLenght, @CurMacroPtr, @MacroEnd,
          @CurDataPtr, @CurEquateItemPtr
    Uses ebx, esi, edi, ecx

    mov esi D@Input | mov B$esi-1 0FF

    mov eax D@pCurMacroDataPtr | mov ebx D$eax | mov D@CurMacroPtr ebx
    mov edi D@pMacroDataSize | mov eax D$edi | add eax ebx | mov D@MacroEnd eax

    mov eax D@pEquateLstPtr | mov edi D$eax | mov D@CurEquateLstPtr edi
    mov eax D@pEquateListSize | mov ebx D$eax
    add ebx edi
    If edi > ebx
        call ExtendTableMemory D@pEquateList, D@pEquateLstPtr, D@pEquateListSize
        mov eax D@pEquateLstPtr | mov edi D$eax | mov D@CurEquateLstPtr edi
    End_If

    ..Do
        ; Start reading the equate name
        call ReadEquateName esi, edi
        add esi eax | mov B$esi 0 | inc esi
        add edi eax | mov B$edi EOI | inc edi

        call SetQwordCheckSum D@CurEquateLstPtr, CheckSumsRecords, PointerToCheckSumsLinkedRecords ; Set checksum for equate
        mov D@CurEquateItemPtr edi

        ; write futur adress of data in EquateList
        mov eax D@CurMacroPtr | mov D@CurDataPtr eax

        ; switch from index to data
        mov edi eax

        mov D@CurInput esi
        ; write equate body in macroData. The equate body is everuthing after the label name untill the last ']'
        .Do
            .If_Or B$esi < Separators, B$esi = Closebracket
                jmp L9>
            .Else_If B$esi = TextSign ; text equate found
                call CopyStatementText esi, edi | add esi eax | add edi eax
                movsb
            .Else_If B$esi = '<' ; Body equate found
                inc esi
                lea eax D@BodyEquateSize
                call StoreBodyEquates esi, edi, eax
                add edi D@BodyEquateSize
                add esi eax
            .Else
                movsb
            .End_If
        .Loop_Until B$esi = Closebracket

L9:

        ; save lasting sign for ending test
        movzx ebx B$esi
        mov eax esi | sub eax D@CurInput
        call 'RosMem.FastZeroMem' D@CurInput, eax ; cleanup the input
        mov B$esi 0 | inc esi

        mov eax edi | sub eax D@CurMacroPtr | mov D@DataLenght eax   ; written data lenght in eax
        mov D@CurMacroPtr edi ; save pointer
        If edi > D@MacroEnd
            lea eax D@CurMacroPtr
            call ExtendTableMemory D@pMacroData, eax, D@pMacroDataSize
            mov eax D@CurMacroPtr | sub eax D@DataLenght | mov D@CurDataPtr eax
        End_If

        mov edi D@CurEquateItemPtr
        mov eax D@CurDataPtr | mov D$edi+EquateListItem.DataPtrDis eax
        mov eax D@DataLenght | mov D$edi+EquateListItem.DataSizeDis eax
        mov B$edi+EquateListItem.DoneFlagDis 0
        mov B$edi+EquateListItem.EndFlagDis EOI
        add edi Size_Of_EquateListItem
        mov D@CurEquateLstPtr edi

        ; one more equate > store again
    ..Loop_Until ebx >= Separators

    mov eax D@pEquateLstPtr | mov D$eax edi ; save current output pointer
    mov eax D@CurMacroPtr | mov edi D@pCurMacroDataPtr | mov D$edi eax
    sub esi D@Input | mov eax esi

EndP

Proc ReadEquateName:
    Arguments @Input, @Output
    Uses esi, edi

    mov esi D@Input
    mov edi D@Output
    call CheckStoredEquates esi, edi
    Do
        movsb | mov B$esi-1 0
        call CheckStoredEquates esi, edi
    Loop_Until B$esi = Space

    mov eax esi | sub eax D@Input ; eax = equate name size

EndP

Proc CheckStoredEquates:
    Arguments @Input, @Output
    Uses esi, edi

    mov esi D@Input
    mov edi D@Output
    .If B$esi = Closebracket
        Error D$MissEquateValPtr
    .Else_If B$esi = ColonSign
        While B$edi-1 <> EOI | dec edi | End_While
        Error D$EquateLabelPtr edi
    .Else_If B$esi < LowSigns
        If B$esi <> space
            error D$MissEquateValPtr
        End_If
    .End_If

EndP

;;
08/09/2023
    Todo: Review this crappy error system later, making it return to the correct pointer without ruining the stack
          Also, see other error cases of checkings of this function.

good examples:
a) [BodyEquate  <  'Some Text' ,  0,  0654,  &NULL  > ]
push BodyEquate

b)  [SomeEquate  <  (24 shl 2) > ]
mov eax SomeEquate

Errors
 [SomeEquate  <  (24 / 2)* (25-3)> ]
  [SomeEquate  <  (24 / 2) (25-3)> ]
   [SomeEquate  <  (24 / 2) > ]
 [SomeEquate  <  (24 / 2)>> ]
  [SomeEquate  <  (24 / 2)>>>>>>> ]
 [SomeEquate  <  (24 >/ 2)> ]
 [SomeEquate  <  24/ 2 ]
  [SomeEquate  <  24/ 2 >]
 
 [SomeEquate  <  (24 >/ 2) ] ; should be an error msg here. but it is returning the correct value


More examples:

[ PRP_DISP_FONTBOX       < (1 shl 17) >
 PRP_EDITING_CONTENT    < (1 shl 16) >    
    IN_EDIT_NAME         2
    IN_EDIT_ONLY_NUMBER  1
    IN_EDIT_ALL          0
]

Main:

ret

;;

Proc StoreBodyEquates:
    Arguments @Input, @Output, @pOutputSize
    Local @CloseCount, @CurEnd, @CurCloseBodyEquate
    Uses esi, edi

    mov esi D@Input
    mov edi D@Output
    mov D@CloseCount 0

    If B$esi = Space; If Space after '>', strip Spaces:
        Do
            inc esi
        Loop_Until B$esi <> space
    End_If

    .Do
        ..If B$esi = TextSign
            ;movsb
            call CopyStatementText esi, edi | add esi eax | add edi eax
            movsb
        ..Else_If B$esi = '<'
            ;error D$TextEquatePtr esi;  error we can´ have more then 1 pair of < and >
            call BodyEquateError D$TextEquatePtr, esi
        ..Else_if B$esi = Closebracket
            ;error D$TextEquatePtr
            call BodyEquateError D$TextEquatePtr, esi
        ..Else_if B$esi = '>'
            inc D@CloseCount
            mov D@CurCloseBodyEquate esi
            ; bypass all spaces after the '>'
            inc esi
            If B$esi = space
                Do
                    inc esi
                Loop_Until B$esi <> space
            End_If
            mov D@CurEnd esi
            .If B$esi <> Closebracket
                If B$esi > Separators ; the ending of a body equate '<' must follow a ']' or other values below Separators (In case we have multiple equates)
                    ;error D$TextEquatePtr
                    call BodyEquateError D$TextEquatePtr, esi
                End_If
            .End_If
            .If B$edi-1 = space
                Do
                    mov B$edi 0 | dec edi
                Loop_Until B$edi <> space
                inc edi
            .End_If
            ; Since we are returning from StoreEquates we need to end exactly at Closebracket
            ; to it be zeroed later and incremented to the proper pointer
            jmp L1>

        ..Else_if B$esi = Closebracket
            ;error D$TextEquatePtr
            call BodyEquateError D$TextEquatePtr, esi
        ..Else
            movsb
        ..End_If
    .Loop_Until B$esi = 0;< separators

L1:
    If D@CloseCount <> 1
        ;error D$TextEquatePtr
        call BodyEquateError D$TextEquatePtr, esi
    End_if

    sub edi D@Output | mov eax edi | mov edi D@pOutputSize | mov D$edi eax
    sub esi D@Input | mov eax esi

EndP

Proc BodyEquateError:
    Arguments @ErrorMessage, @Content

    mov D$WeAreUnfolding &FALSE
    mov esi D@Content
    ;call ViewCookedError

    move D$StatementsPtr D$StatementsTable

    call ViewCookedError2 D@Content, CookedErrorMessage, 20
    mov eax D@ErrorMessage
    jmp OutOnError

EndP

 _______________________________________________________________________________________
; StoreEquates
Proc StoreMacros2:
    Arguments @Input, @pMacroLstPtr, @pMacroList, @pMacroListSize, @pMacroData, @pCurMacroDataPtr, @pMacroDataSize
    Local @CurInput, @BodyEquateSize, @CurMacroListPtr, @DataLenght, @CurMacroPtr, @MacroEnd,
          @CurDataPtr, @CurEquateItemPtr
    Uses ebx, esi, edi

    mov esi D@Input | mov B$esi-1 0FF

    mov eax D@pCurMacroDataPtr | mov ebx D$eax | mov D@CurMacroPtr ebx
    mov edi D@pMacroDataSize | mov eax D$edi | add eax ebx | mov D@MacroEnd eax

    mov eax D@pMacroLstPtr | mov edi D$eax | mov D@CurMacroListPtr edi
    mov eax D@pMacroListSize | mov ebx D$eax
    add ebx edi
    If edi > ebx
        call ExtendTableMemory D@pMacroList, D@pMacroLstPtr, D@pMacroListSize
        mov eax D@pMacroLstPtr | mov edi D$eax | mov D@CurMacroListPtr edi
    End_If

    .Do
        call CheckStoredEquates esi, edi
        Do
            movsb | mov B$esi-1 0
            call CheckStoredEquates esi, edi
        Loop_Until B$esi = Space
        mov B$esi 0 | inc esi
        mov B$edi EOI | inc edi
        call SetQwordCheckSum D@CurMacroListPtr, CheckSumsRecords, PointerToCheckSumsLinkedRecords
        mov D@CurEquateItemPtr edi


        mov eax D@CurMacroPtr | mov D@CurDataPtr eax ; write futur adress of data in Macrolist
        ; switch from index to data
        mov edi eax

        mov D@CurInput esi
        ; write equate body in macroData
        .While B$esi >= Separators
            On B$esi = Closebracket, jmp L9>>
            .If B$esi = TextSign
                call CopyStatementText esi, edi | add esi eax | add edi eax
                movsb
            .Else_If B$esi = '<' ; Body equate found
                inc esi
                lea eax D@BodyEquateSize
                call StoreBodyEquates esi, edi, eax
                add edi D@BodyEquateSize
                add esi eax
            .Else
                movsb
            .End_If
        .End_While
L9:

        ; save lasting sign for ending test
        movzx ebx B$esi
        mov eax esi | sub eax D@CurInput
        call 'RosMem.FastZeroMem' D@CurInput, eax ; cleanup the input
        mov B$esi 0 | inc esi

        mov eax edi | sub eax D@CurMacroPtr | mov D@DataLenght eax   ; written data lenght in eax
        mov D@CurMacroPtr edi ; save pointer
        If edi > D@MacroEnd
            lea eax D@CurMacroPtr
            call ExtendTableMemory D@pMacroData, eax, D@pMacroDataSize
            mov eax D@CurMacroPtr | sub eax D@DataLenght | mov D@CurDataPtr eax
        End_If

        mov edi D@CurEquateItemPtr;CurEquatePtr
        mov eax D@CurDataPtr | mov D$edi+EquateListItem.DataPtrDis eax
        mov eax D@DataLenght | mov D$edi+EquateListItem.DataSizeDis eax
        mov B$edi+EquateListItem.DoneFlagDis 0
        mov B$edi+EquateListItem.EndFlagDis EOI
        add edi Size_Of_EquateListItem
        mov D@CurMacroListPtr edi

        ; one more equate > store again
    .Loop_Until ebx >= Separators

    mov eax D@pMacroLstPtr | mov D$eax edi ; save current output pointer
    mov eax D@CurMacroPtr | mov edi D@pCurMacroDataPtr | mov D$edi eax
    sub esi D@Input | mov eax esi

EndP

Proc StoreMacros:
    Arguments @Input, @pMacroLstPtr, @pMacroList, @pMacroListSize, @pMacroData, @pCurMacroDataPtr, @pMacroDataSize
    Local @CurMacroDataPtr, @CurMacroItemPtr, @MacroEnd, @CurDataPtr, @DataLenght, @CurMacroLstPtr
    Uses edi, esi, ecx, ebx

    mov esi D@Input | mov B$esi-1 0
    mov eax D@pCurMacroDataPtr | mov ebx D$eax | mov D@CurMacroDataPtr ebx
    mov edi D@pMacroDataSize | mov eax D$edi | add eax ebx | mov D@MacroEnd eax

    mov eax D@pMacroLstPtr | mov edi D$eax | mov D@CurMacroLstPtr edi
    mov eax D@pMacroListSize | mov ebx D$eax
    add ebx edi
    If edi > ebx
        call ExtendTableMemory D@pMacroList, D@pMacroLstPtr, D@pMacroListSize
        mov eax D@pMacroLstPtr | mov edi D$eax | mov D@CurMacroLstPtr edi
    End_If

    ; with symbol lenght in ebx
    call GetFullStatementlenght esi

    ; write name in MacroList up to first separator
    Do
        movsb | mov B$esi-1 0
    Loop_Until B$esi = meEOI
    mov B$esi 0 | inc esi
    mov B$edi EOI | inc edi ; no meEOI in MacroList (yes in MacroData)

    call SetQwordCheckSum D@CurMacroLstPtr, CheckSumsRecords, PointerToCheckSumsLinkedRecords

    mov D@CurMacroItemPtr edi

    mov eax D@CurMacroDataPtr | mov D@CurDataPtr eax; write future adress of data in Macrolist

    ; switch EDI from index to data
    mov edi eax
    ; write macro body and loop
    Do
        movsb | mov B$esi-1 0
    Loop_Until B$esi = CloseBracket
    mov B$esi 0 | inc esi

    ; written data lenght in eax
    mov eax edi | sub eax D@CurMacroDataPtr | mov D@DataLenght eax

    mov D@CurMacroDataPtr edi ; save pointer
    If edi > D@MacroEnd
        lea eax D@CurMacroDataPtr
        call ExtendTableMemory D@pMacroData, eax, D@pMacroDataSize
        mov eax D@CurMacroDataPtr | sub eax D@DataLenght | mov D@CurDataPtr eax
    End_If

    mov edi D@CurMacroItemPtr
    mov eax D@CurDataPtr | mov D$edi+MacroListItem.DataPtrDis eax
    mov eax D@DataLenght | mov D$edi+MacroListItem.DataSizeDis eax
    mov B$edi+MacroListItem.DoneFlagDis 0
    mov B$edi+MacroListItem.EndFlagDis EOI
    add edi Size_Of_MacroListItem

    mov eax D@pMacroLstPtr | mov D$eax edi ; save current output pointer
    mov eax D@CurMacroDataPtr | mov edi D@pCurMacroDataPtr | mov D$edi eax
    sub esi D@Input | mov eax esi

EndP
 ________________________________________________________________________________________

Proc StripZeros:
    Arguments @pInput, @pOutput, @pInputLenght
    Local @EndCodeSrc, @OutputStart, @Startlenght
    Uses esi, edi

    mov eax D@pInput | mov esi D$eax
    mov edi D@pInputLenght
    mov eax esi | add eax D$edi | mov D@EndCodeSrc eax
    mov eax D@pOutput | mov edi D$eax | mov D@OutputStart edi
    ; clean the output
    mov eax D@pInputLenght | call 'RosMem.FastZeroMem' edi, D$eax

    .Do
        ..If_And B$esi > 0, B$esi < 0FF
            .If B$esi = EOI  ; difficulty: double separators '||' may result after storage. case: '|[....]|' same on second pass after '{}'.
                If edi = D@OutputStart ; When it 1st find the byte, prevents searching before the starting address
                    movsb
                Else_If B$edi-1 = meEOI
                    mov B$edi-1 EOI
                    inc esi
                Else_If B$edi-1 = EOI
                    inc esi
                Else
                    movsb
                End_If
            .Else_If B$esi = meEOI
                If edi = D@OutputStart ; When it 1st find the byte, prevents searching before the starting address
                    movsb
                Else_If_Or B$edi-1 = meEOI, B$edi-1 = EOI
                    inc esi
                Else
                    movsb
                End_If
            .Else
                movsb
            .End_If
        ..Else
            inc esi
        ..End_If
    .Loop_Until esi => D@EndCodeSrc


   ; call RemoveUneededDataCodeSource D$CodeSourceB, edi, D$SourceLen
   ; call RemoveUneededDataCodeSource D$CodeSourceA, esi, D$SourceLen

    mov B$edi EOI | inc edi
    mov eax edi | sub eax D@OutputStart; | mov D@NewSrcLenght eax; mov D$StripLen eax

    mov D$edi ((EOI shl 24)+(EOI shl 16)+(EOI shl 8)+EOI) | add edi 4   ; security
    mov B$edi 0

    mov edi D@pInputLenght | mov D$edi eax ; save new lenght to buffer

    ; and switch. Copy the output contents to input and vice-versa.
    call ExchangPointers D@pInput, D@pOutput
    ;mov esi D@pInput | mov edi D@pOutput
    ;Exchange D$esi D$edi

EndP


; This function exchanges the contents of the data pointed in 2 variables (or memory addresses).
; In general, they are used to switch the address of input and output of memory addresses or tables

Proc ExchangPointers:
    Arguments @pInput, @pOutput
    Uses esi, edi

    mov esi D@pInput | mov edi D@pOutput
    Exchange D$esi D$edi

EndP

Proc StripDoneStatementsPointers:
    Arguments @pInputStatementTbl
    Uses esi, edi

    mov eax D@pInputStatementTbl | mov esi D$eax
    mov edi esi

    Do
        If D$esi = DoneFlag
            add esi 4
        Else_If D$esi <> 0
            movsd
        End_If
    Loop_Until D$esi = 0
    mov D$edi 0

EndP

 _______________________________________________________________________________________

; after storing equates and macros, stripped results of remaining source will be
; written from CodeSourceA to CodeSourceB.
; At last, StripZero will work back again < > A
 _______________________________________________________________________________________

;[FirstPassTest: ?]
;;
It works like this:
Uses CodeSourceA to find the pointers to equate and save them onto 2 tables: 
EquateList
MacroData

The StatementsTable is used to identify when a data was already proceded. Whenever we find a equate, we set the corresponding address in the array with a Done Flag

The EquateList and EquateList
 Sizes are defined in InitIndex1

The EquateList works as follows:
1st dword is the length of the equatelist, followed by a EOI  and array of equatelist itens and another EOI followed by 20 EOI at the end.

Each Equate List item is defined as 
Name of the equate surrounded by  a EOI flag, followed by the address. Like this:
EquateItem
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

;;

[EquateList.LenghtDis 0
 EquateList.StartFlagDis 4]

[Size_Of_EquateListStart 5]


[EquateListItem.DataPtrDis 0
 EquateListItem.DataSizeDis 4
 EquateListItem.DoneFlagDis 8
 EquateListItem.EndFlagDis 9]

[Size_Of_EquateListItem 10]
;;

;[GugaError: D$ 0]

; Returns TRUE on sucess, and 0 if fail or have no equates
Proc StoreAllEquates::
    Arguments @pInput, @pInputLenght, @pInputStatementTbl, @pEquateList, @pEquateListSize, @pMacroData, @pMacroDataSize
    Local @SrcEnd, @CurInput, @IndexStatement, @pCurEquateListPtr, @pCurMacroDataPtr, @EquateListStart, @InputStatementTbl
    Uses esi, edi, ecx

    ; EquateList.LenghtDis
    mov eax D@pInput | mov esi D$eax
    mov eax D@pInputLenght | mov edi D$eax | add edi esi | mov D@SrcEnd edi
     ; start Equatelist at the proper pointer bpassing it's header
    mov eax D@pEquateList | mov ecx D$eax | mov D@EquateListStart ecx | add ecx Size_Of_EquateListStart | mov D@pCurEquateListPtr ecx
    mov eax D@pMacroData | mov ecx D$eax | mov D@pCurMacroDataPtr ecx
    mov eax D@pInputStatementTbl | mov eax D$eax | mov D@InputStatementTbl eax

    mov B$ErrorLevel 0
    mov D@IndexStatement 0-1
    mov ecx D@InputStatementTbl
    .While esi < D@SrcEnd
        ..If B$esi = TextSign
            call GetStatementTextlenght esi | add esi eax
            inc esi ; Bypass last text sign
        ..Else_If B$esi = EOI ; end of the loop
            jmp L7>>
        ..Else_If B$esi = OpenVirtual
            inc D@IndexStatement
            inc esi
        ..Else_If B$esi = Openbracket
            inc D@IndexStatement
            inc esi
            .If B$esi = '<'
                  ; to prevent ReplaceEquates from replacing '[<' by '[B' in case user define an Equate for '<' Char (not reserved Char)
                or B$esi 00_1000_0000
                inc esi
            .Else
                mov D@CurInput esi
                If B$esi > OpenParaMacro
                    call GetFullStatementlenghtEx esi, OpenParaMacro | add esi eax
                Else
                    inc esi
                End_If
                If B$esi = ColonSign
                    inc esi
                Else_If B$esi = Space
                    mov esi D@CurInput
                    lea edi D@pCurMacroDataPtr
                    lea eax D@pCurEquateListPtr
                    call StoreEquates esi, eax, D@pEquateList, D@pEquateListSize, D@pMacroData, edi, D@pMacroDataSize
                    add esi eax
                    mov eax D@IndexStatement
                    mov D$ecx+eax*4 DoneFlag
                Else_If B$esi = meEOI
                    inc esi
                Else
                    call StoreAllEquatesError D$UnknownDataPtr, esi
                End_If
            .End_If
        ..Else
            inc esi
        ..End_If

    .End_While
L7:
    mov edi D@pCurEquateListPtr
    call 'RosMem.FastMemFill' edi, (2*Size_Of_EquateListItem), EOI
    mov eax D@pCurEquateListPtr | sub eax D@EquateListStart; write size of equate list
    If eax <= Size_Of_EquateListStart
        mov edi D@pEquateListSize | mov D$edi 0
    End_If
    mov edi D@EquateListStart
    mov D$edi+EquateList.LenghtDis eax ; originally the size was increased by 1, but we can safelly use it as this
    mov B$edi+EquateList.StartFlagDis EOI

EndP


Proc StoreAllEquatesError:
    Arguments @ErrorMessage, @Content

    mov D$WeAreUnfolding &FALSE
    mov esi D@Content
    call ViewCookedError
    mov eax D@ErrorMessage
    jmp OutOnError

EndP

;;
InitIndex1

Therefore, the whole EquateList structure is as follows:
[MacroList
 MacroList.Lenght: D$ 0
 MacroList.StartFlag: B$ EOI

MacroListItem.Name.Data1: B$ "Name of equate", EOI
MacroListItem.DataPtr.Data1: D$ 0 ; Pointer to the data in the MacroData structure
MacroListItem.DataSize.Data1: D$ 0 - size of the data in macrodata
MacroListItem.DoneFlag.Data1: B$ 0
MacroListItem.EndFlag.Data1: B$ EOI


MacroListItem.Name.Data2: B$ "Name of equate", EOI
MacroListItem.DataPtr.Data2: D$ 0 ; Pointer to the data in the MacroData structure
MacroListItem.DataSize.Data2: D$ 0 - size of the data in macrodata
MacroListItem.DoneFlag.Data2: B$ 0
MacroListItem.EndFlag.Data2: B$ EOI

; ending of EquateList
MacroListItem.EndFlag: B$ 0 #20 ; 20 EOI

The maximum lenght of the name of a equate was defined in NewSearchForWinEquate to only 80 bytes long (defined in the former TrashString variable).
Now, on this version, i extended it to 2048 bytes long (which is way more then enough for a label name

We can build displacement for make easier to follow. So, the start (header) can be defined as:

[MacroList.LenghtDis 0
 MacroList.StartFlagDis 4]

[Size_Of_MacroListStart 5]

And the itens can be defined as:

[MacroListItem.DataPtrDis 0
 MacroListItem.DataSizeDis 4
 MacroListItem.DoneFlagDis 8
 MacroListItem.EndFlagDis 9]

[Size_Of_MacroListItem 10]
;;

[MacroList.LenghtDis 0
 MacroList.StartFlagDis 4]

[Size_Of_MacroListStart 5]

[MacroListItem.DataPtrDis 0
 MacroListItem.DataSizeDis 4
 MacroListItem.DoneFlagDis 8
 MacroListItem.EndFlagDis 9]

[Size_Of_MacroListItem 10]

Proc StoreAllMacros:
    Arguments @pInput, @pInputLenght, @pInputStatementTbl, @pMacroList, @pMacroListSize, @pMacroData, @pMacroDataSize
    Local @SrcEnd, @CurInput, @IndexStatement, @pCurMacroDataPtr, @MacroListStart, @pCurMacroListPtr, @InputStatementTbl
    Uses esi, ecx, edx, edi

    mov eax D@pMacroList | mov ecx D$eax | mov D@MacroListStart ecx | add ecx Size_Of_MacroListStart | mov D@pCurMacroListPtr ecx
    mov eax D@pMacroData | mov ecx D$eax | call 'FastCRT.StrLen' ecx | add ecx eax | mov D@pCurMacroDataPtr ecx

    mov eax D@pInput | mov esi D$eax
    mov eax D@pInputLenght | mov edi D$eax | add edi esi | mov D@SrcEnd edi
    mov eax D@pInputStatementTbl | mov eax D$eax | mov D@InputStatementTbl eax

    mov D@IndexStatement 0-1
    mov ecx D@InputStatementTbl
    ..While esi < D@SrcEnd
        ...If B$esi = TextSign
            call GetStatementTextlenght esi | add esi eax
            inc esi ; Bypass last text sign
        ...Else_If B$esi = EOI ; end of the loop
            jmp L7>>
        ...Else_If B$esi = 0FF
            inc D@IndexStatement
            inc esi
            call GetStringlenghtEx esi, 0 | add esi eax
        ...Else_If B$esi = OpenVirtual
            inc D@IndexStatement
            inc esi
        ...Else_If B$esi = Openbracket
            inc esi
            ..If B$esi <> '<'
                inc D@IndexStatement
                call GetFullStatementlenght esi; | add esi eax
                .If B$esi+eax = meEOI ; macro?
                    On B$esi = meEOI, error D$UnexpectedCRLFPtr
                    lea edi D@pCurMacroDataPtr
                    lea eax D@pCurMacroListPtr
                    call storeMacros esi, eax, D@pMacroList, D@pMacroListSize, D@pMacroData, edi, D@pMacroDataSize
                    add esi eax
                    mov eax D@IndexStatement | mov D$ecx+eax*4 DoneFlag
                .End_If
            ..End_If
        ...Else
            inc esi
        ...End_If
    ..End_While
L7:
    mov edi D@pCurMacroListPtr
    ; '|||||||' as security tail
    call 'RosMem.FastMemFill' edi, (2*Size_Of_MacroListItem), EOI
    mov eax D@pCurMacroListPtr | sub eax D@MacroListStart
    If eax <= Size_Of_MacroListStart
        mov edi D@pMacroListSize | mov D$edi 0
    End_If
    mov edi D@MacroListStart
    mov D$edi+MacroList.LenghtDis eax
    mov B$edi+MacroList.StartFlagDis EOI


EndP

;;

    The storeEquatesAndMacros functions converts the statement array elements to equated, data, macros etc. Those data were already
    sorted in NewCountStatements and ReorderSource, but the toal amoutn of individual equates, datas were not calculated.
    
    Thereore, we compute how many of those do exists and place them on the proper tables: EquateList MacroData  Macrolist

    See also: NewCountStatements


;;

Proc StoreEquatesAndMacros:
    Arguments @pInput, @pOutput, @pInputLenght, @pInputStatementTbl, @pEquateList, @pEquateListSize, @pMacroData, @pMacroDataSize, @pMacroList, @pMacroListSize, @pExpressionA, @pExpressionB

    call StoreAllEquates D@pInput, D@pInputLenght, D@pInputStatementTbl, D@pEquateList, D@pEquateListSize, D@pMacroData, D@pMacroDataSize

    call ResolveEquates3 D@pEquateList, D@pEquateListSize, D@pMacroData, D@pMacroDataSize

;    call ResolveEquates2 D@pEquateList, D@pEquateListSize, D@pEquateSubstitutes, D@pExpressionA, D@pExpressionB
    ;call ResolveEquates cvtsd2si


    call StoreAllMacros D@pInput, D@pInputLenght, D@pInputStatementTbl, D@pMacroList, D@pMacroListSize, D@pMacroData, D@pMacroDataSize
    call StripZeros D@pInput, D@pOutput, D@pInputLenght

    call StripDoneStatementsPointers D@pInputStatementTbl
  ; Source: A > B
  ; call TestStatementsTable
EndP
____________________________________________________________________________________________
____________________________________________________________________________________________




; input: EBX = lenght of researched label set by caller; >ESI > first letter of new label

;[ListNumerix: ?]  ; this value is to be add to tables pointers to jmp over numeric data
                  ; when searching for a name

;[SearchMain: ?]

Proc SearchForEntryPoint:
    Local @LabelListEnd

    ;mov eax D$LabelList | add eax D$LabelListSize
;    mov B$SearchMain &TRUE
    call GetFromQwordCheckSum EntryPointLabel, D$LabelList, D$LabelListSize, CheckSumsRecords;D$LabelListLimit
    If eax = 0
        mov B$ErrorLevel 9
        error D$NoEntryPtr
    End_If

    While B$eax <> EOI | inc eax | End_While | inc eax
    or B$eax+4 DoneFlag
    mov eax D$eax

;    mov B$SearchMain &FALSE

EndP

 _________________________________________________________________________________________
;;
 replacements of equates and macro evocation of source file
                              source: < > A
 ReplaceMacAndEqu reads one word from source and call IsItInMacroList. If yes, this
 called routine returns, after read in Macrolist, in ECX the lenght of stored text
 data in MacroData and in ESI the offset of these data.
 Then, ReplaceMacAndEqu calls ReplaceFromMacroData to read these data and write them
 in destination file (a new 'source file'). If a '#' symbol is encounted, in turn,
 ParametersUnfolding is called to read the source parameters
 ________________________________________________________________________________________

 input: InstructionBptr point one text word and OneWordLen gets its lenght; al = last
 character of a one word.
 to avoid a same symbol be booth a label and an equate/macro, no unfolding before ':'
;;

[OneWordLen: ?]

 _______________________________________________________________________________________
;;
 Effective replacement of macros:
 It allows loop if '#+n' statement found at the end of declaration, while getting
 control on parameters number when needed....
 Constant First parameter allowed with '#F'. Last one, with '#L'
 Reverse job allowed with '#n' and global replacement with #x>y'

 Very simple for user > very difficult inside...
;;
 _______________________________________________________________________________________

[AfterLastParameter: ?  NumberOfMacroParameters: ?   LastMacPara: ?
 FirstUnfolded: ?  LastUnfolded: ?  UnfoldingRotations: ?]

SearchLastParameter:
    push esi
        mov B$LastMacPara '0', D$NumberOfMacroParameters 0
        mov esi D$InstructionAptr

      ; Number of spaces >>> Number of Parameters:
        lodsb
        While al > EOI
            If al = space
L1:             inc B$LastMacPara
                inc D$NumberOfMacroParameters
           ; Else_If al = ColonSign
           ;     On B$esi <> EOI, jmp L1<
            End_If
            lodsb
        End_While

        dec esi | mov D$AfterLastParameter esi
    pop esi
ret


[NoLabel: ?  NoSizeMarker: ?]

; Unfolds one parameter

ParameterUnfolding:
    mov B$NoLabel &FALSE, B$NoSizeMarker &FALSE
    .If B$esi = '!'
        inc esi
        If B$esi = '!'
            inc esi | mov B$NoSizeMarker &TRUE
        Else
            mov B$NoLabel &TRUE
        End_If
    .End_If
    push ecx, esi
        mov bl al | cmp bl 'F' | jne L0>    ; 'x' of #x in bl
            mov bl '1' | jmp L6>>
L0:     cmp bl, 'L' | jne L1>
            mov bl B$LastMacPara | jmp L6>>
L1:     cmp bl 'N' | jne L2>
            mov bl B$LastMacPara ; | add bl B$MacrosX ; ah have been 'neg'ed
        ;    On bl = '1',  mov B$FirstUnfolded &TRUE | jmp L6>>

L2:     On bl < '1',  error D$MacNumberPtr
        On bl > '9',  error D$MacNumberPtr
        add bl B$MacrosX | On bl = '1',  mov B$FirstUnfolded &TRUE
        On bl = B$LastMacPara,  mov B$LastUnfolded &TRUE
        ...If B$esi >= '0'
            ..If B$esi <= '9'
              ; Extreemely durty hack to inc _ESI_ and dec ECX: (!!!!!!!!!!!!!!!!!)
                pop eax, ecx
                    inc eax | dec ecx
                push ecx, eax
                sub bl '0' | lea ebx D$ebx*4+ebx | shl ebx 1
                lodsb | sub al '0' | add bl al
                add bl '0'
                .If B$esi >= '0'
                    If B$esi <= '9'
                        error D$TooBigXpTR
                    End_If
                .End_If
            ..End_If

        ...End_If

L6:     mov esi D$InstructionAptr                ; switch from MacroData to clean Code Source (A)

L7:     lodsb                                  ; and search parameter
        On al =< EOI, error D$MissingParameterPtr
        cmp al space | jne L7<                 ; spaces count gives
        inc ecx
            dec bl | cmp bl, '0' | jne L7<       ; parameter position
        and B$esi 00_0111_1111                 ; Strip Equates-done-Flag, if any, because
                                                 ; it may corrupt macro-built-symbols.
        On B$NoSizeMarker = &TRUE, add esi 2

L8:     lodsb | cmp al Separators | jb L9>     ; read in sourceA
        stosb | jmp L8<                        ; write parameter in destination (SourceB)

L9: pop esi, ecx
    If B$NoLabel = &TRUE
       dec edi, ecx
       On B$edi = TextSign, error D$TextKillingPtr
    Else_If B$NoSizeMarker = &TRUE
        sub ecx 2
    End_If
ret


MultiParaCheck:
    cmp al 'F' | jne L0>
        mov al '1' | jmp L9>
L0: cmp al 'L' | jne L1>
        mov al B$LastMacPara | jmp L9>
L1: On al = 'N',  error D$NForbidenPtr
L2: On al < '1',  error D$MacNumberPtr
    On al > '9',  error D$MacNumberPtr
L9: ret
 ____________________________________________
;;
 #
 2   >  al  > bl  |               |  >  al
 >                |  >  xchg  >   |
 L          > al  |               |  >  bl
;;
 ____________________________________________


MultiParametersUnfolding:               ; #x>y  has been found  al = x
   ; On ah > 0, error MacNumber
    On B$MacrosX > 0, error D$MacNumberPtr
    call MultiParacheck

    dec ecx | mov bl al | lodsb         ; ecx = lenght from 'IsItInMacroList'
    dec ecx | lodsb                     ; bl = x   al = y
    call MultiParacheck

    push esi, ecx
        mov esi D$InstructionAptr              ; switch from MacroData to clean Code Source
        xchg al bl | cmp al bl | ja L2>

L1:     call UnfoldOneOfMultiPara | inc al | cmp al bl | jna L1<
            jmp L9>

L2:     call UnfoldOneOfMultiPara | dec al | cmp bl al | jna L2<

L9: pop ecx, esi
ret


UnfoldOneOfMultiPara:
    push eax ebx
        mov bl al | mov esi D$InstructionAptr

      ; Search parameter:
L1:     lodsb
        On al <= EOI, error D$MissingParameterPtr
      ; Spaces count gives parameter position:
        cmp al space | jne L1<
            dec bl | cmp bl, '0' | jne L1<

L2:     lodsb | cmp al, Separators | jb L8>
          ; Cases of Text Parameters (???...):
            If al = TextSign
                stosb
                While B$esi <> TextSign | movsb | End_While
                movsb | jmp L2<
          ; Case of {... #2>L} nested Declarations found in Macro Declarations:
            Else_If al = '}'
                error {"| wanted between Multiple Parameters and '}', in Macro Declaration", 0},
                      D$InstructionAptr
            End_If
          ; write parameter in destination
            stosb | jmp L2<
L3:         dec D$AfterLastParameter
      ; Space forced (avoid '|' when reading, at first, the last parameter)
L8:     mov al space | stosb
L9: pop ebx eax
ret
;;
; I do not recall the reason why i did this strange '}' thingie, previously:
L2:     lodsb
        cmp al, Separators | jb L9>
        cmp al '}' | je L3>
          ; write parameter in destination
            stosb | jmp L2<
L3:         dec D$AfterLastParameter
      ; Space forced (avoid '|' when reading at first the last parameter)
L9:     mov al space | stosb                   
    pop ebx eax
ret
;;

;;
  These are the 128 Bytes Tables for storing whatever the user wants to store:
  The internal macros Variables, &0, &1,... , &99:
;;

[MACRO_VARIABLES 100]
[MAX_MACRO_VARIABLES (MACRO_VARIABLES+2)]
[MacrosVariablesTable: ? #(32*MAX_MACRO_VARIABLES)]
[MacroCounters: ? #(MACRO_VARIABLES)]

Proc ClearMacroVariable:
    Arguments @pInput

    mov eax ((32*MAX_MACRO_VARIABLES)+MACRO_VARIABLES) | shl eax 2
    call 'RosMem.FastZeroMem' D@pInput, eax

EndP


[MixedInternalVariables: 'You cannot mix Internal Variables by text and by Number', 0
 CounterSyntax: "Macros Counters syntax example:
&&21=&&21+1 // &&3=&&60-1 // &&5=0", 0]

StoreMacroVariableByNumber: ; StoreMacroVariable
  ; eax = Displacement to the MacroVariable Record, inside 'MacrosVariablesTable'

  ; esi is pointing after '&&23='

  ; Macros Variables Declarations are not true Statements.
  ; So, we have to strip the leading '|' (meEOI) previously written:
    ;dec edi

    push edi
        lea edi D$MacroCounters+eax*4

L0:     cmp B$esi EOI | jbe L9>>

        lodsb

        .If al = '&'
            lodsb | dec ecx
            On al <> '&', error MixedInternalVariables
                dec ecx
                call ParseCounterToCounterAttribution
              ; Unwanted meEOI:
                ;dec ecx

        .Else_If al = TextSign
          ; skip first TextSign
            dec ecx
            call GetAttributionChar | mov D$edi ebx
          ; skip last TextSign
            inc esi | dec ecx

        .Else_If al = NumSign
            dec ecx | lodsb | dec ecx
            If al = 'N'
                move D$edi D$NumberOfMacroParameters
            Else
                error CounterSyntax
            End_If

        .Else_If al < '0'
            error CounterSyntax

        .Else_If al <= '9'
            dec esi
            call GetAttributionNumber | mov D$edi ebx

        .Else_If al = 'P'
            call SaveStatementCounter | sub ecx 3

        .Else
            error CounterSyntax

        .End_If

        ;loop L0<
L9: pop edi
ret


;;
  Example: &&51=Pos (For the #If #ErrorPos).
  
  Saves the actual Source Parsing Pointer into a Macro Counter that the user will
  possibly reuse for having his private error message coming out, with the source
  being pointed to, eventually, at an upward position from the error detection.
;;
SaveStatementCounter:
    If W$esi = 'OS'
        mov eax D$StatementsPtr
        mov D$edi eax
        add esi 2
    Else
        error CounterSyntax
    End_If
ret


ParseCounterToCounterAttribution:
    call GetMacroVariableDis | mov eax D$MacroCounters+eax*4

    ..If ecx = 0
        ; eax ready

    ..Else_If B$esi <= EOI
        ; eax ready

    ..Else_If B$esi = AddSign
        inc esi | dec ecx
        call GetAttributionNumber
        add eax ebx
        ;.If B$esi = '1'
        ;    inc eax | stosd | inc esi | dec ecx
        ;    If ecx <> 0
        ;        On B$esi > EOI, error CounterSyntax
        ;    End_If
        ;.Else
        ;    error CounterSyntax
        ;.End_If

    ..Else_If B$esi = SubSign
        inc esi | dec ecx
        call GetAttributionNumber
        sub eax ebx
       ; .If B$esi = '1'
       ;     dec eax | stosd | inc esi | dec ecx
       ;     If ecx <> 0
       ;         On B$esi > EOI, error CounterSyntax
       ;     End_If
       ; .Else
       ;     error CounterSyntax
       ; .End_If

    ..Else
        error CounterSyntax

    ..End_If

    mov D$edi eax
ret


[CounterAttribution: 'Bad Number Attribution for internal Counter', 0]

GetAttributionNumber:
    If W$esi = '00'
        call GetAttributionBinary
    Else_If B$esi = '0'
        call GetAttributionHexa
    Else_If B$esi < '0'
        error CounterAttribution
    Else_If B$esi <= '9'
        call GetAttributionDecimal
    Else
        error CounterAttribution
    End_If
ret


GetAttributionBinary:
    mov ebx 0 | inc esi | dec ecx

L0: If B$esi = '1'
        shl ebx 1 | or ebx 1
    Else_If B$esi = '0'
        shl ebx 1
    Else
        ret
    End_If
    inc esi | dec ecx | jnz L0<
ret


GetAttributionHexa:
    mov ebx 0
    push eax
L0:     If B$esi < '0'
            pop eax | ret
        Else_If B$esi <= '9'
            shl ebx 4 | mov al B$esi | sub al '0' | or bl al
        Else_If B$esi < 'A'
            pop eax | ret
        Else_If B$esi <= 'F'
            shl ebx 4 | mov al B$esi | sub al '0' | sub al 7 | or bl al
        Else
            pop eax | ret
        End_If
        inc esi | dec ecx | jnz L0<
    pop eax
ret


GetAttributionDecimal:
    push eax
    mov ebx 0
L0: lodsb
    If al < '0'
        ; Out
    Else_If al > '9'
        ; Out
    Else
        sub al '0'
        lea ebx D$ebx+ebx*4
        lea ebx D$eax+ebx*2
        dec ecx | jnz L0<
    End_If

    dec esi | pop eax
ret

[CounterTextAttribution: 'Max Text Attribution is 4 Chars, for a Counter', 0]

GetAttributionChar:
    mov ebx 0

L0: or bl B$esi  | dec ecx | inc esi
    On B$esi = TextSign, ret
    shl ebx 8 | or bl B$esi  | dec ecx | inc esi
    On B$esi = TextSign, ret
    shl ebx 8 | or bl B$esi  | dec ecx | inc esi
    On B$esi = TextSign, ret
    shl ebx 8 | or bl B$esi  | dec ecx | inc esi
    On B$esi <> TextSign, error CounterTextAttribution
ret
____________________________________________________________________________________________

[WritingLowCounter:
'Only "0" to "9" or "A" to "Z" accepted.', "
Bad writing attempt with Counter &&"
 WritingCounter: 0, 0, 0]

WriteMacroVariableByNumber:
    mov ebx eax
    mov eax D$MacroCounters+eax*4 | stosb

    If al < '0'
        ; bad
    Else_If al > 'Z'
        ; bad
    Else_If al <= '9'
        ; good '1' to '9'
        ret
    Else_If al >= 'A'
        ; goo ''A' to 'Z'
        ret
    End_If

    mov edi WritingCounter, eax ebx
    call WriteEaxDecimal | mov B$edi 0
    error WritingLowCounter
ret


StoreMacroVariable:
  ; eax = Displacement to the MacroVariable Record, inside 'MacrosVariablesTable'

  ; Macros Variables Declarations are not true Statements.
  ; So, we have to strip the leading '|' (meEOI) previously written:
    On B$edi-1 = meEOI, dec edi

    push edi
        lea edi D$MacrosVariablesTable+eax

L0:     cmp B$esi EOI | jbe L9>>
        lodsb                           ; read data from MacroData
        .If al = NumSign                ; if parameter, > unfolding
            lodsb | dec ecx
            If al = 'X'
                mov al B$MacrosX | inc al | call AlToDecimal; | loop L0<
                dec ecx | cmp ecx 0 | jne L0<

            Else_If al = 'N'
                mov al B$NumberOfMacroParameters | call AlToDecimal; | loop L0<
                dec ecx | cmp ecx 0 | jne L0<

            Else_If B$esi = '>'
                mov bl B$LastMacPara
                cmp al '9' | ja L2>
                    cmp al bl | ja L3>
L2:             cmp bl '9' | ja L4>
                    cmp B$esi+1 'L' | je L4>
                        cmp B$esi+1 bl | jbe L4>
L3:             dec edi
                cmp B$edi ColonSign | je C1>
                    cmp B$edi EOI | ja L3<
                        jmp C2>
C1:             inc edi
C2:             add esi 2 | sub ecx 2

                jmp L6>
L4:             call MultiParametersUnfolding
                dec edi
L6:             dec ecx

            Else
                call ParameterUnfolding | dec ecx | jnz L0<<

            End_If

        .Else_If al = '&'
            call GetMacroVariableDis | shl eax 7
            On B$esi = '=', error D$NestedMacroVariablePtr
            call WriteMacroVariable
            jmp L8>
L7:         jmp L0<<
L8:
            ;loop L7<
            dec ecx | cmp ecx 0 | jne L7<

        .Else_If al = '!'
            dec edi
            jmp L8>
L7:         jmp L0<<
L8:
            ;loop L7<
            dec ecx | cmp ecx 0 | jne L7<

        .Else
            jmp L8>
L7:         jmp L0<<
L8:
            stosb; | loop L7<                    ; write body in MacroVx
            dec ecx | cmp ecx 0 | jne L7<        ; write body in MacroVx

        .End_If

L9:     mov al 0 | stosb
    pop edi
ret


WriteMacroVariable:
    push esi, ebx
        lea esi D$MacrosVariablesTable+eax
        mov ebx edi | add ebx 80

        If B$esi = 0
         ; This is commented out because it outputs NOPEs every now and then when unwished.
         ; I don't find example, when it could be a problem for Conditional Macros...

         ; mov D$edi 'NOPE' | add edi 4
           pop ebx, esi | ret
        End_If
;;
        If B$esi = Space ; added 22/08/2024 taken for JE!
           inc esi
           ; jE! skip Space, if is 1st byte!
        End_If
;;
        .While B$esi > 0
            If B$esi = '&'
                inc esi
                push ecx
                    call GetMacroVariableDis | shl eax 7
                    On B$esi = '=', error D$NestedMacroVariablePtr

                    push esi
                        call WriteMacroVariable
                    pop esi
                pop ecx
            Else
                movsb | On edi = ebx, error D$MacVarOverFlowPtr
            End_If
        .End_While

    pop ebx, esi
ret

____________________________________________________________________________________________

[NoMeanLabel: 'ZZZZZZZZ' 0    NoMeanEaten: 0]

; B$esi > '0' of '&0' when called:

Proc DataNoMeanLabel:
    lodsb                                                ; strip '0'
    If B$esi = ColonSign                                 ; '&0:' Declaration
        On B$NoMeanEaten = &TRUE, error D$Double0Ptr
        call CreateNoMeanLabel NoMeanLabel, 7
        inc esi | sub ecx 3                              ; strip ':' and '&0:' count
        call WriteNoMeanLabel NoMeanLabel, edi
        mov al ColonSign | stosb
        mov B$NoMeanEaten &TRUE
    Else                                                 ; '&0' Evocation
        call WriteNoMeanLabel NoMeanLabel, edi
        sub ecx 2                                        ; strip '&0' count
  ;  Else
        ; i think no error check usefull here because compilation will fail later...
    End_If

EndP

; Prepares a new Automatic Label Name, to be written by 'WriteNoMeanLabel':

Proc CreateNoMeanLabel:
    Arguments @pStringLabel, @LabelSize
    Uses edi

    mov edi D@pStringLabel
    add edi D@LabelSize
    dec B$edi
    While B$edi < 'A'
        mov B$edi 'Z' | dec edi | dec B$edi
    End_While

EndP


; Write the Automatic Label at edi (without trailing Colon):

Proc WriteNoMeanLabel:
    Arguments @Input, @Output
    Uses esi, ecx

    mov esi D@Input
    mov edi D@Output
    mov ecx 8 | rep movsb

EndP
____________________________________________________________________________________________

; Writes al to edi in Decimal form:

Proc AlToDecimal:
    Uses ecx, eax

    mov ecx 10
    push 0-1
L1:
    mov ah 0 | div cl | add ah '0' | push eax | cmp al 0 | ja L1<
L2:
   pop eax

    If eax <> 0-1
        mov B$edi ah | inc edi | jmp L2<
    End_If

EndP

;;
  Gets the Macro Variable Displacement, in the 'MacrosVariablesTable'.
  
  called from: 'ReplaceFromMacroData', 'StoreMacroVariable', plus 'WriteFromMacroVariable'
  in cases of nested MacroVariable.
;;

GetMacroVariableDis:
  ; esi points to the Number first Char after the '&':
    mov al B$esi
    cmp al '9' | ja L0>
    cmp al '0' | jae L1>
L0:     error D$MacroVariableIndicePtr

L1: dec ecx
    push ebx
        mov eax 0, ebx 0

L0:     lodsb | sub al '0' | add ebx eax
        cmp B$esi '0' | jb L9>
        cmp B$esi '9' | ja L9>
          ; ebx = ebx*10:
            lea ebx D$ebx*4+ebx | shl ebx 1; | loop L0<
            dec ecx | cmp ecx 0 | jne L0<

L9:     mov eax ebx
    pop ebx

  ; eax = &Variable Indice from 1 to 100:
    On eax > MACRO_VARIABLES, error D$MacroVariableIndicePtr

  ; eax = Displacement to the proper 128 Byte Record:
  ;  shl eax 7 ; Done by caller
ret


[MacrosX: ?]

; esi point to MacroData, ecx = length of data (set by IsItInMacroList)

testVariable:
    pushad
        mov D$edi '////'
        mov edx D$InstructionBptr | add edx 128
        call ShowMaping D$InstructionBptr, edx, 0
    popad
ret


ReplaceFromMacroData:
    call SearchLastParameter

    mov edi D$InstructionBptr

    mov B$MacrosX 0, B$FirstUnfolded &FALSE, B$LastUnfolded &FALSE, B$NoMeanEaten &FALSE

X0: push ecx, esi
      ; read data from MacroData:
L0:     lodsb

        ...If al = NumSign
          ; "#" Parameter, > Unfolding:
            call ParseMacroParameter

            If ecx = 0-1
                pop esi, ecx | jmp X0<
            Else_If ecx > 0
               jmp L0<
            Else
                jmp L9>>
            End_If

        ...Else_If al = '&'

            ..If B$esi = '0'
            ; '&0' found:
                call DataNoMeanLabel | cmp ecx 0 | ja L0<
                    jmp L9>>

            ..Else
                .If B$esi = '&'
                ; &&1... &&99 numbered Variable:
                    dec ecx | inc esi
                    cmp B$esi '0' | jb N0>
                    cmp B$esi '9' | ja N0>
                        call ParserMacroVariableByNumber | cmp ecx 0 | jg L0<<
                        jmp L9>

                .Else_If B$esi < '1'
                  ; nop
                .Else_If B$esi > '9'
                  ; nop
                .Else
                  ; &1... &99 Variable:
                    call ParseMacroVariable | cmp ecx 0 | ja L0<<

                    jmp L9>

                .End_If

            ..End_If
        ...End_If

N0:     stosb                          ; write
        On edi >= D$InstructionAEnd, error D$MacrosOverFlowPtr
        ;dec ecx | jnz L0<<
        dec ecx | cmp ecx 0 | jne L0<<
L9: pop esi, ecx                                 ; true stack restore
ret


;;
    Note: 07/08/2018
    Check here. FOund the annoying infinite loop due to a limitation on the B$MacrosX (From the Adddsign) that was limited to only 128 macros
    I extended the limits to 255, but still needs to seee the cases for the subtraction 

    A example of what was generating the error is this huge structure:

[Proc | Align 16 | &1=0 | &2=0 | &3= | #1 | push ebp | mov ebp esp]
[Arguments | {#1 Arg#x} | #+1 | &1=SizeOf#x]
[StrucPtrs | {#3 ebp+#2+#F} | #+2]

[Structure | {#1 ebp-&2-4} | sub esp #2+4 | mov D$#1 esp | StrucPtrs 0-&2-#2-4 #L>3]

[Uses | push #1>L | &3=pop #L>1]
[EndP | P9: | &3 | mov esp ebp | pop ebp | ret &1 | Align 16]


Main:

ret



; retrieve the width or height of a text inside a control
; https://stackoverflow.com/questions/2942828/correct-dialog-ui-font-on-windows
Proc GetTextMetrics:
    Arguments @hCtrl, @hFont, @String, @PointMetrics
    Structure @NONCLIENTMETRICSA 340, @NONCLIENTMETRICSA.cbSizeDis 0,  @NONCLIENTMETRICSA.iBorderWidthDis 4,  @NONCLIENTMETRICSA.iScrollWidthDis 8,  @NONCLIENTMETRICSA.iScrollHeightDis 12,
              @NONCLIENTMETRICSA.iCaptionWidthDis 16,  @NONCLIENTMETRICSA.iCaptionHeightDis 20,  @NONCLIENTMETRICSA.lfCaptionFont.lfHeightDis 24,  @NONCLIENTMETRICSA.lfCaptionFont.lfWidthDis 28,
              @NONCLIENTMETRICSA.lfCaptionFont.lfEscapementDis 32,  @NONCLIENTMETRICSA.lfCaptionFont.lfOrientationDis 36,  @NONCLIENTMETRICSA.lfCaptionFont.lfWeightDis 40,
              @NONCLIENTMETRICSA.lfCaptionFont.lfItalicDis 44,  @NONCLIENTMETRICSA.lfCaptionFont.lfUnderlineDis 45,  @NONCLIENTMETRICSA.lfCaptionFont.lfStrikeOutDis 46,
              @NONCLIENTMETRICSA.lfCaptionFont.lfCharSetDis 47,  @NONCLIENTMETRICSA.lfCaptionFont.lfOutPrecisionDis 48,  @NONCLIENTMETRICSA.lfCaptionFont.lfClipPrecisionDis 49,
              @NONCLIENTMETRICSA.lfCaptionFont.lfQualityDis 50,  @NONCLIENTMETRICSA.lfCaptionFont.lfPitchAndFamilyDis 51,  @NONCLIENTMETRICSA.lfCaptionFont.lfFaceNameDis 52,
              @NONCLIENTMETRICSA.iSMCaptionWidthDis 84,  @NONCLIENTMETRICSA.iSMCaptionHeightDis 88,  @NONCLIENTMETRICSA.lfSMCaptionFont.lfHeightDis 92,  @NONCLIENTMETRICSA.lfSMCaptionFont.lfWidthDis 96,
              @NONCLIENTMETRICSA.lfSMCaptionFont.lfEscapementDis 100,  @NONCLIENTMETRICSA.lfSMCaptionFont.lfOrientationDis 104,  @NONCLIENTMETRICSA.lfSMCaptionFont.lfWeightDis 108,
              @NONCLIENTMETRICSA.lfSMCaptionFont.lfItalicDis 112,  @NONCLIENTMETRICSA.lfSMCaptionFont.lfUnderlineDis 113,  @NONCLIENTMETRICSA.lfSMCaptionFont.lfStrikeOutDis 114,
              @NONCLIENTMETRICSA.lfSMCaptionFont.lfCharSetDis 115,  @NONCLIENTMETRICSA.lfSMCaptionFont.lfOutPrecisionDis 116,  @NONCLIENTMETRICSA.lfSMCaptionFont.lfClipPrecisionDis 117,
              @NONCLIENTMETRICSA.lfSMCaptionFont.lfQualityDis 118,  @NONCLIENTMETRICSA.lfSMCaptionFont.lfPitchAndFamilyDis 119,  @NONCLIENTMETRICSA.lfSMCaptionFont.lfFaceNameDis 120,
              @NONCLIENTMETRICSA.iMenuWidthDis 152,  @NONCLIENTMETRICSA.iMenuHeightDis 156,  @NONCLIENTMETRICSA.lfMenuFont.lfHeightDis 160,  @NONCLIENTMETRICSA.lfMenuFont.lfWidthDis 164,
              @NONCLIENTMETRICSA.lfMenuFont.lfEscapementDis 168,  @NONCLIENTMETRICSA.lfMenuFont.lfOrientationDis 172,  @NONCLIENTMETRICSA.lfMenuFont.lfWeightDis 176,
              @NONCLIENTMETRICSA.lfMenuFont.lfItalicDis 180,  @NONCLIENTMETRICSA.lfMenuFont.lfUnderlineDis 181,  @NONCLIENTMETRICSA.lfMenuFont.lfStrikeOutDis 182,
              @NONCLIENTMETRICSA.lfMenuFont.lfCharSetDis 183,  @NONCLIENTMETRICSA.lfMenuFont.lfOutPrecisionDis 184,  @NONCLIENTMETRICSA.lfMenuFont.lfClipPrecisionDis 185,
              @NONCLIENTMETRICSA.lfMenuFont.lfQualityDis 186,  @NONCLIENTMETRICSA.lfMenuFont.lfPitchAndFamilyDis 187,  @NONCLIENTMETRICSA.lfMenuFont.lfFaceNameDis 188,
              @NONCLIENTMETRICSA.lfStatusFont.lfHeightDis 220,  @NONCLIENTMETRICSA.lfStatusFont.lfWidthDis 224,  @NONCLIENTMETRICSA.lfStatusFont.lfEscapementDis 228,
              @NONCLIENTMETRICSA.lfStatusFont.lfOrientationDis 232,  @NONCLIENTMETRICSA.lfStatusFont.lfWeightDis 236,  @NONCLIENTMETRICSA.lfStatusFont.lfItalicDis 240,
              @NONCLIENTMETRICSA.lfStatusFont.lfUnderlineDis 241,  @NONCLIENTMETRICSA.lfStatusFont.lfStrikeOutDis 242,  @NONCLIENTMETRICSA.lfStatusFont.lfCharSetDis 243,
              @NONCLIENTMETRICSA.lfStatusFont.lfOutPrecisionDis 244,  @NONCLIENTMETRICSA.lfStatusFont.lfClipPrecisionDis 245,  @NONCLIENTMETRICSA.lfStatusFont.lfQualityDis 246,
              @NONCLIENTMETRICSA.lfStatusFont.lfPitchAndFamilyDis 247,  @NONCLIENTMETRICSA.lfStatusFont.lfFaceNameDis 248,  @NONCLIENTMETRICSA.lfMessageFont.lfHeightDis 280,
              @NONCLIENTMETRICSA.lfMessageFont.lfWidthDis 284,  @NONCLIENTMETRICSA.lfMessageFont.lfEscapementDis 288,  @NONCLIENTMETRICSA.lfMessageFont.lfOrientationDis 292,
              @NONCLIENTMETRICSA.lfMessageFont.lfWeightDis 296,  @NONCLIENTMETRICSA.lfMessageFont.lfItalicDis 300,  @NONCLIENTMETRICSA.lfMessageFont.lfUnderlineDis 301,
              @NONCLIENTMETRICSA.lfMessageFont.lfStrikeOutDis 302,  @NONCLIENTMETRICSA.lfMessageFont.lfCharSetDis 303,  @NONCLIENTMETRICSA.lfMessageFont.lfOutPrecisionDis 304,
              @NONCLIENTMETRICSA.lfMessageFont.lfClipPrecisionDis 305,  @NONCLIENTMETRICSA.lfMessageFont.lfQualityDis 306,
              @NONCLIENTMETRICSA.lfMessageFont.lfPitchAndFamilyDis 307,  @NONCLIENTMETRICSA.lfMessageFont.lfFaceNameDis 308
    Uses ecx, edx, ebx, eax, esi

EndP

;;
____________________



; '#' NumSign found:
ParseMacroParameter:
    lodsb | dec ecx

    ..If al = SubSign
        On B$esi-3 > EOI, error D$BadMacroLoopPtr
      ; +/- in bl // 1/.../9 in al:
        mov bl, al | lodsb | dec ecx

      ; Sign was "-":
        If B$FirstUnfolded = &FALSE
            sub al '0' | sub B$MacrosX al
            On B$MacrosX >= INFINITE_LOOP_LIMIT, error D$InfiniteLoopPtr
            On B$LastMacPara = '0', error D$MacNumberPtr

          ; Restart unfolding signal:
            mov ecx 0-1

        Else
          ; job is done. strip lasting separator:
            dec edi
          ; if some more text after loop symbol (another one is ready from source)
            On ecx > 0, dec ecx

        End_If
        ret

    ..Else_If al = addSign
        On B$esi-3 > EOI, error D$BadMacroLoopPtr
        mov bl, al | lodsb | dec ecx
      ; sign was "+":
        If B$LastUnfolded = &FALSE
            sub al '0' | add B$MacrosX al
            ;On B$MacrosX >= 080, error D$InfiniteLoopPtr
            On B$MacrosX >= INFINITE_LOOP_LIMIT, error D$InfiniteLoopPtr
            On B$LastMacPara = '0', error D$MacNumberPtr

          ; Restart unfolding signal:
            mov ecx 0-1

        Else
          ; job is done. strip lasting separator:
            dec edi
          ; if some more text after loop symbol (another one is ready from source)
            On ecx > 0, dec ecx

        End_If
        ret

    ..Else_If al = 'X'
        mov al B$MacrosX | On al >= INFINITE_LOOP_LIMIT, neg al
        inc al | call AlToDecimal

    ..Else_If al = 'N'
        mov al B$NumberOfMacroParameters
        call AlToDecimal

    ..Else_If al = '='
      ; Case of "#=4", for forced Parameters control:
        dec ecx | On ecx = 0, error D$MacParaPtr
        lodsb | sub al '0' | On al > 9, error D$MacNumberPtr
        add al '0' | On B$LastMacPara <> al, error D$MissingParameterPtr
        lodsb | dec ecx | On ecx = 0, error D$MacNumberPtr

    ..Else_If B$esi = '<'
        error D$BadMacroDirectionPtr

    ..Else_If B$esi = '>'
        mov bl B$LastMacPara

        If al <= '9'
          ; 'x' expressed number out of parameter range?
            cmp al bl | ja L3>>
        End_If

        .If bl > '9'
          ; #x>y found (x in AL)
            call MultiParametersUnfolding
            dec edi
        .Else_If B$esi+1 = 'L'
            call MultiParametersUnfolding
            dec edi
        .Else_If B$esi+1 <= bl
            call MultiParametersUnfolding
            dec edi
        .Else
L3:         Do
              ; if no parameter fitting with parameter in...
                dec edi

                If B$edi = ColonSign
                    inc edi | jmp C2>
                End_If
            Loop_Until B$edi <= EOI
          ; previous possible mnemonic written at L0:
C2:         add esi 2 | sub ecx 2
        .End_If

    ..Else
      ; #1/.../#9/#F/#L   found:
        call ParameterUnfolding
    ..End_If

L6: dec ecx | ret

____________________________________________________________________________________________



ParserMacroVariableByNumber:
    dec ecx
    call GetMacroVariableDis
    .If B$esi = '='
      ; strip '=', keep '1' in al
        inc esi | dec ecx
        If B$esi = Space
            inc esi | dec ecx
        End_If

        call StoreMacroVariableByNumber

        If ecx = 0
            mov D$edi 'NOPE' | add edi 4
        Else
          ; Strip next '|' (End >>> None >>> 'jg':
            inc esi | dec ecx
        End_If

    .Else
        call WriteMacroVariableByNumber

    .End_If
ret


ParseMacroVariable:
  ; For the previous '&':
    dec ecx
    call GetMacroVariableDis | shl eax 7
    .If B$esi = '='
        inc esi | dec ecx   ; strip '='
        call StoreMacroVariable

      ;  If ecx = 0
      ;      mov D$edi 'NOPE' | add edi 4
      ;  Else
      ;    ; Strip next '|' (End >>> None >>> 'jg':
      ;      inc esi | dec ecx
      ;  End_If

    .Else
        call WriteMacroVariable

    .End_If
ret

 ________________________________________________________________________________________
;;
; NestingCheck compares source before and after unfolding (sourceA / SourceB)
; if something is different , a macro job has been done. We loop all this job
; the stupid way until it be found of no more use.
; When NestingCheck is called, ESI points either to SourceCodeB or to MacroData,
; depending of the replacement work: as text from ESI could be either shorter or
; longer than new text in EDI, a lenght for shorter > ECX > REPE CMPSB can't be known...
; We can't check if parameters were all used because it is allowed to transmit dummy
; parameters (parameters that would be written in macro evocation only for ease of read
; purpose, for exemple).
;
;
; Infinite loop is not completly impossible. exemple:
;        [ mov | mov #2 #1 ]
;          mov eax, ebx      ; >>>>  mov ebx, eax ... and so on.
;
; The only one solution i choose is to stop unfolding after a certain iterations number:
;;

[MacroJobIsOver: B$ ?]

NestingCheck:
    push esi, ecx, eax, edi
        mov esi D$InstructionAptr, edi D$InstructionBptr, ecx 0

        mov ah B$esi-1        ; exemple: with  [Api | push #L>2 | call #1], an
        mov al B$edi-1        ; api call without parameter will be authorized :
        cmp ax ((EOI shl 8)+meEOI) | jne L0>
        ;cmp ax 0201 | jne L0> ; no error message. Compute > (02h)call(03h)Function(02)
            mov B$edi-1 EOI    ; and not:                    (01h)call(03h)Function(02)

L0:     mov ah B$esi,  al B$edi
        ;and eax 00_01111111__01111111
        inc esi | inc edi
        cmp ax ((EOI shl 8)+meEOI) ;0201 ; this appends when a nested macro evocation does'nt have fitting
            jne L1>             ; transmited parameters and is authorized (L>2 for example)
        mov B$edi 2 | mov al 2
L1:     cmp ah al | jne L2>                   ; AH <> AL          >  Job is not over
            cmp al meEOI | je L9>
            cmp al EOI | je L9>               ; AH = AL = '|' (12)    >  Job is over
            jmp L0<
L2:     On B$UnfoldingRotations = 0FF, error D$InfiniteLoopPtr
        mov D$MacroJobIsOver &FALSE
L9: pop edi, eax, ecx, esi
ret

;;

[push | push #1 | #+1]  [pop | pop #1 | #+1]
[C_call | &9=0 | C_Call2 #1 #L>2]
[C_Call2 | &9=&9+4 | push #2 | #+1 | call #F | add esp &9]

[call | push #L>2 | call #1]
[mov | mov #1 #2 | #+2]
Main:
mov eax {'The Number should be HexaDecimal', 0}
            C_call 'msvcrt.__p__iob' ; this breaks rosasm
;;
; see NewBrackets
Proc ReplaceOneMacro: ; esi = D$InstructionB, edi = D$InstructionA
    Arguments @InputTxt, @OutputText, @InputLenght
    Local @StringEnd
    Uses esi, edi, ecx

    mov esi D@InputTxt
    mov edi D@OutputText
    mov ecx D@InputLenght | add ecx esi | mov D@StringEnd ecx

    movsb
    .While esi < D@StringEnd
        ..If B$esi = TextSign
            ; Copy all text token untill the last byte. It needs to end with another TextSign. But, in case it is missing (for some odd reason, we skip the last byte)
            ; was jne so the correct is CopyStatementText
           ; movsb
            ;call CopyFullStatement esi, edi | add esi eax | add edi eax | On B$esi = TextSign, movsb ; check here. Maybe not need this on macro
            call CopyStatementText esi, edi | add esi eax | add edi eax
            movsb

        ..Else_If B$esi = EOI
            inc esi
            If B$esi = EOI
                mov B$edi EOI | mov B$edi+1 EOI
                add edi 2
                mov B$edi 0
                ExitP
            Else
                call ReplaceOneMacroInternal
            End_If

        ..Else_If B$esi >= LowSigns
            call ReplaceOneMacroInternal
        ..Else
            movsb
        ..End_If
    .End_While
    mov B$edi 0

EndP

Proc ReplaceOneMacroInternal:

    mov D$InstructionAptr esi
    mov D$InstructionBptr edi
    ;mov D$OneWordLen 0

    ; search now lenght of text word. > lenght in 'OneWordLen'
    While B$esi => LowSigns
        inc esi
    End_While

    ; now: one source word is pointed by InstructionBptr and OneWordLen contain the length.
    ; is it a line label?
    .If B$esi = ColonSign ;cmp al ColonSign | je L9>>
        ; write line labels:
        mov esi D$InstructionAptr,  edi D$InstructionBptr
        Do
            movsb
        Loop_Until B$esi = ColonSign
    .Else
        mov esi D$InstructionAptr
        and B$esi 00_0111_1111
        call GetFromQwordCheckSum esi, D$MacroList, D$MacroListSize, CheckSumsRecords;MacroListLimit
        If eax = 0
            ; direct writing:
            mov esi D$InstructionAptr,  edi D$InstructionBptr
            Do
                movsb
            Loop_Until B$esi = EOI
        Else
            While B$eax > LowSigns | inc eax | End_While | inc eax
            mov esi D$eax, ecx D$eax+4
            call MacroWithIf ; <--- will use internally AnalyzeOfCmParameter that uses InstructionAptr. This is the main conditional macro routine
            call ReplaceFromMacroData ; Uses internally SearchLastParameter that uses InstructionAptr
            call NestingCheck
            mov esi D$AfterLastParameter
        End_If
    .End_If

EndP

____________________________________________________________________________________________


;;
    Replaces equates inside the Table of Instructions.

        Input(in) - Pointer to a InstructionA table containing the instructions used by the assembler
        Output(out) - Pointer to a InstructionB table where the replaced equates inside the instruction are stored
        MacroJobIsOver(out) - A flag used in other functions such as ReplaceEquOnly and ReplaceMacAndEqu. Initiallt it starts with TRUE (outside this function)
                              and the flag will be modified to FALSE inside ReplaceEquatesInternal
        EquateList(in)      - The symbol list table to for equates. It´s used in GetFromQwordCheckSum inside ReplaceEquatesInternal
        EquateListLimit(in) - The symbol list limit table to for equates. It´s used in GetFromQwordCheckSum inside ReplaceEquatesInternal

    Return Values:
        The function returtns the total amount of bytes copied onto the output. So, it reflects how many bytes in input and output was used to replace the Instruction table data
        The fucntion also can return (alter) the pMacroJob Flag to FALSE meaning that we have no more macros to parse.

    See also: ReplaceEquOnly    ReplaceMacAndEqu
    Notes: Fixed in 03/09/2023 . Version RosAsm2055b2022d3
;;

Proc ReplaceEquates:
    Arguments @pInputInstruction, @pOutputInstruction, @pMacroJob, @hEquateList, @EquateListSize
    Local @pCurInput, @pCurOutput, @Output
    Uses esi, edi, ecx

    mov eax D@pInputInstruction | mov esi D$eax
    mov eax D@pOutputInstruction | mov edi D$eax | mov D@Output edi

    movsb

    .Do
        ..If B$esi = TextSign
            inc esi
            mov B$edi TextSign | inc edi
            Do
                movsb
            Loop_Until B$esi-1 <= TextSign

        ..Else_If B$esi <= EOI
            inc esi
            If B$esi-1 = EOI
                ; exit the function
                mov al B$esi-1
                mov B$edi al
                mov B$edi+1 al
                add edi 2
                mov B$edi 0 ; we added security before with 2 extra EOI, but just in case, add an extra 0 to prevent the parser going further
                mov eax edi | sub eax D@Output
                ExitP
            End_If
            mov al B$esi-1 | mov B$edi al
            inc edi
        ..Else
            If B$esi < LowSigns
                movsb
            Else
                lea eax D@pCurInput | lea ecx D@pCurOutput
                call ReplaceEquatesInternal esi, edi, eax, ecx, D@pMacroJob, D@hEquateList, D@EquateListSize
                mov esi D@pCurInput | mov edi D@pCurOutput
                mov D$InstructionBptr esi | mov D$InstructionAptr edi ; <---- probably no longer needed
            End_If
        ..End_If
    .Loop_Until B$esi = 0

EndP
___________________________________________________________________________________________________________

Proc ReplaceEquatesInternal:
    Arguments @Input, @Output, @pCurInput, @pCurOutput, @pMacroJob, @hEquateList, @EquateListSize
    Local @WordLen, @TmpSize, @IsMacroJobOver
    Uses esi, edi, ecx

    mov esi D@Input
    mov edi D@Output

    mov D@WordLen 0
    mov D@IsMacroJobOver &TRUE
    ; search now lenght of text word. > lenght in 'OneWordLen'
    While B$esi => LowSigns
        inc D@WordLen | inc esi
    End_While
    mov al B$esi ; save the byte on the end of the string. It may be a ":" representing a end of label or data. Ex: 'Mylabel:' [MyData:'

    mov esi D@Input
    ; now: one source word is pointed by InstructionBptr and OneWordLen contain the length to avoid testing words not in list
    .Test_If_Not B$esi 00_1000_0000
        ; No need Parsing Numbers.
        .If_And B$esi >= '0', B$esi <= '9'
            or B$esi 00_1000_0000
        .Else_If al = ColonSign ; > MacroData adress in esi, len in ecx
            or B$esi 00_1000_0000
        .Else
            call GetFromQwordCheckSum esi, D@hEquateList, D@EquateListSize, CheckSumsRecords
            mov ecx eax
            If ecx <> 0
                While B$eax > LowSigns | inc eax | End_While | inc eax ; call GetFullStatementlenght eax | inc eax | add eax D@pMacrodata See zReplaceEquates
                mov esi D$eax+EquateListItem.DataPtrDis ; found new symbol to copy to edi EquateListItem.DataPtrDis
                mov ecx D$eax+EquateListItem.DataSizeDis
            End_If
            ; ecx = lenght from 'IsItInMacroList'
            If ecx <= 0
                ; word was not in list > flag cancel next time
                or B$esi 00_1000_0000
            Else
                ; write equate body from MacroData (equ and mac body are all in Macrodata)
                mov D@TmpSize ecx
                mov D@IsMacroJobOver &FALSE
                mov ecx D@pMacroJob | mov D$ecx &FALSE
            End_If
        .End_If
    .Test_End

    ; direct writing from source:
    If D@IsMacroJobOver = &TRUE
        mov eax D@WordLen | mov D@TmpSize eax
    End_If

    ; copy the found symbol to edi. We may have a new symbol address defined in GetFromQwordCheckSum
    call 'RosMem.FastMemcpy' edi, esi, D@TmpSize
    add edi D@TmpSize | mov B$edi 0 ; Add 0 just in case to prevent searching further
    mov esi D@Input ; restore the input pointer. This is because we may have a new address defined in GetFromQwordCheckSum.
    add esi D@WordLen
    mov ecx D@pCurInput | mov D$ecx esi
    mov ecx D@pCurOutput | mov D$ecx edi

EndP
____________________________________________________________________________________________


_________________________________________________________________________________________
;;
 As many full passes as needed: one full for equate, one full for macros, ... and loop
 until job is found to be of no more use; this is to say when source and destination
 are the same. All this process is so made one more time than really needed. RosAsm
 Spoil most of compile time here. I have not found something faster with same flexibility.
 Setting a high bit on 'non equates words' saves about 1/7 of compile time.
;;
_________________________________________________________________________________________

Proc ClearDoneHighBit:
    Arguments @pInput, @pSourceLenght
    Local @InsideText
    Uses esi, ecx

    mov eax D@pInput | mov esi D$eax
    ;mov esi D$CodeSourceA,
    mov eax D@pSourceLenght | mov ecx D$eax;ecx D$StripLen
    mov D@InsideText &FALSE
    Do
        On B$esi = TextSign, xor D@InsideText &TRUE
        On D@InsideText = &FALSE, and B$esi 00_0111_1111
        inc esi
        dec ecx
    Loop_Until ecx = 0

EndP

; Fixed in 03/09/2023. v. RosAsm2055b2022d2.exe
Proc ReplaceEquOnly:

    mov B$UnfoldingRotations 0
L0: inc B$UnfoldingRotations | On B$UnfoldingRotations = INFINITE_LOOP_LIMIT, error D$InfiniteLoopPtr

    mov D$MacroJobIsOver &TRUE
    mov esi D$InstructionA, edi D$InstructionB

    ; SourceB  >  SourceA
    call ReplaceEquates D$InstructionA, D$InstructionB, MacroJobIsOver, D$EquateList, D$EquateListSize
    mov D$StripLen eax

    ;mov ecx edi | sub ecx D$InstructionB
    ;mov D$StripLen ecx

    If B$MacroJobIsOver = &FALSE
        Exchange D$InstructionA D$InstructionB
        Exchange D$InstructionAEnd D$InstructionBEnd | jmp L0<<
    End_If

    mov esi D$InstructionB, edi D$InstructionA
    call ExpressionParser                       ; SourceA  >  SourceB
    mov ecx edi | sub ecx D$InstructionA | mov D$StripLen ecx

 ;  cmp D$MacroJobIsOver &TRUE | jne L0<        ; set by 'NestingCheck' when over > SourceB

EndP

[MacroModifiedExpression: ?]

; Fixed in 03/09/2023. v. RosAsm2055b2022d2.exe
[INFINITE_LOOP_LIMIT 255];128]

;;
    We need an error check or things like:

    If ecx < D@PatternSize || D@PatternSize = 0
        xor eax eax
        ExitP
    End_If

    If ecx < D@PatternSize, || D@PatternSize = 0
        xor eax eax
        ExitP
    End_If


This are being assembled without any error msg whatsoever

;;

Proc ReplaceMacAndEqu:
    Local @MacroModifiedExpression, @UnfoldingRotations

    mov D@UnfoldingRotations 0

    ..Do

        inc D@UnfoldingRotations
        On D@UnfoldingRotations = INFINITE_LOOP_LIMIT, error D$InfiniteLoopPtr

        mov D$MacroJobIsOver &TRUE
        mov esi D$InstructionA, edi D$InstructionB

        ; zReplaceEquates
        call ReplaceEquates InstructionA, InstructionB, MacroJobIsOver, D$EquateList, D$EquateListSize
        mov D$StripLen eax

        ...If B$MacroJobIsOver = &FALSE
            ;call ExchangPointers D@pInputInstruction, D@pOutputInstruction
            Exchange D$InstructionA D$InstructionB
            Exchange D$InstructionAEnd D$InstructionBEnd; | jmp L0<<
        ;End_If
        ...Else

            .Do
                mov D@MacroModifiedExpression &FALSE
                call ParaMacrosParser InstructionA, InstructionB, StripLen, MacroModifiedExpression ; uses ExchangPointers
                mov esi D$InstructionB, edi D$InstructionA
                call ExpressionParser
                ; We have to do this here (and not before the RET of
                ; 'ExpressionParser') because 'ExpressionParser' is
                ; also called from 'ReplaceEquOnly':

                ;call RemoveUneededDataCodeSource D$InstructionB, esi, D$StripLen
                ;call RemoveUneededDataCodeSource D$InstructionA, edi, D$StripLen
                mov ecx edi | sub ecx D$InstructionA | mov D$StripLen ecx
                ;call ExchangPointers D@pInputInstruction, D@pOutputInstruction
                Exchange D$InstructionA D$InstructionB
                Exchange D$InstructionAEnd D$InstructionBEnd
                inc D@UnfoldingRotations
                On D@UnfoldingRotations = INFINITE_LOOP_LIMIT, error D$InfiniteLoopPtr
            .Loop_Until D@MacroModifiedExpression = &FALSE

            mov esi D$InstructionB, edi D$InstructionA
            call ReplaceOneMacro esi, edi, D$StripLen
            ;;;;;;;;;;;;;;;;;;; Remove EOI, meEOIs and Spaces right after an EOI:
            ; mov D$edi 0
            mov esi D$InstructionA, edi esi
            .While B$esi <> 0
                lodsb | stosb
                If al < Separators
                    While B$esi = meEOI | inc esi | End_While
                End_If
            .End_While
            ;;;;;;;;;;;;;;;;;;
            mov ecx edi | sub ecx D$InstructionA

            ; If D$InstructionA = EOI, EOI (Cases of empty outputs - impossible actually -):
;L2:
            If ecx <= 2
                mov edi D$InstructionA, B$edi EOI, D$edi+1 'NOPE', B$edi+5 EOI
                mov D$StripLen 6 | ExitP
            End_If

            If ecx <> D$StripLen
                mov D$MacroJobIsOver &FALSE
                ; On D@UnfoldingRotations = 0FF, hexprint 6
                On D@UnfoldingRotations = INFINITE_LOOP_LIMIT, error D$InfiniteLoopPtr
            End_If
            mov D$StripLen ecx
;L9:
        ...End_If
        ; set by 'NestingCheck' when over > SourceB
    ..Loop_Until D$MacroJobIsOver = &TRUE

EndP
_____________________________________________________________________________________________________________________________

Proc zReplaceEquOnly:
    Arguments @pInPutInstr, @pOutputInstr, @pInstrLenght, @pExpressionA, @pExpressionB
    Local @MacroJobIsOver, @UnfoldingRotations, @NewLenght
    Uses esi, edi

    mov D@UnfoldingRotations 0
    Do
        inc D@UnfoldingRotations
        If D@UnfoldingRotations = INFINITE_LOOP_LIMIT
            error D$InfiniteLoopPtr
        End_If

        mov eax D@pInPutInstr | mov esi D$eax
        mov eax D@pOutputInstr | mov edi D$eax

        lea eax D@MacroJobIsOver
        ;call zReplaceEquates D$InstructionA, D$InstructionB, D$EquateList, D$EquateListSize, eax
        call zReplaceEquates esi, edi, D$EquateList, D$EquateListSize, eax
        ;mov D$StripLen eax
        mov D@NewLenght eax

        ; and switch both Code and Statements. Copy the output contents to input and vice-versa.
        ;call ExchangPointers InstructionA, InstructionB
        call ExchangPointers D@pInPutInstr, D@pOutputInstr
        ;call ExchangPointers InstructionAEnd, InstructionBEnd
        ;Exchange D$InstructionA D$InstructionB, D$InstructionAEnd D$InstructionBEnd
    Loop_Until D@MacroJobIsOver <> &FALSE

    ; update lenght
    mov eax D@NewLenght | mov edi D@pInstrLenght | mov D$edi eax

    ; not necessary to zero the memory here, but i need to see if the output is ok. Delete this later
    mov esi D@pOutputInstr | call 'RosMem.ZeroMemory' D$esi, D$edi
    ;call zExpressionParser D$InstructionA, D$InstructionB, D$StripLen, ExpressionA, ExpressionB

    call zExpressionParser D@pInPutInstr, D@pOutputInstr, D@pInstrLenght, D@pExpressionA, D@pExpressionB

EndP

;;
    InPutInstr - The input instruction data (Tipycally was set to InstructionA)
    OutputInstr - The output instruction data (Tipycally was set to InstructionB)
    hEquateList - EquateList table to be used in GetFromQwordCheckSum function (Typically was set to EquateList)
    hEquateListLimit - EquateListLimit table to be used in GetFromQwordCheckSum function (Typically was set EquateListLimit)

    Return Value: Returns the size (in bytes) of the copied data on output

Fixed in 07/09/2023
;;

Proc zReplaceEquates:
    Arguments @InPutInstr, @OutputInstr, @hEquateList, @EquateListSize, @pMacroJobIsOver
    local @pMacrodata, @MacroDataLenght, @IsJobOver
    Uses esi, edi, ecx

    mov esi D@InPutInstr
    mov edi D@OutputInstr
    mov D@IsJobOver &TRUE

    .While B$esi <> 0
        ..If B$esi = TextSign
            call CopyStatementText esi, edi | add esi eax | add edi eax
            movsb
        ..Else_If B$esi < LowSigns
            movsb
;;
            ; In case, if the 1st found byte is '0', it obviusly anumbers, and also means
            ; it is TextSign, so simply copy the whole data.
            If B$esi = '0' ; no need for thios here
                ; Simple copy (numbers, non-Equates)
                call CopyFullStatement esi, edi | add esi eax | add edi eax
            End_If
;;
        ..Else_If_And B$esi >= '0', B$esi <= '9'
            ; Simple copy (numbers, non-Equates):
            call CopyFullStatement esi, edi | add esi eax | add edi eax

        ..Else
            ; Skip non-Equates:
            Test_If B$esi 00_1000_0000
                call CopyFullStatement esi, edi | add esi eax | add edi eax
            Test_Else
                ; Is it in EquateList:
                call GetFromQwordCheckSum esi, D@hEquateList, D@EquateListSize, CheckSumsRecords
                If eax = &FALSE
                    ; Not an Equate:
                    ; the OR will only happens if the Byte is > '9' and <= LowSigns
                    On B$esi <= LowSigns, or B$esi 00_1000_0000
                    ; Simple copy (numbers, non-Equates)
                    call CopyFullStatement esi, edi | add esi eax | add edi eax
                Else
                    mov D@pMacrodata eax
                    ; Equate body in 'MacroData' (equ and mac body are all in 'Macrodata'):
                    call GetFullStatementlenght eax | inc eax | add eax D@pMacrodata
                    mov ecx D$eax+EquateListItem.DataSizeDis | mov D@MacroDataLenght ecx ; MacroListItem.DataSizeDis ?
                    call 'RosMem.FastMemcpy' edi, D$eax+EquateListItem.DataPtrDis, ecx
                    add edi D@MacroDataLenght
                    mov D@IsJobOver &FALSE
                    ; Skip the done Equate:
                    call GetFullStatementlenght esi | add esi eax
                End_If
            Test_End
        ..End_If
    .End_While

    mov esi D@pMacroJobIsOver | mov eax D@IsJobOver | mov D$esi eax
    mov B$edi 0
    mov eax edi | sub eax D@OutputInstr

EndP

Proc zReplaceEquatesInternal:

EndP

; Now needs to fix this monster

;;
    InPutInstr(in) - The input instruction data (Tipycally was set to InstructionA)
    OutputInstr(out) - The output instruction data (Tipycally was set to InstructionB)
    InstrLenght(in/out) - Tehe lenght of the inputed Instructtion.
    hEquateList - EquateList table to be used in GetFromQwordCheckSum function (Typically was set to EquateList)
    hEquateListLimit - EquateListLimit table to be used in GetFromQwordCheckSum function (Typically was set EquateListLimit)

    Return Value: Returns the size (in bytes) of the copied data on output
;;
[EQUATES_AND_MACRO_DONE_FLAG 00_0111_1111]

Proc zExpressionParser:
    Arguments @pInPutInstr, @pOutputInstr, @pInstrLenght, @pExpressionA, @pExpressionB
    Local @InstructionEnd, @OutputStart
    Uses esi, edi, edx, ecx, ebx

    mov eax D@pInPutInstr | mov esi D$eax
    mov eax D@pInstrLenght | mov ecx D$eax | add ecx esi | mov D@InstructionEnd ecx
    mov eax D@pOutputInstr | mov edi D$eax | mov D@OutputStart edi


    ;mov esi D$InstructionA, edi D$InstructionB
    ;mov edx esi | add edx D$Striplen | mov D@InputLimit edx

    mov B$InsideExpression &FALSE, B$RealHexaSize 0
    mov ebx 0, ecx 0
L0:
    .While esi < D@InstructionEnd
        ....If B$esi = TextSign
            call CopyStatementText esi, edi | add esi eax | add edi eax
            movsb
        ....Else

            ...If B$esi = OpenSign
                movsb
                ;inc esi
                ..If B$InsideExpression = &FALSE
                    .If B$esi-2 = memMarker
                        mov al B$esi-3 | and al EQUATES_AND_MACRO_DONE_FLAG;00_0111_1111 ; Mask Equates and Macros Done Flag.
                        If al = 'F'
                            mov B$RealHexaSize 8
                        Else_if al = 'R'
                            mov B$RealHexaSize 16
                            mov B$RealExpression &TRUE
                        Else
                            mov B$RealExpression &FALSE
                        End_If
                    .Else
                        mov B$RealExpression &FALSE
                    .End_If
                    mov ebx 0, ecx 0
                    mov D$StartOfSourceExpression esi, D$StartOfDestinationExpression edi

                ..End_If
                inc ebx | inc ecx | mov B$InsideExpression &TRUE

            ...Else_If B$esi = CloseSign
                On ecx = 0, error D$ParenthesisPtr
                dec ecx
                movsb

            ...Else_If B$esi = 0
                On B$InsideExpression = &TRUE, error D$ParenthesisPtr
                call CheckBracketExpression esi, D@InstructionEnd
                movsb ; ?
            ...Else
                movsb
            ...End_If

            ..If ebx > 0
                .If ecx = 0
                    If B$RealExpression = &TRUE
                        call ComputeRealExpression esi, D$StartOfSourceExpression, ebx, D@pExpressionA, D@pExpressionB
                    Else
                        call ComputeExpression esi, D$StartOfSourceExpression, ebx, D@pExpressionA, D@pExpressionB
                    End_If
                    mov edi D$StartOfDestinationExpression
                    mov eax D@pExpressionA | call 'FastCRT.StrCpyEx' edi, D$eax
                    add edi eax
                    mov ebx 0, ecx 0, B$InsideExpression &FALSE
                    mov B$MacroModifiedExpression &TRUE ; SEEMS USELESS
                ;.Else
                 ;   movsb
                .End_If
            ;..Else
             ;   movsb
            ..End_If
        ....End_If

    .End_While

    ; Update instruction lenght before we exchange the pointers to them
    mov eax edi | sub eax D@OutputStart | mov ecx D@pInstrLenght | mov D$ecx eax
    ;mov ecx edi | sub ecx D$InstructionB | mov D$StripLen ecx

    ;Exchange D$InstructionA D$InstructionB, D$InstructionAEnd D$InstructionBEnd
    call ExchangPointers D@pInPutInstr, D@pOutputInstr

EndP

;;
Proc zWriteExpressionResult:
    Arguments @Input, @Output

    ;push esi
    ;mov esi D@Input
    ;mov edi D@Output
    call 'FastCRT.StrCpyEx' D@Output, D@Input
        ;mov esi D$ExpressionA, edi D$StartOfDestinationExpression

     ;   While B$esi > 0
      ;      movsb
       ; End_While
    ;pop esi

EndP
;;
_________________________________________________________________________________________________________________________________

;;
 In previous versions, 'ReplaceMacAndEqu' was called from AsmMain and all replacement job
 was done at once. This new version cuts the job in as tiny parts as possible in order
 to avoid no use loop analyzes.

 First, as Data brackets are stored at the begining of the cleaned source (and can't
 contain any Macro), we compute them one set by one set, only Equates replacement.

 Second, each instruction is done in turn. All this saves about 15% of replacement job.
 2 wide tables are used to store the parts, and exchanges are done between the pointers
 just because i do not wish to rewrite it all for more accurate namings.
;;

[InstructionA: ?  InstructionB: ?   InstructionAEnd: ?  InstructionBEnd: ?
 CodeSourceBpointer: ?  CodeSourceApointer: ?
 OpenType: ?  CloseType: ?]




;;
  NewReplaceMacAndEqu
  
        zReplaceEquOnly
                zReplaceEquates
                zExpressionParser
        
        ReplaceMacAndEquStatement
        ReplaceMacAndEqu
                zReplaceEquates
                ParaMacrosParser
                        UnfoldDataParameter
                        UnfoldMacroParameter
                zExpressionParser
                        CheckBracketExpression
                        ComputeRealExpression
                        ComputeExpression
                        WriteExpressionResult
                ReplaceOneMacro
                        MacroWithIf
                        ReplaceFromMacroData
                        NestingCheck
;;

[DummyCounter: D$ 0]
; see also NewCountStatements
Proc NewReplaceMacAndEqu:
    Arguments @pInput, @pOutput, @pInputLenght

    ; Initializations:
    call ClearMacroVariable MacrosVariablesTable

    call 'RosMem.VMemAlloc' InstructionA, D$StripLen
    add eax D$StripLen | Align_On PageSize eax | mov D$InstructionAEnd eax

    call 'RosMem.VMemAlloc' InstructionB, D$StripLen
    add eax D$StripLen | Align_On PageSize eax | mov D$InstructionBEnd eax

    mov B$ErrorLevel 0, D$BracketCounter 0

    move D$StatementsPtr D$StatementsTable,
         D$CodeSourceBpointer D$CodeSourceB,
         D$CodeSourceApointer D$CodeSourceA

    mov edi D$CodeSourceBpointer

;;
  The Source has been re-organized: Brackets first // Code Statements last. The
  Brackets sets do not need anything else but the Equates jobs. So, we parse them,
  first. Once an EOI is encounted, this first job is over:
;;

    mov esi D$CodeSourceApointer, edi D$InstructionA
    .While B$esi <> EOI

        ; Take a copy one Bracket Statement:
        mov al B$esi ; copy B$esi to al. Forget the lodsb because it will increment esi, bypassing the good pointer
        mov B$OpenType al; <--- I added only this to it points to the proper place on the next instruction, so what is being copied to edi is the starting byte (014)
        Do
            If B$esi = TextSign
                call CopyStatementText esi, edi | add esi eax | add edi eax
                movsb
            Else
                movsb
            End_If
            On B$esi = CloseVirtual, jmp L1>
        Loop_Until B$esi = CloseBracket
        L1:
            mov al B$esi | mov B$CloseType al | movsb

        ; Keep track of the real Source:
        mov D$CodeSourceApointer esi
        ; Set an end-mark:
        mov B$edi 0 ; <-------- Here i added too.. We need to set the last byte to 0, and not edi-1.
                    ; Othewise we are erasing the good final ending mark (edi was already incremented during the loop,
                    ; so the proper place is edi and not edi-1

        inc D$BracketCounter ; basically just for error message
        ; <<<<<<<<<<<<<<<< I'm here to fix it.
        call zReplaceEquOnly InstructionA, InstructionB, StripLen, ExpressionA, ExpressionB
        add D$StatementsPtr 4
        ; Copy the Bracket Statement back to CodeSourceB:
        mov esi D$InstructionA, edi D$CodeSourceBpointer

        mov al B$OpenType | stosb
        inc esi ; <---- Ok we want to copy to edi, but on stosb we already copied the 1st byte 014 to edi. So, to avoid duplications, we simply increment esi to the next byte
        call 'FastCRT.StrCpyEx' edi, esi | add edi eax | add esi eax

        dec edi ; decrease edi to we put the proper close type here
        mov al B$CloseType | stosb ; put the CloseType at the real end of our data. (After the string)

        mov D$CodeSourceBpointer edi
        mov esi D$CodeSourceApointer
        mov edi D$InstructionA

    .End_While


;L0:
    ; delete below. Just to chedk where the error is
    ;mov esi D$CodeSourceBpointer | sub esi D$CodeSourceB

    mov esi D$CodeSourceApointer
    sub D$StatementsPtr 4
    mov B$ErrorLevel 0, D$StatementsCounter 0

;[LenghtOfBracketStatements: ?]

;    mov eax D$CodeSourceApointer | sub eax D$CodeSourceA | mov D$LenghtOfBracketStatements eax

  ; Take a copy for the Macros jobs:
;L0:
    .Do
        mov edi D$InstructionA
        mov al EOI | stosb
        Do
            movsb
        Loop_Until B$esi-1 = EOI
        mov D$CodeSourceApointer esi | mov al EOI | stosb | stosb
        inc D$StatementsCounter
        ;<<<<<<<<<<<<<<<<<<<<<<<<<<<<< This should return True or false
        call ReplaceMacAndEqu
        add D$StatementsPtr 4
        mov esi D$InstructionA, edi D$CodeSourceBpointer | lodsb

    L5: lodsb | stosb | cmp al EOI | jne L5<

        mov D$CodeSourceBpointer edi | mov esi D$CodeSourceApointer
    ;cmp B$esi EOI | jne L0<<
    .Loop_Until B$esi = EOI
    ;call RemoveUneededDataCodeSource D$CodeSourceB, D$CodeSourceBpointer, D$SourceLen
    ;call RemoveUneededDataCodeSource D$CodeSourceA, D$CodeSourceApointer, D$SourceLen

    movsb

    Exchange D$CodeSourceA D$CodeSourceB

    push edi
        inc edi | sub edi D$CodeSourceA | mov D$StripLen edi
    pop edi
    mov eax ((EOI shl 24)+(EOI shl 16)+(EOI shl 8)+EOI)  | stosd   ; security

    call 'RosMem.VMemFree' D$InstructionA | mov D$InstructionA 0
    call 'RosMem.VMemFree' D$InstructionB | mov D$InstructionB 0
    call ClearDoneHighBit CodeSourceA, StripLen

EndP

___________________________________________________________________________________________________________________________________
___________________________________________________________________________________________________________________________________

; PE Import section construction

; uses 3 tables:   ApiListA to store zero ended api calls
;                  ApiListB to store function name with a number at first for Dll
;                  DllList  to store Dll names
___________________________________________________________________________________________________________________________________


[ALEOD 0FF]       ; Api Lists End Of Data


;[Align_on | add #2 #1-1 | and #2 0-#1]
; Same for Aligning on a Variable-defined-Alignment (eax broken):
;;
[Align_on_Variable | push eax
                         mov eax #1 | dec eax | add #2 eax | xor eax 0-1 | and #2 eax
                     pop eax]
;;

[DllNumber: 0  FunctionNumber: 0  ImportHeaderPtr: 0   ImportTablePtr: 0]


Proc InitApiTables:
    Uses edi

    mov ax 0FF00                               ; in memory: 00 FF end mark
    mov edi D$ApiListA | mov W$edi ax
    mov edi D$ApiListB | mov W$edi ax
    mov edi D$DllList  | mov W$edi ax

EndP

;;
 Test that api call is in the good form:  CALL 'LIB.Function' (one point, no space, not
 open text and turn dll name upper case to prevent from double storage).
 Return: EBX = lenght / ECX = lenght-1  (- last "'")

The maximum allowed size of a dll api functon is 4096 bytes as explained at:
https://learn.microsoft.com/en-us/cpp/error-messages/compiler-warnings/compiler-warning-level-1-c4503?view=msvc-170&redirectedfrom=MSDN

"Compiler Warning (level 1) C4503
'identifier' : decorated name length exceeded, name was truncated
The decorated name was longer than the compiler limit (4096), and was truncated. To avoid this warning and the truncation,
reduce the number of arguments or the name lengths of identifiers used. Decorated names that are longer than the compiler
limit have a hash applied and are not in danger of a name collision.

Also, the maximum lenght of a dll name itself is 256 bytes long - https://lubiki.keeperklan.com/other_docs/peresec_c.htm  See  MAX_EXPORT_NAMELEN 255
And the extnsion name cannot be longer then 3 bytes


Valid return values:
0 = when the text found is not a api or dll name, but a valid string (maximum of 4 chars). ex: mov eax 'guga'
Also will return the lenght of the text string if a valid dll is found
;;

[API_CHECK_INVALID 0-1]
[API_CHECK_STRING_SIZE_ERR 0-2]
[API_CHECK_DLL_NAME_ERR 0-3]
[API_CHECK_DLL_EXT_ERR 0-4]
[API_CHECK_DLL_APINAME_ERR 0-5]

Proc TestGoodApiCall:
    Arguments @Input
    Local @DllNameSize, @ExtSize, @ApiNameSize
    Uses esi, ecx, ebx, edx

    mov esi D@Input
    mov D@DllNameSize 0
    mov D@ExtSize 0
    mov D@ApiNameSize 0
    xor ecx ecx
    xor ebx ebx
    mov edx D$esi ; save a copy of the 1st 4 bytes of esi to restore later if needed
    .Do
        .If B$esi = '.'
            inc ebx
        .Else_If ebx = 0
            If_And B$esi >= 'a', B$esi <= 'z'
                sub B$esi 32
            End_If
        ;.Else_If B$esi = '.'
        ;    inc ebx
        .Else_if_Or B$esi = Space, ecx >= PAGESIZE, ebx >= 3 ; here it was 1600, but extremelly weird mangled names may contains a maximum theorical value of 4096
            ;xor eax eax
            mov eax API_CHECK_INVALID
            ExitP
;;
            mov esi D@Input
            mov B$ErrorLevel 6
            mov edi D$ApiListA  ; just to store zero ended name for error search
            While B$esi > TextSign
                movsb
            End_While
            mov al 0 | stosb
            mov esi D$ApiListA
            Error D$BadApiPtr
;;

        .End_If

        If ebx = 0
            inc D@DllNameSize
        Else_if_And ebx = 1, B$esi <> '.'
            inc D@ExtSize
        Else_if_And ebx = 2, B$esi <> '.'
        ;Else
            inc D@ApiNameSize
        End_If

        inc esi
        inc ecx
    .Loop_Until B$esi = TextSign

    mov eax ebx

    .If eax = 0 ; No '.' means we are dealing with a normal string.
        If ecx > 4 ; error .But, also it cannot be bigger then 4 bytes. Ex: mov eax 'Guga123456'
            mov eax API_CHECK_STRING_SIZE_ERR
        Else
            ; ok, we are not dealing with a api but a regular 4 chars string. Ex: mov eax 'Guga'. We must exit the proper flag
            ; and also restore the proper bytes we previsously converted to upper case
            mov esi D@Input
            mov D$esi edx
        End_If
    .Else_if D@DllNameSize > 256
        mov eax API_CHECK_DLL_NAME_ERR
    .Else_if D@ExtSize > 3
        mov eax API_CHECK_DLL_EXT_ERR
    .Else_if D@ApiNameSize > PAGESIZE
        mov eax API_CHECK_DLL_APINAME_ERR
    .Else
        mov eax esi | sub eax D@Input
    .End_If

EndP

Proc TestGoodApiCall_Old:
    Arguments @Input
    Uses esi, ecx, ebx

    mov esi D@Input
    xor ecx ecx
    xor ebx ebx
    .Do
        .If ebx = 0
            If_And B$esi >= 'a', B$esi <= 'z'
                sub B$esi 32
            End_If
        .Else_If B$esi = '.'
            inc ebx
        .Else_if_Or B$esi = Space, ecx >= 1600, ebx >= 3 ; here it was 1600, but extremelly weird mangled names may contains a maximum theorical value of 4095
            xor eax eax
            ExitP
;;
            mov esi D@Input
            mov B$ErrorLevel 6
            mov edi D$ApiListA  ; just to store zero ended name for error search
            While B$esi > TextSign
                movsb
            End_While
            mov al 0 | stosb
            mov esi D$ApiListA
            Error D$BadApiPtr
;;

        .End_If
        inc esi
        inc ecx
    .Loop_Until B$esi = TextSign

    mov eax ebx

    If_And eax = 0, ecx > 4
    End_If

EndP
 ________________________________________________________________________________________

; storage of all encounted api calls in ApilistA:
; 5 =  CALL 'LIBRARY.Function'

;;
    pFlag = Pointer to a Flag indicating either the function stored a Dll+Api or a Regular String (not an api, but a string smaller then 4 bytes)
            Equates used
            [API_CHECK_VALID_DLL 0]
            [API_CHECK_VALID_STRING 1]
;;

;[API_CHECK_VALID_DLL 0]
[API_CHECK_STRING_ONLY 0-1]
;[API_CHECK_ON_ERROR 2]

Proc StoreApi:
    Arguments @Input, @Output;, @pErrStatus
    Uses esi, edi

;    mov ebx D@pErrStatus | mov D$ebx API_CHECK_ON_ERROR
    mov esi D@Input
    mov edi D@Output

    call TestGoodApiCall esi
    .If eax = API_CHECK_INVALID
;        mov esi D@Input
;        mov B$ErrorLevel 6
;        mov edi D@Output; just to store zero ended name for error search
;        While B$esi > TextSign
;            movsb
;        End_While
;        mov al 0 | stosb
;        mov esi D@Output
;        Error D$BadApiPtr ; ViewCookedError
        call CopyStatementText esi, edi | mov B$edi+eax 0
        call DisplayError edi, D$BadApiPtr, 6, &FALSE, &NULL
        xor eax eax


    ;PUSHAD
    ;POPAD
    ;MOV EAX D$BADAPIPTR
    ;JMP OUTONERROR

    .Else_If eax = API_CHECK_STRING_SIZE_ERR
        call CopyStatementText esi, edi | mov B$edi+eax 0
        call DisplayError edi, D$TxtTooMuchPtr, 6, &TRUE, &NULL
        xor eax eax
    .Else_If eax = API_CHECK_DLL_NAME_ERR
        call CopyStatementText esi, edi | mov B$edi+eax 0
        call DisplayError edi, D$BadDllNameLenghtPtr, 6, &TRUE, &NULL
        xor eax eax
    .Else_If eax = API_CHECK_DLL_EXT_ERR
        call CopyStatementText esi, edi | mov B$edi+eax 0
        call DisplayError edi, D$BadDllExtLenghPtr, 6, &TRUE, &NULL
        xor eax eax
    .Else_If eax = API_CHECK_DLL_APINAME_ERR
        call CopyStatementText esi, edi | mov B$edi+eax 0
        call DisplayError edi, D$BadApiNameLenghPtr, 6, &TRUE, &NULL
        xor eax eax
    .Else_If eax = 0
        ;mov D$ebx API_CHECK_STRING_ONLY
        mov eax API_CHECK_STRING_ONLY
    .Else
        ;mov D$ebx API_CHECK_VALID_DLL
        call CopyStatementText esi, edi | add esi eax | add edi eax
        movsb
        mov eax esi | sub eax D@Input
    .End_If
;;
    If eax = 0
        mov esi D@Input
        mov B$ErrorLevel 6
        mov edi D@Output;$ApiListA  ; just to store zero ended name for error search
        While B$esi > TextSign
            movsb
        End_While
        mov al 0 | stosb
        mov esi D@Output;$ApiListA
        Error D$BadApiPtr ; ViewCookedError
    End_If
;;

;    call CopyStatementText esi, edi | add esi eax | add edi eax
;    movsb

;    mov eax esi | sub eax D@Input
;;
L0: lodsb | cmp al TextSign | je L1>
      stosb | jmp L0<                    ; write in ApilistA
L1: mov al 0 | stosb
;;
;ret
EndP

; Simple copy of api calls into 'ApiListA' by 'StoreApi'.
; 'ApiListA' will be: LIBRARY.Function, 0, LIBRARY.Function, 0, ... 0FF

;;
    Return &TRUE on sucess
    Return &FALSE in failure
    
;;

Proc SearchForApis:
    Arguments @Input, @Output, @InputSize
    Local @CurSize, @EndOfFile, @IsApiString, @GoodApiCnt
    Uses esi, edi, ebx

    mov D@GoodApiCnt 0
    mov esi D@Input
    mov edi D@Output
    mov eax D@InputSize | mov D@CurSize eax
    add eax esi | mov D@EndOfFile eax

    While B$esi <> EOI
        inc esi
    End_While
;    inc esi
    ; Regular Rosasm Api calls:
    .Do
        ...If D$esi = 'CALL'    ; CALL '
            If W$esi+4 = ((TextSign shl 8)+Space)
                add esi 6
                ;lea eax D@IsApiString
                call StoreApi esi, edi;, eax
                On eax = 0, ExitP; error
                If eax = API_CHECK_STRING_ONLY
                    call GetStatementTextlenght esi ; a message error should be here. Ex: call 'guga'
                    mov eax 4
                Else
                    add edi eax
                    inc D@GoodApiCnt
                End_If
                add esi eax

            Else
                inc esi
            End_If
            ; For fancyful things for Disassemblies re-compilation: Store in eax +1 for each TextSign, +1 for each '.', +1 if lenght > 6.
            ; Must have: 1 or two '.' // 2 TextSigns // be longer than '..xx' (6 Chars).
        ...Else_If B$esi = Textsign

            inc esi
            call StoreApi esi, edi
            On eax = 0, ExitP
            If eax = API_CHECK_STRING_ONLY
                call GetStatementTextlenght esi
                ;mov eax 4
            Else
                add edi eax
                inc D@GoodApiCnt
            End_If
            add esi eax
;;
            If W$esi+1 = ((TextSign shl 8)+Space)
                mov eax eax
            Else
                mov eax eax
            End_If
            ;call StoreApi esi, edi
            ;Do
             ;   inc esi
            ;Loop_Until B$esi <> Textsign

            inc esi
            mov eax 1
            mov ebx esi

            While B$esi > LowSigns
                If B$esi = '.'
                    inc ah
                ; Else_If B$esi < '0'  ; Dement Chars in some Api Names !!!!.... :(
                ;   jmp L5>
                Else_If B$esi > 'z'
                    inc esi
                    jmp L5>
                End_If
                inc esi
            End_While

            On B$esi = TextSign, inc al
            On ah = 2, dec ah       ; 2 '.' allowed in:  mov eax 'MODULE.ext.Funtion'
            .If eax = 01_02
                mov ecx esi | sub ecx ebx
                If ecx > 6
                    mov esi ebx
                    ;lea eax D@IsApiString
                    call StoreApi esi, edi;, eax
                    ;call StoreApi esi, edi; | jmp L0<<
                    On eax = 0, ExitP ; error
                    On D@IsApiString = &TRUE, inc D@GoodApiCnt
                    add esi eax
                    add edi eax
                Else
                    inc esi
                End_If
            .Else
                inc esi
            .End_If
;;
        ...Else_If D$esi = ((EOI shl 24)+(EOI shl 16)+(EOI shl 8)+EOI)
            jmp L6>
        ...Else
            inc esi
        ...End_If

L5:
        ;dec D@CurSize
    .Loop_Until esi >= D@EndOfFile;D@CurSize = 0

L6:
    ..If D@GoodApiCnt <> 0
    ;..If edi = D$ApiListA
        .If D$SavingExtension <> '.DLL'
            call 'USER32.MessageBoxA' D$hwnd, {"Are you sure you want to continue assemblying this?" 0}, D$NoApiPtr, &MB_SYSTEMMODAL__&MB_ICONEXCLAMATION__&MB_YESNO
            If eax = &IDNO
                mov B$CompileErrorHappend &TRUE, D$NextSearchPos 0
                call CloseProgressBar
                call ReleaseAsmTables
                xor edi edi
           End_If
        .End_If
        mov eax edi
    ..Else
        ; end mark for ApiList (strings are zero ended)
        ;mov al ALEOD |  stosb
        mov B$edi ALEOD
    ..End_If

EndP
;;
'ApiListA' may contain 3 different forms o api calls: 
> MODULE.Function, 0, MODULE.ext.Function, 0, Function, 0...
We turn them all into:
> MODULE.ext.Function, 0, MODULE.ext.Function, 0, MODULE.ext.Function, 0...
;;
FullfillApiList:
    mov D$ModuleHandlesListPointer ModuleHandlesList

  ; First generalise the found MODULE(s) to all naked 'Function'(s)
    mov esi D$ApiListA, edi D$ApiListB

    call FullfillWithExtensions esi, edi
    mov edi eax

    mov esi D$ApiListA | While B$esi = 0 | inc esi | End_While

    call FullfillWithoutExtensions esi, edi
    mov edi eax

    mov B$edi ALEOD
    Exchange D$ApiListA D$ApiListB

    mov ebx D$ModuleHandlesListPointer, D$ebx 0

; Test for viewing the new Api List:
;;
    mov esi D$ApiListA
    .While B$esi <> ALEOD
        howMe esi
        While B$esi <> 0 | inc esi | End_While | inc esi
    .End_While
    Error BadApi
;;

  ; Now, verify that 'ApiListB' is entirely zeroed:

    mov esi D$ApiListB
    .While B$esi <> ALEOD
        If B$esi <> 0
            mov B$ErrorLevel 6 | Error D$BadApiPtr
        End_If
        inc esi
    .End_While
ret

;;

For calling Functions in other Files than DLLs, this is directly available for *.drv, *.sys, *exe Files. For other exotic Files, you have to provide the extension by yourself:

call 'EXOTIC.fth.Function' msg

The great thing with this is that you will never have to browse on the Net to find some missing '.Lib' or '.Inc' (MASM users know what I mean, right? ;)
;;

Proc FullfillWithExtensions: ; 'FullfillWithoutExtensions'
    Arguments @Input, @Output
    Local @hDLL, @DllNameStart, @DllFunctionName, @CurInputPos, @pIsLoadedinProcess
    Uses esi, edi, ecx, edx;, ebx

    mov esi D@Input
    mov edi D@Output

    ..While B$esi <> ALEOD

        mov D@hDLL 0

        ;mov ebx esi
        mov D@CurInputPos esi
        mov edx 0
        mov ecx 0
        While B$esi <> 0
            inc esi
            .If B$esi = '.'
                If edx = 0
                    lea edx D$esi+1
                Else_If ecx = 0
                    mov ecx edx | lea edx D$esi+1
                Else
                    Error D$BadApiPtr
                End_If
            .End_If
        End_While
      ; Here, edx > Start of Function Name,
      ;       ecx > Start of Module Extension,
      ;       ebx > Start of Module Name
      ;       esi > ending 0
        ..If ecx <> 0
          ; Cases of 'MODULE.ext.Function':
            mov eax edx | sub eax ecx
            If eax > 4
                mov B$ErrorLevel 6
                mov esi D@CurInputPos;ebx
                error D$BadApiPtr
            End_If

            ;mov esi ebx
            ;mov D$StartOfDllName edi | mov D$StartOfFunctionName edx
            mov D@DllNameStart edi | mov D@DllFunctionName edx
            mov esi D@CurInputPos;ebx

            While B$esi <> '.' | movsb | End_While | movsb

          ; HAL DLL cannot be loaded in User Mode (consider it like a .sys):
            mov B$WasSysModule &FALSE
            call IsItHAL D@DllNameStart;D$StartOfDllName

          ; Also, .sys Modules cannot be loaded like a DLL:
            mov eax D$esi; | mov D@pExt esi
            or eax 0202020
            On eax = 'sys.', mov B$WasSysModule &TRUE

            While B$esi <> '.' | movsb | End_While | mov D$edi 0

            .If D$CfgData.ApiCheckFlag <> &LOAD_LIBRARY_AS_DATAFILE;2
                If B$WasSysModule = &FALSE
                    ;lea eax D@hDLL
                    ;call VerifyModuleWithExtensionExist D$StartOfDllName, DllHandle
                    ;call VerifyFunctionExist D$DllHandle, D$StartOfFunctionName
                    lea ecx D@pIsLoadedinProcess
                    lea eax D@hDLL
                    call VerifyModuleWithExtensionExist D@DllNameStart, eax, MainName, D$CfgData.APICheckFlag, ecx;D$StartOfDllName, eax
                    call VerifyFunctionExist D@hDLL, D@DllFunctionName;$StartOfFunctionName

                End_If
            .End_If

            movsb | While B$esi <> 0 | movsb | End_While | movsb

            ;call EraseSameFunctions D$ApiListA, D$StartOfDllName, D$StartOfFunctionName
            call EraseSameFunctions D$ApiListA, D@DllNameStart, D@DllFunctionName

        ..End_If

        While B$esi = 0
            inc esi
        End_While

    ..End_While
;ret
    mov eax edi

EndP


[WasSysModule: WasHALdll: ?]

Proc IsItHAL:
    Arguments @DllNameStart

    mov eax D@DllNameStart, eax D$eax | or eax 0202020
    If eax = 'hal.'
        mov B$WasSysModule &TRUE
    Else_If eax = 'hal'
        mov B$WasSysModule &TRUE
    End_If

EndP

Proc FullfillWithoutExtensions: ; 'FullfillWithExtensions'
    Arguments @Input, @Output
    Local @hDLL, @DllNameStart, @DllFunctionName, @CurInputPos, @pIsLoadedinProcess
    Uses esi, edi, ecx, edx

    mov esi D@Input
    mov edi D@Output

    ..While B$esi <> ALEOD

        mov D@hDLL 0

        mov D@CurInputPos esi
        mov edx 0
        mov ecx 0
        While B$esi <> 0
            inc esi
            If B$esi = '.'
                lea edx D$esi+1 | jmp L1>
            End_If
        End_While

      ; Here, edx > Start of Function Name,
      ;       ebx > Start of Module Name
L1:
        ..If edx <> 0
            ; Cases of 'MODULE.Function'
            mov D@DllNameStart edi | mov D@DllFunctionName edx
            mov esi D@CurInputPos
            While B$esi <> '.'
                movsb
            End_While
            mov B$edi 0

            mov B$WasSysModule &FALSE
            call IsItHAL D@DllNameStart

            .If B$WasHALdll = &FALSE
                If D$CfgData.ApiCheckFlag <> &LOAD_LIBRARY_AS_DATAFILE;2
                    lea ecx D@pIsLoadedinProcess
                    lea eax D@hDLL
                    call VerifyModuleExist D@DllNameStart, eax, MainName, D$CfgData.APICheckFlag, ecx | stosd
                    call VerifyFunctionExist D@hDLL, D@DllFunctionName
                Else
                    mov D$edi '.dll' | add edi 4
                End_If
            .Else
                mov D$edi '.dll' | add edi 4
            .End_If

            C_call 'FastCRT.FormatStr' edi, {'%s' 0}, esi
            add edi eax | mov B$edi 0 | inc edi
            add esi eax
            call EraseSameFunctions D$ApiListA, D@DllNameStart, D@DllFunctionName

        ..End_If

        While B$esi = 0
            inc esi
        End_While

        If_And D@pIsLoadedinProcess = &FALSE, D@hDLL <> 0
            call 'kernel32.FreeLibrary' D@hDLL
        End_If

    ..End_While
    mov eax edi

EndP


; A 'MODULE.ext.Function' or a 'MODULE.Function' has been found, and recorded.
; We arase all other occurences of 'xxxxFunction':
[CopyOfFunctionName TrashString] ;: ? #32]

; Now, erase all other evocations of 'MODULE.ext.Function', 'MODULE.Function',
; 'Function', in 'ApiListA':

Proc EraseSameFunctions:
    Arguments @ApiListStruct, @DllNameStart, @FunctionNameStart
    Uses esi, edi, edx, ebx


    mov edi CopyOfFunctionName
    C_call 'FastCRT.FormatStr' edi, {'%s' 0}, D@FunctionNameStart
    mov B$edi+eax 0

    mov esi D@ApiListStruct
    mov edi CopyOfFunctionName
    mov bl B$edi

    ; edx used to test if the first name in ApiListA fits with the searched one:
    mov edx esi | inc edx

L1:     .While B$esi <> ALEOD
            lodsb

            ...If al = bl
                If esi = edx
                    ; Compare (Cases of very first api call in 'ApiListA' given without DLL)
                Else_If B$esi-2 = 0
                    ; Compare
                Else_If B$esi-2 = '.'
                    ; Compare
                Else
                    jmp L1<
                End_If
                push ebx, esi

                    dec esi | mov edi CopyOfFunctionName
L2:                 mov al B$esi, bl B$edi
                    On al <> bl, jmp L7>>
                    On al = 0, jmp L5>
                    On bl = 0, jmp L5>
                    inc esi | inc edi | jmp L2<
L5:                 or al bl
                    ..If al = 0               ; Same > arase:
                        mov edx esi
                        pop esi | push esi
                        mov ebx 0
                        While B$esi <> 0
                            dec esi | On B$esi = '.', inc ebx
                            cmp esi D@ApiListStruct | je L2>
                        End_While
                        inc esi
L2:                     .If ebx > 0
                            mov ebx D@DllNameStart
                            mov ebx D$ebx
                            On ebx = D$esi, jmp L2>
                                ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
                                ; New: for Disassemblies:
                                ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
                                If B$CopyOfFunctionName = '0'
                                    While B$esi <> 0 | inc esi | End_While | jmp L7>
                                End_If
                                ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
                                mov B$ErrorLevel 6 | error D$DoubleFunctionPtr
                        .End_If
L2:                     While B$esi <> 0 | mov B$esi 0 | inc esi | End_While
                    ..End_If
L7:             pop esi, ebx
            ...End_If

        .End_While

EndP


IsItNewDll:
    push edi
      mov edi D$DllList | mov ebx 0 | jmp L1>
L0:   mov al 0,  ecx 0FF
        repne scasb
      cmp B$edi ALEOD | jne L1>
        mov ebx 0 | jmp L9>
L1:     push esi edi
          mov ecx 0FF,  eax 0 | inc ebx
            repe cmpsb
          mov al B$edi-1,  ah B$esi-1
        pop edi esi
        cmp eax 02E00 | jne L0<         ; ('.' in ApiListA, 0 in DllList)
L9: pop edi
ret                                     ; >>> ebx = Dll #n or 0


IsItNewFunction:       ; edi > ApiListB end; esi > ApiListA function name; al > dll #n
    push edi
      mov bl al | mov edi D$ApiListB | jmp L1>
L0:   mov al 0,  ecx 0FF
        repne scasb
      cmp B$edi ALEOD | jne L1>             ; reach end ?
        mov al bl | jmp L9>
L1:   cmp B$edi bl | jne L0<
        inc edi
        push esi edi
          mov eax 0
L2:       mov al B$edi,  ah B$esi
          inc edi | inc esi
          cmp eax 0 | je L3>
          cmp ah al | je L2<
L3:     pop edi esi
        cmp eax 0 | jne L0<
L9: pop edi
    cmp al 0
ret                                         ; >>> ebx = Dll #n or 0


StoreDllName:
    cmp D$DllNumber 0 | je L1>
    call IsItNewDll | cmp ebx 0 | je L1>    ; if 0  >>>  new name to store

L0: lodsb | cmp al '.' | jne L0<
    inc esi
L3: lodsb | cmp al '.' | jne L3<
L4: mov eax ebx                             ; ebx from 'IsItNewDll'
ret

L1: push edi
        mov edi D$DllListPtr
      ; write a new "Dll" name (with Extension):
L2:     lodsb | stosb | cmp al '.' | jne L2<
        While B$esi <> '.' | movsb | End_While
        inc esi
        mov al 0 | stosb | mov B$edi ALEOD                     ; end mark
        mov D$DllListPtr edi | inc D$DllNumber | mov eax D$DllNumber
    pop edi
ret


SortApis:
    mov D$DllNumber 0,  D$FunctionNumber 0
    mov esi D$ApiListA,  edi D$ApiListB
    mov eax 0,  ebx 0
L0: cmp B$esi ALEOD | je L9>>
      call StoreDllName             ; return: ebx = 0 if new, else Dll #
      call IsItNewFunction          ; return: ebx = 0 if new, else Dll #
        ja L2>
L1:  lodsb
       cmp al 0 | jne L1<
         jmp L0<
L2:  stosb                          ; write dll #n
L3:  lodsb
     stosb                          ; write function name until 0
       cmp al 0 | jne L3<
         mov B$edi ALEOD | inc D$FunctionNumber | jmp L0<
L9: ret

;;
 "FreeLibrary" function does NOT really strip off the DLL from memory, if it is of no more use.
 This appends only when we exit our Process. So, After each DDL testing, we let it in memory.
 At each test, we first check if it is already loaded, instead.
;;
;[DllHandle: ?    StartOfDllName: ?    StartOfFunctionName: ?    RosAsmDLL: ?]

;[DllHandle: ?    StartOfDllName: ?    StartOfFunctionName: ?];    RosAsmDLL: ?]
;[StartOfDllName: ?    StartOfFunctionName: ?];    RosAsmDLL: ?]

; Room for 1000 modules names. Review This later. Use VMemAlloc instead to create a Table of structure that properly holds dll/exe names and their exported functions
; This table to be built must contains the counter of al dlls names and their fucntions
[ModuleHandlesList: D$ ? #1000] [ModuleHandlesListPointer: D$ ?]

Proc VerifyModuleExist:
    Arguments @DllNameStart, @pDLLHandle, @UserPath, @CheckFlag, @pIsLoadedinProcess
    Uses esi

    mov esi D@pDLLHandle

    call TryToLoadModule D@DllNameStart, '.dll', D@UserPath, D@CheckFlag, D@pIsLoadedinProcess
    If eax <> &NULL
        mov D$esi eax | mov eax '.dll' | ExitP
    End_If

    call TryToLoadModule D@DllNameStart, '.sys', D@UserPath, D@CheckFlag, D@pIsLoadedinProcess
    If eax <> &NULL
        mov D$esi eax | mov eax '.sys' | ExitP
    End_If

    call TryToLoadModule D@DllNameStart, '.drv', D@UserPath, D@CheckFlag, D@pIsLoadedinProcess
    If eax <> &NULL
        mov D$esi eax | mov eax '.drv' | ExitP
    End_If

    call TryToLoadModule D@DllNameStart, '.exe', D@UserPath, D@CheckFlag, D@pIsLoadedinProcess
    If eax <> &NULL
        mov D$esi eax | mov eax '.exe' | ExitP
    End_If

    mov esi D@DllNameStart, B$ErrorLevel 4 | error D$BadLibNamePtr

EndP

; See VerifyModuleExist
Proc VerifyModuleWithExtensionExist:
    Arguments @DllNameStart, @pDLLHandle, @UserPath, @CheckFlag, @pIsLoadedinProcess
    Uses esi

    mov esi D@pDLLHandle
    call TryToLoadModule D@DllNameStart, &NULL, D@UserPath, D@CheckFlag, D@pIsLoadedinProcess
    If eax <> &NULL
        mov D$esi eax | ExitP
    End_If

    mov esi D@DllNameStart, B$ErrorLevel 4 | error D$BadLibNamePtr

EndP

;[ExeSysDrvModuleName: ? #&MAX_PATH]

;;
    TryToLoadModule
        This function tries to load dll and store it´s handle if sucess

    Arguments

        DllName (Input):
            Pointer to the Dll Name to be checked. The dll name is a null terminated string with or without the extension
            Ex: "kernel32" or "kernel32.dll"

        Ext (Input):
            A dword containing the aditional extension used by the dll. Ex: ".exe", ".wll", ".sys" etc. This happens when we are dealing with imported functions
            from files other then dlls.
            For calling Functions in other Files than DLLs, this is directly available for *.drv, *.sys, *exe Files.
            For other exotic Files, you have to provide the extension by yourself:
                call 'EXOTIC.fth.Function' msg
            The great thing with this is that you will never have to browse on the Net to find some missing '.Lib' or '.Inc' (MASM users know what I mean, right? ;)
            
            If the library does not uses extension (So, when you are calling normal dlls, such as call 'kernel32.ExitProcessA', set this flag to &NULL.

        
        UserPath (Input):
              A pointer to the Path of the app working directory. Some users reports seem to imply that, under some OS Versions, the Directory
              that is considered the default one, for the LoadLibrary Function, could be the one where RosAsm lies, instead of the one where the Compiled App lies.
              This Argument tries to force the Full Path as a last rescue.
              
              Ex: The file you created that imports dll is located at "c:\testing\". So this arguments points to this path and tries to see if the needed dll is there

        CheckFlag (Input):
            A flag corresponding to  RosAsm configuration Api Tab, fields "Normal", "Don´t resolve Dll reference" and "Do not verify"

;;

Proc TryToLoadModule:
    Argument @DllName, @Ext, @UserPath, @CheckFlag, @pIsLoadedinProcess
    Structure @OutModuleName &MAXPATH, @TmpStorageStringDataDis 0
    Uses edi, ecx, edx

    call 'RosMem.FastZeroMem' D@OutModuleName, &MAXPATH

    mov edi D@OutModuleName
    C_call 'FastCRT.FormatStr' edi, {'%s' 0}, D@DllName
    If D@Ext <> 0
        move D$edi+eax D@Ext | mov B$edi+eax+4 0
    Else
        mov B$edi+eax 0
    End_If

    ;mov B$RosAsmDLL &TRUE
    mov edi D@pIsLoadedinProcess
    call 'KERNEL32.GetModuleHandleA' D@OutModuleName
     ;  If the module belongs to the same process as RosAsm (so, if the dll was used only by rosasm jmp over)
     ; Else, see next line
    mov D$edi &TRUE
    ...If eax = &NULL
        mov D$edi &FALSE

        ;mov B$RosAsmDLL &FALSE
        ;call 'KERNEL32.LoadLibraryExA' ExeSysDrvModuleName, 0, D$APICheckFlag
            ;call 'kernel32.LoadLibraryExA' ExeSysDrvModuleName, &NULL, &LOAD_LIBRARY_AS_DATAFILE_EXCLUSIVE

        call 'KERNEL32.LoadLibraryA' D@OutModuleName ; <------- Here we use LoadLibrary the regular way. Let´ see what happens.

        ; call Expat_LoadLibrary D@OutModuleName . This is a function i made to be a bit safer to load dlls, but, let´ for now use only the default windows api

        If eax = &NULL
            ;call TryModuleFromAppDirectory MainName, D@OutModuleName
            call TryModuleFromAppDirectory D@UserPath, D@OutModuleName
        End_If
        If eax = &NULL
            ;call 'KERNEL32.LoadLibraryExA' ExeSysDrvModuleName, &NULL, &DONT_RESOLVE_DLL_REFERENCES;__&LOAD_LIBRARY_AS_DATAFILE
            call 'KERNEL32.LoadLibraryExA' D@OutModuleName, &NULL, &DONT_RESOLVE_DLL_REFERENCES;__&LOAD_LIBRARY_AS_DATAFILE
        End_If
        If eax = &NULL
            ;call 'KERNEL32.LoadLibraryExA' ExeSysDrvModuleName, &NULL, D$APICheckFlag
            call 'KERNEL32.LoadLibraryExA' D@OutModuleName, &NULL, D@CheckFlag;$APICheckFlag
        End_If

        If eax <> &NULL
            ;mov ebx D$ModuleHandlesListPointer, D$ebx eax
            mov edi D$ModuleHandlesListPointer
            mov D$edi eax
            add D$ModuleHandlesListPointer 4
        End_If
    ...End_If

EndP


;;

  This is used to dynamically load DLLs using the most secure method available for the version of Windows that we are running on.
 
  Parameters:
 
  filename  [in] - The filename or full path of the DLL to load. If only the
                   filename is passed then the DLL will be loaded from the
                   Windows system directory.
 
    Returns the handle of the module on success; otherwise NULL.

    Reference:
    http://tdom.org/index.html/artifact/24fc12d0257b29d7
;;

Proc Expat_LoadLibrary:
    Arguments @Filename
    Local @hModule, @pLoadLibraryEx, @hKernel32, @path, @systemdirlen, @filenamelen, @pAddDllDirectory
    Uses ebx, esi, edi, ecx, edx

    mov D@hModule 0
    mov D@pLoadLibraryEx 0
    call 'KERNEL32.GetModuleHandleA' {B$ "kernel32", 0}
    On eax  = 0, ExitP
    mov D@hKernel32 eax

    call 'KERNEL32.GetProcAddress' D@hKernel32, {B$ "LoadLibraryExA", 0}
    mov D@pLoadLibraryEx eax
    call 'KERNEL32.GetProcAddress' D@hKernel32, {B$ "AddDllDirectory", 0}
    mov D@pAddDllDirectory eax

    C_call 'msvcrt.strpbrk' D@Filename, { B$ "\/", 0}
    ...If eax <> 0

        If D@pLoadLibraryEx <> 0
            call D@pLoadLibraryEx D@filename, &NULL, &LOAD_WITH_ALTERED_SEARCH_PATH
        Else
            call 'KERNEL32.LoadLibraryA' D@Filename
        End_If
        mov D@hModule eax

    ...Else_If_And D@pLoadLibraryEx <> 0, D@pAddDllDirectory <> 0

        call D@pLoadLibraryEx D@filename, &NULL, &LOAD_LIBRARY_SEARCH_SYSTEM32
        mov D@hModule eax

    ...Else

        call 'KERNEL32.GetSystemDirectoryA' &NULL, 0
        On eax = 0, ExitP
        mov D@systemdirlen eax
        C_call 'msvcrt.strlen' D@Filename
        mov D@filenamelen eax
        mov eax D@filenamelen
        mov ecx D@systemdirlen
        lea edx D$ecx+eax+01
        C_call 'msvcrt.malloc' edx
        mov D@path eax
        ..If D@path <> 0
            call 'KERNEL32.GetSystemDirectoryA' D@path, D@systemdirlen
            .If eax <> 0
                C_call 'msvcrt.strlen' D@path
                mov ecx D@path
                lea edx D$ecx+eax;2
                C_call 'msvcrt.strcpy' edx, {B$ "\", 0}
                C_call 'msvcrt.strlen' D@path
                mov edx D@path
                lea eax D$edx+eax;*2
                C_call 'msvcrt.strcpy' eax, D@Filename
                If D@pLoadLibraryEx <> 0
                    call D@pLoadLibraryEx D@path, &NULL, &LOAD_WITH_ALTERED_SEARCH_PATH
                Else
                    call 'KERNEL32.LoadLibraryA' D@path
                End_If
                mov D@hModule eax
            .End_If
        ..End_If

        C_call 'msvcrt.free' D@path

    ...End_If

    mov eax D@hModule

EndP

;;
  Some users' reports seem to imply that, under some OS Versions, the Directory
  that is considered the default one, for the LoadLibrary Function, could be the
  one where RosAsm lies, instead of the one where the Compiled App lies.
  
  This routines tries to force the Full Path as a last rescue.
;;

Proc TryModuleFromAppDirectory:
    Arguments @InputCurPath, @ModuleName
    Structure @TmpStorageString &MAXPATH, @TmpStorageStringDataDis 0
    Uses edi, esi, ecx, edx

    call 'RosMem.FastZeroMem' D@TmpStorageString, &MAXPATH
    mov esi D@InputCurPath
    While B$esi <> 0 | inc esi | EndWhile
    While B$esi <> '\' | dec esi | EndWhile
    mov B$esi 0

    mov edi D@TmpStorageString
    C_call 'FastCRT.FormatStr' edi, {'%s\%s' 0}, D@InputCurPath, D@ModuleName
    mov B$edi+eax 0


    call 'KERNEL32.LoadLibraryA' edi ;  I´l settle a breakpoint here
    ;call NewLoadLibrary edi
;    call LoadLibraryA edi ; This is my version of LoadLibrary. let´ comment it out and use the default windows one.

    ;call Expat_LoadLibrary edi
    ;call LoadLibraryExA edi, &NULL, &DONT_RESOLVE_DLL_REFERENCES__&LOAD_WITH_ALTERED_SEARCH_PATH

;    call 'KERNEL32.LoadLibraryExA' edi, &NULL, &DONT_RESOLVE_DLL_REFERENCES__&LOAD_WITH_ALTERED_SEARCH_PATH

    ;call 'KERNEL32.LoadLibraryExA' edi, &NULL, &LOAD_LIBRARY_AS_DATAFILE_EXCLUSIVE__&LOAD_WITH_ALTERED_SEARCH_PATH
    ;If_And eax <> 0, B$eax = 'Z'
    ;    dec eax
    ;End_IF
    If eax = 0
        call 'KERNEL32.LoadLibraryA' edi
    End_If

    mov B$esi '\'

EndP
;;
; Only works if the dll is located in the windows store app ?
Proc NewLoadLibrary:
    Arguments @lpLibFileName
    Structure @UnicodeString 8, @UnicodeString.LenghtDis 0, @UnicodeString.MaximumLenghtDis 2, @UnicodeString.BufferDis 4
    Uses ecx, edx, esi

    call Basep8BitStringToDynamicUnicodeString D@UnicodeString, D@lpLibFileName
    If eax <> 0
        call 'kernel32.LoadPackagedLibrary' D@UnicodeString.BufferDis, 0
        mov esi eax
        call 'ntdll.RtlFreeUnicodeString' D@UnicodeString
        mov eax esi
    End_If

EndP
;;

Proc LoadLibraryA:
    Arguments @lpLibFileName
    Structure @TwainBufferString 260, @TwainBufferString.DataDis 0
    Uses ecx, edx, esi


    mov esi D@lpLibFileName
    ;...If D@lpLibFileName <> 0
    ...If esi <> 0

        ;call stricmp D@lpLibFileName, {B$ "twain_32.dll", 0}
        call stricmp esi, {B$ "twain_32.dll", 0}
        ..If eax = 0
            mov esi D@TwainBufferString
            call 'kernel32.GetWindowsDirectoryA' esi, 247
            .If_And eax > 0, eax < 247
                C_call 'msvcrt.strncat_s' esi, 260, {B$ "\twain_32.dll", 0}, 13
            .End_If
        ..End_If


    ...End_If
    ;call LoadLibraryExA D@lpLibFileName, &NULL, 0
    call LoadLibraryExA esi, &NULL, 0
;;
    call Basep8BitStringToDynamicUnicodeString D@UnicodeString, D@lpLibFileName
    If eax <> 0
        ;mov esi D@UnicodeString.BufferDis
        call 'KERNEL32.LoadLibraryExW' D@UnicodeString.BufferDis, D@hFile, D@dwFlags
        mov esi eax
        call 'ntdll.RtlFreeUnicodeString' D@UnicodeString
        mov eax esi
    End_If
;;
EndP

; UnicodeString
;;

UNICODE_STRING structure

[UNICODE_STRING:
 UNICODE_STRING.Lenght: W$ 0
 UNICODE_STRING.MaximumLenght: W$ 0
 UNICODE_STRING.Buffer: D$ 0] ; Pointer to a Unicode string

[ANSI_STRING:
 ANSI_STRING.Lenght: W$ 0
 ANSI_STRING.MaximumLenght: W$ 0
 ANSI_STRING.Buffer: D$ 0] ; Pointer to a Ansi string

;;

Proc LoadLibraryExA:
    Arguments @lpLibFileName, @hFile, @dwFlags
    Structure @UnicodeString 8, @UnicodeString.LenghtDis 0, @UnicodeString.MaximumLenghtDis 2, @UnicodeString.BufferDis 4
    Uses ecx, edx, esi

    call Basep8BitStringToDynamicUnicodeString D@UnicodeString, D@lpLibFileName
    If eax <> 0
        ;mov esi D@UnicodeString.BufferDis
        ;call 'KERNEL32.LoadLibraryExW' D@UnicodeString.BufferDis, D@hFile, D@dwFlags
        mov eax D@dwFlags; | or eax &DONT_RESOLVE_DLL_REFERENCES
        call TinyLoadLibraryExW D@UnicodeString.BufferDis, D@hFile, eax;D@dwFlags
        mov esi eax
        call 'ntdll.RtlFreeUnicodeString' D@UnicodeString
        mov eax esi
    End_If

EndP

[UNICODE_STRING.LenghtDis 0
 UNICODE_STRING.MaximumLenghtDis 2
 UNICODE_STRING.BufferDis 4]

[Size_of_UNICODE_STRING 8]

; This function exists in Kernelbase.dll in windows 10

Proc Basep8BitStringToDynamicUnicodeString:
    Arguments @DestinationString, @SourceString
    Structure @AnsiString 8, @AnsiString.LenghtDis 0, @AnsiString.MaximumLenghtDis 2, @AnsiString.BufferDis 4
    Uses ecx, edx

    ;lea eax D@DestinationString
    ;call 'ntdll.RtlInitAnsiStringEx' eax, D@SourceString
    call RtlInitAnsiStringEx D@AnsiString, D@SourceString
    .If eax <> &STATUS_SUCCESS
        call 'ntdll.RtlSetLastWin32Error' &ERROR_FILENAME_EXCED_RANGE
        xor eax eax
    .Else
        ;lea eax D@AnsiString
        call 'ntdll.RtlAnsiStringToUnicodeString' D@DestinationString, D@AnsiString, &TRUE
        .If eax = &STATUS_SUCCESS
            mov eax &TRUE
        .Else
            If eax = &STATUS_BUFFER_OVERFLOW
                call 'ntdll.RtlSetLastWin32Error' &ERROR_FILENAME_EXCED_RANGE
            Else
                call BaseSetLastNTError eax
            End_If
            xor eax eax
        .End_If
    .End_If

EndP

;;
       RtlInitAnsiStringEx   (NTDLL.@)
 
  Initializes a buffered ansi string.
 
 Arguuments
    Source - Pointer to a Ansi string
    Target - Pointer to a UNICODE_STRING structure
 
  RETURNS
   An appropriate NTSTATUS value.
    Success: STATUS_SUCCESS. target is initialized.
    Failure: STATUS_NAME_TOO_LONG, if the source string is larger than 65534 bytes.
  
  NOTES
   Assigns source to target->Buffer. The length of source is assigned to
   target->Length and target->MaximumLength. If source is NULL the length of source is assumed to be 0.

reference:
https://stuff.mit.edu/afs/sipb/project/wine/src/wine-0.9.37/dlls/ntdll/rtlstr.c
;;

[ANSI_STRING.LenghtDis 0
 ANSI_STRING.MaximumLenghtDis 2
 ANSI_STRING.BufferDis 4]

[Size_of_ANSI_STRING 8]

Proc RtlInitAnsiStringEx:
    Arguments @Target, @Source
    Uses ecx, edx

    mov edx D@Target
    mov ecx D@Source

    mov W$edx+ANSI_STRING.LenghtDis 0
    mov W$edx+ANSI_STRING.MaximumLenghtDis 0
    mov D$edx+ANSI_STRING.BufferDis ecx

    ...If ecx = 0
        mov eax &STATUS_SUCCESS
    ...Else
        ;lea esi D$ecx+1
        call 'FastCRT.StrLen' D@Source
        If eax <= 0FFFE
            mov W$edx+ANSI_STRING.LenghtDis ax
            inc eax
            mov W$edx+ANSI_STRING.MaximumLenghtDis ax
            mov eax &STATUS_SUCCESS
        Else
            mov eax &STATUS_NAME_TOO_LONG
        End_If

    ...End_If

EndP

Proc BaseSetLastNTError:
    Arguments @Status
    Uses esi, ecx, edx

    call 'ntdll.RtlNtStatusToDosError' D@Status
    mov esi eax
    call 'ntdll.RtlSetLastWin32Error' eax
    mov eax esi

EndP

Proc VerifyFunctionExist:
    Arguments @hDLL, @FuncionNameStart
    Local @hDllAddress, @SzFunctionLen, @IsError
    Uses esi, edi, ecx, edx, ebx

    mov D@IsError &FALSE
    mov eax D@FuncionNameStart;$StartOfFunctionName

    ...If B$eax = '0'
        mov esi eax | call TranslateHexa
        ;call 'KERNEL32.GetProcAddress' D$DllHandle, eax
        call 'KERNEL32.GetProcAddress' D@hDLL, eax
        ;On eax = &NULL, error D$BadOrdinalPtr
        If eax = &NULL
            mov B$ErrorLevel 5  ; error5
            mov edi SearchString
            mov D$StartOfFunctionName edi ; in case of errors
            C_call 'FastCRT.FormatStr' edi, {'%s' 0}, D@FuncionNameStart
            mov W$edi+eax "'"
            inc eax
            mov D$LenOfSearchedString eax
            error D$BadOrdinalPtr
        End_If
    ...Else_If_Or B$eax = 0, B$eax = ' '; no apí function. Ex: call 'kernel32.' or call 'kernel32. ' (with a empty space at the start)
        mov B$ErrorLevel 5  ; error5
        mov edi SearchString
        mov D$StartOfFunctionName edi ; in case of errors
        ;C_call 'FastCRT.FormatStr' edi, {'%s' 0}, D@FuncionNameStart
        ..If B$eax = 0;eax = 0
            mov W$edi ".'" | mov B$edi+2 0
            mov D$LenOfSearchedString 2
        ..Else
            C_call 'FastCRT.FormatStr' edi, {'.%s' 0}, D@FuncionNameStart
            mov W$edi+eax "'"
            inc eax
            mov D$LenOfSearchedString eax
        ..End_If
        ;mov W$edi ".'" | mov B$edi+2 0
        ;mov D$LenOfSearchedString 2
        error D$BadFunctionNamePtr
    ...Else
        ;call 'KERNEL32.GetProcAddress' D$DllHandle, D$StartOfFunctionName
        call 'KERNEL32.GetProcAddress' D@hDLL, D@FuncionNameStart;D$StartOfFunctionName

        ..If eax = &NULL
            ; On error, check if the functiuon name must end with an A or W, both or if the functioname does nto exists
            mov D@hDllAddress 0
            mov B$ErrorLevel 5  ; error5
            mov edi SearchString
            mov D$StartOfFunctionName edi ; in case of errors
            C_call 'FastCRT.FormatStr' edi, {'%s' 0}, D@FuncionNameStart
            mov D@SzFunctionLen eax
            movzx ebx B$edi+eax-1
            If bl = 'A'
                ;mov B$Aerror &FALSE
                mov D@IsError &FALSE
                mov B$edi+eax-1 0
                call 'KERNEL32.GetProcAddress' D@hDLL, edi
                mov D@hDllAddress eax
                mov eax D@SzFunctionLen
                mov B$edi+eax-1 bl ; restore previous char 'A' or zero or whatever
            Else
                ; test with ending 'A'
                ;mov B$Aerror &true
                mov D@IsError &TRUE
                mov W$edi+eax 'A'
                call 'KERNEL32.GetProcAddress' D@hDLL, edi
                mov D@hDllAddress eax
                mov eax D@SzFunctionLen
            End_If
            mov W$edi+eax "'"
            inc eax
            mov D$LenOfSearchedString eax

            If D@hDllAddress = &NULL
                error D$BadFunctionNamePtr
            ;Else_If B$Aerror = &TRUE
            Else_If D@IsError = &TRUE
                error D$MissingApiAPtr
            Else
                error D$NoAapiPtr
            End_If

        ..End_If

    ...End_If

EndP


; Room for headers has been set by 'InitIndex' (CodeListPtr=CodeList+0400)

; We read a Dll Name in DllList (> first = #1)
; We read all #1Functions in ApiListB, and so on.

CreateImportSection:
 ; room for header = (dWord * 5) * (DllNumber + 1)
 ; room for Tables 1, 2 = FunctionNumber + group zero ending = FunctionNumber + DllNumber

    ;mov D$DllHandle 0 ; Not used anylonger
    mov edi D$CodeListPtr                   ; set at 0400 by 'List.a' initialisations
    mov D$ImportHeaderPtr edi

    mov eax D$Dllnumber | inc eax
    shl eax 2 | mov ebx eax | shl ebx 2 | add eax ebx    ; (eax*4)+(eax*16) = eax * 20
    mov ecx eax | mov D$AppImportSize eax   ; write import header size in PE sections header
    push eax
      mov al 0 | rep stosb        ; room for header (eax = header size)
    pop eax
    mov D$ImportTablePtr edi      ; Pointer for Functions names adresses tables writing
    mov eax D$FunctionNumber | add eax D$Dllnumber
    shl eax 2                     ; eax = room for Dwords (shl 2) ptrs
    mov edx eax                   ; EDX = one table size
    add edi eax                   ; room for table 1
    mov ebx edi
      sub ebx D$CodeList
      add ebx 01000                       ; 'uBaseOfImport' not yet filled
        sub ebx 0400                      ; 'uStartOfImport' not yet filled
          mov D$AppSecondImport ebx       ; write adress in PE sections header
          mov D$AppSecondImportSize edx   ; write size in PE sections header
    add edi eax                           ; room for table 2

    mov esi D$DllList | mov eax D$ApiListB,  D$ApiListBPtr eax
    mov cl 1                              ; cl = DLL indice for each function

nextdll:
    On B$esi = ALEOD,  jmp L9>>     ; end mark in DllList
    mov eax edi | sub eax D$CodeList | add eax 01000-0400
    mov ebx D$ImportHeaderPtr
    mov D$ebx+12 eax                ; List adress of dll name written at header fourth dWord
    mov eax D$ImportTablePtr | sub eax D$CodeList | add eax 01000-0400
    mov D$ebx eax | add eax edx | mov D$ebx+16 eax
    ;mov D$StartOfDllName edi ; Not used anylonger
L0: lodsb                           ; from DllList
      cmp al 0 | je L1>
        stosb                       ; write dll name in Import name list
      jmp L0<
L1: mov B$edi 0                     ; end mark in Import table (will be overwritten)

    mov D$DllListPtr esi
    mov al 0 | stosb
T0: mov esi D$ApiListBPtr

L2: lodsb
     cmp al cl | je L4>             ; actual DLL function?
     cmp al, ALEOD | jne L3>        ; reach end of ApiListB ?
       mov W$edi 0 | add edi 2
       test edi 1 | jz T0>
         mov B$edi 0 | inc edi
T0:    mov ebx D$ImportTablePtr
       mov D$ebx 0                 ; write function name end of chunk in table 1
       mov D$ebx+edx 0             ; write function name end of chunk in table 2
       add D$ImportTablePtr 4      ; ready for next one
       inc cl
       mov  esi D$DllListPtr
       add D$ImportHeaderPtr 20

       jmp nextdll
L3: lodsb
      cmp al 0 | jne L3<
        jmp L2<

L4: mov ebx D$ImportTablePtr
    test edi 1 | jz T0>
      mov B$edi 0 | inc edi
T0: If B$esi = '0'
        pushad
            push ebx, edx
                call TranslateHexa | or eax 08000_0000
            pop edx, ebx
            mov D$ebx eax                  ; write function ordinal in table 1
            mov D$ebx+edx eax              ; write function ordinal in table 2
            add D$ImportTablePtr 4         ; ready for next one
        popad
        ;mov D$StartOfFunctionName esi  ; Not used anylonger
L5:     lodsb | cmp al 0 | jne L5<
    Else
        mov eax edi | sub eax D$CodeList | add eax 01000-0400
        mov D$ebx eax                  ; write function name adress in table 1
        mov D$ebx+edx eax              ; write function name adress in table 2
        add D$ImportTablePtr 4         ; ready for next one
        mov ax 0
        stosw
        ;mov D$StartOfFunctionName edi ; Not used anylonger

L5:     lodsb | stosb | cmp al 0 | jne L5<   ; writing Functions names list
    End_If
    jmp L2<<                    ; two '0' ??? needed ???... alignement needed ???
                                ; usual import tables names lists seem to be aligned.
L9: ret


Proc BuildImport:
    Arguments @Input, @InputSize

    call InitApiTables

    ; copy all api calls in ApiListA (> edi > end of ApiListA).
    call SearchForApis D@Input, D$ApiListA, D@InputSize

    If edi = D$ApiListA     ; case of DLL with no api call
        mov D$UserStubData.uBaseOfRsrc 01000, D$UserStubData.uImportSize 0 | ExitP;ret
    End_If

    call FullfillApiList   ; FullFill each Function in the 'MODULE.ext.Function' Form.

    call SortApis          ; >>> Dll in DllList, Functions in ApiListB + Dll #n at first

    call CreateImportSection

    mov eax edi | Align_on 0200 eax | mov ecx eax | sub ecx edi

    push edi, eax
      mov al 0 | rep stosb  ; fill with 0 because destination have been "reused".
    pop eax edi

    mov D$CodeListPtr eax

    sub eax D$CodeList | sub eax 0400 | add eax 01000 | Align_on 01000 eax
    mov D$UserStubData.uBaseOfRsrc eax
    mov eax edi | sub eax 0400 | sub eax D$CodeList | mov D$UserStubData.uImportSize eax

  ; Release all the loaded Modules not belonging to RosAsm Process:
    mov esi ModuleHandlesList
    While D$esi <> 0
        lodsd
        push esi
            call 'KERNEL32.FreeLibrary' eax
        pop esi
    End_While
;ret
EndP

____________________________________________________________________________________________
____________________________________________________________________________________________

ExportSectionComments:
;;
; Export Section looks like this:
;
; [.Export: D$ 0, 0, 0, DLLName, 1, NumberOfFunctions, NumberOfFunctions,
;              ExportAdressesTable, ExportNamesTable, ExportOrdinals
;
;  DLLName: 'MYDLL.DLL', 0  0 0 0 0 0 0 0 0 .....
;
;  ExportAdressesTable: Function1, Function2, Function3 ....
;
;  ExportNamesTable: Function1Name, Function2Name, Function3Name  ....
;
;  ExportOrdinals: W$ 0, 1, 2 ....
;
;
;      Function1Name: 'Function1', 0
;      Function2Name: 'Function2', 0
;      Function3Name: 'Function3', 0 ....]
;;

[ExportAdressesTablePtr: ?    ExportNamesTablePtr: ?    ExportOrdinals: ?
 FunctionNamesPtr: ?          ExportSectionLen: ?       FileAlignedExportSectionLen: ?]

FillExportSection:
    mov D$Ordinal 0
    mov edi D$ExportListBPtr, eax 0 | stosd | stosd | stosd
    mov ebx edi                         ; ebx ready to write the DLLName Pointer.
    stosd | mov eax 1 | stosd
    add edi 8                           ; (nf / nf already written by 'NewBuildExport').
    add edi 12                          ; Start of DLLName.
    mov eax edi | add eax D$ExportAjust
    mov D$ebx eax                       ; write DLName pointer.

    mov esi ChoosenFile
    push edi
L0: lodsb
    If al >= 'a'
        and al 00_11011111
       ; and al (not ('a'-'A')); error
       ; and al (not (97-65)) ; error
    End_If
    stosb | cmp B$esi '.' | ja L0<
    pop eax

    ; change here to UserExtension instead of SavingExtension. This is for the debugging purposes and keep the exported filename correct
    ;mov eax D$SavingExtension | or eax 020202000 | xor eax 020202000 | stosd
    mov eax D$UserExtension | or eax 020202000 | xor eax 020202000 | stosd
    mov al 0 | stosb | Align_On 4 edi

  ; edi points now to 'ExportAdressesTable'. We store the edi in the Header record
  ; 'FunctionsAdressesTable':
    mov eax edi | add eax D$ExportAjust
    mov esi D$ExportListBPtr, D$esi+IMAGE_EXPORT_DIRECTORY.AddressOfFunctionsDis eax, D$ExportAdressesTablePtr eax ; Size_of_IMAGE_EXPORT_DIRECTORY

  ; We will have as many dWords for Adresses as Exported Functions. So, next header record,
  ; 'ExportNamesTable' will be:
    mov eax D$NumberOfExportedFunctions | shl eax 2 | add eax edi | add eax D$ExportAjust
    mov esi D$ExportListBPtr, D$esi+IMAGE_EXPORT_DIRECTORY.AddressOfNamesDis eax, D$ExportNamesTablePtr eax
    sub eax D$ExportAjust | mov edi eax

  ; We will have as many dWords for Names Pointers as Exported Functions.
    mov eax D$NumberOfExportedFunctions | shl eax 2 | add eax edi | add eax D$ExportAjust
    mov esi D$ExportListBPtr, D$esi+IMAGE_EXPORT_DIRECTORY.AddressOfNameOrdinalsDis eax, D$ExportOrdinals eax
    sub eax D$ExportAjust | mov edi eax

  ; We will have as many Words for Ordinals as Exported Functions.
    mov eax D$NumberOfExportedFunctions | shl eax 1 | add eax edi | add eax D$ExportAjust
    mov D$FunctionNamesPtr eax

    mov esi D$ExportListAPtr

L1: call StoreExportAdresse | call StoreExportNamePtr
    call StoreExportOrdinal | call StoreFunctionName

    dec D$NumberOfExportedFunctions | jnz L1<
ret


; This is same as 'SearchRegularLabel' with some specifics (no error control -impossible-)
; + end control

[DataExportedLabel: ?]

StoreExportAdresse:
    mov B$DataExportedLabel &FALSE
    mov edi D$LabelList | add edi 5

L0: push esi

L1:     lodsb | mov bl B$edi | inc edi
L2:     If al = '_'
            lodsb | jmp L2<
        Else_If al = EOI
            cmp bl EOI | je L8>
        Else_If al = ':'
            mov B$DataExportedLabel &TRUE | jmp L8>
        Else_If al >= 'a'
            and al 00_11011111 | cmp al bl | je L1<
        Else
            cmp al bl | je L1<
        End_If

        cmp bl EOI | jbe L3>            ; case of LabelList name shorter than searched Label
        mov ecx 0FF,  al EOI | repne scasb      ; longer: LabelList edi ptr > after next '|'
L3:     add edi 6                                   ; |LABELNAME|dWord FlagByte|NEXTNAME

L7: pop esi | jmp L0<

L8: pop esi
    mov eax D$edi

    sub eax D$CodeList

    If B$DataExportedLabel = &FALSE
        add eax D$AppBaseOfCode
        sub eax D$AppStartOfCode
    Else
        add eax D$AppBaseOfData
        sub eax D$AppStartOfData
    End_If

    mov edi D$ExportAdressesTablePtr | sub edi D$ExportAjust | stosd   ; Make it RVA.
    add D$ExportAdressesTablePtr 4
ret


StoreExportNamePtr:
    mov edi D$ExportNamesTablePtr, eax D$FunctionNamesPtr
    sub edi D$ExportAjust
    stosd | add D$ExportNamesTablePtr 4
ret


[Ordinal: ?]

StoreExportOrdinal:
    mov edi D$ExportOrdinals, eax D$Ordinal | sub edi D$ExportAjust | stosw
    add D$ExportOrdinals 2 | inc D$Ordinal
ret


StoreFunctionName:
    mov edi D$FunctionNamesPtr | sub edi D$ExportAjust
    While B$esi <> EOI
        If B$esi = ':'
            inc esi | jmp L2>
        End_If
        movsb
    End_While
L2: mov al 0 | stosb | add edi D$ExportAjust | mov D$FunctionNamesPtr edi
    inc esi
ret

[ExportsectionWanted: ?    NumberOfExportedFunctions: ?]
[ExportListAPtr: ?   ExportListBPtr: ?]
;;
PrepareExport:
    call 'RosMem.VMemFree' D$ExportListAPtr | mov D$ExportListAPtr 0
    call 'RosMem.VMemFree' D$ExportListBPtr | mov D$ExportListBPtr 0

    call HowManyExport

    If B$ExportsectionWanted = &TRUE
        call StoreToExportListA
        call SortExportListA
    End_If
ret


HowManyExport:
    mov B$ExportsectionWanted &FALSE

    mov esi D$CodeSourceA, ecx esi, ebx 0, edx 0 | add ecx D$StripLen

L0: inc esi
    .If B$esi = ':'
        If B$esi+1 = ':'
            While B$esi-1 > ' ' | dec esi | End_While
            While B$esi <> ':' | inc esi | inc ebx | End_While
            inc ebx
            While B$esi > ' ' | inc esi | End_While
            inc edx
        End_If

    .Else_If B$esi = '['
L1:     lodsb
        If al = '"'
L2:         lodsb | cmp al '"' | jne L2<
        Else_If al = "'"
L2:         lodsb | cmp al "'" | jne L2<
        End_If
        cmp al ']' | jne L1<

    .Else_If B$esi = '"'
        lodsb
L1:     lodsb | cmp al '"' | jne L1<
    .Else_If B$esi = "'"
        lodsb
L1:     lodsb | cmp al "'" | jne L1<
    .End_If
    cmp esi ecx | jb L0<<

L9: If edx > 0
        mov B$ExportsectionWanted &TRUE
        mov D$NumberOfExportedFunctions edx
        add ebx 40                           ; Header
        add ebx 255                          ; name room
        shl edx 4                            ; pointers > n*16 (*10 would be enough..)
        add ebx edx
        mov D$ExportSectionLen ebx
        push ebx
            call 'RosMem.VMemAlloc' ExportListAPtr, ebx
        pop ebx
        call 'RosMem.VMemAlloc' ExportListBPtr, ebx
    End_If
ret
;;

StoreToExportListA:
    mov esi D$CodeSourceA, edi D$ExportListAPtr
    mov ecx esi | add ecx D$StripLen

L0: inc esi
    .If B$esi = ':'
        If B$esi+1 = ':'
            While B$esi-1 > ' ' | dec esi | End_While
            While B$esi <> ':' | movsb | End_While
            mov al EOI | stosb
            While B$esi > ' ' | inc esi | End_While
         End_If

    .Else_If B$esi = '['
L1:     lodsb
        If al = '"'
L2:         lodsb | cmp al '"' | jne L2<
        Else_If al = "'"
L2:         lodsb | cmp al "'" | jne L2<
        End_If
        cmp al ']' | jne L1<

    .Else_If B$esi = '"'
        lodsb
L1:     lodsb | cmp al '"' | jne L1<
    .Else_If B$esi = "'"

        lodsb
L1:     lodsb | cmp al "'" | jne L1<
    .End_If

    cmp esi ecx | jb L0<
L9: ret


SortExportListA:
    mov edi D$ExportListBPtr, ecx D$NumberOfExportedFunctions

L0: push ecx
        mov esi D$ExportListAPtr, ecx D$NumberOfExportedFunctions, edx 0, bl 0FF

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
        inc esi | loop L1<

        If edx > 0
            mov esi edx
            While B$esi > EOI
                movsb | mov B$esi-1 0FF
            End_While
            mov al EOI | stosb
        End_If

    pop ecx | dec ecx | cmp ecx 0 | ja L0<<

    Exchange D$ExportListAPtr D$ExportListBPtr
    mov edi D$ExportListBPtr, eax 0 | stosd | stosd | stosd | stosd | stosd
    mov eax D$NumberOfExportedFunctions | stosd | stosd
ret

 __________________________________________________________________________________________

 ________________________________________________________________________________________

; User stub main data:
[UserStubData:
 UserStubData.uImportSize: D$ 0
 UserStubData.uRsrcSize: D$ 0
 UserStubData.uDataSize: D$ 0
 UserStubData.uCodeSize: D$ 0
 UserStubData.uStartOfImport: D$ 0
 UserStubData.uStartOfRsrc: D$ 0
 UserStubData.uStartOfData: D$ 0
 UserStubData.uStartOfCode: D$ 0
 UserStubData.uEndOfFile: D$ 0
 UserStubData.uBaseOfImport: D$ 0
 UserStubData.uBaseOfRsrc: D$ 0
 UserStubData.uBaseOfData: D$ 0
 UserStubData.uBaseOfCode: D$ 0
 UserStubData.uImageSize: D$ 0
 UserStubData.uCodeRVA: D$ 0
 UserStubData.uAllDataSize: D$ 0
 UserStubData.uStackMax: D$ 0
 UserStubData.uStackMin: D$ 0
 UserStubData.uHeapMax: D$ 0
 UserStubData.uHeapMin: D$ 0

 UserStubData.ImportTrueSize: D$ 0
 UserStubData.ResourcesTrueSize: D$ 0
 UserStubData.DataTrueSize: D$ 0
 UserStubData.CodeTrueSize: D$ 0
 UserStubData.TrueUserDataSize: D$ 0
 UserStubData.uVirtualDataSize: D$ 0]



[UserStubData.uImportSizeDis 0
 UserStubData.uRsrcSizeDis 4
 UserStubData.uDataSizeDis 8
 UserStubData.uCodeSizeDis 12
 UserStubData.uStartOfImportDis 16
 UserStubData.uStartOfRsrcDis 20
 UserStubData.uStartOfDataDis 24
 UserStubData.uStartOfCodeDis 28
 UserStubData.uEndOfFileDis 32
 UserStubData.uBaseOfImportDis 36
 UserStubData.uBaseOfRsrcDis 40
 UserStubData.uBaseOfDataDis 44
 UserStubData.uBaseOfCodeDis 48
 UserStubData.uImageSizeDis 52
 UserStubData.uCodeRVADis 56
 UserStubData.uAllDataSizeDis 60
 UserStubData.uStackMaxDis 64
 UserStubData.uStackMinDis 68
 UserStubData.uHeapMaxDis 72
 UserStubData.uHeapMinDis 76

 UserStubData.ImportTrueSizeDis 80
 UserStubData.ResourcesTrueSizeDis 84
 UserStubData.DataTrueSizeDis 88
 UserStubData.CodeTrueSizeDis 92
 UserStubData.TrueUserDataSizeDis 96
 UserStubData.uVirtualDataSizeDis 100]



[Size_Of_UserStubData 104]


;;
[uImportSize: D$ 0  uRsrcSize: D$ 0  uDataSize: D$ 0  uCodeSize: D$ 0
 uStartOfImport: D$ 0  uStartOfRsrc: D$ 0  uStartOfData: D$ 0  uStartOfCode: D$ 0
 uEndOfFile: D$ 0  uBaseOfImport: D$ 0  uBaseOfRsrc: D$ 0  uBaseOfData: D$ 0
; uBaseOfExport: D$ 0 uExportSize: D$ 0
 uBaseOfCode: D$ 0  uImageSize: D$ 0  uCodeRVA: D$ 0  uAllDataSize: D$ 0
 uStackMax: D$ 0  uStackMin: D$ 0  uHeapMax: D$ 0  uHeapMin: D$ 0]
;;

; exemple with the fixed values i used in the very first versions:

; [CodeExt 05C00  DataExt 01000  ImportExt 0200  RsrcExt 0200]
; [StartOfImport 0400]
; [StartOfRsrc   0800]   ; 0600+ImportExt (0200)
; [StartOfData   0C00]   ; 0800+ImportExt+RsrcExt (0400)
; [StartOfCode   1E00]   ; 0A00+ImportExt+RsrcExt+DataExt (01400)
; [EndOfFile     7D00]   ; 0C00+ImportExt+RsrcExt+DataExt+CodeExt (07100)

 _________________________________________________________________________________________

; For Saving here the true sizes of each section because they are aligned for computations.
; I need them at the end to fill the so called 'Virtual' sizes records (first record of
; each type header:

;[ImportTrueSize: 0    ResourcesTrueSize: 0    DataTrueSize: 0    CodeTrueSize: 0]

[LockInstruction: ?]

;[TrueUserDataSize: 0]


; Was no use without the new DLLs stuff, but, when building a DLL after having an EXE PE
; compiled, some of these Data may remain with a 'wrong' value from the previous compilation.

Proc ClearUserStubMainData:
    Arguments @Input

;    mov edi UserStubData, eax 0, ecx UserStubData.TrueUserDataSize | add ecx 4
;    sub ecx edi | shr ecx 2 | rep stosd
    call 'RosMem.FastZeroMem' D@Input, Size_Of_UserStubData
; Size_Of_UserStubData
EndP

Proc UserMainData:
    Arguments @pUserStubData
    Uses esi, ecx

    mov esi D@pUserStubData
    mov eax D$esi+UserStubData.uImportSizeDis | mov D$esi+UserStubData.ImportTrueSizeDis eax
    mov eax D$esi+UserStubData.uRsrcSizeDis | mov D$esi+UserStubData.ResourcesTrueSizeDis eax
    mov eax D$esi+UserStubData.uDataSizeDis | mov D$esi+UserStubData.DataTrueSizeDis eax | mov D$esi+UserStubData.TrueUserDataSizeDis eax

    ;Align_On (PAGESIZE/8) D$esi+UserStubData.uImportSizeDis

    mov eax D$esi+UserStubData.uImportSizeDis | Align_on (PAGESIZE/8) eax | mov D$esi+UserStubData.uImportSizeDis eax
    mov ecx eax
    mov eax D$esi+UserStubData.uRsrcSizeDis | Align_on (PAGESIZE/8) eax | mov D$esi+UserStubData.uRsrcSizeDis eax
    add ecx eax

    ; preserve for the whole (with virtual size) Align
    ;mov eax D$esi+UserStubData.uDataSizeDis | mov D$esi+UserStubData.TrueUserDataSizeDis eax

    mov eax D$esi+UserStubData.uDataSizeDis | Align_on (PAGESIZE/8) eax | mov D$esi+UserStubData.uDataSizeDis eax
    add ecx eax

    mov eax D$CodelistPtr | sub eax D$CodeList | sub eax (PAGESIZE/4) | sub eax ecx | mov D$esi+UserStubData.CodeTrueSizeDis eax

    mov D$AppTrueCodeSize eax | Align_on (PAGESIZE/8) eax | mov D$esi+UserStubData.uCodeSizeDis eax

    mov eax (PAGESIZE/4) | mov D$esi+UserStubData.uStartOfImportDis eax
    add eax D$esi+UserStubData.uImportSizeDis | mov D$esi+UserStubData.uStartOfRsrcDis eax
    add eax D$esi+UserStubData.uRsrcSizeDis | mov D$esi+UserStubData.uStartOfDataDis eax
    add eax D$esi+UserStubData.uDataSizeDis | mov D$esi+UserStubData.uStartOfCodeDis eax
    add eax D$esi+UserStubData.uCodeSizeDis | mov D$esi+UserStubData.uEndOfFileDis eax

    mov eax PAGESIZE | mov D$esi+UserStubData.uBaseOfImportDis eax
    add eax D$esi+UserStubData.UImportSizeDis | Align_on PAGESIZE eax | mov D$esi+UserStubData.uBaseOfRsrcDis eax
    add eax D$esi+UserStubData.uRsrcSizeDis | Align_on PAGESIZE eax | mov D$esi+UserStubData.uBaseOfDataDis eax
    add eax D$esi+UserStubData.TrueUserDataSizeDis | add eax D$esi+UserStubData.uVirtualDataSizeDis | Align_on PAGESIZE eax | mov D$esi+UserStubData.uBaseOfCodeDis eax
    add eax D$esi+UserStubData.uCodeSizeDis | Align_on PAGESIZE eax |  mov D$esi+UserStubData.uImageSizeDis eax

    mov eax LINKERDEFAULT | add eax D$esi+UserStubData.uBaseOfCodeDis | sub eax D$esi+UserStubData.uStartOfCodeDis | mov D$esi+UserStubData.uCodeRVADis eax

    mov eax D$esi+UserStubData.uStartOfCodeDis | sub eax D$esi+UserStubData.uStartOfImportDis | mov D$esi+UserStubData.uAllDataSizeDis eax

;;
    move D$UserStubData.ImportTrueSize D$UserStubData.uImportSize,
         D$UserStubData.ResourcesTrueSize D$UserStubData.uRsrcSize,
         D$UserStubData.DataTrueSize D$UserStubData.uDataSize
;;

;    mov eax D$UserStubData.uImportSize | Align_on (PAGESIZE/8) eax

;    mov D$UserStubData.uImportSize eax | mov ecx eax
;    mov eax D$UserStubData.uRsrcSize | Align_on (PAGESIZE/8) eax
;    mov D$UserStubData.uRsrcSize eax | add ecx eax
;    move D$UserStubData.TrueUserDataSize D$UserStubData.uDataSize    ; preserve for the whole (with virtual size) Align
;    mov eax D$UserStubData.uDataSize | Align_on (PAGESIZE/8) eax
;    mov D$UserStubData.uDataSize eax | add ecx eax
;    mov eax D$CodelistPtr | sub eax D$CodeList | sub eax 0400 | sub eax ecx
;    mov D$UserStubData.CodeTrueSize eax
;    mov D$AppTrueCodeSize eax | Align_on (PAGESIZE/8) eax
;    mov D$UserStubData.uCodeSize eax

;    mov eax 0400 | mov D$UserStubData.uStartOfImport eax
;        add eax D$UserStubData.uImportSize | mov D$UserStubData.uStartOfRsrc eax
;        add eax D$UserStubData.uRsrcSize | mov D$UserStubData.uStartOfData eax
;        add eax D$UserStubData.uDataSize | mov D$UserStubData.uStartOfCode eax
;        add eax D$UserStubData.uCodeSize | mov D$UserStubData.uEndOfFile eax

;    mov eax 01000 | mov D$UserStubData.uBaseOfImport eax
;        add eax D$UserStubData.UImportSize | Align_on 01000 eax
;        mov D$UserStubData.uBaseOfRsrc eax
;        add eax D$UserStubData.uRsrcSize | Align_on 01000 eax
;        mov D$UserStubData.uBaseOfData eax
;        add eax D$UserStubData.TrueUserDataSize | add eax D$uVirtualDataSize | Align_on 01000 eax
;        mov D$UserStubData.uBaseOfCode eax
;        add eax D$UserStubData.uCodeSize | Align_on 01000 eax
;        mov D$UserStubData.uImageSize eax

;    mov eax LINKERDEFAULT | add eax D$UserStubData.uBaseOfCode
;        sub eax D$UserStubData.uStartOfCode | mov D$UserStubData.uCodeRVA eax

;    mov eax D$UserStubData.uStartOfCode | sub eax D$UserStubData.uStartOfImport | mov D$UserStubData.uAllDataSize eax

EndP
 _______________________________________________________________________________________


Proc PreparePeHeader:
    Arguments @pUserStubData

    call UserMainData UserStubData

  move D$AppCodeSize D$UserStubData.uCodeSize
  move D$AppAllDataSize D$UserStubData.uAllDataSize

  call SearchForEntryPoint
  sub eax D$CodeList | sub eax D$UserStubData.uStartOfCode | add eax D$UserStubData.uBaseOfCode
  mov D$AppRVAentryPoint eax

  move D$AppBaseOfCode D$UserStubData.uBaseOfCode
  move D$SHAppBaseOfData D$UserStubData.uBaseOfData
  move D$AppRVAimageSize D$UserStubData.uImageSize

;  hexprint D$uBaseOfCode,
;           D$uBaseOfImport,
;           D$uBaseOfCode

  move D$AppBaseOfImport D$UserStubData.uBaseOfImport

  move D$AppBaseOfRsrc D$UserStubData.uBaseOfRsrc
  move D$AppRsrcSize D$UserStubData.uRsrcSize       ; should be unaligned size of the section

  move D$AppCodeRVAoffset D$UserStubData.uBaseOfCode
  move D$AppFileSizeOfCode D$UserStubData.uCodeSize
  move D$AppStartOfCode D$UserStubData.uStartOfCode

  mov eax D$UserStubData.DataTrueSize | add eax D$UserStubData.uVirtualDataSize | mov D$AppDataTrueSize eax
  move D$AppBaseOfData D$UserStubData.uBaseOfData
  move D$AppDataAlignedSize D$UserStubData.uDataSize
  move D$AppStartOfData D$UserStubData.uStartOfData

  move D$AppImportTrueSize D$UserStubData.ImportTrueSize
  move D$AppBaseOfImports D$UserStubData.uBaseOfImport
  move D$AppImportAlignedSize D$UserStubData.uImportSize
  move D$AppStartOfImport D$UserStubData.uStartOfImport

  move D$AppRsrcTrueSize D$UserStubData.ResourcesTrueSize
  move D$AppBaseOfRsrcs D$UserStubData.uBaseOfRsrc
  move D$AppRsrcAlignedSize D$UserStubData.uRsrcSize
  move D$AppStartOfRsrc D$UserStubData.uStartOfRsrc

; Store source values in .Src section:
  move D$AppSrcTrueSize D$SrcEditor.SourceLen
  mov eax D$UserStubData.uBaseOfCode | add eax D$LenOfCode | Align_on 01000 eax
  mov D$AppBaseOfSrc eax
  mov eax D$SrcEditor.SourceLen | Align_on 0200 eax
  mov D$AppSrcAlignedSize eax
  mov eax D$UserStubData.uEndOfFile | mov D$AppStartOfSrc eax

; Copy:
  mov esi DosHeader | mov edi D$CodeList
  mov ecx 080 | rep movsb                                   ; store Dos header DosHeader.e_lfanew
  mov ecx D$PeHeaderSize | mov esi PeHeader | rep movsb     ; room for PE header
;ret
EndP

[LocOfSourceHeader:?]
[FinalBaseOfExport: ?    FinalAppBaseOfReloc: ?    FinalImageSize: ?]

Proc WritePeHeaders:
    or D$SavingExtension 020202000 | xor D$SavingExtension 020202000

    mov esi DosHeader, edi D$CodeList

    mov ecx PeHeader | sub ecx esi | shr ecx 2 | rep movsd

    mov W$edi 'PE', W$edi+2 0                   ; signature
    add edi 4 | mov W$edi &IMAGE_FILE_MACHINE_I386 ; 386 and more

  ; Compute Number of Sections (NumberOfSections):
    mov eax 1                                   ; Code Section anyway, i suppose.
    On D$UserStubData.uImportSize > 0, inc eax               ; If Import Section wanted.
    On D$uRsrcList > 0, inc eax                 ; If Resources Section wanted.
    On D$UserStubData.uDataSize > 0, inc eax                 ; If Data Section wanted.
                                                ; Code section assumed.
    On B$ExportsectionWanted = &TRUE, inc eax   ; If Export Section wanted.

    If D$SavingExtension = '.SYS'
        jmp L1>
    Else_If D$SavingExtension = '.DLL'
L1:     On D$RelocSectionSize > 8, inc eax      ; If Reloc Section wanted.
    End_If
    add edi 2 | stosw                           ; NumberOfSections

    mov eax 0 | stosd | stosd | stosd           ; time and date stamp
                                                ; pointer to symbol table (for debug)
                                                ; number of symbol
    mov W$edi 0E0 | add edi 2                   ; size of 'optional header'

    mov eax &IMAGE_FILE_32BIT_MACHINE__&IMAGE_FILE_EXECUTABLE_IMAGE
    or eax &IMAGE_FILE_LINE_NUMS_STRIPPED__&IMAGE_FILE_LOCAL_SYMS_STRIPPED
    If D$SavingExtension = '.DLL'
        or eax &IMAGE_FILE_DLL
        On D$RelocSectionSize <= 8, or eax &IMAGE_FILE_RELOCS_STRIPPED
    Else_If D$SavingExtension = '.SYS'
        On D$RelocSectionSize <= 8, or eax &IMAGE_FILE_RELOCS_STRIPPED
    Else
        or eax &IMAGE_FILE_RELOCS_STRIPPED
    End_If


    mov W$edi ax | add edi 2                    ; 'PeHeaderCharacteristics'

    mov D$edi 03010B | add edi 4                ; B$ 0B,01  ; referred as 'magic'...
                                                ; W$ 03     ; Dummy linker version (???)
    mov eax D$UserStubData.uCodeSize | stosd                 ; size of code (.text section)

    mov eax D$AppAllDataSize | stosd            ; size of initialized data (.data + .rsrc+... + .reloc)

    mov D$edi 0 | add edi 4                     ; Never any real Uninitialised section.

    call SearchForEntryPoint
    sub eax D$CodeList | sub eax D$UserStubData.uStartOfCode
    add eax D$UserStubData.uBaseOfCode | stosd               ; RVA entry point (Adress of 'Main:')

    mov eax D$UserStubData.uBaseOfCode | stosd               ; RVA Base of code (0400 in file)
    mov eax D$UserStubData.uBaseOfData | stosd               ; RVA Base of data

    If D$SavingExtension = '.DLL'
        mov eax D$LinkerDllDefault
    Else_If D$SavingExtension = '.SYS'
        mov eax DRIVERDEFAULT
    Else
        mov eax LINKERDEFAULT                   ; image base
    End_If

   ; mov eax LINKERDEFAULT ; ??? Should it be allowed or not ???
   ; Does not seem to work... Whereas 2 indentical DLLs, with same Base work well.
    stosd

    mov D$edi PageSize | add edi 4              ; sections alignement
    mov D$edi 0200 | add edi 4                  ; file alignement

    mov D$edi 04 | add edi 4                    ; W$ 04,00       ; OS version
    mov D$edi 01 | add edi 4                    ; W$ 01,00       ; image version
    mov D$edi 04 | add edi 4                    ; W$ 04,00       ; sub system version
    mov eax 0 | stosd                           ; B$ 00,00,00,00 ; reserved

; 'AppRVAimageSize:'
    mov D$FinalImageSize edi
    mov eax 0 | stosd                           ; RVA image size
    mov D$edi 0400 | add edi 4                  ; headers size
    mov D$edi 0 | add edi 4                     ; checksum (works when zero)
    mov ax W$SubSystem | stosw                  ; sub system

    If D$SavingExtension = '.DLL'
        mov ax W$DllCharacteristics
    Else_If D$SavingExtension = '.SYS'
        mov ax &IMAGE_DLLCHARACTERISTICS_WDM_DRIVER
    Else
        mov eax 0
    End_If
    stosw                                       ; DllCharacteristics
    mov eax D$AppStackMax | stosd
    mov eax D$AppStackMin | stosd
    mov eax D$AppHeapMax | stosd
    mov eax D$AppHeapMin | stosd

    mov D$edi 0 | add edi 4                     ; loader flags
    mov D$edi 010 | add edi 4                   ; number of possible entries in following
                                                ; section table (16 records)
    _________________________

    push edi
        mov eax 0, ecx 020 | rep stosd  ; Clear all 16 * (2 dWords) Entires ('SectionTable').
    pop edi


    If B$ExportsectionWanted = &TRUE
        mov D$FinalBaseOfExport edi, eax 0 | stosd
        mov eax D$ExportSectionLen | stosd
    Else
        add edi 8
    End_If

    If D$UserStubData.uImportSize > 0
        mov eax D$UserStubData.uBaseOfImport | stosd
        mov eax D$Dllnumber | inc eax
        shl eax 2 | mov ebx eax | shl ebx 2 | add eax ebx    ; (eax*4)+(eax*16) = eax * 20
        stosd
    Else
        add edi 8
    End_If

    If D$uRsrcList > 0
        mov eax D$UserStubData.uBaseOfRsrc | stosd
        mov eax D$UserStubData.uRsrcSize | stosd
    Else
        add edi 8
    End_If

    add edi 16                                  ; Now pointing to 'RelocSectionTable'

    .If D$SavingExtension = '.SYS'
        jmp L1>
    .Else_If D$SavingExtension = '.DLL'
L1:     If D$RelocSectionSize > 8
            mov eax 0, D$FinalAppBaseOfReloc edi | stosd
            mov eax D$RelocSectionSize | stosd
        Else
            add edi 8
        End_If
    .Else
        add edi 8
    .End_If

    add edi (12*4)                              ; Now pointing to 'AppSecondImport'

    mov eax D$AppSecondImport | stosd
    mov eax D$AppSecondImportSize | stosd

    add edi (6*4)                               ; Now pointing to 'SectionsHeaders'


    mov D$NextSectionHeaderRVA 01000, D$NextSectionHeaderFilePointer 0400

    If D$UserStubData.uImportSize > 0
        call WriteOneSectionHeader '.ida', 'ta', D$UserStubData.ImportTrueSize, &IMAGE_SCN_CNT_INITIALIZED_DATA__&IMAGE_SCN_MEM_READ__&IMAGE_SCN_MEM_WRITE
    End_If

    If D$uRsrcList > 0
        call WriteOneSectionHeader '.rsr', 'c', D$UserStubData.ResourcesTrueSize, &IMAGE_SCN_CNT_INITIALIZED_DATA__&IMAGE_SCN_MEM_READ
    End_If

    If D$UserStubData.uDataSize > 0
        push D$NextSectionHeaderRVA
        mov eax D$UserStubData.DataTrueSize
        call WriteOneSectionHeader '.dat', 'a', eax, D$DataCharacteristics
           ; &IMAGE_SCN_CNT_INITIALIZED_DATA__&IMAGE_SCN_MEM_READ__&IMAGE_SCN_MEM_WRITE

      ;  mov eax D$uDataSize | add eax D$uVirtualDataSize
        mov eax D$UserStubData.TrueUserDataSize | add eax D$UserStubData.uVirtualDataSize

        pop D$NextSectionHeaderRVA
        mov D$edi-(8*4) eax | Align_On 01000 eax | add D$NextSectionHeaderRVA eax
    End_If

  ; 'AppTrueCodeSize'
    call WriteOneSectionHeader '.tex', 't', D$UserStubData.CodeTrueSize, D$CodeCharacteristics
       ; &IMAGE_SCN_CNT_CODE__&IMAGE_SCN_MEM_EXECUTE___&IMAGE_SCN_MEM_READ

  ; 'ExportSectionHeader'
    If B$ExportsectionWanted = &TRUE
        mov ebx D$FinalBaseOfExport, eax D$NextSectionHeaderRVA, D$ebx eax

        call WriteOneSectionHeader '.eda', 'ta', D$ExportSectionLen, &IMAGE_SCN_CNT_INITIALIZED_DATA__&IMAGE_SCN_MEM_READ
    End_If

  ; 'RelocSectionHeader'
    .If D$SavingExtension = '.SYS'
        jmp L1>
    .Else_If D$SavingExtension = '.DLL'
L1:     If D$RelocSectionSize > 8
            mov ebx D$FinalAppBaseOfReloc, eax D$NextSectionHeaderRVA, D$ebx eax

            call WriteOneSectionHeader '.rel', 'oc', D$RelocSectionSize, &IMAGE_SCN_CNT_INITIALIZED_DATA__&IMAGE_SCN_MEM_READ
        End_If
    .End_If

    mov ebx D$FinalImageSize, eax D$NextSectionHeaderRVA, D$ebx eax

    ; Security Dummy empty Headeers before Source
    mov eax 0, ecx 10 | rep stosd
    ; SourceSectionHeader
    ; Not readable initialised data; don't keep; don't cache...
    mov D$LocOfSourceHeader edi
    call WriteOneSectionHeader '.src', 0, D$SrcEditor.SourceLen, &IMAGE_SCN_MEM_DISCARDABLE__&IMAGE_SCN_MEM_NOT_CACHED__&IMAGE_DLLCHARACTERISTICS_NO_BIND__&IMAGE_DLLCHARACTERISTICS_DYNAMIC_BASE ; 06000840

    mov ecx D$CodeList | add ecx 0400 | sub ecx edi | shr ecx 2
    mov eax 0 | rep stosd
;Else
;    mov ecx 20, eax 0 | rep stosd
;End_If
;ret
EndP

; Writes 10 dWords for each Section Header:

[NextSectionHeaderRVA: ?    NextSectionHeaderFilePointer: ?]

Proc WriteOneSectionHeader:
    Arguments @NameLow, @NameHigh, @Size, @Flags

    mov eax D@NameLow | stosd
    mov eax D@NameHigh | stosd
    mov eax D@Size | stosd
    mov eax D$NextSectionHeaderRVA | stosd
    mov eax D@Size | Align_On 0200 eax | stosd
    mov ecx eax
    Align_On 01000 eax | add D$NextSectionHeaderRVA eax
    mov eax D$NextSectionHeaderFilePointer | stosd
    mov eax 0 | stosd | stosd | stosd
    mov eax D@Flags | stosd
    add D$NextSectionHeaderFilePointer ecx

EndP



;&IMAGE_FILE_32BIT_MACHINE 0100h
;IMAGE_FILE_AGGRESIVE_WS_TRIM 010h
;&IMAGE_FILE_BYTES_REVERSED_HI 8000h
;&IMAGE_FILE_BYTES_REVERSED_LO 080h
;IMAGE_FILE_DEBUG_STRIPPED 0200h
;&IMAGE_FILE_DLL 2000h
;&IMAGE_FILE_EXECUTABLE_IMAGE 02h
;IMAGE_FILE_LARGE_ADDRESS_AWARE 020h
;&IMAGE_FILE_LINE_NUMS_STRIPPED 04h
;&IMAGE_FILE_LOCAL_SYMS_STRIPPED 08h
;IMAGE_FILE_NET_RUN_FROM_SWAP 0800h
;IMAGE_FILE_NET_RUN_FROM_SWAP 800
;IMAGE_FILE_RELOCS_STRIPPED 01h
;IMAGE_FILE_REMOVABLE_RUN_FROM_SWAP 0400h
;IMAGE_FILE_SYSTEM 1000h
;IMAGE_FILE_UP_SYSTEM_ONLY 4000h
 _________________________________________________________________________________________

ResourcesStub:
____________________________________________________________________________________________

[RT_AVI              0-1
 RT_WAVE             0-2]


;;
         &RT_DLGINCLUDE, &RT_PLUGPLAY,
         &RT_VXD, &RT_ANICURSOR, &RT_MANIFEST

    All the common resources types are:

    Equate          Value   Description
    &RT_CURSOR          1   Hardware-dependent cursor resource.
    &RT_BITMAP          2   Bitmap resource.
    &RT_ICON            3   Hardware-dependent icon resource.
    &RT_MENU            4   Menu resource.
    &RT_DIALOG          5   Dialog box.
    &RT_STRING          6   String-table entry.
    &RT_FONTDIR         7   Font directory resource.
    &RT_FONT            8   Font resource.
    &RT_ACCELERATOR     9   Accelerator table.
    &RT_RCDATA          10  Application-defined resource (raw data).
    &RT_MESSAGETABLE    11  Message-table entry.
    &RT_GROUP_CURSOR    12  Hardware-independent cursor resource.
    &RT_GROUP_ICON      14  Hardware-independent icon resource.
    &RT_VERSION         16  Version resource.
    &RT_DLGINCLUDE      17  Allows a resource editing tool to associate a string with an .rc file.
                            Typically, the string is the name of the header file that provides symbolic names.
                            The resource compiler parses the string but otherwise ignores the value.
                            For example,  1 DLGINCLUDE "MyFile.h"
    &RT_PLUGPLAY        19  Plug and Play resource.
    &RT_VXD             20  VXD.
    &RT_ANICURSOR       21  Animated cursor.
    &RT_ANIICON         22  Animated icon.
    &RT_HTML            23  HTML resource.
    &RT_MANIFEST        24  Side-by-Side Assembly Manifest.

    ; Specific resources for NE files
    &RT_NEWRESOURCE     8192    Used to create new resource types
    &RT_NEWBITMAP       8194    new bitmap for NE files (&RT_NEWRESOURCE+&RT_BITMAP)
    &RT_NEWMENU         8196    New menu for NE files (&RT_NEWRESOURCE+&RT_MENU)
    &RT_NEWDIALOG       8197    New dialog for NE files (&RT_NEWRESOURCE+&RT_DIALOG)
    &RT_ERROR           32767   Error equate for NE files.

    ; Specific for RosAsm files
    RT_AVI              0-1     Avi files
    RT_WAVE             0-2     Wav files


    RosAsm currently can handle the following resources:
    RT_AVI, RT_WAVE
    &RT_CURSOR, &RT_BITMAP, &RT_ICON, &RT_MENU, &RT_DIALOG,
    &RT_STRING, &RT_FONTDIR, &RT_FONT, &RT_ACCELERATOR,
    &RT_RCDATA, &RT_MESSAGETABLE, &RT_GROUP_CURSOR,
    &RT_GROUP_ICON, &RT_MANIFEST, &RT_VERSION

;;

 ________________________________________________________________________________________


[ICONDIR.idReservedDis 0
 ICONDIR.idTypeDis 2
 ICONDIR.idCountDis 4]

[Size_Of_ICONDIR 6] ; unaligned

[ICONDIRENTRY.bWidthDis 0
 ICONDIRENTRY.bHeightDis 1
 ICONDIRENTRY.bColorCountDis 2
 ICONDIRENTRY.bReservedDis 3
 ICONDIRENTRY.wPlanesDis 4
 ICONDIRENTRY.wBitCountDis 6
 ICONDIRENTRY.dwBytesInResDis 8
 ICONDIRENTRY.dwImageOffsetDis 12]

[Size_Of_ICONDIRENTRY 16] ; aligned


[ICONIMAGE.BmpNfoHdr.biSizeDis 0
 ICONIMAGE.BmpNfoHdr.biWidthDis 4
 ICONIMAGE.BmpNfoHdr.biHeightDis 8
 ICONIMAGE.BmpNfoHdr.biPlanesDis 12
 ICONIMAGE.BmpNfoHdr.biBitCountDis 14
 ICONIMAGE.BmpNfoHdr.biCompressionDis 16
 ICONIMAGE.BmpNfoHdr.biSizeImageDis 20
 ICONIMAGE.BmpNfoHdr.biXPelsPerMeterDis 24
 ICONIMAGE.BmpNfoHdr.biYPelsPerMeterDis 28
 ICONIMAGE.BmpNfoHdr.biClrUsedDis 32
 ICONIMAGE.BmpNfoHdr.biClrImportantDis 36]

[Size_Of_ICONIMAGE 40] ; without the data at the end in sequence of arrays (RGBQUAD+icXOR(xxx bytes)+icAND(xxx bytes)

[BIT31 08000_0000]

; ICONRESOURCE structure is the full Icon and Gropu Icon structure in the rsrc section
[IconRes:

 ; Level 1:

 ; 1st IMAGE_RESOURCE_DIRECTORY
 ImgRes1.Characteristics: D$ 0
 ImgRes1.TimeDateStamp: D$ 0
 ImgRes1.MajorVersion: W$ 0
 ImgRes1.MinorVersion: W$ 0
 ImgRes1.NumberOfNamedEntries: W$ 0
 ImgRes1.NumberOfIdEntries: W$ 2 ; 2 next resource records

 ; IMAGE_RESOURCE_DIRECTORY_ENTRY. RosAsm does not allows named resources Types yet. Therefore, the 1st Member does not contains BIT31 value
 ImgResDirEntry1.Id: D$ &RT_ICON
 ImgResDirEntry1.OffsetToData: D$ Level2Rt_Icon-IconRes+BIT31 ; Level2Rt_Icon-StartOfRsrc+BIT31 ;80000028h (0C28h)

 ImgResDirEntry2.Id: D$ &RT_GROUP_ICON
 ImgResDirEntry2.OffsetToData: D$ Level2Rt_Group_Icon-IconRes+BIT31   ; Level2Rt_Group_Icon-StartOfRsrc+BIT31;80000040h (0C40h)

; Level 2: (resource TYPEs directory)
; IMAGE_RESOURCE_DIRECTORY
Level2Rt_Icon:
 ImgResDir_2RT_Icon.Characteristics: D$ 0
 ImgResDir_2RT_Icon.TimeDateStamp: D$ 0
 ImgResDir_2RT_Icon.MajorVersion: W$ 0
 ImgResDir_2RT_Icon.MinorVersion: W$ 0
 ImgResDir_2T_Icon.NumberOfNamedEntries: W$ 0
 ImgResDir_2RT_Icon.NumberOfIdEntries: W$ 1 ; 1 record

 ; IMAGE_RESOURCE_DIRECTORY_ENTRY
 ImgResDirEntry_Level2Icon.Id: D$ 1
 ImgResDirEntry_Level2Icon.OffsetToData: D$ Level3Rt_Icon-IconRes+BIT31   ; Level3Rt_Icon-StartOfRsrc+BIT31;80000070h; ID 1: icon; > 0C70h

; IMAGE_RESOURCE_DIRECTORY
Level2Rt_Group_Icon:
 ImgResDir_2RT_GpIcon.Characteristics: D$ 0
 ImgResDir_2RT_GpIcon.TimeDateStamp: D$ 0
 ImgResDir_2RT_GpIcon.MajorVersion: W$ 0
 ImgResDir_2RT_GpIcon.MinorVersion: W$ 0
 ImgResDir_2RT_GpIcon.NumberOfNamedEntries: W$ 0
 ImgResDir_2RT_GpIcon.NumberOfIdEntries: W$ 1   ; 1 record

 ; IMAGE_RESOURCE_DIRECTORY_ENTRY
 ImgResDirEntry_Level2GPIcon.Id: D$ 100
 ImgResDirEntry_Level2GPIcon.OffsetToData: D$ Level3Rt_Group_Icon-IconRes+BIT31   ; Level3Rt_Group_Icon-StartOfRsrc+BIT31; ID 64h: Group icon > 0C88h


; Level 3: (last one to one language resources pointers - language dir

; IMAGE_RESOURCE_DIRECTORY RESOURCE_DIR_ENTRY followed by

Level3Rt_Icon:
 ImgResDir_3RT_Icon.Characteristics: D$ 0
 ImgResDir_3RT_Icon.TimeDateStamp: D$ 0
 ImgResDir_3RT_Icon.MajorVersion: W$ 0
 ImgResDir_3RT_Icon.MinorVersion: W$ 0
 ImgResDir_3RT_Icon.NumberOfNamedEntries: W$ 0
 ImgResDir_3RT_Icon.NumberOfIdEntries: W$ 1

 ; IMAGE_RESOURCE_DIRECTORY_ENTRY for level 3, the id is the lamguage id and the offset is relative to the start of resources only
 ImgResDirEntry_Level3Icon.LangId: D$ &LCID_ENGLISH_UNITED_STATES ; Same as: &LANG_USER_DEFAULT+&LANG_ENGLISH
 ImgResDirEntry_Level3Icon.OffsetToData: D$ Level4Rt_Icon-IconRes

Level3Rt_Group_Icon:
 ImgResDir_3RT_GpIcon.Characteristics: D$ 0
 ImgResDir_3RT_GpIcon.TimeDateStamp: D$ 0
 ImgResDir_3RT_GpIcon.MajorVersion: W$ 0
 ImgResDir_3RT_GpIcon.MinorVersion: W$ 0
 ImgResDir_3RT_GpIcon.NumberOfNamedEntries: W$ 0
 ImgResDir_3RT_GpIcon.NumberOfIdEntries: W$ 1

 ImgResDirEntry_Level3GpIcon.LangId: D$ &LCID_ENGLISH_UNITED_STATES ; Same as: &LANG_USER_DEFAULT+&LANG_ENGLISH
 ImgResDirEntry_Level3GpIcon.OffsetToData: D$ Level4Rt_Group_Icon-IconRes


;Level 4: (records of each resource: PTR, size, CodePage, reserved)

;RsrcRVA = BaseOfRsrc-StartOfRsrc RESOURCE_DATA_ENTRY = IMAGE_RESOURCE_DATA_ENTRY

; Below are leaf resource data
Level4Rt_Icon:
 IMAGE_RESOURCE_DATA_ENTRY_4RTIco.OffsetToData: D$ 0    ; IconHeader-image_base or IconHeader-IconRes+RsrcRVA
 IMAGE_RESOURCE_DATA_ENTRY_4RTIco.Size1: D$ uIconEnd-uIcon
 IMAGE_RESOURCE_DATA_ENTRY_4RTIco.CodePage: D$ 0
 IMAGE_RESOURCE_DATA_ENTRY_4RTIco.Reserved: D$ 0

Level4Rt_Group_Icon:
 IMAGE_RESOURCE_DATA_ENTRY_4RTGpIco.OffsetToData: D$ 0  ; Group_Icon-image_base or Group_Icon-IconRes+RsrcRVA
 IMAGE_RESOURCE_DATA_ENTRY_4RTGpIco.Size1: D$ uGroupIconEnd-uGroupIcon
 IMAGE_RESOURCE_DATA_ENTRY_4RTGpIco.CodePage: D$ 0
 IMAGE_RESOURCE_DATA_ENTRY_4RTGpIco.Reserved: D$ 0


; icon data. This icon image is for compilation only. At start of RosAsm Run, the default
; icon is copyed from Icon Editor to here. The Editor version is in fact used as temporary
; storage. It is uded in LoadDisResources and also in icon editr when exporting it onto rosasm ("Save in RosAsm" menu item)

; ICONDIRENTRY structure
uIcon:

IconHeader:

 ICONIMAGE1.BmpNfoHdr.biSize: D$ Size_Of_ICONIMAGE
 ICONIMAGE1.BmpNfoHdr.biWidth: D$ 32
 ICONIMAGE1.BmpNfoHdr.biHeight: D$ (32*2) ; always double
 ICONIMAGE1.BmpNfoHdr.biPlanes: W$ 1
 ICONIMAGE1.BmpNfoHdr.biBitCount: W$ 4 ; {number color bits 4 = 16 colors, 8 = 256 pixel is a byte}
 ICONIMAGE1.BmpNfoHdr.biCompression: D$ &BI_RGB
 ICONIMAGE1.BmpNfoHdr.biSizeImage: D$ uIconEnd-IconXorMask; Is the total size of the XorMask and the AndMask
 ICONIMAGE1.BmpNfoHdr.biXPelsPerMeter: D$ 0
 ICONIMAGE1.BmpNfoHdr.biYPelsPerMeter: D$ 0
 ICONIMAGE1.BmpNfoHdr.biClrUsed: D$ 0
 ICONIMAGE1.BmpNfoHdr.biClrImportant: D$ 0

; RGBQUAD Array.
IconPalette:    ;Blue,green,red,0    (16 color palette -values seams to be fixed ones-) = 64

 RGBQUAD1.Data1.rgbBlue: B$  0    RGBQUAD1.Data1.rgbGreen: B$  0    RGBQUAD1.Data1.rgbRed: B$  0   RGBQUAD1.Data1.rgbReserved: B$  0    ; color 0
 RGBQUAD1.Data2.rgbBlue: B$  0    RGBQUAD1.Data2.rgbGreen: B$  0    RGBQUAD1.Data2.rgbRed: B$ 128  RGBQUAD1.Data2.rgbReserved: B$  0    ; 1
 RGBQUAD1.Data3.rgbBlue: B$  0    RGBQUAD1.Data3.rgbGreen: B$ 128   RGBQUAD1.Data3.rgbRed: B$  0   RGBQUAD1.Data3.rgbReserved: B$  0    ; 2
 RGBQUAD1.Data4.rgbBlue: B$  0    RGBQUAD1.Data4.rgbGreen: B$ 128   RGBQUAD1.Data4.rgbRed: B$ 128  RGBQUAD1.Data4.rgbReserved: B$  0    ; 3
 RGBQUAD1.Data5.rgbBlue: B$  128  RGBQUAD1.Data5.rgbGreen: B$  0    RGBQUAD1.Data5.rgbRed: B$  0   RGBQUAD1.Data5.rgbReserved: B$  0    ; 4
 RGBQUAD1.Data6.rgbBlue: B$  128  RGBQUAD1.Data6.rgbGreen: B$  0    RGBQUAD1.Data6.rgbRed: B$ 128  RGBQUAD1.Data6.rgbReserved: B$  0    ; 5
 RGBQUAD1.Data7.rgbBlue: B$  128  RGBQUAD1.Data7.rgbGreen: B$ 128   RGBQUAD1.Data7.rgbRed: B$  0   RGBQUAD1.Data7.rgbReserved: B$  0    ; 6
 RGBQUAD1.Data8.rgbBlue: B$  192  RGBQUAD1.Data8.rgbGreen: B$ 192   RGBQUAD1.Data8.rgbRed: B$ 192  RGBQUAD1.Data8.rgbReserved: B$  0    ; 7
 RGBQUAD1.Data9.rgbBlue: B$  128  RGBQUAD1.Data9.rgbGreen: B$ 128   RGBQUAD1.Data9.rgbRed: B$ 128  RGBQUAD1.Data9.rgbReserved: B$  0    ; 8
 RGBQUAD1.Data10.rgbBlue: B$  0   RGBQUAD1.Data10.rgbGreen: B$  0   RGBQUAD1.Data10.rgbRed: B$ 255 RGBQUAD1.Data10.rgbReserved: B$  0   ; 9 Red
 RGBQUAD1.Data11.rgbBlue: B$  0   RGBQUAD1.Data11.rgbGreen: B$ 255  RGBQUAD1.Data11.rgbRed: B$  0  RGBQUAD1.Data11.rgbReserved: B$  0   ; A
 RGBQUAD1.Data12.rgbBlue: B$  0   RGBQUAD1.Data12.rgbGreen: B$ 255  RGBQUAD1.Data12.rgbRed: B$ 255 RGBQUAD1.Data12.rgbReserved: B$  0   ; B
 RGBQUAD1.Data13.rgbBlue: B$  255 RGBQUAD1.Data13.rgbGreen: B$  0   RGBQUAD1.Data13.rgbRed: B$  0  RGBQUAD1.Data13.rgbReserved: B$  0   ; C blue
 RGBQUAD1.Data14.rgbBlue: B$  255 RGBQUAD1.Data14.rgbGreen: B$  0   RGBQUAD1.Data14.rgbRed: B$ 255 RGBQUAD1.Data14.rgbReserved: B$  0   ; D
 RGBQUAD1.Data15.rgbBlue: B$  255 RGBQUAD1.Data15.rgbGreen: B$ 255  RGBQUAD1.Data15.rgbRed: B$  0  RGBQUAD1.Data15.rgbReserved: B$  0   ; E
 RGBQUAD1.Data16.rgbBlue: B$  255 RGBQUAD1.Data16.rgbGreen: B$ 255  RGBQUAD1.Data16.rgbRed: B$ 255 RGBQUAD1.Data16.rgbReserved: B$  0   ; F

IconXorMask:    ; XOR color mask: (32*16 octets > 2 pixels / byte > 32*32 pixels) = 512

B$    0    0    0    0    0    0    0    0    0    0    0    0    0   0C    0    0
B$   09  099  099  099  099  099  099  099  099  099  099  099  099   0C  0C0    0
B$   09  099  099  099  099  099  099  099  099  099  099  099  099   0C  0CC    0
B$    0    0   09  099  099  099  099  099  099  099  099  099  099   0C  0CC  0C0
B$   03  03B   09  099  099  099  099  099  099  099  099  099  099   0C  0CC  0C0
B$    0  033   09  099  090    0    0    0    0  099  099  099  099   0C  0CC  0C0
B$    0   03   09  099  090  0BB  0BB  0BB  0B0  099  099  099  099   0C  0CC  0C0
B$    0    0   09  099  090  0DD  0BB  0BB  0B0  099  099  099  099   0C  0CC  0C0
B$    0    0   09  099  090  0DD  0BB  0BB  0B0  099  099  099  099   0C  0CC  0C0
B$    0    0   09  099  090  0DD  0DD  033  030  099  099  099  099   0C  0CC  0C0
B$    0    0    0    0    0  0DD  0DD    0    0  099  099  099  099   0C  0CC  0C0
B$    0    0   03  03B  0BB  0BD  0DD    0    0  099  099  099  099   0C  0CC  0C0
B$    0    0    0  033  0BB  0BB  0DD    0    0  099  099  099  099   0C  0CC  0C0
B$    0    0  0C0   03  03B  0BB  0BD    0    0    0    0    0    0   0C  0CC  0C0
B$   0E  0E0  0CC    0  033  033  033    0    0  033  0BB  0BB  0BB  0BB  0CC  0C0
B$   0E  0E0  0CC  0C0    0    0    0    0    0   03  03B  0BB  0BB  0BB  0BC  0C0

B$   0E  0E0  0CC  0CC    0    0    0    0   0C    0  033  0BB  0BB  0BB  0BB  0C0
B$   0E  0E0  0CC  0CC    0   0E  0EE  0EE   0C  0C0   03  033  033  033  033  030
B$   0E  0E0  0CC  0CC    0   0E  0EE  0EE   0C  0CC    0    0    0    0    0    0
B$   0E  0E0  0CC  0CC    0   0E  0EE  0EE   0C  0CC  0C0    0    0    0    0    0
B$   0E  0E0    0    0    0   0E  0EE  0EE   0C  0C0    0    0    0    0    0    0
B$   0E  0EE  0EE  0EE  0EE  0EE  0EE  0EE   0C  0C0  0AA  0AA  0AA  0AA   0C    0
B$   0E  0EE  0EE  0EE  0EE  0EE  0EE  0EE   0C  0C0  0AA  0AA  0AA  0AA   0C  0C0
B$   0E  0EE  0EE  0EE  0EE  0EE  0EE  0EE   0C  0C0  0AA  0AA  0AA  0AA   0C  0CC
B$   0E  0EE  0EE  0EE  0EE  0EE  0EE  0EE   0C  0C0  0AA  0AA  0AA  0AA   0C  0CC
B$    0    0    0    0    0    0    0    0   0C  0C0  0AA  0AA  0AA  0AA   0C  0CC
B$   03  03B  0BB  0BB  0BB  0BB  0BB  0BB  0BB  0C0  0AA  0AA  0AA  0AA   0C  0CC
B$    0  033  0BB  0BB  0BB  0BB  0BB  0BB  0BB  0B0  0AA  0AA  0AA  0AA   0C  0CC
B$    0   03  03B  0BB  0BB  0BB  0BB  0BB  0BB  0B0    0    0    0    0   0C  0CC
B$    0    0  033  033  033  033  033  033  033  033   03  0BB  0BB  0BB  0BB  0CC
B$    0    0    0    0    0    0    0    0    0    0    0  03B  0BB  0BB  0BB  0BC
B$    0    0    0    0    0    0    0    0    0    0    0   03  033  033  033  033

IconAndMask:    ; AND monochrome mask: (8*16 octects > 8 pixels / byte > 32*32 pixels) = 128

B$    0    0    0   0F    0    0    0   07    0    0    0   03    0    0    0   01
B$  080    0    0   01  0C0    0    0   01  0E0    0    0   01  0F0    0    0   01
B$  0F0    0    0   01  0F0    0    0   01  0F0   03  080   01  0F8   03  080   01
B$  0FC   03  080   01   06   03  080   01   03   03  0C0   01   01  0FF  0E0   01
B$    0  0C0  030   01    0  0C0  018   01    0  0C0   0F  0FF    0  0C0   07  0FF
B$    0    0    0   07    0    0    0   03    0    0    0   01    0    0    0    0
B$    0    0    0    0    0    0    0    0  080    0    0    0  0C0    0    0    0
B$  0E0    0    0    0  0F0    0    0    0  0FF  0FF  0F8    0  0FF  0FF  0FC    0

uIconEnd:
;;
 Group icon and entry may be considered as fixed, like upper headers. Theorycaly, they are
 not, but in practice, they are. More than that, all these values don't seam to be used
 by win95: changing them all to anything else doesn't make any difference... I suppose
 that Win simply reads the sections headers and jumps directly to the file icon header
 (before palette), which one is NOT unused.
;;
; group icon: (icons directory) GRPICONDIR+GRPICONDIRENTRY
; https://docs.microsoft.com/en-us/previous-versions/ms997538(v=msdn.10)?redirectedfrom=MSDN
; https://devblogs.microsoft.com/oldnewthing/20120720-00/?p=7083
; https://social.msdn.microsoft.com/Forums/vstudio/en-US/23d7c577-e524-45d8-8969-c5fd57915fcd/reading-the-icon-file-and-its-structure?forum=vcgeneral
; https://www.codeproject.com/script/Content/ViewAssociatedFile.aspx?rzp=%2FKB%2Fcs%2FIconLib%2Ficonlib_src.zip&zep=IconLib%2FSystem%2FDrawing%2FIconLib%2FStructs.cs&obid=16178&obtid=2&ovid=1

uGroupIcon:

 GRPICONDIR.idReserved: W$ 0    ; reserved (must be 0)
 GRPICONDIR.idType: W$ 1        ; type 1 for icon and 2 for cursor
 GRPICONDIR.idCount: W$ 1       ; How many images?
; followed by GRPICONDIRENTRY. idEntries. The entries for each image
; The idCount member indicates how many images are present in the icon resource.
; The size of the idEntries array (GRPICONDIRENTRY structure below) is determined by idCount.
; There exists one GRPICONDIRENTRY for each icon image in the resource, providing details about its size and color depth.
 GRPICONDIRENTRY.bWidth: B$ 32  ; Width, in pixels, of the image
 GRPICONDIRENTRY.bHeight: B$ 32 ; Height, in pixels, of the image
 GRPICONDIRENTRY.bColorCount: B$ 16 ; Number of colors in image (0 if >=8bpp)
 GRPICONDIRENTRY.bReserved: B$ 0    ; Reserved
 GRPICONDIRENTRY.wPlanes: W$ 1      ; Color Planes
 GRPICONDIRENTRY.wBitCount: W$ 4    ; Bits per pixel
 GRPICONDIRENTRY.dwBytesInRes: D$ uIconEnd-uIcon    ; how many bytes in this resource ? 64+512+128+Size_Of_ICONIMAGE = uIconEnd-uIcon
 GRPICONDIRENTRY.nId: W$ 1              ; the ID
; The dwBytesInRes member indicates the total size of the RT_ICON resource referenced by the nID member.
; nID is the RT_ICON identifier that can be passed to FindResource, LoadResource and LockResource to obtain
; a pointer to the ICONIMAGE structure (defined above) for this image.
; While Windows imposes no restrictions on the sizes of icons, common sizes include 16, 32, and 48 pixels square.
; For this reason, developers are encouraged to include a minimum of the following sizes and color depths in
; their icon resources:
; 16 x 16 = 16 colors
; 32 x 32 = 16 colors
; 48 x 48 = 256 colors

uGroupIconEnd:
EndOfRsrc:]
____________________________________________________________________________________________

;;
 This is what would looks like a hand made menu:

[uMenu:     U$ 01 04 00 00       ; 01 unknown by me; 04 must be &RT_MENU

0 0 0 0          M00_Tree       0   0  '&Tree' 0  0


0 0 0 0          0                0   1  '&File' 0  0 0 0
0 0 0 0          M00_New         0   0  '&New' 0
0 0 0 0          M00_Open        0   0  '&Open' Tab 'F3' 0
0 0 0 0          0 0 0 0                                           ; separator
0 0 0 0          M00_Open_source_only 0   0  'Open source only' 0
0 0 1 0          M00_Open_Icon_only   0   0  'Open Icon only' 0
0 0 1 0          M00_Open_Menu_only   0   0  'Open Menu only' 0
0 0 0 0          0 0 0 0                                           ; separator
0 0 1 0          M00_Side_open   0   0  '&Side open' 0
0 0 0 0          0 0 0 0                                           ; separator
0 0 1 0          M00_Save_As      0   0  'Save &As' 0
0 0 0 0          0 0 0 0                                           ; separator
0 0 0 0          M00_Save_Source_only 0   0  'Save source only' Tab 'F2' 0 0
0 0 1 0          M00_Save_Icon_only   0   0  'Save Icon only' Tab 'F2' 0 0
0 0 1 0          M00_Save_Menu_only   0   0  'Save Menu only' Tab 'F2' 0 0
0 0 0 0          0 0 0 0                                           ; separator
0 0 0 0          M00_Exit        0 080  'E&xit' Tab 'Alt+X' 0 0


0 0 0 0          0               0   1  '&Edit' 0  0 0 0
0 0 1 0          M00_Undo       0   0  '&Undo' Tab 'Ctrl+Z' 0
0 0 0 0          0 0 0 0                                           ; separator
0 0 0 0          M00_Cut        0   0  'Cu&t' Tab 'Ctrl+X'   0 0
0 0 0 0          M00_Copy       0   0  '&Copy' Tab 'Ctrl+C'    0
0 0 0 0          M00_Paste      0   0  '&Paste' Tab 'Ctrl+V' 0 0
0 0 0 0          M00_Delete     0   0  '&Delete' Tab 'Del'   0 0
0 0 0 0          0 0 0 0                                           ; separator
0 0 1 0          M00_Select_All  0 080  'Select &All'  0 0

0 0 0 0          0               0   1  'Search' 0 0 0
0 0 0 0          M00_Find       0   0  'Find' 0
0 0 0 0          M00_Replace    0 080  'Replace' 0 0

0 0 0 0          M00_Compile      0   0  '&Compile' 0           ; alone

0 0 1 0          M00_Run          0   0  '&Run' 0

0 0 0 0          M00_Calc         0   0  'Calc' 0

0 0 1 0          M00_HexAsc       0   0  'HexAsc' 0

0 0 0 0          0                 0   1  'Resources' 0 0 0 0
0 0 0 0          M00_Icon         0   0  '&Icon' 0 0
0 0 1 0          M00_Dialog_box       0   0  '&Dialog Box' 0 0
0 0 1 0          M00_BitMap       0   0  '&BitMap' 0 0
0 0 1 0          M00_Cursor       0   0  '&Cursor' 0 0
0 0 1 0          M00_String       0   0  '&String' 0 0
0 0 1 0          M00_Font         0   0  '&Font' 0 0
0 0 1 0          M00_Accelerators 0   0  '&Accelerators' 0 0
0 0 1 0          M00_RcData       0   0  'RcData' 0
0 0 1 0          M00_MessageTable 0   0  'MessageTable' 0
0 0 0 0          M00_Menus         0 080  '&Menus' 0

0 0 0 0          M00_Configuration       0   0  'Configuration' 0 0

0 0 0 0          0                 0    1  '&Help' 0 0 0 0
0 0 0 0          M00_Help_Editor    0    0  'Help &Editor' 0
0 0 0 0          M00_Help_Tree_view    0    0  'Help Tree &View' 0 0
0 0 0 0          0 0 0 0                                           ; separator
0 0 1 0          M00_Asm_Mnemonics        0    0  'Asm &Mnemonics' 0
0 0 0 0          0 0 0 0                                           ; separator
0 0 1 0          M00_Win32_Api_List         0    0  'Win32 &Api List' 0 0
0 0 1 0          M00_Win32_Equates_List      0    0  'Win32 E&quates List' 0 0
0 0 1 0          M00_Win32_Structures_List        0    0  'Win32 &Structures List' 0
0 0 1 0          M00_Win32_Data_Types        0    0  'Win32 Data &Types' 0 0
0 0 0 0          0 0 0 0                                           ; separator
0 0 0 0          M00_About        0  080  '&About' Tab 'F1' 0 0

0 0 0 0          M00_<<<<_         0   0  '   <<<<  ' 0 0

0 0 0 0          M00_>>>>_      0   080  '   >>>>  ' 0 0


    ; hot keys (see later):

  ;  01  070  03E8  00    ;03E8 > about ID  (F1)
  ;  01  071  03F4  00    ;03F4 > Save ID   (F2)
  ;  01  072  03EC  00    ;03EC > Open ID   (F3)
  ; 090  078  03ED  00    ;03ED > Exit ID   (Alt-X)  78 > 'x'

  ; D$ 0 0 0 0 0 0 0

uMenuEnd:]
;;

 __________________________________________________________________________________________
;;
 Resource section begin with a tree structure pointing to data. This tree is like a
 hard disk directory structure. At root, we find the main entries, one for each resource
 type. At last, we find something like a file icon: pointers to true data. This last one
 is a leave (the 'file icon', not the true data). Up others are nodes.
 The levels are:
 - root dir (points to resources types)
 - types dir (points to languages types)
 - pointers dir (points to true data)

 Each dir has an height words header. they are all zero but last one: records number in
 the dir; and as many records of two dWords. Exemple for root dir with two resources:

[Resources: W$ 0,0,0,0,0,0,0,2  ; 2 next resources records
 D$ &RT_ICON,  0_80000020        ; 080 > it points to a node.
 &RT_GROUP_ICON, 0_80000038      ; 020 / 038 are displacememnts Ptr (from start of .rsrc)

 Leaves have no 8 words header and are 4 dWords long (RVA ptr / size / CodePage / reserved)

 The only info i found about CodePage dWord is this:
 "... CodePage ...should be used when decoding code point values within the resource data.
  Typically for new applications the code page would be the unicode code page."
 (??????????????????!!!!!!!!!!!!!!!) >>> set at zero until i understand more...

 For .rsrc section construction, we first search for the total lenght of this tree, save
 pointers to each dir and work downside up: first write the data, then fill dirs backward.
 uRsrcsList is a temporary list containing needed information on each resource in
 memory.
;;
 ___________________________________________________________________________________________

[ID_Icon 1,  Language &LCID_ENGLISH_UNITED_STATES,  ID_Group_Icon 1]

; resource temporary list: up to 200 resource >>> to change for dynamic memory later.

[DumRL: 0 0 0 0 0]  ; to stop upward search on zeros
;;
[uRsrcList:         ; RosAsm infos storage for .rsrc section building (5 dWords per resource)
   D$ 0             ; Type
      0             ; ID
   0409             ; Language
      0             ; Data pointer
      0             ; Size
      #MAXRESOURCE]
;;

[uRsrcList:                     ; RosAsm infos storage for .rsrc section building (5 dWords per resource)
 uRsrcList.Type: D$ 0           ; Type
 uRsrcList.NameId: D$ 0             ; ID
 uRsrcList.Language: D$ &LCID_ENGLISH_UNITED_STATES    ; Language &LCID_ENGLISH_UNITED_STATES
 uRsrcList.DataPointer: D$ 0    ; Data pointer
 uRsrcList.Size: D$ 0 #MAXRESOURCE]; Size
 ;uRsrcListTotalSize: B$ 0 #MAXRESOURCE];(Size_Of_uRsrcList*(MAXRESOURCE-1))] ; Size
[TempSize_Of_uRsrcList 14016]
; This must be used rather then the correct array of uRsrcList. If setting to virtual data or
; the proper amount of array elements (3500*Size_Of_uRsrcList), it will destroy all resources in the last part of ReleaseResourceMemory function
; To be fixed later. Need to make the resoruces a dll with the proper pointers and reviewed code
; See NewTemporaryFillRsrcList

[uRsrcList.TypeDis 0
 uRsrcList.NameIdDis 4
 uRsrcList.LanguageDis 8
 uRsrcList.DataPointerDis 12
 uRsrcList.SizeDis 16]

[Size_Of_uRsrcList 20] ; Total size with = 14016 bytes (20*3500)


[RsrcList.NameIdDis 0
 RsrcList.DataPointerDis 04
 RsrcList.SizeDis 08]

[Size_Of_RsrcList 12]
;;
[uRsrcList:         ; RosAsm infos storage for .rsrc section building (5 dWords per resource)
   D$ 0             ; Type
      0             ; ID
   0409             ; Language
      0             ; Data pointer
      0             ; Size
      #MAXRESOURCE]
;;
;[Dum2RL: 0 0 0 0 0]


[RsrcHeadPtr: 0
 RsrcSectionOrigine: 0
 RsrcSectionPtr: 0
 RsrcTypePtr: 0
 RsrcLangPtr: 0
 RsrcPtrPtr: 0
 uRsrcListPtr: 0]


[HeadLine | add edi 2  ; we have just written some dWords with strings instructions
            mov eax #1 | stosw | mov eax 0 | stosw | stosd | stosd | stosd
            sub edi 2] ; we are going to write some more dWords...


; We set here the list of existing resources for the app resources section. We store
; the type, the ID, Dummy language, Pointer to resource data and size. For menu, i let
; some 'RosAsm developpement internal' test that i use to study menus encoding:

[TypeByName: 0]

____________________________________________________________________________________________

[NoResources: ?    NoMainIcon: ?]
 ________________________________________________________________________________________
 ________________________________________________________________________________________

;                                   data job
 ________________________________________________________________________________________
 ________________________________________________________________________________________

[LenOfDataSet: 0  AfterLastDataLabel: 0  DataLoopValue: 0  DefSize: 0]

Proc BuildData:

    mov eax D$CodeListPtr | mov D$DataList eax | mov D$DataListPtr eax
    call StoreDatas
    mov eax D$DataListPtr | sub eax D$DataList | mov D$UserStubData.uDataSize eax
    mov eax D$DataListPtr

    ; Clear all possible trailing left Source Text:
    push eax
        While B$eax <> 0
            mov B$eax 0 | inc eax
        End_While
    pop eax

    Align_on 0200 eax | mov D$CodeListPtr eax
    call StoreVirtualData

;;
  Case of ?Data without any Data >>> We force a dummy .Data Section, because usually,
  in RosAsm outputed PEs, the ?Data are a simple RVA extension of Data, for saving the
  addition of one more, and no use .bss Section, with a different header:
;;
    .If D$UserStubData.uDataSize = 0
        If D$UserStubData.uVirtualDataSize <> 0
            add D$CodeListPtr 0200
            mov D$UserStubData.uDataSize 1
        End_If
    .End_If

    call StripDoneStatementsPointers D$StatementsTable

EndP


TranslateText:
    lodsb                        ; strip first text sign

    On B$DefSize = uMem, jmp TranslateUnicode

L0: lodsb | cmp al TextSign | je L9>
      stosb | jmp L0<
L9: lodsb                        ; strip lasting one
    If al = CloseBracket
        dec esi
    Else_If al > Separators
        Error D$MissingSeparatorPtr
    End_If
    mov edx 0
ret


TranslateUnicode:
L0: lodsb | cmp al TextSign | je L9>
        stosb | mov al 0 | stosb | jmp L0<
L9: lodsb                        ; strip lasting one
    mov edx 0
ret


; translations from text expressions to true numbers. Text is previously pointed by esi
; results stored in (ebx >) EDX:EAX

TranslateBinary:
    lodsw                                               ; clear first '00'
NackedBinary:
    mov ebx 0, edx 0, ecx 0
L0: lodsb | cmp al Closebracket | jbe L9>
    sub al '0' | shld edx ebx 1 | shl ebx 1 | or bl al
    cmp edx ecx | jb L8>
        mov ecx edx
            cmp al 2 | jb L0<
L8:             mov ecx D$BinTypePtr | jmp BadNumberFormat
L9: mov eax ebx
ret


TranslateHexa:
    lodsb                                               ; clear first '0'
NackedHexa:
    mov ebx 0,  edx 0, ecx 0
L0: lodsb | cmp al LowSigns | jbe L9>
        sub al '0' | cmp al 9 | jbe L2>
            sub al 7
L2: shld edx ebx 4 | shl ebx 4 | or bl al
    cmp edx ecx | jb L8>
        mov ecx edx
            cmp al 0F | jbe L0<
L8: mov ecx D$HexTypePtr | jmp BadNumberFormat
L9: mov eax ebx
ret


Proc TranslateDecimal:

    call atoi64, esi
    inc esi

EndP

TranslateAny:
    If W$esi = '00'
        call TranslateBinary
    Else_If B$esi = '0'
        call TranslateHexa
    Else
        call TranslateDecimal
    End_If
ret

;;
 In error cases, we come here with the error Message in ecx. This is done this way, in
 order to give zero time penality to Clean written Sources. Here, we check for
 alternate expressions of Numbers ( ...B, ... xB, ...D, ...xD, ...H, ...xH, and crazy
 leading zeros in excess).
 
 Note that the whole thingy may be run twice (No care of time cost for alien syntaxes,
 but full care of time for clean written Source -zero added cost for them-).
 
 esi is after the bad Char.
;;

BadNumberFormat:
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
            On ecx = HexType, Error ecx
            On ecx = DecimalType, Error ecx ; A decimal number cannot be as 10200h
            ;On ecx = BinType, Error ecx
        .Else_If al = 'D'
            On ecx = DecimalType, Error ecx
        .Else_If al = 'B'
            On ecx = BinType, Error ecx
        .Else
            Error ecx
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

  ; Cases of, for example, "[<0200h" DataAlignment:
    On B$esi = '<', inc esi

    If al = 'H'
        jmp NackedHexa
    Else_If al = 'D'
        call TranslateDecimal
        ret
    Else  ; al = 'B'
        jmp NackedBinary
    End_If

____________________________________________________________________________________________

AsciiToQword:
    ; guga. Added this 19/07/2018. Ex: [Data041CC30: F$ 0, 0, 0, -1.0 -1.0, -1.0, 1.0, 09875] <--- 09875 bad fpu in hexadecimal format
    .If W$esi = '00'
        error  {"Invalid Floating Point Value. You cannot use a Binary for FPU.", 0}, D$BadRealPtr
    .Else_If W$esi = '0_'
        error  {"Invalid Floating Point Value. You cannot use a Hexadecimal for FPU.", 0}, D$BadRealPtr
    .Else_If B$esi = '0'
         ; It 1st byte is 0 and next is not "-" or '+', it is not a FPU. Ex: 0-1, 0+1 etc (Valid FPU)
        If_Or B$esi+1 = '.', B$esi+1 = subSign, B$esi+1 = addSign ; Ok. It maybe a floating point
        Else_If B$esi+1 > LowSigns
            error  {"Invalid Floating Point Value. You cannot use a Hexadecimal for FPU.", 0}, D$BadRealPtr
        End_If
    .End_If

L0: call Assembler_atof
    On al > CloseBracket, error D$BadRealPtr
    fadd D$edi
    fstp Q$edi

L9: cmp B$esi-1 addSign | jne L9>
        mov al addSign | dec esi | jmp L0<<
L9: cmp B$esi-1 subSign | jne L9>
        mov al subSign | dec esi | jmp L0<<

L9: add edi 8
    mov eax edi | sub eax D$DataListPtr | add D$LenOfDataSet eax
    mov D$DataListPtr edi
ret

FAsciiToQword:
    ; guga. Added this 19/07/2018. Ex: [Data041CC30: F$ 0, 0, 0, -1.0 -1.0, -1.0, 1.0, 09875] <--- 09875 bad fpu in hexadecimal format
    .If W$esi = '00'
        error  {"Invalid Floating Point Value. You cannot use a Binary for FPU.", 0}, D$BadRealPtr
    .Else_If W$esi = '0_'
        error  {"Invalid Floating Point Value. You cannot use a Hexadecimal for FPU.", 0}, D$BadRealPtr
    .Else_If B$esi = '0'
         ; It 1st byte is 0 and next is not "-" or '+', it is not a FPU. Ex: 0-1, 0+1 etc (Valid FPU)
        If_Or B$esi+1 = '.', B$esi+1 = subSign, B$esi+1 = addSign ; Ok. It maybe a floating point
        Else_If B$esi+1 > LowSigns
            error  {"Invalid Floating Point Value. You cannot use a Hexadecimal for FPU.", 0}, D$BadRealPtr
        End_If
    .End_If

L0: call Assembler_atof
    On al > CloseBracket, error D$BadRealPtr
    fadd D$edi
    fstp D$edi

L9: cmp B$esi-1 addSign | jne L9>
        mov al addSign | dec esi | jmp L0<<
L9: cmp B$esi-1 subSign | jne L9>
        mov al subSign | dec esi | jmp L0<<

L9: add edi 4
    mov eax edi | sub eax D$DataListPtr | add D$LenOfDataSet eax
    mov D$DataListPtr edi
ret


TAsciiToQword:
    ; guga. Added this 19/07/2018. Ex: [Data041CC30: F$ 0, 0, 0, -1.0 -1.0, -1.0, 1.0, 09875] <--- 09875 bad fpu in hexadecimal format
    .If W$esi = '00'
        error  {"Invalid Floating Point Value. You cannot use a Binary for FPU.", 0}, D$BadRealPtr
    .Else_If W$esi = '0_'
        error  {"Invalid Floating Point Value. You cannot use a Hexadecimal for FPU.", 0}, D$BadRealPtr
    .Else_If B$esi = '0'
         ; It 1st byte is 0 and next is not "-" or '+', it is not a FPU. Ex: 0-1, 0+1 etc (Valid FPU)
        If_Or B$esi+1 = '.', B$esi+1 = subSign, B$esi+1 = addSign ; Ok. It maybe a floating point
        Else_If B$esi+1 > LowSigns
            error  {"Invalid Floating Point Value. You cannot use a Hexadecimal for FPU.", 0}, D$BadRealPtr
        End_If
    .End_If

L0: call Assembler_atof
    On al > CloseBracket, error D$BadRealPtr
    fadd D$edi
    fstp T$edi

L9:   cmp B$esi-1 addSign | jne L9>
        mov al addSign | dec esi | jmp L0<<
L9:   cmp B$esi-1 subSign | jne L9>
        mov al subSign | dec esi | jmp L0<<

L9: add edi 10
    mov eax edi | sub eax D$DataListPtr | add D$LenOfDataSet eax
    mov D$DataListPtr edi
ret


ParseFpWords:
    push esi

        mov ax 07FFF

        If B$esi = addSign
            inc esi
        Else_If B$esi = subSign
            inc esi | mov ax 0FFFF
        End_If

L1:     ...If B$esi = 'N'
            ..If B$esi+1 = 'A'
                .If B$esi+2 = 'N'
                    If B$esi+3 < LowSigns
                        mov D$edi 0, D$edi+4 0, W$edi+8 07FFF
                        or W$edi+8 ax | add esi 4 | pop eax | jmp L9>
                    End_If
                .End_If
            ..End_If

        ...Else_If B$esi = 'I'
            ..If B$esi+1 = 'N'
                .If B$esi+2 = 'F'
                    If B$esi+3 < LowSigns
                        mov D$edi 0FFFFFFFF, D$edi+4 0FFFFFFFF, W$edi+8 07FFF
                        or W$edi+8 ax | add esi 4 | pop eax | jmp L9>
                    End_If
                .End_If
            ..End_If

        ...Else_If D$esi = 'QNAN'
          ; QNaN  : S=0  E=7FFF  I=1  F=4000_0000_0000_0000..7FFF_FFFF_FFFF_FFFF
            mov D$edi 0FFFFFFFF, D$edi+4 0FFFFFFFF, W$edi+8 07FFF
            or W$edi+8 ax | add esi 4 | pop eax | jmp L9>

        ...End_If

    pop esi | ret

L9: add edi 10
    mov eax edi | sub eax D$DataListPtr | add D$LenOfDataSet eax
    mov D$DataListPtr edi
ret


[DataSign: 0]

StoreDataRef:
    On B$DefSize <> 'D' error D$DsizeForLabPtr
    push edi
        mov edi D$DataRefPtr
        ..If B$Dynamic = &TRUE
            mov eax D$DataRef | add eax D$DataRefSize
            If edi > eax;D$DataRefLimit
                call ExtendTableMemory DataRef, DataRefPtr, DataRefSize;DataRefLimit
                mov edi D$DataRefPtr
            End_If
        ..End_If

L0:     lodsb | cmp al LowSigns | jb L1>
        stosb | jmp L0<
L1:     mov al EOI | stosb
        mov eax D$DataListPtr | stosd
        mov eax D$bracketCounter | stosd
        mov al B$DataSign | stosb
        mov al EOI | stosb
      mov D$DataRefPtr edi
    pop edi
ret


;;
    I forgot to comment '<<<<' why do we need to add a dWord after the value of LEN.
    Without this additional 0, the following data is overwritten (0).
    Like that, everything works but I don't know why anymore!!!!!!!!!!..........
;;

[HeadLenPtr: 0    HeadLenFlag: 0    HeadLenSize: dMem]

StoreOneData:

    mov B$DataSign &FALSE
    push edi

    If B$esi+1 = MemMarker
        ;cmp B$esi+1 MemMarker | jne L0>
        lodsb | mov B$DefSize al | lodsb
    End_If
;L0:
    mov edi D$DataListPtr | mov D$edi 0 | mov al B$esi
    If al <= Separators
 ;   cmp al Separators | ja L0>
        inc esi | mov al B$esi
    End_If
;L0:
    cmp al 'L' | jne L0>>
            cmp B$esi+1 'E' | jne L0>>
            cmp B$esi+2 'N' | jne L0>>
            cmp B$esi+3 LowSigns | ja L0>>

              ; Direct storage for LEN keyword:
                mov eax D$LenOfDataSet
                .If eax = 0
                    mov B$HeadLenFlag &TRUE, D$HeadLenPtr edi

                  ; Store dummy zero. Will be overwritten, after, at the top of 'StoreDatas'
                  ; HeadLen may be W$ for some Win32 Structures. Byte should be no use:
                    If B$DefSize = dMem
                        stosd | mov D$HeadLenSize dMem, D$LenOfDataSet 4
                    Else_If B$DefSize = wMem
                        stosw | mov D$HeadLenSize wMem, D$LenOfDataSet 2
                    Else_If B$DefSize = bMem
                        stosb | mov D$HeadLenSize bMem, D$LenOfDataSet 1
                    Else
                        error D$LenSizePtr
                    End_If

                .Else_If B$HeadLenFlag = &TRUE
                    error D$MixedLenPtr

                .Else
                  ; Normal Len (after Data) is always a dWord, whatever 'DefSize':
                    stosd | mov D$LenOfDataSet 0

                .End_If

                mov D$DataListPtr edi | add esi 4
    pop edi
    ret

L0:     cmp B$DefSize 'R' | jne L0>
        call AsciiToQword
    pop edi
    ret

L0:     cmp B$DefSize 'H' | jne L0>
        error D$NewHmemPtr
      ; call AsciiToQword
    pop edi
    ret

L0:     cmp B$DefSize 'F' | jne L0>
        call FAsciiToQword
    pop edi
    ret

L0:     cmp B$DefSize 'T' | jne L0>
      ;  push esi
      ;      call ParseFpWords
      ;  pop eax
      ;  On esi = eax,
        call TAsciiToQword
    pop edi
    ret

L0:
        mov B$DataSign &FALSE
        cmp al SubSign | jne L1>
        mov B$DataSign &TRUE | lodsb | mov al B$esi | jmp L1> ; ????
L1:     cmp al addsign | jne L2>
        lodsb | mov al B$esi
L2:     cmp al TextSign | jne L2>
        call TranslateText | jmp E9>>   ; (direct storage of text in Translation routine)
L2:     cmp al '0' | ja L4>
        cmp B$esi+1 '0' | jne L2>
            call TranslateBinary | jmp L5>
L2:     call TranslateHexa | jmp L5>
L4:     cmp al '9' | jbe L4>
            call StoreDataRef | jmp L9>>
L4:     call TranslateDecimal

L5:     cmp edx 0 | je L5>
        On B$DefSize <> 'Q', error D$OverFlowPtr
            jmp Q7>>

L5:     cmp B$DefSize 'D' | je L7>
        cmp B$DefSize 'B' | je L6>
        cmp B$DefSize 'W' | je U0>
        cmp B$DefSize 'U' | je U0>
        cmp B$DefSize 'Q' | je Q7>                              ; keep (Q$ with edx = 0)
            error D$UnknownSizePtr

U0:     cmp eax 0FFFF | ja L8>>                                 ; if here, DefSize = 'W'
        On B$DataSign = &TRUE, neg ax | add W$edi ax | jnc L9>  ; include 0 unicode endMark
            jmp L8>>
L6:     cmp eax 0FF | ja L8>>                                   ; 'B'
        On B$DataSign = &TRUE, neg al | add B$edi al | jnc L9>
            jmp L8>>
L7:     On B$DataSign = &TRUE, neg eax | add D$edi eax | jnc L9>; 'D'
        jmp L8>>
Q7:     If B$DataSign = &TRUE
            neg eax | neg ebx
        End_If

        add D$edi eax | jnc Q8>
        add edx 1 | On edx = 0, error D$OverFlowPtr
Q8:     add edi 4 | add D$edi edx | jnc Q9>
            jmp L8>>
Q9:     sub edi 4

L9:     cmp B$esi-1 addSign | jne L9>
            mov al addSign | dec esi | jmp L0<<
L9:     cmp B$esi-1 subSign | jne L9>
            mov al subSign | dec esi | jmp L0<<

L9:

        If B$DefSize = 'D'
            add edi 4
        Else_If B$DefSize = 'B'
            inc edi
        Else_If B$DefSize = 'Q'
            add edi 8
        Else
            add edi 2   ; good for 'W' and 'U'
        End_If
;;
        cmp B$DefSize 'D' | jne L9>
            add edi 4 | jmp E9>
L9:     cmp B$DefSize 'B' | jne L9>
            inc edi   | jmp E9>
L9:     cmp B$DefSize 'Q' | jne L9>
            add edi 8 | jmp E9>
L9:     add edi 2                         ; good for 'W' and 'U'
;;

E9:     mov eax edi | sub eax D$DataListPtr | add D$LenOfDataSet eax
        mov D$DataListPtr edi
    pop edi
ret

L8: error D$OverFlowPtr

 _________________________________________________________________________________________
;;
 storage of labels and datas founded in data declarations square brackets:
 datas are stored in 'DataList'. Labels are stored in the same 'LabelList' as
 code labels, but with adress high bit set.
 indentifications of either label or data is made through Space or Colon ending signs.
 the only one difficulty is that a declaration might end with a label (in case
 user programmer wish to know some data lenght without using 'len', for exemple)
;;
 _________________________________________________________________________________________

AlignDataSet:
    ..If B$esi = '<'
        lodsb                       ; strip '<'
        On B$esi = Space, lodsb
        If W$esi = '00'
            call TranslateBinary | cmp eax 0 | je L9>>
            dec eax | add D$DataListPtr eax
            inc eax | neg eax | and D$DataListPtr eax

        Else_If B$esi = '0'
            call TranslateHexa | cmp eax 0 | je L9>>
            dec eax | add D$DataListPtr eax
            inc eax | neg eax | and D$DataListPtr eax

        Else_If B$esi < '1'
            ; Don't Align

        Else_If B$esi > '9'
            ; Don't Align

        Else
            call TranslateDecimal
            dec eax | add D$DataListPtr eax
            inc eax | neg eax | and D$DataListPtr eax

        End_If
    ..Else
        push esi
            While B$esi > LowSigns | inc esi | End_While | inc esi
            mov eax 4
            .If B$esi+1 = memMarker
                If B$esi = 'B'
                    mov eax 1
                Else_If B$esi = 'D'
                    mov eax 4
                Else_If B$esi = 'W'
                    mov eax 2
                Else_If B$esi = 'U'
                    mov eax 2
                Else_If B$esi = 'F'
                    mov eax 4
                Else_If B$esi = 'R'
                    mov eax 8
                Else_If B$esi = 'Q'
                    mov eax 8
                Else_If B$esi = 'T'
                    mov eax 16
                End_If
            .End_If
        pop esi
        Align_On_Variable eax D$DataListPtr
    ..End_If
L9: ret


[DataLabelsCounter: ?    CodeLabelsCounter: ?] [DataLoopWinEquate: ? #20]
[LOOPDATAMAX 01_000]

[ColonWanted: ?]

;;
    This thing must be modularized
    see FromDataToStructure
;;

StoreDatas:
    mov esi D$CodeSourceB
    mov B$ErrorLevel 0,  D$bracketCounter 0, D$DataLabelsCounter 0
    mov D$HeadLenPtr 0, D$HeadLenFlag 0, D$HeadLenSize dMem

    move D$StatementsPtr D$StatementsTable | sub D$StatementsPtr 4

L0: .If B$HeadLenFlag = &TRUE
        mov ebx D$HeadLenPtr, eax D$LenOfDataSet, B$HeadLenFlag &FALSE

        If B$HeadLenSize = dMem
            mov D$ebx eax
        Else_If B$HeadLenSize = wMem
            On eax > 0FFFF, error D$OverWordPtr
            mov W$ebx ax
        Else
            On eax > 0FF, error D$OverBytePtr
            mov B$ebx al
        End_If
    .End_If

L1: lodsb
    If al = TextSign
        While B$esi <> TextSign
            lodsb
        End_While
        lodsb | jmp L1<

    Else_If al = OpenVirtual
        inc D$bracketCounter | add D$StatementsPtr 4
        While al <> CloseVirtual
             lodsb
        End_While
        jmp L1<

    Else_If al = Openbracket
        inc D$bracketCounter | add D$StatementsPtr 4 | jmp L1>

    Else_If al = EOI
        ret

    Else
        jmp L1<

    End_If

L1: mov D$LenOfDataSet 0
    mov B$DefSize 'D'   ; default size: dWord

    call AlignDataSet

L2:
    push esi
L3:
        lodsb                                   ; we search ending char (first for 'text')
        cmp al LowSigns | ja L3<
          cmp al TextSign     | je L5>          ; Text (first sign, no need of last one)
          cmp al Space        | je L5>          ; data
          cmp al Closebracket | je L5>          ; lasting data
          cmp al meEOI        | je L5>          ; no error if no comma...
          cmp al ColonSign    | je L6>          ; label (last sign)
          cmp al NumSign      | je L7>>
          cmp al addsign      | je L5>
          cmp al subSign      | je L5>

          cmp al memMarker    | je L3<
            error D$BadSeparatorPtr

L5: pop esi

    call StoreOneData | jmp L9>>                ; if data

; Case "__:__"
L6:     mov B$ColonWanted &FALSE
        On B$esi = meEOI, inc esi               ; no '|' betweem ':' and data
        mov D$AfterLastDataLabel esi
    pop esi

    call FillLabelList esi, D$DataListPtr, DataLabelFlag, LocalLabel ; if label
    On D$LocalLabel = &TRUE, error D$NoDataLocalLabelPtr
    inc D$DataLabelsCounter
    mov esi D$AfterLastDataLabel | jmp L9>>     ; Called Subs don't change ESI

; Case "__#__"
L7: On B$esi-2 > PartEnds, error D$WhatIsThisPtr
    On B$ColonWanted = &TRUE, error D$NestedLoopPtr
    pop eax

    cmp B$esi-2 memMarker | je E1>
    cmp B$esi-2 ColonSign | jne E2>

E1:     error D$BadLoopPtr
E2:
    On B$esi < '0', error D$BadLoopNumberPtr
    On B$esi > '9',  error D$BadLoopNumberPtr
    cmp D$DataLoopValue 0 | ja L7>
      If B$esi = '0'
        call TranslateHexa
      Else
        call TranslateDecimal
      End_If
      On edx > 0, error D$DataLoopNumberPtr
      On eax > LOOPDATAMAX, error D$DataLoopNumberPtr
      On eax < 2, error D$SmallDataLoopPtr
      mov D$DataLoopValue eax

L7: dec D$DataLoopValue | cmp D$DataLoopValue 0 | ja L8>      ; full set when edx ...
L7: lodsb
      cmp al LowSigns | ja L7<
        mov B$ColonWanted &TRUE | jmp L9>

L8: mov esi D$AfterLastDataLabel | jmp L2<<

L9: If B$esi-1 = Closebracket
       mov eax D$StatementsPtr, D$eax DoneFlag
       jmp L0<<                    ; lasting data
    End_If
    On B$esi  <> Closebracket,  jmp L2<<                      ; lasting label

    mov eax D$StatementsPtr, D$eax DoneFlag
    inc esi | jmp L0<<

_____________________________________________________________________________________

;;
    This thing must be modularized
    see FromDataToStructure
;;

StoreOneVirtualData:
    cmp B$esi+1 MemMarker | jne L0>
        lodsb | mov B$DefSize al | lodsb

L0: lodsb
        cmp al Separators | ja L0>
            lodsb

L0: cmp al '?' | je L0>
        error D$VirtualDataPtr

L0: .If B$DefSize = 'D'
        mov eax 4
    .Else_If B$DefSize = 'B'
        mov eax 1
    .Else_If B$DefSize = 'W'
        mov eax 2
    .Else_If B$DefSize = 'U'
        mov eax 2
    .Else_If B$DefSize = 'Q'
        mov eax 8
    .Else_If B$DefSize = 'R'
        mov eax 4
    .Else_If B$DefSize = 'H'
        mov eax 8
    .Else_If B$DefSize = 'F'
        mov eax 4
    .Else_If B$DefSize = 'T'
        mov eax 10
    .Else_If B$DefSize = 'X'
        mov eax 16
    .Else
        error D$UnknownSizePtr
    .End_If

    add D$UserStubData.uVirtualDataSize eax | add D$DataListPtr eax

    On B$esi < Separators, inc esi
ret

;;
 Beware, here, we both read from and copy to 'CodeSourceB'. We strip off at once Brackets
 and Virtual Brackets Declarations. We didn't strip Data Brackets previouly to allow
 error checking of user source Brackets.
;;
;[uVirtualDataSize: ?]

[LOOPVDATAMAX 010_0000]

;;
    This thing must be modularized
    see FromDataToStructure
;;

StoreVirtualData:
    mov esi D$CodeSourceB,  edi D$CodeSourceB
    mov B$ErrorLevel 0,  D$bracketCounter 0, D$UserStubData.uVirtualDataSize 0

    move D$StatementsPtr D$StatementsTable | sub D$StatementsPtr 4

; Next 'if' could be reused (???) if we want to speed up "Looping" '?' Data.
; (All of this could be much faster...):
;
L0: ;If B$HeadLenFlag = &TRUE
;      mov ebx D$HeadLenPtr, eax D$LenOfDataSet, D$ebx eax, B$HeadLenFlag &FALSE
;    End_If

L1: lodsb
      If al = OpenBracket
          While al <> CloseBracket
              lodsb
              cmp al TextSign | jne T9>
          T0: lodsb | cmp al TextSign | jne T0<
          T9:
          End_While
          inc D$bracketCounter | add D$StatementsPtr 4
          jmp L1<
      End_If
      cmp al OpenVirtual | je L1>               ; search for data declaration
      stosb | cmp al EOI | jne L1<
           On B$esi = OpenVirtual, jmp S0>
           On B$esi = Openbracket, jmp S0>
           add D$StatementsPtr 4
S0:  On B$edi-2 = EOI,  dec edi         ; prevents unwished '||', wich occurs for exemple
                                            ; in: ...|[val: 25]|...  after data strip
        cmp B$esi EOI | jne L0<             ; end of source
          stosb
            mov eax edi | sub eax D$CodeSourceB | mov D$StripLen eax
            mov al EOI, ecx 10 | rep stosb      ; ajout recent pour tester un plantage
          ret

L1: inc D$bracketCounter | add D$StatementsPtr 4

    mov B$DefSize 'D'   ; default size: dWord

  ; Re-Write that shit: Need an 'AlignVirtualDataSet' version, instead.
    push D$DataListPtr
        call AlignDataSet
    pop eax
    If D$DataListPtr > eax
        mov ebx D$DataListPtr | sub ebx eax | add D$UserStubData.uVirtualDataSize ebx
    End_If

L2: push esi
L3:   lodsb                                     ; we search ending char (first for 'text')
        cmp al LowSigns | ja L3<
          cmp al TextSign     | je L4>          ; Text (first sign, no need of last one)
          cmp al Space        | je L5>          ; data
          cmp al CloseVirtual | je L5>          ; lasting data
          cmp al meEOI        | je L5>          ; no error if no comma...
          cmp al ColonSign    | je L6>          ; label (last sign)
          cmp al NumSign      | je L7>>
          cmp al addsign      | je L4>
          cmp al subSign      | je L4>
        jmp L3<

L4: error D$VirtualDataPtr

L5: pop esi | call StoreOneVirtualData | jmp L9>>   ; if data

L6:   mov B$ColonWanted &FALSE
      move D$DataListPtrAtLastColon D$DataListPtr
      On B$esi = meEOI, inc esi                 ; no '|' betweem ':' and data
      mov D$AfterLastDataLabel esi
    pop esi
    call FillLabelList esi, D$DataListPtr, DataLabelFlag, LocalLabel ; if label
    On D$LocalLabel = &TRUE, error D$NoDataLocalLabelPtr
    inc D$DataLabelsCounter
    mov esi D$AfterLastDataLabel | jmp L9>>     ; Called Subs don't change ESI

L7: On B$esi-2 > PartEnds, error D$WhatIsThisPtr
    On B$ColonWanted = &TRUE, error D$NestedLoopPtr
    pop eax
    cmp B$esi-2 memMarker | je E1>
    cmp B$esi-2 ColonSign | jne E2>
E1:     error D$BadLoopPtr

E2: On B$esi < '0', error D$BadLoopNumberPtr
    On B$esi > '9',  error D$BadLoopNumberPtr

    cmp D$DataLoopValue 0 | ja L7>
        If B$esi = '0'
            call TranslateHexa
        Else
            call TranslateDecimal
        End_If
        On edx > 0, error D$VDataLoopNumberPtr
        If D$CfgData.NoVirtualLimit = &FALSE
            On eax > LOOPVDATAMAX, error D$VDataLoopNumberPtr
        End_If
        On eax < 2, error D$SmallDataLoopPtr
        mov D$DataLoopValue eax

L7: dec D$DataLoopValue | cmp D$DataLoopValue 0 | ja L8>        ; full set when edx ...
L7: lodsb
      cmp al LowSigns | ja L7<
        mov B$ColonWanted &TRUE | jmp L9>

L8:     If D$DataLoopValue > 1
            mov eax D$DataListPtr | sub eax D$DataListPtrAtLastColon
            mov ecx D$DataLoopValue | dec ecx | mul ecx
            add D$DataListPtr eax | add D$UserStubData.uVirtualDataSize eax
            mov D$DataLoopValue 1
        End_If

        mov esi D$AfterLastDataLabel | jmp L2<<

L9: If B$esi-1 = CloseVirtual
        mov eax D$StatementsPtr, D$eax DoneFlag | jmp L0<<      ; lasting data
    End_If
    On B$esi <> CloseVirtual,  jmp L2<<                         ; lasting label
        inc esi | mov eax D$StatementsPtr, D$eax DoneFlag | jmp L0<<


;;
;[uVirtualDataSize: ?]
[CfgData.NoVirtualLimit: &FALSE]
[LOOPVDATAMAX 010_0000]

StoreVirtualData:
    mov esi D$CodeSourceB, edi D$CodeSourceB
    xor eax, eax
    mov B$ErrorLevel al, D$bracketCounter eax, D$UserStubData.uVirtualDataSize eax
    move D$StatementsPtr D$StatementsTable | sub D$StatementsPtr 4

L0: lodsb
    cmp al OpenBracket | jne L1>
        inc D$bracketCounter | add D$StatementsPtr 4
        call SkipBracketedSection
        jmp L0<
L1: cmp al OpenVirtual | je L2>
    stosb | cmp al EOI | jne L0<
    cmp B$esi OpenVirtual | je S0>
    cmp B$esi OpenBracket | je S0>
    add D$StatementsPtr 4
S0: cmp B$edi-2 EOI | jne L0<
    dec edi  ; Strip trailing EOI if followed by virtual/bracket

    cmp B$esi EOI | jne L0<
    stosb
    call FinalizeBuffer
    ret

L2: ; Virtual data detected
    inc D$bracketCounter | add D$StatementsPtr 4
    push esi
    call AlignVirtualDataSet
    pop esi
    jmp L0<

; Subroutine to skip bracketed sections (e.g., [text])
SkipBracketedSection:
    lodsb
    cmp al CloseBracket | je L9>
    cmp al TextSign | jne SkipBracketedSection
T0: lodsb | cmp al TextSign | jne T0<
    jmp SkipBracketedSection
L9: ret

; Subroutine to align and process virtual data
AlignVirtualDataSet:
    push ebp | mov ebp esp
    xor ebx, ebx  ; Data size accumulator
L3: lodsb
    cmp al LowSigns | ja L3<
    cmp al TextSign | je L4>      ; Text data
    cmp al Space | je L5>         ; Data separator
    cmp al CloseVirtual | je L5>  ; End of virtual data
    cmp al meEOI | je L5>         ; End of input
    cmp al ColonSign | je L6>     ; Label
    cmp al NumSign | je L7>       ; Loop number
    cmp al addSign | je L4>
    cmp al subSign | je L4>
    jmp L3<

L4: error D$VirtualDataPtr  ; Invalid char in virtual data

L5: call StoreOneVirtualData
    add D$UserStubData.uVirtualDataSize ebx
    jmp L9>

L6: ; Label handling
    mov B$ColonWanted &FALSE
    move D$DataListPtrAtLastColon D$DataListPtr
    cmp B$esi meEOI | jne L6a>
    inc esi
L6a:mov D$AfterLastDataLabel esi
    call FillLabelList esi, D$DataListPtr, DataLabelFlag, LocalLabel
    cmp D$LocalLabel &TRUE | je E6>
    inc D$DataLabelsCounter
    mov esi D$AfterLastDataLabel
    jmp L9>
E6: error D$NoDataLocalLabelPtr

L7: ; Loop handling
    call ValidateLoopNumber
    mov D$DataLoopValue eax
    dec D$DataLoopValue | jnz L8>
    mov B$ColonWanted &TRUE
    jmp L9>

L8: ; Expand loop
    mov eax D$DataListPtr | sub eax D$DataListPtrAtLastColon
    mov ecx D$DataLoopValue | dec ecx
    mul ecx
    add D$DataListPtr eax
    add D$UserStubData.uVirtualDataSize eax
    mov D$DataLoopValue 1
    mov esi D$AfterLastDataLabel
    jmp L3<<

L9: cmp B$esi-1 CloseVirtual | jne L3<<
    mov eax D$StatementsPtr | mov D$eax DoneFlag
    leave | ret

; Finalize buffer with EOI padding
FinalizeBuffer:
    mov eax edi | sub eax D$CodeSourceB
    mov D$StripLen eax
    mov al EOI | mov ecx 10
    rep stosb
    ret

; Validate loop number (simplified)
ValidateLoopNumber:
    cmp B$esi-2 PartEnds | ja E7>
    cmp B$esi-2 ColonSign | je E7>
    cmp B$esi '0' | jb E8>
    cmp B$esi '9' | ja E8>
    cmp B$esi '0' | je TranslateHexa
    call TranslateDecimal
    cmp edx 0 | jne E9>
    cmp D$CfgData.NoVirtualLimit &FALSE | jne L7a>
    cmp eax LOOPVDATAMAX | ja E9>
L7a:cmp eax 2 | jb E10>
    ret
E7: error D$BadLoopPtr
E8: error D$BadLoopNumberPtr
E9: error D$VDataLoopNumberPtr
E10:error D$SmallDataLoopPtr
;;
_________________________________________________________________________________________
_________________________________________________________________________________________

; Labels deal
____________________________________________________________________________________________

;;
    FillLabelList
    This function fills the label list table with either code or data pointers

    Parameters:

    LabelStart (in): Pointer to the start of the string that represents a label
    DataPointer (In): Pinter to the table where the label belongs to (CodeListPtr or DataLabelFlag)
    DataTypeFlag (in): A flag represening the Type of data to be filled. It can be: CodeLabelFlag or DataLabelFlag
                       CodeLabelFlag = means that the label belongs to code table
                       DataLabelFlag = means that the label belongs to data table
    LocalLabelFlag (Out): A pointer to a variable that hold information if the Label is Local or not. The output value can be &TRUE or &FALSE.
                          Also, this member can be &NULL if we don´t need to use the variable.

    Remembering that the Data from LabelList Structure is formed as a array of 1 Dword representing teh size of the
    Structure and a Byte used as a separator, immediatelly followed by a String representing the label (with EOI termination)
    and an array of LabelContent structures as below:

    [LabelList:
     LabelList.Len: D$ 0 ; Size of label list as found in FixTableSizes
     LabelList.Separator: B$ 0] ; Token separator. EOI found on label list

    ; label Content
    Content.Name: B$ "guga", EOI ; String name ending with a EOI instead of zero
    [LabelContent.offset: D$ 0 ; offset of the label
     LabelContent.FlagType: B$ 0 ; CodeLabelFlag, DataLabelFlag, DoneFlag
     LabelContent.LabelEnding: B$ EOI ; Ending value marker for our array

    See also: FixTableSizes InitLabelListScanDwordPointer InitIndex1

;;

[LocalLabel: D$ ?]

Proc FillLabelList:
    Arguments @LabelStart, @DataPointer, @DataTypeFlag, @LocalLabelFlag
    Local @IsLocalLabel
    Uses edi, esi, ebx, eax

    mov esi D@LabelStart | and B$esi 00_0111_1111
    mov edi D$LabelListPtr

    On B$esi = ColonSign, error D$OrphanColonPtr

    ; esi set by caller
    mov D@IsLocalLabel &FALSE
    mov ebx 0
    While B$esi <> ColonSign
        If_Or B$esi < '.', B$esi > 'Z'
            error D$BadLabelPtr
        Else
            inc ebx ; ebx < lenght of label name
            movsb   ; write to LabelList
        End_If
    End_While
    inc esi ; bypass colonsign

    mov B$edi EOI | inc edi
    ;mov B$LocalLabel &FALSE
    mov ah B$esi-3, al B$esi-2
    If_And ebx = 2, ah >= 'A' ah <= 'Z', al >= '0', al <= '9' ; is it a possible local label?
        mov D@IsLocalLabel &TRUE    ; if yes, multiple decs. allowed
    End_If

    mov eax D@DataPointer
    mov D$edi+LabelContent.OffsetDis eax   ; either data or code List Pointer. label offset (code or data)
    mov eax D@DataTypeFlag
    mov B$edi+LabelContent.FlagTypeDis al  ; code or data flag byte
    mov B$edi+LabelContent.LabelEndingDis EOI
    add edi Size_of_LabelContent

    On D@IsLocalLabel = &FALSE, call SetQwordCheckSum D$LabelListPtr, CheckSumsRecords, PointerToCheckSumsLinkedRecords    ; send error message if not new

    mov D$LabelListPtr edi

    mov eax D$LabelList | add eax D$LabelListSize
    If edi > eax;D$LabelListLimit
        call ExtendTableMemory LabelList, LabelListPtr, LabelListSize;LabelListLimit
    End_If

    mov edi D@LocalLabelFlag
    If edi <> &NULL
        mov eax D@IsLocalLabel | mov D$edi eax
    End_If

EndP

____________________________________________________________________________________________
____________________________________________________________________________________________

OpError: Error D$NotAnOpcodePtr
OperandsError: Error D$OperandsTypesPtr
OperandSizeError: Error D$OperandSizePtr
NoFpAssumeError: Error D$FPregNotAssumedPtr

[BadMnemonic | jmp OpError]
[BadOperand | jmp OperandsError]
[BadOperandSize | jmp OperandSizeError]
[NoFpAssume | jmp NoFpAssumeError]

[op1 ah,  op2 al,  op3 bh,  op4 bl,  op5 ch,  op6 cl,  op7 dh,  op8 dl]

[LineStart: D$ 0
 Operands: B$ 0]

[ParametersData: 0
 ParametersNumber: 0
 LongRelative: 0
 dis32: 0
 imm64: imm32: 0 0
 ABSimm32: 0
 SignedImm8: 0

 Relative: 0    ; set with >flag when coding calls or jumps

 LocalSize: B$ 0
 Ereg: 0
 SIB: 0
 EregInside: 0
 immInside: 0
 DisInside: 0
 SibInside: 0
 DummyDis: 0 ; true or false, for SIB without dis and without base

 LabelInside: B$ 0
 ExpressedLabels: 0
 TrueSize: 0
 FirstParaMem: 0
 SecondParaMem: 0
 FirstReg: 0
 SecondReg: 0
 ThirdReg: 0
 FirstGender: 0
 SecondGender: 0
 ThirdGender: 0
 FirstRegGender: 0
 SecondRegGender: 0
 ThirdRegGender: 0

 RMbits: B$ 0
 wBit: 0    ; for size encoding 1 or 0
 wBitDisagree: 0
 sBit: 0    ; 010B or 0
 sBitPossible: 0
 sBitWritten: 0
 OneOperandwBit: 0      ; for temporary storage inside One parameter analyze
 FirstOperandwBit: 0    ; These two
 SecondOperandwBit: 0   ; for test of fitting sizes
 ThirdOperandwBit: 0
 ModBits: 0
 SIBreg1: 0
 SIBreg2: 0
 ScaledIndex: 0
 Base: 0
 ScaleFound: 0
 Reg1isIndex: 0
 Reg2isIndex: 0
 TwoRegsFound: 0
 PossibleRmEreg: 0
 ExpressedSign: 0

 PossibleImmLabel: B$ 0
 PossibleFirstImmLabel: 0

 ParametersDataLen: len]

[relativeFlag  00__10000000_00000000_00000000_00000000]

 _________________________________________________________________________________________
 _________________________________________________________________________________________

; expression deal: ModR/M, SIB and immediate in expressions

[IfEregFound | cmp B$Ereg NotFound | jne #1]

[IfEregNotFound | cmp B$Ereg NotFound | je #1]

[IfNotPartEnd | cmp #1 PartEnds | ja #2]

[IfSeparator | cmp #1 Separators | jb #2]

IsitaReg::
     ;call Store8cars | On op3 nb Separators,  jmp L5>>      ; a 2 letters reg name? error here What is jnnb ? = jb
     call Store8chars | On op3 >= Separators,  jmp L5>>      ; a 2 letters reg name? error here What is jnnb ? changed in 23/08/2024

L0: ifnot op2 'X', L2>
        ifnot op1 'A', L1>
            mov al regAx | jmp L3>
L1:     ifnot op1 'B', L1>
            mov al regBx | jmp L3>
L1:     ifnot op1 'C', L1>
            mov al regCx | jmp L3>
L1:     On op1 <> 'D',  jmp L9>>
            mov al regDx

L3:     mov W$esi 0 | add esi 3 | mov ah reg | mov B$OneOperandwBit WordSize | ret

L2: ifnot op2 'H', L2>
        ifnot op1 'A', L1>
                mov al regAh | jmp L3>
L1:     ifnot op1 'B', L1>
            mov al regBh | jmp L3>
L1:     ifnot op1 'C', L1>
            mov al regCh | jmp L3>
L1:     On ah <> 'D',  jmp L9>>
            mov al regDh | jmp L3>

L2: ifnot op2 'L', L2>
        ifnot op1 'A', L1>
            mov al regAl | jmp L3>
L1:     ifnot op1 'B', L1>
            mov al regBl | jmp L3>
L1:     ifnot op1 'C', L1>
            mov al, regCl | jmp L3>
L1:     On op1 <> 'D',  jmp L9>>
            mov al, regDl

L3:     mov W$esi 0 | add esi 3 | mov ah reg | mov B$OneOperandwBit ByteSize | ret

L2: ifnot op2 'P', L2>
        ifnot op1 'B', L1>
            mov al regBp | jmp L3>
L1:     On op1 <> 'S',  jmp L9>>
            mov al regSp | jmp L3>

L2: ifnot op2 'I', L2>
        ifnot op1 'S', L1>
            mov al regSi | jmp L3>
L1:     On op1 <> 'D',  jmp L9>>
            mov al regDi

L3:     mov W$esi 0 | add esi 3 | mov ah reg | mov B$OneOperandwBit WordSize | ret

L2: ifnot op2 'S', L5>
        ifnot op1 'E', L1>
           mov al regEs | jmp L3>
L1:     ifnot op1 'C', L1>
           mov al regCs | jmp L3>
L1:     ifnot op1 'S', L1>
           mov al regSs | jmp L3>
L1:     ifnot op1 'D', L1>
           mov al regDs | jmp L3>
L1:     ifnot op1 'F', L1>
           mov al regFs | jmp L3>
L1:     On op1 <> 'G',  jmp L9>>
           mov al regGs

L3:     mov W$esi 0 | add esi 3 | mov ah sReg | mov B$OneOperandwBit WordSize | ret

; Is it a 3 letters MMX register name?

L5: On op4 nb Separators,  jmp L9>>
       IfNot op1, 'M', L5>
         IfNot op2, 'M', L5>
           cmp op3, '0' | jb L5>
           cmp op3, '7' | jg L5>
             sub bh, '0' | mov al bh | mov ah MMreg
             and D$esi 0FF000000 | add esi 4 | mov B$OneOperandwBit DoubleSize | ret

; Is it a 3 letters STx register name?

L5: IfNot op1, 'S', L5>
        IfNot op2, 'T', L5>
           cmp op3, '0' | jb L5>
           cmp op3, '7' | jg L5>
             sub bh, '0' | mov al bh | mov ah STreg
             and D$esi 0FF000000 | add esi 4 | mov B$OneOperandwBit DoubleSize | ret

; Is it a 3 letters DRx register name?

L5: IfNot op1, 'D', L5>
        IfNot op2, 'R', L5>
           cmp op3, '0' | jb L5>
           cmp op3, '7' | jg L5>
             sub bh, '0' | mov al bh | mov ah dReg
             and D$esi 0FF000000 | add esi 4 | mov B$OneOperandwBit DoubleSize | ret

; Is it a 3 letters CRx register name? https://www.sandpile.org/x86/crx.htm  https://www.sandpile.org/

L5: IfNot op1, 'C', L5>
        IfNot op2, 'R', L5>
           cmp op3, '0' | jb L5>
           cmp op3, '4' | jg L5>
             sub bh, '0' | mov al bh | mov ah cReg
             and D$esi 0FF000000 | add esi 4 | mov B$OneOperandwBit DoubleSize | ret


;IsItAreg32:

L5: On op1 <> 'E',  jmp L9>
        ifnot op3 'X', L3>
            ifnot op2 'A', L2>
                mov al regEAX | jmp L4>
L2:         ifnot op2 'C', L2>
                mov al regECX | jmp L4>
L2:         ifnot op2 'D', L2>
                mov al regEDX | jmp L4>
L2:         On op2 <> 'B',  jmp L9>
            mov al regEBX | jmp L4>
L3:     ifnot op3 'P', L3>
            ifnot op2 'S', L2>
                mov al regESP | jmp L4>
L2:         On op2 <> 'B',  jmp L9>
                mov al regEBP | jmp L4>
L3:     On op3 <> 'I',  jmp L9>
            ifnot op2 'S', L2>
                mov al regESI | jmp L4>
L2:         On op2 <> 'D',  jmp L9>
                mov al regEDI

L4:     and D$esi 0FF000000 | add esi 4 | mov ah, Reg | mov B$OneOperandwBit DoubleSize | ret

L9: ; 4 Chars Register? > XMM.?

    ifnot op1 'X', L9>
        ifnot op2 'M', L9>
            ifnot op3 'M', L9>
                cmp op4, '0' | jb L9>
                    cmp op4, '7' | jg L9>
                        sub op4, '0' | mov al op4 | mov ah XMMreg
                        mov D$esi 0 | add esi 5
                        mov B$OneOperandwBit OctoSize | ret


L9: mov eax 0 | ret


; when called 'E' found, esi points to the next letter
; 'IsItAnEreg' doesn't change esi
; 'SearchForEreg' does.

IsItAnEreg::
    mov B$Ereg NotFound | call Store4chars | IfNotPartEnd op3, L9>>

    IfNotPartEnd B$esi-2, L9>>
        ifnot op2 'X', L2>
            ifnot op1 'A', L1>
                mov B$Ereg regEAX | ret
L1:         ifnot op1 'C', L1>
                mov B$Ereg regECX | ret
L1:         ifnot op1 'D', L1>
                mov B$Ereg regEDX | ret
L1:         ifnot op1 'B', L9>
                mov B$Ereg regEBX | ret
L2:     ifnot op2 'P', L2>
            ifnot op1 'B', L1>
                mov B$Ereg regEBP | ret
L1:         ifnot op1 'S', L9>
                mov B$Ereg regESP | ret
L2:     ifnot op2 'I', L9>
            ifnot op1 'S', L1>
                mov B$Ereg regESI | ret
L1:         ifnot op1 'D', L9>
                mov B$Ereg regEDI | ret
L9: ret


SearchForEreg:
    mov B$Ereg NotFound                     ; this double declaration is NOT useless
L0: lodsb | cmp al, 0 | je L0<
        cmp al Separators | jb L9>
            cmp al PartEnds | jb L0<
                On al = 'E',  call IsItAnEreg
                IfEregNotFound L0<

    mov B$EregInside &TRUE | mov al B$Ereg,  B$PossibleRmEReg al
    add esi 2                               ; esi >>> next char. after Ereg.
    mov B$esi-3 0,  B$esi-2 0,  B$esi-1 0   ; clear eReg
    ret

L9: dec esi                                 ; reach end of text word >>> Stay on EOI
ret                                         ; or Space for further possible calls


; SIB byte is [xx xxx xxx] >>> [sf index base]
; in  ECX*4+EDX  , ECX is the index, 4 is the scale factor, EDX is the base.
; when SearchForScale is called , an Ereg has been found. ESI points to possible '*'

SearchForScale:
    mov B$ScaleFound &FALSE | cmp B$esi MulSign | jne L9>
    IfNotPartEnd B$esi+2,  L8>
    mov al B$esi+1
    cmp al '2' | jne L1>
        mov al 00_0100_0000 | jmp L3>
L1: cmp al '4' | jne L2>
        mov al 00_1000_0000 | jmp L3>
L2: cmp al '8' | jne L8>
        mov al 00_1100_0000
L3: On B$Ereg = regESP,  error D$ESPsibPtr              ; ESP can not be an index
    add esi 2 | mov B$ScaleFound &TRUE
    mov B$esi-2 0,  B$esi-1 0                      ; clear scale
    mov bl B$Ereg | shl bl 3 | or bl al            ; store [xx xxx ...]
    mov B$ScaledIndex bl                           ; in ScaledIndex
L9: ret
L8: error D$ScaleValuePtr


; forbidden use of non extended registers in memory adressing statements:

VerifyNoOtherReg:

    push esi

    .Do
        Do
            lodsb
        Loop_Until al <> 0
        On al < Separators, jmp L9>
    .Loop_Until al >= PartEnds

    dec esi | call IsItAreg

    If eax <> 0
        On B$OneOperandwBit <> DoubleSize, error D$WishEregPtr
        On ah <> Reg, error D$WishEregPtr
    End_If

    inc esi
    ; strip remaining text ?
    While B$esi >= PartEnds
        inc esi
    End_While
    On B$esi > EOI, jmp L0>

L9:
    pop esi
ret

;;
; Old version. Failure on L2. it is a jmp to L9 and not L0.
VerifyNoOtherReg:
    push esi
L0:   lodsb
      cmp al 0 | je L0<
        cmp al Separators | jb L9>
            cmp al PartEnds | jb L0<
                dec esi | call IsItAreg | cmp eax 0 | je L1>
                On B$OneOperandwBit <> DoubleSize, error D$WishEregPtr
                On ah <> Reg, error D$WishEregPtr
L1:             inc esi
L2:             cmp B$esi PartEnds | jb L0>         ; strip remaining text ?
                    inc esi | jmp L2<
L9:
    pop esi
ret
;;

SearchForSIB:
    mov B$SibInside &FALSE, B$Reg1isIndex &FALSE, B$Reg2isIndex &FALSE, B$TwoRegsFound &FALSE
    push esi
      call SearchForEreg | IfEregFound L0>
        pop esi
          call VerifyNoOtherReg
        ret

L0: mov al B$Ereg,  B$SIBreg1 al

    call SearchForScale | mov al B$ScaleFound, B$Reg1isIndex al   ; true or FALSE
    call SearchForEreg | IfEregNotFound L1>
        On B$esi-4 <> addSign, error D$ExpressionPtr
        mov al B$Ereg,  B$SIBreg2 al | mov B$TwoRegsFound &TRUE

        call SearchForScale | mov al B$ScaleFound,  B$Reg2isIndex al
        call SearchForEreg | On B$Ereg <> NotFound,  error D$expressionPtr    ; 3 regs forbidden

        .If B$ScaleFound = &FALSE
            If B$SIBreg2 = RegEBP
              ; Exchange the two regs, for saving from having to add the zero Dis:
                mov al B$SIBreg1, bl B$SIBreg2
                mov B$SIBreg2 al, B$SIBreg1 bl
            End_If
        .End_If

L1: mov al B$Reg1isIndex,  ah B$Reg2isIndex                    ; 2 index forbidden
    On ax = 0101,  error D$DoubleIndexPtr
    cmp ax 0 | je L4>                                          ; if no index found >L8

    mov B$SIBinside &TRUE | cmp ax 1 | je L2>            ; if here: 1 reg / 1 index
        mov al B$ScaledIndex | or al B$SIBreg1                 ; reg2 is Index and
        mov B$SIB al | jmp L9>>                                 ; reg1 is base

L2: cmp B$TwoRegsFound &TRUE | je L3>
        mov B$SibReg2 00101                              ; if no base > base = 00101
        mov B$DummyDis &TRUE                                    ;

L3: mov al B$ScaledIndex | or al B$SIBreg2                      ; reg1 is Index
      mov B$SIB al | jmp L9>

L4: cmp B$TwoRegsFound &TRUE | jne L5>                           ; no index, but
        mov B$SibInside &TRUE
        If B$SIBreg1 = 00_100
          ; Other way round, because there is no esp Index (only Base)
            mov al B$SIBreg2 | On al = 00_100, error D$ExpressionPtr
            shl al 3 | or al B$SIBreg1
        Else
            mov al B$SIBreg1 | shl al 3 | or al B$SIBreg2
        End_If

        mov B$SIB al | jmp L9>

L5: cmp B$SIBreg1 regESP | jne L9>             ; no index found, only one reg found, but
        mov B$SibInside &TRUE | mov B$SIB 024     ; if reg = ESP >SIB
L9: pop esi
    ret


[immSign: ?]

SearchForImm:      ; if yes, return value set in eax by translating routines
                   ; esi incrementations done by translating routine
    mov B$immSign &FALSE
    push esi | jmp L1>

L9: pop esi | ret

L0:     inc esi
L1:     mov dh B$esi-1,  B$ExpressedSign dh | mov ah B$esi,  al B$esi+1
        cmp ah textSign | je L7>>
        ifSeparator ah, L9<
        cmp ah '0' | jb L0<
        cmp ah '9' | ja L0<
        cmp dh PartEnds | ja L0<
        mov B$immInside &TRUE
        push esi
            IfNot ah, '0', L2>
            IfNot al, '0', L3>
            call translateBinary | jmp L4>
L2:         call TranslateDecimal | jmp L4>
L3:         call TranslateHexa
L4:         On edx > 0, error D$OutOfRangePtr
            cmp B$ExpressedSign Space | je S1>

            cmp B$ExpressedSign addSign | jne S2>
S1:             mov ebx D$imm32 | add D$imm32 eax
                On D$imm32 < ebx, mov B$immSign &FALSE
                jmp L5>
S2:         On B$ExpressedSign <> SubSign,  error D$NotYetSignPtr
            On D$imm32 < eax, mov B$immSign &TRUE
            sub  D$imm32 eax

L5:     pop esi
L6:     mov B$esi 0                                         ; clear imm
        inc esi | cmp B$esi PartEnds | ja L6<
        jmp L1<<
;;
  Why the Api calls (that are "call D$Location" Type...) are routed to 'SearchForImm',
  is because the Text Parameter ('Module.Function') looks like a 'Text' Member, for
  the Parsers of the Instructions Parameters.
;;
L7:     inc esi | call NewSearchApiName | dec esi
        On B$ApiFound = &TRUE, jmp L9<<

        push edi
            mov B$immInside &TRUE | mov edi imm32 | lodsb   ; read text sign
L7:         mov B$esi-1 0 | lodsb                           ; clear imm text
            cmp al TextSign | je L8>
            add B$edi al | inc edi
            On edi = imm32+5,  error D$TxtTooMuchPtr             ; max of 4 letters
            jmp L7<
L8:         mov B$esi-1 0                                   ; clear last text marker sign
        pop edi
        jmp L1<<

L9: pop esi
    cmp D$imm32 07F        ; Test for sBit: turn sBit to 0010 if byte sign imm
        ja L9>                   ; max. is 07F for positive values (and  0FF for
        mov B$sBit 0010               ; negative ones).
        mov B$immSign &FALSE  ; Because no need for storing SignExtended Bytes in 'StoreImm'
L9:     mov eax D$imm32
        and eax 0FFFFFF00 | cmp eax 0FFFFFF00 | jne L9>
        mov B$sBit 0010
        mov B$immSign &FALSE  ; Because no need for storing SignExtended Bytes in 'StoreImm'
L9: ret

;;
 I don't use upper chunk (from 'L9: pop esi'), because of the Sign Extensions able
 Opcodes. In case of Byte immediate with a possible immediate Label, we can't know
 here if there will be or not some trailing Label. Example:

 > and D$Label1+020 Label2-4

 Label2 will only be computed and the end of job, *after* other encodages. There is
 a test Routine, 'sim', that does this complicated job at the end of OpCode encodage.
 In cases of negative Sign Extended imm Bytes, the 'B$immSign' is turned &FALSE there
 to solve the problem of overflow tests done in 'StoreImm', for negative Bytes stored
 as dWords for 'non-Sign-Extended' Opcodes.
;;
____________________________________________________________________________________________

; Search for a displacement. If found, return value set by translating routine in eax:

SearchForDis:
    push esi | jmp L1>
L0:     inc esi
L1:     mov dh B$esi-1,  B$ExpressedSign dh
        mov ah B$esi,  al B$esi+1
        cmp ah 0 | je L0<
        ifSeparator ah, L8>>
        cmp ah '0' | jb L0<
        cmp ah '9' | ja L0<
        cmp dh PartEnds | ja L0<
        mov B$DisInside &TRUE
        push esi
            IfNot ah, '0', L2>
            IfNot al, '0', L3>
            call translateBinary | jmp L4>
L2:         call TranslateDecimal | jmp L4>
L3:         call TranslateHexa
L4:         On edx > 0, error D$OutOfRangePtr
            mov bl B$esi-1
            If bl < Separators
            Else_If bl = addSign
            Else_If bl = subSign
            Else_If bl < LowSigns
                Error D$ExpressionPtr
            End_If

            ;ParametersNumber

            cmp B$ExpressedSign Space | je S1>  ; ... ???? What case ???? ...
            cmp B$ExpressedSign 0 | je S1>
            cmp B$ExpressedSign addSign | jne S2>
                test D$Dis32 0_8000_0000 | jz S1>
                    neg D$Dis32 | sub D$Dis32 eax | neg D$Dis32 | jmp L6>
S1:                 add D$Dis32 eax | jmp L6>
S2:         On B$ExpressedSign <> SubSign,  error D$NotYetSignPtr
            test D$Dis32 0_8000_0000 | jz L5>
                neg D$Dis32 | add D$Dis32 eax | neg D$Dis32 | jmp L6>
L5:                 sub D$Dis32 eax
L6:     pop esi
L7:     mov B$esi 0
        inc esi | cmp B$esi PartEnds | ja L7<
        jmp L1<<

L8: pop esi

    mov eax D$Dis32        ; 080 > -128          //  07F > +127
    If eax > 0FFFF_FF7F    ; 0FFFF_FF80 > -128  //   0FFFF_FF7F > -129
        mov B$LongRelative &FALSE
    Else_If eax < 080
        mov B$LongRelative &FALSE
    Else
        mov B$LongRelative &TRUE
    End_If
ret


SearchForLabel:
    push esi
        mov edi D$CodeRefPtr
L0:     lodsb | cmp al 0 | je L0<
                cmp al Separators | jb L9>>
                cmp al 'A' | jb L0<
                cmp al, 'Z' | ja L0<
        On B$esi-2 = AddSign,  mov B$esi-2 0
        cmp al 'E' | jne L1>
        push eax
            call IsItAnEreg                 ; usefull only in case of mem adressing
        pop eax
        IfEregNotFound L1>
            add esi 2 | jmp L0<             ; (Mod/RM byte done after)

L1:     mov B$esi-1 0                       ; clear label evocation

      ; Local size is used for Local Labels coding
        .If al = '>'
            add B$LocalSize 4     ; > 00100    >> 001000
            If B$LocalSize = 4
              ; OK.
            Else_If B$LocalSize <> 8
E7:             error D$WhatIsThisPtr
            End_If
            If B$esi = '>'
              ; OK
            Else_If B$esi > Separators
                jmp E7<
            End_If
        .Else_If al = '<'
            add B$LocalSize 1     ; < 001      << 0010
            If B$LocalSize = 1
              ; OK.
            Else_If B$LocalSize <> 2
                jmp E7<
            End_If
            If B$esi = '<'
              ; OK
            Else_If B$esi > Separators
                jmp E7<
            End_If

        .End_If

        .If D$esi-9 = 'LOOP'
            If B$LocalSize = 0
                ; OK.
            Else_If B$LocalSize <> 1
                error D$LongLoopPtr
            End_If
        .End_If

        stosb                               ; write label name in CodeRef
        lodsb | IfNotPartEnd al, L1<<
        mov eax D$CodeRefPtr | add eax 2 | cmp eax edi | jne L2>  ; local label without '<'?
          mov ah B$edi-2,  al B$edi-1
          cmp ah 'A' | jb L2>
            cmp ah 'Z' | ja L2>
              cmp al '0' | jb L2>
                cmp al '9' | ja L2>         ; Local label without direction specifier?
                  mov al '<' | stosb        ; default, for exemple for LOOP L0
                    mov B$LocalSize 1       ; UpShort
L2:       mov al EOI | stosb
          inc B$ExpressedLabels
          On B$ExpressedLabels > 2, error D$TooMuchLabelsPtr
          mov B$LabelInside &TRUE,  B$DisInside &TRUE

L9:     mov D$CodeRefPtr edi
    pop esi
ret


SearchForModRMreg:
    mov cl 32 | cmp B$LabelInside &TRUE | je L0>
    mov eax D$Dis32

    On B$LongRelative = &FALSE, mov cl 8
                                      ; for ByteSize tests on Displacement
                                                ; (080 >>> -128)
L0: push esi
        cmp B$SIBinside &TRUE | je L0>                      ; no SIB found? >>> no more regs
            cmp B$EregInside &FALSE | je L1>                ; may be, an Ereg?
                mov al B$PossibleRmEreg | mov B$RMbits al | jmp L3>>

; no RMreg > choice: simple dis32, dis followed by SIB byte, SIB byte only:

L0:     cmp B$DisInside &TRUE | je L2>
            mov B$ModBits 0 | mov B$RMbits 00100 | jmp L9>> ; SIB with no dis

L1:     cmp B$DisInside &TRUE | jne L9>>                    ; nothing at all > exit
            mov B$ModBits 0 | mov B$RMbits 00101 | jmp L9>> ; dis32 with no SIB and no reg

L2:     mov B$RMbits 00100 | cmp cl 32 | je L2>
            cmp B$DummyDis &TRUE | je L2>
            mov B$ModBits 00_01_000_000 | jmp L9>           ; dis8 + SIB
L2:             If B$TwoRegsFound = &TRUE
                    mov B$ModBits 00_10_000_000             ; dis32 + SIB
                Else_If B$Sib = 024
                    mov B$ModBits 00_10_000_000             ; dis32 + esp only SIB
                Else
                    mov B$ModBits 0                         ; dis32 + SIB with no Base
                End_If
                jmp L9>

; RMreg found > choice: no dis, dis8, dis32 (if reg = EBP and no dis > add zero 8bits dis)

L3:     cmp B$DisInside &FALSE | je L6>
            cmp cl 32 | je L5>
L4:             mov B$ModBits 00_01_000_000 | jmp L9>       ; dis8 + reg
L5:             mov B$ModBits 00_10_000_000 | jmp L9>       ; dis32 + reg

L6:     cmp B$RmBits regEBP | jne L7>                       ; reg EBP >>> add zero dis
            mov B$DisInside &TRUE | jmp L4<

L7:     mov B$ModBits 0                                     ; reg without displacement

L9: pop esi

  ; This is to force things like "push D$fs:+0' to be encoded Long, and not short dis form:

    If_And B$DisInside = &TRUE, B$LabelInside = &FALSE, B$EregInside = &FALSE
        mov B$LongRelative &TRUE
    End_If

    ;cmp B$DisInside &TRUE | jne L9>
     ;   cmp B$LabelInside &FALSE | jne L9>
      ;      cmp B$EregInside &FALSE | jne L9>
       ;         mov B$LongRelative &TRUE

L9:
    ret


SearchForFirstFPUimm:
    mov B$FirstGender imm | jmp L0>
SearchForSecondFPUimm:
    mov B$SecondGender imm

L0: push esi
        call Assembler_atof
        On al > CloseBracket, error D$BadRealPtr
        fstp D$imm32
        mov B$ImmInside &TRUE, B$immSign &FALSE
    pop esi
L0: mov B$esi 0                                     ; clear imm
    inc esi | cmp B$esi PartEnds | ja L0<
  ret


FirstParameterAnalyze:
    mov esi D$LineStart

L0: lodsb                               ; simply increase esi over first space; after this,
    cmp al Space | jne L0<                    ; save esi pointing to parameter (> push/pop)

    cmp B$esi+1 memMarker | jne L4>>               ; if mem marker found, store ascii value
      mov al B$esi | mov B$FirstParaMem al
      mov W$esi 0 | add esi 2                     ; (see equ. for bMem, wMem, dMem)
      If B$esi = MemMarker
        inc esi
      End_If
      mov B$FirstGender mem

        On B$esi = EOI, error D$ParameterPtr

        .If al = dMem
             mov B$FirstOperandwbit DoubleSize   ; D$            4 bytes
        .Else_If al = bMem
             mov B$FirstOperandwbit ByteSize     ; B$            1 byte
        .Else_If al = wMem
             mov B$FirstOperandwbit WordSize     ; W$            2 bytes
        .Else_If al = qMem
             mov B$FirstOperandwbit QuadSize     ; Q$            8 bytes
        .Else_If al = rMem
             mov B$FirstOperandwbit QuadSize     ; R$ = FPU Q$   8 bytes
      ;  .Else_If al = hMem
      ;       error NewHmem
       ;      mov B$FirstOperandwbit QuadSize     ; H$ = FPU Q$   8 bytes >>> 16 bytes (!!!)
        .Else_If al = fMem
             If B$esi < 'A'
                 call SearchForFirstFPUimm | ret     ; exemple: push F$45.2
             Else
                 mov B$FirstOperandwbit DoubleSize   ; F$ = FPU D$
             End_If
        .Else_If al = tMem
             mov B$FirstOperandwbit TenSize      ; T$ = FPU 10 Bytes / 80 bits (m80)
        .Else_If al = xMem
            mov B$FirstOperandwbit XSize         ; Weird and XMM sizes
        .Else_If al = oMem
            mov B$FirstOperandwbit OctoSize         ; Weird and XMM sizes
        .Else
            On al = hMem, error D$NewHmemPtr
            error D$UnknownSizePtr
        .End_If

L3:   call SearchForSIB
      call SearchForDis
      call SearchForLabel
      ...If B$SibInside = &TRUE
        ..If B$DisInside = &FALSE
            .If B$ParametersNumber = 1
                If B$TwoRegsFound = &TRUE
                    mov al B$SIB | and al 00_111
                    On al = 00_101, mov B$DisInside &TRUE, B$LongRelative &true
                End_If
            .End_If
        ..End_If
    ...End_If
      call SearchForModRMreg
        or B$ExpressedLabels 1                           ; we want B$ExpressedLabels < 3
        On B$ExpressedLabels > 2, error D$TooMuchLabelsPtr ; but only one Lab per member
    ret

L4: call IsItaReg | cmp ah 0 | je L5>
      mov B$FirstGender reg,  B$FirstReg al,  B$FirstRegGender ah
      mov al B$OneOperandwbit,  B$FirstOperandwbit al
    ret

L5: call SearchForImm | cmp B$ImmInside &FALSE | je L6>
      mov B$FirstGender imm | mov B$PossibleFirstImmLabel &TRUE
    ret

L6: If B$ApiFound = &TRUE   ; 'NewSearchApiName'
        mov B$DisInside &TRUE, B$ApiFound &FALSE, B$FirstGender mem
        mov B$ModBits 0, B$RmBits 00101
        mov B$FirstOperandwBit doubleSize
        ret
    End_If

L6: call SearchForLabel | On B$LabelInside = &FALSE,  error D$UnknownParameterPtr
      mov B$FirstGender dis
      or B$ExpressedLabels 1                            ; we want B$ExpressedLabels < 3
      On B$ExpressedLabels > 2, error D$TooMuchLabelsPtr     ; but only one Lab per member
    ret
____________________________________________________________________________________________

SecondParameterAnalyze:
    mov esi D$LineStart

L0: lodsb                                        ; simply increase esi over second space
    cmp al Space | jne L0<
L1: lodsb | cmp al Space | jne L1<

    cmp B$esi+1 memMarker | jne L5>>             ; if mem marker found, store ascii value
        mov al B$esi | mov B$secondParaMem al
        mov W$esi 0 | add esi 2                  ; (see equ. for bMem, wMem, dMem, ...)
        mov B$secondGender mem

        On B$esi = EOI, error D$ParameterPtr

        .If al = dMem
             mov B$SecondOperandwBit DoubleSize   ; D$
        .Else_If al = bMem
             mov B$SecondOperandwBit ByteSize     ; B$
        .Else_If al = wMem
             mov B$SecondOperandwBit WordSize     ; W$
        .Else_If al = qMem
             mov B$SecondOperandwBit QuadSize     ; Q$
        .Else_If al = rMem
             mov B$SecondOperandwBit QuadSize     ; R$ = FPU Q$
        .Else_If al = hMem
             error D$NewHmemPtr
       ;      mov B$SecondOperandwBit QuadSize     ; H$ = FPU Q$ (!!! > 16 bytes / 128 bits !!!)
        .Else_If al = fMem
             If B$esi < 'A'
                 call SearchForSecondFPUimm | ret      ; exemple: mov eax F$45.2
             Else
                 mov B$SecondOperandwBit DoubleSize   ; F$ = FPU D$
             End_If

        .Else_If al = tMem
             mov B$SecondOperandwBit TenSize      ; T$ = FPU 10 Bytes
        .Else_If al = xMem
            mov B$SecondOperandwbit XSize         ; Weird and XMM sizes
        .Else_If al = oMem
            mov B$SecondOperandwbit OctoSize      ; XMM sizes
        .Else
            On al = hMem, error D$NewHmemPtr
            error D$UnknownSizePtr
        .End_If

L4:     call SearchForSIB
        call SearchForDis
        call SearchForLabel
        ...If B$SibInside = &TRUE
            ..If B$DisInside = &FALSE
                .If B$FirstGender = reg
                    If B$TwoRegsFound = &TRUE
                        mov al B$SIB | and al 00_111
                        On al = 00_101, mov B$DisInside &TRUE, B$LongRelative &FALSE
                    End_If
                .End_If
            ..End_If
        ...End_If
        call SearchForModRMreg
    ret

L5:   call IsItaReg | cmp ah 0 | je L6>
      mov B$secondGender reg,  B$secondReg al,  B$SecondRegGender ah
      mov al B$OneOperandwbit,  B$secondOperandwbit al

      ...If B$SibInside = &TRUE
        ..If B$DisInside = &FALSE
            .If B$FirstGender = Mem
                If B$TwoRegsFound = &TRUE
                    mov al B$SIB | and al 00_111
                    On al = 00_101, mov B$DisInside &TRUE, B$LongRelative &FALSE
                    call SearchForModRMreg
                End_If
            .End_If
        ..End_If
    ...End_If

    ret

L6:   call SearchForImm
      cmp B$ImmInside &FALSE | je L7>
      mov B$secondGender imm | mov B$PossibleImmLabel &TRUE
    ret

L7: If B$ApiFound = &TRUE   ; 'NewSearchApiName'
        mov B$DisInside &TRUE, B$ApiFound &FALSE, B$SecondGender mem
        mov B$ModBits 0, B$RmBits 00101
        mov B$SecondOperandwBit doubleSize
        ret
    End_If

L7:   cmp D$DisInside &TRUE | jne L8>
      mov B$secondGender imm | mov B$PossibleImmLabel &TRUE
    ret

L8:  If B$ExpressedLabels = 0
        call SearchForLabel
        On B$LabelInside = &FALSE,  error D$UnknownParameterPtr
        mov B$SecondGender dis
      Else                                     ; Case of 'mov D$Lab1 Lab2'
        mov B$ImmInside &TRUE, B$secondGender imm, B$PossibleImmLabel &TRUE
      End_If                                   ; Lab2 checked by PossibleImmLabel
      mov B$sBit 0
    ret

FirstParameterLabel:
    mov esi D$LineStart | jmp L1>

SecondParameterLabel:
    mov esi D$LineStart
L0: lodsb | cmp al Space | jne L0<
L1: lodsb | cmp al Space | jne L1<
    push esi
      mov edi D$CodeRefPtr
L0:   lodsb | cmp al 0 | je L0<
              cmp al Separators | jb L9>>
              cmp al 'A' | jb L0<
              cmp al, 'Z' | ja L0<
      On B$esi-2 = AddSign,  mov B$esi-2 0
      cmp al 'E' | jne L1>
      push eax
        call IsItAnEreg                      ; usefull only in case of mem adressing
      pop eax
          IfEregNotFound L1>
            add esi 2 | jmp L0<              ; (Mod/RM byte done after)
L1:     cmp al  '>' | je A1>
        cmp al  '<' | jne A2>
A1:       error D$NoLocalPtr
A2:     stosb                                ; write label name in CodeRef
        mov B$esi-1 0
        lodsb | IfNotPartEnd al, L1<
        mov eax D$CodeRefPtr | add eax 2 | cmp eax edi | jne L2>  ; no local label here
          mov ah B$edi-2,  al B$edi-1
          cmp ah 'A' | jb L2>
            cmp ah 'Z' | ja L2>
              cmp al '0' | jb L2>
                cmp al '9' | ja L2>
                  jmp A1<                                          ; no local label here
L2:       mov al EOI | stosb
          mov eax D$CodeListPtr
          On B$immInside = &TRUE, sub eax 4
          stosd

          mov eax D$StatementsPtr, eax D$eax | stosd     ; write pointer to source.
          mov al EOI | stosb |  mov D$CodeRefPtr edi

          If B$immInside = &FALSE
             mov edi D$CodeListPtr, eax 0 | stosd | mov D$CodeListPtr edi
          End_If

        ; Very stupid. 'FirstParameterLabel' /'SecondParameterLabel' to be re-structured:
          If B$ParametersNumber > 1
            On B$FirstOperandWbit <> DoubleSize, error D$MissTypePtr
          End_If
L9: pop esi
ret
____________________________________________________________________________________________

; Used only in case of SHLD / SHRD. third parameter must be either imm8 or CL

ThirdParameterAnalyze:
    mov esi D$LineStart
L0: lodsb                            ; Simply increases esi over third space; after this,
    cmp al Space | jne L0<
L1: lodsb | cmp al Space | jne L1<
L2: lodsb | cmp al Space | jne L2<

        call IsItaReg | cmp ah 0 | je L3>
        mov B$ThirdGender reg,  B$ThirdReg al,  B$ThirdRegGender ah
        mov al B$OneOperandwbit,  B$ThirdOperandwbit al
    ret

L3:     call SearchForImm
        cmp B$ImmInside &FALSE | je L4>
        mov B$ThirdGender imm
    ret

L4: error D$ParameterPtr
 _________________________________________________________________________________________
 _________________________________________________________________________________________
;;
 Main routine for one assembler line encoding (Data lines have been analyzed before)
 esi points to the first letter of an instruction in CodeSourceB
 we may find a label, one or more prefix(es), a mnemonic and parameters.
 Translates StrippedLine in OpCodes.
 after Data Storage, clean source is in  CodeSourceB as input
 results in:
            - LabelList      (data labels done with storage and now code labels)
            - CodeRef        (labels adresses evocations in codeList -will be used by
                              'fillCodeSymbols', in Main.a-)
            - CodeList       (true code for .code section)
            - Relocation     (for .reloc)

 i call a 'Line' one set of statements between between '||'.
;;
 _________________________________________________________________________________________
 _________________________________________________________________________________________

StoreSIB:
   mov edi D$CodeListPtr | mov al B$SIB | stosb | inc D$CodeListPtr
ret
;;
 Label evocations are fulfill by 'Fill'. In case, for exemple, of
 'MOV EDI, My_Data_Label + 8', we store '8'
 as 'LongRelative' default is true, it is used here for any non short relative. this
 is to say even for not relative at all statements (Intel doc is killing on that point)
;;
StoreDis:
    If B$ApiDis = &TRUE
        mov B$ApiDis &FALSE
        mov edi D$CodeRefPtr, eax D$CodeListPtr     ; Store actual code offset in
        stosd                                       ; Coderef for ending 'Fill' routine
        mov al EOI | stosb
        mov D$CodeRefPtr edi
;;
  The CodeRef registration of Api calls does not have the Source Pointer Record.
  (No use as all Errors Checking have already been done when collecting the Api
  calls). So, only // 0FF / PointerToCode / EOI //, here, where "0FF" is written
  by 'NewSearchApiName' (called by 'SearchForImm').
  
  Why the Api calls (that are "call D$Location" Type...) are routed to 'SearchForImm',
  is because the Text Parameter ('Module.Function') looks like a 'Text' Parameter,
  for the Parsers.
;;
        mov edi D$CodeListPtr
        mov eax D$Dis32 | stosd
        mov D$CodeListPtr edi
        ret
    End_If

    cmp B$LabelInside &TRUE | jne L1>
        mov edi D$CodeRefPtr, eax D$CodeListPtr     ; Store actual code offset in
        or eax D$Relative | stosd                   ; Coderef for ending 'Fill' routine
        mov eax D$StatementsPtr, eax D$eax | stosd  ; write pointer to source:
        mov al EOI | stosb
        mov D$CodeRefPtr edi

L1: mov edi D$CodeListPtr
    cmp B$LabelInside &TRUE | jne L2>
      cmp B$LocalSize 4 | je L4>
        cmp B$LocalSize 1 | je L4>
          jmp L3>

L2: cmp B$DummyDis &TRUE | je L3>
    cmp B$LongRelative &TRUE | jne L4>              ; default is true

L3:     mov eax D$Dis32 | stosd                     ; Store displacement in code
        mov D$CodeListPtr edi
    ret

L4:     mov al B$Dis32 | stosb
        mov D$CodeListPtr edi
ret


StoreImm:
    cmp B$immSign &TRUE | jne L0>
        cmp B$TrueSize ByteSize | jne L1>
            On D$imm32 < 0_FFFF_FF00,  error D$overflowPtr
            and D$imm32 0FF | jmp L0>
L1:     cmp B$TrueSize WordSize | jne L0>
            On D$imm32 < 0_FFFF_0000,  error D$overflowPtr
            and D$imm32 0FFFF

L0: mov edi D$CodeListPtr
    cmp B$TrueSize DoubleSize | je L2>
    cmp B$TrueSize ByteSize | je L3>

L1: On D$imm32 > 0FFFF,  error D$overflowPtr     ; word size
    mov ax W$imm32 | stosw | jmp L9>

L2: mov eax D$imm32 | stosd | jmp L9>       ; double size

L3: On D$imm32 > 0FF,  error D$overflowPtr       ; Byte size
    mov al B$imm32 | stosb

L9: mov D$CodeListPtr edi
ret

;;
 wBit is used when encoding instruction as 0 or 1, telling if it is byte or full
 size. full size is either 2 or 4 bytes: 32 bits > double word. With operand size
 override prefix, it is turn to word.
 'TrueSize' is used internally to hold lenght of code to write when fixing adresses
 of symbols after encoding (see Main)
;;
Store2Wbit:
    mov al B$FirstOperandWbit | cmp B$secondOperandWbit al | je L0>
        mov B$wBitDisagree &TRUE
ret


StoreFirstWbit:
    mov al B$FirstOperandWbit

StoreWbit:
L0: cmp al WordSize | jne L1>
        mov edi D$CodeListPtr
        mov B$edi 066 | inc D$CodeListPtr        ; write operand size override prefix
L1:     mov B$TrueSize al | and al 1 | mov B$wBit al
ret


FixInstructionType:
    mov edi D$CodeListPtr
    cmp B$FirstGender reg | jne L3>
      cmp B$SecondGender reg | jne L0>
        mov B$Operands RegToReg | call Store2Wbit | ret
L0:   cmp B$SecondGender mem | jne L1>
        mov B$Operands MemToReg | call Store2Wbit | ret
L1:   cmp B$SecondGender dis | je L2>
      cmp B$SecondGender imm | jne L9>>
L2:     mov B$Operands ImmToReg | call StoreFirstWbit | ret

L3: cmp B$FirstGender Mem | jne L6>
      cmp B$SecondGender reg | jne L4>
        mov B$Operands RegToMem | call Store2Wbit | ret

L4:   cmp B$SecondGender dis | je L5>
      cmp B$SecondGender Imm | jne L9>
L5:
        mov B$Operands ImmToMem | call StoreFirstWbit | ret

L6: cmp B$FirstGender imm | jne L9>
      cmp B$SecondGender reg | jne L7>
        mov B$Operands RegToImm | ret
L7:   cmp B$SecondGender imm | jne L9>
        mov B$Operands ImmToImm
        mov esi D$LineStart | lodsb | cmp al, 'E' | jne L9>
             ret           ; exemple: ENTER 8, 2
                           ; exceptions: Job will be done when coding ENTER
L9: error D$MixTypePtr
ret


Proc SearchLineLabel:
    Arguments @Input, @LabelStart, @LabelCnt
    Uses esi, ebx, edi

    mov esi D@Input
    mov ebx D@LabelStart
    mov edi D@LabelCnt

    .Do
        Do
            If B$esi <= Space; case of simple mnemonics, like |AAA| exit if al <= EOI and al = space
                mov eax D$ebx;LineStart
                ExitP
            End_If
            inc esi
        Loop_Until B$esi = ColonSign ; Is it a Label ? String ending with a ":"

        inc esi
        call FillLabelList D$ebx, D$CodeListPtr, CodeLabelFlag, LocalLabel; in 'LabelList'

        inc D$edi ; Increase Counter of Code Labels
        If B$esi = ColonSign ; Check if it is a export
            inc esi ; '::' for .export in DLL.
        End_If

        mov D$ebx esi ; Save it t the Start of the Label variable. New instruction's first letter after label. Fixed in 20/07/2020
        ; Another Label following?:
    .Loop_Until B$esi <= Space

    mov eax esi

EndP


;(clear parameters data area)
Proc ClearParameters:
    Arguments @Input, @ParamDataLen

    call 'RosMem.FastZeroMem' D@Input, D@ParamDataLen

EndP

; Count of spaces = number of parameters (previous componants are cleared if any)

Proc CountParam:
    Arguments @Input
    Uses esi

    mov esi D@Input
    xor ecx ecx
    ..If D$esi <> 'ENTE'; WordImm / ByteImm Param for Enter...
        Do
            lodsb
            .If al = space
                inc cl                           ; one space >  +1 parameter in cl
                If B$esi-2 = MemMarker
                    dec cl | mov B$esi-1 MemMarker
                End_If
            .End_If
        Loop_Until al <= EOI
    ..End_If
    mov eax ecx

EndP
 _______________________________________________________________________________________
;;
 encodage of Apis calls is not done in 'Encode' but here with a memory indirect call:
  1111 1111 : mod 010 r/m
 the 3 routines are linked by jumps when needed (not by calls)
;;

[ApiFound: ?]

; Called with esi pointing to the next Char after 'TextSign'. Called from 'SearchForImm'
; because 'xxxx' may as well be a immediate.


; Previous holding of numbered Api (!!!...):
;
;    push edi
;        mov edx D$ebx               ; Table 1 pointers Ptr
;        mov ebx D$ebx+16            ; table 2 pointers Ptr
;        add edx ecx | add ebx ecx
;
;L0:     mov edi D$edx               ; pointer to function name
;        test edi 0_8000_0000 | jz L1>
;L5:         lodsb | cmp al TextSign | jne L5<
;                pop edi | jmp EncodeApiCall

[ApiByNumber: ? #4] [ApiDis: ?]

NewSearchApiName:
; A Description of .Import is in the Disassembler 'CheckImport'.
    On D$UserStubData.uImportSize = 0, ret

    pushad

    mov B$ApiFound &FALSE

  ; Adjust esi on the FunctionName first Char. We do not take care of DLL Name,
  ; because this verification has already been done by 'BuildImport'. Instead,
  ; we search along all Functions Chunks.
    While B$esi <> TextSign | inc esi | End_While
    While B$esi <> '.'
        dec esi | On B$esi = TextSign, jmp L0>
    End_While
L0: inc esi                             ; Skip '.' or TextSign >>> FunctionName
    mov edx D$CodeList | add edx 0400   ; ebx > Import header dll pointers
    mov ecx edx                         ; to ajust adress, down there.
    sub ecx 01000                       ; Base Of Import.

  ; edx will keep track of the header
  ; ebx will keep track of the Functions Pointers List
L0: mov ebx D$edx+16

  ; Cases of DLL without .Import:
    If ebx = 0
        popad | ret
    End_If

    add ebx ecx      ; Address Table Pointer

  ; ebx > FunctionName Pointers List
L1: mov edi D$ebx
  ; ??????????????
  ; Un-resolved problem: What if several Functions in different DLLs having the same
  ; Function number???!!!...
    test edi 0_8000_0000 | jz L2>
        If B$esi <> '0'
            push esi | jmp L4>
        End_If

        mov eax edi | xor eax 0_8000_0000

        push esi, ebx, eax
            While B$esi = '0' | inc esi | End_While
            mov ebx 0
H0:         lodsb | sub al '0' | On al > 9, sub al 7
            shl ebx 4 | or bl al
            cmp B$esi TextSign | jne H0<
        pop eax

        If eax = ebx
            pop ebx | jmp L5>
        End_If

        pop ebx | jmp L4>

L2: add edi ecx | add edi 2
  ; edi > Function name (+2 is for the leading word).

L3: push esi
L3:     mov al B$esi | mov ah B$edi | inc esi | inc edi | cmp al ah | je L3<
        cmp al TextSign | jne L4>
        cmp ah 0 | je L5>

  ; Not found:
L4: pop esi

    add ebx 4
    .If D$ebx = 0
        add edx 20
        If D$edx = 0
            popad | ret
        Else
            jmp L0<<
        End_If
    .Else
        jmp L1<<
    .End_If

  ; Found:
L5: pop esi
  ; Clear the 'DLL.Function':
    While B$esi <> TextSign | dec esi | End_While
    Do
        mov B$esi 0 | inc esi
    Loop_Until B$esi = TextSign
    mov B$esi 0

    mov eax ebx
    If D$SavingExtension = '.SYS'
        add eax DRIVERDEFAULT | jmp L1>
    Else_If D$SavingExtension = '.DLL'
        add eax D$LinkerDllDefault
L1:     push ebx
          ; Comments in 'FillCodeSymbols':
            mov ebx D$CodeRefPtr, B$ebx 0FF ;, D$ebx+1 edi, B$ebx+5 EOI
            mov B$ApiDis &TRUE
            add D$CodeRefPtr 1 ;6
          ; The CodeRef thingies are now completed by the 'StoreDis', in order
          ; to assume the Relocations of Api Calls in DLLs.
        pop ebx
    Else
        add eax LINKERDEFAULT
    End_If
    sub eax ecx | mov D$Dis32 eax

    mov B$ApiFound &TRUE

    popad
ret
____________________________________________________________________________________________

;;
 Encodage of an instruction is done. At this time, we control that all parameters
 have been translated (they are supposed to be zeroed)? Reg BL is used to jump
 tests over mnemonic (not zeroed):
;;

Proc PointNextInstruction:
    Arguments @Input

    mov esi D@Input;D$LineStart
    xor ebx ebx
L0:
    .Do
        Do
            lodsb
        cmp al Space | jne L1>
        mov bl 1 | jmp L0<
L1: cmp bl 1 | jne L1>
      cmp al '0' | jbe L1>
     ;  call InternalNextControl  ; (for developpement only)
        error D$UnknownParameterPtr
L1:

        Loop_Until B$esi <= EOI
    .Loop_Until B$esi <> 0

EndP

Proc IsTrueLocalLabel:
    Argument @Pointer
    Uses ebx

        mov ebx D@Pointer

        ..If B$ebx+2 = ColonSign
            mov al B$ebx
            .If al < 'A'

            .Else_If al > 'Z'

            .Else
                mov al B$ebx+1
                If al < '0'

                Else_If al > '9'

                Else
                    mov eax &TRUE | ExitP
                End_If
            .End_If
        ..End_If

        mov eax &FALSE
EndP


; 'DB 0....' encountered:

Proc StoreFlatData:
    Arguments @LabelStart, @DataType
    Uses esi

    mov eax D@DataType
    ;push eax
    If_Or al = 'B', al = 'W', al = 'U', al = 'D', al = 'Q', al = 'F', al = 'R', al = 'T', al = 'X'
    Else
        error D$NotAnOpcodePtr
    End_If

    ;  We must have a Label at the beginning of Line:
    ;    mov ebx esi | While B$ebx > EOI | dec ebx | End_While | inc ebx
    ;  Cannot be a True Local Label:
    ;    call IsTrueLocalLabel ebx | On eax = &TRUE, error D$LocalDefLabelPtr
    ;  But must be a Label:
    ;    While B$ebx > LowSigns | inc ebx | End_While
    ;    On B$ebx <> ColonSign, error D$WhatIsThisPtr
    ;pop eax

  ; in: al = Size_Type // esi >>> 'DB ' >>> Go to the first Data after 'DB '
    mov edi D$CodeListPtr
; StoreDatas StoreOneData
L0:
    mov eax D@DataType
    .If al = 'B'
        call StoreDBcode
    .Else_If al = 'W'
        call StoreDWcode
    .Else_If al = 'U'
        call StoreDUcode
    .Else_If al = 'D'
        call StoreDDcode
    .Else_If al = 'Q'
        call StoreDQcode
    .Else_If al = 'F'
        error D$NotYetMnemoPtr
        ;call StoreDFcode
    .Else_If al = 'R'
        error D$NotYetMnemoPtr
        ;call StoreDRcode
    .Else_If al = 'T'
        error D$NotYetMnemoPtr
        ;call StoreDTcode
    .Else_If al = 'X'
        error D$NotYetMnemoPtr
        ;call StoreDXcode
    .Else
        error D$UnknownSizePtr
    .End_If

    dec esi
    If B$esi > EOI
        inc esi | jmp L0<<
    End_If

    mov D$CodeListPtr edi

    ; Erase the Source Line:
    mov eax esi | sub eax D@LabelStart
    call 'RosMem.ZeroMemory' D@LabelStart, eax
    mov eax esi

EndP


StoreFlatData_Old:
    push eax
        If_Or al = 'B', al = 'W', al = 'U', al = 'D', al = 'Q', al = 'F', al = 'R', al = 'T', al = 'X'
        Else
            error D$NotAnOpcodePtr
        End_If

    ;  We must have a Label at the beginning of Line:
    ;    mov ebx esi | While B$ebx > EOI | dec ebx | End_While | inc ebx
    ;  Cannot be a True Local Label:
    ;    call IsTrueLocalLabel ebx | On eax = &TRUE, error D$LocalDefLabelPtr
    ;  But must be a Label:
    ;    While B$ebx > LowSigns | inc ebx | End_While
    ;    On B$ebx <> ColonSign, error D$WhatIsThisPtr
    pop eax

  ; in: al = Size_Type // esi >>> 'DB ' >>> Go to the first Data after 'DB '
    mov edi D$CodeListPtr
; StoreDatas StoreOneData
L0: .If al = 'B'

        call StoreDBcode

    .Else_If al = 'W'
        call StoreDWcode
    .Else_If al = 'U'
        call StoreDUcode
    .Else_If al = 'D'
        call StoreDDcode
    .Else_If al = 'Q'
        call StoreDQcode
    .Else_If al = 'F'
        error D$NotYetMnemoPtr
        ;call StoreDFcode
    .Else_If al = 'R'
        error D$NotYetMnemoPtr
        ;call StoreDRcode
    .Else_If al = 'T'
        error D$NotYetMnemoPtr
        ;call StoreDTcode
    .Else_If al = 'X'
        error D$NotYetMnemoPtr
        ;call StoreDXcode
    .Else
        error D$UnknownSizePtr
    .End_If

    dec esi
    If B$esi > EOI
        inc esi | jmp L0<<
    End_If

    mov D$CodeListPtr edi

    ; Erase the Source Line:
    mov ebx D$LineStart
    While ebx < esi
        mov B$ebx 0 | inc ebx
    End_While
    dec esi
ret



GetFlatInteger:
    If W$esi = '00'
        call TranslateBinary
    Else_If B$esi = '0'
        call TranslateHexa
    Else_If B$esi < '0'
        error D$UnknownDataPtr
    Else
        call TranslateDecimal
    End_If
ret


StoreDBcode:
L0: If B$esi = TextSign
      ; Cases of Text:
        inc esi | While B$esi <> TextSign | movsb | End_While | inc esi
        On B$esi > Space, error D$MissingSeparatorPtr
    Else
      ; Cases of Numbers:
        call GetFlatInteger | On eax > 0FF, error D$OverBytePtr
        stosb
    End_If

    On B$esi+2 = memMarker, ret

    If B$esi+3 = Space
        On B$esi+1 = 'D', ret
    End_If

    On B$esi-1 = Space, jmp L0<
ret


StoreDWcode:
L0: call GetFlatInteger | On eax > 0FFFF, error D$OverWordPtr
    stosw | cmp B$esi-1 Space | je L0<
ret


StoreDUcode:
    .If B$esi = TextSign
        inc esi
        While B$esi <> TextSign
            movsb | mov B$edi 0 | inc edi
        End_While
        inc esi
        On B$esi > Space, error D$MissingSeparator
        On B$esi+2 = memMarker, ret
        If B$esi+3 = Space
            On B$esi+1 = 'D', ret
        End_If
    .End_If

    call GetFlatInteger | On eax > 0FFFF, error D$OverWordPtr

    stosw | cmp B$esi-1 Space | je L0<
ret


StoreDDcode:
L0: call GetFlatInteger | On edx > 0, error D$OverDWordPtr
    stosd | cmp B$esi-1 Space | je L0<
ret


StoreDQcode:
L0: call GetFlatInteger
    stosd | mov D$edi edx | add edi 4 | cmp B$esi-1 Space | je L0<
ret


StoreDFcode:

ret


StoreDRcode:

ret


StoreDTcode:

ret


StoreDXcode:

ret

____________________________________________________________________________________________

[InstructionsCounter: ?]

; Updated 22/08/2020
Proc EncodeLines:
    Arguments @Input

    mov B$ErrorLevel 0, D$CodeLabelsCounter 0
    call ReCodeLine D@Input

EndP
; Updated 22/08/2020

Proc ReCodeLine:
    Arguments @Input
    Uses esi

    mov esi D@Input;D$CodeSourceB
    mov D$StatementsCounter 1, D$InstructionsCounter 0

    move D$StatementsPtr D$StatementsTable | sub D$StatementsPtr 4

    If B$esi = EOI ; The CodeSource always starts with a EOI. Bypass it
        Do
            inc esi
        Loop_Until B$esi <> 0
    End_If

    .While B$esi > EOI  ; search for end mark '||'
        mov D$LineStart esi
    ;If_And D$esi = 'CODE', D$Esi+4 = '0412', W$esi+8 = '2C', B$esi+10 = '0'
     ;   mov eax eax
    ;End_If
        If B$esi-1 = EOI
            inc D$StatementsCounter | add D$StatementsPtr 4
            mov edi D$IpTablePtr, eax D$CodeListPtr
            sub eax D$CodeOrigine                       ; instruction pointers
            stosd | mov D$IpTablePtr edi                ; List for Debug
        End_If

        call ClearParameters ParametersData, D$ParametersDataLen
        call SearchLineLabel esi, LineStart, CodeLabelsCounter
        mov esi eax
        ...If B$esi > EOI ; On case of prefix alone jmp over and loop again
            inc D$InstructionsCounter

            ; call SearchApiCall | cmp B$esi EOI | jbe L0<
            ; Now done by 'NewSearchApiName' (when computing 'Integers')
            call StoreSOP | call Prefix     ; Is There SOP (Segment Prefix Ovewrite) or prefixes ? if yes, coding and striping done by called routines
            ..If B$esi > EOI ; On case of prefix alone jmp over and loop again
                .If B$esi+1 = memMarker
                     ; Check here. It have a eraser of data and also a dummy decrease at esi. causing it to loose the pointer
                    movzx eax B$esi | add esi 2
                    call StoreFlatData D$LineStart, eax
                    mov esi eax
                    ;On B$esi = 0, inc esi; that´ why i incremented esi here
                .Else_If B$esi+2 = Space
                    If B$esi = 'D'
                        movzx eax B$esi+1 | add esi 3
                        call StoreFlatData D$LineStart, eax
                        mov esi eax
                        ;On B$esi = 0, inc esi
                    Else
                        call ParameterCheck esi
                        mov esi eax
                    End_If
                .Else
                    call ParameterCheck esi
                    mov esi eax
                .End_If
            ..End_If
        ...End_If
        Do | inc esi | Loop_Until B$esi <> 0
    .End_While

EndP
____________________________________________________________________________________________

Proc ParameterCheck:
    Arguments @Input
    Uses ecx, edx, edi, ebx, esi

    mov esi D@Input
    call CountParam esi           ; > cl = ParametersNumber
    mov B$ParametersNumber al
    mov ecx eax

    mov B$LongRelative &TRUE        ; will be turn FALSE when needed for short dis.
    .If cl <> 0
        If cl = 1
            call FirstParameterAnalyze
            mov al B$FirstOperandwbit | call StoreWbit
        Else_If cl = 2
            call FirstParameterAnalyze | call SecondParameterAnalyze
            call FixInstructionType
        Else_If cl = 3                                            ; (SHLD / SHRD > 3 parameters)
            call FirstParameterAnalyze | call SecondParameterAnalyze
            call ThirdParameterAnalyze | call FixInstructionType
        Else
            mov B$errorLevel 0 | error D$TooMuchPtr
        End_If

        On B$LockInstruction = &TRUE, call CheckLockMem
    .End_If
    call Encode | mov D$CodeListPtr edi

    On B$SIBinside = &TRUE,  call storeSIB

    If B$DisInside = &TRUE
        call StoreDis   ; cases of label / displacement
    Else_If B$DummyDis = &TRUE
        mov eax 0 | mov edi D$CodeListPtr | stosd
        add D$CodeListPtr 4
    End_If
    On B$immInside = &TRUE,  call storeImm
    On B$PossibleFirstImmLabel = &TRUE, call FirstParameterLabel
    On B$PossibleImmLabel = &TRUE, call SecondParameterLabel

    If B$mm3Dsuffix <> 0
        mov al B$mm3Dsuffix, B$mm3Dsuffix 0
        mov edi D$CodeListPtr | stosb
        inc D$CodeListPtr
    End_If
    call PointNextInstruction D$LineStart   ; Includes a developper Message in case of error
                                            ; cases / searches become a problem.
    mov eax esi

EndP

____________________________________________________________________________________________
____________________________________________________________________________________________

; reading and writing chars.
____________________________________________________________________________________________

;;

    MOV CH B$ESI+4 ; op5
    MOV CL B$ESI+5 ; op6
    MOV DH B$ESI+6 ; op7
    MOV DL B$ESI+7 ; op8
;;

Proc Store8chars:

    mov op5 B$esi+4, op6 B$esi+5, op7 B$esi+6, op8 B$esi+7
    call Store4chars

EndP

;;

    MOV AH B$ESI    ; op1
    MOV AL B$ESI+1  ; op2
    MOV BH B$ESI+2  ; op3
    MOV BL B$ESI+3  ; op4
;;

Proc Store4chars:

    mov op1 B$esi, op2 B$esi+1, op3 B$esi+2, op4 B$esi+3
;ret
EndP


;;
Store8chars:
    mov op5 B$esi+4, op6 B$esi+5, op7 B$esi+6, op8 B$esi+7
Store4chars:
    mov op1 B$esi, op2 B$esi+1, op3 B$esi+2, op4 B$esi+3
ret
;;

[IfNot | cmp #1, #2 | jne #3]
 ________________________________________________________________________________________

; Called when cc conditions needed (Jcc, MOVcc, ...). esi set by caller:

[tttnBits: B$ ?]

SearchFortttnbits:
     On W$esi = 'NN', add esi 2      ; accept double negation ('jnna' = 'ja')
     call Store4Chars
     ifnot op2 Space, L2>>
       ifnot op1 'E', L1>
         mov B$tttnBits 00100 | ret        ; e
L1:    ifnot op1 'Z',  L1>
         mov B$tttnBits 00100 | ret        ; z
L1:    ifnot op1 'A', L1>
         mov B$tttnBits 00111 | ret        ; a
L1:    ifnot op1 'G', L1>
         mov B$tttnBits 001111 | ret       ; g
L1:    ifnot op1 'B', L1>
         mov B$tttnBits 0010 | ret         ; b
L1:    ifnot op1 'C', L1>
         mov B$tttnBits 0010 | ret         ; c
L1:    ifnot op1 'L', L1>
         mov B$tttnBits 001100 | ret       ; l
L1:    ifnot op1 'O', L1>
         mov B$tttnBits 0000 | ret         ; o
L1:    ifnot op1 'S', L1>
         mov B$tttnBits 001000 | ret       ; s
L1:    ifnot op1 'P', L1>
         mov B$tttnBits 001010 | ret       ; p
L1:    BadMnemonic

L2:  ifnot op3 Space, L3>>
       ifnot op1 'N', L1>
         ifnot op2 'E', L2>
           mov B$tttnBits 00101 | ret    ; ne
L2:      ifnot op2 'Z', L2>
           mov B$tttnBits 00101 | ret    ; nz
L2:      ifnot op2 'O', L2>
           mov B$tttnBits 0001 | ret     ; no
L2:      ifnot op2 'B', L2>
           mov B$tttnBits 0011 | ret     ; nb
L2:      ifnot op2 'C', L2>
           mov B$tttnBits 0011 | ret     ; nc
L2:      ifnot op2 'L', L2>
           mov B$tttnBits 001101 | ret   ; nl
L2:      ifnot op2 'A', L2>
           mov B$tttnBits 00110 | ret    ; na
L2:      ifnot op2 'G', L2>
           mov B$tttnBits 001110 | ret   ; ng
L2:      ifnot op2 'P', L2>
           mov B$tttnBits 001011 | ret   ; np
L2:      ifnot op2 'S', L2>
           mov B$tttnBits 001001 | ret   ; ns
L2:      BadMnemonic
L1:    ifnot op2 'E', L2>
         ifnot op1 'A', L1>
           mov B$tttnBits 0011 | ret     ; ae
L1:      ifnot op1 'B', L1>
           mov B$tttnBits 00110 | ret    ; be
L1:      ifnot op1 'P', L1>
           mov B$tttnBits 001010 | ret   ; pe
L1:      ifnot op1 'G', L1>
           mov B$tttnBits 001101 | ret   ; ge
L1:      ifnot op1 'L', L1>
           mov B$tttnBits 001110 | ret   ; le
L1:       BadMnemonic
L2:      ifnot op1 'P', L1>
           ifnot op2 'O', L2>
             mov B$tttnBits 001011 | ret  ; po
L2:       ; BadMnemonic
L1:      BadMnemonic

L3:   ifnot op1 'N', L9>
        ifnot op3 'E', L9>
          ifnot op4 Space, L9>
            ifnot op2 'G', L2>
              mov B$tttnBits 001100 | ret  ; nge
L2:         ifnot op2 'B', L2>
              mov B$tttnBits 00111 | ret   ; nbe
L2:         ifnot op2 'A', L2>
              mov B$tttnBits 0010 | ret    ; nae
L2:         ifnot op2 'L', L2>
              mov B$tttnBits 001111 | ret  ; nle
L2:
L9: BadMnemonic
 _______________________________________________________________________________________
;;
 search for prefix(es)
 Only one prefix of each group should be allowed > test addition needed
 (to do later if wanted)

 Segment Override Prefix  (SOP)
 When a xS: encountered, the code value is stored and xS: is stripped by ClearSOP
 esi > CodeSourceB  edi > CodeList by CodeListPtr
;;
 _______________________________________________________________________________________

WriteSOP:
    sub esi 3 | lodsb | mov ah al | lodsb

    If al <> 'S'
        Error D$NotSegmentPtr
    End_If
;;
    If ah = 'C'
        mov al 02E
    Else_If ah = 'S'
        mov al 036
    Else_If ah = 'D'
        mov al 03E
    Else_If ah = 'E'
        mov al 026
    Else_If ah = 'F'
        mov al 064
    Else_If ah = 'G'
        mov al 065
    Else
        error D$NotSegmentPtr
    End_If
    mov edi D$CodeListPtr | stosb | inc D$CodeListPtr
;;
    ifnot op1 'C',  L1>
        mov al 02E | jmp L9>
L1: ifnot op1 'S', L1>
        mov al 036 | jmp L9>
L1: ifnot op1 'D', L1>
        mov al 03E | jmp L9>
L1: ifnot op1 'E', L1>
        mov al 026 | jmp L9>
L1: ifnot op1 'F', L1>
        mov al 064 | jmp L9>
L1: On op1 <> 'G', error D$NotSegmentPtr
        mov al 065
L9: mov edi D$CodeListPtr | stosb | inc D$CodeListPtr
ret
 __________________________________________________________________________________________

;;
 Example of ClearSOP job: when called, esi point to  ':'

                  |MOV CS:D$EBX 1|
          new esi>>>>>^  ^<<<<<<< old esi > new edi


 after std, lodsb and stosb esi (new line start) point to the first letter of mnemonic:

                  |MOVMOV D$EBX 1|
                      ^<<<<< edi > last new esi  >>> last new LineStart
;;
 __________________________________________________________________________________________

ClearSOP:                   ; esi > ':' sign  >>>  '.xS:'  (this point is a space)
    push edi
        mov edi esi | sub esi 3
        std
L0:         lodsb | cmp al EOI | jbe L9>
                    cmp al colonSign | je L9> ; To hold Lines with 'head Labels'.
            stosb | jmp L0<
L9:     cld
        mov esi edi | inc esi       ; esi > new start of instruction
        mov D$LineStart esi
    pop edi
ret

StoreSOP:
    push esi
L0:     lodsb | cmp al EOI | jbe L9>
        cmp al ColonSign | jne L0<  ; no possible confusion:
            call WriteSOP           ; labels have been treated before
            call ClearSOP
        pop eax                     ; scratch old esi
        push esi                    ; (re)save new esi
L9: pop esi
ret

 _______________________________________________________________________________________
 _______________________________________________________________________________________

Prefix:
    mov edi D$CodeListPtr,  esi D$LineStart
L0: call Store8chars
    ifnot op1 'R', L6>
      ifnot op2 'E', L9>>
        ifnot op3 'P', L9>>
          cmp op4 Separators | ja L2>                                   ; REP
            mov B$edi 0F3 | add esi 4 | inc edi | jmp L0<
L2:       cmp op5 Separators | ja L4>
            cmp op4 'E' | je L3>
            ifnot op4 'Z', L9>
L3:           mov B$edi 0F3 | add esi 5 | inc edi | jmp L0<             ; REPE/REPZ
L4:       ifnot op4 'N', L9>
            cmp op6 Separators | ja L9>
              cmp op5 'E' | je L5>
              ifnot op5 'Z', L9>
L5:             mov B$edi 0F2 | add esi 6 | inc edi | jmp L0<           ; REPNE/REPNZ
L6: ifnot op1 'U', L6>
      ifnot op2 'T', L9>
        ifnot op3 'J', L9>
            mov B$esi+3 '_' | jmp L9>
L6: ifnot op1 'L', L9>
      ifnot op2 'T', L6>
        ifnot op3 'J', L9>
            mov B$esi+3 '_' | jmp L9>
L6:   ifnot op2 'O', L9>
        ifnot op3 'C', L9>
          ifnot op4 'K' L9>
            cmp op5 Separators | ja L9>
              call CheckLockInstruction
              mov B$LockInstruction &TRUE
              mov B$edi 0F0 | add esi, 5 | inc edi | jmp L0<<            ; LOCK
L9: On esi = D$LineStart,  ret                                 ; nothing done > exit
      On B$esi-1 <= EOI,  dec esi
      mov D$LineStart esi,  D$CodeListPtr edi
ret


LockInstructionError: mov B$LockInstruction &FALSE | error D$LockErrorPtr


CheckLockMem:
    mov B$LockInstruction &FALSE

    If B$FirstGender <> mem
        On B$SecondGender <> mem, error D$LockMemErrorPtr
    End_If
ret

;;
  Edi Points to the next Member of the Instruction.
  
  The Instruction can only be ADD, ADC, AND, BTC, BTR, BTS, CMPXCHG, CMPXCH8B, DEC,
  INC, NEG, NOT, OR, SBB, SUB, XADD, XCHG, or XOR
;;
CheckLockInstruction:
  push esi
  add esi 5
  ; ADD, ADC, AND:
    ...If B$esi = 'A'
        .If B$esi+1 = 'D'
            If B$esi+2 = 'D'           ; ADD
                ;
            Else_If B$esi+2 = 'C'      ; ADC
                ;
            Else
                jmp LockInstructionError
            End_If

            On B$esi+3 <> Space, jmp LockInstructionError

        .Else_If B$esi+1 = 'N'
            If B$esi+2 = 'D'           ; AND
                On B$esi+3 <> Space, jmp LockInstructionError
            Else
                jmp LockInstructionError
            End_If

        .Else
            jmp LockInstructionError
        .End_If

  ; BTC, BTR, BTS:
    ...Else_If B$esi = 'B'
        .If B$esi+1 = 'T'
            If B$esi+2 = 'C'
                On B$esi+3 <> Space, jmp LockInstructionError
            Else_If B$esi+2 = 'R'
                On B$esi+3 <> Space, jmp LockInstructionError
            Else_If B$esi+2 = 'S'
                On B$esi+3 <> Space, jmp LockInstructionError
            Else
                jmp LockInstructionError
            End_If

        .Else
            jmp LockInstructionError

        .End_If

  ; DEC
    ...Else_If W$esi = 'DE'
        If B$esi+2 = 'C'
            On B$esi+3 <> Space, jmp LockInstructionError
        Else
            jmp LockInstructionError
        End_If

  ; INC, NEG, NOT, OR, SBB
    ...Else_If W$esi = 'IN'
        If B$esi+2 = 'C'
            On B$esi+3 <> Space, jmp LockInstructionError
        Else
            jmp LockInstructionError
        End_If

    ...Else_If W$esi = 'NE'
        If B$esi+2 = 'G'
            On B$esi+3 <> Space, jmp LockInstructionError
        Else
            jmp LockInstructionError
        End_If

    ...Else_If W$esi = 'NO'
        If B$esi+2 = 'T'
            On B$esi+3 <> Space, jmp LockInstructionError
        Else
            jmp LockInstructionError
        End_If

    ...Else_If W$esi = 'OR'
        On B$esi+3 <> Space, jmp LockInstructionError

    ...Else_If W$esi = 'SB'
        If B$esi+2 = 'B'
            On B$esi+3 <> Space, jmp LockInstructionError
        Else
            jmp LockInstructionError
        End_If
  ; SUB, XADD, XCHG, or XOR
    ...Else_If W$esi = 'SU'
        If B$esi+2 = 'B'
            On B$esi+3 <> Space, jmp LockInstructionError
        Else
            jmp LockInstructionError
        End_If

    ...Else_If D$esi = 'XADD'
        On B$esi+4 <> Space, jmp LockInstructionError

    ...Else_If D$esi = 'XCHG'
        On B$esi+4 <> Space, jmp LockInstructionError

    ...Else_If W$esi = 'XO'
        If B$esi+2 = 'R'
            On B$esi+3 <> Space, jmp LockInstructionError
        Else
            jmp LockInstructionError
        End_If

  ; CMPXCHG, CMPXCHG8B:
    ...Else_If D$esi = 'CMPX'
        ..If W$esi+4 = 'CH'
            .If B$esi+6 = 'G'
                If B$esi+7 = Space
                    ;
                Else_If W$esi+7 = '8B'
                    On B$esi+9 <> Space, jmp LockInstructionError
                Else
                    jmp LockInstructionError
                End_If
            .Else
                jmp LockInstructionError
            .End_If
        ..Else
            jmp LockInstructionError
        ..End_If

    ...Else
        jmp LockInstructionError

    ...End_If

    pop esi
ret

 _________________________________________________________________________________________
 _________________________________________________________________________________________
;;
 When all encoding job is done, we now fill label evocation in code with label adresses
 stored in LabelList. We create a .reloc section if wanted (DLLs).
;;

[RelocPage: ?    RelocSectionSize: ?    FileAlignedRelocationSize: ?]
[StartOfCodeSection: 01000  StartOfDataSection: 02000] ; redefined any case after encoding

[LastUpSearchLabel: ?]

SearchLocalLabelUp:                     ; EDI >>> LabelList+3 / EDX >>> end of LabelList
L0: push esi, ecx, ebx                  ; this ESI points to CodeRef <<<<<< ESI >>>>>>
L1:   lodsb                             ; jmp over name in Coderef
      cmp al EOI | ja L1<
        lodsb                           ; strip one '|' ('L1<|..' turn previously 'L1||..')
        On B$LongRelative = &TRUE, lodsb ; idem for long > 'L1>>|'  > 'L1|||'
        lodsd                           ; local label evocation offset in EAX
        and eax 07FFFFFFF   ; 0111111111111111B strip relative flag from offset (if any)
        mov ecx eax
        lodsd | mov D$StatementsCounter eax
        mov esi edi         ; switch ESI to LabelList    <<<<<< ESI >>>>>>
        On D$LastUpSearchLabel > 0, mov esi D$LastUpSearchLabel
; ESI > start of first name in LabelList. We now search in LabelList a fitting adress
; by comparison with evocation offset stored in ECX: search for a neighbour label
; located after evocation and set EDI to previous one's end

L2:   mov ebx esi                       ; save start of LabelList name
L3:   lodsb                             ; jmp over name in LabelList
        cmp esi edx | jae L5>           ; reach end of LabelList? (EDX = Max)
        cmp al EOI | ja L3<
        lodsd                           ; read an offset in LabelList
        test B$esi CodeLabelFlag | je L4>
        cmp eax ecx | ja L5>            ; is it about the same offset than the Coderef one?
L4:     lodsb                           ; jump over flag byte
        lodsb                           ; jmp over '|'
      jmp L2<
                                        ;          |PREVIOUSNAME|Dword byte|NAME|
                                        ;                      ^ <<<<<<<<  ^
L5: sub ebx 8 | mov edi ebx             ; set EDI > end of previous LabelList name
    mov D$LastUpSearchLabel ebx         ; This Value saves a lot of Search tim!!!
    pop ebx, ecx, esi                   ; ESI back to CodeRef     <<<<<<< SI >>>>>>
    inc esi                             ; For 'L1' label, ESI was at 'L'. Now, ready for
                                                                  ; backward search
    std                                 ; ready to check backward

    align 32

L6: push esi ecx
      repe cmpsb                 ;  cmp ESI (CodeRef) to EDI (LabelList) until different
      je L9>                            ;  > found
      cmp B$edi+1 EOI | jbe L7>         ; case of LabelList name shorter than CodeRef's one
      mov ecx 0FF,  al EOI | repne scasb  ; longer: LabelList Di ptr > after next '|'
L7:   sub edi 6                           ;          |PREVIOUSNAME|Dword byte|NAME|
                                          ;                      ^ <<<<<<< ^
    pop ecx, esi
    On edi <= D$LabelList, error D$UnknownSymbolPtr esi      ; (we are searching upward)
    jmp L6<

L9: cld                                  ; ESI, EDI > start of identical found label name
    pop ecx esi                          ; ESI > end of name
    On B$LongRelative = &TRUE,  inc esi   ; strip additionnal '|' (old '<')
    add esi 3                            ; ESI > Dword offset of code evocation
    add edi 5                            ; EDI > Dword offset of code or data label
ret


[LastDownSearchLabel: ?]

SearchLocalLabelDown:
L0: push esi, ecx, ebx
L1:   lodsb                             ; jmp over name in Coderef
        cmp al EOI | jne L1<
        lodsb                           ; stip one '|' ('L1>|..' turn previously 'L1||..')
        On B$LongRelative = &TRUE,  lodsb
        lodsd                           ; local label evocation offset in eax
        test eax RelativeFlag | jz L2>
          and eax 00_01111111_11111111_11111111_11111111   ;07FFFFFFF   ; strip flag
L2:   mov ecx eax
      lodsd | mov D$StatementsCounter eax | mov esi edi
      On D$LastDownSearchLabel > 0, mov esi D$LastDownSearchLabel
L3:   mov ebx esi                       ; save start of LabelList name
L4:   lodsb                             ; jmp over name in LabelList
        cmp esi edx | jae L7>           ; reach end of LabelList? (EDX = Max)
        cmp al EOI | ja L4<
        lodsd
        test B$esi CodeLabelFlag | je L5>
          cmp eax ecx | jae L6>         ; is it about the same offset?
L5:     lodsb                           ; jump over flag byte
        lodsb                           ; jmp over '|'
      jmp L3<
L6: mov edi ebx                         ; restore start of LabelList name in DI
    mov D$LastDownSearchLabel ebx       ; This Value saves lot of search time!!!
    pop ebx ecx esi           ; edi > First label name's letter with possible adress
    call SearchRegularLabel
    inc esi                             ; strip '>' for short jump
    On B$LongRelative = &TRUE,  inc esi  ; strip next '>' if long jump
ret

L7: pop ebx ecx esi
    error D$UnknownSymbolPtr esi


; when called, ESI > start of a label name in CodeRef, ECX lenght of this name
; EDI set to >  LabelList + 5  by FillCodeSymbols (start of first label name in LabelList)

SearchRegularLabel:
    mov al EOI
L0: push esi ecx
        repe cmpsb              ;  cmp esi (CodeRef/DataRef) to edi (LabelList) until different
        je L8>                  ;  > found
            cmp B$edi-1 al | jbe L3>      ; case of LabelList name shorter than CodeRef's one
            mov ecx 0FF | repne scasb     ; longer: LabelList edi ptr > after next '|'
L3:         add edi 6                                 ; |LABELNAME|dword FlagByte|NEXTNAME
                                                    ;        EDI ^ >>>>>>>>     ^
            If edi >= edx                       ; edx = LabelList Max.
                pop ecx, esi
                error D$UnknownSymbolPtr esi
            end_if
    pop ecx, esi | jmp L0<

L8: cmp B$Relative &TRUE | je L9>           ; if comming from 'SearchLocalLabeldown', OK
      test D$esi RelativeFlag | jz L9>           ; if not, possible relative:
        mov D$Relative &TRUE,  B$LongRelative &TRUE     ; this is for 'JMP label'
L9: pop eax eax             ; if here, found: dummy stack restore. edi > code adress dWord
    ret


SearchSortedRegularLabel:
;;
    dec ecx
    If D$LabelsPointersBySizes+ecx*4 <> 0
        mov edi D$LabelsPointersBySizes+ecx*4
    Else
        error UnknownSymbol esi
    End_If
    inc ecx | mov al EOI
    

L0: push esi ecx
        repe cmpsb              ;  cmp esi (CodeRef/DataRef) to edi (LabelList) until different
        je L8>                  ;  > found
            cmp B$edi-1 al | jbe L3>      ; case of LabelList name shorter than CodeRef's one
            mov ecx 0FF | repne scasb     ; longer: LabelList edi ptr > after next '|'
L3:         add edi 6                             ; |LABELNAME|dword FlagByte|NEXTNAME
                                                  ;        EDI ^ >>>>>>>>     ^
            If edi >= edx                       ; edx = LabelList Max.
                pop ecx, esi
                error UnknownSymbol esi
            End_if
    pop ecx, esi | jmp L0<
;;

L8: call GetFromQwordCheckSum esi, D$LabelList, D$LabelListSize, CheckSumsRecords;LabelListLimit

    If eax = 0
        push D$esi
            pushad
                call IsItAreg | On eax <> 0, error D$UnexpectedRegPtr, esi
            popad
        pop D$esi
        error D$UnknownSymbolPtr, esi
    Else
        While B$eax > LowSigns | inc eax | inc esi | End_While | inc eax | inc esi
        mov edi eax, ecx 0
    End_If

L8: cmp B$Relative &TRUE | je L9>           ; if comming from 'SearchLocalLabeldown', OK
        test D$esi RelativeFlag | jz L9>           ; if not, possible relative:
            mov D$Relative &TRUE,  B$LongRelative &TRUE     ; this is for 'JMP label'

L9: ret


; construction of relocation table. called by FillDataSymbols routine when an uncomputed
; adress is found. EDI > code offset of an evocation.

[CodeOrData: ?]

StoreApiReloc: ; NewSearchApiName PreparePeHeader
  ; eat 0FF found at esi, by 'FillCodeSymbols'
    inc esi | mov edi D$esi | add esi 5

StoreReloc: ; 'RelocComments'
    push eax, ebx, ecx, edi

      mov eax edi
      sub eax D$CodeOrData | and eax PageMask ;| add eax PageSize
     ; cmp eax D$RelocPage | je L3>
      cmp eax 01000 | jb L3>
     ; if in the same page of code, just write (>L3). if not:
     ; writing of reloc page header. Each section begins by a header of two Dwords.
     ; first one is the virtual adress; exemple, 01000 if begins at 00401000.
     ; second one is the total number of octets of the section.
      add D$CodeOrData 01000
      push eax, edi
        mov eax 0 | mov edi D$RelocationPtr
L1:     test D$RelocationPtr 0011 | jz L2>                   ; align on Dword boudary
          stosw                                              ; fill with zeros
          add D$RelocationPtr 2 | add D$RelocSectionSize 2

L2:     mov ebx D$RelocationPtr | sub ebx D$RelocSectionSize | add ebx 4
        mov eax D$RelocSectionSize | mov D$ebx eax     ; set second dWord to section size

        add D$RelocPage PageSize | mov eax D$RelocPage | stosd
        add edi 4 | mov D$RelocationPtr edi | mov D$RelocSectionSize 8
      pop edi, eax

L3:   mov eax edi | sub eax D$CodeOrData | and eax 0FFF | add eax 03000  ; 03000, RelocTypeFlag
      mov edi D$RelocationPtr | stosw

      add D$RelocSectionSize 2 | mov D$RelocationPtr edi
    pop edi, ecx, ebx, eax
ret
 ________________________________________________________________________________________
;;
 Filling code label evocations (set to zeros at coding time, fill when coding is over)

 > esi points to label name in CodeRef (fix)
 > edi points to label name in LabelList (moveable)
 ecx = lenght of researched name (count from CodeRef)

 True labels adresses writing in generated code. See full comments down there
 about the tables used in this deal
 esi > CodeRef  ebx = CodeRef End     edi > LabelList  edx = LabelList End
 The job is difficult enough: it may be about:
 uncomputed code or data references,
 computed (+/-) jumps or calls either short (one byte) or long (four bytes)
 Values are turned RVA with 'CodeAjust' an 'DataAjust' set by 'InitRelocation'
;;
 ________________________________________________________________________________________

[BadShortDisplacement: 0 #4]

ErrorShortDisUp:
    neg eax | sub eax 127
    If eax > 1
        mov ebx {'Bytes Up', 0}
    Else
        mov ebx {'Byte Up', 0}
    End_If

    jmp L1>

ErrorShortDisDown:
    sub eax 080
    If eax > 1
        mov ebx {'Bytes Down', 0}
    Else
        mov ebx {'Byte Down', 0}
    End_If

L1: ;error D$ShortDisPtr

    CustomError D$ShortDisPtr, '#1', 'Int', eax,
                               '#2', 'Str', ebx

    mov B$ErrorLevel 2 | error TrashString

    ;mov ebx eax | mov B$ErrorLevel 12 | error D$ShortDisPtr

[ApplyShortenJump: ?]

FillCodeSymbols:
    mov eax D$CodeRef | add eax 5
    On D$CodeRefPtr = eax,  ret                 ; if no symbol at all (???!!!)
    mov edx D$LabelList | mov esi edx | lodsd   ; len of LabelList (-1) > EAX > EDX
    add edx eax | dec edx                       ; last octet of LabelList table (edx=edi max)
    mov ebx D$CodeRef | mov esi ebx | lodsd     ; len of CodeRef (-1) > EAX > EBX
    add ebx eax | dec ebx                       ; last octet of CodeRef table (ebx=esi max)
    mov esi D$CodeRef | add esi 5               ; (+5) > jmp over len and '|'

L0: mov edi D$LabelList | add edi 5

    mov B$ApplyShortenJump &FALSE
;;
 For Api calls relocations, the 'EncodeLines' does it directely (> 'NewSearchApiName'): 
 The 'CodeRef' Record for such cases is simply:
 |0FF dWordCodeAddress|. This is done by 'NewSearchApiName' only in case of:
 > If D$SavingExtension = '.DLL'
 Again, The record is irregular: 0FF, 1 dWord, EOI, as there is nothing else to be done
 with this, out of the DLL relocations building:
;;
    If B$esi = 0FF
        call StoreApiReloc | cmp esi ebx | jb L0<
        ret
    End_If

    push esi
      mov ecx 0
L1:   lodsb
        inc ecx                                 ; simple lenght counter of Code symbolics'
        cmp al EOI | ja L1<                     ; lenghts, in CodeRef, including separator
        lodsd | lodsd | mov D$StatementsCounter eax
    pop esi                       ; when encoding 'Relative' is either 0 or high bit flag
    mov D$Relative &FALSE                        ; now on, either true or false
      mov ah B$esi,  al B$esi+1
      cmp ah 'A' | jb S9>>
        cmp ah 'Z' | ja S9>>
          cmp al '0' | jb S9>>
            cmp al '9' | ja S9>>                 ; is it a local label evocation?

            .If B$esi+2 = '>'
                mov D$Relative &TRUE
                If B$esi+3 = '>'
                    mov B$LongRelative &TRUE
                Else_If B$esi+3 = '.'
                    mov B$LongRelative &TRUE | mov B$esi+3 '>'
                    mov B$ApplyShortenJump &TRUE
                Else_If B$esi+3 < Separators
                    mov B$LongRelative &FALSE
                Else
                    Error D$WhatIsThisPtr
                End_If

                mov B$esi+2 EOI | mov ecx 3 | call SearchLocalLabelDown

            .Else_If B$esi+2 = '<'
                mov D$Relative &TRUE
                If B$esi+3 = '<'
                    mov B$LongRelative &TRUE
                Else_If B$esi+3 = '.'
                    mov B$LongRelative &TRUE | mov B$esi+3 '<'
                    mov B$ApplyShortenJump &TRUE
                Else_If B$esi+3 < Separators
                    mov B$LongRelative &FALSE
                Else
                    Error D$WhatIsThisPtr
                End_If

                mov B$esi+2 EOI | mov ecx 3 | call SearchLocalLabelUp

            .Else
S9:             push edx
                    call SearchSortedRegularLabel
                pop edx

            .End_If
;;
  got here after label search up, down or regular (and found)
  edi points to a LabelList'symbol adress (code or data true adress of label)
  esi points to a Coderef evocation adress (code ... adress needing 'fill job')
  'add esi 9', 4 lines down here set this ptr on Coderef next label name (2 dWords + EOI)
;;
    mov eax D$edi                              ; true label adress in eax (EDI > LabelList)

    On B$ApplyShortenJump = &TRUE, mov B$LongRelative &FALSE

  ; write 'done' on LabelList flag byte:
    mov cl B$edi+4 | or B$edi+4 DoneFlag
    mov edi D$esi | add esi 9
  ; ESI > CodeRef offset of evocation > EDI

    ...If D$Relative = &TRUE
      ; no flag > uncomputed label adress: Strip flag (computed signed displacement);
        and edi 07FFFFFFF | sub eax edi
      ; no signed displacement?
        .If B$LongRelative = &FALSE
            test eax dWordHighBit | jz L6>
          ; -127 (0FFFF_FF80 = -128) ; short negative value:
          ; -128 (-1) (limit for signed negative byte)
            On eax < 0FFFF_FF81,  jmp ErrorShortDisUp
                jmp L7>

L6:         On eax > 080, jmp ErrorShortDisDown    ; short positive value > 07F + 1
                                                    ; +127 (limit for signed positive byte)
L7:         sub eax 1 | add B$edi al | cmp esi ebx | jb L0<<     ; store on one byte
            ret

        .Else
            ;On B$ProfilerFlag = &TRUE, call TimingCalls  ; removed the profiler completelly. We already have a profile library for RosAsm called Codetune

L8:         sub eax 4 | add D$edi eax | cmp esi ebx | jb L0<<       ; store on 4 bytes
            ret      ; why ADD and not MOV: exemple: 'ADC ebx MyLabel+2' > '2' previously stored
                ; 'sub ax, 4'  is to jump over storage bytes (L7: idem for one byte storage)
        .End_If
    ...End_If

L9: If D$SavingExtension = '.DLL'
        call StoreReloc
    Else_If D$SavingExtension = '.SYS'
        call StoreReloc
    End_If

    If cl < CodeLabelFlag
        add eax D$DataAjust         ; 2 >>> data / 3 >>> data+done
    Else
        add eax D$CodeAjust         ; 4 >>> code / 5 >>> code+done
    End_If

    add D$edi eax                                   ; store on 4 bytes (uncomputed)
    cmp esi ebx | jb L0<<
ret

 ________________________________________________________________________________________
;
; Filling empty rooms left in Data section (same comments as upper ones)
 ________________________________________________________________________________________

Proc FillDataSymbols:

    mov eax D$DataRef | add eax 5
    On D$DataRefPtr = eax,  ExitP                 ; if no symbol at all
   ; mov edx D$PlainLabelList | mov esi edx | lodsd   ; len of LabelList (-1) > EAX > EDX

   ; add edx eax | dec edx                       ; last octet of LabelList table (edx=edi max)
    mov ebx D$DataRef | mov esi ebx | lodsd     ; len of DataRef (-1) > EAX > EBX
    add ebx eax | dec ebx                       ; last octet of DataRef table (ebx=esi max)
    mov esi D$DataRef | add esi 5               ; (+5) > jmp over len and '|'

L0: ;mov edi D$PlainLabelList | add edi 5
    push esi
        mov ecx 0
L1:     lodsb
            inc ecx                                 ; simple lenght counter of Code symbolics'
            cmp al EOI | ja L1<                     ; lenghts, in DataRef, including separator
            lodsd | mov D$DataFillPtr eax           ; doublon de DataListPtr
            lodsd | mov D$bracketCounter eax
            lodsb | mov B$DataSign al
            lodsb | mov D$DataRefPtr esi            ; strip lasting EOI
    pop esi

    call SearchSortedRegularLabel | mov eax D$edi | mov cl B$edi+4

    cmp cl CodeLabelFlag | jb D1>               ; 'jb' because:
        add eax D$CodeAjust | jmp D2>                 ; 2 > data / 3 > data+done
D1:     add eax D$DataAjust                           ; 4 > code / 5 > code+done
D2:     or B$edi+4 DoneFlag

D2: On B$DataSign = &TRUE, neg eax | mov edi D$DataFillPtr | add D$edi eax

    If D$SavingExtension = '.DLL'
        call StoreReloc
    Else_If D$SavingExtension = '.SYS'
        call StoreReloc
    End_If

    mov esi D$DataRefPtr | cmp esi ebx | jb L0<<
  ;ret
EndP

[DataFillPtr: ?  DataAjust: ?  CodeAjust: ?]

Proc SetCodeAdjust:
    Argument @pUserStubData, @Base
    Uses esi

    mov esi D@pUserStubData
    mov eax D@Base | add eax D$esi+UserStubData.uBaseOfDataDis | sub eax D$Datalist | mov D$DataAjust eax
    mov eax D@Base | add eax D$esi+UserStubData.uBaseOfCodeDis | sub eax D$Codelist
                     sub eax D$esi+UserStubData.uStartOfCodeDis | mov D$CodeAjust eax

EndP

Proc InitRelocationForData:
    Uses edi, eax
;    push edi eax

    If D$SavingExtension = '.SYS'
        call SetCodeAdjust UserStubData, DRIVERDEFAULT
    Else_If D$SavingExtension = '.DLL'
        call SetCodeAdjust UserStubData, D$LinkerDllDefault
    Else
        call SetCodeAdjust UserStubData, LINKERDEFAULT
    End_If

    mov edi D$RelocationPtr

    mov eax D$UserStubData.uBaseOfImport | add eax D$UserStubData.ImportTrueSize | Align_On 01000 eax

    If B$NoResources = &FALSE
        add eax D$UserStubData.uRsrcSize | Align_On 01000 eax
    End_If

    mov D$RelocPage eax | stosd

    mov eax 0 | stosd
    mov D$RelocationPtr edi | mov D$RelocSectionSize 8

 ;   pop eax edi
;ret
EndP



Proc InitRelocationForCode:
    Arguments @pUserStubData
    Uses edi, eax, esi
    ;push edi eax

    mov esi D@pUserStubData
    mov edi D$RelocationPtr
    mov eax D$esi+UserStubData.uBaseOfImportDis | add eax D$esi+UserStubData.ImportTrueSizeDis | Align_On PAGESIZE eax
    If B$NoResources = &FALSE
        add eax D$esi+UserStubData.uRsrcSizeDis | Align_On PAGESIZE eax
    End_If
    ;add eax D$uDataSize | Align_On PAGESIZE eax
    mov eax D$esi+UserStubData.uBaseOfCodeDis
    mov D$RelocPage eax | stosd
    mov eax 0 | stosd
    mov D$RelocationPtr edi | mov D$RelocSectionSize 8
    ;pop eax edi
;ret
EndP


Proc CloseRelocation:
    mov eax 0 | mov edi D$RelocationPtr

L1: test D$RelocationPtr 0011 | jz L2>              ; align on Dword boudary
        stosb                                       ; fill with zeros
        inc D$RelocationPtr | inc D$RelocSectionSize
        jmp L1<

L2: mov ebx D$RelocationPtr | sub ebx D$RelocSectionSize | add ebx, 4
    mov eax D$RelocSectionSize | mov D$ebx eax      ; set second dword to section size
;ret
EndP

RelocComments:
;;
 Relocation Section looks like this, for example:

 D$ 02000  ; RVA (Liker Default is to be added to this by the Loader).
 D$ 034    ; Aligned number of Bytes in the coming Chunk (including upper 8 Bytes+Alignement)
 W$ 03004 03010 03058 ....
 ; the chunk is aligned on dWord with zero padding if needed.
 D$ 03000  ; Next chunk header
 ....

 Even the last Chunk must be aligned and the number of bytes in this last Chunk Header
 holds it too.
;;

[BigFirstTick: ?  BickTickCount: ?]

Proc BuildRelocationAndFillSymbols:                      ; >>> StoreReloc <<<

    call InitRelocationForData
    mov B$ErrorLevel 3
    move D$CodeOrData D$DataList
    call BuildPlainLabelList

    ; Left for viewing the List of Labels, the Debugger, ...
    call SortPlainLabelList

    call FillDataSymbols

    call CloseRelocation
    If D$RelocSectionSize = 8                   ; Case of no relocation
        sub D$RelocationPtr 8                   ; wanted in Data
    End_If

    call InitRelocationForCode UserStubData
    mov B$ErrorLevel 2
    mov D$LastDownSearchLabel 0, D$LastUpSearchLabel 0
    move D$CodeOrData D$DataList
    mov eax D$UserStubData.uDataSize | Align_On 0200 eax | add D$CodeOrData eax

    call FillCodeSymbols
    call CloseRelocation

  ; Reuse 'RelocSectionSize' to hold what it says, as a whole for headers values:
    mov eax D$RelocationPtr | sub eax D$Relocation | mov D$RelocSectionSize eax
    Align_On 0200 eax | mov D$FileAlignedRelocationSize eax

EndP

SortPlainLabelList:
    mov eax D$PlainLabelList, eax D$eax

    push eax
        add eax 4
        call 'RosMem.VMemAlloc' SortTempoMemory, eax
    pop ecx
    push ecx
        mov edi D$SortTempoMemory, esi D$PlainLabelList
        shr ecx 2 | inc ecx | rep movsd

        move D$SortSource D$SortTempoMemory | add D$SortSource 5
        move D$SortDestination D$PlainLabelList | add D$SortDestination 5

        mov D$SortStringNumber 0 | mov esi D$SortDestination

L0:     lodsb | cmp al EOI | jne L0<
        add esi 6
        inc D$SortStringNumber
        cmp esi D$EndOfPlainLabelList | jb L0<

    pop ecx

    call SortLabelStringsBySize

    call 'RosMem.VMemFree' D$SortTempoMemory | mov D$SortTempoMemory 0
L9: ret


SortLabelStringsBySize:
    mov edi LabelsPointersBySizes, eax 0, ecx 100 | rep stosd

    mov edi D$SortDestination, edx 1

L0: mov esi D$SortSource, ecx D$SortStringNumber, B$SortBySizeOver &TRUE

; There is something wrong in this: If i state 'While B$esi <> EOI' instead of
; 'While B$esi > EOI', it doesn't work. It should, and there is no reason for what
; D$esi could be = 0 (this is to say after the end of the Table -i suppose...)...

L1:     lodsb
        .If al = 0FF        ; Done
            While B$esi > EOI | inc esi | End_While
            add esi 7

        .Else
            push ecx
                mov eax esi, ecx 1
                While B$eax > EOI | inc ecx | inc eax | End_While
                If ecx = edx
                    mov al B$esi-1, B$esi-1 0FF
                    On D$LabelsPointersBySizes+edx*4 = 0,
                        mov D$LabelsPointersBySizes+edx*4 edi
                    stosb
                    dec ecx | jecxz L2>
                        rep movsb
L2:                 movsb  ; |
                    movsd  ; Ptr
                    movsb  ; Flag
                    movsb  ; |

                Else
                    lea esi D$eax+7
                End_If

            pop ecx
            mov B$SortBySizeOver &FALSE
        .End_If
    loop L1<

    inc edx | cmp B$SortBySizeOver &FALSE | je L0<<
ret

;;
 When searching Labels for filling Data Sybols, we do not need Meaningless Local
 Labels. So, we can build a List without them to make FillDataSymbols faster (No
 use sorting the list, as all Label are supposed to be found. If not error later):
 The 'PlainLabelList' Table is: ...|Name|Ptr Flag|Name....
                                        ...... .  ..
                                        1 4   1  1

    PlainLabelList Structure is the same as in LabelList explined in InitIndex1

    It is, in fact:
    [PlainLabelList:
     PlainLabelList.Size: D$ 0 ; Size of label list as found in FixTableSizes
     PlainLabelList.Separator: B$ 0] ; Token separator. EOI found on label list
    
    ; immediatelly followed a array of Structure  as found in StoreCodeLabel

    [PlainLabelList.Name: B$ "guga", EOI ; String name ending with a EOI instead of zero
     PlainLabeloffset: D$ 0 ; offset of the label
     PlainFlagType: B$ 0 ; CodeLabelFlag, DataLabelFlag, DoneFlag
     PlainLabelEnding: B$ EOI ; Ending value marker for our array

    StoreCodeLabel
    BuildPlainLabelList

;;

[PlainLabelList: ?    EndOfPlainLabelList: ?]


[PlainLabelList.LenDis 0
 PlainLabelList.SeparatorDis 4]

[Size_Of_PlainLabelList 5]

[PlainLabelArray.offsetDis 0 ; offset of the label
 PlainLabelArray.FlagTypeDis 4 ; CodeLabelFlag, DataLabelFlag, DoneFlag
 PlainLabelArray.EndingDis 5]; Ending value marker for our array

[Size_Of_PlainLabelArray 6]

[Size_Of_ShortLabel 9]

BuildPlainLabelList:
    mov eax D$LabelList, eax D$eax | inc eax

    call 'RosMem.VMemAlloc' PlainLabelList, eax

    mov edx D$LabelList | add edx D$edx+LabelList.LenDis ; edx = end of LabelLisst structure (including th arrays)
    mov edi D$PlainLabelList | add edi Size_Of_PlainLabelList ; start of the arraay of PlainLabelList structures
    mov esi D$LabelList | add esi Size_Of_LabelList

    .While esi < edx

        ; Bypass short labels
        .If_And B$esi+2 = EOI, B$esi => 'A', B$esi <= '|', B$esi+1 >= '0', B$esi+1 <= '9'
            add esi Size_Of_ShortLabel
        .Else

            While B$esi <> EOI
                movsb
            End_While

            movsb   ; |
            movsd   ; Ptr
            movsb   ; Flag
            movsb   ; |

        .End_If
;;
        cmp B$esi+2 EOI | jne L1>
            cmp B$esi 'A' | jb L1>
            cmp B$esi 'Z' | ja L1>
                cmp B$esi+1 '0' | jb L1>
                cmp B$esi+1 '9' | ja L1>
                    ; |L0|dWord Byte| >>> 9
                    add esi 9 | jmp L2>

L1:     While B$esi <> EOI
            movsb
        End_While

        movsb   ; |
        movsd   ; Ptr
        movsb   ; Flag
        movsb   ; |
L2:
;;
    .End_While

    mov eax edi | mov D$EndOfPlainLabelList eax | sub eax D$PlainLabelList
    mov edi D$PlainLabelList | stosd | mov al EOI | stosb
ret

 _______________________________________________________________________________________


Proc FixTableSizes:

    mov eax D$CodeListPtr | Align_on (PAGESIZE/8) eax ; Align_On 512 eax
    mov edi D$CodeList | sub eax edi | mov D$LenOfCode eax

    mov eax D$CodeRefPtr   | mov edi D$CodeRef  | sub eax edi  | stosd

    mov eax D$DataRefPtr   | mov edi D$DataRef  | sub eax edi  | stosd

   ; mov eax D$DataListPtr  | mov edi D$DataList  | sub eax edi | stosd ; no need ???...
    mov eax D$LabelListPtr | mov edi D$LabelList | sub eax edi | stosd

    mov eax D$StartOfCodeSection | add eax D$LenOfCode
    and eax (0-256);0FFFFFF00 = (0-(PAGESIZE/16))

    ; below we can simply write it as: add eax (((PAGESIZE*PAGESIZE)/4)+PAGESIZE) ; 0401000
    add eax PAGESIZE | add eax 0400000 ; PAGESIZE
    mov D$StartOfDataSection eax
;;
    The small piece above can be rewritten as:
    
    mov eax D$StartOfCodeSection | add eax D$LenOfCode
    Align_on (PAGESIZE/16) eax
    add eax ((PAGESIZE/16)*((PAGESIZE*4)+1)) ; (x/16)*(4*x+1), where x = PAGESIZE
    mov D$StartOfDataSection eax
    
;;

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

Proc GetDirectory:
    Argument @Dir
    Uses ecx, edx

    call 'KERNEL32.GetCurrentDirectoryA' &MAXPATH, D@Dir

EndP
____________________________________________________________________________________________

Proc SetDirectory:
    Argument @Dir
    Uses ecx, edx

    mov eax D@Dir
    If D$eax <> 0
        call 'KERNEL32.SetCurrentDirectoryA' D@Dir
    End_If

EndP
____________________________________________________________________________________________





































































































