TITLE BitMap
___________________________________________________________________________________________
___________________________________________________________________________________________
;;
                                 BitMaps jobs.

 All-in-One organisation have some limits: I do not see what interrest it could be to
 implement a full BitMap Editor inside RosAsm... Maybe one day. Now, as we NEED BitMaps
 and as there are so many BitMaps Editors available for free, i only implement a BitMaps
 Import feature.
;;

;;
    RosGetDIBits    CreatehBitmapFromRTBmpData
;;
___________________________________________________________________________________________
___________________________________________________________________________________________

;Reads Bitmaps, if any, in new load RosAsm PE (just like "ReadRosAsmMenus" / "ReadRosAsmDialogs":

Proc ReadBitMapsFile:
    Local @OutputBmp, @RsrcCount
    Uses ecx, edx

    mov D$OtherFilePtr 0
    mov D$OtherFileLen  0

    call LoadBitMap OtherFilePtr
    mov D$OtherFileLen  eax

    mov eax D$BitMapList | mov ecx D$eax+CustomListArray.CountDis | mov D@RsrcCount ecx

    add eax CustomListArray.DataDis
    call AskForResID D$BitMapList, D$OtherFilePtr, D$OtherFileLen

EndP
___________________________________________________________________________________________

[Sz_OpenImageFileFilters: B$ 'Bitmap Files (*.bmp)', 0 '*.bmp', 0
                          B$ 'PNG Files (*.png)', 0 '*.png', 0
                          B$ 'Jpg Files (*.jpg)', 0 '*.jpg', 0
                          B$ 'Tif Files (*.tif)', 0 '*.tif', 0
                          B$ 'Webp Files (*.webp)', 0 '*.webp', 0, 0]

Proc LoadBitMap:
    Arguments @OutputBmp
    Local @GdiplusToken, @FileSize
    Structure @GDIPLUS_STARTINPUT 16, @GDIPLUS_STARTINPUT.GdiplusVersionDis 0, @GDIPLUS_STARTINPUT.DebugEventCallbackDis 4,
                                      @GDIPLUS_STARTINPUT.SuppressBackgroundThreadDis 8, @GDIPLUS_STARTINPUT.SuppressExternalCodecsDis 12
    Uses ecx, edx

    call 'Rosmem.ZeroMemory' D@GDIPLUS_STARTINPUT, Size_of_GDIPLUS_STARTINPUT ; Initialize all to 0, except version
    mov D@GDIPLUS_STARTINPUT.GdiplusVersionDis 1
    lea eax D@GdiplusToken | mov D$eax 0
    call 'gdiplus.GdiplusStartup' eax, D@GDIPLUS_STARTINPUT, &NULL

    call StartDecodingBitMapFile D@OutputBmp
    mov D@FileSize eax

    call 'gdiplus.GdiplusShutdown' D@GdiplusToken

    mov eax D@FileSize

EndP
___________________________________________________________________________________________

Proc StartDecodingBitMapFile:
    Arguments @OutputBmp
    Local @pImage, @hBitMap, @lpbmi, @lpvBits, @TmpMem, @biSizeImage, @OffBits, @FilterIndex
    Structure @SzImgOpenFilename &MAX_PATH, @OpenFilenameDataDis 0
    Uses ecx, edx, edi

    mov D$WhatRsrcControlsCommand RSRC_SHOW_INFO

    lea eax D@FilterIndex
    call 'FastCRT.GetOpenFile' D$hwnd, D@SzImgOpenFilename, {B$ "Choose a Image File", 0}, Sz_OpenImageFileFilters, &NULL, eax
    On eax = 0, ExitP

    ; webp and heic must use their own libraries
    .If D@FilterIndex = 5
        call 'FastCRT.GdipCreateBitmapFromWebpFile' D@SzImgOpenFilename, D@OutputBmp
    .Else
        call 'FastCRT.GdipCreateBitmapFromFileA' D@SzImgOpenFilename, D@OutputBmp
    .End_If

EndP
___________________________________________________________________________________________


; load emf, wmf, apm. New function to load an image and convert it to pimage
Proc LoadImageFromFile:
    Arguments @pFileName, @pImage
    Local @ImagePix, @ImgWidth, @ImgHeight, @PixFmt
    Structure @FilenameWDis (&MAX_PATH*2)
    Uses ecx, edx

    call 'Rosmem.ZeroMemory' D@FilenameWDis, (&MAX_PATH*2)

    call 'kernel32.MultiByteToWideChar' &CP_ACP, 0, D@pFileName, 0-1, D@FilenameWDis, (&MAX_PATH-1)
    mov eax D@FilenameWDis
    lea eax D@ImagePix
    call 'gdiplus.GdipLoadImageFromFile' D@FilenameWDis, eax
    If eax <> &S_OK
        ;call 'FastCRT.ShowGdipError' &NULL, eax
        xor eax eax
        ExitP
    End_If

    lea eax D@ImgWidth
    call 'gdiplus.GdipGetImageWidth' D@ImagePix, eax
    If eax <> &S_OK
        call 'gdiplus.GdipDisposeImage' D@pImage ; Dispose image in case of failure
        xor eax eax
        ExitP
    End_If

    lea eax D@ImgHeight
    call 'gdiplus.GdipGetImageHeight' D@ImagePix, eax
    If eax <> &S_OK
        call 'gdiplus.GdipDisposeImage' D@pImage ; Dispose image in case of failure
        xor eax eax
        ExitP
    End_If

    lea eax D@PixFmt
    call 'gdiplus.GdipGetImagePixelFormat' D@ImagePix, eax
    If eax <> &S_OK
        call 'gdiplus.GdipDisposeImage' D@pImage ; Dispose image in case of failure
        xor eax eax
        ExitP
    End_If

    ;mov eax D@ImgWidth | shl eax 2
    call 'FastCRT.GdipGetPixelFormatSize' D@PixFmt
    call 'FastCRT.GetStride' D@ImgWidth, eax
    ;call 'gdiplus.GdipCreateBitmapFromScan0' D@ImgWidth, D@ImgHeight, eax, D@PixFmt, &NULL, D@pImage
    call 'gdiplus.GdipCreateBitmapFromFile' D@FilenameWDis, D@pImage
    If eax <> &S_OK
        call 'gdiplus.GdipDisposeImage' D@pImage ; Dispose image in case of failure
        xor eax eax
    Else
        mov eax &TRUE
    End_If

EndP
___________________________________________________________________________________________

[BITMAPFILEHEADER.bfTypeDis 0
 BITMAPFILEHEADER.bfSizeDis 2
 BITMAPFILEHEADER.bfReserved1Dis 6
 BITMAPFILEHEADER.bfReserved2Dis 8
 BITMAPFILEHEADER.bfOffBitsDis 10]

[Size_Of_BITMAPFILEHEADER 14] ; always unaligned

[BITMAPINFOHEADER.biSizeDis 0
 BITMAPINFOHEADER.biWidthDis 4
 BITMAPINFOHEADER.biHeightDis 8
 BITMAPINFOHEADER.biPlanesDis 12
 BITMAPINFOHEADER.biBitCountDis 14
 BITMAPINFOHEADER.biCompressionDis 16
 BITMAPINFOHEADER.biSizeImageDis 20
 BITMAPINFOHEADER.biXPelsPerMeterDis 24
 BITMAPINFOHEADER.biYPelsPerMeterDis 28
 BITMAPINFOHEADER.biClrUsedDis 32
 BITMAPINFOHEADER.biClrImportantDis 36]

[Size_Of_BITMAPINFOHEADER 40]

[BITMAPCOREHEADER.bcSizeDis 0
 BITMAPCOREHEADER.bcWidthDis 4
 BITMAPCOREHEADER.bcHeightDis 6
 BITMAPCOREHEADER.bcPlanesDis 8
 BITMAPCOREHEADER.bcBitCountDis 10]

[Size_Of_BITMAPCOREHEADER 12]

___________________________________________________________________________________________
___________________________________________________________________________________________

Proc ShowBitMapsIds:

    mov D$WhatRsrcControlsCommand RSRC_SHOW_INFO
    call BitMapView D$BitMapList

EndP
___________________________________________________________________________________________

Proc DeleteBitMap:
    Local @PreviousCount
    Uses ecx

    mov eax D$BitMapList
    mov ecx D$eax+CustomListArray.CountDis
    mov D@PreviousCount ecx

    mov D$WhatRsrcControlsCommand RSRC_DELETE_VALUE
    call BitMapView D$BitMapList

    call ResourceReorder D$BitMapList, D@PreviousCount, StartRsrcSort
;;
    mov eax D$BitMapList
    mov ecx D$eax+CustomListArray.CountDis
    If_And ecx <> 0, ecx <> D@PreviousCount
        add eax CustomListArray.DataDis
        call 'FastCRT.qsort' eax, D@PreviousCount, Size_Of_RosAsm_Rsrc_Data, StartRsrcSort
    End_If
;;

EndP
___________________________________________________________________________________________

Proc SaveBitMapData:

    mov D$WhatRsrcControlsCommand RSRC_SAVE_VALUE
    call BitMapView D$BitMapList

EndP
___________________________________________________________________________________________

[IDD_BITMAP_VIEW 60]
[IDC_BTN_BMPVIEW_NEXT 3]
[IDC_BTN_BMPVIEW_PREV 4]
[IDC_BMPVIEW_SHOWID 5]


[Size_of_GDIPLUS_STARTINPUT 16]

Proc BitMapView:
    Arguments @pBMPList
    Local @GdiplusToken
    Structure @GDIPLUS_STARTINPUT 16, @GDIPLUS_STARTINPUT.GdiplusVersionDis 0, @GDIPLUS_STARTINPUT.DebugEventCallbackDis 4,
                                      @GDIPLUS_STARTINPUT.SuppressBackgroundThreadDis 8, @GDIPLUS_STARTINPUT.SuppressExternalCodecsDis 12
    Uses ecx, edx

    call 'Rosmem.ZeroMemory' D@GDIPLUS_STARTINPUT, Size_of_GDIPLUS_STARTINPUT ; Initialize all to 0, except version
    mov D@GDIPLUS_STARTINPUT.GdiplusVersionDis 1
    lea eax D@GdiplusToken | mov D$eax 0
    call 'gdiplus.GdiplusStartup' eax, D@GDIPLUS_STARTINPUT, &NULL

    mov eax D@pBMPList
    If D$eax+CustomListArray.CountDis = 0
        call 'USER32.MessageBoxA' D$hwnd, {B$ "No BitMap in This file", 0}, {B$ "Warning", 0}, &MB_SYSTEMMODAL
    Else
        call 'USER32.DialogBoxParamA' D$hinstance, IDD_BITMAP_VIEW, &NULL, BitMapProc, D@pBMPList
    End_If
    call 'gdiplus.GdiplusShutdown' D@GdiplusToken

EndP

___________________________________________________________________________________________

[Rsrc_hBitmap: D$ 0]

Proc BitMapProc:
    Arguments @Adressee, @Message, @wParam, @lParam
    Local @lpBmpData, @hBitmap, @hDC

    pushad

    ...If D@Message = &WM_COMMAND
        ..If D@wParam = &IDOK

            .If D$WhatRsrcControlsCommand = RSRC_DELETE_VALUE
                call 'USER32.MessageBoxA' D@Adressee, {B$ 'Delete this BitMap Resource ?', 0}, {B$ 'Warning !', 0}, &MB_ICONQUESTION+&MB_YESNO+&MB_SYSTEMMODAL
                If eax = &IDYES
                    call ReleaseThisResourceMemory D$WhatDialogListPtr
                    mov eax D$ListOrigin | sub eax CustomListArray.DataDis | dec D$eax ; we are subtracting to we go back to the star of the List in order to decrease it´s  counter
                    call 'GDI32.DeleteObject' D$Rsrc_hBitmap | mov D$Rsrc_hBitmap 0
                    call 'User32.EndDialog' D@Adressee, 0
                End_If
            .Else_If D$WhatRsrcControlsCommand = RSRC_SAVE_VALUE
                call 'USER32.MessageBoxA' D@Adressee, {B$ 'Save this BitMap Resource to disk ?', 0}, {B$ 'Warning !', 0}, &MB_ICONQUESTION+&MB_YESNO+&MB_SYSTEMMODAL
                If eax = &IDYES
                    call CreateBMPImageFromMemory D@Adressee, D$WhatDialogListPtr
                    call 'GDI32.DeleteObject' D$Rsrc_hBitmap | mov D$Rsrc_hBitmap 0
                    call 'User32.EndDialog' D@Adressee, 0
                End_If
            .Else
                call 'GDI32.DeleteObject' D$Rsrc_hBitmap | mov D$Rsrc_hBitmap 0
                call 'User32.EndDialog' D@Adressee, 0
            .End_If

        ..Else_If D@wParam = &IDCANCEL

             call 'GDI32.DeleteObject' D$Rsrc_hBitmap | mov D$Rsrc_hBitmap 0
             call 'User32.EndDialog' D@Adressee 0

        ..Else_If D@wParam = IDC_BTN_BMPVIEW_NEXT                        ; >>>>

            mov eax D$ListLast
            If D$WhatDialogListPtr < eax
                add D$WhatDialogListPtr Size_Of_RsrcList
                mov eax D$WhatDialogListPtr
                call SetRsrcIdText D@Adressee, IDC_BMPVIEW_SHOWID, D$eax+RosAsm_Rsrc_Data.IdDis, RsrcIdText

                ; delete the old object and create a new one
                call 'GDI32.DeleteObject' D$Rsrc_hBitmap
                mov eax D$WhatDialogListPtr
                mov ecx D$eax+RosAsm_Rsrc_Data.PtrDis
                call 'FastCrt.CreatehBitmapFromBmpNfo' ecx
                mov D$Rsrc_hBitmap eax

                call 'USER32.RedrawWindow' D@Adressee 0, 0, &RDW_ERASE+&RDW_INVALIDATE+&RDW_INTERNALPAINT
            End_If

        ..Else_If D@wParam = IDC_BTN_BMPVIEW_PREV                        ; <<<<

            mov eax D$ListOrigin
            If D$WhatDialogListPtr > eax
                sub D$WhatDialogListPtr Size_Of_RsrcList
                mov eax D$WhatDialogListPtr
                call SetRsrcIdText D@Adressee, IDC_BMPVIEW_SHOWID, D$eax+RosAsm_Rsrc_Data.IdDis, RsrcIdText

                ; delete the old object and create a new one
                call 'GDI32.DeleteObject' D$Rsrc_hBitmap
                mov eax D$WhatDialogListPtr
                mov ecx D$eax+RosAsm_Rsrc_Data.PtrDis
                call 'FastCrt.CreatehBitmapFromBmpNfo' ecx
                mov D$Rsrc_hBitmap eax

                ; redraw the windows only after createing the new object
                call 'USER32.RedrawWindow' D@Adressee, 0, 0, &RDW_ERASE+&RDW_INVALIDATE+&RDW_INTERNALPAINT
            End_If

        ..End_If

    ...Else_If D@Message = &WM_CLOSE

        call 'GDI32.DeleteObject' D$Rsrc_hBitmap | mov D$Rsrc_hBitmap 0
        call 'User32.EndDialog' D@Adressee, &NULL

    ...Else_If D@Message = &WM_PAINT


        call On_WmPaintBmpRsrc D@Adressee, D$Rsrc_hBitmap

    ...Else_If D@Message = &WM_INITDIALOG

        If D$Rsrc_hBitmap <> 0 ; Should not happen, but, just in case some weird error causes the hBitmap not being previosly deleted, we safely delete it here
            call 'GDI32.DeleteObject' D$Rsrc_hBitmap | mov D$Rsrc_hBitmap 0
        End_If
        call RsrcGetInitialData D@lParam, WhatDialogListPtr, ListOrigin, ListLast, WhatDialogCount
        mov eax D$WhatDialogListPtr
        call SetRsrcIdText D@Adressee, IDC_BMPVIEW_SHOWID, D$eax+RosAsm_Rsrc_Data.IdDis, RsrcIdText

        call 'USER32.SetClassLongA' D@Adressee &GCL_HICON D$wc.hIcon
        If D$WhatRsrcControlsCommand = RSRC_DELETE_VALUE
            mov eax {B$ "BitMap Delete", 0}
            call 'USER32.SetWindowTextA' D@Adressee, eax
            call 'User32.SetDlgItemTextA' D@Adressee, &IDOK, {B$ "Delete", 0}
        Else_If D$WhatRsrcControlsCommand = RSRC_SAVE_VALUE
            mov eax {B$ "BitMap Save to Disk", 0}
            call 'USER32.SetWindowTextA' D@Adressee, eax
            call 'User32.SetDlgItemTextA' D@Adressee, &IDOK, {B$ "Save", 0}
        Else
            mov eax {B$ "BitMap View", 0}
            call 'USER32.SetWindowTextA' D@Adressee, eax
            call 'User32.SetDlgItemTextA' D@Adressee, &IDOK, {B$ "Ok", 0}
        End_If
        mov eax D$WhatDialogListPtr
        mov ecx D$eax+RosAsm_Rsrc_Data.PtrDis
        call 'FastCrt.CreatehBitmapFromBmpNfo' ecx
        mov D$Rsrc_hBitmap eax
    ...Else

       popad | mov eax &FALSE | ExitP

    ...End_If

    popad | mov eax &TRUE

EndP

___________________________________________________________________________________________

[Sz_SaveImageFileFilters: B$ 'Bitmap Files (*.bmp)', 0 '*.bmp', 0
                          B$ 'Bitmap Files Configuration (*.bmp)', 0 '*.bmp', 0
                          B$ 'PNG Files (*.png)', 0 '*.png', 0
                          B$ 'PNG Files Configuration (*.png)', 0 '*.png', 0
                          B$ 'Jpg Files 100% Quality (*.jpg)', 0 '*.jpg', 0
                          B$ 'Tiff Files Compression: LZW. Color Depth: 24 (*.tif)', 0 '*.tif', 0,
                          B$ 'Webp Files (*.webp)', 0 '*.webp', 0, 0]
;;
                          B$ 'Bitmap Files 32bpp ARGB (*.bmp)', 0 '*.bmp', 0
                          B$ 'Bitmap Files 32bpp RGB (*.bmp)', 0 '*.bmp', 0

                          B$ 'PNG Files 64bpp ARGB premul (*.png)', 0 '*.png', 0
                          B$ 'PNG Files 64bpp ARGB (*.png)', 0 '*.png', 0
                          B$ 'PNG Files 48bpp RGB (*.png)', 0 '*.png', 0
                          B$ 'PNG Files 32bpp ARGB premul (*.png)', 0 '*.png', 0
                          B$ 'PNG Files 32bpp ARGB (*.png)', 0 '*.png', 0
                          B$ 'PNG Files 32bpp RGB (*.png)', 0 '*.png', 0, 0]
