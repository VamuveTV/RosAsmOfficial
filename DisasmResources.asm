TITLE DisasmResources



;;
    LoadDisResources    SearchDisPEstartOfResource      ForceMenusExType
    TurnThisMenuToExType    ResetMenusIDs       ResetThisMenuIDs
;;




____________________________________________________________________________________________

[MenuInside: ?]

;;
    Arguments
        PETagStart - Start Address of the PE tag in loaded file.
;;

Proc LoadDisResources:
    Arguments @PETagStart
    Local @IconData

  ; Next Lines are the same as the ones in 'OpenRosAsmPE' after having read the
  ; included Source:

    mov B$MenuInside &FALSE
    mov D@IconData 0

    call SearchDisPEstartOfResource | On B$NoResourcesPE = &TRUE, ExitP

  ; Here, 'UserPEStartOfResources' is the IMAGE_OPTIONAL_HEADER Sections aligned Pointer
  ; to Header.
    mov eax D$UserPEStartOfResources, ebx 0 | On eax = 0, ExitP

L0: shl ebx 1 | or ebx 1 | test eax ebx | jz L0<
    shr ebx 1 | and eax ebx

    call SearchPEstartOfResource D$UserPeStart, D@PETagStart, ResourcesRVA
    ; Here 'UserPEStartOfResources' is the Sections Header File Aligned Section Pointer.
    ; We need this one but with the eventual Dis to Header (header not necessary at
    ; first Section Byte.

    .If D$UserPEStartOfResources <> 0
        or D$UserPEStartOfResources eax

        move D$iExePtr D$UserPeStart

        mov eax D$UserPEStartOfResources, D$iStartOfResources eax
        call 'IconEdit.DisasmReadMainIcon' D$iStartOfResources, IconSize, NoResourcesPE
        If eax <> 0
            sub eax D$ResourcesRVA  ; - RVA
            add eax D$iStartOfResources ; eax now points to true icon data
            mov D@IconData eax
            call 'IconEdit.SetPEIcon' eax, D$IconSize ; Copying to icon editor buffer
            call 'RosMem.FastMemcpy' uIcon, D@IconData, D$IconSize ; And finally copy it to a compilable image
            ;call 'RosMem.FastMemcpy' uIcon, iIcon, 02E8 ; and copy it to 'compilable' image
;            call 'IconEdit.StoreIcon' iIcon, uIcon
        End_If
;;
        call DisReadMainIcon

        If B$PeIconFound = &TRUE
            mov ecx EndiIconAndMask | sub ecx iIcon
            mov esi eax | mov edi iIcon | rep movsb ; Copying to icon editor buffer
            call StoreIcon                          ; and copy it to 'compilable' image
        End_If
;;
        call ReadRosAsmResources

        If D$MenuList+RosAsm_Rsrc_Data.PtrDis <> 0
            call ForceMenusExType MenuList | mov B$MenuInside &TRUE
        End_If
    .End_If

EndP
____________________________________________________________________________________________

Proc SearchDisPEstartOfResource:

    mov B$NoResourcesPE &TRUE, D$UserPEStartOfResources 0
    mov esi D$DisPeTagPointer | On esi = 0, ExitP

    ; RVA of resources from "Image Data Dir...":
    add esi PeHeader.DataDirectory.ResourceDis | lodsd
    If eax <> 0
        add eax D$UserPeStart | mov D$UserPEStartOfResources eax
        move D$ResourcesSize D$esi
        mov B$NoResourcesPE &FALSE
    End_If
EndP
____________________________________________________________________________________________

; There are 2 types of Win Menus: Menu and MenuEx. RosAsm work only with MenuEx Type.
; In case an old type is encounted we need a translation:

; ExistingMenu
Proc ForceMenusExType:
    Arguments @pMenuListMem
    Uses ebx, esi, edi

    ; (ID / Ptr / Size)
    mov ebx D@pMenuListMem
    While D$ebx+RosAsm_Rsrc_Data.PtrDis <> 0
        mov esi D$ebx+RosAsm_Rsrc_Data.PtrDis
        If W$esi+MENUEX_TEMPLATE_HEADER.wVersionDis = 0 ; 0 = Normal (Old menu format) , 1 = Extended
            call TurnThisMenuToExType ebx, esi     ; First Header Word is 0 (old) / 1 (EX)
        End_If
        add ebx Size_Of_RosAsm_Rsrc_Data
    End_While

EndP

[MENUEX_TEMPLATE_HEADER.wVersionDis 0
 MENUEX_TEMPLATE_HEADER.wOffsetDis 2
 MENUEX_TEMPLATE_HEADER.dwHelpIdDis 4]

[Size_Of_MENUEX_TEMPLATE_HEADER 8]

[MENUITEMTEMPLATE.mtOptionDis 0
 MENUITEMTEMPLATE.mtIDDis 2
 MENUITEMTEMPLATE.mtStringDis 4]

 ; The menu ityem template that do contains a popup menu does not contains the mtID. This is why i created a new equate related only to
 ; this situation to make easier to follow
[MENUITEMTEMPLATE_POPUP.mtOptionDis 0
 MENUITEMTEMPLATE_POPUP.mtStringDis 2]

[MENUITEMINFOA.cbSizeDis 0
 MENUITEMINFOA.fMaskDis 4
 MENUITEMINFOA.fTypeDis 8
 MENUITEMINFOA.fStateDis 12
 MENUITEMINFOA.wIDDis 16
 MENUITEMINFOA.hSubMenuDis 20
 MENUITEMINFOA.hbmpCheckedDis 24
 MENUITEMINFOA.hbmpUncheckedDis 28
 MENUITEMINFOA.dwItemDataDis 32
 MENUITEMINFOA.dwTypeDataDis 36
 MENUITEMINFOA.cchDis 40
 MENUITEMINFOA.hbmpItemDis 44]

[Size_Of_MENUITEMINFOA 48]


[MENUEX_TEMPLATE_ITEM.dwTypeDis 0
 MENUEX_TEMPLATE_ITEM.dwStateDis 4
 MENUEX_TEMPLATE_ITEM.uIdDis 8
 MENUEX_TEMPLATE_ITEM.bResInfoDis 12
 MENUEX_TEMPLATE_ITEM.szTextDis 14
 MENUEX_TEMPLATE_ITEM.dwHelpIdDis 16]

[RI_NORM 0
 RI_SUBM 01
 RI_ENDM 080]

;;
https://forum.dlang.org/post/cfmrh3$3fn$1@digitaldaemon.com
values for MenuExTemplateItem.bResInfo

RI_NORM  = 0x00,
RI_SUBM  = 0x01,
RI_ENDM  = 0x80
;;

;;
  ; Menu: Items                  //     MenuEx Items
    W$     ; Menu Item Flags            D$      ; Type >>> 0
    W$     ; ID (none for PopUp)        D$      ; State >>> 0
    US     ; 'String', 0                W$      ; ID
                                        B$      ; END / POPUP / 0
                                        B$ 0    ; Align
                                        US      ; 'String', 0
                                        Align 4
                                      ; If PopUp:
                                        D$      ; HelpID
;;

; see ReadResource

Proc TurnThisMenuToExType:
    Arguments @pRosAsmRsrcStruct, @pMenuExHdrStruct
    Local @pMnuString, @TmpMem, @DisExMenuMemoryPointer
    Uses ebx, ecx, edx, esi, edi, eax

    mov ebx D@pRosAsmRsrcStruct
    mov esi D@pMenuExHdrStruct

    mov D$PopUpNumber 1

    mov ecx D$ebx+RosAsm_Rsrc_Data.SizeDis | mov edx ecx | shl edx 3
    ; esi > Menu Template // ecx Length of Menu Template (*8 estimation > edx).
    mov D@TmpMem 0
    lea eax D@TmpMem
    call 'RosMem.VMemAlloc' eax, edx
    mov D@DisExMenuMemoryPointer eax

    ; Menu Header:
    mov edi eax
    mov W$edi+MENUEX_TEMPLATE_HEADER.wVersionDis 1  ; Type.
    mov W$edi+MENUEX_TEMPLATE_HEADER.wOffsetDis 4   ; Displacement to next Item.
    mov D$edi+MENUEX_TEMPLATE_HEADER.dwHelpIdDis 0  ; Help ID.
    add edi Size_Of_MENUEX_TEMPLATE_HEADER
    movzx eax W$esi+MENUEX_TEMPLATE_HEADER.wOffsetDis | add eax 4 | add esi eax ; points to old MENUITEMTEMPLATE structure

    ; Items:
    ; Split MF_Flags into MFT_Flags / MFS_Flags / MFR_Flags.
    ; Security in case of perverted Menu: Old Menus begin by W$ Flags W$ ID. So the first
    ; dWord can't be zeroed, even in case of PopUp -with no ID-:
    ;;;  On D$esi = 0, jmp L9>>
    ;;; Commented out because it truncates the Menus after the first separator...


    .Do
        movzx eax W$esi+MENUITEMTEMPLATE.mtOptionDis | and eax &MFT_BITMAP__&MFT_MENUBARBREAK__&MFT_MENUBREAK__&MFT_RIGHTJUSTIFY__&MFT_SEPARATOR
        mov D$edi+MENUEX_TEMPLATE_ITEM.dwTypeDis eax
        movzx eax W$esi+MENUITEMTEMPLATE.mtOptionDis | and eax &MFS_CHECKED__&MFS_DEFAULT__&MFS_GRAYED__&MFS_HILITE | mov D$edi+MENUEX_TEMPLATE_ITEM.dwStateDis eax
        movzx eax W$esi+MENUITEMTEMPLATE.mtOptionDis | and eax &MF_END__&MF_POPUP

        mov D$edi+MENUEX_TEMPLATE_ITEM.uIdDis 0
        Test_If eax &MF_POPUP
            ; 1 = My MF_POPUP substitution.
            and eax (not &MF_POPUP) | or eax RI_SUBM;1
            inc D$PopUpNumber
            ; No ID in old Menu for POPUP item:
            ;add edi 4
            mov ebx esi | add ebx MENUITEMTEMPLATE_POPUP.mtStringDis | mov D@pMnuString ebx
        Test_Else
            ; ID
            movzx ebx W$esi+MENUITEMTEMPLATE.mtIDDis | mov D$edi+MENUEX_TEMPLATE_ITEM.uIdDis ebx
            mov ebx esi | add ebx MENUITEMTEMPLATE.mtStringDis | mov D@pMnuString ebx
        Test_End

        ; My MF_END / &MF_POPUP >>> ax yet holds the MF_Flags.
        mov W$edi+MENUEX_TEMPLATE_ITEM.bResInfoDis ax
        Test_If eax &MF_END
            dec D$PopUpNumber
        Test_End

        mov ebx edi

        ;add esi MENUITEMTEMPLATE.mtIDDis ; Copy ID+String
        mov esi D@pMnuString
        add edi MENUEX_TEMPLATE_ITEM.szTextDis

        ; Copy Unicode String
        call UnicodeStringCopy esi, edi
        add esi eax
        add edi eax | Align_On 4 edi

        ; 1 = My &MF_POPUP substitution.
        Test_If W$ebx+MENUEX_TEMPLATE_ITEM.bResInfoDis RI_SUBM
            ; this will replace the dwHelpId with 0. dwHelpId is always after the unicode string and only if MF_POPUP do exists
            mov D$edi 0 | add edi 4
        Test_End

    .Loop_Until D$PopUpNumber <= 0

    mov ebx D@pRosAsmRsrcStruct
    mov eax edi | sub eax D@DisExMenuMemoryPointer | mov D$ebx+RosAsm_Rsrc_Data.SizeDis eax
    call 'RosMem.VMemFree' D$ebx+RosAsm_Rsrc_Data.PtrDis | mov D$ebx+RosAsm_Rsrc_Data.PtrDis 0

    move D$ebx+RosAsm_Rsrc_Data.PtrDis D@DisExMenuMemoryPointer

EndP

; eax return the total amount of bytes copied
Proc UnicodeStringCopy:
    Arguments @pInput, @pOutput
    Uses esi, edi

    mov esi D@pInput
    mov edi D@pOutput

    While W$esi <> 0
        movsw
    End_While
    movsw

    mov eax edi | sub eax D@pOutput ; return the computed size

EndP

[BasemenuId: ?]

Proc ResetMenusIDs:
    Arguments @pRosAsmRsrcData
    Uses ebx

    mov ebx D@pRosAsmRsrcData       ; (ID / Ptr / Size)
    While D$ebx+RosAsm_Rsrc_Data.PtrDis > 0
        move D$BasemenuId D$ebx+RosAsm_Rsrc_Data.IdDis
        call ResetThisMenuIDs ebx
        add ebx Size_Of_RosAsm_Rsrc_Data
    End_While

EndP


Proc ResetThisMenuIDs:
    Arguments @pRosAsmRsrcData
    Local @ResourceEnd
    Uses ebx, esi, edx

    mov ebx D@pRosAsmRsrcData
    mov esi D$ebx+RosAsm_Rsrc_Data.PtrDis, edx D$ebx+RosAsm_Rsrc_Data.SizeDis | add edx esi
    mov D@ResourceEnd edx


;[MENUEX_TEMPLATE_HEADER:
; wVersion: W$ 0
; wOffset: W$ 0
; dwHelpId: D$ 0]

    add esi Size_Of_MENUEX_TEMPLATE_HEADER

;[MENUEX_TEMPLATE_ITEM:
; dwType: D$ 0
; dwState: D$ 0
; uId: D$ 0
; bResInfo: W$ 0
; szText:U1
; dwHelpId: D$ 0]

;L0:
    .Do
        add esi 8 | movzx eax W$esi+4     ; Save Pos of possible POPUP Flag
        and eax (not &MF_END)
        .If eax = 0    ; &MF_END  080 // &MF_POPUP 010   ; Menu
            If W$esi+6 <> 0     ; 0 > Separator
                inc D$BasemenuId | move D$esi D$BasemenuId
            End_If
        .End_If

;L2:
        add esi 6
        ; Name (including 2 zeros if Separators):
        While W$esi <> 0 | add esi 2 | End_While | add esi 2 | Align_On 4, esi

        If eax <> 0
            ; Help ID:
            add esi 4
        End_If

;L2: ;cmp esi edx | jb L0<

    .Loop_Until esi >= D@ResourceEnd;edx

EndP













































