TITLE DefaultIconData



; See ResourcesStub

[Default_IcoFileHeader:

 ; poor little thing for saving a poor little icon alone in a poor little ico file:

DEFAULT_ICONDIR.idReserved: W$ 0   ; reserved
DEFAULT_ICONDIR.idType: W$ 1   ; Type 1 for icons zero for cursor
DEFAULT_ICONDIR.idCount: W$ 1   ; entries number
DEFAULT_ICONDIRENTRY.bWidth: B$ 32
DEFAULT_ICONDIRENTRY.bHeight: B$ 32
DEFAULT_ICONDIRENTRY.bColorCount: B$ 0 ; bColorCount = 1 << (wBitCount * wPlanes). If wBitCount * wPlanes is greater than or equal to 8, then bColorCount is zero.
DEFAULT_ICONDIRENTRY.bReserved: B$ 0
DEFAULT_ICONDIRENTRY.wPlanes: W$ 1
DEFAULT_ICONDIRENTRY.wBitCount: W$ 8 ; 8bpp
DEFAULT_ICONDIRENTRY.dwBytesInRes:: D$ Default_IconEnd-Default_iIconHeader ; 02E8
DEFAULT_ICONDIRENTRY.dwImageOffset: D$ (Size_Of_ICONDIR+Size_Of_ICONDIRENTRY) ; D$ (Default_iIcon-Default_IcoFileHeader)

; All these data are not the table used to build a PE. Just a temporary table for
; icon edition. In case user compiles a source without having drawn any icon, this
; one is copyied to &TRUE buffer as default. Once user have compiled an application
; reloading it fills this table with previously defined icon.

; the number of RGBquad Arrays depends on biBitCount and biClrUsed

;Default_iIcon:
Default_iIconHeader:

 DEFAULT_ICONIMAGE.BmpNfoHdr.biSize: D$ Size_Of_ICONIMAGE
 DEFAULT_ICONIMAGE.BmpNfoHdr.biWidth: D$ 32
 DEFAULT_ICONIMAGE.BmpNfoHdr.biHeight: D$ (32*2) ; always double
 DEFAULT_ICONIMAGE.BmpNfoHdr.biPlanes: W$ 1
 DEFAULT_ICONIMAGE.BmpNfoHdr.biBitCount: W$ 4 ; {number color bits 4 = 16 colors, 8 = 256 pixel is a byte}
 DEFAULT_ICONIMAGE.BmpNfoHdr.biCompression: D$ &BI_RGB
 DEFAULT_ICONIMAGE.BmpNfoHdr.biSizeImage: D$ Default_IconEnd-Default_iIconXorMask
 DEFAULT_ICONIMAGE.BmpNfoHdr.biXPelsPerMeter: D$ 0
 DEFAULT_ICONIMAGE.BmpNfoHdr.biYPelsPerMeter: D$ 0
 DEFAULT_ICONIMAGE.BmpNfoHdr.biClrUsed: D$ 0
 DEFAULT_ICONIMAGE.BmpNfoHdr.biClrImportant: D$ 0

; RGBQUAD Array.
Default_iIconPalette:   ; Blue,green,red,0    (16 color palette -values seams to be fixed ones-)

 DEF_RGBQUAD.Data1.rgbBlue: B$  0    DEF_RGBQUAD.Data1.rgbGreen: B$  0    DEF_RGBQUAD.Data1.rgbRed: B$  0   DEF_RGBQUAD.Data1.rgbReserved: B$  0    ; color 0
 DEF_RGBQUAD.Data2.rgbBlue: B$  0    DEF_RGBQUAD.Data2.rgbGreen: B$  0    DEF_RGBQUAD.Data2.rgbRed: B$ 128  DEF_RGBQUAD.Data2.rgbReserved: B$  0    ; 1
 DEF_RGBQUAD.Data3.rgbBlue: B$  0    DEF_RGBQUAD.Data3.rgbGreen: B$ 128   DEF_RGBQUAD.Data3.rgbRed: B$  0   DEF_RGBQUAD.Data3.rgbReserved: B$  0    ; 2
 DEF_RGBQUAD.Data4.rgbBlue: B$  0    DEF_RGBQUAD.Data4.rgbGreen: B$ 128   DEF_RGBQUAD.Data4.rgbRed: B$ 128  DEF_RGBQUAD.Data4.rgbReserved: B$  0    ; 3
 DEF_RGBQUAD.Data5.rgbBlue: B$  128  DEF_RGBQUAD.Data5.rgbGreen: B$  0    DEF_RGBQUAD.Data5.rgbRed: B$  0   DEF_RGBQUAD.Data5.rgbReserved: B$  0    ; 4
 DEF_RGBQUAD.Data6.rgbBlue: B$  128  DEF_RGBQUAD.Data6.rgbGreen: B$  0    DEF_RGBQUAD.Data6.rgbRed: B$ 128  DEF_RGBQUAD.Data6.rgbReserved: B$  0    ; 5
 DEF_RGBQUAD.Data7.rgbBlue: B$  128  DEF_RGBQUAD.Data7.rgbGreen: B$ 128   DEF_RGBQUAD.Data7.rgbRed: B$  0   DEF_RGBQUAD.Data7.rgbReserved: B$  0    ; 6
 DEF_RGBQUAD.Data8.rgbBlue: B$  192  DEF_RGBQUAD.Data8.rgbGreen: B$ 192   DEF_RGBQUAD.Data8.rgbRed: B$ 192  DEF_RGBQUAD.Data8.rgbReserved: B$  0    ; 7
 DEF_RGBQUAD.Data9.rgbBlue: B$  128  DEF_RGBQUAD.Data9.rgbGreen: B$ 128   DEF_RGBQUAD.Data9.rgbRed: B$ 128  DEF_RGBQUAD.Data9.rgbReserved: B$  0    ; 8
 DEF_RGBQUAD.Data10.rgbBlue: B$  0   DEF_RGBQUAD.Data10.rgbGreen: B$  0   DEF_RGBQUAD.Data10.rgbRed: B$ 255 DEF_RGBQUAD.Data10.rgbReserved: B$  0   ; 9 Red
 DEF_RGBQUAD.Data11.rgbBlue: B$  0   DEF_RGBQUAD.Data11.rgbGreen: B$ 255  DEF_RGBQUAD.Data11.rgbRed: B$  0  DEF_RGBQUAD.Data11.rgbReserved: B$  0   ; A
 DEF_RGBQUAD.Data12.rgbBlue: B$  0   DEF_RGBQUAD.Data12.rgbGreen: B$ 255  DEF_RGBQUAD.Data12.rgbRed: B$ 255 DEF_RGBQUAD.Data12.rgbReserved: B$  0   ; B
 DEF_RGBQUAD.Data13.rgbBlue: B$  255 DEF_RGBQUAD.Data13.rgbGreen: B$  0   DEF_RGBQUAD.Data13.rgbRed: B$  0  DEF_RGBQUAD.Data13.rgbReserved: B$  0   ; C blue
 DEF_RGBQUAD.Data14.rgbBlue: B$  255 DEF_RGBQUAD.Data14.rgbGreen: B$  0   DEF_RGBQUAD.Data14.rgbRed: B$ 255 DEF_RGBQUAD.Data14.rgbReserved: B$  0   ; D
 DEF_RGBQUAD.Data15.rgbBlue: B$  255 DEF_RGBQUAD.Data15.rgbGreen: B$ 255  DEF_RGBQUAD.Data15.rgbRed: B$  0  DEF_RGBQUAD.Data15.rgbReserved: B$  0   ; E
 DEF_RGBQUAD.Data16.rgbBlue: B$  255 DEF_RGBQUAD.Data16.rgbGreen: B$ 255  DEF_RGBQUAD.Data16.rgbRed: B$ 255 DEF_RGBQUAD.Data16.rgbReserved: B$  0   ; F


Default_iIconXorMask:   ; XOR color mask: (32*16 octets > 2 pixels / byte > 32*32 pixels)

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

Default_iIconAndMask:   ; AND monochrome mask: (8*16 octects > 8 pixels / byte > 32*32 pixels)

B$    0    0    0   0F    0    0    0   07    0    0    0   03    0    0    0   01
B$  080    0    0   01  0C0    0    0   01  0E0    0    0   01  0F0    0    0   01
B$  0F0    0    0   01  0F0    0    0   01  0F0   03  080   01  0F8   03  080   01
B$  0FC   03  080   01   06   03  080   01   03   03  0C0   01   01  0FF  0E0   01
B$    0  0C0  030   01    0  0C0  018   01    0  0C0   0F  0FF    0  0C0   07  0FF
B$    0    0    0   07    0    0    0   03    0    0    0   01    0    0    0    0
B$    0    0    0    0    0    0    0    0  080    0    0    0  0C0    0    0    0
B$  0E0    0    0    0  0F0    0    0    0  0FF  0FF  0F8    0  0FF  0FF  0FC    0

;Default_EndiIconAndMask:
Default_IconEnd:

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

Default_GroupIcon:

 Default_GRPICONDIR.idReserved: W$ 0    ; reserved (must be 0)
 Default_GRPICONDIR.idType: W$ 1        ; type 1 for icon and 2 for cursor
 Default_GRPICONDIR.idCount: W$ 1       ; How many images?
; followed by GRPICONDIRENTRY. idEntries. The entries for each image
; The idCount member indicates how many images are present in the icon resource.
; The size of the idEntries array (GRPICONDIRENTRY structure below) is determined by idCount.
; There exists one GRPICONDIRENTRY for each icon image in the resource, providing details about its size and color depth.
 Default_GRPICONDIRENTRY.bWidth: B$ 32  ; Width, in pixels, of the image
 Default_GRPICONDIRENTRY.bHeight: B$ 32 ; Height, in pixels, of the image
 Default_GRPICONDIRENTRY.bColorCount: B$ 16 ; Number of colors in image (0 if >=8bpp)
 Default_GRPICONDIRENTRY.bReserved: B$ 0    ; Reserved
 Default_GRPICONDIRENTRY.wPlanes: W$ 1      ; Color Planes
 Default_GRPICONDIRENTRY.wBitCount: W$ 4    ; Bits per pixel
 Default_GRPICONDIRENTRY.dwBytesInRes: D$ Default_IconEnd-Default_iIconHeader    ; how many bytes in this resource ? 64+512+128+Size_Of_ICONIMAGE = uIconEnd-uIcon
 Default_GRPICONDIRENTRY.nId: W$ 1              ; the ID
; The dwBytesInRes member indicates the total size of the RT_ICON resource referenced by the nID member.
; nID is the RT_ICON identifier that can be passed to FindResource, LoadResource and LockResource to obtain
; a pointer to the ICONIMAGE structure (defined above) for this image.
; While Windows imposes no restrictions on the sizes of icons, common sizes include 16, 32, and 48 pixels square.
; For this reason, developers are encouraged to include a minimum of the following sizes and color depths in
; their icon resources:
; 16 x 16 = 16 colors
; 32 x 32 = 16 colors
; 48 x 48 = 256 colors

Default_uGroupIconEnd:]













