;;

Proc CreateBMPImageFromMemory:
    Arguments @Adressee, @pRsrcList
    Local @InputData, @DataSize, @pImage, @FilterIndex, @PixFormat, @ImgType
    Uses ecx, edx, esi, edi

    lea eax D@FilterIndex | mov D$eax 0
    call 'FastCRT.SaveAsFile' D@Adressee, OtherSaveFilter, {B$ "Choose a file to save", 0}, Sz_SaveImageFileFilters, eax
    On eax = 0, ExitP

    mov eax D@pRsrcList
    mov ecx D$eax+RosAsm_Rsrc_Data.PtrDis | mov D@InputData ecx
    mov ecx D$eax+RosAsm_Rsrc_Data.SizeDis | mov D@DataSize ecx

    lea eax D@pImage | mov D$eax 0
    call 'FastCRT.GdipCreateBitmapFromBmpNfo' D@InputData, eax

    .If D@FilterIndex = 1
        mov D@ImgType IMAGE_BMP
        mov D@PixFormat PIXELFORMAT_32BPPRGB

    .Else_If D@FilterIndex = 2

        mov D@ImgType IMAGE_BMP
        lea eax D@PixFormat
        call 'USER32.DialogBoxParamA' D$hinstance, CUSTOMIZE_SAVE_FILTER, &NULL, DLGConfigRsrcBitMapExport, eax
        mov ecx D@PixFormat | mov eax D$ecx
        mov D@PixFormat eax

    .Else_If D@FilterIndex = 3

        mov D@ImgType IMAGE_PNG
        mov D@PixFormat PIXELFORMAT_32BPPRGB

    .Else_If D@FilterIndex = 4

        mov D@ImgType IMAGE_PNG
        lea eax D@PixFormat
        call 'USER32.DialogBoxParamA' D$hinstance, CUSTOMIZE_SAVE_FILTER, &NULL, DLGConfigRsrcBitMapExport, eax
        mov ecx D@PixFormat | mov eax D$ecx
        mov D@PixFormat eax

    .Else_If D@FilterIndex = 5
        mov D@ImgType IMAGE_JPG

    .Else_If D@FilterIndex = 6

        mov D@ImgType IMAGE_TIF

    .Else_If D@FilterIndex = 7

        mov D@ImgType IMAGE_WEBP

    .Else
        mov D@ImgType IMAGE_PNG
        mov D@PixFormat PIXELFORMAT_32BPPRGB
    .End_If

    ..If D@ImgType = IMAGE_JPG
        call 'FastCRT.GdipSaveJpgQualityImage' D@pImage, OtherSaveFilter, 100
    ..Else_If D@ImgType = IMAGE_TIF
        call 'FastCRT.GdipSaveTiffImage' D@pImage, OtherSaveFilter, ENCODERVALUE_COMPRESSION_LZW, 24
    ..Else_If D@ImgType = IMAGE_WEBP
        call 'FastCRT.GdipSaveWebpImage' D@pImage, OtherSaveFilter
    ..Else
        ; Bmp, png
        mov eax D@PixFormat
        .If al <= 3
            If al =  3 ; PIXELFORMAT_8BPPINDEXED
                mov eax 256 ; 2^8
            Else_If al = 2 ; PIXELFORMAT_4BPPINDEXED
                mov eax 16 ; 2^4
            Else ; PIXELFORMAT_1BPPINDEXED
                mov eax 2 ; 2^1
            End_If
            call 'FastCRT.GdipSaveColorIndexedImage' D@pImage, OtherSaveFilter, D@ImgType, eax ; RLE encoding
        .Else
            call 'FastCRT.GdipSaveNonIndexedImage' D@pImage, OtherSaveFilter, D@ImgType, D@PixFormat
        .End_If
    ..End_If
    call 'gdiplus.GdipDisposeImage' D@pImage ; Image object must be released

