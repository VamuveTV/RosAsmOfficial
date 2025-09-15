TITLE Wave
___________________________________________________________________________________________
___________________________________________________________________________________________
;;
                                 Wave Resources jobs.

 
 
;;
___________________________________________________________________________________________
___________________________________________________________________________________________

; WhatDialogListPtr is just a placeholder for the resource list

; See ShowBitMapsIds


; See LoadOpenFile ShowBitMapsIds ReadBitMapsFile

Proc ReadWaveFile:
    Local @RsrcCount, @MemFile, @ListSize
    Uses ecx, edx

    mov D$OtherFilePtr 0
    mov D$OtherFileLen  0
    call 'FastCRT.GetOpenFileEx' D$hwnd, OtherSaveFilter, {B$ "Choose a Wave File", 0}, {B$ 'Wave Files (*.wav)', 0 '*.wav', 0 0}, &NULL, OtherFilePtr, OtherFileLen, 0, &NULL
    On eax = 0, ExitP


    mov eax D$WaveList | mov ecx D$eax+CustomListArray.CountDis | mov D@RsrcCount ecx

    add eax CustomListArray.DataDis
    ;mov D$OtherList eax
    ;move D$WhatDialogListPtr D$BitMapListPtr
    ;move D$OtherListPtr D$BitMapListPtr
    call AskForResID D$WaveList, D$OtherFilePtr, D$OtherFileLen

;;
    ;If eax = 0
    ;    mov D$OtherList 0,  D$OtherListPtr 0 | ExitP
    ;End_If

    ; OtherList must point to the 1st data in wavelist. So the 1st after the initial dword
    mov eax D$WaveList | mov ecx D$eax+CustomListArray.CountDis | mov D@RsrcCount ecx
    .If ecx => 1;MAXWAVE
        call RsrcAddMemoryItens WaveList, 100
        call UpdateRsrcData WaveList, WaveListPtr
        mov eax D$WaveList
    .End_If

    add eax CustomListArray.DataDis
    mov D$OtherList eax
    move D$OtherListPtr D$WaveListPtr
    call AskForResID D$WaveList, D$OtherFilePtr, D$OtherFileLen
;;


EndP

[RSRC_SHOW_INFO 0]
[RSRC_DELETE_VALUE 1]
[RSRC_SAVE_VALUE 2]

Proc ShowWaveIds:

    mov D$WhatRsrcControlsCommand RSRC_SHOW_INFO
    call WaveView D$WaveList

EndP

; DeleteBitMap

Proc DeleteWave:
    Local @PreviousCount
    Uses ecx

    mov eax D$WaveList
    mov ecx D$eax+CustomListArray.CountDis
    mov D@PreviousCount ecx

    mov D$WhatRsrcControlsCommand RSRC_DELETE_VALUE
    call WaveView D$WaveList

    call ResourceReorder D$WaveList, D@PreviousCount, StartRsrcSort

EndP

Proc SaveWaveData:

    mov D$WhatRsrcControlsCommand RSRC_SAVE_VALUE
    call WaveView D$WaveList

EndP


[IDD_WAVE_VIEW 80]
[IDC_BTN_WAVEVIEW_NEXT 3]
[IDC_BTN_WAVEVIEW_PREV 4]
[IDC_WAVEVIEW_SHOWID 5]
[IDC_WAVEVIEW_PLAY 10]
[IDC_WAVEVIEW_STOP 11]
[IDC_WAVEVIEW_LOOP 12]

Proc WaveView:
    Arguments @pWaveList
    Uses ecx, edx

    mov eax D@pWaveList
    If D$eax+CustomListArray.CountDis = 0
        call 'USER32.MessageBoxA' D$hwnd, {B$ "No Wave in This file", 0}, {B$ "Warning", 0}, &MB_SYSTEMMODAL
    Else
        call 'USER32.DialogBoxParamA' D$hinstance, IDD_WAVE_VIEW, &NULL, WaveProc, D@pWaveList
    End_If

EndP

; BlankMargin


; [TempoWaveFile: 'Wave$$$.Wav' 0] No longer needed. Was just to create the file in disk, but i decided to load the wave file from memory
;[GugaFilterTest: B$ 'Dll Files (*.dll, *.wll)', 0 '*.dll;*.wll', 0, 0]

