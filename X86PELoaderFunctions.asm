TITLE X86PELoaderFunctions


;;
    OffsettoRVA     RVAtoOffset     ImageRVAtoVA    ImageRVAtoSection
    RTLImageRVAtoVA RTLImageRVAtoSection    dbg_IsPointtoVirtualSection
    ImageDirEntryToDataFromPEHdr
;;


____________________________________________________________________________________________
____________________________________________________________________________________________

;;
    OffsettoRVA Function

    Routine Description:

        This function locates the RVA through a inputed raw offset of the PE File.

    Arguments:

        Offset [in] - The offset to be calculated.
        pPEHdr [in] - A pointer to an IMAGE_NT_HEADERS structure ('PE' signature). This structure can be obtained by
                      calling the ImageNtHeader function.

    Return Value:
                    If the function suceeds it retuns the RVA of the offset
                    If the function fails, it retunr FALSE.

    Example:
   
                call OffsettoRVA 0F1B, D@PeOrigin

    Reference:  http://hi.baidu.com/ximo2006/blog/item/cbf745f82f19ffd2b58f315c.html
                http://forum.exetools.com/showthread.php?t=6042
                www.ntcore.com/files/netint_injection/SectComp.cff

    Author:
        Gustavo Trigueiros (aka: Beyond2000! or Guga)
;;

Proc OffsettoRVA:
    Arguments @InputOffset, @pPEHdr
    Uses edx, ecx, edi

    mov edx D@pPEHdr
    movzx ecx W$edx+PeHeader.FileHeader.NumberOfSectionsDis
    mov edi D@InputOffset
    add edx SizeOf_PeHeader ; point to  IMAGE_SECTION_HEADER

    .While ecx <> 0 ; check all sections
        mov eax D$edx+SectionsHeaders.PointerToRawDataDis
        add eax D$edx+SectionsHeaders.SizeOfRawDataDis
        .If_And edi >= D$edx+SectionsHeaders.PointerToRawDataDis, edi < eax
            mov eax D$edx+SectionsHeaders.PointerToRawDataDis
            sub edi eax ; edi == Offset - PointerToRawData
            mov eax D$edx+SectionsHeaders.VirtualAddressDis
            add eax edi ; eax == Offset - PointerToRawData + VirtualAddress
                        ; Offset = VirtualAddress+(InOffset-PointerToRawData)
            ExitP
        .End_If
        add edx SizeOf_SectionsHeaders
        dec ecx
    .End_While

    xor eax eax

EndP
_________________________________________________________________________________________

;;
    RVAtoOffset Function

    Routine Description:

        This function locates the raw offset of a PE through a inputed RVA value.

    Arguments:

        InputRVA [in] - The RVA to be calculated.
        pPEHdr [in] - A pointer to an IMAGE_NT_HEADERS structure ('PE' signature). This structure can be obtained by
                      calling the ImageNtHeader function.

    Return Value:
                    If the function suceeds it retuns the offset related to that RVA
                    If the function fails, it retunr FALSE.

    Example:
   
                call RVAtoOffset 02400, D@PeOrigin

    Reference:  http://hi.baidu.com/ximo2006/blog/item/cbf745f82f19ffd2b58f315c.html
                http://forum.exetools.com/showthread.php?t=6042
                www.ntcore.com/files/netint_injection/SectComp.cff

    Author:
        Gustavo Trigueiros (aka: Beyond2000! or Guga)
;;

Proc RVAtoOffset:
    Arguments @InputRVA, @pPEHdr
    Uses edx, ecx, edi, esi

    mov edx D@pPEHdr
    movzx ecx W$edx+PeHeader.FileHeader.NumberOfSectionsDis
    mov edi D@InputRVA
    add edx SizeOf_PeHeader ; point to  IMAGE_SECTION_HEADER

    .While ecx <> 0 ; check all sections

        mov eax D$edx+SectionsHeaders.VirtualAddressDis
        add eax D$edx+SectionsHeaders.SizeOfRawDataDis
        .If_And edi >= D$edx+SectionsHeaders.VirtualAddressDis, edi < eax
            ; 0EF3 = 0C00 +02F3 = RawOffset + (inputRVA-RVA)
            ; RVA = PointerToRawData + (InRVA-VirtualAddress)
            sub edi D$edx+SectionsHeaders.VirtualAddressDis
            add edi D$edx+SectionsHeaders.PointerToRawDataDis
            mov eax edi
            ExitP
        .End_If
        add edx SizeOf_SectionsHeaders
        dec ecx
    .End_While

    xor eax eax

