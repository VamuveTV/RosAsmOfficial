
;;

                               R O S A M   S O U R C E

_____________________________________________________________________________________________
_____________________________________________________________________________________________


 RosAsm: The Top Down Assembler for PE files. (Works for ReactOS, Windows and Wine)

 This program is free open source.

 First Author: René Tournois. He begun to work on SpAsm, the ancestor of RosAsm, in September 1998.

 Actual maintainer: Gustavo Trigueiros. Started to work in RosAsm, since 2003 aproximatelly

____________________________________________________________________________________________
____________________________________________________________________________________________

         Copyright (C) 1998/2016, Gustavo Trigueiros

         This program is free software; you can redistribute it and/or modify
         it under the terms of the GNU General Public License as published by
         the Free Software Foundation.

         This program is distributed in the hope that it will be useful,
         but WITHOUT ANY WARRANTY; without even the implied warranty of
         MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
         GNU General Public License included in B_U_Asm.exe for more details.

         You should have received a copy of the GNU General Public License
         along with this program; if not, write to the Free Software
         Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA
;;
____________________________________________________________________________________________
____________________________________________________________________________________________

Rules:

;;
  Developments rules for the volunteers contributing to RosAsm itself


  * In order to give the Source a bit of shape, it is wishable to apply a consistent
    writing Style, where each part would try to follow up, with a couple of rules.
    See an example of the actualy choosen Style with, 'CompactLabelListAndCodeRef':
    
    - Indent must be 4 Spaces.
    
    - The Text of the Multi-Lines Comments are two spaces away from the left margin.
    
    - Mono-Lines Comments start two Spaces before the next (or previous Statement).
      Never: Comment at the end of lines.
      A comment for the next Statement(s) end(s) with a column (":")
      A comment for the previous Statement ends with a "."
      Comments must be "english only".
      Comments start with a Space after the ";".
      
    - Old fashion vertical alignements of the Statements members: NEVER.
      
    - Symbolic Names: Never: "Routine_1", "Buffer", "Variable", and so on. Never,
      ever. The Symbols must be in the form of 'InitLabelListScanDwordPointer'
      (no '_', upper case for each leading char of a component), and should be as
      self-descriptive as possible. English required.
    
    - Equates must be UPPER_CASE. ['_' tolerated inside Equates when wishable for
      readability].
      
    - Separators: Make use of [F8] only. Avoid "---------" and friends.
    
    - There still exist users with a small screen and low resolution. So, the
      Source must not be too wide. 80 Chars is a good base.
      
    - For the same reasons as above, do not use anything like "MMX and above"
    
    - Verticaly, try to make your source optimal with the most proper usage
      of blank lines.
      
    - A multi-Instructions line should "make sense": Try to not group instructions
      which have completely different purposes, and to group the ones which concure
      to a given action, such as you could give it a kind of 'name', if you were
      making it a Routine.


  * Macros:
  
    - Do not implement your own Macros.
    
  
  * At top of your TITLE, we should found, at least:
  
    - The Name of the maintainer (yours).
      
    - The Date of the first release.
      
    - The Data of the actual release.
      
    - An organized list of the TITLE Routines. See an example at the top
      of the TITLE [Optimize], above 'InitShortenJmpsTable'.


  * For exchanging (updates) with the main maintainer:
  
    - For the TITLE you make a [Ctrl][S], and save your "MyTitle.asm". RosAsm is
      full featured for this. Sending a zip of RosAsm.exe is never necessary.
      
    - For Dialogs, make use of Binary Saving Format (Menu).
      
    - The zips of these Files are all that should be necessary for the updates.
      
    - When a new implementation requires to modify something in the main Source
      (branching, typically), this is the job of the main maintainer to do that.
  
  
  * Developments "property":

    At any given time, there can only be _one_ volunteer "touching" a TITLE.
    So, the very first step, before anything else, is about defining a new TITLE
    with the main maintainer. Once done, this TITLE is your "private area", and
    nobody else is allowed to touch it as long as you are the active maintainer.
    
    If two volunteers wish to work upon the same TITLE, the TITLE must be "splitted"
    to create "each one, each private room, each provate task", even if the two TITLEs
    will be merged, later. This simple method is very helpfull for defining "who does
    what".
;;
_____________________________________________________________________________________________
_____________________________________________________________________________________________

