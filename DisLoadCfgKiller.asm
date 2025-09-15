TITLE DisLoadCfgKiller



;;
    Functions used:

    Kill_Load_Config_Directory      Kill_LDCfg_LockprefixTable64    Kill_LDCfg_EditList64
    Kill_LDCfg_LockprefixTable      Kill_LDCfg_EditList             Kill_LDCfg_SecurityCookie
    Kill_LDCfg_SafeHandler          Kill_LDCfg_GuardCheck           Kill_LDCfg_GuardCFFuntionTable
    Kill_LDCfg_GuardIATTable        Kill_LDCfg_VolatileMetadata

;;




____________________________________________________________________________________________


; See Load_Config_Directory_Structures for more information
;;
https://lucasg.github.io/2017/02/05/Control-Flow-Guard/
https://lifeinhex.com/tag/control-flow-guard/
https://www.magnumdb.com/search?q=Module
https://gist.github.com/hasherezade/65fc96472bc03a10e2a12edd2f8acb9b
https://books.google.com.br/books?id=qYDWDgAAQBAJ&pg=PA1113&lpg=PA1113&dq=GuardCFFunctionTable&source=bl&ots=dzfyd9trdl&sig=ACfU3U2j-HECCSvV1A_7YbVxeFVZOQoOIQ&hl=pt-BR&sa=X&ved=2ahUKEwjnod_s4YbmAhVYGrkGHTm5ChIQ6AEwEnoECAoQAQ#v=onepage&q=GuardCFFunctionTable&f=false
https://docs.microsoft.com/en-us/windows/win32/secbp/pe-metadata

; The flags in IMAGE_LOAD_CONFIG_DIRECTORY32_WIN10.GuardFlagsDis are:

IMAGE_GUARD_CF_ENABLE_EXPORT_SUPPRESSION 08000          ; Module enables suppression of exports
IMAGE_GUARD_CF_EXPORT_SUPPRESSION_INFO_PRESENT 04000    ; Module contains suppressed export information. This also infers that the address taken
IMAGE_GUARD_CF_FUNCTION_TABLE_PRESENT 0400              ; Module contains valid control flow target metadata
IMAGE_GUARD_CF_FUNCTION_TABLE_SIZE_MASK 0F0000000       ; Stride of Guard CF function table encoded in these bits (additional count of bytes per element)
IMAGE_GUARD_CF_FUNCTION_TABLE_SIZE_SHIFT 01C            ; Shift to right-justify Guard CF function table stride
IMAGE_GUARD_CF_INSTRUMENTED 0100                        ; Module performs control flow integrity checks using system-supplied support
IMAGE_GUARD_CF_LONGJUMP_TABLE_PRESENT 010000            ; Module contains longjmp target information
IMAGE_GUARD_CFW_INSTRUMENTED 0200                       ; Module performs control flow and write integrity checks
IMAGE_GUARD_DELAYLOAD_IAT_IN_ITS_OWN_SECTION 02000      ; Delayload import table in its own .didat section (with nothing else in it) that can be freely reprotected
IMAGE_GUARD_PROTECT_DELAYLOAD_IAT 01000                 ; Module supports read only delay load IAT
IMAGE_GUARD_RETPOLINE_PRESENT 0100000                   ; Module was built with retpoline support
IMAGE_GUARD_RF_ENABLE 040000                            ; Module requests that the OS enable return flow protection
IMAGE_GUARD_RF_INSTRUMENTED 020000                      ; Module contains return flow instrumentation and metadata
IMAGE_GUARD_RF_STRICT 080000                            ; Module requests that the OS enable return flow protection in strict mode
IMAGE_GUARD_SECURITY_COOKIE_UNUSED 0800                 ; Module does not make use of the /GS security cookie

;;