EndP

_________________________________________________________________________________________

;;
    ImageRVAtoVA

    Locates a relative virtual address (RVA) within the image header of a file that is mapped as a file
    and returns the virtual address of the corresponding byte in the file.

    Parameters
        NtHeaders [in]: A pointer to an IMAGE_NT_HEADERS structure. This structure can be obtained by
                        calling the ImageNtHeader function.
        Rva [in]:       The relative virtual address to be located.
        LastRvaSection [in, optional]:  A pointer to an IMAGE_SECTION_HEADER structure that specifies
                                        the last RVA section. This is an optional parameter.
                                        When specified, it points to a variable that contains the last
                                        section value used for the specified image to translate an RVA to a VA.

    Return value:   If the function succeeds, the return value is the virtual address in the mapped file.
                    If the function fails, the return value is NULL. To retrieve extended error information,
                    call GetLastError.

    Remarks:        The ImageRvaToVa function locates an RVA within the image header of a file that is mapped
                    as a file and returns the virtual address of the corresponding byte in the file.
                    All DbgHelp functions, such as this one, are single threaded. Therefore, calls from more
                    than one thread to this function will likely result in unexpected behavior or memory corruption.
                    To avoid this, you must synchronize all concurrent calls from more than one thread to this function.

;;

Proc ImageRVAtoVA:
    Arguments @NtHeader, @Rva
    Uses edx, esi

    call ImageRVAtoSection D@NtHeader, D@Rva
    On eax = 0, ExitP

    mov edx D@NTHeader
    mov esi edx
    mov eax D$edx+PeHeader.OptionalHeader.ImageBaseDis
    add eax D@Rva
    add esi SizeOf_PeHeader ; point to  IMAGE_SECTION_HEADER
    add eax D$esi+SectionsHeaders.PointerToRawDataDis
    sub eax D$esi+SectionsHeaders.VirtualAddressDis

EndP
_________________________________________________________________________________________

;;
    ImageRVAtoSection function

    Locates the section within the image header of a file that is mapped as a file
    and returns a value correspónding to the section table entry for that RVA.

    Parameters:
        NtHeaders [in]: A pointer to an IMAGE_NT_HEADERS structure. This structure can be obtained by calling
                        the ImageNtHeader function.
        Rva [in]:   The relative virtual address to be located.

    Return value:   If the function succeeds, the return value is the number (position) of the section where the RVA belongs to.
                    Example, if RVA is at the 3rd section, the returned value is 3, if it is at 2nd section it will return 2 and so on.
                    If the function fails, the return value is NULL.

    Remarks:    All DbgHelp functions, such as this one, are single threaded. Therefore, calls from more than
                one thread to this function will likely result in unexpected behavior or memory corruption.
                To avoid this, you must synchronize all concurrent calls from more than one thread to this function.

    Example:
        call ImageRVAtoSection D@PeOrigin,04599

    Reference: http://msdn.microsoft.com/en-us/library/windows/desktop/ms680217(v=vs.85).aspx

    Author:
            Gustavo Trigueiros (aka: Beyond2000! or Guga)
;;


Proc ImageRVAtoSection:
    Arguments @NtHeader, @Rva
    Local @RvaSectionAlignment
    Uses ecx, ebx, edx, esi

    xor eax eax
    mov edx D@NTHeader
    movzx ecx W$edx+PeHeader.FileHeader.NumberOfSectionsDis
    On ecx = 0, ExitP
    move D@RvaSectionAlignment D$edx+PeHeader.OptionalHeader.SectionAlignmentDis
    add edx SizeOf_PeHeader ; point to  IMAGE_SECTION_HEADER
    While ecx <> 0
        inc eax
        mov esi D$edx+SectionsHeaders.VirtualAddressDis
        mov ebx D$edx+SectionsHeaders.SrcMiscVirtualSizeDis
      ; Some compiler (Watcom-C) may set the RVA to zero. So... :
        On ebx < D$edx+SectionsHeaders.SizeOfRawDataDis, mov ebx D$edx+SectionsHeaders.SizeOfRawDataDis

        add ebx esi
        Align_On_Variable D@RvaSectionAlignment ebx
        .If_And esi <= D@Rva, D@Rva < ebx
            ExitP
        .End_If
        add edx SizeOf_SectionsHeaders
        dec ecx
    End_While

    xor eax eax