[DRAWLINELEN 92]    ; This is the number of '_' in a Line drawn by [Ctrl][_]
[UPPERCASEMASK 0DF] ; (not 020) applied on a Byte.

;;
 To modify the default font used by the [Print] feature, Right Click on >>>  CfgData.cbbuffer_LOGFONT  <<<
 and do what you can there. Be aware that specifying a font for a Printer under Win32
 is absolutely crazy; i won't help you... Welcome to the one who could rewrite this
 in RosAsm.
;;
____________________________________________________________________________________________
____________________________________________________________________________________________

; Displacements inside a 'SectionsHeaders': ; 'PeHeader'

[SECTION_NAME 0
 SECTION_RVASIZE 8
 SECTION_RVA 12
 SECTION_FILESIZE 16
 SECTION_FILEPOINTER 20

 SECTION_RELOC_PTR 24
 SECTION_LINES_NUMBER_PTR 28
 SECTION_RELOC_NUMBER 32
 SECTION_NUMBER_OF_LINES_NUMBER 34

 SECTION_FLAG 36

 SECTIONHEADERSIZE 40]
_____________________________________________________________________________________________
_____________________________________________________________________________________________

;;
 Used abreviations:

 EOI,      End Of Instruction
 meEOI,    Macro Expension EOI
 CR,       Carriage Returrn
 LF,       Line Feed
 ALEOD,    Api Lists End Of Data
 RVA,      Relative Virtual Adress
 Len,      Lenght

 Usual Tintel abreviations:

 SIB,      Scale_Base_Index Byte
 Mod/RM,   Mode and Register/Memory Byte
 tttnBits  condition encodage


 MLC       Multi-Lines Comments
;;

_____________________________________________________________________________________________
_____________________________________________________________________________________________

_____________________________________________________________________________________________
_____________________________________________________________________________________________

; Some basic System calls:

[PrintErrorCode | call 'KERNEL32.GetLastError' | hexprint eax]

 ________________________________________________________________________________________

; Messages:

; in: eax = string adress

Proc MessageBox:

    call 'USER32.MessageBoxA' D$hwnd, eax, D$ErrorMessageTitlePtr, &MB_SYSTEMMODAL

EndP
 ________________________________________________________________________________________

[HexprintString: '        h', 0]

HexPrn:
    mov ebx, eax | mov edi HexPrintString | add edi 7
    std
        mov ecx, 8
L1:     mov al bl | and al 0F | On al >= 0A, add al 7
        add al, '0' | stosb | shr ebx, 4 | loop L1
    cld
    call 'USER32.MessageBoxA' D$hwnd, HexPrintString, ErrorMessageTitle, &MB_SYSTEMMODAL
ret