EndP
___________________________________________________________________________________________

[CUSTOMIZE_SAVE_FILTER 90]
[IDC_PIXELFORMAT_32BPPPARGB 10]
[IDC_PIXELFORMAT_32BPPARGB 11]
[IDC_PIXELFORMAT_32BPPRGB 12]
[IDC_PIXELFORMAT_24BPPRGB 13]
[IDC_PIXELFORMAT_16BPPARGB1555 14]
[IDC_PIXELFORMAT_16BPPRGB565 15]
[IDC_PIXELFORMAT_16BPPRGB555 16]
[IDC_PIXELFORMAT_16BPPGRAYSCALE 17]
[IDC_PIXELFORMAT_8BPPINDEXED 18]
[IDC_PIXELFORMAT_4BPPINDEXED 19]
[IDC_PIXELFORMAT_1BPPINDEXED 20]

[CfgPixFormat: D$ 0]

; https://doanvublog.wordpress.com/tag/32bpp/
; https://docs.microsoft.com/en-us/windows/win32/gdiplus/-gdiplus-constant-image-pixel-format-constants

Proc DLGConfigRsrcBitMapExport:
    Arguments @Adressee, @Message, @wParam, @lParam
    Local @BMPDataStart

    pushad

    ...If D@Message = &WM_COMMAND

       ..If D@wParam = &IDCANCEL

            mov D$CfgPixFormat PIXELFORMAT_32BPPRGB
            call 'User32.EndDialog' D@Adressee 0

       ..Else_If D@wParam = &IDOK

            call 'User32.EndDialog' D@Adressee 0

        ..Else_If D@wParam = IDC_PIXELFORMAT_32BPPPARGB

            mov D$CfgPixFormat PIXELFORMAT_32BPPPARGB

        ..Else_If D@wParam = IDC_PIXELFORMAT_32BPPARGB

            mov D$CfgPixFormat PIXELFORMAT_32BPPARGB

        ..Else_If D@wParam = IDC_PIXELFORMAT_32BPPRGB

            mov D$CfgPixFormat PIXELFORMAT_32BPPRGB

        ..Else_If D@wParam = IDC_PIXELFORMAT_24BPPRGB

            mov D$CfgPixFormat PIXELFORMAT_24BPPRGB

        ..Else_If D@wParam = IDC_PIXELFORMAT_16BPPARGB1555

            mov D$CfgPixFormat PIXELFORMAT_16BPPARGB1555

        ..Else_If D@wParam = IDC_PIXELFORMAT_16BPPRGB565

            mov D$CfgPixFormat PIXELFORMAT_16BPPRGB565

        ..Else_If D@wParam = IDC_PIXELFORMAT_16BPPRGB555

            mov D$CfgPixFormat PIXELFORMAT_16BPPRGB555

        ..Else_If D@wParam = IDC_PIXELFORMAT_16BPPGRAYSCALE

            mov D$CfgPixFormat PIXELFORMAT_16BPPGRAYSCALE

        ..Else_If D@wParam = IDC_PIXELFORMAT_8BPPINDEXED

            mov D$CfgPixFormat PIXELFORMAT_8BPPINDEXED

        ..Else_If D@wParam = IDC_PIXELFORMAT_4BPPINDEXED

            mov D$CfgPixFormat PIXELFORMAT_4BPPINDEXED

        ..Else_If D@wParam = IDC_PIXELFORMAT_1BPPINDEXED
            mov D$CfgPixFormat PIXELFORMAT_1BPPINDEXED

        ..Else ; default

            mov D$CfgPixFormat PIXELFORMAT_32BPPRGB

       ..End_If

    ;...Else_If D@Message = &WM_CLOSE
     ;   mov D$CfgPixFormat PIXELFORMAT_32BPPRGB
      ;  call 'User32.EndDialog' D@Adressee 0
    ...Else_If D@Message = &WM_INITDIALOG

        call 'USER32.SetClassLongA' D@Adressee, &GCL_HICON, D$wc.hIcon
        mov eax D@lParam | mov D$eax CfgPixFormat
        mov D$CfgPixFormat PIXELFORMAT_32BPPRGB

        call 'User32.SendDlgItemMessageA' D@Adressee, IDC_PIXELFORMAT_32BPPRGB, &BM_SETCHECK, 1, 0

    ...Else
       popad | mov eax &FALSE | ExitP

    ...End_If

    popad | mov eax &TRUE