EndP
_________________________________________________________________________________________

;;
    RTLImageRVAtoVA

    Locates a relative virtual address (RVA) within the image header of a file that is mapped as a file
    and returns the virtual address of the corresponding byte in the file.

    Parameters
        NtHeaders [in]: A pointer to an IMAGE_NT_HEADERS structure. This structure can be obtained by
                        calling the ImageNtHeader function. It is the 'PE' signature
        BaseAddress [in]:   The base address of an image that is mapped into memory through a call to
                            the MapViewOfFile function.
                            If this member is &NULL, the function will return the offset related to the RVA. Ex: 085C4
                            If the member is a image base value, the funtion it will return the VA related to the RVA. Ex: 04091C4
        Rva [in]:       The relative virtual address to be located.
        pLastRvaSection [in, optional]:  A pointer to an IMAGE_SECTION_HEADER structure that specifies
                                         the last RVA section. This is an optional parameter.
                                         When specified, it points to a variable that contains the last
                                         section value used for the specified image to translate an RVA to a VA.

    Return value:   If the function succeeds, the return value is the virtual address in the mapped file.
                    If the function fails, the return value is NULL. To retrieve extended error information,
                    call GetLastError.

    Examples:
                    1)
                        Proc XXXXX
                            Local @DiffAdded
                            (...)
                            mov edx D@PeOrigin
                            ; in case we have a PE with 03 sections we do this:
                            mov D@DiffAdded2 edx | add D@DiffAdded2 SizeOf_PeHeader | add D@DiffAdded2 SizeOf_SectionsHeaders | add D@DiffAdded2 SizeOf_SectionsHeaders
                            lea esi D@DiffAdded2 ; esi is a pointer to the last section of the PE
                            call RTLImageRVAtoVA edx, D$edx+PeHeader.OptionalHeader.ImageBaseDis, 01154, esi               

                    2)
                        mov edx D@PeOrigin
                        call RTLImageRVAtoVA edx, 0, 03012, 0

    Remarks:        The ImageRvaToVa function locates an RVA within the image header of a file that is mapped
                    as a file and returns the virtual address of the corresponding byte in the file.
                    All DbgHelp functions, such as this one, are single threaded. Therefore, calls from more
                    than one thread to this function will likely result in unexpected behavior or memory corruption.
                    To avoid this, you must synchronize all concurrent calls from more than one thread to this function.

;;

Proc RtlImageRvaToVa:
    Arguments @NtHeader, @BaseAddress, @Rva, @pLastRvaSection
    Local @FileAlignment
    Uses esi, edi, edx, ecx

    mov esi D@pLastRvaSection
    mov edi D@Rva
    mov edx D@NtHeader
    move D@FileAlignment D$edx+PeHeader.OptionalHeader.FileAlignmentDis

    If esi <> 0
        mov ecx D$esi
        mov eax D$ecx+SectionsHeaders.VirtualAddressDis
        mov edx D$ecx+SectionsHeaders.SizeOfRawDataDis
        Align_On_Variable D@FileAlignment edx | add edx eax
    End_If

    If_Or esi = 0, ecx = 0, edi < eax, edi >= edx
        call RTLImageRVAtoSection D@NtHeader, D@BaseAddress, edi
        mov ecx eax
    End_If

    xor eax eax
    On ecx = 0, ExitP

    If esi <> 0
        mov D$esi ecx
    End_if

    If D@BaseAddress = 0
        mov eax D$ecx+SectionsHeaders.PointerToRawDataDis
        sub eax D$ecx+SectionsHeaders.VirtualAddressDis
    End_If
    add eax D@BaseAddress
    add eax edi

