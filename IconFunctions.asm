TITLE IconFunctions
________________________________________________________________________________________________________________________

;;
    Icon Routines for the Resource Editor
;;

________________________________________________________________________________________________________________________

;;
    ReadIconFiles        CreateIconGroup     IsIcon      DeleteIconGroupByID     GetRsrcFromId
    ShowIconIds          GugaPNGOpen         GdipCreateIconFromFileA             SavePNGicon
    DeleteIcon
;;
________________________________________________________________________________________________________________________


; https://docs.microsoft.com/en-us/windows/win32/menurc/resource-file-formats
; https://docs.microsoft.com/en-us/cpp/windows/creating-an-icon-or-other-image-image-editor-for-icons?view=vs-2019
; https://www.codeproject.com/Articles/1776/Adding-GIF-animation-using-GDI
; https://www.vbforums.com/showthread.php?813055-GDI-Workaround-ICONs
; http://masm32.com/board/index.php?topic=5810.0

;;

    Icons in Resources works a bit differently. They works together with GRPICONDIRENTRY structure
    When they are created the bitmapo part of the icon (The part that starts with the BITMAPINFOHEADER structure)
    is stored as a RT_ICON. A internal Id is created in the IMAGE_RESOURCE_DIRECTORY_ENTRY structure, generally
    starting at 1 (That will also be used as the main icon for the PE executable) up to XXXX.
    The Id is sequencial, so no matter how many icons we have (specially if we are dealing with multi format icons),
    they will always be on the form of 1, 2, 3, 4, 5, 6.
    So, if we have a single multiformat icon containing 3 different resolutions (16x16, 32x32x48x48), then their
    id will be defined as 1, 2, 3... or... x+1, x+2x x+3 (Where x is the id of the previous icons already existent)
    
    Together with the icon it must contains a gropu opf them, inserted as a GRPICONDIRENTRY structure from wihc will actually
    define the true id of the icon (even the multiformat ones). The true Id will be collected from his groipu with the 
    1st level IMAGE_RESOURCE_DIRECTORY_ENTRY.
    
    Ex:
    
     Multiple icon format
     
     a) In RT_GROUP_ICON

     Level1 
    ; RT_GROUP_ICON1
    ; IMAGE_RESOURCE_DIRECTORY
    [GrpIconImgResDir:
        GrpIconImgResDir.Characteristics: D$ 0
        GrpIconImgResDir.TimeDateStamp: D$ 0
        GrpIconImgResDir.MajorVersion: W$ 0
        GrpIconImgResDir.MinorVersion: W$ 0
        GrpIconImgResDir.NumberOfNamedEntries: W$ 0
        GrpIconImgResDir.NumberOfIdEntries: W$ 0]
    ; IMAGE_RESOURCE_DIRECTORY_ENTRY
    [GrpIcon1DirEntry:
        GrpIcon1DirEntry.Name1: Id: D$ 263 ; <--- This will be the Id of our icon (even if it is multiformat)
        GrpIcon1DirEntry.OffsetToData: D$ GrpIconImgResDirLevel2]
    
    ; level2
    ; IMAGE_RESOURCE_DIRECTORY
    [GrpIconImgResDirLevel2:
        GrpIconImgResDirLevel2.Characteristics: D$ 0
        GrpIconImgResDirLevel2.TimeDateStamp: D$ 0
        GrpIconImgResDirLevel2.MajorVersion: W$ 0
        GrpIconImgResDirLevel2.MinorVersion: W$ 0
        GrpIconImgResDirLevel2.NumberOfNamedEntries: W$ 0
        GrpIconImgResDirLevel2.NumberOfIdEntries: W$ 0]
    ; IMAGE_RESOURCE_DIRECTORY_ENTRY
    [GrpIcon1DirEntryLevel2:
        GrpIcon1DirEntryLevel2.Name1: Id: D$ 0
        GrpIcon1DirEntryLevel2.OffsetToData: D$ GrpIconImgResDirLevel3]

    ; level3 (leaf)
    ; IMAGE_RESOURCE_DIRECTORY
    [GrpIconImgResDirLevel3:
        GrpIconImgResDirLevel3.Characteristics: D$ 0
        GrpIconImgResDirLevel3.TimeDateStamp: D$ 0
        GrpIconImgResDirLevel3.MajorVersion: W$ 0
        GrpIconImgResDirLevel3.MinorVersion: W$ 0
        GrpIconImgResDirLevel3.NumberOfNamedEntries: W$ 0
        GrpIconImgResDirLevel3.NumberOfIdEntries: W$ 0]
    ; IMAGE_RESOURCE_DIRECTORY_ENTRY
    [GrpIcon1DirEntryLevel3:
        GrpIcon1DirEntryLevel3.Name1: Id: D$ 0
        GrpIcon1DirEntryLevel3.OffsetToData: D$ GRPICONDIR]

    ; level4 (actual data)
    [GRPICONDIR:
        GRPICONDIR.idReserved: W$ 0
        GRPICONDIR.idType: W$ 0
        GRPICONDIR.idCount: W$ 3] ; < ----- Total amount of multiple icons
    ; GRPICONDIRENTRY
    [GRPICONDIRENTRY1:
        GRPICONDIRENTRY1.bWidth: B$ 0
        GRPICONDIRENTRY1.bHeight: B$ 0
        GRPICONDIRENTRY1.bColorCount: B$ 0
        GRPICONDIRENTRY1.bReserved: B$ 0
        GRPICONDIRENTRY1.wPlanes: W$ 0
        GRPICONDIRENTRY1.wBitCount: W$ 0
        GRPICONDIRENTRY1.dwBytesInRes: D$ 0
        GRPICONDIRENTRY1.nId: W$ 1] ; <---------- 1st Id
    [GRPICONDIRENTRY2:
        GRPICONDIRENTRY2.bWidth: B$ 0
        GRPICONDIRENTRY2.bHeight: B$ 0
        GRPICONDIRENTRY2.bColorCount: B$ 0
        GRPICONDIRENTRY2.bReserved: B$ 0
        GRPICONDIRENTRY2.wPlanes: W$ 0
        GRPICONDIRENTRY2.wBitCount: W$ 0
        GRPICONDIRENTRY2.dwBytesInRes: D$ 0
        GRPICONDIRENTRY2.nId: W$ 2] ; <---------- 2nd Id
    [GRPICONDIRENTRY3:
        GRPICONDIRENTRY3.bWidth: B$ 0
        GRPICONDIRENTRY3.bHeight: B$ 0
        GRPICONDIRENTRY3.bColorCount: B$ 0
        GRPICONDIRENTRY3.bReserved: B$ 0
        GRPICONDIRENTRY3.wPlanes: W$ 0
        GRPICONDIRENTRY3.wBitCount: W$ 0
        GRPICONDIRENTRY3.dwBytesInRes: D$ 0
        GRPICONDIRENTRY3.nId: W$ 3] ; <---------- 3rd Id

     b) In RT_ICON

    ; IMAGE_RESOURCE_DIRECTORY
    [IMAGE_RESOURCE_DIRECTORY:
        IMAGE_RESOURCE_DIRECTORY.Characteristics: D$ 0
        IMAGE_RESOURCE_DIRECTORY.TimeDateStamp: D$ 0
        IMAGE_RESOURCE_DIRECTORY.MajorVersion: W$ 0
        IMAGE_RESOURCE_DIRECTORY.MinorVersion: W$ 0
        IMAGE_RESOURCE_DIRECTORY.NumberOfNamedEntries: W$ 0
        IMAGE_RESOURCE_DIRECTORY.NumberOfIdEntries: W$ 0]

    ; 1st entry to level1 for Icon1
    [IMAGE_RESOURCE_DIRECTORY_ENTRY:
        IMAGE_RESOURCE_DIRECTORY_ENTRY.Name1: Id: D$ 1 ; This is the same value as GRPICONDIRENTRY1 uses to identify where the icon belongs to
        IMAGE_RESOURCE_DIRECTORY_ENTRY.OffsetToData1: D$ 0]
    [IMAGE_RESOURCE_DIRECTORY_ENTRY:
        IMAGE_RESOURCE_DIRECTORY_ENTRY.Name1: Id: D$ 2 ; This is the same value as GRPICONDIRENTRY2 uses to identify where the icon belongs to
        IMAGE_RESOURCE_DIRECTORY_ENTRY.OffsetToData2: D$ 0]
    [IMAGE_RESOURCE_DIRECTORY_ENTRY:
        IMAGE_RESOURCE_DIRECTORY_ENTRY.Name1: Id: D$ 3 ; This is the same value as GRPICONDIRENTRY2 uses to identify where the icon belongs to
        IMAGE_RESOURCE_DIRECTORY_ENTRY.OffsetToData3: D$ 0]
    (...)
    
    level4 (The actual icon data is, in fact, a bitmap. Belongs to IMAGE_RESOURCE_DIRECTORY_ENTRY.OffsetToData1
    [BITMAPINFOHEADER:
        BITMAPINFOHEADER.biSize: D$ 0
        BITMAPINFOHEADER.biWidth: D$ 0
        BITMAPINFOHEADER.biHeight: D$ 0
        BITMAPINFOHEADER.biPlanes: W$ 0
        BITMAPINFOHEADER.biBitCount: W$ 0
        BITMAPINFOHEADER.biCompression: D$ 0
        BITMAPINFOHEADER.biSizeImage: D$ 0
        BITMAPINFOHEADER.biXPelsPerMeter: D$ 0
        BITMAPINFOHEADER.biYPelsPerMeter: D$ 0
        BITMAPINFOHEADER.biClrUsed: D$ 0
        BITMAPINFOHEADER.biClrImportant: D$ 0]    
        ; mask and pallete
        (.....)

    ; belonging to IMAGE_RESOURCE_DIRECTORY_ENTRY.OffsetToData2
    [BITMAPINFOHEADER:
        BITMAPINFOHEADER.biSize: D$ 0
        BITMAPINFOHEADER.biWidth: D$ 0
        BITMAPINFOHEADER.biHeight: D$ 0
        BITMAPINFOHEADER.biPlanes: W$ 0
        BITMAPINFOHEADER.biBitCount: W$ 0
        BITMAPINFOHEADER.biCompression: D$ 0
        BITMAPINFOHEADER.biSizeImage: D$ 0
        BITMAPINFOHEADER.biXPelsPerMeter: D$ 0
        BITMAPINFOHEADER.biYPelsPerMeter: D$ 0
        BITMAPINFOHEADER.biClrUsed: D$ 0
        BITMAPINFOHEADER.biClrImportant: D$ 0]    
        ; mask and pallete
        (.....)
    ; etc

[ICONDIRENTRY.bWidthDis 0
 ICONDIRENTRY.bHeightDis 1
 ICONDIRENTRY.bColorCountDis 2
 ICONDIRENTRY.bReservedDis 3
 ICONDIRENTRY.wPlanesDis 4
 ICONDIRENTRY.wBitCountDis 6
 ICONDIRENTRY.dwBytesInResDis 8
 ICONDIRENTRY.dwImageOffsetDis 12]

[Size_Of_ICONDIRENTRY 16] ; aligned
;;

; GRPICONDIRENTRY

[GRPICONDIR.idReservedDis 0
 GRPICONDIR.idTypeDis 2
 GRPICONDIR.idCountDis 4]

[Size_Of_GRPICONDIR 6]

[GRPICONDIRENTRY.bWidthDis 0
 GRPICONDIRENTRY.bHeightDis 1
 GRPICONDIRENTRY.bColorCountDis 2
 GRPICONDIRENTRY.bReservedDis 3
 GRPICONDIRENTRY.wPlanesDis 4
 GRPICONDIRENTRY.wBitCountDis 6
 GRPICONDIRENTRY.dwBytesInResDis 8
 GRPICONDIRENTRY.nIdDis 12]

[Size_Of_GRPICONDIRENTRY 14]

;[Testing: D$ 0]

Proc ReadIconFiles:
    Local @MemFile, @TmpIconMem, @TmpGrpIconMem,
          @iconCount, @InternalId, @pCurIconEntry, @iconType, @GrpIconSize
    Uses ecx, edx, esi, edi

;    call StartDecodingBitMapFile Testing
;    call GugaPNGOpen


    mov D$OtherFilePtr 0
    mov D$OtherFileLen  0
    call 'FastCRT.GetOpenFileEx' D$hwnd, OtherSaveFilter, {B$ "Choose a Icon File", 0}, {B$ 'Icon Files (*.ico)', 0 '*.ico', 0 0}, &NULL, OtherFilePtr, OtherFileLen, 0, &NULL
    On eax = 0, ExitP

    call IsIcon D$OtherFilePtr
    If eax = &FALSE
        call 'USER32.MessageBoxA' D$hwnd, {B$ "Bad Icon file", 0}, {B$ "Warning", 0}, &MB_SYSTEMMODAL
        call 'RosMem.VMemFree' D$OtherFilePtr | mov D$OtherFilePtr 0 | ExitP
        xor eax eax
        ExitP
    End_If

    mov esi D$OtherFilePtr | movzx ecx W$esi+ICONDIR.idCountDis | mov D@iconCount ecx
    movzx ecx W$esi+ICONDIR.idTypeDis | mov D@iconType ecx
    add esi Size_Of_ICONDIR ; Start of our Icon entries from where we will get their data
    mov D@pCurIconEntry esi ; current icon entry

    If D@iconType <> 1
        call 'USER32.MessageBoxA' D$hwnd, {B$ "Bad Icon file", 0}, {B$ "Warning", 0}, &MB_SYSTEMMODAL
        call 'RosMem.VMemFree' D$OtherFilePtr | mov D$OtherFilePtr 0 | ExitP
    End_If

    ; get last Item Count (will be used as an internal Id in both RT_ICON and RT_GROUP_ICON)
    mov edi D$IconList | mov eax D$edi+CustomListArray.CountDis | inc eax | mov D@InternalId eax

    ; We write both the RT_ICON and the RT_GROUP_ICON:

    ; 1st we write the Group Icon (RT_GROUP_ICON)
    ; The RT_GROUP_ICON is built on a single Memory Buuffer, no matter how many multiple icons it do have.
    ; Therefore, be carefull, when deleting it, because once you delete the main group, all the other variables
    ; Should be zeroed (and not deleted again or individually), because all of them are part of the same memory block
    mov D@MemFile 0 | lea eax D@MemFile
    mov ecx Size_Of_GRPICONDIRENTRY | imul ecx D@iconCount | add ecx Size_Of_GRPICONDIR
    call 'RosMem.VMemAlloc' eax, ecx
    mov D@TmpGrpIconMem eax

    mov edi D$GroupIconList; | inc D$edi+CustomListArray.CountDis
    mov eax D$edi+CustomListArray.CountDis | imul eax Size_Of_RosAsm_Rsrc_Data | inc D$edi+CustomListArray.CountDis
    add eax CustomListArray.DataDis | add edi eax ; points to the last empty record
    call CreateIconGroup D$OtherFilePtr, D@TmpGrpIconMem, D@InternalId;D$edi+CustomListArray.CountDis
    ;add edi CustomListArray.DataDis
    mov D$edi+RosAsm_Rsrc_Data.SizeDis eax  | mov D@GrpIconSize eax; save the size of the resource
    mov eax D@TmpGrpIconMem | mov D$edi+RosAsm_Rsrc_Data.PtrDis eax
    ; and point to the end of the GroupList
    mov esi D$GroupIconList | mov eax D$esi+CustomListArray.CountDis | imul eax Size_Of_RosAsm_Rsrc_Data | add eax CustomListArray.DataDis
    add esi eax | mov D$GroupIconListPtr esi

    ; 2nd create the Icon Data (RT_ICON including the multiformat)
    ;mov edi D$IconList | mov eax D@iconCount | add D$edi+CustomListArray.CountDis eax | add edi CustomListArray.DataDis
    mov edi D$IconList | mov eax D$edi+CustomListArray.CountDis | mov ecx D@iconCount | add D$edi+CustomListArray.CountDis ecx
    imul eax Size_Of_RosAsm_Rsrc_Data | add eax CustomListArray.DataDis | add edi eax
    .Do

        mov D@MemFile 0 | lea eax D@MemFile
        ; We could recalculate the correct size of the Bitmap inside the icon , but let´s use the full size and later we fix it
        call 'RosMem.VMemAlloc' eax, D$OtherFileLen
        mov D$edi+RosAsm_Rsrc_Data.PtrDis eax | mov D@TmpIconMem eax
        mov eax D@InternalId | mov D$edi+RosAsm_Rsrc_Data.IdDis eax
        ; get the size of the icon entry and copy it to our output
        mov esi D@pCurIconEntry | mov eax D$esi+ICONDIRENTRY.dwBytesInResDis | mov ecx D$esi+ICONDIRENTRY.dwImageOffsetDis
        mov D$edi+RosAsm_Rsrc_Data.SizeDis eax | add D@pCurIconEntry Size_Of_ICONDIRENTRY
        ; Now do the same for the icon data
        add ecx D$OtherFilePtr
        call 'RosMem.FastMemcpy' D@TmpIconMem, ecx, eax

        add edi Size_Of_RosAsm_Rsrc_Data

        inc D@InternalId
        dec D@iconCount
    .Loop_Until D@iconCount = 0

    ;call DeleteIconGroupByID D$GroupIconList, D$IconList, 1
    ;call ResourceReorder D@pIconList, ecx, StartRsrcSort
    mov eax D$IconList | mov ecx D$eax+CustomListArray.CountDis | add eax CustomListArray.DataDis
    call 'FastCRT.qsort' eax, ecx, Size_Of_RosAsm_Rsrc_Data, StartRsrcSort

    mov B$OnIconLoad &TRUE
        mov eax D$GroupIconList | dec D$eax+CustomListArray.CountDis
        call AskForResID eax, D@TmpGrpIconMem, D@GrpIconSize
    mov B$OnIconLoad &FALSE

    mov eax D$GroupIconList | mov ecx D$eax+CustomListArray.CountDis | add eax CustomListArray.DataDis
    call 'FastCRT.qsort' eax, ecx, Size_Of_RosAsm_Rsrc_Data, StartRsrcSort

    ; finally release the allocated data
    call 'RosMem.VMemFree' D$OtherFilePtr | mov D$OtherFilePtr 0

EndP
________________________________________________________________________________________________________________________

________________________________________________________________________________________________________________________

; Eax return the total size of thefilled resource
Proc CreateIconGroup:
    Arguments @Input, @Output, @IdStart
    Local @InternalId, @iconCount, @Return
    Uses esi, edi

    mov esi D@Input
    movzx eax W$esi+ICONDIR.idCountDis | mov D@iconCount eax
    imul eax Size_Of_GRPICONDIRENTRY | add eax Size_Of_GRPICONDIR | mov D@Return eax
    mov edi D@Output
    mov eax D$esi+ICONDIR.idReservedDis | mov D$edi+GRPICONDIR.idReservedDis eax
    mov ax W$esi+ICONDIR.idCountDis | mov W$edi+GRPICONDIR.idCountDis ax
    add esi Size_Of_ICONDIR
    add edi Size_Of_GRPICONDIR

    mov eax D@IdStart | mov D@InternalId eax
    ; at esi we have the start of our Icon data (ICONDIRENTRY)
    .Do
        ; copy all bytes from bWidth to bReserved
        mov eax D$esi+ICONDIRENTRY.bWidthDis | mov D$edi+GRPICONDIRENTRY.bWidthDis eax
        ; copy all Words from wPlanes to wBitCount
        mov eax D$esi+ICONDIRENTRY.wPlanesDis | mov D$edi+GRPICONDIRENTRY.wPlanesDis eax
        mov eax D$esi+ICONDIRENTRY.dwBytesInResDis | mov D$edi+GRPICONDIRENTRY.dwBytesInResDis eax
        mov eax D@InternalId | mov W$edi+GRPICONDIRENTRY.nIdDis ax ; we can açlso have a maximum of 65535 icons in the resource section

        add esi Size_Of_ICONDIRENTRY
        add edi Size_Of_GRPICONDIRENTRY
        inc D@InternalId
        dec D@iconCount
    .Loop_Until D@iconCount = 0

    mov eax D@Return

EndP
________________________________________________________________________________________________________________________

[Size_Of_BITMAPV2INFOHEADER 52]
[Size_Of_BITMAPV3INFOHEADER 56]
[Size_Of_BITMAPV4INFOHEADER 108]
[Size_Of_BITMAPV5INFOHEADER 124]

[PNG_FILE_HEADER:
 PNG_FILE_HEADER.Signature1: D$ 0
 PNG_FILE_HEADER.Signature2: D$ 0
 PNG_FILE_HEADER.ChunkLenght: D$ 0
 PNG_FILE_HEADER.IHDRSignature: D$ 0
 PNG_FILE_HEADER.ImgWidth: D$ 0
 PNG_FILE_HEADER.ImgHeight: D$ 0
 PNG_FILE_HEADER.BitDepth: B$ 0
 PNG_FILE_HEADER.ColorType: B$ 0
 PNG_FILE_HEADER.CompressionMethod: B$ 0
 PNG_FILE_HEADER.FilterMethod: B$ 0
 PNG_FILE_HEADER.InterlacedMethod: B$ 0]

[PNG_FILE_HEADER.Signature1Dis 0
 PNG_FILE_HEADER.Signature2Dis 4
 PNG_FILE_HEADER.ChunkLenghtDis 8
 PNG_FILE_HEADER.IHDRSignatureDis 12
 PNG_FILE_HEADER.ImgWidthDis 16
 PNG_FILE_HEADER.ImgHeightDis 20
 PNG_FILE_HEADER.BitDepthDis 24
 PNG_FILE_HEADER.ColorTypeDis 25
 PNG_FILE_HEADER.CompressionMethodDis 26
 PNG_FILE_HEADER.FilterMethodDis 27
 PNG_FILE_HEADER.InterlacedMethodDis 28]
[Size_Of_PNG_FILE_HEADER 32]

Proc IsIcon:
    Arguments @pFile
    Local @iCount
    Uses esi

    mov esi D@pFile
    movzx eax W$esi+ICONDIR.idCountDis | mov D@iCount eax

    .If W$esi+ICONDIR.idTypeDis <> 1
        xor eax eax
    .Else
        add esi Size_Of_ICONDIR
        .Do
            mov eax D$esi+ICONDIRENTRY.dwImageOffsetDis | add eax D@pFile
            If_Or D$eax+BITMAPINFOHEADER.biSizeDis = Size_Of_BITMAPINFOHEADER, D$eax+BITMAPINFOHEADER.biSizeDis = Size_Of_BITMAPV2INFOHEADER,
                  D$eax+BITMAPINFOHEADER.biSizeDis = Size_Of_BITMAPV3INFOHEADER, D$eax+BITMAPINFOHEADER.biSizeDis = Size_Of_BITMAPV4INFOHEADER,
                  D$eax+BITMAPINFOHEADER.biSizeDis = Size_Of_BITMAPV5INFOHEADER
            Else_If_And D$eax+PNG_FILE_HEADER.Signature1Dis = 0474E5089, D$eax+PNG_FILE_HEADER.Signature2Dis = 0A1A0A0D, D$eax+PNG_FILE_HEADER.IHDRSignatureDis = 052444849 ; New icon with PNG inserted. Bytes = "089+PNG+0D+0A+01A+0A", followed by the IHDR chunk (Signature = 'IHDR')
            Else
                xor eax eax
                ExitP
            End_If

            add esi Size_Of_ICONDIRENTRY
            dec D@iCount
        .Loop_Until D@iCount = 0
        mov eax &TRUE
    .End_If

EndP
________________________________________________________________________________________________________________________

Proc IsPNGIcon:
    Arguments @pFile
    Local @iCount
    Uses esi

    mov esi D@pFile
    movzx eax W$esi+ICONDIR.idCountDis | mov D@iCount eax

    .If W$esi+ICONDIR.idTypeDis <> 1
        xor eax eax
    .Else
        add esi Size_Of_ICONDIR
        .Do
            mov eax D$esi+ICONDIRENTRY.dwImageOffsetDis | add eax D@pFile
            If_And D$eax+PNG_FILE_HEADER.Signature1Dis = 0474E5089, D$eax+PNG_FILE_HEADER.Signature2Dis = 0A1A0A0D, D$eax+PNG_FILE_HEADER.IHDRSignatureDis = 052444849 ; New icon with PNG inserted. Bytes = "089+PNG+0D+0A+01A+0A", followed by the IHDR chunk (Signature = 'IHDR')
            Else
                xor eax eax
                ExitP
            End_If

            add esi Size_Of_ICONDIRENTRY
            dec D@iCount
        .Loop_Until D@iCount = 0
        mov eax &TRUE
    .End_If

EndP
________________________________________________________________________________________________________________________

Proc ShowIconIds:

    mov D$WhatRsrcControlsCommand RSRC_SHOW_INFO
    call IconView D$IconList, D$GroupIconList

EndP
___________________________________________________________________________________________

[IDD_ICON_VIEW 120]
[IDC_BTN_ICONVIEW_NEXT 3]
[IDC_BTN_ICONVIEW_PREV 4]
[IDC_ICONVIEW_SHOWID 5]
[IDC_COMBOVIEW_SHOWICONS 6] ; combobox ccontrol
[IDC_STATIC_DISPLAYICONS 7]

[IconGroupedList: D$ 0 #3]

[IconGroupedList.TypeDis 0
 IconGroupedList.pIconListDis 4
 IconGroupedList.pGroupIconListDis 8]

[Size_Of_IconGroupedList 12]
; DebugDialog_OnChangeRegisterTab
Proc IconView:
    Arguments @pIconList, @pGroupIconList
    Local @GdiplusToken
    Structure @GDIPLUS_STARTINPUT 16, @GDIPLUS_STARTINPUT.GdiplusVersionDis 0, @GDIPLUS_STARTINPUT.DebugEventCallbackDis 4,
                                      @GDIPLUS_STARTINPUT.SuppressBackgroundThreadDis 8, @GDIPLUS_STARTINPUT.SuppressExternalCodecsDis 12
    Uses ecx, edx

    call 'Rosmem.ZeroMemory' D@GDIPLUS_STARTINPUT, Size_of_GDIPLUS_STARTINPUT ; Initialize all to 0, except version
    mov D@GDIPLUS_STARTINPUT.GdiplusVersionDis 1
    lea eax D@GdiplusToken | mov D$eax 0
    call 'gdiplus.GdiplusStartup' eax, D@GDIPLUS_STARTINPUT, &NULL

    mov eax D@pGroupIconList
    If D$eax+CustomListArray.CountDis = 0
        call 'USER32.MessageBoxA' D$hwnd, {B$ "No Icon in This file", 0}, {B$ "Warning", 0}, &MB_SYSTEMMODAL
    Else
        mov edi IconGroupedList
        mov D$edi+IconGroupedList.TypeDis 1
        mov eax D@pIconList | mov D$edi+IconGroupedList.pIconListDis eax
        mov eax D@pGroupIconList | mov D$edi+IconGroupedList.pGroupIconListDis eax
        call 'USER32.DialogBoxParamA' D$hinstance, IDD_ICON_VIEW, &NULL, IconProc, edi
    End_If
    call 'gdiplus.GdiplusShutdown' D@GdiplusToken

EndP
___________________________________________________________________________________________

[Rsrc_hIcon: D$ 0]

;;
[GRPICONDIRENTRY.bWidthDis 0
 GRPICONDIRENTRY.bHeightDis 1
 GRPICONDIRENTRY.bColorCountDis 2
 GRPICONDIRENTRY.bReservedDis 3
 GRPICONDIRENTRY.wPlanesDis 4
 GRPICONDIRENTRY.wBitCountDis 6
 GRPICONDIRENTRY.dwBytesInResDis 8
 GRPICONDIRENTRY.nIdDis 12]
;;

[RsrcIconNfo:
 RsrcIconNfo.Width: D$ 0
 RsrcIconNfo.Height: D$ 0
 RsrcIconNfo.IconDataId: D$ 0
 RsrcIconNfo.IconDataPtr: D$ 0
 RsrcIconNfo.Size: D$ 0]

[RsrcIconNfo.WidthDis 0
 RsrcIconNfo.HeightDis 4
 RsrcIconNfo.IconDataIdDis 8
 RsrcIconNfo.IconDataPtrDis 12
 RsrcIconNfo.SizeDis 16]

[Size_of_RsrcIconNfo 20]

[WhatIconListPtr: D$ 0
 WhatIconCount: D$ 0
 IconListOrigin: D$ 0
 IconListLast: D$ 0
 IconWhatRsrcControlsCommand: D$ 0]
; DataViewDialog_OnCommand
Proc IconProc:
    Arguments @Adressee, @Message, @wParam, @lParam
    Local @lpBmpData, @hBitmap, @hDC, @pIconData, @hCtl, @CtrlId, @NotificationCode

    pushad

    ...If D@Message = &WM_COMMAND
        HIWORD D@wParam | mov D@NotificationCode eax
        LOWORD D@wParam | mov D@CtrlId eax
        mov eax D@lParam | mov D@hCtl eax
        ..If D@wParam = &IDOK

            .If D$WhatRsrcControlsCommand = RSRC_DELETE_VALUE
                call 'USER32.MessageBoxA' D@Adressee, {B$ 'Delete this Icon Resource ?', 0}, {B$ 'Warning !', 0}, &MB_ICONQUESTION+&MB_YESNO+&MB_SYSTEMMODAL
                If eax = &IDYES
                    call ReleaseThisResourceMemory D$WhatDialogListPtr
                    mov eax D$ListOrigin | sub eax CustomListArray.DataDis | dec D$eax ; we are subtracting to we go back to the star of the List in order to decrease it´s  counter
                    call 'GDI32.DeleteObject' D$Rsrc_hIcon | mov D$Rsrc_hIcon 0
                    call 'User32.EndDialog' D@Adressee, 0
                End_If
            .Else_If D$WhatRsrcControlsCommand = RSRC_SAVE_VALUE
                call 'USER32.MessageBoxA' D@Adressee, {B$ 'Save this Icon Resource to disk ?', 0}, {B$ 'Warning !', 0}, &MB_ICONQUESTION+&MB_YESNO+&MB_SYSTEMMODAL
                If eax = &IDYES
                    call CreateBMPImageFromMemory D@Adressee, D$WhatDialogListPtr
                    call 'GDI32.DeleteObject' D$Rsrc_hIcon | mov D$Rsrc_hIcon 0
                    call 'User32.EndDialog' D@Adressee, 0
                End_If
            .Else
                call 'GDI32.DeleteObject' D$Rsrc_hIcon | mov D$Rsrc_hIcon 0
                call 'User32.EndDialog' D@Adressee, 0
            .End_If

        ..Else_If D@wParam = &IDCANCEL

             call 'GDI32.DeleteObject' D$Rsrc_hIcon | mov D$Rsrc_hIcon 0
             call 'User32.EndDialog' D@Adressee 0

        ..Else_If D@wParam = IDC_BTN_BMPVIEW_NEXT                        ; >>>>

            mov eax D$ListLast
            .If D$WhatDialogListPtr < eax
                add D$WhatDialogListPtr Size_Of_RsrcList
                mov eax D$WhatDialogListPtr
                call SetRsrcIdText D@Adressee, IDC_ICONVIEW_SHOWID, D$eax+RosAsm_Rsrc_Data.IdDis, RsrcIdText

                ; delete the old object and create a new one
                call 'GDI32.DeleteObject' D$Rsrc_hIcon
                call FillComboBoxData D@Adressee, IDC_COMBOVIEW_SHOWICONS, D$WhatDialogListPtr, D$WhatDialogCount
                mov D@pIconData eax

                mov ecx eax ; save old height
                mov eax D$ecx+BITMAPINFOHEADER.biWidthDis | mov ebx D$ecx+BITMAPINFOHEADER.biHeightDis
                mov D$ecx+BITMAPINFOHEADER.biHeightDis eax

                call 'FastCrt.CreatehBitmapFromBmpNfo' D@pIconData
                mov D$Rsrc_hIcon eax
                mov ecx D@pIconData | mov D$ecx+BITMAPINFOHEADER.biHeightDis ebx ; restore old height

                call 'user32.GetDlgItem' D@Adressee, IDC_STATIC_DISPLAYICONS
                ;call 'USER32.RedrawWindow' D@Adressee 0, 0, &RDW_ERASE+&RDW_INVALIDATE+&RDW_INTERNALPAINT
                call 'USER32.RedrawWindow' eax 0, 0, &RDW_ERASE+&RDW_INVALIDATE+&RDW_INTERNALPAINT
                call 'user32.UpdateWindow' D@Adressee
            .End_If

        ..Else_If D@wParam = IDC_BTN_BMPVIEW_PREV                        ; <<<<

            mov eax D$ListOrigin
            .If D$WhatDialogListPtr > eax
                sub D$WhatDialogListPtr Size_Of_RsrcList
                mov eax D$WhatDialogListPtr
                call SetRsrcIdText D@Adressee, IDC_ICONVIEW_SHOWID, D$eax+RosAsm_Rsrc_Data.IdDis, RsrcIdText

                ; delete the old object and create a new one
                call 'GDI32.DeleteObject' D$Rsrc_hIcon
                call FillComboBoxData D@Adressee, IDC_COMBOVIEW_SHOWICONS, D$WhatDialogListPtr, D$WhatDialogCount
                mov D@pIconData eax

                mov ecx eax ; save old height
                mov eax D$ecx+BITMAPINFOHEADER.biWidthDis | mov ebx D$ecx+BITMAPINFOHEADER.biHeightDis
                mov D$ecx+BITMAPINFOHEADER.biHeightDis eax

;                mov eax D$WhatDialogListPtr
;                mov ecx D$eax+RosAsm_Rsrc_Data.PtrDis
                call 'FastCrt.CreatehBitmapFromBmpNfo' ecx
                mov D$Rsrc_hIcon eax

                mov ecx D@pIconData | mov D$ecx+BITMAPINFOHEADER.biHeightDis ebx ; restore old height

                call 'user32.GetDlgItem' D@Adressee, IDC_STATIC_DISPLAYICONS
                ; redraw the windows only after createing the new object

                ;call 'USER32.RedrawWindow' D@Adressee, 0, 0, &RDW_ERASE+&RDW_INVALIDATE+&RDW_INTERNALPAINT
                call 'USER32.RedrawWindow' eax 0, 0, &RDW_ERASE+&RDW_INVALIDATE+&RDW_INTERNALPAINT
                call 'user32.UpdateWindow' D@Adressee

                ;call 'USER32.RedrawWindow' D@Adressee, 0, 0, &RDW_ERASE+&RDW_INVALIDATE+&RDW_INTERNALPAINT


                ;call 'user32.GetDlgItem' D@Adressee, IDC_STATIC_DISPLAYICONS
                ;call On_WmPaintBmpRsrc eax, D$Rsrc_hIcon
                ;call 'USER32.RedrawWindow' D@Adressee, 0, 0, &RDW_ERASE+&RDW_INVALIDATE+&RDW_INTERNALPAINT
                ;call 'user32.UpdateWindow' D@Adressee

                ;call 'user32.GetDlgItem' D@Adressee, IDC_STATIC_DISPLAYICONS
                ;call 'USER32.InvalidateRect' eax, &NULL, &TRUE
            .End_If

        ..Else_if_And D@CtrlId = IDC_COMBOVIEW_SHOWICONS, D@NotificationCode = &CBN_SELCHANGE

            ; delete the old object and create a new one
            call 'GDI32.DeleteObject' D$Rsrc_hIcon
            call 'User32.SendMessageA' D@hCtl, &CB_GETCURSEL, 0, 0
            call GetComboBoxDataFromId D@Adressee, IDC_COMBOVIEW_SHOWICONS, D$WhatDialogListPtr, D$WhatDialogCount, eax
            If eax <> 0
                mov D@pIconData eax
                mov ecx eax ; save old height
                mov eax D$ecx+BITMAPINFOHEADER.biWidthDis | mov ebx D$ecx+BITMAPINFOHEADER.biHeightDis
                mov D$ecx+BITMAPINFOHEADER.biHeightDis eax
                call 'FastCrt.CreatehBitmapFromBmpNfo' ecx
                mov D$Rsrc_hIcon eax
                mov ecx D@pIconData | mov D$ecx+BITMAPINFOHEADER.biHeightDis ebx ; restore old height
                ;call 'user32.GetDlgItem' D@Adressee, IDC_STATIC_DISPLAYICONS
                ; redraw the windows only after createing the new object
                ;call 'USER32.RedrawWindow' D@Adressee, 0, 0, &RDW_ERASE+&RDW_INVALIDATE+&RDW_INTERNALPAINT
;                call 'USER32.RedrawWindow' eax 0, 0, &RDW_ERASE+&RDW_INVALIDATE+&RDW_INTERNALPAINT
;                call 'user32.UpdateWindow' D@Adressee

                ;call 'USER32.RedrawWindow' D@Adressee, 0, 0, &RDW_ERASE+&RDW_INVALIDATE+&RDW_INTERNALPAINT

;;
                call 'user32.GetDlgItem' D@Adressee, IDC_STATIC_DISPLAYICONS
                call On_WmPaintBmpRsrc eax, D$Rsrc_hIcon
                call 'USER32.RedrawWindow' D@Adressee, 0, 0, &RDW_ERASE+&RDW_INVALIDATE+&RDW_INTERNALPAINT
                call 'user32.UpdateWindow' D@Adressee
;;
                ;call 'user32.GetDlgItem' D@Adressee, IDC_STATIC_DISPLAYICONS
               ; call 'USER32.InvalidateRect' eax, &NULL, &TRUE
               ; call 'user32.UpdateWindow' D@Adressee
;                call 'user32.GetDlgItem' D@Adressee, IDC_STATIC_DISPLAYICONS
;                call 'USER32.RedrawWindow' eax 0, 0, &RDW_ERASE+&RDW_INVALIDATE+&RDW_INTERNALPAINT
                ;call 'user32.GetDlgItem' D@Adressee, IDC_STATIC_DISPLAYICONS

                ;call 'USER32.GetDC' eax
                ;call 'USER32.ReleaseDC' D@hCtl, eax

                ;call 'USER32.RedrawWindow' D@Adressee, 0, 0, &RDW_ERASE+&RDW_INVALIDATE+&RDW_INTERNALPAINT
                call 'USER32.InvalidateRect' D@Adressee, &NULL, &TRUE
                call 'user32.UpdateWindow' D@Adressee

            End_If
        ..End_If

    ...Else_If D@Message = &WM_CLOSE

        call 'GDI32.DeleteObject' D$Rsrc_hIcon | mov D$Rsrc_hIcon 0
        call 'User32.EndDialog' D@Adressee, &NULL

;    ...Else_If D@Message = &WM_NOTIFY

 ;       call On_Notity_RsrcIcon D@Adressee, D@lParam


    ...Else_If D@Message = &WM_PAINT

        call On_WmPaintIconRsrc D@Adressee , D$RsrcIconNfo.IconDataPtr, D$RsrcIconNfo.Size, D$Rsrc_hIcon
;        call 'user32.GetDlgItem' D@Adressee, IDC_STATIC_DISPLAYICONS
;        call On_WmPaintBmpRsrc eax, D$Rsrc_hIcon
        ;call On_WmPaintBmpRsrc D@Adressee, D$Rsrc_hIcon


    ...Else_If D@Message = &WM_INITDIALOG

        ; WhatDialogListPtr Will Point to the gripu list we need to get the bitmap related to it
        If D$Rsrc_hIcon <> 0 ; Should not happen, but, just in case some weird error causes the hBitmap not being previosly deleted, we safely delete it here
            call 'GDI32.DeleteObject' D$Rsrc_hIcon | mov D$Rsrc_hIcon 0
        End_If
        mov eax D@lParam; | mov ecx D$eax+IconGroupedList.pGroupIconListDis
        ;call RsrcGetInitialData D@lParam, WhatDialogListPtr, ListOrigin, ListLast, WhatDialogCount
        call RsrcGetInitialData D$eax+IconGroupedList.pGroupIconListDis, WhatDialogListPtr, ListOrigin, ListLast, WhatDialogCount
        call RsrcGetInitialData D$eax+IconGroupedList.pIconListDis, WhatIconListPtr, IconListOrigin, IconListLast, WhatIconCount
        mov eax D$WhatDialogListPtr
        call SetRsrcIdText D@Adressee, IDC_ICONVIEW_SHOWID, D$eax+RosAsm_Rsrc_Data.IdDis, RsrcIdText

        call 'USER32.SetClassLongA' D@Adressee, &GCL_HICON, D$wc.hIcon
        If D$WhatRsrcControlsCommand = RSRC_DELETE_VALUE
            mov eax {B$ "Icon Delete", 0}
            call 'USER32.SetWindowTextA' D@Adressee, eax
            call 'User32.SetDlgItemTextA' D@Adressee, &IDOK, {B$ "Delete", 0}
        Else_If D$WhatRsrcControlsCommand = RSRC_SAVE_VALUE
            mov eax {B$ "Icon Save to Disk", 0}
            call 'USER32.SetWindowTextA' D@Adressee, eax
            call 'User32.SetDlgItemTextA' D@Adressee, &IDOK, {B$ "Save", 0}
        Else
            mov eax {B$ "Icon View", 0}
            call 'USER32.SetWindowTextA' D@Adressee, eax
            call 'User32.SetDlgItemTextA' D@Adressee, &IDOK, {B$ "Ok", 0}
        End_If


        call GetRsrcIconNfo D$WhatDialogListPtr, D$WhatDialogCount, D$WhatIconListPtr, D$WhatIconCount, RsrcIconNfo, 0
        On eax = 0, ExitP
        ;call IsPNGIcon D$RsrcIconNfo.IconDataPtr

        ;mov eax D$WhatDialogListPtr
        ;mov ecx D$eax+RosAsm_Rsrc_Data.PtrDis
        ;call 'FastCrt.CreatehBitmapFromBmpNfo' ecx
        mov ecx D$RsrcIconNfo.IconDataPtr
        ;mov eax D$ecx+BITMAPINFOHEADER.biWidthDis | mov D$ecx+BITMAPINFOHEADER.biHeightDis eax
        mov eax D$ecx+BITMAPINFOHEADER.biWidthDis | mov ebx D$ecx+BITMAPINFOHEADER.biHeightDis
        mov D$ecx+BITMAPINFOHEADER.biHeightDis eax
        call 'FastCrt.CreatehBitmapFromBmpNfo' D$RsrcIconNfo.IconDataPtr
        mov D$Rsrc_hIcon eax
        mov D$ecx+BITMAPINFOHEADER.biHeightDis ebx

        call FillComboBoxData D@Adressee, IDC_COMBOVIEW_SHOWICONS, D$WhatDialogListPtr, D$WhatDialogCount

    ...Else

       popad | mov eax &FALSE | ExitP

    ...End_If

    popad | mov eax &TRUE

EndP
___________________________________________________________________________________________

Proc GetComboBoxDataFromId:
    Arguments @hWnd, @CtlId, @CurGroupIconList, @GroupIconCount, @IdToFind
    Local @hClt, @TotalIconsInCurGroup, @MaxIconInGroup, @InternalIconID, @pIconData
    Uses ecx, edx, esi, ebx

    ;call 'User32.GetDlgItem' D@hWnd, D@CtlId | mov D@hClt eax
    ;call 'User32.SendMessageA' eax, &CB_RESETCONTENT, 0, 0

    call GetIconCountFromGroupIcon D@CurGroupIconList
    mov D@TotalIconsInCurGroup eax
    mov D@MaxIconInGroup eax
    call GetIconInternalIdFromGroupIcon D@CurGroupIconList
    mov D@InternalIconID eax
    call GetRsrcFromId D$IconList, eax
    mov esi eax
    mov D@pIconData eax

    call GetRsrcIconNfo D@CurGroupIconList, D@GroupIconCount, esi, D@MaxIconInGroup, RsrcIconNfo, D@IdToFind
    mov eax D$RsrcIconNfo.IconDataPtr;esi+RosAsm_Rsrc_Data.PtrDis
    ExitP

    ;call 'User32.SendMessageA' D@hClt, &CB_RESETCONTENT, 0, 0
    xor ebx ebx
    .Do
        call GetRsrcIconNfo D@CurGroupIconList, D@GroupIconCount, esi, D@MaxIconInGroup, RsrcIconNfo, ebx
        mov eax D$RsrcIconNfo.IconDataId
        If D@IdToFind = eax
            mov eax D$esi+RosAsm_Rsrc_Data.PtrDis
            ExitP
        ;C_call 'FastCRT.FormatStr' IconComboBoxString, {'Id = %d (%d x %d)' 0}, D$RsrcIconNfo.IconDataId, D$RsrcIconNfo.Width, D$RsrcIconNfo.Height
        ;call 'User32.SendMessageA' D@hClt, &CB_ADDSTRING, 0, IconComboBoxString
        End_If
        inc ebx
        add esi Size_Of_RsrcList
        dec D@TotalIconsInCurGroup
    .Loop_Until D@TotalIconsInCurGroup = 0

    ;call 'User32.SendMessageA' D@hClt, &CB_SETCURSEL, 0, 0
    ;call 'User32.SendMessageA' D@hWnd, &WM_COMMAND, (&CBN_SELCHANGE shl 16 or IDC_COMBOVIEW_SHOWICONS), D@hClt
    xor eax eax
    ;mov esi D@pIconData
    ;mov eax D$esi+RosAsm_Rsrc_Data.PtrDis

EndP
___________________________________________________________________________________________
; IDC_COMBOVIEW_SHOWICONS

[IconComboBoxString: B$ 0 #256]

Proc FillComboBoxData:
    Arguments @hWnd, @CtlId, @CurGroupIconList, @GroupIconCount
    Local @hClt, @TotalIconsInCurGroup, @MaxIconInGroup, @InternalIconID, @pIconData
    Uses ecx, edx, esi, ebx

    call 'User32.GetDlgItem' D@hWnd, D@CtlId | mov D@hClt eax
    call 'User32.SendMessageA' eax, &CB_RESETCONTENT, 0, 0

    call GetIconCountFromGroupIcon D@CurGroupIconList
    mov D@TotalIconsInCurGroup eax
    mov D@MaxIconInGroup eax
    call GetIconInternalIdFromGroupIcon D@CurGroupIconList
    mov D@InternalIconID eax
    call GetRsrcFromId D$IconList, eax
    mov esi eax
    mov D@pIconData eax

    ;call 'User32.SendMessageA' D@hClt, &CB_RESETCONTENT, 0, 0
    xor ebx ebx
    .Do
        call GetRsrcIconNfo D@CurGroupIconList, D@GroupIconCount, esi, D@MaxIconInGroup, RsrcIconNfo, ebx
        C_call 'FastCRT.FormatStr' IconComboBoxString, {'Id = %d (%d x %d)' 0}, D$RsrcIconNfo.IconDataId, D$RsrcIconNfo.Width, D$RsrcIconNfo.Height
        call 'User32.SendMessageA' D@hClt, &CB_ADDSTRING, 0, IconComboBoxString
        inc ebx
        add esi Size_Of_RsrcList
        dec D@TotalIconsInCurGroup
    .Loop_Until D@TotalIconsInCurGroup = 0

    call 'User32.SendMessageA' D@hClt, &CB_SETCURSEL, 0, 0
    call 'User32.SendMessageA' D@hWnd, &WM_COMMAND, (&CBN_SELCHANGE shl 16 or IDC_COMBOVIEW_SHOWICONS), D@hClt

    mov esi D@pIconData
    mov eax D$esi+RosAsm_Rsrc_Data.PtrDis

EndP
___________________________________________________________________________________________

Proc GetIconCountFromGroupIcon:
    Arguments @pCurGroupNfo
    Uses esi

    mov esi D@pCurGroupNfo
    mov eax D$esi+RsrcList.DataPointerDis
    movzx eax W$eax+GRPICONDIR.idCountDis

EndP

Proc GetIconInternalIdFromGroupIcon:
    Arguments @pCurGroupNfo
    Uses esi

    mov esi D@pCurGroupNfo
    mov eax D$esi+RsrcList.DataPointerDis
    add eax Size_Of_GRPICONDIR
    movzx eax W$eax+GRPICONDIRENTRY.nIdDis

EndP
___________________________________________________________________________________________

; fills the icon information from the group list
Proc GetRsrcIconNfo:
    Arguments @pCurGroupNfo, @GroupCount, @pCurIconNfo, @IconCount, @pOutput, @IdPos
    Uses esi, edi, ecx

    mov esi D@pCurGroupNfo
    mov edi D@pOutput
    ;movzx ecx W$esi+GRPICONDIR.idCountDis
    ;mov ecx D@GroupCount;$esi+CustomListArray.CountDis
    ;dec ecx
    mov eax D@IdPos
    If eax > D@GroupCount;ecx
        mov eax D@GroupCount;ecx
    ;Else
        ;inc eax
    End_If

    ;imul eax Size_Of_GRPICONDIRENTRY | add eax Size_Of_GRPICONDIR | add esi eax
    ;imul eax Size_Of_RsrcList | add eax esi |
    mov eax D@pCurGroupNfo
    mov esi D$eax+RsrcList.DataPointerDis | add esi Size_Of_GRPICONDIR
    mov eax D@IdPos | imul eax Size_Of_GRPICONDIRENTRY | add esi eax
    movzx eax B$esi+GRPICONDIRENTRY.bWidthDis | mov D$edi+RsrcIconNfo.WidthDis eax
    movzx eax B$esi+GRPICONDIRENTRY.bHeightDis | mov D$edi+RsrcIconNfo.HeightDis eax
    mov eax D$esi+GRPICONDIRENTRY.dwBytesInResDis | mov D$edi+RsrcIconNfo.SizeDis eax
    movzx eax B$esi+GRPICONDIRENTRY.nIdDis | mov D$edi+RsrcIconNfo.IconDataIdDis eax

    mov esi D@pCurIconNfo
    mov ecx D@IconCount;$esi+CustomListArray.CountDis
    ;add esi CustomListArray.DataDis

    Do
        mov eax D$esi+RosAsm_Rsrc_Data.IdDis
        If eax = D$edi+RsrcIconNfo.IconDataIdDis
            mov eax D$esi+RosAsm_Rsrc_Data.PtrDis | mov D$edi+RsrcIconNfo.IconDataPtrDis eax
            mov eax &TRUE
            ExitP
        End_If
        add esi Size_Of_RosAsm_Rsrc_Data
        dec ecx
    Loop_Until ecx = 0

    xor eax eax

EndP
___________________________________________________________________________________________

;;
    Delete full icon group and all data (multiformat icons will be deleted as well)
;;

Proc DeleteIconGroupById:
    Arguments @pIconGroupList, @pIconList, @IdToDelete
    Local @GrpIconRsrcCount, @pStartGrp, @iCount, @TotalImages

    call GetRsrcFromId D@pIconGroupList, D@IdToDelete
    On eax = 0, ExitP
    mov D@pStartGrp eax

    ; get the icon data (all icon data if we are dealign with multi format)
    mov esi D$eax+RosAsm_Rsrc_Data.PtrDis
    ;mov ecx D$esi+GRPICONDIR.idCountDis | mov D@iCount ecx | mov D@TotalImages ecx
    movzx ecx W$esi+GRPICONDIR.idCountDis | mov D@iCount ecx | mov D@TotalImages ecx
    add esi Size_Of_GRPICONDIR


    Do
        movzx eax W$esi+GRPICONDIRENTRY.nIdDis
        call GetRsrcFromId D@pIconList, eax
        mov edi eax
        mov D$edi+RosAsm_Rsrc_Data.IdDis 0
        mov D$edi+RosAsm_Rsrc_Data.SizeDis 0
        call 'RosMem.VMemFree' D$edi+RosAsm_Rsrc_Data.PtrDis
        mov D$edi+RosAsm_Rsrc_Data.PtrDis 0

        add esi Size_Of_GRPICONDIRENTRY
        dec D@iCount
    Loop_Until D@iCount = 0

    mov edi D@pStartGrp
    mov D$edi+RosAsm_Rsrc_Data.IdDis 0
    mov D$edi+RosAsm_Rsrc_Data.SizeDis 0
    call 'RosMem.VMemFree' D$edi+RosAsm_Rsrc_Data.PtrDis
    mov D$edi+RosAsm_Rsrc_Data.PtrDis 0

    mov edi D@pIconList
    mov eax D@TotalImages | mov ecx D$edi+CustomListArray.CountDis | sub D$edi+CustomListArray.CountDis eax
    ;mov edi D@pIconGroupList | dec D$edi+CustomListArray.CountDis

    ; Now we finally need to sort both
    call ResourceReorder D@pIconList, ecx, StartRsrcSort

    mov edi D@pIconGroupList | mov ecx D$edi+CustomListArray.CountDis | dec D$edi+CustomListArray.CountDis
    call ResourceReorder D@pIconGroupList, ecx, StartRsrcSort

EndP
__________________________________________________________________________________________________________________________

;;
    On sucess, return the pointer to the Rsrc data structure related to the RosAsm_Rsrc_Data structure
    On failure, return 0
;;

Proc GetRsrcFromId:
    Arguments @pRsrsList, @IdToFind
    Local @iCount
    Uses esi

    xor eax eax
    On D@pRsrsList = 0, ExitP ; No resouces list was built yet
    mov esi D@pRsrsList
    mov eax D$esi+CustomListArray.CountDis
    On eax = 0, ExitP

    add esi CustomListArray.DataDis
    mov D@iCount eax
    mov eax D@IdToFind
    Do
        .If D$esi+RosAsm_Rsrc_Data.IdDis = eax
            mov eax esi;D$esi+RosAsm_Rsrc_Data.PtrDis |  mov ecx D@Output | mov D$ecx eax
            ;mov eax D$esi+RosAsm_Rsrc_Data.SizeDis
            ExitP
        .End_If
        add esi Size_Of_RosAsm_Rsrc_Data
        dec D@iCount
    Loop_Until D@iCount = 0
    xor eax eax

EndP

__________________________________________________________________________________________________________________________

[UserIconHandle: ?]

[ICONINFO:
 ICONINFO_fIcon: D$ &TRUE
 ICONINFO_xHotspot: D$ 0
 ICONINFO_yHotspot: D$ 0
 ICONINFO_hbmMask: D$ 0
 ICONINFO_hbmColor: D$ 0]


DeleteIcon:
    If D$IconList = 0
        call 'USER32.MessageBoxA' D$hwnd, NoIcon, Argh, &MB_OK+&MB_SYSTEMMODAL | ret
    End_If

    mov D$WhatDialogListPtr IconList,  D$OkDialogFlag &FALSE, D$EmptyDialogHandle 0
    add D$WhatDialogListPtr 4

   ; ID / Pointer / Size.

    .While B$OkDialogFlag = &FALSE
        On D$EmptyDialogHandle <> 0, call 'User32.EndDialog' D$EmptyDialogHandle &NULL
        ;call 'USER32.CreateDialogIndirectParamA' D$hinstance EmptyDialog &NULL Emptyproc 0
        call 'USER32.CreateDialogParamA' D$hInstance, IDD_EMPTY_DLG, &NULL, EmptyProc, &NULL
        mov D$EmptyDialogHandle eax

        call 'KERNEL32.CreateFileA' TempoCursorFile &GENERIC_WRITE, 0, 0,
                                    &CREATE_ALWAYS, &FILE_ATTRIBUTE_NORMAL, 0
        mov D$TempoCursorFileHandle eax
        mov eax D$WhatDialogListPtr | sub eax IconList | add eax GroupIconList

      ; May hang down there here with an ecx = 0. So, temporary:
        On D$eax = 0, jmp L9>>

        mov ecx D$eax | mov ecx D$ecx+14
        push ecx
            call 'KERNEL32.WriteFile' D$TempoCursorFileHandle, D$eax, 16, NumberOfReadBytes, &NULL
            call 'KERNEL32.WriteFile' D$TempoCursorFileHandle, CurDataPtr, 6, NumberOfReadBytes, &NULL
            mov esi D$WhatDialogListPtr
        pop ecx
        call 'KERNEL32.WriteFile' D$TempoCursorFileHandle D$esi D$esi+4 NumberOfReadBytes &NULL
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
                call 'User32.DrawIcon' eax, 10, 10, D$UserCursorHandle
            pop eax
            call 'USER32.ReleaseDC' D$EmptyDialogHandle eax
            call SetNextChoiceID D$WhatDialogListPtr, ChoiceDecimalID

        ;call 'User32.DialogBoxIndirectParamA' D$hinstance, ChoiceBar, D$hwnd, ChoiceDialogBoxProc, IconList
        call 'USER32.DialogBoxParamA' D$hinstance, IDD_CHOOSE_DIALOG, D$hwnd, ChoiceDialogBoxProc, IconList

        .If D$OkDialogFlag = &VK_ESCAPE
            jmp L9>>
        .Else_If D$WhatDialogListPtr < IconList
            add D$WhatDialogListPtr Size_Of_RosAsm_Rsrc_Data
            call SetNextChoiceID D$WhatDialogListPtr, ChoiceDecimalID
        .Else
            mov esi D$WhatDialogListPtr
            If D$esi = 0
              sub D$WhatDialogListPtr Size_Of_RosAsm_Rsrc_Data
              call SetNextChoiceID D$WhatDialogListPtr, ChoiceDecimalID
            End_If
        .End_If
   .End_While

    call 'USER32.MessageBoxA' D$hwnd, KillIcon, Sure, &MB_ICONQUESTION+&MB_YESNO+&MB_SYSTEMMODAL
    If eax = &IDYES
        sub D$WhatDialogListPtr 4
        mov esi D$WhatDialogListPtr, edi esi | add esi Size_Of_RosAsm_Rsrc_Data
        mov ebx D$edi                                                ; ebx = ID
        mov eax D$WhatDialogListPtr | sub eax IconList | shr eax 2
        mov ecx MAXICON | sub ecx eax | rep movsd
        sub D$IconListPtr Size_Of_RosAsm_Rsrc_Data

        mov esi GroupIconList, ecx MAXICON
        While D$esi <> ebx
            add esi Size_Of_RosAsm_Rsrc_Data | sub ecx 3
        End_While
        mov edi esi | add esi Size_Of_RosAsm_Rsrc_Data  | rep movsd
        sub D$GroupIconListPtr Size_Of_RosAsm_Rsrc_Data
    End_If

L9: call 'User32.EndDialog' D$EmptyDialogHandle &NULL
    call 'KERNEL32.DeleteFileA' TempoCursorFile
ret



; BitMapView
Proc GugaPNGOpen:
    Local @GdiplusToken
    Structure @GDIPLUS_STARTINPUT 16, @GDIPLUS_STARTINPUT.GdiplusVersionDis 0, @GDIPLUS_STARTINPUT.DebugEventCallbackDis 4,
                                      @GDIPLUS_STARTINPUT.SuppressBackgroundThreadDis 8, @GDIPLUS_STARTINPUT.SuppressExternalCodecsDis 12
    Uses ecx, edx

    call 'Rosmem.ZeroMemory' D@GDIPLUS_STARTINPUT, Size_of_GDIPLUS_STARTINPUT ; Initialize all to 0, except version
    mov D@GDIPLUS_STARTINPUT.GdiplusVersionDis 1
    lea eax D@GdiplusToken | mov D$eax 0
    call 'gdiplus.GdiplusStartup' eax, D@GDIPLUS_STARTINPUT, &NULL

    call 'FastCRT.GetOpenFile' &NULL, OtherSaveFilter, OpenPEFileTitle, {B$ 'Png Files (*.png)', 0 '*.png', 0 0}, &NULL, &NULL
    call GdipCreateIconFromFileA OtherSaveFilter, 0

    call 'gdiplus.GdiplusShutdown' D@GdiplusToken

EndP

Proc GdipCreateIconFromFileA:
    Arguments @pFileName, @pOutput
    Local @TmpMem, @NewBmp, @pImage, @biSizeImage
    Structure @FilenameWDis (&MAX_PATH*2)
    Uses ecx, edx, edi

    call 'Rosmem.ZeroMemory' D@FilenameWDis, (&MAX_PATH*2)

    call 'kernel32.MultiByteToWideChar' &CP_ACP, 0, D@pFileName, 0-1, D@FilenameWDis, (&MAX_PATH-1)
    lea eax D@pImage | mov D$eax 0
    call 'gdiplus.GdipCreateBitmapFromFile' D@FilenameWDis, eax
    If eax <> &S_OK
        call 'gdiplus.GdipDisposeImage' D@pImage ; Dispose image in case of failure
        xor eax eax
    Else
        call SavePNGicon D@pImage, {U$ "TestingImage.ico", 0}
    End_If

EndP




[ICONDIR:
 ICONDIR.idReserved: W$ 0
 ICONDIR.idType: W$ 0
 ICONDIR.idCount: W$ 0

 ICONDIRENTRY.bWidth: B$ 0
 ICONDIRENTRY.bHeight: B$ 0
 ICONDIRENTRY.bColorCount: B$ 0
 ICONDIRENTRY.bReserved: B$ 0
 ICONDIRENTRY.wPlanes: W$ 0
 ICONDIRENTRY.wBitCount: W$ 0
 ICONDIRENTRY.dwBytesInRes: D$ 0
 ICONDIRENTRY.dwImageOffset: D$ 0]

;;
 https://purebasic.developpez.com/tutoriels/gdi/documentation/GdiPlus/Bitmap/html/GdipBitmapLockBits.html
http://gdipluscode.sakura.ne.jp/gdip/gdip.html
http://gdipluscode.sakura.ne.jp/gdip/pic2bmp3.html
https://translate.google.com/translate?hl=pt-BR&sl=ja&tl=en&u=http%3A%2F%2Fgdipluscode.sakura.ne.jp%2Fgdip%2Fpic2bmp3.html

[ICONDIR:
 ICONDIR.idReserved: W$ 0
 ICONDIR.idType: W$ 1
 ICONDIR.idCount: W$ 1]

[ICONDIRENTRY:
 ICONDIRENTRY.bWidth: B$ 64
 ICONDIRENTRY.bHeight: B$ 64
 ICONDIRENTRY.bColorCount: B$ 0
 ICONDIRENTRY.bReserved: B$ 0
 ICONDIRENTRY.wPlanes: W$ 1
 ICONDIRENTRY.wBitCount: W$ 32
 ICONDIRENTRY.dwBytesInRes: D$ 3537
 ICONDIRENTRY.dwImageOffset: D$ 22]

;;



Proc SavePNGicon:
    Arguments @pGdiPlusImage, @pFilename
    Local @ImageWidth, @ImageHeight, @ImageIndexedColorCount, @ImagePixelFormat,
          @ImageBitsPerPixel, @ImagePaletteSize, @pImageStream, @hGlobal, @pStreamMemory,
          @FileLength, @hFileOut, @dwBytesDone

    lea eax D@ImageWidth
    call 'gdiplus.GdipGetImageWidth' D@pGdiPlusImage, eax   ; Maximum Image Width = 256 Pixels
    cmp     D@ImageWidth,256
    ja      @Done

    lea eax D@ImageHeight
    call 'gdiplus.GdipGetImageHeight' D@pGdiPlusImage, eax  ; Maximum Image Height = 256 Pixels
    cmp     D@ImageHeight,256
    ja      @Done

    mov     D@ImageIndexedColorCount &NULL
    lea eax D@ImagePixelFormat
    call 'gdiplus.GdipGetImagePixelFormat' D@pGdiPlusImage, eax
    mov     eax D@ImagePixelFormat
    shr     eax 8                                               ; Shift the BitsPerPixel byte in place
    and     eax 255                                             ; Filter out the BitsPerPixel byte
    mov     D@ImageBitsPerPixel eax
    cmp     eax 8                                               ; Test if Image has a Color Palette
    ja      @ColorCountDone                                      ; If Bits Per Pixel > 8, No Image Palette

    lea eax D@ImagePaletteSize
    call 'gdiplus.GdipGetImagePaletteSize' D@pGdiPlusImage, eax ; Get the Color Count without loading the Palette
    mov     eax D@ImagePaletteSize
    sub     eax ColorPalette.ARGBEntriesDis                     ; Subtract the PaletteFlags and the PaletteCount DWORDS
    js      @ColorCountDone
    shr     eax 2                                               ; Divide by 4 to get the Indexed Color Count
    mov     D@ImageIndexedColorCount eax
@ColorCountDone:

    lea eax D@pImageStream
    call 'ole32.CreateStreamOnHGlobal' &NULL, &TRUE, eax   ; fDeleteOnRelease = TRUE -> hGlobal will be released by IStream IUnknown::Release
    test    eax,eax
    jnz     @Done

    mov     B$CLSID_ImageType IMAGE_PNG
    call 'gdiplus.GdipSaveImageToStream' D@pGdiPlusImage, D@pImageStream, CLSID_ImageType, &NULL     ; Save PNG image file to the stream

    lea eax D@hGlobal
    call 'ole32.GetHGlobalFromStream' D@pImageStream, eax       ; Get IStream  memory handle
    call 'kernel32.GlobalLock' D@hGlobal                                  ; Lock IStream memory
    mov     D@pStreamMemory eax                                   ; Get memory pointer to the PNG file
    call 'kernel32.GlobalSize' D@hGlobal                                  ; Get PNG file size.
    mov   D@FileLength eax

    ; Create the ICON header
    mov D$ICONDIRENTRY.dwBytesInRes eax     ; PNG file length
    mov W$ICONDIR.idReserved 0
    mov W$ICONDIR.idType 1   ; ImageType
    mov W$ICONDIR.idCount 1  ; Number of images ( this source code handles only 1 image )
    ; Should be 0 if 256 pixels
    mov eax D@ImageWidth | and eax 255 | mov B$ICONDIRENTRY.bWidth al
    ; Should be 0 if 256 pixels
    mov eax D@ImageHeight | and eax 255 | mov B$ICONDIRENTRY.bHeight al
    ; Should be 0 if 256 colors or 0 if the image does not use a color palette
    mov eax D@ImageIndexedColorCount | and eax 255 | mov B$ICONDIRENTRY.bColorCount al
    mov B$ICONDIRENTRY.bReserved 0
    ; ColorPlanes = 1
    mov W$ICONDIRENTRY.wPlanes 1
    mov eax D@ImageBitsPerPixel | mov W$ICONDIRENTRY.wBitCount ax
    ; Specifies the offset of the Image Bitmap data from the beginning of the ICON file
    mov D$ICONDIRENTRY.dwImageOffset (Size_Of_ICONDIR+Size_Of_ICONDIRENTRY)

    ; Save the ICON file to disk
    call 'kernel32.CreateFileA' D@pFilename, &GENERIC_WRITE, &NULL, &NULL, &CREATE_ALWAYS, &FILE_ATTRIBUTE_NORMAL, &NULL
    If eax <> &INVALID_HANDLE_VALUE
        mov D@hFileOut eax
        ; Write the Icon Header Data
        lea eax D@dwBytesDone
        call 'kernel32.WriteFile' D@hFileOut, ICONDIR, (Size_Of_ICONDIR+Size_Of_ICONDIRENTRY), eax, 0
        ; Write the Bitmap Image File
        mov eax D@pStreamMemory
        lea eax D@dwBytesDone
        call 'kernel32.WriteFile' D@hFileOut, D@pStreamMemory, D@FileLength, eax, 0
        call 'kernel32.CloseHandle' D@hFileOut
    End_If
    call 'kernel32.GlobalUnlock' D@hGlobal    ; UnLock IStream memory

    call 'FastCRT.IStream_Release' D@pImageStream
    mov     D@pImageStream &NULL       ; Safe Release, must be empty for next Image Stream call
    mov     D@hGlobal &NULL

@Done:
    call 'gdiplus.GdipDisposeImage' D@pGdiPlusImage

EndP






