[IMAGE_GUARD_CF_ENABLE_EXPORT_SUPPRESSION 08000
 IMAGE_GUARD_CF_EXPORT_SUPPRESSION_INFO_PRESENT 04000
 IMAGE_GUARD_CF_FUNCTION_TABLE_PRESENT 0400
 IMAGE_GUARD_CF_FUNCTION_TABLE_SIZE_MASK 0F0000000
 IMAGE_GUARD_CF_FUNCTION_TABLE_SIZE_SHIFT 01C
 IMAGE_GUARD_CF_INSTRUMENTED 0100
 IMAGE_GUARD_CF_LONGJUMP_TABLE_PRESENT 010000
 IMAGE_GUARD_CFW_INSTRUMENTED 0200
 IMAGE_GUARD_DELAYLOAD_IAT_IN_ITS_OWN_SECTION 02000
 IMAGE_GUARD_PROTECT_DELAYLOAD_IAT 01000
 IMAGE_GUARD_RETPOLINE_PRESENT 0100000
 IMAGE_GUARD_RF_ENABLE 040000
 IMAGE_GUARD_RF_INSTRUMENTED 020000
 IMAGE_GUARD_RF_STRICT 080000
 IMAGE_GUARD_SECURITY_COOKIE_UNUSED 0800]


Proc Kill_Load_Config_Directory:

    GetPeHeader PeHeader.DataDirectory.ConfigTable | On D$eax = 0, ExitP

    mov ecx D$eax+4
    On ecx = 0, ExitP
    mov eax D$eax | mov edi eax | add eax D$UserPeStart

    add edi D$SectionsMap
    push ecx
    push eax
        mov al KILLFLAG | rep stosb
    pop eax
    pop ecx

    ; now we follow the proper pointers
    .If ecx = Size_Of_IMAGE_LOAD_CONFIG_DIRECTORY32_WIN10

        call Kill_LDCfg_LockprefixTable D$DisImageBase, eax, D$SectionsMap, D$EndOfSectionsMap, IMAGE_LOAD_CONFIG_DIRECTORY32_WIN10.LockPrefixTableDis
        call Kill_LDCfg_EditList D$DisImageBase, eax, D$SectionsMap, D$EndOfSectionsMap, IMAGE_LOAD_CONFIG_DIRECTORY32_WIN10.EditListDis
        call Kill_LDCfg_SecurityCookie D$DisImageBase, eax, D$SectionsMap, D$EndOfSectionsMap, IMAGE_LOAD_CONFIG_DIRECTORY32_WIN10.SecurityCookieDis
        call Kill_LDCfg_SafeHandler D$DisImageBase, eax, D$SectionsMap, D$EndOfSectionsMap, IMAGE_LOAD_CONFIG_DIRECTORY32_WIN10.SEHandlerTableDis, IMAGE_LOAD_CONFIG_DIRECTORY32_WIN10.SEHandlerCountDis
        call Kill_LDCfg_GuardCheck D$DisImageBase, eax, D$SectionsMap, D$EndOfSectionsMap, IMAGE_LOAD_CONFIG_DIRECTORY32_WIN10.GuardCFCheckFunctionPointerDis
        call Kill_LDCfg_GuardCFFuntionTable D$DisImageBase, eax, D$SectionsMap, D$EndOfSectionsMap, IMAGE_LOAD_CONFIG_DIRECTORY32_WIN10.GuardCFFunctionTableDis, IMAGE_LOAD_CONFIG_DIRECTORY32_WIN10.GuardCFFunctionCountDis, IMAGE_LOAD_CONFIG_DIRECTORY32_WIN10.GuardFlagsDis
        call Kill_LDCfg_GuardIATTable D$DisImageBase, eax, D$SectionsMap, D$EndOfSectionsMap, IMAGE_LOAD_CONFIG_DIRECTORY32_WIN10.GuardAddressTakenIatEntryTableDis, IMAGE_LOAD_CONFIG_DIRECTORY32_WIN10.GuardAddressTakenIatEntryCountDis
        call Kill_LDCfg_VolatileMetadata D$DisImageBase, eax, D$SectionsMap, D$EndOfSectionsMap, IMAGE_LOAD_CONFIG_DIRECTORY32_WIN10.VolatileMetadataPointerDis

    .Else_If ecx = Size_Of_IMAGE_LOAD_CONFIG_DIRECTORY_OLD

        call Kill_LDCfg_LockprefixTable D$DisImageBase, eax, D$SectionsMap, D$EndOfSectionsMap, IMAGE_LOAD_CONFIG_DIRECTORY_OLD.LockPrefixTableDis
        call Kill_LDCfg_EditList D$DisImageBase, eax, D$SectionsMap, D$EndOfSectionsMap, IMAGE_LOAD_CONFIG_DIRECTORY_OLD.EditListDis
        call Kill_LDCfg_SecurityCookie D$DisImageBase, eax, D$SectionsMap, D$EndOfSectionsMap, IMAGE_LOAD_CONFIG_DIRECTORY_OLD.SecurityCookieDis
        call Kill_LDCfg_SafeHandler D$DisImageBase, eax, D$SectionsMap, D$EndOfSectionsMap, IMAGE_LOAD_CONFIG_DIRECTORY_OLD.SEHandlerTableDis, IMAGE_LOAD_CONFIG_DIRECTORY_OLD.SEHandlerCountDis

    .Else_If ecx = Size_Of_IMAGE_LOAD_CONFIG_DIRECTORY

        call Kill_LDCfg_LockprefixTable D$DisImageBase, eax, D$SectionsMap, D$EndOfSectionsMap, IMAGE_LOAD_CONFIG_DIRECTORY.LockPrefixTableDis
        call Kill_LDCfg_EditList D$DisImageBase, eax, D$SectionsMap, D$EndOfSectionsMap, IMAGE_LOAD_CONFIG_DIRECTORY.EditListDis


    .Else_If ecx = Size_Of_IMAGE_LOAD_CONFIG_DIRECTORY64 ; Need further analysis for 64Bit apps.

        call Kill_LDCfg_LockprefixTable64 D$DisImageBase, eax, D$SectionsMap, D$EndOfSectionsMap, IMAGE_LOAD_CONFIG_DIRECTORY64.LockPrefixTableDis
        call Kill_LDCfg_EditList64 D$DisImageBase, eax, D$SectionsMap, D$EndOfSectionsMap, IMAGE_LOAD_CONFIG_DIRECTORY64.EditListDis

    .End_If