EndP
___________________________________________________________________________________________

Proc On_WmPaintBmpRsrc:
    Arguments @Adressee, @hBitmap
    Local @hDC
    Structure @PAINTSTRUCT 64, @PAINTSTRUCT.hdcDis 0
    Uses ecx, edx

    call 'User32.BeginPaint' D@Adressee, D@PAINTSTRUCT
    mov D@hDC eax

    call BmpDrawToDC D@Adressee, eax, D@hBitmap
;;
    call 'GDI32.SaveDC' D@hDC | mov D@ctx eax
    call 'GDI32.CreateCompatibleDC' D@hDC | mov D@hMemDC eax
    call 'GDI32.SelectObject' D@hMemDC, D@hBitmap
    call 'User32.GetClientRect' D@Adressee, RECT
    call 'GDI32.BitBlt' D@hDC, 0, 0, D$Rect_Right, D$Rect_bottom, D@hMemDC, 0, 0, &SRCCOPY

    call 'GDI32.RestoreDC' D@hDC, D@ctx
    call 'GDI32.DeleteDC' D@hMemDC
    ;call 'GDI32.DeleteObject' D@hBitmap
;;
    call 'USER32.EndPaint' D@Adressee, D@PAINTSTRUCT

EndP
___________________________________________________________________________________________

Proc BmpDrawToDC:
    Arguments @Adressee, @hDC, @hBitmap
    Local @ctx, @hMemDC
    Structure @RECT 16, @RECT.leftDis 0, @RECT.topDis 4, @RECT.rightDis 8, @RECT.bottomDis 12
    Uses ecx, edx

    mov D@RECT.leftDis 0
    mov D@RECT.topDis 0
    mov D@RECT.rightDis 0
    mov D@RECT.bottomDis 0

    call 'GDI32.SaveDC' D@hDC | mov D@ctx eax
    call 'GDI32.CreateCompatibleDC' D@hDC | mov D@hMemDC eax
    call 'GDI32.SelectObject' D@hMemDC, D@hBitmap

    call 'User32.GetClientRect' D@Adressee, D@RECT

    call 'GDI32.BitBlt' D@hDC, 0, 0, D@RECT.rightDis, D@RECT.bottomDis, D@hMemDC, 0, 0, &SRCCOPY

    call 'GDI32.RestoreDC' D@hDC, D@ctx
    call 'GDI32.DeleteDC' D@hMemDC

EndP




































































