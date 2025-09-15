TITLE MainMenuProcedures



___________________________________________________________________________________________________________________

;;

    The funtions below are the ones related to the menu itens on the RosAsm menu.


    EnableVisualTutsMenu    VisualTuts
    EnableWizardsMenu
    EnableClipMenu


    CreateFileNameSortedList    DestroyFileNameSortedList
    CountFilesInPath    FillFilenameListBuffer

see NewWizardForm
AddWizardCode
LoadClipFile
;;

___________________________________________________________________________________________________________________

; Visual Tutorial Menu operation
[Max_SubMenu_Itens 100] ;  Maximum amount of subtitens on each new submenu (visualtuts, clips and wizards)

; VisualTutPath used in VisualTuts function

[VisualTutPath: D$ 0 #&MAXPATH]

[M01_Visual_Tutorial 5000]
[M01_Visual_Tutorial_Max (M01_Visual_Tutorial+Max_SubMenu_Itens)]


Proc EnableVisualTutsMenu:
    Arguments @hMenu, @LinkedMenuItem, @NewSubMenuItemId, @lpNewItem
    Local @FileNameBuff, @hNewMenu, @ItensCount, @uIDNewItem, @PreviousIVT
    Uses ecx, edx, esi, ebx

    ; Enable the 'Visual Tuts' Item and create the Pop-Up if some Visual Tuts are there:
    call AppendToRosAsmPath CfgData.EquatesName, VisualTutPath, {'IVT*.exe' 0}

    lea eax D@FileNameBuff | mov D$eax 0
    call CreateFileNameSortedList VisualTutPath, eax, &TRUE
    If eax = 0
        call 'USER32.EnableMenuItem' D@hMenu, D@LinkedMenuItem, &MF_GRAYED
        ExitP
    End_If

    ; The maximum amount of itens to be displayed is 100
    mov ebx eax
    If ebx > Max_SubMenu_Itens
        mov eax Max_SubMenu_Itens
    End_If

    mov D@ItensCount eax
    mov D@PreviousIVT '0'
    move D@uIDNewItem D@NewSubMenuItemId

    call 'USER32.CreatePopupMenu' | mov D@hNewMenu eax

    mov esi D@FileNameBuff
    .Do
        ; display it without the ".exe" extension
        mov ebx esi | while B$ebx <> '.' | inc ebx | End_While | mov B$ebx 0

        add esi 6
        movzx eax B$esi-3
        If eax <> D@PreviousIVT
            mov D@PreviousIVT eax
            call 'USER32.AppendMenuA' D@hNewMenu, &MF_SEPARATOR, 0, 0
        End_If
        call 'USER32.AppendMenuA' D@hNewMenu, &MF_ENABLED__&MF_STRING, D@uIDNewItem, esi
        mov B$ebx '.' ; restore the zero terminated string

        While B$esi <> 0 | inc esi | End_While | inc esi
        On B$esi <> 0, inc D@uIDNewItem

    .Loop_Until_Zero D@ItensCount

    call 'USER32.InsertMenuA' D@hMenu, D@LinkedMenuItem, &MF_BYCOMMAND__&MF_POPUP__&MF_STRING, D@hNewMenu, D@lpNewItem
    call 'USER32.DeleteMenu' D@hMenu, D@LinkedMenuItem, &MF_BYCOMMAND

    call DestroyFileNameSortedList D@FileNameBuff

EndP


____________________________________________________________________________________________

Proc VisualTuts:
    Arguments @uIDItem
    Structure @wfd Size_Of_WIN32_FIND_DATA, @wfd.dwFileAttributesDis 0, @wfd.ftCreationTime.dwLowDateTimeDis 4, @wfd.ftCreationTime.dwHighDateTimeDis 8,
              @wfd.ftLastAccessTime.dwLowDateTimeDis 12, @wfd.ftLastAccessTime.dwHighDateTimeDis 16, @wfd.ftLastWriteTime.dwLowDateTimeDis 20,
              @wfd.ftLastWriteTime.dwHighDateTimeDis 24, @wfd.nFileSizeHighDis 28, @wfd.nFileSizeLowDis 32, @wfd.dwReserved0Dis 36,
              @wfd.dwReserved1Dis 40, @wfd.cFileNameDis 44, @wfd.cAlternateFileNameDis 304, @wfd.dwFileTypeDis 318, @wfd.dwCreatorTypeDis 322,
              @wfd.wFinderFlagsDis 326
    Uses eax, esi, edi, ecx, edx, ebx

    call KillDebugger D$DebugDialogHandle
    On eax = &IDNO, ExitP

    .If_And B$SourceReady = &TRUE, B$ReadyToRun = &FALSE, D$CfgData.SecurityWanted = &TRUE
        call 'USER32.MessageBoxA' D$hwnd, {B$ 'Close the Actual File ?', 0}, {B$ 'Visual Tutorial', 0}, &MB_YESNO
        On eax = &IDNO, ExitP
    .End_If

    call 'RosMem.FastZeroMem' D@Wfd, Size_Of_WIN32_FIND_DATA

    ; Enable the 'Visual Tuts' Item and create the Pop-Up if some Visual Tuts are there:
    mov edi VisualTutPath | call AppendToRosAsmPath CfgData.EquatesName, edi, {'IVT???' 0} | add edi eax

    call 'USER32.GetMenuStringA' D$MenuHandle, D@uIDItem, edi, &MAXPATH, &MF_BYCOMMAND
    On eax = 0, ExitP

    add edi eax
    mov D$edi '.exe' ; add the extension to it find the proper file (It was removed on EnableVisualTutsMenu)
    mov B$edi+4 0

    call 'KERNEL32.FindFirstFileA' VisualTutPath, D@Wfd
    .If eax <> &INVALID_HANDLE_VALUE
        call 'KERNEL32.FindClose' eax

        mov edi SaveFilter | call GetRosAsmFilesPath CfgData.EquatesName, edi | add edi eax
        lea esi D@wfd.cFileNameDis | C_call 'FastCRT.FormatStr' edi, {'%s' 0}, esi | mov B$edi+eax 0
        call DirectLoad
        call ReInitUndo
        call SetPartialEditionFromPos
        call EnableMenuItens D$MenuHandle
        call LoadBookMarks

    .End_If

EndP

____________________________________________________________________________________________
____________________________________________________________________________________________

; Wizard Form Menu operation

; WizardPath is used in NewWizardForm WizardTag WizardFormTag

[WizardPath: D$ 0 #&MAXPATH]

[M01_Wizards_Tutorial 6000]
[M01_Wizards_Tutorial_Max (M01_Wizards_Tutorial+Max_SubMenu_Itens)]

Proc EnableWizardsMenu:
    Arguments @hMenu, @LinkedMenuItem, @NewSubMenuItemId, @lpNewItem
    Local @FileNameBuff, @hNewMenu, @ItensCount, @uIDNewItem, @PreviousWZRD
    Uses ecx, edx, esi, ebx

    ; Enable the 'Wizards' Item and create the Pop-Up if some Wizards are there:
    call AppendToRosAsmPath CfgData.EquatesName, WizardPath, {'WZRD*.exe' 0}

    lea eax D@FileNameBuff | mov D$eax 0
    call CreateFileNameSortedList WizardPath, eax, &TRUE
    If eax = 0
        call 'USER32.EnableMenuItem' D@hMenu, D@LinkedMenuItem, &MF_GRAYED
        ExitP
    End_If

    ; The maximum amount of itens to be displayed is 100
    mov ebx eax
    If ebx > Max_SubMenu_Itens
        mov eax Max_SubMenu_Itens
    End_If

    mov D@ItensCount eax
    mov D@PreviousWZRD '0'
    move D@uIDNewItem D@NewSubMenuItemId

    call 'USER32.CreatePopupMenu' | mov D@hNewMenu eax

    mov esi D@FileNameBuff
    .Do
        ; display it without the ".exe" extension
        mov ebx esi | while B$ebx <> '.' | inc ebx | End_While | mov B$ebx 0

        add esi 7
        movzx eax B$esi-3
        If eax <> D@PreviousWZRD
            mov D@PreviousWZRD eax
            call 'USER32.AppendMenuA' D@hNewMenu, &MF_SEPARATOR, 0, 0
        End_If

        call 'USER32.AppendMenuA' D@hNewMenu, &MF_ENABLED__&MF_STRING, D@uIDNewItem, esi
        mov B$ebx '.' ; restore the zero terminated string

        While B$esi <> 0 | inc esi | End_While | inc esi
        On B$esi <> 0, inc D@uIDNewItem

    .Loop_Until_Zero D@ItensCount

    call 'USER32.InsertMenuA' D@hMenu, D@LinkedMenuItem, &MF_BYCOMMAND__&MF_POPUP__&MF_STRING, D@hNewMenu, D@lpNewItem
    call 'USER32.DeleteMenu' D@hMenu, D@LinkedMenuItem, &MF_BYCOMMAND

    call DestroyFileNameSortedList D@FileNameBuff

EndP
____________________________________________________________________________________________

Proc NewWizardForm:
    Arguments @uIDItem
    Local @TmpPos, @TxtSize, @CurPos, @iCount, @hWizard
    Structure @wfd Size_Of_WIN32_FIND_DATA, @wfd.dwFileAttributesDis 0, @wfd.ftCreationTime.dwLowDateTimeDis 4, @wfd.ftCreationTime.dwHighDateTimeDis 8,
              @wfd.ftLastAccessTime.dwLowDateTimeDis 12, @wfd.ftLastAccessTime.dwHighDateTimeDis 16, @wfd.ftLastWriteTime.dwLowDateTimeDis 20,
              @wfd.ftLastWriteTime.dwHighDateTimeDis 24, @wfd.nFileSizeHighDis 28, @wfd.nFileSizeLowDis 32, @wfd.dwReserved0Dis 36,
              @wfd.dwReserved1Dis 40, @wfd.cFileNameDis 44, @wfd.cAlternateFileNameDis 304, @wfd.dwFileTypeDis 318, @wfd.dwCreatorTypeDis 322,
              @wfd.wFinderFlagsDis 326
    Uses ecx, edx, esi, edi

    If D$DebugDialogHandle <> 0
        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
    End_If

    call 'RosMem.FastZeroMem' D@Wfd, Size_Of_WIN32_FIND_DATA

    call 'User32.MessageBoxA' &NULL, {'Set the caret where you want the code to be pasted, and click OK.',0},
                              {'Wait a minute...',0}, &MB_ICONEXCLAMATION+&MB_SYSTEMMODAL

    ; Enable the 'Wizards' Item and create the Pop-Up if some wmf files are there:
    mov edi WizardPath | call AppendToRosAsmPath CfgData.EquatesName, edi, {B$ 'WZRD*' 0} | add edi eax

    call 'USER32.GetMenuStringA' D$MenuHandle, D@uIDItem, edi, &MAXPATH, &MF_BYCOMMAND
    On eax = 0, ExitP


    add edi eax | mov D$edi '.exe' | mov B$edi+4 0 ; add the extension to it find the proper file

    call 'KERNEL32.FindFirstFileA' WizardPath, D@Wfd
    On eax = &INVALID_HANDLE_VALUE, ExitP

    ; now we create the full wizard filename with path
    mov edi WizardPath | call GetRosAsmFilesPath CfgData.EquatesName, edi | add edi eax
    lea esi D@wfd.cFileNameDis | C_call 'FastCRT.FormatStr' edi, {B$ '%s' 0}, esi | mov B$edi+eax 0
    mov D@TxtSize eax

    ; See if the app is Wizzard Creator (Old or new versions)
    call 'FastCRT.SIMD_BinaryScan' edi, eax, {B$ "Form", 0}, 4
    .If_Or eax = 0, eax = 0-1
        call 'FastCRT.SIMD_BinaryScan' edi, D@TxtSize, {B$ "FormCreator", 0}, 11
        If_Or eax = 0, eax = 0-1
            ExitP
        End_If
    .End_If

    call 'Kernel32.GetCurrentDirectoryA' &MAX_PATH, NewFormPath
    mov esi NewFormPath | add esi eax
    C_call 'FastCRT.FormatStr' esi, {'%s' 0}, {'\WizardFiles' 0} | add esi eax | mov B$esi 0
    call 'Kernel32.CreateDirectoryA' NewFormPath, &NULL
    C_call 'FastCRT.FormatStr' esi, {'%s' 0}, {'\WZRDForm*.wwf' 0} | add esi eax | mov B$esi 0
    sub esi 5 ; step back '*.wwf'
    mov D@CurPos esi

    ; looks for existing wizard files in the '\WizardFiles\' sub-directory of the program's directory
    call 'RosMem.FastZeroMem' D@Wfd, Size_Of_WIN32_FIND_DATA
    call 'Kernel32.FindFirstFileA' NewFormPath, D@Wfd
    mov D@hWizard eax

    mov D@iCount 0
    If eax <> &INVALID_HANDLE_VALUE
        Do
            call 'Kernel32.FindNextFileA' D@hWizard, D@Wfd
            inc D@iCount
        Loop_Until eax = 0
        call 'Kernel32.FindClose' D@hWizard
    End_If

    ; => command line writing:
    mov esi D@CurPos
    C_call 'FastCRT.FormatStr' esi, {'%d.wwf' 0}, D@iCount | mov B$esi+eax 0
    mov edi WizardCommandLine
    ; Wizard FileName and Path
    ; -f = File location
    ; -c = create the Wizard File
    ; -R = RosAsm ID
    C_call 'FastCRT.FormatStr' edi, {'"%s"-f "%s" -c -R' 0}, WizardPath, NewFormPath | mov B$edi+eax 0

    call LoadWizardAndPasteCode &FALSE
    call ReInitUndoOnly

EndP

____________________________________________________________________________________________

Proc LoadWizardAndPasteCode:
    Argument @TagBegin

    call 'Kernel32.CreateEventA' &NULL &FALSE &FALSE {'ProducedCode_BeginWrite',0}
    mov D$ProducedCode_BeginWrite eax

    call 'Kernel32.CreateProcessA' WizardPath WizardCommandLine 0 0  0  0 0 0  STARTUPINFO  ProcessInfos
    If eax = 0
        call 'User32.MessageBoxA' &NULL {"The Wizard cannot be loaded.",0}, ErrorMessageTitle   &MB_ICONEXCLAMATION+&MB_SYSTEMMODAL
        jmp L9>>
    End_If
    call 'Kernel32.WaitForSingleObject' D$ProducedCode_BeginWrite &INFINITE  ; wait while the user uses the wizard

    ; open the shared memory where the code has been written.
    ; the first DWord of this data is the code length.
    call 'Kernel32.OpenFileMappingA' &FILE_MAP_ALL_ACCESS, 0, {'RosAsmWizardProducedCode',0}
    mov D$ProducedCodeHandle eax
    call 'Kernel32.MapViewOfFile' D$ProducedCodeHandle, &FILE_MAP_ALL_ACCESS, 0, 0, 0 | mov edx eax
    mov D$ProducedCode edx | add D$ProducedCode 4

    If D$edx <> 0
        On D@TagBegin <> &FALSE, call DeleteLastWizardCode D@TagBegin
        call AddWizardCode D$ProducedCode D$edx
    Else
        On D@TagBegin = &FALSE, call 'Kernel32.DeleteFileA' NewFormPath
    End_If

    call 'Kernel32.OpenEventA' &EVENT_MODIFY_STATE &FALSE {'ProducedCode_Written',0}
    mov D$ProducedCode_Written eax
    call 'Kernel32.SetEvent' D$ProducedCode_Written

L9: call 'Kernel32.CloseHandle' D$ProducedCode_BeginWrite

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

;;
    CreateFileNameSortedList
        This function creates a sorted list of filenames found on the chosen directory.
        A buffer is created to store the list.

    Arguments:
        
        lpFileName: (Input) The directory or path, and the file name, which can include wildcard characters,
                    for example, an asterisk (*) or a question mark (?).
                    
                    This parameter should not be NULL, an invalid string (for example, an empty string or a string
                    that is missing the terminating null character), or end in a trailing backslash (\).
                    
                    If the string ends with a wildcard, period (.), or directory name, the user must have access
                    permissions to the root and all subdirectories on the path.
                    
                    In the ANSI version of this function, the name is limited to MAX_PATH characters.
                    To extend this limit to 32,767 wide characters, call the Unicode version of the function
                    and prepend "\\?\" to the path.
                    
                    The functionlity of thos parameter is teh same one as usedin FindFirstFile Windows Api.


        lpOutListBuffer: (Output) Pointer to a Buffer used to store the filename lists buffer.


        SortFlag: (Input) A flag determning if the list will be sorted or not.
                  If the value is set to &TRUE, the list will be sorted.
                  If the flag is set to &FALSE, the list is unsorted.

    Remarks:
            After using the funtion you must delete the buffer with DestroyFileNameSortedList function.

    Return Value:

        If the function suceeds, it returns the total amount of files found on the dierctory and also
        stores the list of filenames found on the working directory on the specified buffer.

        If the function fails or fails to locate files from the search string in the lpFileName parameter,
        the return value is &NULL.
        To get extended error information, call the GetLastError function. If the function fails because no matching
        files can be found, the GetLastError function returns ERROR_FILE_NOT_FOUND.

;;

Proc CreateFileNameSortedList:
    Arguments @lpFileName, @lpOutListBuffer, @SortFlag
    Local @MaxFilenameLen, @ItensCount, @IVTFileNameBuff1
    Uses edx, ebx

    ; retrieve the total amount of found files, and length of the longest filename in the target file searchings.
    lea eax D@MaxFilenameLen
    call CountFilesInPath D@lpFileName, eax
    On eax = 0, ExitP

    mov D@ItensCount eax

    ; now we compute the enough memory to our Sorting Buffers

    ; 1st we get the input buffer
    xor edx edx
    mov ebx D@MaxFilenameLen | mul ebx | Align_On 4 eax
    lea ebx D@IVTFileNameBuff1 | mov D$ebx 0
    call 'RosMem.VMemAlloc' ebx, eax

    call FillFilenameListBuffer D@lpFileName, eax

    .If D@SortFlag <> &FALSE
        ; now we compute the enough memory to our Sorting Buffers
        ; 2nd we get the output buffer
        mov eax D@ItensCount
        xor edx edx
        mov ebx D@MaxFilenameLen | mul ebx | Align_On 4 eax
        mov ebx D@lpOutListBuffer | mov D$ebx 0
        call 'RosMem.VMemAlloc' ebx, eax
        call zStringsSort D@IVTFileNameBuff1, eax, D@ItensCount

        ; release the initial allocated buffer
        call 'RosMem.VMemFree' D@IVTFileNameBuff1

    .Else
        mov ebx D@lpOutListBuffer | mov D$ebx eax
    .End_If

    mov eax D@ItensCount

EndP

;[ClipFilesPath: B$ 0 #&MAXPATH]

[M01_Clip_Tutorial 7000]
[M01_Clip_Tutorial_Max (M01_Clip_Tutorial+Max_SubMenu_Itens)]

[NumberOfClipFiles: D$ 0] ; to be deleted later

Proc EnableClipMenu:
    Arguments @hMenu, @LinkedMenuItem, @NewSubMenuItemId, @lpNewItem
    Local @FileNameBuff, @hNewMenu, @ItensCount, @uIDNewItem, @ClipTxtSize
    Structure @ClipFilesPathDis &MAXPATH, @ClipFilesPathDataDis 0
    Uses ecx, edx

    call 'RosMem.FastZeroMem' D@ClipFilesPathDis, &MAXPATH
    ; Enable the 'Wizards' Item and create the Pop-Up if some Wizards are there:
    mov ecx D@ClipFilesPathDis
    call AppendToRosAsmPath CfgData.EquatesName, ecx, {'*Clip.txt' 0}

    lea eax D@FileNameBuff | mov D$eax 0
    ;call CreateFileNameSortedList ClipFilesPath, eax, &TRUE
    call CreateFileNameSortedList ecx, eax, &TRUE
    If eax = 0
        call 'USER32.EnableMenuItem' D@hMenu, D@LinkedMenuItem, &MF_GRAYED
        ExitP
    End_If

    ; The maximum amount of itens to be displayed is 100
    mov ebx eax
    If ebx > Max_SubMenu_Itens
        mov eax Max_SubMenu_Itens
    End_If

    mov D@ItensCount eax
    mov D$NumberOfClipFiles eax ; to be deleted later
    move D@uIDNewItem D@NewSubMenuItemId

    call 'USER32.CreatePopupMenu' | mov D@hNewMenu eax

    mov edi ClipMenuStrings
    mov esi D@FileNameBuff
    .Do

        C_call 'FastCRT.FormatStr' edi, {'%s' 0}, esi
        add edi eax | mov B$edi 0 | inc edi | Align_On 4 edi
        mov D@ClipTxtSize eax
;;
        movzx eax B$esi-3
        If eax <> D@PreviousWZRD
            mov D@PreviousWZRD eax
            call 'USER32.AppendMenuA' D@hNewMenu, &MF_SEPARATOR, 0, 0
        End_If
;;
        call 'USER32.AppendMenuA' D@hNewMenu, &MF_ENABLED__&MF_STRING, D@uIDNewItem, esi

        add esi D@ClipTxtSize | inc esi

        On B$esi <> 0, inc D@uIDNewItem
    .Loop_Until_Zero D@ItensCount

    call 'USER32.InsertMenuA' D@hMenu, D@LinkedMenuItem, &MF_BYCOMMAND__&MF_POPUP__&MF_STRING, D@hNewMenu, D@lpNewItem
    call 'USER32.DeleteMenu' D@hMenu, D@LinkedMenuItem, &MF_BYCOMMAND

    call DestroyFileNameSortedList D@FileNameBuff

EndP

____________________________________________________________________________________________

;[ClipMenuID: 7000    NumberOfClipFiles: 0]


; Room for storing 20 Clip Files Names of 20 Chars each:

[ClipMenuStrings: D$ 0 #100]
; see here to delete
Proc StoreClipMenuStrings:
    Argument @Source
    uses esi, edi

        mov edi ClipMenuStrings
L1:     While B$edi <> 0 | inc edi | End_While
        If edi <> ClipMenuStrings
            inc edi | On B$edi <> 0, jmp L1<
        End_If
        mov esi D@Source
        While B$esi <> 0 | movsb | End_While
EndP


Proc DestroyFileNameSortedList:
    Arguments @pFileMem

    call 'RosMem.VMemFree' D@pFileMem

EndP



Proc CountFilesInPath:
    Arguments @lpFileName, @MaxFilenameLen
    Local @hFind, @hNextFile, @CurStrSize
    Structure @wfd Size_Of_WIN32_FIND_DATA, @wfd.dwFileAttributesDis 0, @wfd.ftCreationTime.dwLowDateTimeDis 4, @wfd.ftCreationTime.dwHighDateTimeDis 8,
              @wfd.ftLastAccessTime.dwLowDateTimeDis 12, @wfd.ftLastAccessTime.dwHighDateTimeDis 16, @wfd.ftLastWriteTime.dwLowDateTimeDis 20,
              @wfd.ftLastWriteTime.dwHighDateTimeDis 24, @wfd.nFileSizeHighDis 28, @wfd.nFileSizeLowDis 32, @wfd.dwReserved0Dis 36,
              @wfd.dwReserved1Dis 40, @wfd.cFileNameDis 44, @wfd.cAlternateFileNameDis 304, @wfd.dwFileTypeDis 318, @wfd.dwCreatorTypeDis 322,
              @wfd.wFinderFlagsDis 326
    Uses ecx, edx, edi

    call 'RosMem.FastZeroMem' D@Wfd, Size_Of_WIN32_FIND_DATA
    call 'KERNEL32.FindFirstFileA' D@lpFileName, D@Wfd
    .If eax = &INVALID_HANDLE_VALUE
        xor eax eax
    .Else
        mov D@hFind eax
        lea eax D@wfd.cFileNameDis
        call 'FastCRT.StrLen' eax
        mov D@CurStrSize eax    ; not counting the null terminated byte
        mov edi 1               ; 1 file was already found previusoly with FindFirstFile
        .Do
            call 'KERNEL32.FindNextFileA' D@hFind, D@Wfd
            mov D@hNextFile eax
            lea eax D@wfd.cFileNameDis
            call 'FastCRT.StrLen' eax
            If eax > D@CurStrSize
                mov D@CurStrSize eax
            End_If
            inc edi
        .Loop_Until D@hNextFile = 0

        call 'KERNEL32.FindClose' D@hFind ; close the handle, since we will no longer use it
        mov ecx D@MaxFilenameLen
        inc D@CurStrSize | mov eax D@CurStrSize ; add the null terminated byte of the longest filename to the count
        mov D$ecx eax   ; save the len of the longest filename found
        dec edi         ; Ok, decrease one to we compute properly the total found data.
                        ; Why ? Because we are incrementing on every loop meaning we found one file.
                        ; When the routine exits (Found no more), we had incrementing it again before exiting.
                        ; So, the total ammount of found files is "Loop xx times" -1
        mov eax edi     ; eax hold the total amount of found files
    .End_If

EndP

Proc FillFilenameListBuffer:
    Arguments @lpFileName, @lpOutput
    Local @hFind, @hNextFile
    Structure @wfd Size_Of_WIN32_FIND_DATA, @wfd.dwFileAttributesDis 0, @wfd.ftCreationTime.dwLowDateTimeDis 4, @wfd.ftCreationTime.dwHighDateTimeDis 8,
              @wfd.ftLastAccessTime.dwLowDateTimeDis 12, @wfd.ftLastAccessTime.dwHighDateTimeDis 16, @wfd.ftLastWriteTime.dwLowDateTimeDis 20,
              @wfd.ftLastWriteTime.dwHighDateTimeDis 24, @wfd.nFileSizeHighDis 28, @wfd.nFileSizeLowDis 32, @wfd.dwReserved0Dis 36,
              @wfd.dwReserved1Dis 40, @wfd.cFileNameDis 44, @wfd.cAlternateFileNameDis 304, @wfd.dwFileTypeDis 318, @wfd.dwCreatorTypeDis 322,
              @wfd.wFinderFlagsDis 326
    Uses ecx, edx, edi

    call 'RosMem.FastZeroMem' D@Wfd, Size_Of_WIN32_FIND_DATA
    call 'KERNEL32.FindFirstFileA' D@lpFileName, D@Wfd
    .If eax = &INVALID_HANDLE_VALUE
        xor eax eax
    .Else
        mov D@hFind eax
        mov edi D@lpOutput

        lea eax D@wfd.cFileNameDis
        C_call 'FastCRT.FormatStr' edi, {'%s' 0}, eax | add edi eax | inc edi
        .Do
            call 'KERNEL32.FindNextFileA' D@hFind, D@Wfd
            mov D@hNextFile eax
            lea eax D@wfd.cFileNameDis
            C_call 'FastCRT.FormatStr' edi, {'%s' 0}, eax | add edi eax | inc edi
        .Loop_Until D@hNextFile = 0

        call 'KERNEL32.FindClose' D@hFind ; close the handle, since we will no longer use it
        mov eax D@lpOutput
    .End_If

EndP

____________________________________________________________________________________________



















































