Proc WaveProc:
    Arguments @Adressee, @Message, @wParam, @lParam
    Local @lpBmpData, @hBitmap, @hDC

    pushad

    ...If D@Message = &WM_COMMAND
        ..If D@wParam = &IDOK

            ; stop the sound if it is playing
;            call 'WINMM.PlaySound' &NULL, &NULL, &NULL
            ; Delete the temporary file
;            call 'KERNEL32.DeleteFileA' TempoWaveFile

            ;mov B$UserValidateBitMap &TRUE

            .If D$WhatRsrcControlsCommand = RSRC_DELETE_VALUE
                call 'USER32.MessageBoxA' D@Adressee, {B$ 'Delete this Wave Resource ?', 0}, {B$ 'Warning !', 0}, &MB_ICONQUESTION+&MB_YESNOCANCEL+&MB_SYSTEMMODAL
                If eax = &IDYES
                    call ReleaseThisResourceMemory D$WhatDialogListPtr
                    mov eax D$ListOrigin | sub eax CustomListArray.DataDis | dec D$eax ; we are subtracting to we go back to the star of the List in order to decrease it´s  counter
                    call 'User32.EndDialog' D@Adressee, 0
                Else_If eax = &IDNO
                    call 'User32.EndDialog' D@Adressee, 0
                End_If
            .Else_If D$WhatRsrcControlsCommand = RSRC_SAVE_VALUE
                call 'USER32.MessageBoxA' D@Adressee, {B$ 'Save this Wave Resource to disk ?', 0}, {B$ 'Warning !', 0}, &MB_ICONQUESTION+&MB_YESNOCANCEL+&MB_SYSTEMMODAL
                If eax = &IDYES
                    mov ecx D$WhatDialogListPtr
                    call 'FastCRT.SaveAsFileEx' D@Adressee, OtherSaveFilter, {B$ "Choose a file to save", 0}, {B$ 'Wave Files (*.wav)', 0 '*.wav', 0 0}, D$ecx+RosAsm_Rsrc_Data.PtrDis, D$ecx+RosAsm_Rsrc_Data.SizeDis, &NULL
;;
                    call 'FastCRT.SaveAsFile' D@Adressee, OtherSaveFilter, {B$ "Choose a file to save", 0}, {B$ 'Wave Files (*.wav)', 0 '*.wav', 0 0}, &NULL ; ReadWaveFile
                    mov ecx D$WhatDialogListPtr
                    call 'FastCRT.FileCreate' eax, D$ecx+RosAsm_Rsrc_Data.PtrDis, D$ecx+RosAsm_Rsrc_Data.SizeDis
;;
                    call 'User32.EndDialog' D@Adressee, 0
                Else_If eax = &IDNO
                    call 'User32.EndDialog' D@Adressee, 0
                End_If
            .Else
                call 'User32.EndDialog' D@Adressee, 0
            .End_If

        ..Else_If D@wParam = &IDCANCEL

            ; stop the sound if it is playing
;            call 'WINMM.PlaySound' &NULL, &NULL, &NULL
            ; and delete the temporary file
;            call 'KERNEL32.DeleteFileA' TempoWaveFile

            ;mov B$UserValidateBitMap &FALSE
            call 'User32.EndDialog' D@Adressee, 0


        ..Else_If D@wParam = IDC_BTN_WAVEVIEW_NEXT  ; >>>>

            mov eax D$ListLast
            If D$WhatDialogListPtr < eax
                add D$WhatDialogListPtr Size_Of_RsrcList
                mov eax D$WhatDialogListPtr
                call SetRsrcIdText D@Adressee, IDC_WAVEVIEW_SHOWID, D$eax+RosAsm_Rsrc_Data.IdDis, RsrcIdText
                ; stop the sound if it is playing
                call 'WINMM.PlaySound' &NULL, &NULL, &NULL
                ; and create a new one over the exitent one. (Better then simply deleting it)
;                call CreateTempRsrcFile D$WhatDialogListPtr, TempoWaveFile
            End_If

        ..Else_If D@wParam = IDC_BTN_WAVEVIEW_PREV ; <<<<

            mov eax D$ListOrigin
            If D$WhatDialogListPtr > eax
                sub D$WhatDialogListPtr Size_Of_RsrcList
                mov eax D$WhatDialogListPtr
                call SetRsrcIdText D@Adressee, IDC_WAVEVIEW_SHOWID, D$eax+RosAsm_Rsrc_Data.IdDis, RsrcIdText
                ; stop the sound if it is playing
                call 'WINMM.PlaySound' &NULL, &NULL, &NULL
                ; and create a new one over the exitent one. (Better then simply deleting it)