EndP
____________________________________________________________________________________________

Proc Kill_LDCfg_LockprefixTable64:
    Arguments @pImageBase, @pPE_ImgLoadCfgDirectory, @pSectionMap, @pSectionMapEnd, @Pos
    Uses ebx, esi, eax

    mov ebx D@Pos
    mov eax D@pPE_ImgLoadCfgDirectory
    mov esi D$eax+ebx;IMAGE_LOAD_CONFIG_DIRECTORY_OLD.SecurityCookieDis
    On esi = 0, ExitP
    sub esi D@pImageBase
    add esi D@pSectionMap ; flag the SecurityCookie pointed
    If_And esi >= D@pSectionMap, esi < D@pSectionMapEnd
        mov D$esi DATAFLAG+(DATAFLAG shl 8)+(DATAFLAG shl 16)+(DATAFLAG shl 24)
        mov D$esi+4 DATAFLAG+(DATAFLAG shl 8)+(DATAFLAG shl 16)+(DATAFLAG shl 24)
    End_If

EndP
____________________________________________________________________________________________

Proc Kill_LDCfg_EditList64:
    Arguments @pImageBase, @pPE_ImgLoadCfgDirectory, @pSectionMap, @pSectionMapEnd, @Pos
    Uses ebx, esi, eax

    mov ebx D@Pos
    mov eax D@pPE_ImgLoadCfgDirectory
    mov esi D$eax+ebx;IMAGE_LOAD_CONFIG_DIRECTORY_OLD.SecurityCookieDis
    On esi = 0, ExitP
    sub esi D@pImageBase
    add esi D@pSectionMap ; flag the SecurityCookie pointed
    If_And esi >= D@pSectionMap, esi < D@pSectionMapEnd
        mov D$esi DATAFLAG+(DATAFLAG shl 8)+(DATAFLAG shl 16)+(DATAFLAG shl 24)
        mov D$esi+4 DATAFLAG+(DATAFLAG shl 8)+(DATAFLAG shl 16)+(DATAFLAG shl 24)
    End_If

EndP
____________________________________________________________________________________________

Proc Kill_LDCfg_LockprefixTable:
    Arguments @pImageBase, @pPE_ImgLoadCfgDirectory, @pSectionMap, @pSectionMapEnd, @Pos
    Uses ebx, esi, eax

    mov ebx D@Pos
    mov eax D@pPE_ImgLoadCfgDirectory
    mov esi D$eax+ebx;IMAGE_LOAD_CONFIG_DIRECTORY_OLD.SecurityCookieDis
    On esi = 0, ExitP
    sub esi D@pImageBase
    add esi D@pSectionMap ; flag the SecurityCookie pointed
    If_And esi >= D@pSectionMap, esi < D@pSectionMapEnd
        mov D$esi DATAFLAG+(DATAFLAG shl 8)+(DATAFLAG shl 16)+(DATAFLAG shl 24)
    End_If

