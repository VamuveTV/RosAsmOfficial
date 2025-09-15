TITLE JJMAsmBasic

[BITMAP.bmTypeDis 0
 BITMAP.bmWidthDis 4
 BITMAP.bmHeightDis 8
 BITMAP.bmWidthBytesDis 12
 BITMAP.bmPlanesDis 16
 BITMAP.bmBitsPixelDis 18
 BITMAP.bmBitsDis 20]

[Size_Of_BITMAP 24]
; http://www.jose.it-berater.org/gdiplus/reference/flatapi/image/gdipimagegetframedimensionslist.htm
[GUID_dimensionID:
 GUID_dimensionID_Data1: D$ 0
 GUID_dimensionID_Data2: W$ 0
 GUID_dimensionID_Data3: W$ 0
 GUID_dimensionID_Data4: B$ 0 #8]


;;
 
 

The Graphics Interchange Format (GIF) and Tagged Image File Format (TIFF) image file formats enable you to store multiple frames
in a single image file. Multiple frames in a GIF file are used for animation, so the frames are said to be in the time dimension.
Multiple frames in a TIFF file are typically used as separate pages, so the frames are said to be in the page dimension.
The following constants represent globally unique identifiers (GUIDs) that identify the page and time dimensions.

FrameDimensionPage
7462DC86-6180-4C7E-8E3F-EE7333A7A483

FrameDimensionResolution
84236F7B-3BD3-428F-8DAB-4EA1439CA315

FrameDimensionTime
6AEDBD6D-3FB5-418A-83A6-7F45229DC872

http://www.jose.it-berater.org/gdiplus/reference/constants/gdipimageframedimensionconstants.htm
;;

[FRAME_DIMENSION_PAGE: D$ 07462DC86, W$ 06180, 04C7E, B$ 08E, 03F, 0EE, 073, 033, 0A7, 0A4, 083]
[FRAME_DIMENSION_RESOLUTION: D$ 084236F7B, W$ 03BD3, 0428F, B$ 08D, 0AB, 04E, 0A1, 043, 09C, 0A3, 015]
[FRAME_DIMENSION_TIME: D$ 06AEDBD6D, W$ 03FB5, 0418A, B$ 083, 0A6, 07F, 045, 022, 09D, 0C8, 072]



Proc ImgPaintP:
    Arguments @hDC, @pFile, @Filesize, @XPos, @YPos, @CtrlWidth, @CtrlHeight, @FillBg
    Local @hMem, @pImage, @pGraphics, @FrameCount, @ImgWidth, @ImgHeight
    Structure @BITMAP 24, @BITMAP.bmTypeDis 0, @BITMAP.bmWidthDis 4, @BITMAP.bmHeightDis 8, @BITMAP.bmWidthBytesDis 12, @BITMAP.bmPlanesDis 16,
              @BITMAP.bmBitsPixelDis 18, @BITMAP.bmBitsDis 20

    call 'Rosmem.ZeroMemory' D@BITMAP, Size_Of_BITMAP
    call 'shlwapi.SHCreateMemStream' D@pFile, D@Filesize
    mov D@hMem eax
    lea eax D@pImage
    call 'gdiplus.GdipCreateBitmapFromStream' D@hMem, eax
    call 'fastcrt.IStream_Release' D@hMem

    lea eax D@pGraphics
    call 'gdiplus.GdipCreateFromHDC' D@hDC, eax
    call 'gdi32.GetCurrentObject' D@hDC, &OBJ_BITMAP
    call 'GDI32.GetObjectA' eax, Size_Of_BITMAP, D@BITMAP
    call 'gdiplus.GdipImageGetFrameDimensionsList' D@pImage, GUID_dimensionID, 1 ; can return FRAME_DIMENSION_PAGE
    lea eax D@FrameCount
    call 'gdiplus.GdipImageGetFrameCount' D@pImage, GUID_dimensionID, eax
    .If D@FrameCount > 1
    .End_If

    ; If we want to create a image background
    If D@FillBg <> 0
        lea eax D@ImgWidth
        call 'gdiplus.GdipGetImageWidth' D@pImage, eax
        lea eax D@ImgHeight
        call 'gdiplus.GdipGetImageHeight' D@pImage, eax
        call 'gdiplus.GdipDrawImageRectI' D@pGraphics, D@pImage, D@XPos, D@YPos, D@CtrlWidth, D@CtrlHeight
    End_If

    call 'gdiplus.GdipDisposeImage' D@pImage
    call 'gdiplus.GdipDeleteGraphics' D@pGraphics

EndP

; Not needed right now, because gdiplusstartup was already started
Proc GdipImageDraw:
    Arguments @Adressee, @pFile, @Filesize, @hDC, @hBitmap
    Local @ctx, @hMemDC
    Structure @RECT 16, @RECT.leftDis 0, @RECT.topDis 4, @RECT.rightDis 8, @RECT.bottomDis 12
    Uses ecx, edx

    mov D@RECT.leftDis 0
    mov D@RECT.topDis 0
    mov D@RECT.rightDis 0
    mov D@RECT.bottomDis 0

    call 'GDI32.SaveDC' D@hDC | mov D@ctx eax
    ;call CreateWorkingDC D@Adressee | mov D@hMemDC eax
    call 'GDI32.CreateCompatibleDC' D@hDC | mov D@hMemDC eax
    call 'GDI32.SelectObject' D@hMemDC, D@hBitmap

    call 'User32.GetClientRect' D@Adressee, D@RECT

    call ImgPaintP D@hMemDC, D@pFile, D@Filesize, 0, 0, 100, 200, 0

    call 'GDI32.BitBlt' D@hDC, 40, 100, D@RECT.rightDis, D@RECT.bottomDis, D@hMemDC, 0, 0, &SRCCOPY

    call 'GDI32.RestoreDC' D@hDC, D@ctx
    call 'GDI32.DeleteDC' D@hMemDC

EndP


Proc On_WmPaintIconRsrc:
    Arguments @Adressee, @pFile, @Filesize, @hBitmap
    Local @hDC
    Structure @PAINTSTRUCT 64, @PAINTSTRUCT.hdcDis 0
    Uses ecx, edx

    call 'User32.BeginPaint' D@Adressee, D@PAINTSTRUCT
    mov D@hDC eax

    call GdipImageDraw D@Adressee, D@pFile, D@Filesize, eax, D@hBitmap

    call 'USER32.EndPaint' D@Adressee, D@PAINTSTRUCT

EndP

Proc CreateWorkingDC:
    Arguments @Adressee
    Local @hDC, @hMemDC, @hBitmap, @hObject
    Uses ecx, edx

    call 'user32.GetDC' D@Adressee
    mov D@hDC eax

    call 'gdi32.CreateCompatibleDC' eax
    mov D@hMemDC eax
    call 'gdi32.CreateCompatibleBitmap' D@hDC, 184, 121
    mov D@hBitmap eax
    call 'gdi32.SelectObject' D@hMemDC, D@hBitMap
    mov D@hObject eax

    call 'KERNEL32.GetCurrentProcess'
    call 'psapi.EmptyWorkingSet' eax
    mov eax D@hMemDC

EndP























