;                call CreateTempRsrcFile D$WhatDialogListPtr, TempoWaveFile
            End_If

        ..Else_If D@wParam = IDC_WAVEVIEW_PLAY
            ;call 'WINMM.PlaySound' TempoWaveFile, &NULL, &SND_ASYNC__&SND_FILENAME__&SND_LOOP
            mov ecx D$WhatDialogListPtr | mov eax D$ecx+RsrcList.DataPointerDis
            call 'WINMM.PlaySound' eax, &NULL, &SND_ASYNC__&SND_MEMORY
        ..Else_If D@wParam = IDC_WAVEVIEW_LOOP
            mov ecx D$WhatDialogListPtr | mov eax D$ecx+RsrcList.DataPointerDis
            call 'WINMM.PlaySound' eax, &NULL, &SND_ASYNC__&SND_MEMORY__&SND_LOOP
        ..Else_If D@wParam = IDC_WAVEVIEW_STOP
            call 'WINMM.PlaySound' &NULL, &NULL, &NULL ; stop the sound
        ..End_If

    ...Else_If D@Message = &WM_PAINT

        call On_WmPaint D@Adressee

    ...Else_If D@Message = &WM_INITDIALOG

        call RsrcGetInitialData D@lParam, WhatDialogListPtr, ListOrigin, ListLast, WhatDialogCount

        mov eax D$WhatDialogListPtr
        call SetRsrcIdText D@Adressee, IDC_WAVEVIEW_SHOWID, D$eax+RosAsm_Rsrc_Data.IdDis, RsrcIdText

        call 'USER32.SetClassLongA' D@Adressee &GCL_HICON D$wc.hIcon
        If D$WhatRsrcControlsCommand = RSRC_DELETE_VALUE
            mov eax {B$ "Wave Delete", 0}
            call 'USER32.SetWindowTextA' D@Adressee, eax
            call 'User32.SetDlgItemTextA' D@Adressee, &IDOK, {B$ "Delete", 0}
        Else_If D$WhatRsrcControlsCommand = RSRC_SAVE_VALUE
            mov eax {B$ "Wave Save to Disk", 0}
            call 'USER32.SetWindowTextA' D@Adressee, eax
            call 'User32.SetDlgItemTextA' D@Adressee, &IDOK, {B$ "Save", 0}
        Else
            mov eax {B$ "Wave View", 0}
            call 'USER32.SetWindowTextA' D@Adressee, eax
            call 'User32.SetDlgItemTextA' D@Adressee, &IDOK, {B$ "Ok", 0}
        End_If

;        call CreateTempRsrcFile D$WhatDialogListPtr, TempoWaveFile

     ...Else
       popad | mov eax &FALSE | ExitP

    ...End_If

    popad | mov eax &TRUE

EndP

Proc On_WmPaint:
    Arguments @Adressee
    Local @hDC, @ctx, @CurLinePos, @CurYStart
    Structure @PAINTSTRUCT 64, @PAINTSTRUCT.hdcDis 0
    Uses ecx, edx

    call 'User32.BeginPaint' D@Adressee, D@PAINTSTRUCT
    mov D@hDC eax
    call 'GDI32.SaveDC' eax | mov D@ctx eax
;;
    call 'GDI32.SetBkColor' D@hDC, D$DialogsBackColor
    call 'GDI32.SelectObject' D@hDC D$Font1Handle

    mov ecx D$LineNumber | add ecx 2 | mov D@CurLinePos ecx
    mov D@CurYStart 0


    .Do
        call 'GDI32.TextOutA' D@hDC, 0, D@CurYStart, BlankLine, 2
        mov eax D$FontHeight | add D@CurYStart eax
    .Loop_Until_Zero D@CurLinePos

    call DrawTheBpLine D@hDC, D@BpHandle
;;
    call 'GDI32.RestoreDC' D@hDC, D@ctx
    call 'USER32.EndPaint' D@Adressee, D@PAINTSTRUCT

EndP

