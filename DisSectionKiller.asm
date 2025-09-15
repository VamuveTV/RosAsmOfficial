TITLE DisSectionKiller

;;
    Functions used:
    
        KillSection
;;


; Used to switch from a RosAsm Data Label (for example, 'AppBaseOfCode') to the target
; File corresponding location:

[GetPeHeader2 | mov eax #1 | sub eax DosHeader | add eax D$DisPeOrigine
 add eax D$UserPeStart]

;;
    pPEAddress - Pointer to RosAsm PE header file. (The start of PE Tag)
;;
; GetPeHeaderFromSection
Proc DisGetPEHeader:
    Arguments @pPEAddress, @PETagStart

    mov eax D@pPEAddress

EndP
________________________________________________________________________________________________________

Proc KillSection:
    Argument @OptionalHeaderTable
    Local @ImgDataDirSize, @pSectionMap, @pRVA
    Uses edi, ecx, esi, edx

    GetPeHeader D@OptionalHeaderTable
    mov edi D$eax+IMAGE_DATA_DIRECTORY.VirtualAddressDis
    On edi = 0, ExitP ; we are at IMAGE_DATA_DIRECTORY.VirtualAddressDis

    mov D@pRVA edi

    mov ecx D$eax+IMAGE_DATA_DIRECTORY.isizeDis | mov D@ImgDataDirSize ecx
    mov eax D@pRVA | add eax D$SectionsMap | mov D@pSectionMap eax

    ; Example: Is it a clean .reloc with nothing else inside?
    .Test_If_Not edi 0FFF

        mov esi D@pRVA | add esi D$UserPeStart
        mov ecx D@ImgDataDirSize | Align_On_Variable D$DisRvaSectionAlignment ecx
        mov edx esi | add edx ecx | add esi D@ImgDataDirSize

        While esi < edx
            If B$esi <> 0
                call 'RosMem.FastMemFill' D@pSectionMap, D@ImgDataDirSize, KILLFLAG
                ExitP
            End_If
            inc esi
        End_While

        ; Example: Seems to be a clean .reloc. Fill it all:
        call 'RosMem.FastMemFill' D@pSectionMap, ecx, KILLFLAG

    .Test_Else
        call 'RosMem.FastMemFill' D@pSectionMap, D@ImgDataDirSize, KILLFLAG
    .Test_End

EndP














































































































