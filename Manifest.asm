TITLE Manifest

__________________________________________________________________________________________________________________________________
__________________________________________________________________________________________________________________________________

[ManifestFilesTitle:   B$ 'Choose a File', 0
 ManifestFilesFilters: B$ 'Manifest Files', 0, '*.xml', 0, 0]

Proc ReadManifest:
    Local @RsrcCount, @MemFile, @ListSize
    Uses ecx, edx

    mov D$OtherFilePtr 0
    mov D$OtherFileLen  0
    call 'FastCRT.GetOpenFileEx' D$hwnd, OtherSaveFilter, {B$ "Choose a Manifest File", 0}, {B$ 'Manifest Files (*.xml)', 0 '*.xml', 0 0}, &NULL, OtherFilePtr, OtherFileLen, 0, &NULL
    On eax = 0, ExitP

    call AskForResID D$ManifestList, D$OtherFilePtr, D$OtherFileLen

EndP
__________________________________________________________________________________________________________________________________
;;
[RSRC_SHOW_INFO 0]
[RSRC_DELETE_VALUE 1]
[RSRC_SAVE_VALUE 2]
;;
Proc ShowManifestIds:

    mov D$WhatRsrcControlsCommand RSRC_SHOW_INFO
    call ManifestView D$ManifestList

EndP
__________________________________________________________________________________________________________________________________

; DeleteBitMap
Proc DeleteManifest:
    Local @PreviousCount
    Uses ecx

    mov eax D$ManifestList
    mov ecx D$eax+CustomListArray.CountDis
    mov D@PreviousCount ecx

    mov D$WhatRsrcControlsCommand RSRC_DELETE_VALUE
    call ManifestView D$ManifestList

    call ResourceReorder D$ManifestList, D@PreviousCount, StartRsrcSort

EndP
__________________________________________________________________________________________________________________________________

Proc SaveManifest:

    mov D$WhatRsrcControlsCommand RSRC_SAVE_VALUE
    call ManifestView D$ManifestList

EndP
__________________________________________________________________________________________________________________________________

[IDD_MANIFEST_VIEW 110]
[IDC_MANIFEST_REDIT 10]
[IDC_BTN_MANIFESTVIEW_PREV 4]
[IDC_MANIFESTVIEW_SHOWID 5]
[IDC_BTN_MANIFESTVIEW_NEXT 3]

Proc ManifestView:
    Arguments @pManifestList
    Uses ecx, edx

    mov eax D@pManifestList
    If D$eax+CustomListArray.CountDis = 0
        call 'USER32.MessageBoxA' D$hwnd, {B$ "No Wave in This file", 0}, {B$ "Warning", 0}, &MB_SYSTEMMODAL
    Else
        call 'USER32.DialogBoxParamA' D$hinstance, IDD_MANIFEST_VIEW, &NULL, ManifestProc, D@pManifestList
    End_If

EndP
__________________________________________________________________________________________________________________________________