Proc RsrcGetInitialData:
    Arguments @pRsrcRosAsmData, @pCurrentData, @pFirstData, @pLastData, @pCountData
    Uses ecx, ebx, eax

    mov eax D@pRsrcRosAsmData | mov ecx D$eax+CustomListArray.CountDis | mov ebx D@pCountData | mov D$ebx ecx
    add eax CustomListArray.DataDis | mov ebx D@pCurrentData | mov D$ebx eax | mov ebx D@pFirstData | mov D$ebx eax
    mov eax ecx | imul eax Size_Of_RsrcList | sub eax Size_Of_RsrcList
    add eax D$ebx | mov ebx D@pLastData | mov D$ebx eax

EndP

[RsrcIdText: B$ 0 #256]

Proc SetRsrcIdText:
    Argument @Adressee, @hControl, @InputVal, @Output
    Uses ecx, edx

    C_call 'FastCRT.FormatStr' D@Output, {'Id = %d' 0}, D@InputVal
    call 'User32.SetDlgItemTextA' D@Adressee, D@hControl, D@Output

EndP

Proc CreateTempRsrcFile:
    Arguments @RsrcListPtr, @pFileName
    Local @hWave, @ReadBytes
    Uses ecx, edx

    call 'KERNEL32.CreateFileA' D@pFileName, &GENERIC_WRITE, 0, 0, &CREATE_ALWAYS, &FILE_ATTRIBUTE_NORMAL, 0
    mov D@hWave eax

    mov esi D@RsrcListPtr
    lea ecx D@ReadBytes | mov D$ecx 0
    call 'KERNEL32.WriteFile' D@hWave, D$esi+RosAsm_Rsrc_Data.PtrDis, D$esi+RosAsm_Rsrc_Data.SizeDis, ecx, &NULL
    call 'Kernel32.CloseHandle' D@hWave

EndP



;;
    lpRsrcList(in/out) - Long Pointer to the rsrclist to be added
    pItenstoAdd(in) - How many new rsrcs to add
    LastEmptyRecord(out/optional) - A variable that holds the pointer to the last empty record
                                    If this parameter is zero, the pointer is not saved
;;

Proc RsrcAddMemoryItens:
    Arguments @lpRsrcList, @pItenstoAdd
    Local @MemFile, @ListSize, @ItemCount, @OriginalSize, @pOriginalList;, @pNewMem
    Uses ecx, edi, ebx, eax

    mov ecx D@lpRsrcList
    mov edi D$ecx | mov D@pOriginalList edi
    mov eax D$edi+CustomListArray.CountDis | mov D@ItemCount eax
    mov ebx eax | imul ebx Size_Of_RosAsm_Rsrc_Data | add ebx CustomListArray.DataDis
    mov D@OriginalSize ebx

    ; now we add the extra data
    mov eax D@pItenstoAdd | imul eax Size_Of_RosAsm_Rsrc_Data
    Align_On 4 eax
    add ebx eax ; ebx = new size

    ; create the necessary buffer
    lea eax D@OriginalSize
    call 'RosMem.VMemExtend' D@lpRsrcList, eax, ebx
;;
    mov ecx D@lpRsrcList
    mov edi D$ecx
    mov eax D@pItenstoAdd
    add D$edi+CustomListArray.CountDis eax

    If D@LastEmptyRecord <> 0
        ; set current list pointer to the last one created
        mov ecx D$edi+CustomListArray.CountDis | imul ecx Size_Of_RosAsm_Rsrc_Data
        mov eax edi | add eax CustomListArray.DataDis
        sub eax Size_Of_RosAsm_Rsrc_Data ; Point to the last empty record
        mov edi D@LastEmptyRecord | mov D$edi eax
    End_If
;;

EndP

Proc UpdateRsrcData:
    Arguments @lpRsrcList, @LastEmptyRecord
    ;Local @MemFile, @ListSize, @ItemCount, @OriginalSize, @pOriginalList, @pNewMem
    Uses ecx, edi, eax

    mov ecx D@lpRsrcList
    mov edi D$ecx
    ;mov eax D@pItenstoAdd
    inc D$edi+CustomListArray.CountDis eax

    If D@LastEmptyRecord <> 0
        ; set current list pointer to the last one created
        mov ecx D$edi+CustomListArray.CountDis | dec ecx | imul ecx Size_Of_RosAsm_Rsrc_Data
        add ecx CustomListArray.DataDis | add ecx edi
        ;sub eax Size_Of_RosAsm_Rsrc_Data ; Point to the last empty record
        mov edi D@LastEmptyRecord | mov D$edi ecx
    End_If

EndP















































