[HexPrint | pushad | push #1 | pop eax | call hexprn | popad | #+1]
[ShowMe | pushad  | call 'USER32.MessageBoxA' D$hwnd, #1, argh, &MB_SYSTEMMODAL | popad]

____________________________________________________________________________________________
____________________________________________________________________________________________

____________________________________________________________________________________________
____________________________________________________________________________________________

;[NewMen: ?]

;;
[Surprise: U$ 048, 06F, 077, 020, 061, 072, 065, 020, 079, 06F, 075,
              020, 04D, 061, 073, 074, 065, 072, 020, 050, 064, 066,
              03F, 0
 SurpriseNchars: D$ 017]
;;

[TABLES_SECURITY 100]


; Tag Unicode Surprise
Proc ExtendTableMemory:
    Argument @pMem, @Pointer, @pNewSize
    Local @MemSize, @TmpMem, @NewMem, @Offset, @OldSize, @NewSize, @OldMem
    Uses ecx, edi, eax

    mov eax D@pMem
    On eax = 0, ExitP
    mov eax D$eax | mov D@OldMem eax
    On eax = 0, ExitP
    On D@pNewSize = 0, ExitP

    mov ecx D@Pointer
    .If ecx <> 0
        mov ecx D$ecx
        If ecx <> 0
            sub ecx eax
        End_If
    .End_If
    mov D@Offset ecx
    ; Get the actual Size, multiply by 2, and add the security:
    mov eax D@pNewSize | mov ecx D$eax | mov D@OldSize ecx
    shl ecx 1 | Align_On 4 ecx | mov D@NewSize ecx
    Align_On PAGESIZE ecx | add ecx PAGESIZE
    mov D@MemSize ecx

    lea eax D@TmpMem | mov D$eax 0
    call 'RosMem.VMemAlloc' eax, ecx
    On eax = 0, ExitP
    mov edi eax
    call 'RosMem.FastMemcpy' edi, D@OldMem, D@OldSize

    ; properly free old memory
    call 'RosMem.VMemFree' D@OldMem

    ; and Save the new Mem to the correct pointers. (We are simply exchanging them after freeing):
    mov eax D@pMem | mov D$eax edi

    If D@Pointer <> 0
        add edi D@Offset
        mov eax D@Pointer | mov D$eax edi
    End_If

    mov edi D@NewSize
    mov eax D@pNewSize | mov D$eax edi

EndP

____________________________________________________________________________________________
____________________________________________________________________________________________

; Enough for small Tables:

Proc BubbleSort:
    Arguments @Array, @Size ; In Bytes!
    Uses eax, ebx, ecx, edi

        mov edi D@Array, ecx D@Size | shr ecx 2 | jecxz L9>

L0:     lea ebx D$edi+ecx*4 | mov eax D$edi

L1:     sub ebx 4 | cmp eax D$ebx | jle L2>
            xchg eax D$ebx

L2:         cmp ebx edi | jne L1<

        stosd | loop L0<
L9:

EndP

____________________________________________________________________________________________
____________________________________________________________________________________________

Proc zStringsSort:
    Argument @Source, @Destination, @Number

        mov ecx D@Number, edi D@Destination

L0:     push ecx
            mov esi D@Source, ecx D@Number, edx 0, bl 0FF

L1:         lodsb

            .If al = 0FF
                ; nop
            .Else_If al < bl
                mov bl al | lea edx D$esi-1
            .Else_If al = bl
                push ebx
                    push edx, esi
                        While al = bl
                            lodsb | inc edx | mov bl B$edx
                            cmp al 0 | je L2>
                        End_While
L2:                 pop esi, edx
                    On al < bl, lea edx D$esi-1
                pop ebx
            .End_If

            While B$esi <> 0 | inc esi | End_While | inc esi | loop L1<

            If edx > 0
                mov esi edx
                While B$esi <> 0
                    movsb | mov B$esi-1 0FF
                End_While

                mov B$edi 0 | inc edi
            End_If

        pop ecx | dec ecx | cmp ecx 0 | ja L0<<
EndP

____________________________________________________________________________________________
____________________________________________________________________________________________

Proc WaitForUserAction:
    Arguments @hWndMain, @pMsg
    Uses ecx, edx, esi

    mov esi D@pMsg
    Do
        call 'USER32.PeekMessageA' esi, D@hWndMain, 0, 0FFFF, &PM_REMOVE ; &PM_QS_POSTMESSAGE &PM_QS_SENDMESSAGE
        If_Or D$esi+MSG.messageDis = &WM_LBUTTONUP, D$esi+MSG.messageDis = &WM_RBUTTONUP
            ExitP
        End_If
    Loop_Until D$esi+MSG.messageDis = &WM_KEYDOWN

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

[RosAsmFilesPath: ? #&MaxPath]
;;
 Retrieves the base directory path from a full RosAsm file path and stores it in the output buffer.
 The function copies the input path and truncates it at the last backslash ('\'), ensuring the output ends with '\'.

 Arguments:
   Input  - Pointer to the input full path string.
   Output - Pointer to the buffer where the base path will be stored.

 Returns:
   This function returns in eax the lenght of the copied string
 
    Example: Input "c:\RosAsm\Base\file.exe" -> Output "c:\RosAsm\Base\"
;;

Proc GetRosAsmFilesPath:
    Arguments @Input, @Output
    Uses edi

    mov edi D@Output
    C_call 'FastCRT.FormatStr' edi, {'%s' 0}, D@Input
    add edi eax
    While B$edi <> '\' | dec edi | End_While
    mov B$edi+1 0
    mov eax edi | sub eax D@Output | inc eax

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

;;
 Builds a new file path by appending a string to the base RosAsm directory path.
 First, it retrieves the base path using GetRosAsmFilesPath into a temporary buffer,
 then concatenates the additional text (e.g., a filename or wildcard) to the output buffer.

 Arguments:
   Input     - Pointer to the input full path string (used to extract the base path).
   Output    - Pointer to the buffer where the new path will be stored.
   pAppendTxt - Pointer to the string to append (e.g., filename or extension).

 Returns:
   This function returns in eax the lenght of the copied string

 Example: Input "c:\RosAsm\Base\file.exe", Append "IVT*.exe" -> Output "c:\RosAsm\Base\IVT*.exe"
;;

Proc AppendToRosAsmPath:
    Arguments @Input, @Output, @pAppendTxt
    Structure @TmpString 256, @TmpStringStartDis 0
    Uses edi

    call 'RosMem.ZeroMemory' D@TmpString, 256
    mov edi D@TmpString
    call GetRosAsmFilesPath D@Input, edi
    mov edi D@Output
    C_call 'FastCRT.FormatStr' edi, {B$ '%s%s' 0}, D@TmpString, D@pAppendTxt
    mov B$edi+eax 0

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

; Trash Buffers:
;;
[TrashPointer: ?]
[TrashString: ? #80]
[Trash: Trash1: ? #10000] [Trash2: ? #10000] [Trash3: ? #10000]

Proc ClearTrashTables:
    push edi, ecx, eax
        mov edi TrashString, ecx 20080, eax 0 | rep stosd
    pop eax, ecx, edi

EndP
;;

[TrashTable:
 TrashPointer: D$ ?
 TrashString: D$ ? #80
 Trash: Trash1: D$ ? #10000
 Trash2: D$ ? #10000
 Trash3: D$ ? #10000]

[TrashPointerDis 0
 TrashStringDis 4
 TrashDis 324
 Trash1Dis 324
 Trash2Dis 40324
 Trash3Dis 80324]

[Size_Of_TrashTable 120324]
;;
Proc ClearTrashTables:
    Arguments @Buffer, @Size
    Uses edi, ecx, eax

    mov edi TrashString, ecx Size_Of_TrashTable, eax 0 | rep stosd
    call 'RosMem.FastZeroMem' D@Buffer, D@Size

EndP
;;
____________________________________________________________________________________________
____________________________________________________________________________________________

[GetHexaFromTextError: ?]

Proc GetHexaFromText:
    Argument @Buffer
    Uses esi

    mov esi D@Buffer, edx 0, B$GetHexaFromTextError &FALSE

    While B$esi > 0
        lodsb | On al > 'Z', sub al 020
        sub al '0' | On al > 9, sub al 7
        If al > 0F
            mov eax {'The Number should be HexaDecimal', 0}
            call MessageBox
            mov B$GetHexaFromTextError &TRUE | ExitP
        End_If
        shl edx 4 | or dl al
    End_While
    mov eax edx

EndP


[zCopy | call MyZCopy #1]

Proc MyZCopy:
    Arguments @InputString
    Uses eax

    mov esi D@InputString
    C_call 'FastCRT.FormatStr' edi, {'%s' 0}, esi
    add esi eax
    add edi eax

endP
____________________________________________________________________________________________
____________________________________________________________________________________________

Proc ClearBuffer: ; (Guga: Instead of ClearCharMapData)
    Arguments @Buffer, @Size

    call 'RosMem.FastZeroMem' D@Buffer, D@Size
        ;mov edi D@Buffer, ecx D@Size, eax 0
        ;rep stosb
EndP

____________________________________________________________________________________________
____________________________________________________________________________________________

;[RGB | (#1 or (#2 shl 8) or (#3 shl 16))]

____________________________________________________________________________________________
____________________________________________________________________________________________

; Computes the Length of a zero-ended Ascii String. Regs under caller responsability:
____________________________________________________________________________________________________________

; Macros for save and restore stackpointers in RosAsm internall functions
;;
[OldStackPointer: D$ 0]
[OldStackEBP: D$ 0]

[Ros_SaveStack | mov D$OldStackPointer esp]
[Ros_RestoreStack | mov esp D$OldStackPointer]
[Ros_ClearStack | and D$OldStackPointer 0]

[Ros_FindRestoredStack |
L0: mov ebx esp | cmp ebx D$OldStackPointer | jnb L1>
    pop ebx | jmp L0<
L1: ]

;;

; test on encode decode bos this: mov eax 121212121212



















































































































______________________________________________________________________________________________