EndP
____________________________________________________________________________________________

Proc Kill_LDCfg_EditList:
    Arguments @pImageBase, @pPE_ImgLoadCfgDirectory, @pSectionMap, @pSectionMapEnd, @Pos
    Uses ebx, esi, eax

    mov ebx D@Pos
    mov eax D@pPE_ImgLoadCfgDirectory
    mov esi D$eax+ebx;IMAGE_LOAD_CONFIG_DIRECTORY_OLD.SecurityCookieDis
    On esi = 0, ExitP
    sub esi D@pImageBase
    add esi D@pSectionMap ; flag the SecurityCookie pointed
    If_And esi >= D@pSectionMap, esi < D@pSectionMapEnd
        mov D$esi DATAFLAG+(DATAFLAG shl 8)+(DATAFLAG shl 16)+(DATAFLAG shl 24)
    End_If

EndP
____________________________________________________________________________________________

Proc Kill_LDCfg_SecurityCookie:
    Arguments @pImageBase, @pPE_ImgLoadCfgDirectory, @pSectionMap, @pSectionMapEnd, @Pos
    Uses ebx, esi, eax

    mov ebx D@Pos
    mov eax D@pPE_ImgLoadCfgDirectory
    mov esi D$eax+ebx;IMAGE_LOAD_CONFIG_DIRECTORY_OLD.SecurityCookieDis
    On esi = 0, ExitP
    sub esi D@pImageBase
    add esi D@pSectionMap ; flag the SecurityCookie pointed
    If_And esi >= D@pSectionMap, esi < D@pSectionMapEnd
        mov D$esi DATAFLAG+(DATAFLAG shl 8)+(DATAFLAG shl 16)+(DATAFLAG shl 24)
    End_If

EndP
____________________________________________________________________________________________

Proc Kill_LDCfg_SafeHandler:
    Arguments @pImageBase, @pPE_ImgLoadCfgDirectory, @pSectionMap, @pSectionMapEnd, @Pos, @PosCnt
    Local @iCount
    Uses ebx, esi, ecx, edx, edi, eax

    mov ebx D@Pos
    mov eax D@pPE_ImgLoadCfgDirectory
    mov esi D$eax+ebx;IMAGE_LOAD_CONFIG_DIRECTORY_OLD.SecurityCookieDis
    mov ebx D@PosCnt
    mov ecx D$eax+ebx | mov D@iCount ecx
    On esi = 0, ExitP
    sub esi D@pImageBase
    mov edx esi | add edx D$UserPeStart
    add esi D@pSectionMap ; flag the SecurityCookie pointed
    ...If_And esi >= D@pSectionMap, esi < D@pSectionMapEnd

        While D@iCount <> 0

            mov D$esi KILLFLAG+(KILLFLAG shl 8)+(KILLFLAG shl 16)+(KILLFLAG shl 24)
            add esi 4 ; point to the next array

            mov ebx D$edx
            ..If ebx <> 0
                mov edi ebx
                add ebx D@pSectionMap;$SectionsMap
                .If_And ebx >= D@pSectionMap, ebx < D@pSectionMapEnd
                    If B$ebx = 0
                        add edi D$RoutingMap
                        mov B$ebx CODEFLAG
                        mov B$edi INSTRUCTION+EVOCATED+LABEL+ACCESSED+PUSH_EBP
                    End_If
                .End_If
            ..End_If
            add edx 4
            dec D@iCount
        End_While
    ...End_If