Proc ManifestProc:
    Arguments @Adressee, @Message, @wParam, @lParam
    Local @TmpStringList, @hEditCtl

    pushad

    ...If D@Message = &WM_INITDIALOG

        lea eax D@hEditCtl
        call SetupStringsRichEdit D@Adressee, IDC_MANIFEST_REDIT, eax

        call RsrcGetInitialData D@lParam, WhatDialogListPtr, ListOrigin, ListLast, WhatDialogCount

        mov eax D$WhatDialogListPtr
        call SetRsrcIdText D@Adressee, IDC_MANIFESTVIEW_SHOWID, D$eax+RosAsm_Rsrc_Data.IdDis, RsrcIdText

        If D$WhatRsrcControlsCommand = RSRC_DELETE_VALUE
            mov eax {B$ "Manifest Delete", 0}
            call 'USER32.SetWindowTextA' D@Adressee, eax
            call 'User32.SetDlgItemTextA' D@Adressee, &IDOK, {B$ "Delete", 0}
            call 'USER32.SendMessageA' D@hEditCtl, &EM_SETREADONLY , &TRUE, 0

        Else_If D$WhatRsrcControlsCommand = RSRC_SAVE_VALUE
            mov eax {B$ "Manifest Save to Disk", 0}
            call 'USER32.SetWindowTextA' D@Adressee, eax
            call 'User32.SetDlgItemTextA' D@Adressee, &IDOK, {B$ "Save", 0}
            call 'USER32.SendMessageA' D@hEditCtl, &EM_SETREADONLY , &TRUE, 0
        Else
            mov eax {B$ "Manifest View", 0}
            call 'USER32.SetWindowTextA' D@Adressee, eax
            call 'User32.SetDlgItemTextA' D@Adressee, &IDOK, {B$ "Ok", 0}
            call 'USER32.SendMessageA' D@hEditCtl, &EM_SETREADONLY, &TRUE, 0
        End_If

        call 'USER32.SetClassLongA' D@Adressee &GCL_HICON D$wc.hIcon

        mov eax D$WhatDialogListPtr
        mov ecx D$eax+RosAsm_Rsrc_Data.PtrDis
        If_And W$ecx = 0BBEF, B$ecx+2 = 0BF ; If it have a BOM flag, bypass it
            add ecx 3
        End_If
        call 'User32.SendMessageA' D@hEditCtl, &WM_SETTEXT, 0, ecx

    ...Else_If D@Message = &WM_COMMAND
        ..If D@wParam = &IDOK

            .If D$WhatRsrcControlsCommand = RSRC_DELETE_VALUE
                call 'USER32.MessageBoxA' D@Adressee, {B$ 'Delete this Manifest Resource ?', 0}, {B$ 'Warning !', 0}, &MB_ICONQUESTION+&MB_YESNOCANCEL+&MB_SYSTEMMODAL
                If eax = &IDYES
                    call ReleaseThisResourceMemory D$WhatDialogListPtr
                    mov eax D$ListOrigin | sub eax CustomListArray.DataDis | dec D$eax ; we are subtracting to we go back to the star of the List in order to decrease it´s  counter
                    call 'User32.EndDialog' D@Adressee, 0
                Else_If eax = &IDNO
                    call 'User32.EndDialog' D@Adressee, 0
                End_If
            .Else_If D$WhatRsrcControlsCommand = RSRC_SAVE_VALUE
                call 'USER32.MessageBoxA' D@Adressee, {B$ 'Save this Manifest Resource to disk ?', 0}, {B$ 'Warning !', 0}, &MB_ICONQUESTION+&MB_YESNOCANCEL+&MB_SYSTEMMODAL
                If eax = &IDYES
                    mov ecx D$WhatDialogListPtr
                    call 'FastCRT.SaveAsFileEx' D@Adressee, OtherSaveFilter, {B$ "Choose a file to save", 0}, {B$ 'Manifest Files (*.xml)', 0 '*.xml', 0 0}, D$ecx+RosAsm_Rsrc_Data.PtrDis, D$ecx+RosAsm_Rsrc_Data.SizeDis, &NULL
                    call 'User32.EndDialog' D@Adressee, 0
                Else_If eax = &IDNO
                    call 'User32.EndDialog' D@Adressee, 0
                End_If
            .Else
                call 'User32.EndDialog' D@Adressee, 0
            .End_If

        ..Else_If D@wParam = &IDCANCEL

            call 'User32.EndDialog' D@Adressee, 0

        ..Else_If D@wParam = IDC_BTN_MANIFESTVIEW_NEXT  ; >>>>

            mov eax D$ListLast
            .If D$WhatDialogListPtr < eax
                add D$WhatDialogListPtr Size_Of_RsrcList
                mov eax D$WhatDialogListPtr
                mov ecx D$eax+RosAsm_Rsrc_Data.PtrDis
                call SetRsrcIdText D@Adressee, IDC_MANIFESTVIEW_SHOWID, D$eax+RosAsm_Rsrc_Data.IdDis, RsrcIdText
                If_And W$ecx = 0BBEF, B$ecx+2 = 0BF ; If it have a BOM flag, bypass it
                    add ecx 3
                End_If
                call 'User32.SendMessageA' D@hEditCtl, &WM_SETTEXT, 0, ecx
            .End_If

        ..Else_If D@wParam = IDC_BTN_MANIFESTVIEW_PREV ; <<<<

            mov eax D$ListOrigin
            .If D$WhatDialogListPtr > eax
                sub D$WhatDialogListPtr Size_Of_RsrcList
                mov eax D$WhatDialogListPtr
                mov ecx D$eax+RosAsm_Rsrc_Data.PtrDis
                call SetRsrcIdText D@Adressee, IDC_MANIFESTVIEW_SHOWID, D$eax+RosAsm_Rsrc_Data.IdDis, RsrcIdText
                If_And W$ecx = 0BBEF, B$ecx+2 = 0BF ; If it have a BOM flag, bypass it
                    add ecx 3
                End_If
                call 'User32.SendMessageA' D@hEditCtl, &WM_SETTEXT, 0, ecx
            .End_If
        ..End_If

    ...Else_If D@Message = &WM_CTLCOLOREDIT

        popad | xor eax eax | ExitP

    ...Else
        popad | mov eax &FALSE | ExitP
    ...End_If
    popad | mov eax &TRUE

EndP
__________________________________________________________________________________________________________________________________


































