EndP
_________________________________________________________________________________________


;;
    RTLImageRVAtoSection function

    Locates a relative virtual address (RVA) within the image header of a file that is mapped as a file
    and returns a pointer to the section table entry for that RVA.

    Parameters:
        NtHeaders [in]: A pointer to an IMAGE_NT_HEADERS structure. This structure can be obtained by calling
                        the ImageNtHeader function.
    Base [in]:  This parameter is reserved.
    Rva [in]:   The relative virtual address to be located.

    Return value:   If the function succeeds, the return value is a pointer to an IMAGE_SECTION_HEADER structure.
                    If the function fails, the return value is NULL. To retrieve extended error information,
                    call GetLastError.

    Remarks:    All DbgHelp functions, such as this one, are single threaded. Therefore, calls from more than
                one thread to this function will likely result in unexpected behavior or memory corruption.
                To avoid this, you must synchronize all concurrent calls from more than one thread to this function.

    Example:
                call RTLImageRVAtoSection D@NtHeader, D@BaseAddress, D@Rva

    Reference: http://msdn.microsoft.com/en-us/library/windows/desktop/ms680217(v=vs.85).aspx

;;

Proc RTLImageRVAtoSection:
    Arguments @NtHeader, @BaseAddress, @Rva
    Local @RvaSectionAlignment
    Uses ecx, ebx, edx, esi

    xor eax eax
    mov edx D@NTHeader
    movzx ecx W$edx+PeHeader.FileHeader.NumberOfSectionsDis
    On ecx = 0, ExitP
    move D@RvaSectionAlignment D$edx+PeHeader.OptionalHeader.SectionAlignmentDis
    add edx SizeOf_PeHeader ; point to  IMAGE_SECTION_HEADER
    mov eax edx
    While ecx <> 0
        mov esi D$edx+SectionsHeaders.VirtualAddressDis
        mov ebx D$edx+SectionsHeaders.SrcMiscVirtualSizeDis
        ; Some compiler (Watcom-C) may set the RVA to zero. So... :
        On ebx < D$edx+SectionsHeaders.SizeOfRawDataDis, mov ebx D$edx+SectionsHeaders.SizeOfRawDataDis

        add ebx esi
        Align_On_Variable D@RvaSectionAlignment ebx
        .If_And esi <= D@Rva, D@Rva < ebx
            ExitP
        .End_If
        add edx SizeOf_SectionsHeaders
        mov eax edx
        dec ecx
    End_While

    xor eax eax

EndP
_________________________________________________________________________________________

; See if a address is inside Virtual Adrress anywhere in the Section Structures
; see CheckExport

Proc dbg_IsPointtoVirtualSection:
    Arguments @InputRVA, @SectionCount, @PESection, @BaseAddress, @PEHeader
    Local @RvaSectionAlignment, @SectionRVASize, @FileAlignment
    Uses esi, ecx, edx

; ReAlignPE
; If virtualsize <= SizeinFile we have no Virtual address
; SectionsHeaders.SrcMiscVirtualSizeDis <= SectionsHeaders.SizeOfRawDataDis = no Virtual Address

