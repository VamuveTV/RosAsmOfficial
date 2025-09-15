TITLE MRU
____________________________________________________________________________________________
____________________________________________________________________________________________

;                            Most Recently Used Files job.
____________________________________________________________________________________________
____________________________________________________________________________________________

;;
    SetMRUmenu  DeleteMRUmenu
    RecordMRU
;;

[IDM_MRU1 3001]
[IDM_MRU2 3002]
[IDM_MRU3 3003]
[IDM_MRU4 3004]

; Adds the menu Items in [File] Popup, between [OutPut] and [Exit]:

[AddedMRUitems: ?]

Proc SetMRUmenu:
    Arguments @hMainMenu
    Local @hSubMenu
    Uses ecx, edx

    call DeleteMRUmenu D@hMainMenu, AddedMRUitems
    mov D@hSubMenu eax

    If D$CfgData.MRU1 <> 0
        call 'USER32.InsertMenuA' D@hSubMenu, M00_Exit, &MF_BYCOMMAND, IDM_MRU1, CfgData.MRU1
        inc D$AddedMRUitems
    End_If
    If D$CfgData.MRU2 <> 0
        call 'USER32.InsertMenuA' D@hSubMenu, M00_Exit, &MF_BYCOMMAND, IDM_MRU2, CfgData.MRU2
        inc D$AddedMRUitems
    End_If
    If D$CfgData.MRU3 <> 0
        call 'USER32.InsertMenuA' D@hSubMenu, M00_Exit, &MF_BYCOMMAND, IDM_MRU3, CfgData.MRU3
        inc D$AddedMRUitems
    End_If
    If D$CfgData.MRU4 <> 0
        call 'USER32.InsertMenuA' D@hSubMenu, M00_Exit, &MF_BYCOMMAND, IDM_MRU4, CfgData.MRU4
        inc D$AddedMRUitems
    End_If

    ; Separator:
    If D$CfgData.MRU1 <> 0
        call 'USER32.InsertMenuA' D@hSubMenu, M00_Exit, &MF_BYCOMMAND__&MF_SEPARATOR, 0 0
        inc D$AddedMRUitems
    End_If

EndP

;;

    The magic number 16 in your DeleteMenu call is the position index of the first MRU menu item in your menu structure.
    Here's the full explanation:
    
    Understanding the Menu Structure

    From our menu description, the File menu has this structure:
File
+- Open                (pos 0)
+- Separator           (pos 1)
+- New                 (pos 2)
+- New Model           (pos 3)
+- Separator           (pos 4)
+- Paste at Pos        (pos 5)
+- Separator           (pos 6)
+- Change compile name (pos 7)
+- Separator           (pos 8)
+- Open source only    (pos 9)
+- Replace Source Only (pos 10)
+- Save Source Only    (pos 11)
+- Separator           (pos 12)
+- Print               (pos 13)
+- Separator           (pos 14)
+- Output              (pos 15)
+- Separator           (pos 16)
+- MRU1                (pos 17) ? First MRU item
+- MRU2                (pos 18)
+- MRU3                (pos 19)
+- MRU4                (pos 20)
+- Separator           (pos 21)
+- Exit                (pos 22)

Why Position 16 ?

    The code deletes menu items starting from position 16 because:

        This is the separator before your MRU items
        All MRU items are inserted after this position

    The DeleteMRUmenu function:

        Deletes items sequentially starting at position 16
        Uses AddedMRUitems counter to track how many to remove
        Works because menu positions automatically adjust after deletions
;;

[MRU_MNU_ID_POSITION 16]

Proc DeleteMRUmenu:
    Arguments @hMainMenu, @pAddedMRUItens
    Local @hSubMenu
    Uses ecx, edx, edi

    mov edi D@pAddedMRUItens
    call 'USER32.GetSubMenu' D@hMainMenu, 0
    mov D@hSubMenu eax
    While D$edi <> 0
        call 'USER32.DeleteMenu' D@hSubMenu, MRU_MNU_ID_POSITION, &MF_BYPOSITION
        dec D$edi
    End_While

    mov eax D@hSubMenu

EndP


; Push down (out) one MRU record to make leading room for a new File:

PushOneMRUrecordDown:
    mov esi CfgData.MRU3, edi CfgData.MRU4, ecx,(260*3)
    add esi 259 | add edi 259
    std | rep movsb | cld
ret

;;
 The recently saved file was already in the MRU list, but not in first Pos. We
 reorganise the List. Before calling, 'RecordMRU' Routine set esi to 'DestinationFile'
 and edi to CfgData.MRU1/2/... We reuse 'DestinationFile', just in case the Name Cases would
 have been changed by user in between. So, at first, we arase the old record (this
 let room in first Pos). I do not use directely 'DestinationFile', but edi, instead,
 in case this function would be extended in the futur.