EndP
____________________________________________________________________________________________
; points to a GuardCFCheckFunction function
; https://lifeinhex.com/tag/control-flow-guard/
Proc Kill_LDCfg_GuardCheck:
    Arguments @pImageBase, @pPE_ImgLoadCfgDirectory, @pSectionMap, @pSectionMapEnd, @Pos
    ;Local @iCount
    Uses ebx, esi, ecx, edx, edi, eax

    mov ebx D@Pos
    mov eax D@pPE_ImgLoadCfgDirectory
    mov esi D$eax+ebx;IMAGE_LOAD_CONFIG_DIRECTORY_OLD.SecurityCookieDis
    ;mov ebx D@PosCnt
    ;mov ecx D$eax+ebx | mov D@iCount ecx
    On esi = 0, ExitP
    sub esi D@pImageBase
    mov edx esi | add edx D$UserPeStart
    add esi D@pSectionMap ; flag the SecurityCookie pointed
    ...If_And esi >= D@pSectionMap, esi < D@pSectionMapEnd

     ;   While D@iCount <> 0

            ;mov D$esi KILLFLAG+(KILLFLAG shl 8)+(KILLFLAG shl 16)+(KILLFLAG shl 24)
            mov D$esi DATAFLAG+(DATAFLAG shl 8)+(DATAFLAG shl 16)+(DATAFLAG shl 24)
            add esi 4 ; point to the next array

            mov ebx D$edx
            ..If ebx <> 0
                sub ebx D@pImageBase
                mov edi ebx
                add ebx D@pSectionMap;$SectionsMap
                .If_And ebx >= D@pSectionMap, ebx < D@pSectionMapEnd
                    If B$ebx = 0
                        add edi D$RoutingMap
                        mov B$ebx CODEFLAG
                        mov B$edi INSTRUCTION+EVOCATED+LABEL+ACCESSED+PUSH_EBP
                    End_If
                .End_If
            ..End_If
            ;add edx 4
            ;dec D@iCount
      ;  End_While
    ...End_If

EndP
____________________________________________________________________________________________

;;
    The Pointer is a structure like this:
    CfgFunctionTable:
    CfgFunctionTable.pFunction: D$ 0 ; Pointer to the function
    CfgFunctionTable.Type: B$ 0 ; Type of the function. 0 = Normnal. 2 = Export

Most likely, the type is:
#define IMAGE_GUARD_FLAG_FID_SUPPRESSED               0x01       // The containing GFID entry is suppressed
#define IMAGE_GUARD_FLAG_EXPORT_SUPPRESSED            0x02       // The containing GFID entry is export suppressed

; extra bytes https://docs.microsoft.com/en-us/windows/win32/secbp/pe-metadata#export-supression
IMAGE_GUARD_CF_FUNCTION_TABLE_SIZE_MASK
IMAGE_GUARD_CF_FUNCTION_TABLE_SIZE_SHIFT

Functions that are valid indirect call targets are listed in the GuardCFFunctionTable attached to the load configuration directory, sometimes termed the GFIDS table for brevity.
This is a sorted list of relative virtual addresses (RVA) that contain information about valid CFG call targets. These are, generally speaking, address taken function symbols.
An image that wants CFG enforcement must enumerate all address taken function symbols in its GFIDS table. The RVA list in the GFIDS table must be sorted properly or the image will not be loaded.
The GFIDS table is an array of 4 + n bytes, where n is given by ((GuardFlags & IMAGE_GUARD_CF_FUNCTION_TABLE_SIZE_MASK) >> IMAGE_GUARD_CF_FUNCTION_TABLE_SIZE_SHIFT).
“GuardFlags” is the GuardFlags field of the load configuration directory. This allows for extra metadata to be attached to CFG call targets in the future.
The only currently defined metadata is an optional 1-byte extra flags field (“GFIDS flags”) that is attached to each GFIDS entry if any call targets have metadata.
There are two GFIDS flags defined:
    
IMAGE_GUARD_FLAG_FID_SUPPRESSED/0x1  Call target is explicitly suppressed (do not treat it as valid for purposes of CFG)
IMAGE_GUARD_FLAG_EXPORT_SUPPRESSED/0x2  Call target is export suppressed. See Export supression for more details

Ref: https://docs.microsoft.com/en-us/windows/win32/secbp/pe-metadata#export-supression
;;

[CfgFunctionTable.pFunctionDis 0
 CfgFunctionTable.TypeDis 4]

[Size_Of_CfgFunctionTable 5]