; limites are:
; SectionsHeaders.VirtualAddressDis+SectionsHeaders.SizeOfRawDataDis+1 = start of virtual adress
; SectionsHeaders.VirtualAddressDis+SectionsHeaders.SrcMiscVirtualSizeDis = end of virtual adddress
; so if InputRVA is anywhere between start and end of virtual address we return true

    mov esi D@PESection
    add esi D@BaseAddress
    mov ecx D@SectionCount
    xor eax eax
    mov ebx D@InputRVA

    mov edx D@PEHeader
    add edx D@BaseAddress
    move D@RvaSectionAlignment D$edx+PeHeader.OptionalHeader.SectionAlignmentDis;01000
    move D@FileAlignment D$edx+PeHeader.OptionalHeader.FileAlignmentDis

    ; start of virtual data begins at SectionsHeaders.VirtualAddressDis+SectionsHeaders.SizeOfRawDataDis

    .Do

        mov edx D$esi+SectionsHeaders.SrcMiscVirtualSizeDis
      ; Some compiler (Watcom-C) may set the RVA to zero. So... :
        If edx < D$esi+SectionsHeaders.SizeOfRawDataDis;SECTION_FILESIZE
            mov edx D$esi+SectionsHeaders.SizeOfRawDataDis;SECTION_FILESIZE
        End_If
        Align_On_Variable D@RvaSectionAlignment edx
        add edx D$esi+SectionsHeaders.VirtualAddressDis
        mov D@SectionRVASize edx ; end of virtual address

        mov edx D$esi+SectionsHeaders.SizeOfRawDataDis | Align_On_Variable D@FileAlignment edx | add edx D$esi+SectionsHeaders.VirtualAddressDis; edx = start of virtual data

        ..If D@SectionRVASize >= edx;D$esi+SectionsHeaders.SrcMiscVirtualSizeDis > edx ; On this section, If virtualsize > Size of raw data this section contains virtual data

            .If_And ebx >= edx, ebx < D@SectionRVASize;D$esi+SectionsHeaders.SrcMiscVirtualSizeDis
                mov eax &TRUE | ExitP
            .End_If

        ..End_If
        add esi SizeOf_SectionsHeaders
        dec ecx
    .Loop_Until ecx = 0

EndP
_________________________________________________________________________________________

;;
    ImageDirEntryToDataFromPEHdr
        This function is similar to ImageDirectoryEntryToData. It retrieves information about the
        data in a directory entry (IMAGE_NT_HEADERS.DataDirectory) in a File that was loaded.

        Parameters:
            pFileinMem(in) - Pointer to a file opened (read or mapped) to retrieve data information about it´s directory structure
            pPEHdr(in) -    A pointer to an IMAGE_NT_HEADERS structure ('PE' signature)of the file. This structure can be obtained by
                            calling the ImageNtHeader function. The pointer can be retrieved with CheckPE_MZ function
            DirectoryEntry(in)  -   The index number of the desired directory entry. This parameter can be one of the following equates.

                                    &IMAGE_DIRECTORY_ENTRY_EXPORT            0 Export directory
                                    &IMAGE_DIRECTORY_ENTRY_IMPORT           01 Import directory
                                    &IMAGE_DIRECTORY_ENTRY_RESOURCE         02 Resource directory
                                    &IMAGE_DIRECTORY_ENTRY_EXCEPTION        03 Exception directory
                                    &IMAGE_DIRECTORY_ENTRY_SECURITY         04 Security directory
                                    &IMAGE_DIRECTORY_ENTRY_BASERELOC        05 Base relocation table
                                    &IMAGE_DIRECTORY_ENTRY_DEBUG            06 Debug directory
                                    &IMAGE_DIRECTORY_ENTRY_ARCHITECTURE     07 Architecture-specific data
                                    &IMAGE_DIRECTORY_ENTRY_GLOBALPTR        08 The relative virtual address of global pointer
                                    &IMAGE_DIRECTORY_ENTRY_TLS              09 Thread local storage directory
                                    &IMAGE_DIRECTORY_ENTRY_LOAD_CONFIG      10 Load configuration directory
                                    &IMAGE_DIRECTORY_ENTRY_BOUND_IMPORT     11 Bound import directory
                                    &IMAGE_DIRECTORY_ENTRY_IAT              12 Import address table
                                    &IMAGE_DIRECTORY_ENTRY_DELAY_IMPORT     13 Delay import table
                                    &IMAGE_DIRECTORY_ENTRY_COM_DESCRIPTOR   14 COM descriptor table

            pSize(out) - A pointer to a variable that receives the size of the data for the directory entry, in bytes.
            pVA(out/optional)   - A pointer to a variable that receives the VA for the directory entry if existent. If no VA is produced, the resultant output is 0.
                                  If you don´ want to save VA info, just set this parameter to 0 (default).

    References:
        https://doxygen.reactos.org/d5/d51/pe__module_8c_source.html
        https://learn.microsoft.com/en-us/windows/win32/api/dbghelp/nf-dbghelp-imagedirectoryentrytodataex
        https://doxygen.reactos.org/dc/d30/dll_2win32_2dbghelp_2compat_8c_source.html
;;