;;
RePosMRU:
    push esi, edi
      ; First erase the record at edi:
        std
            mov esi edi | add edi 259 | dec esi
            mov ecx esi | sub ecx CfgData.MRU1
            rep movsb
        cld
    pop edi, esi
  ; then write new record at first Pos:
    mov edi CfgData.MRU1, ecx 260 | rep movsb
ret

;;
  Adding a new File in the MRU List if it is not already inside, or update the range
  if already there. The file is the last compiled one ('DestinationFile').
;;
RecordMRU:
    ;mov esi DestinationFile |
    call CheckMRUFile DestinationFile
    mov ecx DestinationFile | While B$ecx <> 0 | inc ecx | End_While
    sub ecx DestinationFile

    mov esi DestinationFile
    push esi, ecx
        mov edi CfgData.MRU1 | repe cmpsb | je L9>
L1: pop ecx, esi

    push esi, ecx
        mov edi CfgData.MRU2 | repe cmpsb | jne L1>
            mov edi CfgData.MRU2 | jmp L8>
L1: pop ecx, esi

    push esi, ecx
        mov edi CfgData.MRU3 | repe cmpsb | jne L1>
            mov edi CfgData.MRU3 | jmp L8>
L1: pop ecx, esi

    push esi, ecx
        mov edi CfgData.MRU4 | repe cmpsb | jne L1>
            mov edi CfgData.MRU4 | jmp L8>
  ; If here, it is a new file name:
L1: pop ecx, esi

    call PushOneMRUrecordDown
    mov esi DestinationFile, edi CfgData.MRU1, ecx &MAX_PATH | rep movsb | call SetMRUmenu D$MenuHandle | ret

  ; If here, the File is already Listed, but not at first Pos:
L8: pop ecx, esi
    call RePosMRU | call SetMRUmenu D$MenuHandle | ret

  ; If here, the File is already Listed at first Pos >>> OK, exit:
L9: pop ecx, esi | ret


; Erase one record if the File do not exist (example, if user deleted the file):

Proc CheckMRUFile:
    Arguments @pCheckMRUpointer
    Local @hFile, @pFileName
    Structure @wfd Size_Of_WIN32_FIND_DATA, @wfd.dwFileAttributesDis 0, @wfd.ftCreationTime.dwLowDateTimeDis 4, @wfd.ftCreationTime.dwHighDateTimeDis 8,
              @wfd.ftLastAccessTime.dwLowDateTimeDis 12, @wfd.ftLastAccessTime.dwHighDateTimeDis 16, @wfd.ftLastWriteTime.dwLowDateTimeDis 20,
              @wfd.ftLastWriteTime.dwHighDateTimeDis 24, @wfd.nFileSizeHighDis 28, @wfd.nFileSizeLowDis 32, @wfd.dwReserved0Dis 36,
              @wfd.dwReserved1Dis 40, @wfd.cFileNameDis 44, @wfd.cAlternateFileNameDis 304, @wfd.dwFileTypeDis 318, @wfd.dwCreatorTypeDis 322,
              @wfd.wFinderFlagsDis 326
    Uses ecx, edx, esi, edi

    call 'RosMem.FastZeroMem' D@Wfd, Size_Of_WIN32_FIND_DATA

    mov esi D@pCheckMRUpointer
    call 'KERNEL32.FindFirstFileA' esi, D@Wfd
    mov D@hFile eax
    lea ecx D@wfd.cFileNameDis | mov D@pFileName ecx
    .If eax = &INVALID_HANDLE_VALUE
        ; File doesn't exist - mark this entry as empty
        call 'RosMem.FastZeroMem' D@pCheckMRUpointer, Size_Of_WIN32_FIND_DATA
        call OrganizePointerArray CfgData.ArrayMRU, MAX_CFG_MRU
    .Else
        ; All this is only to retrieve
        ; the Name case (upper/lower), in case the user modified it since last session.
        mov edi D@pCheckMRUpointer
        call 'FastCRT.StrLen' edi
        add edi eax

        call 'FastCRT.StrLen' D@pFileName
        sub edi eax

        C_call 'FastCRT.FormatStr' edi, {B$ "%s", 0}, D@pFileName
        mov B$edi+eax 0

        call 'KERNEL32.FindClose' D@hFile

    .End_If

EndP


Proc CheckAllMRUFile:
    Arguments @pMRUArray, @iCount
    Uses ecx, esi

    ;mov D@iCount MAX_CFG_MRU

    mov esi D@pMRUArray;CfgData.ArrayMRU
    xor ecx ecx
    Do
        call CheckMRUFile D$esi+ecx*4
        inc ecx
        dec D@iCount
    Loop_Until D@iCount = 0