Proc Kill_LDCfg_GuardCFFuntionTable:
    Arguments @pImageBase, @pPE_ImgLoadCfgDirectory, @pSectionMap, @pSectionMapEnd, @Pos, @PosCnt, @GuardFlags
    Local @iCount, @Flags, @ExtraBytes, @TotalStructSize
    Uses ebx, esi, ecx, edx, edi, eax

    mov ebx D@Pos
    mov eax D@pPE_ImgLoadCfgDirectory
    mov esi D$eax+ebx
    mov ebx D@PosCnt
    mov ecx D$eax+ebx | mov D@iCount ecx
    mov ebx D@GuardFlags
    mov ecx D$eax+ebx | mov D@Flags ecx
    On esi = 0, ExitP
    sub esi D@pImageBase
    mov edx esi | add edx D$UserPeStart
    add esi D@pSectionMap ; flag the SecurityCookie pointed
    ...If_And esi >= D@pSectionMap, esi < D@pSectionMapEnd
        mov eax D@Flags | and eax IMAGE_GUARD_CF_FUNCTION_TABLE_SIZE_MASK | shr eax IMAGE_GUARD_CF_FUNCTION_TABLE_SIZE_SHIFT | mov D@ExtraBytes eax
        add eax 4 | mov D@TotalStructSize eax ; 4 because the minimum length of the structure is 4 Size_Of_CfgFunctionTable
        .While D@iCount <> 0

            mov D$esi+CfgFunctionTable.pFunctionDis KILLFLAG+(KILLFLAG shl 8)+(KILLFLAG shl 16)+(KILLFLAG shl 24)
            mov ecx D@ExtraBytes
            mov eax esi
            While ecx <> 0
                mov B$eax+CfgFunctionTable.TypeDis KILLFLAG
                inc eax
                dec ecx
            End_While
            add esi D@TotalStructSize

            mov ebx D$edx+CfgFunctionTable.pFunctionDis
            ..If ebx <> 0
                mov edi ebx
                add ebx D@pSectionMap
                .If_And ebx >= D@pSectionMap, ebx < D@pSectionMapEnd
                    If B$ebx = 0
                        add edi D$RoutingMap
                        mov B$ebx CODEFLAG
                        mov B$edi INSTRUCTION+EVOCATED+LABEL+ACCESSED+PUSH_EBP
                    End_If
                .End_If
            ..End_If
            add edx D@TotalStructSize
            dec D@iCount
        .End_While
    ...End_If

EndP
____________________________________________________________________________________________

Proc Kill_LDCfg_GuardIATTable:
    Arguments @pImageBase, @pPE_ImgLoadCfgDirectory, @pSectionMap, @pSectionMapEnd, @Pos, @PosCnt
    Local @iCount
    Uses ebx, esi, ecx, edx, edi, eax

    mov ebx D@Pos
    mov eax D@pPE_ImgLoadCfgDirectory
    mov esi D$eax+ebx
    mov ebx D@PosCnt
    mov ecx D$eax+ebx | mov D@iCount ecx
    On esi = 0, ExitP
    sub esi D@pImageBase
    mov edx esi | add edx D$UserPeStart
    add esi D@pSectionMap ; flag the SecurityCookie pointed
    ...If_And esi >= D@pSectionMap, esi < D@pSectionMapEnd

        While D@iCount <> 0

            mov D$esi KILLFLAG+(KILLFLAG shl 8)+(KILLFLAG shl 16)+(KILLFLAG shl 24)
            add esi 4 ; point to the next array


;;
            ; The IAT will be killed later with functions as: KillBound_Import_Directory, CheckImport, CheckDelayImport.
            ; For now, all is needed is kill the Data that points to it inside the GuardAddressTakenIatEntryTable
            mov ebx D$edx
            ..If ebx <> 0
                mov edi ebx
                add ebx D@pSectionMap;$SectionsMap
                .If_And ebx >= D@pSectionMap, ebx < D@pSectionMapEnd
                    add edi D$RoutingMap
                    mov B$ebx IMPORTFLAG
                    ;mov B$edi INSTRUCTION+EVOCATED+LABEL+ACCESSED+PUSH_EBP
                .End_If
            ..End_If
            add edx 4
;;
            dec D@iCount
        End_While
    ...End_If

EndP
____________________________________________________________________________________________

;;
    The volatile metadata contains a start structure like this:
[Cfg_VolatileMetadata:
 Cfg_VolatileMetadata.Size: D$ 0 ; Size of the structure 24 Bytes in general
 Cfg_VolatileMetadata.Type: D$ 0 ; Type of structure ? . In general, this value is = 1
 Cfg_VolatileMetadata.RVACode: D$ 0 ; RVA of a array of chunk of code instructions. Each offset is a RVA to a pointer to code
 Cfg_VolatileMetadata.RVACodeSize: D$ 0 ; Size of RVA Array of the chunk of code instructions
 Cfg_VolatileMetadata.RVAData: D$ 0 ; RVA of a array of chunk of Data (Virtual or single Data). Each offset is a RVA to a pointer to Data or VirtualData
 Cfg_VolatileMetadata.RVADataSize: D$ 0 ; Size of RVA Array of the chunk of Data/Virtualdata

;;

[Cfg_VolatileMetadata.SizeDis 0
 Cfg_VolatileMetadata.TypeDis 4
 Cfg_VolatileMetadata.RVACodeDis 8
 Cfg_VolatileMetadata.RVACodeSizeDis 12
 Cfg_VolatileMetadata.RVADataDis 16
 Cfg_VolatileMetadata.RVADataSizeDis 20]

[Size_Of_Cfg_VolatileMetadata 24]

Proc Kill_LDCfg_VolatileMetadata:
    Arguments @pImageBase, @pPE_ImgLoadCfgDirectory, @pSectionMap, @pSectionMapEnd, @Pos
    Local @CodeArrayStart, @CodeCount, @DataArrayStart, @DataCount
    Uses ebx, esi, ecx, edx, edi, eax

    mov ebx D@Pos
    mov eax D@pPE_ImgLoadCfgDirectory
    mov esi D$eax+ebx
    ;mov ebx D@PosCnt
    ;mov ecx D$eax+ebx | mov D@iCount ecx
    On esi = 0, ExitP
    sub esi D@pImageBase
    mov edx esi | add edx D$UserPeStart
    add esi D@pSectionMap ; flag the SecurityCookie pointed
    ...If_And esi >= D@pSectionMap, esi < D@pSectionMapEnd
        mov eax D$edx+Cfg_VolatileMetadata.SizeDis
        ..If eax = Size_Of_Cfg_VolatileMetadata
            call 'RosMem.FastMemFill' esi, Size_Of_Cfg_VolatileMetadata, (KILLFLAG+(KILLFLAG shl 8)+(KILLFLAG shl 16)+(KILLFLAG shl 24))
            mov eax D$edx+Cfg_VolatileMetadata.RVACodeDis | add eax D$UserPeStart | mov D@CodeArrayStart eax
            mov eax D$edx+Cfg_VolatileMetadata.RVACodeSizeDis | shr eax 2 | mov D@CodeCount eax
            mov eax D$edx+Cfg_VolatileMetadata.RVADataDis | add eax D$UserPeStart | mov D@DataArrayStart eax
            mov eax D$edx+Cfg_VolatileMetadata.RVADataSizeDis | shr eax 2 | mov D@DataCount eax

            ; Flag Code Array
            mov edx D@CodeArrayStart
            While D@CodeCount <> 0
                mov ebx D$edx | mov edi ebx | add ebx D@pSectionMap
                .If_And ebx >= D@pSectionMap, ebx < D@pSectionMapEnd
                    ;add edi D$RoutingMap
                    If B$ebx = 0
                        add edi D$RoutingMap
                        mov B$ebx CODEFLAG
                        mov B$edi INSTRUCTION;+EVOCATED+LABEL+ACCESSED+PUSH_EBP
                    End_If
                .End_If
                add edx 4
                dec D@CodeCount
            End_While

            ; Flag Data Array
            mov edx D@DataArrayStart
            While D@DataCount <> 0
                mov ebx D$edx | mov edi ebx | add ebx D@pSectionMap
                .If_And ebx >= D@pSectionMap, ebx < D@pSectionMapEnd
                    ;add edi D$RoutingMap
                    If B$ebx = 0
                        mov B$ebx DATAFLAG
                    End_If
                    ;mov B$edi INSTRUCTION;+EVOCATED+LABEL+ACCESSED+PUSH_EBP
                .End_If
                add edx 4
                dec D@DataCount
            End_While

        ..End_If
    ...End_If

EndP
____________________________________________________________________________________________



























