Proc ImageDirEntryToDataFromPEHdr:
    Arguments @pFileinMem, @pPEHdr, @DirectoryEntry, @pSize, @pVA
    Local @BaseAddress, @RVA
    Uses esi, ecx

    xor eax eax
    If D@DirectoryEntry > &IMAGE_DIRECTORY_ENTRY_COM_DESCRIPTOR
        ExitP
    Else_If_And D@pFileinMem = 0, D@pVA = 0
        ExitP
    End_If

    mov esi D@pPEHdr
    mov eax D$esi+PeHeader.OptionalHeader.ImageBaseDis | mov D@BaseAddress eax
    add esi PeHeader.DataDirectory.ExportDis
    mov eax D@DirectoryEntry
    mov ecx D$esi+eax*8+4 ; size of directory entry
    call RVAtoOffset D$esi+eax*8, D@pPEHdr ; convert the directory entry RVA to offset
    On eax = 0, ExitP
    mov D@RVA eax
    If D@pVA <> 0
        call ImageRVAtoVA D@pPEHdr, eax
        ;call RVAtoOffset eax, D@pPEHdr
        ;mov esi D@pVA | add eax D@BaseAddress | mov D$esi eax
        ;sub eax D@BaseAddress ; restore to the original RVA
    End_If
    mov eax D@RVA
    If D@pFileinMem <> 0
        add eax D@pFileinMem
    End_If
    mov esi D@pSize | mov D$esi ecx

ExitP

    mov esi D@pPEHdr
    ;mov eax D$esi+PeHeader.OptionalHeader.ImageBaseDis | mov D@BaseAddress eax

    .If D@DirectoryEntry = &IMAGE_DIRECTORY_ENTRY_EXPORT
        mov eax PeHeader.DataDirectory.ExportDis
        mov ecx D$esi+PeHeader.DataDirectory.ExportSizeDis
    .Else_If D@DirectoryEntry = &IMAGE_DIRECTORY_ENTRY_IMPORT
        mov eax PeHeader.DataDirectory.ImportDis
        mov ecx D$esi+PeHeader.DataDirectory.ImportSizeDis
    .Else_If D@DirectoryEntry = &IMAGE_DIRECTORY_ENTRY_RESOURCE
        mov eax PeHeader.DataDirectory.ResourceDis
        mov ecx D$esi+PeHeader.DataDirectory.ResourceSizeDis
    .Else_If D@DirectoryEntry = &IMAGE_DIRECTORY_ENTRY_EXCEPTION
        mov eax PeHeader.DataDirectory.ExceptionDis
        mov ecx D$esi+PeHeader.DataDirectory.ExceptionSizeDis
    .Else_If D@DirectoryEntry = &IMAGE_DIRECTORY_ENTRY_SECURITY
        mov eax PeHeader.DataDirectory.CertificateDis
        mov ecx D$esi+PeHeader.DataDirectory.CertificateSizeDis
    .Else_If D@DirectoryEntry = &IMAGE_DIRECTORY_ENTRY_BASERELOC
        mov eax PeHeader.DataDirectory.RelocationDis
        mov ecx D$esi+PeHeader.DataDirectory.RelocationSizeDis
    .Else_If D@DirectoryEntry = &IMAGE_DIRECTORY_ENTRY_DEBUG
        mov eax PeHeader.DataDirectory.DebugDis
        mov ecx D$esi+PeHeader.DataDirectory.DebugSizeDis
    .Else_If D@DirectoryEntry = &IMAGE_DIRECTORY_ENTRY_ARCHITECTURE
        mov eax PeHeader.DataDirectory.ArchitectureDis
        mov ecx D$esi+PeHeader.DataDirectory.ArchitectureSizeDis
    .Else_If D@DirectoryEntry = &IMAGE_DIRECTORY_ENTRY_GLOBALPTR
        mov eax PeHeader.DataDirectory.GPRegDis
        mov ecx D$esi+PeHeader.DataDirectory.GPRegSizeDis
    .Else_If D@DirectoryEntry = &IMAGE_DIRECTORY_ENTRY_TLS
        mov eax PeHeader.DataDirectory.ThreadDis
        mov ecx D$esi+PeHeader.DataDirectory.ThreadSizeDis
    .Else_If D@DirectoryEntry = &IMAGE_DIRECTORY_ENTRY_LOAD_CONFIG
        mov eax PeHeader.DataDirectory.ConfigTableDis
        mov ecx D$esi+PeHeader.DataDirectory.ConfigTableSizeDis
    .Else_If D@DirectoryEntry = &IMAGE_DIRECTORY_ENTRY_BOUND_IMPORT
        mov eax PeHeader.DataDirectory.BoundIATDis
        mov ecx D$esi+PeHeader.DataDirectory.BoundIATSizeDis
    .Else_If D@DirectoryEntry = &IMAGE_DIRECTORY_ENTRY_IAT
        mov eax PeHeader.DataDirectory.IATDis
        mov ecx D$esi+PeHeader.DataDirectory.IATSizeDis
    .Else_If D@DirectoryEntry = &IMAGE_DIRECTORY_ENTRY_DELAY_IMPORT
        mov eax PeHeader.DataDirectory.DelayIDDis
        mov ecx D$esi+PeHeader.DataDirectory.DelayIDSizeDis
    .Else_If D@DirectoryEntry = &IMAGE_DIRECTORY_ENTRY_COM_DESCRIPTOR
        mov eax PeHeader.DataDirectory.COMDis
        mov ecx D$esi+PeHeader.DataDirectory.COMSizeDis
    .End_If
    call RVAtoOffset D$esi+eax, D@pPEHdr
    On eax = 0, ExitP
    add eax D@pFileinMem;@BaseAddress
    mov esi D@pSize | mov D$esi ecx