EndP


[MRUfileHasBeenDeleted: 'This File has been deleted or renamed Since last MRU update', 0]

[SelectedMRUFileName: B$ ? #260]

; Called from Main Message Loop with Menu ID in eax.

Proc LoadRMUfile:
    Arguments @MnuID
    Local @CurSel
    Structure @SelectedMRUFileName &MAXPATH, @pSelMRUDis 0
    Uses esi

    mov edi D@SelectedMRUFileName
    call 'RosMem.FastZeroMem' edi, &MAXPATH

    mov ecx CfgData.ArrayMRU
    mov eax D@MnuID | sub eax IDM_MRU1 ; convert the menu onto to an index
    mov D@CurSel eax
    mov esi D$ecx+eax*4

    C_call 'FastCRT.FormatStr' edi, {'%s' 0}, esi

    call CheckAllMRUFile CfgData.ArrayMRU, MAX_CFG_MRU
    call SetMRUmenu D$MenuHandle
    call ReInitUndo

    mov eax D@CurSel
    mov esi D$ecx+eax*4

    call 'FastCRT.StrLen' D@SelectedMRUFileName
    mov ecx eax
    call 'FastCRT.StrLen' esi
    .If ecx <> eax
        mov eax MRUfileHasBeenDeleted | call MessageBox | mov eax &FALSE | ExitP
    .Else
        call 'FastCRT.memcmp_SSE2' esi, D@SelectedMRUFileName, eax
        If eax = &FALSE
            mov eax MRUfileHasBeenDeleted | call MessageBox | mov eax &FALSE | ExitP
        End_If
    .End_If

    call 'RosMem.FastZeroMem' SaveFilter, &MAXPATH
    C_call 'FastCRT.FormatStr' SaveFilter, {'%s' 0}, esi
    call SetMainDirectoryPath SaveFilter
    If eax = &TRUE
        call DirectLoad
        call UpdateTitlesFromIncludeFiles
        call AskForRedraw
        mov eax &TRUE
    End_If

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

; Loading the last MRU File on Startup, if 'LoadMRU' Flag is set On.
; RWE1 start of drag and drop modification
LoadLastMRUFile:

    call ProcessCL
  ; eax returned pointing to command line filename in CLbuffer:
  ;showme eax
    ..If eax = 0
        .If D$CfgData.MRU1 <> 0 ; Do this if no command line parameters i.e. no drag and drop file
            ;StoreNameOnly MRU1 ; Do this if 'autoreload last file on start up' selected
            call StoreChoosenName CfgData.MRU1, MainName

            mov esi CfgData.MRU1, edi SaveFilter
            While B$esi <> 0 | movsb | End_While ; string MRU1 saved to Savefilter

            ;call LastMRULoading
            call LoadMainFile

            If D$SrcEditor.SourceLen > 0 ; If the file includes assembly language source
                call SetPartialEditionFromPos
                call EnableMenuItens D$MenuHandle
                call LoadBookMarks
            End_If

        .End_If
    ..Else
        ;StoreNameOnly CLBuffer ; Do this if e.g. a file has been drag / dropped onto RosASM icon
        call StoreChoosenName CLBuffer, MainName


        mov esi CLBuffer, edi SaveFilter
        While B$esi <> 0 | movsb | End_While ; string MRU1 saved to Savefilter

        ;call LastMRULoading
        call LoadMainFile

        If D$SrcEditor.SourceLen > 0 ; If the file includes assembly language source
            call SetPartialEditionFromPos
            call EnableMenuItens D$MenuHandle
            call LoadBookMarks
        End_If
    ..End_If
ret

______________________________________________________________________________________________________________________________________________

[CLBuffer: B$ 0 #&MAXPATH] ; Stores any filename drag and dropped to RosASM icon on desktop

Proc ProcessCL:

    call 'Kernel32.GetCommandLineA'
    mov edx eax, edi eax, ecx 0FF, al 0 | repne scasb
    mov esi edi, edi CLBuffer

    .While esi > edx
        dec esi
        .If B$esi = '"'
            dec esi
            While B$esi <> '"' | dec esi | End_While
            mov eax edi
            If esi <> edx
                inc esi | While B$esi <> '"' | movsb | End_While
            Else
                mov eax 0
            End_If
            mov B$edi 0 | ExitP

        .Else_If B$esi = '.'
            While B$esi <> ':' | dec esi | End_While
            dec esi | mov eax edi
            While B$esi <> 0 | movsb | End_While
            mov B$edi 0 | ExitP

        .End_If
    .End_While

    mov eax 0

EndP
____________________________________________________________________________________________










































