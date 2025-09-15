TITLE Loaders
________________________________________________________________________________________
________________________________________________________________________________________

                         ; Loaders for non-edited Resources
________________________________________________________________________________________
________________________________________________________________________________________

;;
    a) RCData:
        ReadRCData  SaveRcData  SetRcDataTitle  DeleteRcData

    b) Avi Files:
        ReadAviFile DeleteAviFile

    c) Cursors:
        ReadCursor  DeleteCursor

    d) Other files:
        ReadOtherFile   CloseOtherFilesRead

    Other functions:
        ShowHexa
        EmptyProc
        AskForResID OtherIDProc
;;

[WaveType: U$ 'WAVE'    AviType: 'AVI'] [WAVETYPELEN 4    AVITYPELEN 3] ; 'SOUND'

; read new open PE Resources:

[ResourcePointersSecurity: ? #10]

; Each Record of these Lists is: ID / Ptr / Size.

[RosAsm_Rsrc_Data.IdDis 0 ; Id of the resource
 RosAsm_Rsrc_Data.PtrDis 4 ; Ptr in memory
 RosAsm_Rsrc_Data.SizeDis 8] ; Size of the data

[Size_Of_RosAsm_Rsrc_Data 12]

;;
[CustomList.TypeDis 0
 CustomList.NameDis 4
 CustomList.LangDis 8
 CustomList.PointerDis 12
 CustomList.SizeDis 16
 CustomList.pNameTypelenghtDis 20
 CustomList.pNameTypeDis 24
 CustomList.pNameRsrclenghtDis 28
 CustomList.pNameRsrcDis 32]

[Size_Of_CustomList 36]
;;

[FontFilesTitle:     B$ 'Choose a Font File', 0
 ;WaveFilesFilters:   B$ 'Wave Files' 0 '*.wav' 0 0
 ;WaveFilesTitle:     B$ 'Chose a Wave File', 0
 AviFilesFilters:    B$ 'Avi Files' 0   '*.avi', 0 0
 AviFilesTitle:      B$ 'Choose an Avi File', 0
 RCDataFilesFilters: B$ 'AnyThing' 0  '*.*' 0 0
 RCDataFilesTitle:   B$ 'Choose a File', 0

 CursorFilesFilters: B$ 'Cursor Files' 0   '*.cur' 0 0
 CursorFilesTitle:   B$ 'Choose a Cursor File' 0

 DialogFilesFilters: B$ 'Dlg Files', 0, '*.dlg', 0, 0
 BinDialogFilesFilters: B$ 'bdf Files', 0, '*.bdf', 0, 0
 BinMenuFilesFilters: B$ 'bmf Files', 0, '*.bmf', 0, 0
 DialogFilesTitle: B$ 'Choose a Dialog Template File' 0
 MenuFilesTitle: B$ 'Choose a Menu Template File' 0]

[OtherChoosenFile: B$ ? #260] [OtherFileFilter: B$ ? #260]
[OtherSourceFilterPtr: B$ ? #260][OtherSaveFilter: ? #260]

[OtherOpenStruc: len
 OtherhwndFileOwner: 0  OtherhInstance: 0
 OtherFilesFilters: 0  OtherFileFilter  260
 OtherSourceFilterPtr  OtherSaveFilter  260  OtherChoosenFile  260  0
 OpenOtherFileTitle: 0  OtherFlags: 0281804 ; for read
 0  0  0  0  0]                   ; 0280006 : for write

[OtherSourceHandle: ?    OtherFileLen: ?    OtherFilePtr: ?]

[OtherList: 0    OtherListPtr: 0] ; To be deleted. See ReadBitMapsFile

___________________________________________________

Proc ReadRCData:

    mov D$OtherFilesFilters RCDataFilesFilters
    mov D$OpenOtherFileTitle RCDataFilesTitle
    mov D$OtherList RcDataList | move D$OtherListPtr D$RCDataListPtr
    call ReadOtherFile
    If D$OtherSaveFilter = 0
        mov D$OtherList 0,  D$OtherListPtr 0 | ExitP
    End_If
    call AskForResID D$RcDataList, D$OtherFilePtr, D$OtherFileLen | add D$RCDataListPtr Size_Of_RosAsm_Rsrc_Data
    call CloseOtherFilesRead

EndP

SaveRcData:
    If D$RCDataList = 0
        call 'USER32.MessageBoxA' D$hwnd, NoRcData, Argh, &MB_OK+&MB_SYSTEMMODAL | ret
    End_If

    mov D$WhatDialogListPtr RcDataList,  D$OkDialogFlag &FALSE
    add D$WhatDialogListPtr 4

    call 'USER32.CreateDialogParamA' D$hInstance, IDD_EMPTY_DLG, &NULL, EmptyProc, &NULL
    mov D$EmptyDialogHandle eax


    .While B$OkDialogFlag = &FALSE
        call SetRcDataTitle | call ShowHexa
        call SetNextChoiceID D$WhatDialogListPtr, ChoiceDecimalID
        ;call 'User32.DialogBoxIndirectParamA' D$hinstance, ChoiceBar, D$hwnd, ChoiceDialogBoxProc, RcDataList
        call 'USER32.DialogBoxParamA' D$hinstance, IDD_CHOOSE_DIALOG, D$hwnd, ChoiceDialogBoxProc, RcDataList
        .If D$OkDialogFlag = &VK_ESCAPE
            jmp L9>>
        .Else_If D$WhatDialogListPtr < RCDataList
            add D$WhatDialogListPtr 12
            call SetNextChoiceID D$WhatDialogListPtr, ChoiceDecimalID
        .Else
            mov esi D$WhatDialogListPtr
            If D$esi = 0
                sub D$WhatDialogListPtr 12
                call SetNextChoiceID D$WhatDialogListPtr, ChoiceDecimalID
            End_If
        .End_If
   .End_While

    call 'USER32.MessageBoxA' D$hwnd, SaveRc, Sure, &MB_ICONQUESTION+&MB_YESNO+&MB_SYSTEMMODAL

    push eax
        call 'User32.EndDialog' D$EmptyDialogHandle &NULL
    pop eax

   .If eax = &IDYES
        mov D$OpenDlg.lpstrFilter RcFilesFilters
        call 'Comdlg32.GetSaveFileNameA' OpenDlg
        mov D$OpenDlg.lpstrFilter DlgFilesFilters
        On eax = &FALSE, ret

        call 'KERNEL32.CreateFileA' SaveDlgFilter &GENERIC_WRITE,
                                &FILE_SHARE_READ__&FILE_SHARE_WRITE, 0,
                                &CREATE_ALWAYS, &FILE_ATTRIBUTE_NORMAL, 0

        If eax = &INVALID_HANDLE_VALUE
            mov eax D$BusyFilePtr | call MessageBox | ret
        End_If

        mov D$DestinationHandle eax, D$NumberOfReadBytes 0
        mov esi D$WhatDialogListPtr, ecx D$esi+4, esi D$esi

        call 'KERNEL32.WriteFile' D$DestinationHandle, esi, ecx, NumberOfReadBytes  0

        call 'KERNEL32.CloseHandle' D$DestinationHandle | mov D$DestinationHandle 0
   .End_If

L9: ret


[NoRcData: 'No RC Data Resources in this PE', 0]
[KillRc: 'Delete this Rc Data Resource?', 0]
[SaveRc: 'Save this RC Resource to Disk?', 0]
[IdTitle: 'RC Data ID: ' IdTitleID: '       ', 0]

SetRcDataTitle:
    mov eax D$WhatDialogListPtr, eax D$eax-4, edi IdTitleID
    call TransDwordToAsciiDecimal
    call 'USER32.SendMessageA' D$EmptyDialogHandle &WM_SETTEXT 0 IdTitle
ret


ShowHexa:
    mov eax D$WhatDialogListPtr, esi D$eax, ecx D$eax+4
    shl ecx 3 | On ecx > 0FF00, mov ecx 0FF00
    push ecx, esi
        call 'RosMem.VMemAlloc' TempoMemPointer, ecx | mov edi D$TempoMemPointer
    pop esi, ecx
    shr ecx 3 | sub ecx 001111 | or ecx 001111
    push edi
L0:     lodsb | shr al 4 | add al '0' | On al > '9', add al 7 | stosb
        dec esi | lodsb | and al 0F | add al '0' | On al > '9', add al 7 | stosb
        mov al ' ' | stosb
        test ecx 00111 | jnz L1>
            mov al ' ' | stosb
        test ecx 001111 | jnz L1>
           sub esi 16
           push ecx
               mov ecx 16
T0:            lodsb | On al < ' ', mov al '.' | stosb | loop T0<
           pop ecx
           mov ax 0A0D | stosw
L1:     loop L0<
    pop edi

    call 'USER32.SetDlgItemTextA' D$EmptyDialogHandle, 100, edi
ret


DeleteRcData:
    If D$RCDataList = 0
        call 'USER32.MessageBoxA' D$hwnd, NoRcData, Argh, &MB_OK+&MB_SYSTEMMODAL | ret
    End_If

    mov D$WhatDialogListPtr RcDataList,  D$OkDialogFlag &FALSE
    add D$WhatDialogListPtr 4
; Tag Dialog 1000
    call 'USER32.CreateDialogParamA' D$hInstance, IDD_EMPTY_DLG, &NULL, EmptyProc, &NULL
    mov D$EmptyDialogHandle eax

    .While B$OkDialogFlag = &FALSE
        call SetRcDataTitle | call ShowHexa
        call SetNextChoiceID D$WhatDialogListPtr, ChoiceDecimalID
        ;call 'User32.DialogBoxIndirectParamA' D$hinstance, ChoiceBar, D$hwnd, ChoiceDialogBoxProc, RcDataList
        call 'USER32.DialogBoxParamA' D$hinstance, IDD_CHOOSE_DIALOG, D$hwnd, ChoiceDialogBoxProc, RcDataList

        .If D$OkDialogFlag = &VK_ESCAPE
            jmp L9>>
        .Else_If D$WhatDialogListPtr < RCDataList
            add D$WhatDialogListPtr 12
            call SetNextChoiceID D$WhatDialogListPtr, ChoiceDecimalID
        .Else
            mov esi D$WhatDialogListPtr
            If D$esi = 0
                sub D$WhatDialogListPtr 12 ;| mov esi D$WhatDialogListPtr
                call SetNextChoiceID D$WhatDialogListPtr, ChoiceDecimalID
            End_If
        .End_If
   .End_While

   call 'USER32.MessageBoxA' D$hwnd, KillRc, Sure, &MB_ICONQUESTION+&MB_YESNO+&MB_SYSTEMMODAL
   If eax = &IDYES
        sub D$WhatDialogListPtr 4
        mov esi D$WhatDialogListPtr, edi esi | add esi 12
        mov eax D$WhatDialogListPtr | sub eax RCDataList | shr eax 2 | mov ecx 300 | sub ecx eax
        rep movsd
        sub D$RCDataListPtr 12
   End_If

L9: call 'User32.EndDialog' D$EmptyDialogHandle &NULL
ret


Proc ReadAviFile:

    mov D$OtherFilesFilters AviFilesFilters
    mov D$OpenOtherFileTitle AviFilesTitle
    mov D$OtherList AviList | move D$OtherListPtr D$AviListPtr
    call ReadOtherFile
    If D$OtherSaveFilter = 0
        mov D$OtherList 0,  D$OtherListPtr 0 | ExitP
    End_If
    call AskForResID D$AviList, D$OtherFilePtr, D$OtherFileLen | add D$AviListPtr Size_Of_RsrcList
    call CloseOtherFilesRead

EndP

[TempoCursorMem: ?    CursorHotSpot: ?]




;;

 See: https://devblogs.microsoft.com/oldnewthing/20120720-00/?p=7083
https://programmersought.com/article/87021284460/
https://titanwolf.org/Network/Articles/Article?AID=f82933e4-b3df-4ddd-9bf6-300a130107ae#gsc.tab=0
http://read.pudn.com/downloads161/ebook/726834/War3Share%E6%BA%90%E4%BB%A3%E7%A0%81/War3Share.Client/IconLib/System/Drawing/IconLib/LibraryFormats/PEFormat.cs__.htm
https://stackoverflow.com/questions/20729156/find-out-number-of-icons-in-an-icon-resource-using-win32-api
https://www.google.com/search?q=GRPICONDIR&client=firefox-b-d&sxsrf=ALeKk00TvgSJwgHPzE63nYu2hX_RtU1aAw:1600113028463&ei=hMlfX8rVG9DX5OUP_7-RiA4&start=10&sa=N&ved=2ahUKEwjKp6XFtenrAhXQK7kGHf9fBOEQ8tMDegQICxA0&biw=2560&bih=910
http://webcache.googleusercontent.com/search?q=cache:zU3qiadtdDgJ:malm.tuxfamily.org/src/ICLgrabber.c+&cd=14&hl=pt-BR&ct=clnk&gl=br&client=firefox-b-d
https://en.wikipedia.org/wiki/ICO_(file_format)

typedef struct GRPICONDIR
{
    WORD idReserved;
    WORD idType; Specifies image type: 1 for icon (.ICO) image, 2 for cursor (.CUR) image. Other values are invalid. 
    WORD idCount;
    GRPICONDIRENTRY idEntries[];
} GRPICONDIR;
typedef struct GRPICONDIRENTRY
{
    BYTE  bWidth;
    BYTE  bHeight;
    BYTE  bColorCount;
    BYTE  bReserved;
    WORD  wPlanes;   In ICO format: Specifies color planes. Should be 0 or 1. In CUR format: Specifies the horizontal coordinates of the hotspot in number of pixels from the left. 
    WORD  wBitCount; In ICO format: Specifies bits per pixel. In CUR format: Specifies the vertical coordinates of the hotspot in number of pixels from the top. 
    DWORD dwBytesInRes;
    WORD  nId;
} GRPICONDIRENTRY;
;;



; This is a RosAsm version of the group cursor dirrectory entry. Since there´ no one in msdn, we created it to make easier work with cursors
; This is the same as GRPICONDIR, except that we provided the proper HotSpot x and y members as explained in: https://en.wikipedia.org/wiki/ICO_(file_format)

[GRPCURSORDIRENTRY.bWidthDis 0
 GRPCURSORDIRENTRY.bHeightDis 1
 GRPCURSORDIRENTRY.bColorCountDis 2
 GRPCURSORDIRENTRY.bReservedDis 3
 GRPCURSORDIRENTRY.xHotSpotDis 4
 GRPCURSORDIRENTRY.yHotSpotDis 6
 GRPCURSORDIRENTRY.dwBytesInResDis 8
 GRPCURSORDIRENTRY.nIdDis 12]

[Size_Of_GRPCURSORDIRENTRY 14]

[BadCurFile: 'Bad or multiple Cursor(s) file', 0]

Proc ReadCursor:

    mov D$OtherFilesFilters CursorFilesFilters
    mov D$OpenOtherFileTitle CursorFilesTitle
    mov D$OtherList CursorList | move D$OtherListPtr D$CursorListPtr

    move D$OtherhwndFileOwner D$hwnd, D$OtherhInstance D$hInstance

    mov edi OtherSaveFilter, ecx 260, eax 0 | rep stosd
    call 'Comdlg32.GetOpenFileNameA' OtherOpenStruc
        If D$OtherSaveFilter = 0
            mov D$OtherList 0,  D$OtherListPtr 0 | ExitP
        End_If

    call 'KERNEL32.CreateFileA' OtherSaveFilter &GENERIC_READ,
                                &FILE_SHARE_READ+&FILE_SHARE_WRITE, 0,
                                &OPEN_EXISTING, &FILE_ATTRIBUTE_NORMAL, 0
    If eax = &INVALID_HANDLE_VALUE
      mov eax D$BusyFilePtr | call MessageBox | ExitP  ; return to caller of caller
    Else
      mov D$OtherSourceHandle eax
    End_If

    call 'KERNEL32.GetFileSize'  eax 0
    mov D$OtherFileLen eax
    call 'RosMem.VMemAlloc' OtherFilePtr, eax

    mov D$NumberOfReadBytes 0
    call 'KERNEL32.ReadFile' D$OtherSourceHandle D$OtherFilePtr,
                            D$OtherFileLen NumberOfReadBytes 0

    mov eax D$OtherFilePtr
    If D$eax+2 <> 010002
        call 'USER32.MessageBoxA' D$hwnd, BadCurFile, Argh, &MB_OK+&MB_SYSTEMMODAL

        call 'RosMem.VMemFree' D$OtherFilePtr | mov D$OtherFilePtr 0 | ExitP
    End_If

  ; We write both the RT_CURSOR and the RT_GROUP_CURSOR:
    call 'RosMem.VMemAlloc' TempoCursorMem, D$OtherFileLen
    call 'RosMem.VMemAlloc' TempoMemPointer, (Size_of_GRPICONDIR+Size_Of_GRPCURSORDIRENTRY)
    mov edi D$GroupCursorListPtr, eax D$TempoMemPointer, D$edi+RosAsm_Rsrc_Data.PtrDis eax, D$edi+RosAsm_Rsrc_Data.SizeDis (Size_of_GRPICONDIR+Size_Of_GRPCURSORDIRENTRY)

    mov edi eax                                       ; edi > RT_GROUP_CURSOR mem

    mov esi D$OtherFilePtr

    mov ecx 20 | rep movsb
    move D$CursorHotSpot D$edi-10                     ; x/y hot spot
    push edi

    mov esi D$OtherFilePtr | add esi 22;016
    sub D$OtherFileLen 18 | mov ecx D$OtherFileLen
    mov eax D$CursorHotSpot                           ; PE cursors need the hot spot in data:
    mov edi D$TempoCursorMem | stosd | rep movsb

    call 'RosMem.VMemFree' D$OtherFilePtr | mov D$OtherFilePtr 0

    move D$OtherFilePtr D$TempoCursorMem

    call AskForResID D$CursorList, D$OtherFilePtr, D$OtherFileLen | call CloseOtherFilesRead

    mov esi D$OtherListPtr | lodsd                    ; rewrite ID to GroupCursor:
    mov edi D$GroupCursorListPtr | stosd
    pop edi
    mov W$edi-2 ax                           ; write the ID in RT_GROUP_CURSOR records
    add D$edi-6 4                            ; +4 size because upper added hot Spot in data

    add D$CursorListPtr Size_Of_RosAsm_Rsrc_Data | add D$GroupCursorListPtr Size_Of_RosAsm_Rsrc_Data

EndP

_____________________________________________________________________________________________________________________

;[AnimateHandle: 0]
;[TempoAviFileHandle: 0]
; AnimateClass: 'SysAnimate32' 0
 [TempoAviFile: 'Avi$$$.avi', 0]
[KillAvi: 'Delete this Avi Resource?', 0
 NoAvi: 'No Avi Resources in this PE', 0]
;;
[EmptyDialog: D$ 0900408C2 0    ; Style
 U$ 0 0 0 0DC 0C8              ; Dim
 0                             ;      no Menu
 '' 0                          ; Class
 '' 0                          ; Title
 08 'Helv' 0]                  ; Font
;;
[EmptyDialogHandle: D$ 0]

[IDD_EMPTY_DLG 1000]

Proc EmptyProc:
    Arguments @Adressee, @Message, @wParam, @lParam

    pushad

    If D@Message = &WM_INITDIALOG

        call 'USER32.SetClassLongA' D@Adressee, &GCL_HICON, D$wc.hIcon
        mov eax &TRUE

    Else_If D@Message = &WM_CLOSE
        mov B$OkDialogFlag &TRUE
        call 'User32.DestroyWindow' D@Adressee

    Else

        popad | mov eax &FALSE | ExitP

    End_If

    popad | mov eax &TRUE

EndP


Proc DeleteAviFile:
    Local @TempoAviFileHandle, @AnimateHandle

    If D$AviList = 0
        call 'USER32.MessageBoxA' D$hwnd, NoAvi, Argh, &MB_OK+&MB_SYSTEMMODAL | ExitP
    End_If

    ;call 'USER32.CreateDialogIndirectParamA' D$hinstance EmptyDialog &NULL Emptyproc 0
    call 'USER32.CreateDialogParamA' D$hInstance, IDD_EMPTY_DLG, &NULL, EmptyProc, &NULL
    mov D$EmptyDialogHandle eax

    call 'USER32.CreateWindowExA' &WS_SIZEBOX__&WS_DLGFRAME, {B$ "SysAnimate32" 0 }, &NULL,
                                 &ACS_AUTOPLAY__&WS_VISIBLE__&WS_CHILD__&ACS_CENTER,
                                 4, 4, 200, 100, D$EmptyDialogHandle,
                                 0, D$hInstance, 0
    mov D@AnimateHandle eax

    mov D$WhatDialogListPtr AviList,  D$OkDialogFlag &FALSE
    add D$WhatDialogListPtr RsrcList.DataPointerDis

    .While B$OkDialogFlag = &FALSE
        call 'KERNEL32.CreateFileA' TempoAviFile &GENERIC_WRITE, 0, 0,
                                    &CREATE_ALWAYS, &FILE_ATTRIBUTE_NORMAL, 0

        mov D@TempoAviFileHandle eax
        mov esi D$WhatDialogListPtr | mov ecx D$esi+RsrcList.DataPointerDis ; Size_Of_RsrcList
        call 'KERNEL32.WriteFile' D@TempoAviFileHandle D$esi ecx NumberOfReadBytes &NULL
        call 'Kernel32.CloseHandle' D@TempoAviFileHandle
        call 'USER32.SendMessageA' D@AnimateHandle &ACM_OPEN  &NULL TempoAviFile
        call SetNextChoiceID D$WhatDialogListPtr, ChoiceDecimalID
        ;call 'User32.DialogBoxIndirectParamA' D$hinstance, ChoiceBar, D$hwnd, ChoiceDialogBoxProc, AviList
        call 'USER32.DialogBoxParamA' D$hinstance, IDD_CHOOSE_DIALOG, D$hwnd, ChoiceDialogBoxProc, AviList
        call 'USER32.SendMessageA' D@AnimateHandle &ACM_STOP  &NULL &NULL
        .If D$OkDialogFlag = &VK_ESCAPE
            jmp L9>>
        .Else_If D$WhatDialogListPtr < AviList
            add D$WhatDialogListPtr Size_Of_RsrcList
            call SetNextChoiceID D$WhatDialogListPtr, ChoiceDecimalID
        .Else
            mov esi D$WhatDialogListPtr
            If D$esi = 0
              sub D$WhatDialogListPtr Size_Of_RsrcList | mov esi D$WhatDialogListPtr
              call SetNextChoiceID D$WhatDialogListPtr, ChoiceDecimalID
            End_If
        .End_If
    .End_While

    call 'USER32.MessageBoxA' D$hwnd, KillAvi, Sure, &MB_ICONQUESTION+&MB_YESNO+&MB_SYSTEMMODAL
    If eax = &IDYES
        sub D$WhatDialogListPtr RsrcList.DataPointerDis
        mov esi D$WhatDialogListPtr, edi esi | add esi Size_Of_RsrcList;12
        mov eax D$WhatDialogListPtr | sub eax AviList | shr eax 2 | mov ecx 300 | sub ecx eax
        rep movsd
        sub D$AviListPtr Size_Of_RsrcList
    End_If

L9: call 'USER32.DestroyWindow' D@AnimateHandle
    call 'User32.EndDialog' D$EmptyDialogHandle &NULL
    call 'KERNEL32.DeleteFileA' TempoAviFile

EndP
_____________________________________________________________________________________________________________________

[NoCursor: 'No Cursor Resources in this PE' 0
 KillCursor: 'Delete this Cursor?' 0
 KillIcon: 'Delete this Icon?' 0
 TempoCursorFile: 'Cursor.$$$' 0
 CurDataPtr: W$ 0   D$ 016]

[UserCursorHandle: ?    TempoCursorFileHandle: ?]

DeleteCursor:
    If D$CursorList = 0
        call 'USER32.MessageBoxA' D$hwnd, NoCursor, Argh, &MB_OK+&MB_SYSTEMMODAL | ret
    End_If

    mov D$WhatDialogListPtr CursorList,  D$OkDialogFlag &FALSE, D$EmptyDialogHandle 0
    add D$WhatDialogListPtr 4

    .While B$OkDialogFlag = &FALSE
        On D$EmptyDialogHandle <> 0, call 'User32.EndDialog' D$EmptyDialogHandle &NULL
        ;call 'USER32.CreateDialogIndirectParamA' D$hinstance EmptyDialog &NULL Emptyproc 0
        call 'USER32.CreateDialogParamA' D$hInstance, IDD_EMPTY_DLG, &NULL, EmptyProc, &NULL
        mov D$EmptyDialogHandle eax
        call 'KERNEL32.CreateFileA' TempoCursorFile &GENERIC_WRITE, 0, 0,
                                    &CREATE_ALWAYS, &FILE_ATTRIBUTE_NORMAL, 0
        mov D$TempoCursorFileHandle eax
        mov eax D$WhatDialogListPtr | sub eax CursorList | add eax GroupCursorList
        mov ecx D$eax | sub D$ecx+14 4 | mov ecx D$ecx+14  ; how much -4 for added Hot Spot
        push eax, ecx
            call 'KERNEL32.WriteFile' D$TempoCursorFileHandle D$eax 010 NumberOfReadBytes &NULL
            call 'KERNEL32.WriteFile' D$TempoCursorFileHandle CurDataPtr 6 NumberOfReadBytes &NULL
            mov esi D$WhatDialogListPtr, esi D$esi | add esi 4
        pop ecx, eax
        mov eax D$eax | add D$eax+14 4                     ; restore our 'how much'
        call 'KERNEL32.WriteFile' D$TempoCursorFileHandle esi ecx NumberOfReadBytes &NULL
        call 'Kernel32.CloseHandle' D$TempoCursorFileHandle
        call 'User32.LoadCursorFromFileA' TempoCursorFile
        If D$UserCursorHandle > 0
            pushad
               call 'USER32.DestroyCursor' D$UserCursorHandle
            popad
        End_If
        mov D$UserCursorHandle eax
            call 'USER32.GetDC' D$EmptyDialogHandle
            push eax
                call 'User32.DrawIcon' eax 10 10 D$UserCursorHandle
            pop eax
            call 'USER32.ReleaseDC' D$EmptyDialogHandle eax
            call SetNextChoiceID D$WhatDialogListPtr, ChoiceDecimalID
        ;call 'User32.DialogBoxIndirectParamA' D$hinstance, ChoiceBar, D$hwnd, ChoiceDialogBoxProc, CursorList
        call 'USER32.DialogBoxParamA' D$hinstance, IDD_CHOOSE_DIALOG, D$hwnd, ChoiceDialogBoxProc, CursorList

        .If D$OkDialogFlag = &VK_ESCAPE
            jmp L9>>
        .Else_If D$WhatDialogListPtr < CursorList
            add D$WhatDialogListPtr 12
            call SetNextChoiceID D$WhatDialogListPtr, ChoiceDecimalID
        .Else
            mov esi D$WhatDialogListPtr
            If D$esi = 0
              sub D$WhatDialogListPtr 12
              call SetNextChoiceID D$WhatDialogListPtr, ChoiceDecimalID
            End_If
        .End_If
   .End_While

   call 'USER32.MessageBoxA' D$hwnd, KillCursor, Sure, &MB_ICONQUESTION+&MB_YESNO+&MB_SYSTEMMODAL
   If eax = &IDYES
       sub D$WhatDialogListPtr 4
       mov esi D$WhatDialogListPtr, edi esi | add esi 12
       mov ebx D$edi                                                ; ebx = ID
       mov eax D$WhatDialogListPtr | sub eax CursorList | shr eax 2
       mov ecx MAXCURSOR | sub ecx eax | rep movsd
       sub D$CursorListPtr 12

       mov esi GroupCursorList, ecx MAXCURSOR
       While D$esi <> ebx
           add esi 12 | sub ecx 3
       End_While
       mov edi esi | add esi 12  | rep movsd
       sub D$GroupCursorListPtr 12
   End_If

L9: call 'User32.EndDialog' D$EmptyDialogHandle &NULL
    call 'KERNEL32.DeleteFileA' TempoCursorFile
ret



Proc ReadOtherFile:
    move D$OtherhwndFileOwner D$hwnd, D$OtherhInstance D$hInstance

    mov edi OtherSaveFilter, ecx 260, eax 0 | rep stosd
    call 'Comdlg32.GetOpenFileNameA' OtherOpenStruc
    On D$OtherSaveFilter = 0,  ExitP

    ; Loading the entire file in memory:
    On D$OtherSourceHandle > 0, call 'KERNEL32.CloseHandle' D$OtherSourceHandle
    mov D$OtherSourceHandle 0

    call 'KERNEL32.CreateFileA' OtherSaveFilter, &GENERIC_READ,
                                &FILE_SHARE_READ+&FILE_SHARE_WRITE, 0,
                                &OPEN_EXISTING, &FILE_ATTRIBUTE_NORMAL, 0
    If eax = &INVALID_HANDLE_VALUE
      mov eax D$BusyFilePtr | call MessageBox | ExitP  ; return to caller of caller
    Else
        mov D$OtherSourceHandle eax
    End_If

    call 'KERNEL32.GetFileSize'  eax 0 | mov D$OtherFileLen eax

    call 'RosMem.VMemAlloc' OtherFilePtr, eax

    mov D$NumberOfReadBytes 0
    call 'KERNEL32.ReadFile' D$OtherSourceHandle, D$OtherFilePtr, D$OtherFileLen, NumberOfReadBytes 0

EndP


Proc CloseOtherFilesRead:

    If D$OtherSourceHandle > 0
        call 'KERNEL32.CloseHandle' D$OtherSourceHandle
    End_If

    mov D$OtherSourceHandle 0

EndP

[MAIN_OTHER_ID_RESOURCE 50]
[OTHER_ID_RES_EDITBOX 3]
[OTHER_ID_CHECKBOX_NAMED 10]

Proc AskForResID:
    Arguments @pRsrcList, @pData, @DataLen
    Uses ecx, edx, edi

    mov D$WhatDialogListPtr 0
    mov D$ListOrigin 0
    mov D$ListLast 0
    mov D$WhatDialogCount 0

    call RsrcGetInitialData D@pRsrcList, WhatDialogListPtr, ListOrigin, ListLast, WhatDialogCount

    mov edi D$ListLast
    mov eax D$edi+RosAsm_Rsrc_Data.IdDis
    add edi Size_Of_RosAsm_Rsrc_Data
    mov D$edi+RosAsm_Rsrc_Data.IdDis eax
    mov eax D@pData | mov D$edi+RosAsm_Rsrc_Data.PtrDis eax
    mov eax D@DataLen | mov D$edi+RosAsm_Rsrc_Data.SizeDis eax

    call 'USER32.DialogBoxParamA' D$hinstance, MAIN_OTHER_ID_RESOURCE, &NULL, OtherIDProc, edi

    mov edi D@pRsrcList
    mov eax D$WhatDialogCount
    mov D$edi+CustomListArray.CountDis eax

    mov D$WhatDialogListPtr 0
    mov D$ListOrigin 0
    mov D$ListLast 0
    mov D$WhatDialogCount 0


EndP


;[OtherEditHandle: 0]
[SzOtherID: '                   ', 0]

[OnIconLoad: D$ 0]

[OtherId_CurRsrcId: D$ 0]

Proc OtherIDProc:
    Arguments @Adressee, @Message, @wParam, @lParam
    Local @hEditControl

    pushad

    ...If D@Message = &WM_COMMAND

        ..If D@wParam = &IDCANCEL

            mov edi D$ListLast
            mov D$edi+RosAsm_Rsrc_Data.IdDis 0
            mov D$edi+RosAsm_Rsrc_Data.PtrDis 0
            mov D$edi+RosAsm_Rsrc_Data.SizeDis 0
            call 'User32.EndDialog' D@Adressee, 0

        ..Else_If D@wParam = &IDOK

            call 'User32.GetDlgItem' D@Adressee, OTHER_ID_RES_EDITBOX | mov D@hEditControl eax
            call 'User32.SendMessageA' D@hEditControl, &WM_GETTEXTLENGTH, 0, 0 | inc eax
            call 'User32.SendMessageA' D@hEditControl, &WM_GETTEXT, eax, SzOtherID
            ;TranslateAsciiToDword SzOtherID
            mov esi SzOtherID
            call TransDecimalAsciiToDword
            .If eax > 0FFFF
                call 'USER32.MessageBoxA' 0, D$IdTooBigPtr, {"Warning !", 0}, &MB_SYSTEMMODAL__&MB_ICONEXCLAMATION
            .Else_If eax < 1
                call 'USER32.MessageBoxA' 0, D$IdTooSmallPtr, {"Warning !", 0}, &MB_SYSTEMMODAL__&MB_ICONEXCLAMATION
            .Else
                inc D$WhatDialogCount
                mov edi D$ListLast
                mov D$edi+RosAsm_Rsrc_Data.IdDis eax
                call 'User32.EndDialog' D@Adressee 0
            .End_If

        ..Else_If D@wParam = OTHER_ID_CHECKBOX_NAMED; To be finished. This routine will allow named ids

            ; No need to use BN_CLICKED or SendDlgItemMessage(hWnd, IDB_CHECKBOX, BM_GETCHECK, 0, 0)) yet
            call 'User32.GetDlgItem' D@Adressee, OTHER_ID_RES_EDITBOX;OTHER_ID_CHECKBOX_NAMED
            mov D@hEditControl eax
            call 'user32.GetWindowLongA' eax, &GWL_STYLE ; // get current window styles
            Test_If eax &ES_NUMBER
                xor eax &ES_NUMBER__&ES_UPPERCASE
                call 'user32.SetWindowLongA' D@hEditControl, &GWL_STYLE, eax ; // set the new header styles
                call 'User32.SendMessageA' D@hEditControl, &EM_SETLIMITTEXT, 255,  0
                call 'USER32.SendMessageA' D@hEditControl, &WM_SETTEXT, 0, {B$ "", 0} ; set a empty text
            Test_Else
                ; Changed checkbox. Now we want it to be a num,bered id
                xor eax &ES_NUMBER__&ES_UPPERCASE
                call 'user32.SetWindowLongA' D@hEditControl, &GWL_STYLE, eax ; // set the new header styles
                call 'User32.SendMessageA' D@hEditControl, &EM_SETLIMITTEXT, 5,  0
                call 'USER32.SetDlgItemInt' D@Adressee, OTHER_ID_RES_EDITBOX, D$OtherId_CurRsrcId, 0
            Test_End

        ..End_If

    ...Else_If D@Message = &WM_INITDIALOG

        mov D$OtherId_CurRsrcId 0 ; initialize to zero
        call 'USER32.SetClassLongA' D@Adressee &GCL_HICON D$wc.hIcon
        call 'User32.GetDlgItem' D@Adressee, OTHER_ID_RES_EDITBOX
        call 'User32.SendMessageA' eax, &EM_SETLIMITTEXT, 5,  0

        mov esi D@lParam
        mov D$ListLast esi
        .If D$esi+RosAsm_Rsrc_Data.IdDis = 0
            mov eax 1
            If D$OnIconLoad = &TRUE
                mov eax 2
            End_If
        .Else
            mov eax D$esi+RosAsm_Rsrc_Data.IdDis
        .End_If
        inc eax
        mov D$OtherId_CurRsrcId eax ; save current working id to be created
        call 'USER32.SetDlgItemInt' D@Adressee, OTHER_ID_RES_EDITBOX, eax, 0
    ...Else
       popad | mov eax &FALSE | ExitP
    ...End_If

    popad | mov eax &TRUE

L9:

EndP





















