EndP
_________________________________________________________________________________________

Proc GetFullDirectoryDataFromFile:

EndP

_________________________________________________________________________________________

;;

https://periciacomputacional.com/formato-pe-portable-executable-pe-e-common-object-file-format-coff/
https://learn.microsoft.com/pt-br/windows/win32/debug/pe-format?redirectedfrom=MSDN#debug-type
https://learn.microsoft.com/en-us/windows/win32/debug/pe-format?redirectedfrom=MSDN#debug-type
https://github.com/dotnet/roslyn
http://www.rdos.net/svn/tags/V9.2.5/watcom/bld/w32api/include/winnt.mh
https://fossies.org/linux/yara/libyara/modules/pe/pe.c
https://0xc0decafe.com/malware-analyst-guide-to-pe-timestamps
https://www.debuginfo.com/articles/debuginfomatch.html
https://github.com/winsiderss/systeminformer/blob/master/tools/peview/peprp.c#L85
https://llvm.org/docs/PDB/CodeViewTypes.html#id30
https://driver-symbols.nvidia.com/

IMAGE_DEBUG_DIRECTORY

Characteristics:    Reserved, must be zero.
TimeDateStamp:      The time and date that the debug data was created.
MajorVersion:       The major version number of the debug data format.
MinorVersion:       The minor version number of the debug data format.
Type:               The format of debugging information. This field enables support of multiple debuggers.
                    For more information, see Debug Type.
SizeOfData:         The size of the debug data (not including the debug directory itself).
AddressOfRawData:   The address of the debug data when loaded, relative to the image base.
PointerToRawData:   The file pointer to the debug data.

Debug Type

The following values are defined for the Type field of the debug directory entry:

Constant                                Value   Description
&IMAGE_DEBUG_TYPE_UNKNOWN                0       An unknown value that is ignored by all tools.
&IMAGE_DEBUG_TYPE_COFF                   1       The COFF debug information (line numbers, symbol table, and string table all stored in the executable). This type of debug information is also pointed to by fields in the file headers.
&IMAGE_DEBUG_TYPE_CODEVIEW               2       The Visual C++ debug information. CodeView debug information (stored in the executable) or Program Database debug information (stored in PDB file) 
&IMAGE_DEBUG_TYPE_FPO                    3       The frame pointer omission (FPO) information. This information tells the debugger how to interpret nonstandard stack frames,
                                                 which use the EBP register for a purpose other than as a frame pointer.  Frame pointer omission information, which helps debug optimised executables
&IMAGE_DEBUG_TYPE_MISC                   4       The location of DBG file. CodeView debug information (stored in DBG file) 
&IMAGE_DEBUG_TYPE_EXCEPTION              5       A copy of .pdata section.
&IMAGE_DEBUG_TYPE_FIXUP                  6       Reserved.
&IMAGE_DEBUG_TYPE_OMAP_TO_SRC            7       The mapping from an RVA in image to an RVA in source image.
&IMAGE_DEBUG_TYPE_OMAP_FROM_SRC          8       The mapping from an RVA in source image to an RVA in image.
&IMAGE_DEBUG_TYPE_BORLAND                9       Reserved for Borland.
&IMAGE_DEBUG_TYPE_RESERVED10             10      Reserved.
&IMAGE_DEBUG_TYPE_CLSID                  11      CLSID debug type. Reserved.
&IMAGE_DEBUG_TYPE_VC_FEATURE             12
&IMAGE_DEBUG_TYPE_POGO                   13
&IMAGE_DEBUG_TYPE_ILTCG                  14
&IMAGE_DEBUG_TYPE_MPX                    15
&IMAGE_DEBUG_TYPE_REPRO                  16      PE determinism or reproducibility. 
Undefined                                17      Debugging information is embedded in the PE file at location specified by PointerToRawData. 
Undefined                                19      Stores crypto hash for the content of the symbol file used to build the PE/COFF file. 
&IMAGE_DEBUG_TYPE_EX_DLLCHARACTERISTICS  20      Extended DLL characteristics bits.
 
If the Type field is set to IMAGE_DEBUG_TYPE_FPO, the debug raw data is an array in which each member describes the stack frame of a function.
Not every function in the image file must have FPO information defined for it, even though debug type is FPO.
Those functions that do not have FPO information are assumed to have normal stack frames.
The format for FPO information is as follows:

C++ 
#define FRAME_FPO   0
#define FRAME_TRAP  1
#define FRAME_TSS   2

typedef struct _FPO_DATA {
    DWORD       ulOffStart;            // offset 1st byte of function code
    DWORD       cbProcSize;            // # bytes in function
    DWORD       cdwLocals;             // # bytes in locals/4
    WORD        cdwParams;             // # bytes in params/4
    WORD        cbProlog : 8;          // # bytes in prolog
    WORD        cbRegs   : 3;          // # regs saved
    WORD        fHasSEH  : 1;          // TRUE if SEH in func
    WORD        fUseBP   : 1;          // TRUE if EBP has been allocated
    WORD        reserved : 1;          // reserved for future use
    WORD        cbFrame  : 2;          // frame type
} FPO_DATA;
The presence of an entry of type IMAGE_DEBUG_TYPE_REPRO indicates the PE file is built in a way to achieve determinism or reproducibility.
If the input does not change, the output PE file is guaranteed to be bit-for-bit identical no matter when or where the PE is produced.
Various date/time stamp fields in the PE file are filled with part or all the bits from a calculated hash value that uses PE file content
as input, and therefore no longer represent the actual date and time when a PE file or related specific data within the PE is produced.
The raw data of this debug entry may be empty, or may contain a calculated hash value preceded by a four-byte value that represents
the hash value length.
If the Type field is set to IMAGE_DEBUG_TYPE_EX_DLLCHARACTERISTICS, the debug raw data contains extended DLL characteristics bits,
in additional to those that could be set in image's optional header. 


;;
____________________________________________________________________________________________

; Debug information

[IMAGE_DEBUG_DIRECTORY.CharacteristicsDis 0
 IMAGE_DEBUG_DIRECTORY.TimeDateStampDis 4
 IMAGE_DEBUG_DIRECTORY.MajorVersionDis 8
 IMAGE_DEBUG_DIRECTORY.MinorVersionDis 10
 IMAGE_DEBUG_DIRECTORY.Type1Dis 12
 IMAGE_DEBUG_DIRECTORY.SizeOfDataDis 16
 IMAGE_DEBUG_DIRECTORY.AddressOfRawDataDis 20
 IMAGE_DEBUG_DIRECTORY.PointerToRawDataDis 24]

[Size_Of_IMAGE_DEBUG_DIRECTORY 28]































