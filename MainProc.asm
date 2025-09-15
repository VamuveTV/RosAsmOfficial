TITLE MainProc

 ______________________________________________________________________________________
 ______________________________________________________________________________________

; Equates given by the Menu Editor:

; Tag Menu 1000

[M00_Menu  1000                  M00_Open  1001                  M00_New  1002
 M00_New_Model  1003             M00_Paste_at_Pos  1004          M00_Change_Compile_Name  1005
 M00_Open_Source_Only  1006      M00_Replace_Source_Only  1007   M00_Save_Source_Only  1008
 M00_Print  1009                 M00_Output  1010                M00_Exit  1011
 M00_Tree  1012                  M00_Import  1013                M00_Export  1014
 M00_Find  1015                  M00_Replace  1016               M00_Undo  1017
 M00_Redo  1018                  M00_Copy  1019                  M00_Paste  1020
 M00_Delete  1021                M00_Cut  1022                   M00_Compile  1023
 M00_Run  1024                   M00_Optimize_Jumps_Sizes  1025  M00_Calc  1026
 M00_Ascii_Table  1027           M00_Show_RosAsm_Mems  1028      M00_Show_Symbols_Repartition  1029
 M00_Local_mem_Tests  1030       M00_Serial_Compilations  1031   M00_Data_to_Equates  1032
 M00_Encoding  1033              M00_DLLs_Scanner  1034          M00_Libs_Scanner  1035
 M00_Configuration  1036         M00_Create_Config_bin  1037     M00_Main_Icon  1038
 M00_Load_Icon  1039             M00_Delete_Icon  1040           M00_Icon_IDs  1041
 M00_Save_Icon  1042             M00_Load_BitMap  1043           M00_Delete_BitMap  1044
 M00_BitMaps_IDs  1045           M00_Save_BitMap  1046           M00_Load_Cursor  1047
 M00_Delete_Cursor  1048         M00_Cursors_IDs  1049           M00_Save_Cursor  1050
 M00_Load_Wave  1051             M00_Delete_Wave  1052           M00_Waves_IDs  1053
 M00_Save_Wave  1054             M00_Load_Avi  1055              M00_Delete_Avi  1056
 M00_Avi_IDs  1057               M00_Save_Avi  1058              M00_Load_RC  1059
 M00_Delete_RC  1060             M00_RCs_IDs  1061               M00_Save_RC  1062
 M00_Load_Manifest  1063         M00_Delete_Manifest  1064       M00_Manifest_ID  1065
 M00_Save_Manifest  1066         M00_New_Dialog  1067            M00_Load_from_Resources  1068
 M00_Load_from_ClipBoard  1069   M00_Load_from_File  1070        M00_Save_to_Binary_File  1071
 M00_Load_from_Binary_File  1072 M00_Replace_from_Binary_File  1073
 M00_Delete_Resources_Dialog  1074                               M00_New_String  1075
 M00_Edit_String  1076           M00_Delete_String  1077         M00_Save_String  1078
 M00_New_Menu  1079              M00_Existing_Menu  1080         M00_Delete_a_Menu  1081
 M00_Save_to_Binary_Menu_File  1082                              M00_Load_Binary_Menu_File  1083
 M00_Replace_from_Binary_Menu_File  1084                         M00_Clip_File  1085
 M00_Structures  1086            M00_Api_Functions  1087         M00_Sys_Resources  1088
 M00_GUIDs  1089                 M00_Win32_Equates  1090         M00_Win32_Data_Types  1091
 M00_Wizards  1092               M00_B_U_Asm  1093               M00_Sources_Editor  1094
 M00_Visual_Tuts  1095           M00_WinApi_Help  1096           M00_Win32_hlp  1097
 M00_Mmedia_hlp  1098            M00_OpenGl_hlp  1099            M00_WinSock_hlp  1100
 M00_Dx_hlp  1101                M00_SDL  1102                   M00_sqlite  1103
 M00_DevIl  1104                 M00_About  1105                 M00_GPL_License  1106
 M00_RosAsm_License  1107        M00_<<<<  1108                  M00_>>>>  1109]

[M00_About_ToolBar 1200]
____________________________________________________________________________________________

[redrawFlag: 0, ReadyToRun: 0, ShowStats: &TRUE, UnusedSymbolsDialogWanted: &FALSE]

;[NotReadyToRun L7>>];    NoClient L8>>]

;;
[CloseDebuggerOrIgnore
    If D$DebugDialogHandle <> 0
        call KillDebugger D$DebugDialogHandle | On eax = &IDNO, jmp L9>>
    End_If]
;;


; buffer for returned filename:
[lpszFile: B$ 0 #&MAXPATH]

; size of buffer for filename:
[cch: D$ &MAXPATH]

; Equates related to MINMAXINFO structure used in WM_GETMINMAXINFO message

[MINMAXINFO.ptReserved.xDis 0
 MINMAXINFO.ptReserved.yDis 4
 MINMAXINFO.ptMaxSize.xDis 8
 MINMAXINFO.ptMaxSize.yDis 12
 MINMAXINFO.ptMaxPosition.xDis 16
 MINMAXINFO.ptMaxPosition.yDis 20
 MINMAXINFO.ptMinTrackSize.xDis 24
 MINMAXINFO.ptMinTrackSize.yDis 28
 MINMAXINFO.ptMaxTrackSize.xDis 32
 MINMAXINFO.ptMaxTrackSize.yDis 36]

; Limit window dimensions from WM_GETMINMAXINFO

[WINDOW_WIDTH_MIN 500]
[WINDOW_HEIGHT_MIN 300]

;;
    At the attention of all RosAsm contributors ---> 'Rules'
    
  'CreateTitleTab'
    
  'NewReplaceMacAndEqu', 'GetFileNameFromPath'
  
  'CheckMRUFile', 'RightClick', 'WheelMsg'
  'ShowUnfoldMacro', 'UnfoldMacro', 'ShowUnfoldDialog'
  'StructDialog'; 'NewFileNameDialog'
  'EncodeLines', 'StoreFlatData', 'UpdateTitlesFromIncludeFiles'
  
  'Main', 'AsmMain, 'checksum64' 'OutOnError'
  
  'NewReplaceMacAndEqu', 'zReplaceEquates'
  
  'KillTrailingSpaces', 'NewFileNameDialog', 'DataToStructureProc'
;;

[CREATESTRUCTA.lpCreateParamsDis 0
 CREATESTRUCTA.hInstanceDis 4
 CREATESTRUCTA.hMenuDis 8
 CREATESTRUCTA.hWndParentDis 12
 CREATESTRUCTA.lyDis 16
 CREATESTRUCTA.lxDis 20
 CREATESTRUCTA.yDis 24
 CREATESTRUCTA.xDis 28
 CREATESTRUCTA.styleDis 32
 CREATESTRUCTA.lpszNameDis 36
 CREATESTRUCTA.lpszClassDis 40
 CREATESTRUCTA.ExStyleDis 44]

[Size_of_CREATESTRUCTA 48]
____________________________________________________________________________________________
____________________________________________________________________________________________
;[DummyIteration: D$ 0]

Proc MainWindowProc:
    Arguments @Adressee, @Message, @wParam, @lParam
    Local @MnuID
    Uses ecx, edx, esi, edi, ebx
;;
    mov eax D@Adressee
    ..If D$InitialWindowsLoad <> 0
        .If eax = D$SrcEditor.EditWindowHandle
        .Else_If eax = D$SrcEditor.BpWindowHandle
        .Else_If eax = D$SrcEditor.ScrollWindowHandle
        .Else_If eax = D$hWnd
        .Else
;            inc D$DummyIteration ; something inside PeDisassemble is retrieving here 59 times when disassembling
; teste file: F:\HD1_Fino\BackupHD IDE - ok\RosAsm\RosAsm\Examples\TaskDialog\DialogGen\DialogGen.exe
            jmp @NoClient
        .End_If
    ..End_If
;;
    ...If D@Message = &WM_CREATE
        mov edx D@lParam
        mov eax D$edx+CREATESTRUCTA.hWndParentDis
        mov ecx D$edx+CREATESTRUCTA.hMenuDis ; Process child 1st
        .If ecx = SRC_EDITOR_CHILD_ID
            ; Since the 1st window to be creates has eax = 0, (it´s the main hwnd), set the handle of the child 1st
            ; so, it will bypass the child on the 1st iteration
            mov eax D@Adressee | mov D$SrcEditor.EditWindowHandle eax ; set the handle of the child. Not nedded, but won´t hurt
            call 'SHELL32.DragAcceptFiles' D@Adressee, &TRUE
            call CalculateLinesPerPage D@Adressee
            ;call 'USER32.SetClassLongA' D$SrcEditor.EditWindowHandle, &GCL_HCURSOR, D$wc.hCursor
            ;call SetupHyperLink D@Adressee
        .Else_If ecx = BREAKPOINT_CHILD_ID
            mov eax D@Adressee | mov D$SrcEditor.BpWindowHandle eax ; set the handle of the child. Not nedded, but won´t hurt
            ;call 'USER32.SetClassLongA' D$SrcEditor.BpWindowHandle, &GCL_HCURSOR, D$Bp_hCursor
        .Else_If eax = 0
               mov eax D@Adressee | mov D$hwnd eax ; when 0 it is the 1st (main) window to be created
              ; also initialize the current cursor with an arrow, because the source is not loaded yet.
              call 'USER32.SetClassLongA' D@Adressee, &GCL_HCURSOR, D$Bp_hCursor
              mov eax D$Bp_hCursor | mov D$ActualCursor eax
        .Else_If eax = D$SrcEditor.ScrollWindowHandle
        .Else
            jmp @NoClient
        .End_If
    ...Else_If D@Message = &WM_DROPFILES
        mov eax D@Adressee
        .If eax = D$SrcEditor.EditWindowHandle
            call 'SHELL32.DragQueryFile' D@wParam, 0, lpszFile, D$cch
            mov esi lpszFile, edi SaveFilter
            call 'FastCRT.StrCpy' edi, esi
            call DirectLoad
            call StartEdition
            call ReInitUndo
            call UpdateTitlesFromIncludeFiles
            call SetPartialEditionFromPos
            call EnableMenuItens D$MenuHandle
            call LoadBookMarks
            call AskForRedraw
            xor eax eax
        .Else
            jmp @NoClient
        .End_If
    ...Else_If D@Message = &WM_COMMAND

        call KillCompletionList
        mov eax D@wParam | and eax 0FFFF | mov D@MnuID eax
        If D$EQU_MEMORY.IncludeFlag = &FALSE
            call Configuration
            call 'User32.SendMessageA' D$hwnd, &WM_CLOSE, 0, 0
        End_If
        call MainMenu_Command D@Adressee, D@MnuID, D@wParam, D@lParam
        ;On eax = NOCLIENT, jmp @NoClient
;        On B$SourceReady = &FALSE, jmp @NoClient
        xor eax eax

    ...Else_If D@Message = &WM_KEYDOWN
        ; see also: https://learn.microsoft.com/en-us/windows/win32/inputdev/about-keyboard-input#keystroke-message-flags
        ;LOWORD D@wParam ; vkCode
        movzx eax B@Wparam ; vkCode
        call MainOn_WmKeyDown D@Adressee, eax
        On B$SourceReady = &FALSE, jmp @NoClient
        xor eax eax

    ...Else_If D@Message = &WM_KEYUP

        movzx eax B@Wparam | mov B$KeyStateTable+eax 0
        On eax = &VK_MENU, mov B$KeyStateTable+&VK_CONTROL &FALSE
        On B$SourceReady = &FALSE, jmp @NoClient
        xor eax eax

    ...Else_If D@Message = &WM_CLOSE

        call MainOnWm_Close D$hwnd
        xor eax eax

    ...Else_If D@Message = &WM_SIZING

        ; To prevent the window becomes too small
        call 'FastCRT.LimitWindowSize' D@wParam, D@lParam, WINDOW_WIDTH_MIN, WINDOW_HEIGHT_MIN
        mov eax &TRUE | ExitP

    ...Else_If D@Message = &WM_SIZE
        ; Only resize if we're not minimized
        .If D@wParam <> &SIZE_MINIMIZED
            ; Handle title tab if present
            If D$TitleWindowHandle > 0
                call KillTitleTab
            End_If
            ; Special handling when restoring from maximized
            If D@wParam = &SIZE_RESTORED
                call UpdateEditorFontMetrics  ; Refresh font measurements
            End_If
            ; Main resize operation
            call MainResize
            ; Additional checks for source editor state
            On B$SourceReady = &FALSE, jmp @NoClient
        .End_If
        xor eax eax

    ...Else_If D@Message = &WM_MOVING

        If D$TitleWindowHandle <> 0
            call KillTitleTab
        End_If
        On B$SourceReady = &FALSE, jmp @NoClient
        xor eax eax

    ...Else_If D@Message = &WM_DESTROY

        On B$OnDialogEdition = &TRUE, call CloseDialogEdition
        call DeleteUndoFiles
        call KillUndo
        call ReleaseResourceMemory
        call 'User32.PostQuitMessage' 0
        xor eax eax

    ...Else_If D@Message = &WM_NOTIFY

        ;call WM_Notify_OnHyperLink D@Adressee, D@wParam, D@lParam
        call MainToolBar_OnNotify D@Adressee, D@wParam, D@lParam
        ExitP

    ...Else_If D@Message = &WM_PAINT

        .If B$SourceReady = &FALSE
            call SplashScreen D$SrcEditor.EditWindowHandle
            jmp @NoClient

        .Else
            call Main_OnWmPaint D@Adressee, D@wParam, D@lParam
            mov eax D$SrcEditor.EditWindowHandle
            On D@Adressee <> eax, jmp @NoClient
            xor eax eax
        .End_If

    ...Else_If D@Message = &WM_CHAR
        On B$SourceReady = &FALSE, jmp @NoClient
        call Main_OnWmChar D@Adressee, D@wParam
        xor eax eax

    ...Else_If D@Message = &WM_IME_CHAR
        On B$SourceReady = &FALSE, jmp @NoClient
        call Main_OnWmImeChar D@Adressee, D@wParam
        xor eax eax

    ...Else_If D@Message = &WM_MOUSEWHEEL
        On B$SourceReady = &FALSE, jmp @NoClient
        HIWORD D@wParam ; wheel delta = GET_WHEEL_DELTA_WPARAM for keystate, use GET_KEYSTATE_WPARAM
        call WheelMsg eax
        call KillCompletionList
        xor eax eax

    ...Else_If D@Message = &WM_XBUTTONDOWN
        On B$SourceReady = &FALSE, jmp @NoClient
        HIWORD D@wParam
        call Main_OnWmXBtnDown D@Adressee, eax
        mov eax &TRUE | ExitP

    ...Else_If D@Message = &WM_SETCURSOR
        On B$SourceReady = &FALSE, jmp @NoClient
        call Main_OnWmSetCursor D@Adressee, D@wParam
        jmp @NoClient

    ...Else_If D@Message = &WM_MOUSEMOVE
        On B$SourceReady = &FALSE, jmp @NoClient

        mov eax D@Adressee
        .If eax = D$SrcEditor.EditWindowHandle
            mov eax D$wc.hCursor
            If D$ActualCursor <> eax
                call 'USER32.SetClassLongA' D@Adressee, &GCL_HCURSOR, D$wc.hCursor
                mov eax D$wc.hCursor | mov D$ActualCursor eax
            End_If
        .Else_if eax = D$SrcEditor.BpWindowHandle
            mov eax D$Bp_hCursor
            If D$ActualCursor <> eax
                call 'USER32.SetClassLongA' D@Adressee, &GCL_HCURSOR, D$Bp_hCursor
                mov eax D$Bp_hCursor | mov D$ActualCursor eax
            End_If
        .End_If

        HIWORD D@lParam
        mov ebx D$TabWindowY
        If_And D$TitleWindowHandle <> 0, ax < bx
            call KillTitleTab
        End_If
        If D@Wparam <> &MK_LBUTTON  ; Is the Left Button Down?
            call 'USER32.ClipCursor' &NULL
            jmp @NoClient
        End_If
        If_Or B$UserHaveClickDown = &FALSE, B$UserClickAfterEnd = &TRUE
            jmp @NoClient
        End_If

        LOWORD D@lParam | mov D$MousePosX eax
        HIWORD D@lParam | mov D$MousePosY eax

        call Main_OnWmMouseMove D@Adressee, D$MousePosX, D$MousePosY
        xor eax eax

    ...Else_If D@Message = &WM_LBUTTONDOWN
        On B$SourceReady = &FALSE, jmp @NoClient
        LOWORD D@lParam | mov D$MousePosX eax
        HIWORD D@lParam | mov D$MousePosY eax
        call Main_OnWmLBtnDown D@Adressee, D$MousePosX, D$MousePosY
        xor eax eax

    ...Else_If D@Message = &WM_LBUTTONUP
        On B$SourceReady = &FALSE, jmp @NoClient
        call Main_OnWmLBtnUp D@Adressee, D$MousePosX, D$MousePosY
        xor eax eax

    ...Else_If D@Message = &WM_RBUTTONUP
        On B$SourceReady = &FALSE, jmp @NoClient
        LOWORD D@lParam | mov D$MousePosX eax
        HIWORD D@lParam | mov D$MousePosY eax
        mov eax D@Adressee
        .If_And eax = D$SrcEditor.BpWindowHandle, D$CfgData.DBPMenuOn = RIGHT_CLICK_ACTION
            mov B$ShiftBlockInside &FALSE
            call KillCompletionList
            If D$CfgData.BlinkingCaretWanted = &TRUE
                call ResetBlinkCursor D$hwnd
            End_If
            call RestoreRealSource
            call MarginRightClick
            call SetPartialEditionFromPos
            jmp @NoClient
        .Else
            call Main_OnWmRBtnUp D@Adressee, D$MousePosX, D$MousePosY
        .End_If
        xor eax eax

    ...Else_If D@Message = &WM_LBUTTONDBLCLK
        On B$SourceReady = &FALSE, jmp @NoClient
        LOWORD D@lParam | mov D$MousePosX eax
        HIWORD D@lParam | mov D$MousePosY eax
        call Main_OnWmLBtnDblClick D@Adressee, D$MousePosX, D$MousePosY
        xor eax eax

    ...Else_If eax = D$FindStringMessage
        On B$SourceReady = &FALSE, jmp @NoClient
        call KillCompletionList
        call StringSearch
        call AskForRedraw
        xor eax eax

    ...Else

@NoClient:
        call 'User32.DefWindowProcA' D@Adressee, D@Message, D@wParam, D@lParam
        ExitP

    ...End_If

    xor eax eax

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

;[NOCLIENT 0-1]

Proc MainMenu_Command:
    Arguments @Adressee, @MnuId, @wParam, @lParam

    ..If D@MnuID = M00_Open

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call SourceSafetyCheck
        On eax = &IDCANCEL, ExitP
        call OpenRosAsmPE
        If D$SaveFilter <> 0
            call UpdateTitlesFromIncludeFiles
        End_If
        If D$SaveFilter <> 0
            call ReInitUndo
            call SetPartialEditionFromPos
            call EnableMenuItens D$MenuHandle
            call LoadBookMarks
        End_If

    ..Else_If D@MnuID = M00_Open_Source_Only

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call SourceSafetyCheck
        On eax = &IDCANCEL, ExitP
        call LooseResources
        .If B$KeepResources = &FALSE
            call ReInitUndo
            call OpenSourceOnly
            call UpdateTitlesFromIncludeFiles
            If D$SrcEditor.SourceLen > 0
                call SetPartialEditionFromPos
                call EnableMenuItens D$MenuHandle
                call LoadBookMarks
            End_If
        .End_If

    ..Else_If D@MnuID = M00_Exit

        call 'User32.SendMessageA' D$hwnd, &WM_CLOSE, 0, 0

    ..Else_If D@MnuID = M00_Sources_Editor

        call Help D$hwnd, CfgData.B_U_AsmName, SourceEditor, ContextHlpMessage

    ..Else_If D@MnuID = M00_Main_Icon

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call 'IconEdit.StartEdition' D$hwnd, CfgData.B_U_AsmName
        call NotReadyToRun

    ..Else_If D@MnuID = M00_New_Menu

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call NewMenu
        mov D$ActualMenutestID 0
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Existing_Menu

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call ExistingMenu
        mov D$ActualMenutestID 0
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Delete_a_Menu

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call DeleteMenu
        mov D$ActualMenutestID 0
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Save_to_Binary_Menu_File

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call SaveMenuBinaryFile

    ..Else_If D@MnuID = M00_Load_Binary_Menu_File

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call LoadMenuBinaryFile
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Replace_from_Binary_Menu_File

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call ReplaceMenuBinaryFile
        call NotReadyToRun

    ..Else_If D@MnuID = M00_About

        call AboutBox

    ..Else_If D@MnuID = M00_About_ToolBar

        call About_ToolBar

    ..Else_If D@MnuID = M00_GPL_License

        call GPLView

    ..Else_If D@MnuID = M00_RosAsm_License

        call LicenseView

    ..Else_If D@MnuID = M00_B_U_Asm

        call RosAsmHelp

    ..Else_If D@MnuID = M00_Configuration

        call Configuration

    ..Else_If D@MnuID = M00_Create_Config_bin

        call Create_Config_bin

    ..Else_If D@MnuID = M00_Api_Functions

        call ViewApiList

    ..Else_If D@MnuID = M00_New

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call SourceSafetyCheck
        On eax = &IDCANCEL, ExitP
        call AutoNew
        call ChangeName
        call StartNewFile

    ..Else_If D@MnuID = M00_New_Model

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call SourceSafetyCheck
        On eax = &IDCANCEL, ExitP
        call NewFileNameDialog

    ..Else_If D@MnuID = M00_Change_Compile_Name

        call ChangeName

    ..Else_If D@MnuID = M00_Calc

        call Calc

    ..Else_If D@MnuID = M00_DLLs_Scanner

        call ExportScanner

    ..Else_If D@MnuID = M00_Libs_Scanner

        call LibScanner

    ..Else_If D@MnuID = M00_New_Dialog

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        .If B$OnDialogEdition = &FALSE
            mov B$SameIdAllowed &FALSE
            If D$CfgData.BlinkingCaretWanted = &TRUE
                call KillBlinkCursor D$hwnd
            End_If
            call InitDialogEdition
            call ReleaseDialogMemories
            If D$CfgData.BlinkingCaretWanted = &TRUE
                call ResetBlinkCursor D$hwnd
            End_If
            call EnableMenuItens D$MenuHandle
            call NotReadyToRun
        .End_If

    ..Else_If D@MnuID = M00_Load_from_ClipBoard

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        .If B$OnDialogEdition = &FALSE
            mov B$SameIdAllowed &FALSE
            If D$CfgData.BlinkingCaretWanted = &TRUE
                call KillBlinkCursor D$hwnd
            End_If
            call ReleaseDialogMemories
            call LoadDialogFromClipBoard
            If D$CfgData.BlinkingCaretWanted = &TRUE
                call ResetBlinkCursor D$hwnd
            End_If
            call EnableMenuItens D$MenuHandle
            call NotReadyToRun
        .End_If

    ..Else_If D@MnuID = M00_Load_from_File

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        .If B$OnDialogEdition = &FALSE
            mov B$SameIdAllowed &FALSE
            If D$CfgData.BlinkingCaretWanted = &TRUE
                call KillBlinkCursor D$hwnd
            End_If
            call ReleaseDialogMemories
            call LoadDialogFromFile
            If D$CfgData.BlinkingCaretWanted = &TRUE
                call ResetBlinkCursor D$hwnd
            End_If
            call EnableMenuItens D$MenuHandle
            call NotReadyToRun
        .End_If

    ..Else_If D@MnuID = M00_Load_from_Resources

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        .If B$OnDialogEdition = &FALSE
            mov B$SameIdAllowed &TRUE
            If D$CfgData.BlinkingCaretWanted = &TRUE
                call KillBlinkCursor D$hwnd
            End_If
            call ReleaseDialogMemories
            call LoadFromResources
            If D$CfgData.BlinkingCaretWanted = &TRUE
                call ResetBlinkCursor D$hwnd
            End_If
            call NotReadyToRun
        .End_If

    ..Else_If D@MnuID = M00_Save_to_Binary_File

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call SaveToBinaryFile

    ..Else_If D@MnuID = M00_Load_from_Binary_File

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        mov B$SameIdAllowed &TRUE
        call LoadFromBinaryFile
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Replace_from_Binary_File

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call ReplaceFromBinaryFile
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Delete_Resources_Dialog

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        If D$CfgData.BlinkingCaretWanted = &TRUE
            call KillBlinkCursor D$hwnd
        End_If
        call DeleteDialog
        call EnableMenuItens D$MenuHandle
        If D$CfgData.BlinkingCaretWanted = &TRUE
            call ResetBlinkCursor D$hwnd
        End_If
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Load_BitMap

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call ReadBitMapsFile
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Save_BitMap

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call SaveBitMapData
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Delete_BitMap

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call DeleteBitMap
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..Else_If D@MnuID = M00_BitMaps_IDs

        call ShowBitMapsIds

    ..Else_If D@MnuID = M00_Load_Wave

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call ReadWaveFile
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Waves_IDs

        call ShowWaveIds

    ..Else_If D@MnuID = M00_Delete_Wave

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call DeleteWave
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Save_Wave

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call SaveWaveData
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Load_Avi

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call ReadAviFile
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Delete_Avi

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call DeleteAviFile
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Load_RC

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call ReadRcData
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Save_RC

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call SaveRcData
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Delete_RC

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call DeleteRcData
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Load_Manifest

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call ReadManifest
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Manifest_ID

        call ShowManifestIds

    ..Else_If D@MnuID = M00_Save_Manifest

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call SaveManifest
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Delete_Manifest

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call DeleteManifest
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Ascii_Table

        call AsciiTable

    ..Else_If D@MnuID = M00_Win32_hlp

        call Win32_Hlp D@Adressee

    ..Else_If D@MnuID = M00_Mmedia_hlp

        call Mmedia_Hlp

    ..Else_If D@MnuID = M00_OpenGl_hlp

        call OpenGl_Hlp

    ..Else_If D@MnuID = M00_WinSock_hlp

        call WinSock_Hlp

    ..Else_If D@MnuID = M00_Dx_hlp

        call Dx_Hlp

    ..Else_If D@MnuID = M00_SDL

        call SDL_hlp

    ..Else_If D@MnuID = M00_sqlite

        call sqlite_Hlp

    ..Else_If D@MnuID = M00_DevIl

        call DevIL_Hlp

    ..Else_If D@MnuID = M00_Win32_Data_Types

        call ShowTypes

    ..Else_If D@MnuID = M00_Win32_Equates

        call ShowEquates

    ..Else_If D@MnuID = M00_New_String

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call NewStringId
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Edit_String

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call ShowStringIds
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Delete_String

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call DeleteStringId
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Save_String

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call SaveStringIds
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Load_Cursor

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call ReadCursor
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Delete_Cursor

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call DeleteCursor
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Load_Icon

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call ReadIconFiles
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Icon_IDs

        call ShowIconIds

    ..Else_If D@MnuID = M00_Delete_Icon

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call DeleteIcon
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..Else_If D@MnuID = M00_Clip_File

        call Templates D@MnuID

    ..Else_If D@MnuID = M00_Data_to_Equates

        call DataToStructure

    ..Else_If D@MnuID = M00_Structures

        call StructDialog

    ..Else_If D@MnuID = M00_Sys_Resources

        call ViewSysResources

    ..Else_If D@MnuID = M00_GUIDs

        call ViewGUIDs

    ..Else_If D@MnuID = M00_Show_RosAsm_Mems

        call 'RosMem.DisplayRosAsmMems'

    ..Else_If D@MnuID = M00_Show_Symbols_Repartition

        call TestRepartition D$hwnd, D$SrcEditor.EditWindowHandle, FirstMSG

    ..Else_If D@MnuID = M00_Local_mem_Tests

        call TestLocals

    ..Else_If D@MnuID = M00_Serial_Compilations

        call MultipleCompileTests

    ..Else_If D@MnuID = M00_Encoding

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call ViewEncoding
        call NotReadyToRun

    ..Else_If_And D@MnuID => M01_Clip_Tutorial, D@MnuID <= M01_Clip_Tutorial_Max ; Clip Files

        call Templates D@MnuID

    ..Else_If_And D@MnuID => M01_Wizards_Tutorial, D@MnuID <= M01_Wizards_Tutorial_Max  ; Wizards

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        If B$SourceReady = &FALSE
            call 'USER32.SendMessageA', D$hwnd, &WM_COMMAND, M00_New, 0
        End_If
        If B$SourceReady = &TRUE
            call NewWizardForm D@MnuID
            ;On eax = &IDNO, ExitP
        End_If

    ..Else_If_And D@MnuID => M01_Visual_Tutorial, D@MnuID <= M01_Visual_Tutorial_Max    ; Visual Tuts

        call VisualTuts D@MnuID

    ..Else_If_And D@MnuID => M01_Structures, D@MnuID <= M01_Structures_Max  ; Structures

        mov eax D@MnuID
        mov D$MenuID eax
        call StructDialog ; OpenStructureFile

    ..Else_If_And D@MnuID => IDM_MRU1, D@MnuID <= IDM_MRU4  ; Most Recently Used Files

        call KillDebugger D$DebugDialogHandle
        On eax = &IDNO, ExitP
        call SourceSafetyCheck ; 'SourceSafetyCheck' also uses eax as return Value.
        On eax = &IDCANCEL, ExitP
        ;mov eax D@MnuID
        call LoadRMUfile D@MnuID
        If_And eax <> &FALSE, B$SourceReady <> &FALSE
            call SetPartialEditionFromPos
            call LoadBookMarks
            call EnableMenuItens D$MenuHandle
            call LoadBookMarks
        End_If
;;
        .If eax = &FALSE
            If B$SourceReady = &FALSE
                mov eax NOCLIENT
                ExitP
            End_If
        .Else
            call SetPartialEditionFromPos
            call LoadBookMarks
            call EnableMenuItens D$MenuHandle
            call LoadBookMarks
        .End_If
;;
    ..Else_If_And D@MnuID => IDM_USER_MNU_0, D@MnuID <= IDM_USER_MNU_9  ; User defined menu

;        mov eax D@wParam
;        call UserDefinedAction
        ; older routine UserDefinedAction
        mov eax D@MnuID | sub eax IDM_USER_MNU_0 ; Menu is build at 'AddUserMenu'
        shl eax 7 | shl eax 1 ; mul by 256 (64*4)
        add eax CfgData.UserMenu0Path
        call 'Shell32.ShellExecuteA' D$hwnd, Sz_open, eax, NoParameter, &NULL, &SW_SHOWDEFAULT

;;
    ..Else

        .If B$SourceReady = &FALSE
            ;On D@Message = &WM_PAINT, call SplashScreen D$SrcEditor.EditWindowHandle
            ;jmp @NoClient
            mov eax NOCLIENT
            ExitP
        .End_If
;;

    ..Else_If D@MnuID = M00_<<<<_

        On B$SourceReady = &FALSE, ExitP
        mov D$BlockInside &FALSE
        call RestoreRealSource
        call BackClick
        call SetPartialEditionFromPos

    ..Else_If D@MnuID = M00_>>>>_

        On B$SourceReady = &FALSE, ExitP
        mov D$BlockInside &FALSE
        call RestoreRealSource
        call ForwardClick
        call SetPartialEditionFromPos

    ..Else_If D@MnuID = M00_Compile

        On B$SourceReady = &FALSE, ExitP
        mov D$ShowStats &TRUE
        call Compile

    ..Else_If D@MnuID = M00_Run

        On B$SourceReady = &FALSE, ExitP
        call CompileAndDebug

    ..Else_If D@MnuID = M00_Optimize_Jumps_Sizes

        On B$SourceReady = &FALSE, ExitP
        call Optimize

    ..Else_If D@MnuID = M00_Paste_at_Pos

        On B$SourceReady = &FALSE, ExitP
        On D$IsDebugging = &TRUE, ExitP
        call RestoreRealSource
        call IncludeSource
        call SetPartialEditionFromPos
        mov B$SourceHasChanged &TRUE, B$FirstBlockDraw &FALSE
        call SetCaret SrcEditor, D$SrcEditor.CurrentWritingPos

    ..Else_If D@MnuID = M00_Find

        On B$SourceReady = &FALSE, ExitP
        mov D$NextSearchPos 0
        call SetSimpleSearchBox

    ..Else_If D@MnuID = M00_Replace

        On B$SourceReady = &FALSE, ExitP
        mov D$NextSearchPos 0
        On D$IsDebugging = &FALSE, call SetFindReplaceBox

    ..Else_If D@MnuID = M00_Undo

        On B$SourceReady = &FALSE, ExitP
        call ControlZ

    ..Else_If D@MnuID = M00_Redo

        On B$SourceReady = &FALSE, ExitP
        call ControlShiftZ

    ..Else_If D@MnuID = M00_Copy

        On B$SourceReady = &FALSE, ExitP
        call ControlC D$hwnd, D$BlockStartTextPtr, D$BlockEndTextPtr, D$BlockInside

    ..Else_If D@MnuID = M00_Paste

        On B$SourceReady = &FALSE, ExitP
        call ControlV
        call AskForRedraw

    ..Else_If D@MnuID = M00_Delete

        On B$SourceReady = &FALSE, ExitP
        call ControlD
        call AskForRedraw

    ..Else_If D@MnuID = M00_Cut

        On B$SourceReady = &FALSE, ExitP
        call ControlX
        call AskForRedraw

    ..Else_If D@MnuID = M00_Save_Source_only

        On B$SourceReady = &FALSE, ExitP
        call ControlS

    ..Else_If D@MnuID = M00_Replace_Source_Only

        On B$SourceReady = &FALSE, ExitP
        On D$IsDebugging = &TRUE, ExitP
        call ReInitUndoOnly
        call ReplaceSourceOnly
        call UpdateTitlesFromIncludeFiles
        On D$SrcEditor.SourceLen > 0, call SetPartialEditionFromPos

    ..Else_If D@MnuID = M00_Tree

        On B$SourceReady = &FALSE, ExitP
        call CreateTreeViewList
        call SetTreeDialogPos D$ShowTreeHandle

    ..Else_If D@MnuID = M00_Import

        On B$SourceReady = &FALSE, ExitP
        call ShowSourceImports

    ..Else_If D@MnuID = M00_Export

        On B$SourceReady = &FALSE, ExitP
        call ShowSourceExports

    ..Else_If D@MnuID = M00_Print

        On B$SourceReady = &FALSE, ExitP
        call Print

    ..Else_If D@MnuID = Float_Copy

        On B$SourceReady = &FALSE, ExitP
        call CopyFromFloatMenu
        call AskForRedraw
        call 'USER32.DestroyMenu' D$FloatHandle

    ..Else_If D@MnuID = Float_Delete

        On B$SourceReady = &FALSE, ExitP
        call ControlX
        call AskForRedraw
        call 'USER32.DestroyMenu' D$FloatHandle

    ..Else_If D@MnuID = Float_Replace

        On B$SourceReady = &FALSE, ExitP
        call ControlD
        call ControlV
        call AskForRedraw
        call 'USER32.DestroyMenu' D$FloatHandle

    ..Else_If D@MnuID = Float_SearchUp

        On B$SourceReady = &FALSE, ExitP
        call RestoreRealSource
        call StorePosInBackTable D$SrcEditor.UpperLine
        call SearchUpFromFloatMenu
        call SetPartialEditionFromPos
        call 'USER32.DestroyMenu' D$FloatHandle

    ..Else_If D@MnuID = Float_SearchDown

        On B$SourceReady = &FALSE, ExitP
        call RestoreRealSource
        call StorePosInBackTable D$SrcEditor.UpperLine
        call SearchDownFromFloatMenu
        call SetPartialEditionFromPos
        call 'USER32.DestroyMenu' D$FloatHandle

    ..Else_If D@MnuID = Float_SearchFromTop

        On B$SourceReady = &FALSE, ExitP
        call RestoreRealSource
        call StorePosInBackTable D$SrcEditor.UpperLine
        call SearchFromTopFromFloatMenu
        call SetPartialEditionFromPos
        call 'USER32.DestroyMenu' D$FloatHandle

    ..Else_If D@MnuID = Float_Unfold

        On B$SourceReady = &FALSE, ExitP
        call 'USER32.DestroyMenu' D$FloatHandle
        call RestoreRealSource
        call ShowUnfoldMacro
        call SetPartialEditionFromPos

    ..Else_If D@MnuID = Float_BookMark

        On B$SourceReady = &FALSE, ExitP
        call StoreBookMark
        call 'USER32.DestroyMenu' D$FloatHandle

    ..Else_If D@MnuID = Float_UnBookMark

        On B$SourceReady = &FALSE, ExitP
        call DeleteBookMark
        call 'USER32.DestroyMenu' D$FloatHandle

    ..Else_If D@MnuID = Float_Number

        On B$SourceReady = &FALSE, ExitP
        call ViewClickedNumber
        call 'USER32.DestroyMenu' D$FloatHandle

    ..Else_If D@MnuID = Float_SelReplace

        On B$SourceReady = &FALSE, ExitP
        call 'USER32.DestroyMenu' D$FloatHandle
        call BlockReplaceAll

    ..Else_If D@MnuID = FloatSetBp

        On B$SourceReady = &FALSE, ExitP
        call 'USER32.DestroyMenu' D$FloatHandle
        call SetBreakPoint
        call DoStoreBP
        call NotReadyToRun

    ..Else_If D@MnuID = FloatDelBp

        On B$SourceReady = &FALSE, ExitP
        call 'USER32.DestroyMenu' D$FloatHandle
        call DeleteBreakPoint
        call DoStoreRemoveBP
        call NotReadyToRun

    ..Else_If D@MnuID = FloatDelAllBp

        On B$SourceReady = &FALSE, ExitP
        call 'USER32.DestroyMenu' D$FloatHandle
        call DeleteAllBreakpoints
        call NotReadyToRun

    ..Else_If D@MnuID = Float_BadDisLabel

        On B$SourceReady = &FALSE, ExitP
        call 'USER32.DestroyMenu' D$FloatHandle
        call ForcedFlags

    ..Else_If D@MnuID = M00_Output

        On B$SourceReady = &FALSE, ExitP
        call OutputFormat
        call EnableMenuItens D$MenuHandle
        call NotReadyToRun

    ..End_If

    xor eax eax
;L9: popad | mov eax &FALSE | ExitP

EndP
____________________________________________________________________________________________

Proc NotReadyToRun:

    ; (Something has just been modified).
    If B$ReadyToRun = &TRUE
        mov B$ReadyToRun &FALSE
        call 'RosMem.VMemFree' D$IpTable | mov D$IpTable 0
        call 'RosMem.VMemFree' D$StatementsTable | mov D$StatementsTable 0
        call 'RosMem.VMemFree' D$StatementsTable2 | mov D$StatementsTable2 0
    End_If
    mov B$SourceHasChanged &TRUE

EndP
____________________________________________________________________________________________

Proc MainOnWm_Close:
    Arguments @Adressee

    call KillDebugger D$DebugDialogHandle
    On eax = &IDNO, ExitP
    On B$OnDialogEdition = &TRUE, call CloseDialogEdition
    call SourceSafetyCheck
    On eax = &IDCANCEL, ExitP
    If D$CfgData.SaveMainPosFlag = &TRUE
        call 'USER32.ShowWindow' D@Adressee, &SW_RESTORE
        call 'USER32.GetWindowRect' D@Adressee, CfgData.WindowX
        mov eax D$CfgData.WindowX | sub D$CfgData.WindowW eax
        mov eax D$CfgData.WindowY | sub D$CfgData.WindowH eax
        call UpdateRegistry ConfigFilePath
    End_If

    On B$ToolBarChange = &TRUE, call SaveToolBar

    call LeftButtonUp                            ; ensure no confined mouse
    call CloseHelp
    On D$EditedDialogHandle <> 0, call 'User32.DestroyWindow' D$EditedDialogHandle
    On D$DialogEditorHandle <> 0 call 'User32.EndDialog' D$DialogEditorHandle
    call 'USER32.DestroyWindow' D@Adressee

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

Proc MainToolBar_OnNotify:
    Arguments @Adressee, @wParam, @lParam
    Uses ecx, edx, ebx, esi

    call KillCompletionList
    ; ebx > NMHDR // eax > hwndFrom.
    mov ebx D@lParam, eax D$ebx+TOOLTIPTEXT_NMHDR_hwndFrom
    ; ToolBar Messages:
    .If D$ebx+TOOLTIPTEXT_NMHDR_code = &TTN_NEEDTEXT
        mov eax D$ebx+TOOLTIPTEXT_NMHDR_idfrom
        ; Pointing with esi to the Buttons List IDs:
        lea esi D$ToolBarButtons+4
        mov ecx 0
        While D$esi <> eax
            add esi 20 | inc ecx | On ecx > TOOLBUTTONS_NUMBER, ExitP
        End_While
        mov eax D$PointersToToolTipsStrings+ecx*4
        mov D$ebx+TOOLTIPTEXT_lpszText eax
    .Else_If D$ebx+TOOLTIPTEXT_NMHDR_code = &TBN_QUERYINSERT ; May be inserted ?
        mov eax &TRUE   ; > yes for all.
    .Else_If D$ebx+TOOLTIPTEXT_NMHDR_code = &TBN_QUERYDELETE ; May be deleted?
        mov eax &TRUE
    .Else_If D$ebx+TOOLTIPTEXT_NMHDR_code = &TBN_FIRST  ; = &TBN_GETBUTTONINFO (missing?)
        mov ecx D$ebx+TB_NOTIFY_Item, edx ecx
        If ecx a TOOLBUTTONS_NUMBER
            xor eax eax | ExitP
        End_If
        lea ecx D$ecx*4+ecx | shl ecx 2                 ; ecx = ecx * 20 >>>
        add ecx ToolBarButtons                          ; Pointer to whished Button Data
        move D$ebx+TB_NOTIFY_TBBUTTON_iBitmap D$ecx
        move D$ebx+TB_NOTIFY_TBBUTTON_idCommand  D$ecx+4
        move D$ebx+TB_NOTIFY_TBBUTTON_fsState D$ecx+8
        move D$ebx+TB_NOTIFY_TBBUTTON_dwData D$ecx+12
        move D$ebx+TB_NOTIFY_TBBUTTON_iString D$ecx+16
        mov edi D$ebx+TB_NOTIFY_TextPtr
        mov edx D$ebx+TB_NOTIFY_Item | shl edx 2        ; Displacement to pointers
        mov eax PointersToToolTipsStrings | add eax edx ; Pointer
        mov esi D$eax                                   ; Source
        mov ecx 0-1                                     ; Counter for Non-zero-ended text
        Do
            lodsb | stosb | inc ecx
        Loop_Until al = 0
        mov D$ebx+TB_NOTIFY_CharCount ecx               ; Lenght of String    (+36)
        mov eax &TRUE

    .Else_If D$ebx+TOOLTIPTEXT_NMHDR_code = &TBN_TOOLBARCHANGE
        mov B$ToolBarChange &TRUE                       ; For Saving at Exit if TRUE.

        ; Next instruction of no use usually, but, under some unknown circumstances
        ; the Buttons Size may be changed (Win98 without IE). So, as it can't hurt:
        call 'USER32.SendMessageA' D$ToolBarHandle, &TB_SETBUTTONSIZE, 0, 014_0014

    .Else_If D$ebx+TOOLTIPTEXT_NMHDR_code = &TBN_RESET
        call 'USER32.SendMessageA' D$ToolBarHandle, &TB_SAVERESTORE, &FALSE, TOOLBAR_REGISTRY        ; FALSE > restore

    .Else_If D$ebx+TOOLTIPTEXT_NMHDR_code = &TBN_CUSTHELP
        call 'USER32.MessageBoxA' D$hwnd, HelpToolBar, HelpToolBarTitle, &MB_OK__&MB_SYSTEMMODAL
    .End_If


EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

Proc Main_OnWmPaint:
    Arguments @Adressee, @wParam, @lParam

    .If D$SrcEditor.SourceStart <> 0
        call PrintTextPos
        mov eax D@Adressee
        If eax = D$SrcEditor.EditWindowHandle
            call PrintColorText D$SrcEditor.EditWindowHandle
        Else_If eax = D$SrcEditor.BpWindowHandle
            call PrintBp D$SrcEditor.BpWindowHandle
        End_If

        If B$MovingBlock = &TRUE
            call SetBlock
            call AskForRedraw
        End_If

        call StatusBar
        mov B$RedrawFlag &FALSE
    .End_If

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

Proc Main_OnWmChar:
    Arguments @Adressee, @KeyCode

    If B$RedrawFlag = &FALSE
        mov B$RedrawFlag &TRUE
        call ProcessEditorCharInput D@KeyCode | or B$SourceHasChanged al
        call AskForRedraw
        call NotReadyToRun
    End_If

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

;;
   Note from Betov: This 'WM_IME_CHAR' case and according Routine have been implemented
   by Liang Xianning. I am pretty sure that holding unicode oriental KeyBoards input
   can *not* be done this way for many reasons (what if one byte inside the unicode
   string is equal to Quote, Double-Quote,... and other critical Bytes values? What of
   BackSpace upon such a String, and so on. Also, all of the innumerous RosAsm Routines
   that perform any action on Source Text should be re-written too... What i would
   clearly refuse 'for many reasons...' too).

   The only solution i can imagine for inputing Oriental Unicode Strings would be to
   write an external little tool (a simple EditControl + a simple Routine to save the
   String Data in U$ RosAsm Format -in hexaDecimal Numbers- to be pasted in the Source
   Data through the ClipBoard. Very easy to do, but i can't do it. (I can't see any
   Oriental Char on my PC...).

   Another thing is that fully holding Oriental Char *inside* an Asm Source Editor
   does not make much sense, as the source would then be turned of no use for all other
   programmers. Do i write in french??? Oh yes,... Sometimes, when i am ashamed... :))
;;

Proc Main_OnWmImeChar:
    Arguments @Adressee, @KeyCode

    If B$RedrawFlag = &FALSE
        call KillDebugger D$DebugDialogHandle | On eax = &IDNO, ExitP
        mov B$RedrawFlag &TRUE
        mov eax D@KeyCode
        call InsertDoubleByte
        call AskForRedraw
        call NotReadyToRun
    End_If

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________
; https://learn.microsoft.com/en-us/windows/win32/inputdev/wm-xbuttondown
Proc Main_OnWmXBtnDown:
    Arguments @Adressee, @fwButton

    If D@fwButton = &XBUTTON1
        mov D$BlockInside &FALSE
        call RestoreRealSource
        call BackClick
        call SetPartialEditionFromPos
    Else_If D@fwButton = &XBUTTON2
        mov D$BlockInside &FALSE
        call RestoreRealSource
        call ForwardClick
        call SetPartialEditionFromPos
    Else
    End_If

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

Proc Main_OnWmSetCursor:
    Arguments @Adressee, @hCurWindow

    mov eax D@hCurWindow
    If_And eax = D$SrcEditor.StatusBarHandle, D$TitleWindowHandle = 0
        call ShowTitles
    End_If

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

Proc Main_OnWmMouseMove:
    Arguments @Adressee, @MouseXPos, @MouseYPos

    call SetBlock
    If_And B$FirstBlockDraw = &FALSE, B$BlockRedraw = &TRUE
        call AskForRedrawNow
    End_If

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

Proc Main_OnWmLBtnDown:
    Arguments @Adressee, @MouseXPos, @MouseYPos

    mov B$ShiftBlockInside &FALSE
    call KillCompletionList
    If D$CfgData.BlinkingCaretWanted = &TRUE
        call ResetBlinkCursor D$hwnd
    End_If
    mov D$BlockInside &FALSE
    ;mov eax D@Adressee
    call LeftButton D@Adressee
    call AskForRedrawNow
    mov D$NextSearchPos 0
    mov B$UserHaveClickDown &TRUE

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

Proc Main_OnWmLBtnUp:
    Arguments @Adressee, @MouseXPos, @MouseYPos

    If D$CfgData.BlinkingCaretWanted = &TRUE
        call ResetBlinkCursor D$hwnd
    End_If

    If B$FirstBlockDraw = &TRUE
        mov D$BlockInside &FALSE
    End_If

    call LeftButtonUp
    mov B$UserHaveClickDown &FALSE
    call AskForRedrawNow

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

Proc Main_OnWmRBtnUp:
    Arguments @Adressee, @MouseXPos, @MouseYPos

    call KillCompletionList
    If D$CfgData.BlinkingCaretWanted = &TRUE
        call ResetBlinkCursor D$hwnd
    End_If
    call RestoreRealSource
    call RightClick
    call SetPartialEditionFromPos

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

Proc Main_OnWmLBtnDblClick:
    Arguments @Adressee, @MouseXPos, @MouseYPos

    mov B$ShiftBlockInside &FALSE
    call KillCompletionList
    If D$CfgData.BlinkingCaretWanted = &TRUE
        call ResetBlinkCursor D$hwnd
    End_If
    call RestoreRealSource
    call DoubleClick
    call SetPartialEditionFromPos

EndP

____________________________________________________________________________________________
____________________________________________________________________________________________

;;
    https://learn.microsoft.com/en-us/windows/win32/inputdev/about-keyboard-input#keystroke-message-flags
    https://learn.microsoft.com/en-us/windows/win32/inputdev/wm-keydown
    https://learn.microsoft.com/en-us/windows/win32/inputdev/virtual-key-codes

case WM_KEYDOWN:
case WM_KEYUP:
case WM_SYSKEYDOWN:
case WM_SYSKEYUP:
{
    WORD vkCode = LOWORD(wParam);                                 // virtual-key code
    
    WORD keyFlags = HIWORD(lParam);

    WORD scanCode = LOBYTE(keyFlags);                             // scan code
    BOOL isExtendedKey = (keyFlags & KF_EXTENDED) == KF_EXTENDED; // extended-key flag, 1 if scancode has 0xE0 prefix
    
    if (isExtendedKey)
        scanCode = MAKEWORD(scanCode, 0xE0);

    BOOL wasKeyDown = (keyFlags & KF_REPEAT) == KF_REPEAT;        // previous key-state flag, 1 on autorepeat
    WORD repeatCount = LOWORD(lParam);                            // repeat count, > 0 if several keydown messages was combined into one message

    BOOL isKeyReleased = (keyFlags & KF_UP) == KF_UP;             // transition-state flag, 1 on keyup

    // if we want to distinguish these keys:
    switch (vkCode)
    {
    case VK_SHIFT:   // converts to VK_LSHIFT or VK_RSHIFT
    case VK_CONTROL: // converts to VK_LCONTROL or VK_RCONTROL
    case VK_MENU:    // converts to VK_LMENU or VK_RMENU
        vkCode = LOWORD(MapVirtualKeyW(scanCode, MAPVK_VSC_TO_VK_EX));
        break;
    }

    // ...
}
break;
;;

Proc MainOn_WmKeyDown:
    Arguments @Adressee, @vkCode

    .If B$SourceReady = &TRUE
        mov eax D@vkCode | mov B$KeyStateTable+eax 1
        call KeyMessage ; CharMessage
        If D$CfgData.BlinkingCaretWanted = &TRUE
            call ResetBlinkCursor D$hwnd
        End_If
        If B$KeyHasModifedSource = &TRUE
            mov B$SourceHasChanged &TRUE
            call AskForRedraw
            call NotReadyToRun
           ; Else_If B$KeyHasMovedCaret = &TRUE
           ;     call AskForRedraw
        End_If
    .Else_If D@vkCode = &VK_F1
        call RosAsmHelp
    .Else_If D@vkCode = &VK_F2
        call F2Help
    .End_If

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

Proc Compile:

    .If D$UnusedCodeAndDataDialogHandle = &FALSE
        If_Or B$Compiling = &TRUE, D$IsDebugging = &TRUE
            ExitP
        End_If
    .Else
        mov D$ShowStats &FALSE
    .End_If

    mov B$RecompileWanted &FALSE, B$Compiling &TRUE
    call RestoreRealSource

    On D$UnusedCodeAndDataDialogHandle <> 0, call ReInitUnusedDialog

    call AsmMain; | Ros_ClearStack;mov D$OldStackPointer 0

    If B$CompileErrorHappend = &FALSE
        mov B$ReadyToRun &TRUE, B$SourceHasChanged &FALSE
    End_If

    call SetPartialEditionFromPos
    call AskForRedraw

    mov B$Compiling &FALSE | call ResetKeys

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________
;;
    CompileAndDebug (Older Run function)

    Assembles the current source (if needed) and launches the debugger.
    Handles cleanup of compilation dialogs and state flags.

    Behavior:
      1. Closes any open 'UnusedCodeAndData' dialog
      2. Compiles via AsmMain if source changed
      3. Starts debugger if no errors occur

    Flags Modified:
      B$Compiling, B$ReadyToRun, B$SourceHasChanged
;;

Proc CompileAndDebug:
    Uses ecx, edx

    If D$UnusedCodeAndDataDialogHandle <> &FALSE
      ; 'UnusedCodeAndDataDialogCallBack'
        call 'USER32.EndDialog' D$UnusedCodeAndDataDialogHandle, 0
        mov D$UnusedCodeAndDataDialogHandle 0
        mov B$Compiling &FALSE, B$UnusedSymbolsDialogWanted &FALSE, B$ShowStats &FALSE
        mov B$UnusedSymbolsDialogWanted &FALSE
    End_If

    If_Or B$Compiling = &TRUE, D$IsDebugging = &TRUE
        ExitP
    End_If

    mov B$ShowStats &FALSE, B$Compiling &TRUE, B$RecompileWanted &FALSE
    call RestoreRealSource
    If B$ReadyToRun = &FALSE
        mov B$ShowStats &FALSE
        call AsmMain;; | Ros_ClearStack
        mov D$UnusedSymbolsDialogWanted &FALSE
        On B$CompileErrorHappend = &FALSE, mov B$ReadyToRun &TRUE
    End_If

    call SetPartialEditionFromPos
    If B$CompileErrorHappend = &FALSE
        mov B$SourceHasChanged &FALSE
        call Debugger
    End_If

    mov B$Compiling &FALSE | call ResetKeys

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

Proc Optimize:

    mov B$AlignFound &FALSE
    If D$UnusedCodeAndDataDialogHandle <> &FALSE
        ; 'UnusedCodeAndDataDialogCallBack'
        call 'USER32.EndDialog' D$UnusedCodeAndDataDialogHandle, 0
        mov D$UnusedCodeAndDataDialogHandle 0
        mov B$Compiling &FALSE, B$UnusedSymbolsDialogWanted &FALSE, B$ShowStats &FALSE
    End_If

    If B$ReadyToRun = &FALSE
        mov D$ShowStats &FALSE
        call Compile
    End_If

    .If B$ReadyToRun = &TRUE
        If B$AlignFound = &TRUE
            call 'USER32.MessageBoxA' &NULL, NoptimizeMessage, NoptimizeTitle, &MB_SYSTEMMODAL
        Else
            mov B$ShortenJumpsWanted &TRUE
            mov D$ShowStats &TRUE
            call Compile
            mov B$ShortenJumpsWanted &FALSE
        End_If
    .End_If

EndP

[NoptimizeTitle: 'Optimizer', 0
 NoptimizeMessage: "The Assembler can not yet optimize the Jump Sizes  
 on a Source making use of the Align Statement:
 
 The Alignments would be broken.", 0]
____________________________________________________________________________________________
____________________________________________________________________________________________

;;
[VScroll:
 VScroll.cbSize: D$ len
 VScroll.fMask: D$ &SIF_ALL__&SIF_DISABLENOSCROLL ; = &SIF_PAGE+&SIF_POS+&SIF_RANGE // &SIF_DISABLENOSCROLL
 VScroll.nMin: D$ 1
 VScroll.nMax: D$ 0
 VScroll.nPage: D$ 0
 VScroll.nPos: D$ 0
 VScroll.nTrackPos: D$ 0]
;;

Proc ScrollBarProc:
    Arguments @Adressee, @Message, @wParam, @lParam
    Structure @VScroll 28, @VScroll.cbSizeDis 0, @VScroll.fMaskDis 4, @VScroll.nMinDis 8, @VScroll.nMaxDis 12,
                           @VScroll.nPageDis 16, @VScroll.nPosDis 20, @VScroll.nTrackPosDis 24

;    call 'RosMem.FastZeroMem' D@VScroll, Size_Of_SCROLLINFO


    On B$SourceReady = &FALSE, jmp L8>>

    pushad

    ...If D@Message = &WM_VSCROLL
        call KillCompletionList

        call 'USER32.IsMenu' D$FloatHandle
        ..If eax = &FALSE
            .If W@wParam = &SB_THUMBTRACK
                If D$TotalNumberOfLines < 0FFFF
                    HIWORD D@wParam
                Else
                    call 'RosMem.FastZeroMem' D@VScroll, Size_Of_SCROLLINFO
                    mov D@VScroll.cbSizeDis Size_Of_SCROLLINFO
                    mov D@VScroll.fMaskDis &SIF_ALL__&SIF_DISABLENOSCROLL
                    mov D@VScroll.nMinDis 1
                    call 'USER32.GetScrollInfo' D$SrcEditor.ScrollWindowHandle, &SB_VERT, D@VScroll
                    mov eax D@VScroll.nTrackPosDis
                End_If
                call RePosFromScroll eax

            .Else_If W@wParam = &SB_LINEDOWN    ; SB > ScrollBar.
                call DownOneLine SrcEditor.UpperLine, D$SrcEditor.SourceEnd, D$SrcEditor.LinesPerPage

            .Else_If W@wParam = &SB_LINEUP
                call UpOneLine SrcEditor.UpperLine, D$SrcEditor.SourceStart

            .Else_If W@wParam = &SB_PAGEDOWN
                mov ecx D$SrcEditor.LinesPerPage
                Do
                    call DownOneLine SrcEditor.UpperLine, D$SrcEditor.SourceEnd, D$SrcEditor.LinesPerPage
                    dec ecx
                Loop_Until ecx = 0

            .Else_If W@wParam = &SB_PAGEUP
                mov ecx D$SrcEditor.LinesPerPage
                Do
                    call UpOneLine SrcEditor.UpperLine, D$SrcEditor.SourceStart
                    dec ecx
                Loop_Until ecx = 0
            .End_If
            call AskForRedraw
        ..End_If

        popad | mov eax &FALSE | ExitP

     ...End_If

     On D$TitleWindowHandle > 0, call KillTitleTab

    popad
L8: call 'User32.DefWindowProcA' D@Adressee D@Message D@wParam D@lParam
EndP

____________________________________________________________________________________________
____________________________________________________________________________________________

;;
    SourceSafetyCheck

        This function verifies if the source code has been modified since last save/compile,
        and prompts the user to confirm whether to proceed with compilation. Acts as a safeguard
        against accidental loss of unsaved changes.

    Parameters:
        @hwnd(in) - Handle to the parent window for message box display

    Return Values:
        &IDYES    - User chose to save/compile (changes were processed)
        &IDNO     - No unsaved changes detected or user chose to continue without saving
        &IDCANCEL - User aborted the operation or compile error occurred

    Behavior:
        1. Skips check if no source is loaded (SrcEditor.SourceStart = 0)
        2. Only activates if both:
           - Security is enabled (CfgData.SecurityWanted = TRUE)
           - Source has changed (SourceHasChanged = TRUE)
        3. When triggered:
           - Shows Yes/No/Cancel dialog
           - If Yes: Restores source, compiles, and updates flags
           - If Cancel: Preserves edit position for user review

    Example Usage:
        call SourceSafetyCheck D$hwnd
        cmp eax &IDCANCEL
        je @UserAbortedCompilation

    Configuration:
        Controlled by D$CfgData.SecurityWanted - Set to FALSE to disable all warnings
        B$SourceHasChanged - Automatically managed by editor

    Notes:
        - Uses Windows API MessageBoxA for compatibility
        - Maintains ReadyToRun/SourceHasChanged flags
        - Preserves error state via CompileErrorHappend
;;

[QuitTitle: 'Sure?', 0
QuitMessage: 'Source has changed. Save/Compile now?', 0]
; former "security"

Proc SourceSafetyCheck:
    Uses ecx, edx

    mov eax &IDNO
    ..If_And D$SrcEditor.SourceStart <> 0, D$CfgData.SecurityWanted = &TRUE, B$SourceHasChanged = &TRUE
        call 'user32.MessageBoxA' D$hwnd, QuitMessage, QuitTitle, &MB_YESNOCANCEL
        .If eax = &IDYES
            call RestoreRealSource
            call AsmMain; | Ros_ClearStack
            If B$CompileErrorHappend = &FALSE
                mov B$ReadyToRun &TRUE, B$SourceHasChanged &FALSE, eax &IDNO
            Else
                call SetPartialEditionFromPos
                mov eax &IDCANCEL
            End_If
        .End_if
    ..End_If

EndP
____________________________________________________________________________________________

____________________________________________________________________________________________

[SimulatedBlock: ?]

Proc SimulateBlockForBackIndent:
    push esi
        mov esi D$SrcEditor.CurrentWritingPos
        While B$esi-1 <> LF | dec esi | End_While
        mov D$BlockStartTextPtr esi

        mov esi D$SrcEditor.CurrentWritingPos
        While B$esi <> CR | inc esi | End_While | dec esi
        mov D$BlockEndTextPtr esi

        mov B$OldBlockInside &TRUE, B$SimulatedBlock &TRUE
    pop esi

EndP

[BlockIndent: ?]

IsItBlockIndent:
    mov B$BlockIndent &FALSE

  ; Verify that the Block includes a start of Line (accept non included Labels):
    mov esi D$BlockStartTextPtr
    While B$esi <> LF
        dec esi
        If B$esi = ':'
            jmp L2>
        Else_If B$esi > ' '
            jmp L9>>
        End_If
    End_While

  ; Verify that the Block is not empty:
L2: mov esi D$BlockStartTextPtr
    While esi < D$BlockEndTextPtr
        On B$esi > ' ', jmp L2>
        inc esi
    End_While
    jmp L9>>

  ; Verify that the last selected line is complete (does not stop before CRLF):
L2: mov esi D$BlockEndTextPtr

    While W$esi+1 <> CRLF
        On esi < D$BlockStartTextPtr, jmp L9>>
        dec esi
    EndWhile

  ; OK, Block holds a full Lines content.  ; 'InsertSource'
  ; Insert or retrieve as many Tab as Lines (but preserve Labels):
L2: On B$KeyStateTable+&VK_SHIFT = &TRUE, jmp RetrieveBlockIndent

L2: mov esi D$BlockStartTextPtr, B$FirstBlockLine &TRUE

    ..While esi < D$BlockEndTextPtr
      ; Go to Start of Line:
        mov ebx esi | While B$ebx <> LF | dec ebx | End_While
      ; Go to Start of first member, and save in eax:
        While B$ebx <= ' ' | inc ebx | End_While
        mov eax ebx
        .While B$ebx > ' '
            inc ebx
            If B$ebx = ':'
                inc ebx
                While B$ebx <= ' '
                    inc ebx | On B$ebx = CR, jmp L8>>
                End_While
          ; New Start of first memeber if first one was a label:
            mov eax ebx
            End_If
        .End_While
      ; eax > real first member to move. Adjust Block Start if necessary:
        If B$FirstBlockLine = &TRUE
            mov D$BlockStartTextPtr eax
            mov B$FirstBlockLine &FALSE
        End_If
        push eax, D$SrcEditor.SourceLen
            call SetCaret SrcEditor, eax | dec D$SrcEditor.CaretRow | move D$SrcEditor.PhysicalCaretRow D$SrcEditor.CaretRow
            call InsertSourceOnBlockIndent Tab
        pop ecx, esi
        ; Next Line:
        While B$esi <> CR | inc esi | End_While | inc esi
        mov eax D$SrcEditor.SourceLen | sub eax ecx | add D$BlockEndTextPtr eax
    ..End_While

    mov eax D$BlockStartTextPtr
    While B$eax = ' ' | inc eax | End_While
    mov D$BlockStartTextPtr eax

    call SetCaret SrcEditor, D$BlockEndTextPtr | mov B$SrcEditor.RightScroll 0

  ; 'KeyMessage'
  ;  move D$ShiftBlockCol D$CaretRow
  ;  move D$ShiftBlockLine D$CaretLine
  ;  move D$PhysicalCaretRow D$CaretRow
  ;  mov D$CaretEndOfLine &TRUE
  ;  call KeyMessage

L8: mov B$BlockIndent &TRUE, D$BlockInside &TRUE
L9: ret


[FirstBlockLine: ?    NewCaretBlockPos: ?]

RetrieveBlockIndent:
    mov B$BlockIndent &TRUE, D$NewCaretBlockPos 0
  ; Are there enough free Spaces to be deleted on each Line? If not, abort:
    mov esi D$BlockStartTextPtr
    ..While esi < D$BlockEndTextPtr
      ; Go to Start of Line:
        mov ebx esi | While B$ebx <> LF | dec ebx | End_While
      ; Go to Start of first member, and save in eax:
        While B$ebx <= ' ' | inc ebx | End_While
        mov eax ebx
      ; If Label, jmp over it:
        .While B$ebx > ' '
            inc ebx
            If B$ebx = ':'
                inc ebx
                While B$ebx <= ' '
                    inc ebx | On B$ebx = CR, jmp L8>>
                End_While
              ; New Start of first memeber if first one was a label:
                mov eax ebx
            End_If
        .End_While

      ; eax > now real first member to move. Are there enough Spaces in front of it?
        push eax
            mov ecx D$CfgData.TabSpacesSize
L0:         dec eax
            If B$eax <> ' '
                pop eax | jmp L8>>
            End_If
            loop L0<
        pop esi
      ; OK, enough spaces > Next Line:
        While B$esi <> CR | inc esi | End_While | inc esi
    ..End_While

  ; OK, enough Spaces on each Line > Delete:
    mov esi D$BlockStartTextPtr, B$FirstBlockLine &TRUE
    ..While esi < D$BlockEndTextPtr
      ; Go to Start of Line:
        mov ebx esi | While B$ebx <> LF | dec ebx | End_While
      ; Go to Start of first member, and save in eax:
        While B$ebx <= ' ' | inc ebx | End_While
        mov eax ebx
        .While B$ebx > ' '
            inc ebx
            If B$ebx = ':'
                inc ebx
                While B$ebx <= ' '
                    inc ebx | On B$ebx = CR, jmp L8>>
                End_While
              ; New Start of first member if first one was a label:
                mov eax ebx
            End_If
        .End_While
      ; eax > real first member to move:
        On D$NewCaretBlockPos = 0, mov D$NewCaretBlockPos eax

        If B$FirstBlockLine = &TRUE
            mov D$BlockStartTextPtr eax, B$FirstBlockLine &FALSE
        End_If
        push eax, D$SrcEditor.SourceLen
            call SetCaret SrcEditor, eax | dec D$SrcEditor.CaretRow | move D$SrcEditor.PhysicalCaretRow D$SrcEditor.CaretRow
            mov ecx D$CfgData.TabSpacesSize
L0:         push ecx
                mov al Tab | call BackSpace | dec D$BlockEndTextPtr
            pop ecx | loop L0<
        pop ecx, esi
      ; Next Line:
        sub esi D$CfgData.TabSpacesSize
        While B$esi <> CR | inc esi | End_While | inc esi
    ..End_While

    mov eax D$CfgData.TabSpacesSize | sub D$BlockStartTextPtr eax
    mov eax D$NewCaretBlockPos | sub eax D$CfgData.TabSpacesSize | dec eax | call SetCaret SrcEditor, eax

   ; move D$ShiftBlockCol D$CaretRow
   ; move D$ShiftBlockLine D$CaretLine
   ; move D$PhysicalCaretRow D$CaretRow
   ; mov D$CaretEndOfLine &FALSE

L8: mov B$BlockIndent &TRUE, D$BlockInside &TRUE
L9: ret

_____________________________________________________________________________________________

[MAX_KEYS 256]
[ShiftDown: ?    ShiftBlockCol: ?    ShiftBlockLine: ?]
;[Keys: B$ ? #(MAX_KEYS)];0100]
[KeyStateTable: B$ 0 #(MAX_KEYS)];0100]
[KeyHasModifedSource: ?   KeyHasMovedCaret: ?   SourceHasChanged: ?]

KeyMessage:
    On B$SourceReady = &FALSE, ret

    mov B$KeyHasModifedSource &FALSE, B$KeyHasMovedCaret &FALSE

    ..If D$BlockInside = &TRUE
        .If B$ShiftBlockInside = &TRUE
            If B$KeyStateTable+&VK_SHIFT = &TRUE
                move D$SrcEditor.CaretRow D$ShiftBlockCol
                move D$SrcEditor.CaretLine D$ShiftBlockLine
                move D$SrcEditor.PhysicalCaretRow D$SrcEditor.CaretRow
                mov D$SrcEditor.CaretEndOfLine &FALSE
            End_If
        .Else
            mov D$ShiftDown 0
        .End_If
    ..End_If

  ; Under some configurations, it appears that [Atl-Gr] (Right [Alt]), may generate
  ; a Key Down Message not followed by a Key Up message, for the Control Key... So:
    ...If B$KeyStateTable+&VK_MENU = &TRUE
        mov B$KeyStateTable+&VK_MENU &FALSE, B$KeyStateTable+&VK_CONTROL &FALSE

    ...Else_If B$KeyStateTable+&VK_CONTROL = &TRUE
        .If B$KeyStateTable+&VK_PGDN = &TRUE
            call FullDown | mov D$BlockInside &FALSE
            mov B$KeyHasMovedCaret &TRUE
            If B$KeyStateTable+&VK_SHIFT = &TRUE
                call AskForRedrawNow | jmp L1>>
            End_If

            On B$ShiftBlockInside = &TRUE, mov D$BlockInside &FALSE, B$ShiftBlockInside &FALSE

        .Else_If B$KeyStateTable+&VK_PGUP = &TRUE
            call FullUp | mov D$BlockInside &FALSE
            mov B$KeyHasMovedCaret &TRUE
            If B$KeyStateTable+&VK_SHIFT = &TRUE
                call AskForRedrawNow | jmp L1>>
            End_If

            On B$ShiftBlockInside = &TRUE, mov D$BlockInside &FALSE, B$ShiftBlockInside &FALSE

        .Else_If B$KeyStateTable+&VK_LEFT = &TRUE
            call StartOfWord | mov B$KeyHasMovedCaret &TRUE
            If B$KeyStateTable+&VK_SHIFT = &TRUE
                call AskForRedrawNow | jmp L1>>
            End_If

            On B$ShiftBlockInside = &TRUE, mov D$BlockInside &FALSE, B$ShiftBlockInside &FALSE
            mov B$KeyStateTable+&VK_LEFT &FALSE

        .Else_If B$KeyStateTable+&VK_RIGHT = &TRUE
            call EndOfWord | mov B$KeyHasMovedCaret &TRUE
            If B$KeyStateTable+&VK_SHIFT = &TRUE
                call AskForRedrawNow | jmp L1>>
            End_If

            On B$ShiftBlockInside = &TRUE, mov D$BlockInside &FALSE, B$ShiftBlockInside &FALSE
            mov B$KeyStateTable+&VK_RIGHT &FALSE

        .Else_If B$KeyStateTable+&VK_DOWN = &TRUE
            call DownOneLine SrcEditor.UpperLine, D$SrcEditor.SourceEnd, D$SrcEditor.LinesPerPage | mov B$KeyHasMovedCaret &TRUE
            If B$KeyStateTable+&VK_SHIFT = &TRUE
                call AskForRedrawNow | jmp L1>>
            End_If

            On B$ShiftBlockInside = &TRUE, mov D$BlockInside &FALSE, B$ShiftBlockInside &FALSE
            mov B$KeyStateTable+&VK_DOWN &FALSE

        .Else_If B$KeyStateTable+&VK_UP = &TRUE
            call UpOneLine SrcEditor.UpperLine, D$SrcEditor.SourceStart | mov B$KeyHasMovedCaret &TRUE
            If B$KeyStateTable+&VK_SHIFT = &TRUE
                call AskForRedrawNow | jmp L1>>
            End_If

            On B$ShiftBlockInside = &TRUE, mov D$BlockInside &FALSE, B$ShiftBlockInside &FALSE
            mov B$KeyStateTable+&VK_UP &FALSE

        .Else_If B$KeyStateTable+&VK_DELETE = &TRUE
            On D$DebugDialogHandle <> 0, ret
            call ControlD | mov B$KeyStateTable+&VK_DELETE &FALSE, B$KeyHasModifedSource &TRUE

        .Else_If B$KeyStateTable+&VK_INSERT = &TRUE
            On D$DebugDialogHandle <> 0, ret
            call ControlC D$hwnd, D$BlockStartTextPtr, D$BlockEndTextPtr, D$BlockInside
            mov B$KeyStateTable+&VK_INSERT &FALSE, B$KeyHasModifedSource &TRUE

        .Else_If B$KeyStateTable+&VK_BACK = &TRUE
            On D$DebugDialogHandle <> 0, ret
            call ControlX | mov B$KeyStateTable+&VK_BACK &FALSE, B$KeyHasModifedSource &TRUE
            mov B$RedrawFlag &TRUE
          ; This 'RedrawFlag' is to kill the next coming WM_CHAR holding
          ; ([Ctrl][Back] sends a char).

        .Else_If B$KeyStateTable+&VK_F4 = &TRUE
            call RestoreRealSource
                call SetCaret SrcEditor, D$SrcEditor.CurrentWritingPos
                mov eax 0, ebx D$SrcEditor.CaretLine | call MarginAction
            call SetPartialEditionFromPos
            mov B$KeyStateTable+&VK_F4 0

        .Else_If B$KeyStateTable+&VK_F5 = &TRUE

            mov B$KeyStateTable+&VK_F5 &FALSE
            On D$DebugDialogHandle <> 0, ret
            mov D$ShowStats &TRUE
            call Compile

        .Else_If B$KeyStateTable+&VK_F6 = &TRUE
            mov B$KeyStateTable+&VK_F6 &FALSE
            If D$DebugDialogHandle <> 0
                ret
            Else
                call CompileAndDebug
            End_If

        .Else
            On B$KeyStateTable+&VK_SHIFT = &TRUE, jmp L1>
            ;If B$KeyStateTable+&VK_SHIFT = &TRUE
             ;   mov eax eax
            ;End_If

        .End_If

    ...Else_If B$KeyStateTable+&VK_SHIFT = &TRUE
L1:     .If B$KeyStateTable+&VK_LEFT = &TRUE
            call SetPhysicalCaretRow
            On B$KeyStateTable+&VK_CONTROL = &FALSE, call KeyLeft
            If D$ShiftDown <> 0
                call SetShiftBlock
            Else
                mov D$BlockInside &FALSE
            End_If
            mov B$KeyHasMovedCaret &TRUE
            move D$SrcEditor.PhysicalCaretRow D$SrcEditor.CaretRow

        .Else_If B$KeyStateTable+&VK_RIGHT = &TRUE
            On B$KeyStateTable+&VK_CONTROL = &FALSE, call KeyRight
            If D$ShiftDown <> 0
                call SetShiftBlock
            Else
                mov D$BlockInside &FALSE
            End_If
            mov B$KeyHasMovedCaret &TRUE

        .Else_If B$KeyStateTable+&VK_UP = &TRUE
            On B$KeyStateTable+&VK_CONTROL = &FALSE, call KeyUp
            If D$ShiftDown <> 0
                call SetShiftBlock
            Else
                mov D$BlockInside &FALSE
            End_If
            mov B$KeyHasMovedCaret &TRUE

        .Else_If B$KeyStateTable+&VK_DOWN = &TRUE
            On B$KeyStateTable+&VK_CONTROL = &FALSE, call KeyDown
            If D$ShiftDown <> 0
                call SetShiftBlock
            Else
                mov D$BlockInside &FALSE
            End_If
            mov B$KeyHasMovedCaret &TRUE

        .Else_If B$KeyStateTable+&VK_PGUP = &TRUE
            On B$KeyStateTable+&VK_CONTROL = &FALSE, call OnlyOnePageUp
            If D$ShiftDown <> 0
                call SetShiftBlock
            Else
                mov D$BlockInside &FALSE
            End_If
            mov B$KeyHasMovedCaret &TRUE

        .Else_If B$KeyStateTable+&VK_PGDN = &TRUE
            On B$KeyStateTable+&VK_CONTROL = &FALSE, call OnlyOnePageDown
            If D$ShiftDown <> 0
                call SetShiftBlock
            Else
                mov D$BlockInside &FALSE
            End_If
            mov B$KeyHasMovedCaret &TRUE

        .Else_If B$KeyStateTable+&VK_HOME = &TRUE
            call StartOfLine
            If D$ShiftDown <> 0
                call SetShiftBlock
            Else
                mov D$BlockInside &FALSE
            End_If
            mov B$KeyHasMovedCaret &TRUE

        .Else_If B$KeyStateTable+&VK_END = &TRUE
            call EndOfLine
            If D$ShiftDown <> 0
                call SetShiftBlock
            Else
                mov D$BlockInside &FALSE
            End_If
            mov B$KeyHasMovedCaret &TRUE

        .Else_If B$KeyStateTable+&VK_INSERT = &TRUE
            On D$DebugDialogHandle <> 0, ret
            call ControlV | mov B$KeyStateTable+&VK_INSERT &FALSE, B$KeyHasModifedSource &TRUE

        .Else_If B$KeyStateTable+&VK_DELETE = &TRUE
            On D$DebugDialogHandle <> 0, ret
            call ControlX | mov B$KeyStateTable+&VK_DELETE &FALSE, B$KeyHasModifedSource &TRUE

        .Else_If B$KeyStateTable+&VK_F4 = &TRUE
            call RestoreRealSource
            call SetCaret SrcEditor, D$SrcEditor.CurrentWritingPos
            mov eax 0, ebx D$SrcEditor.CaretLine
            call MarginAction
            call SetPartialEditionFromPos
            mov B$KeyStateTable+&VK_F4 0

        .Else_If B$KeyStateTable+&VK_F5 = &TRUE

            mov B$KeyStateTable+&VK_F5 &FALSE
            On D$DebugDialogHandle <> 0, ret
            mov D$ShowStats &TRUE
            call Compile

        .Else_If B$KeyStateTable+&VK_F6 = &TRUE
            mov B$KeyStateTable+&VK_F6 &FALSE
            If D$DebugDialogHandle <> 0
                ret
            Else
                call CompileAndDebug
            End_If


        .Else
            If D$BlockInside = &FALSE
                move D$ShiftDown D$SrcEditor.CurrentWritingPos | ret
           ; Else
           ;     mov D$BlockInside &FALSE | call AskForRedraw | ret
            End_If

        .End_If

    ...Else
        ..If eax = &VK_PGDN
            call OnlyOnePageDown | mov D$BlockInside &FALSE

        ..Else_If eax = &VK_PGUP
            call OnlyOnePageUp | mov D$BlockInside &FALSE

        ..Else_If eax = &VK_DOWN
            If D$CompletionListHandle <> 0
                mov B$KeyStateTable+eax 0
                call ToCompletionList &VK_DOWN
              ; To save from downward 'KeyHasMovedCaret' Flag modification:
                ret
            Else
                call KeyDown | mov D$BlockInside &FALSE
            End_If

        ..Else_If eax = &VK_UP
            If D$CompletionListHandle <> 0
                mov B$KeyStateTable+eax 0
                call ToCompletionList &VK_UP
              ; To save from downward 'KeyHasMovedCaret' Flag modification:
                ret
            Else
                call KeyUp | mov D$BlockInside &FALSE
            End_If

        ..Else_If eax = &VK_LEFT
            call KeyLeft | mov D$BlockInside &FALSE

        ..Else_If eax = &VK_RIGHT
            call KeyRight | mov D$BlockInside &FALSE

        ..Else_If eax = &VK_INSERT
            call KeyInsert | mov D$BlockInside &FALSE

        ..Else_If eax = &VK_DELETE
            .If D$DebugDialogHandle <> 0
                mov B$KeyStateTable+eax 0
                call KillDebugger D$DebugDialogHandle | On eax = &IDNO, ret
            .End_If
            call KeyDelete | mov D$BlockInside &FALSE, B$KeyHasModifedSource &TRUE

        ..Else_If eax = &VK_END
            call EndOfLine | mov D$BlockInside &FALSE

        ..Else_If eax = &VK_HOME
            call StartOfLine | mov D$BlockInside &FALSE

        ..Else_If eax = &VK_ESCAPE
            If D$CompletionListHandle <> 0
                call 'USER32.SendMessageA' D$CompletionListHandle, &WM_COMMAND, &IDCANCEL, 0
                mov B$KeyStateTable+&VK_ESCAPE &FALSE | ret
            End_If

        ..Else_If eax = &VK_F1
            call RosAsmHelp | mov B$KeyStateTable+&VK_F1 &FALSE

        ..Else_If eax = &VK_F2
            call F2Help | mov B$KeyStateTable+&VK_F2 &FALSE

        ..Else_If eax = &VK_F3
            call RestoreRealSource
            call StringSearch
            call SetPartialEditionFromPos
            mov B$KeyStateTable+&VK_F3 0

        ..Else_If eax = &VK_F4  ; BpMenu / SetBreakPoint / DeleteBreakpoint
            call RestoreRealSource
                call SetCaret SrcEditor, D$SrcEditor.CurrentWritingPos
                mov eax 0, ebx D$SrcEditor.CaretLine | call MarginAction
            call SetPartialEditionFromPos
            mov B$KeyStateTable+&VK_F4 0

        ..Else_If eax = &VK_F5
            mov B$KeyStateTable+&VK_F5 &FALSE
            mov D$ShowStats &TRUE
            call Compile

        ..Else_If eax = &VK_F6
            mov B$KeyStateTable+&VK_F6 &FALSE

            If D$DebugDialogHandle <> 0
                ret
            Else
                call CompileAndDebug
            End_If

        ..Else_If eax = &VK_F8
            If D$DebugDialogHandle <> 0
                mov B$KeyStateTable+&VK_F2 &FALSE
                call KillDebugger D$DebugDialogHandle | On eax = &IDNO, ret
            End_If
            call DrawOneLine

        ..Else_If eax = &VK_F9
            mov B$KeyStateTable+eax 0
            ;mov eax D$BreakPointsTables | int3
            ret
;;
; Problem if someone want to implement a Key doinf the same job as Right-Click:
; How to get back after Editor moves?

            call KillCompletionList
  
            call RowToX D$CaretRow, D$FontWidth | mov D$MousePosY eax
            call LineToY D$CaretLine, D$FontHeight | mov D$MousePosY eax
            call 'USER32.SetCursorPos' D$MousePosX, D$MousePosY

            call RestoreRealSource
                call RightClick
            call SetPartialEditionFromPos
            mov B$keys+&VK_F9 &FALSE
;;
        ..Else_If eax = &VK_F11
            call SavePosOnF11

        ..Else_If eax = &VK_F12
            call SetPosOnF12

        ..Else
            mov B$KeyStateTable+eax 0 | ret

        ..End_If
      ; Necessity for clearing by hand because, with lengthy case (like upper 'StringSearch'),
      ; the OS clear the remaining Messages (here WM_KEYUP!!!) for the Message Flow.
       ; pop eax | mov B$Keys+eax 0
        mov B$KeyHasMovedCaret &TRUE

    ...End_If


    On B$KeyHasMovedCaret = &TRUE, call KillCompletionList
ret
____________________________________________________________________________________________

Proc ResetKeys:

    call 'RosMem.FastZeroMem' KeyStateTable, MAX_KEYS

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

Proc EnableMenuItens:
    Arguments @hMnu

   ; call 'USER32.EnableMenuItem' D@hMnu, M00_Profile, &MF_GRAYED

    .If B$SourceReady = &FALSE
        call 'USER32.EnableMenuItem' D@hMnu, M00_Tree, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Paste_at_Pos, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Change_Compile_Name, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Replace_Source_Only, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Save_Source_Only, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Output, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Print, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Find, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Replace, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Replace, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Undo, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Redo, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Copy, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Paste, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Delete, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Cut, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Compile, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Run, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Import, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Export, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_GUIDs, &MF_GRAYED

    .Else
        call 'USER32.EnableMenuItem' D@hMnu, M00_Tree, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Paste_at_Pos, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Change_Compile_Name, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Replace_Source_Only, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Save_Source_Only, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Output, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Print, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Find, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Replace, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Replace, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Undo, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Redo, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Copy, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Paste, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Delete, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Cut, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Compile, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Run, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Import, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Export, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_GUIDs, &MF_ENABLED

    .End_If

    If D$SavingExtension = '.SYS'
        call 'USER32.EnableMenuItem' D@hMnu, M00_Run, &MF_GRAYED
    Else_If B$SourceReady = &TRUE
        call 'USER32.EnableMenuItem' D@hMnu, M00_Run, &MF_ENABLED
    End_If

    If D$IconList = 0
        call 'USER32.EnableMenuItem' D@hMnu, M00_Delete_Icon, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Icon_IDs, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Save_Icon, &MF_GRAYED
    Else
        call 'USER32.EnableMenuItem' D@hMnu, M00_Delete_Icon, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Icon_IDs, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Save_Icon, &MF_GRAYED ;&MF_ENABLED
    End_If

    If D$BitMapList = 0
        call 'USER32.EnableMenuItem' D@hMnu, M00_Load_BitMap, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Delete_BitMap, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_BitMaps_IDs, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Save_BitMap, &MF_GRAYED
    Else
        call 'USER32.EnableMenuItem' D@hMnu, M00_Load_BitMap, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Delete_BitMap, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_BitMaps_IDs, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Save_BitMap, &MF_ENABLED
    End_If

    If D$CursorList = 0
        call 'USER32.EnableMenuItem' D@hMnu, M00_Delete_Cursor, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Cursors_IDs, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Save_Cursor, &MF_GRAYED
    Else
        call 'USER32.EnableMenuItem' D@hMnu, M00_Delete_Cursor, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Cursors_IDs, &MF_GRAYED ;&MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Save_Cursor, &MF_GRAYED ;&MF_ENABLED
    End_If

    If D$WaveList = 0
        call 'USER32.EnableMenuItem' D@hMnu, M00_Load_Wave, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Delete_Wave, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Waves_IDs, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Save_Wave, &MF_GRAYED
    Else
        call 'USER32.EnableMenuItem' D@hMnu, M00_Load_Wave, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Delete_Wave, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Waves_IDs, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Save_Wave, &MF_ENABLED
    End_If

    If D$StringsList = 0
        call 'USER32.EnableMenuItem' D@hMnu, M00_New_String, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Edit_String, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Delete_String, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Save_String, &MF_GRAYED
    Else
        call 'USER32.EnableMenuItem' D@hMnu, M00_New_String, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Edit_String, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Delete_String, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Save_String, &MF_ENABLED
    End_If

    If D$AviList = 0
        call 'USER32.EnableMenuItem' D@hMnu, M00_Delete_Avi, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Avi_IDs, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Save_Avi, &MF_GRAYED
    Else
        call 'USER32.EnableMenuItem' D@hMnu, M00_Delete_Avi, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Avi_IDs, &MF_GRAYED ;&MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Save_Avi, &MF_GRAYED ;&MF_ENABLED
    End_If

    If D$RCDataList = 0
        call 'USER32.EnableMenuItem' D@hMnu, M00_Delete_RC, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_RCs_IDs, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Save_RC, &MF_GRAYED
    Else
        call 'USER32.EnableMenuItem' D@hMnu, M00_Delete_RC, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_RCs_IDs, &MF_GRAYED ;&MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Save_RC, &MF_ENABLED
    End_If

    If D$ManifestList = 0
        call 'USER32.EnableMenuItem' D@hMnu, M00_Load_Manifest, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Delete_Manifest, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Manifest_ID, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Save_Manifest, &MF_GRAYED
    Else
        call 'USER32.EnableMenuItem' D@hMnu, M00_Load_Manifest, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Delete_Manifest, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Manifest_ID, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Save_Manifest, &MF_ENABLED
    End_If

    If D$DialogList = 0
        call 'USER32.EnableMenuItem' D@hMnu, M00_Load_from_Resources, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Delete_Resources_Dialog, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Save_to_Binary_File, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Replace_from_Binary_File, &MF_GRAYED
    Else
        call 'USER32.EnableMenuItem' D@hMnu, M00_Load_from_Resources, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Delete_Resources_Dialog, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Save_to_Binary_File, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Replace_from_Binary_File, &MF_ENABLED
    End_If

    If B$SourceReady = &FALSE
        call 'USER32.EnableMenuItem' D@hMnu, M00_Load_from_Binary_File, &MF_GRAYED
    Else
        call 'USER32.EnableMenuItem' D@hMnu, M00_Load_from_Binary_File, &MF_ENABLED
    End_If

    If D$MenuList = 0
        call 'USER32.EnableMenuItem' D@hMnu, M00_Existing_Menu, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Delete_a_Menu, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Save_to_Binary_Menu_File, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Load_Binary_Menu_File, &MF_GRAYED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Replace_from_Binary_Menu_File, &MF_GRAYED
    Else
        call 'USER32.EnableMenuItem' D@hMnu, M00_Existing_Menu, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Delete_a_Menu, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Save_to_Binary_Menu_File, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Load_Binary_Menu_File, &MF_ENABLED
        call 'USER32.EnableMenuItem' D@hMnu, M00_Replace_from_Binary_Menu_File, &MF_ENABLED
    End_If

    call 'USER32.DrawMenuBar' D$hwnd

EndP
____________________________________________________________________________________________

Proc EnableHelpMenutems:
    Argument @hMnu

    call EnableHelpMenutem D@hMnu, CfgData.B_U_AsmName, M00_B_U_Asm
    call EnableHelpMenutem D@hMnu, CfgData.Win32HlpName, M00_Win32_hlp
    call EnableHelpMenutem D@hMnu, CfgData.MmediaHlpName, M00_Mmedia_hlp
    call EnableHelpMenutem D@hMnu, CfgData.OpenGlHlpName, M00_OpenGl_hlp
    call EnableHelpMenutem D@hMnu, CfgData.DxHlpName, M00_Dx_hlp
    call EnableHelpMenutem D@hMnu, CfgData.WinsockHlpName, M00_WinSock_hlp
    call EnableHelpMenutem D@hMnu, CfgData.SDLRefName, M00_SDL
    call EnableHelpMenutem D@hMnu, CfgData.sqliteName, M00_sqlite
    call EnableHelpMenutem D@hMnu, CfgData.DevILName, M00_DevIL

EndP

____________________________________________________________________________________________

Proc EnableHelpMenutem:
    Argument @hMnu, @FileName, @Item
    Local @hFile
    Structure @WIN32_FIND_DATA 320, @WIN32_FIND_DATA.dwFileAttributesDis 0,
                                    @WIN32_FIND_DATA.ftCreationTime.dwLowDateTimeDis 4,
                                    @WIN32_FIND_DATA.ftCreationTime.dwHighDateTimeDis 8,
                                    @WIN32_FIND_DATA.ftLastAccessTime.dwLowDateTimeDis 12,
                                    @WIN32_FIND_DATA.ftLastAccessTime.dwHighDateTimeDis 16,
                                    @WIN32_FIND_DATA.ftLastWriteTime.dwLowDateTimeDis 20,
                                    @WIN32_FIND_DATA.ftLastWriteTime.dwHighDateTimeDis 24,
                                    @WIN32_FIND_DATA.nFileSizeHighDis 28,
                                    @WIN32_FIND_DATA.nFileSizeLowDis 32, @WIN32_FIND_DATA.dwReserved0Dis 36,
                                    @WIN32_FIND_DATA.dwReserved1Dis 40, @WIN32_FIND_DATA.cFileNameDis 44,
                                    @WIN32_FIND_DATA.cAlternateDis 304
    Uses ecx, edx

    call 'KERNEL32.FindFirstFileA' D@FileName, D@WIN32_FIND_DATA
    mov D@hFile eax
    If eax = &INVALID_HANDLE_VALUE
        mov eax &MF_GRAYED
    Else
        mov eax &MF_ENABLED
    End_If

    call 'USER32.EnableMenuItem' D@hMnu, D@Item, eax
    call 'KERNEL32.FindClose' D@hFile
EndP
____________________________________________________________________________________________
____________________________________________________________________________________________


SetShiftBlock:
    mov eax D$SrcEditor.CaretRow, ebx D$SrcEditor.CaretLine
    push eax, ebx

        call SearchTxtPtr D$SrcEditor.UpperLine, D$SrcEditor.SourceEnd, eax, ebx  ; >>> eax = new Pos.

        .If D$BlockInside = &FALSE
            If eax > D$ShiftDown
                dec eax
            End_If

        .Else
            If eax = D$ShiftDown
                mov D$BlockInside &FALSE | jmp L9>
            Else_If eax > D$ShiftDown
                dec eax
            End_If

        .End_If

        If eax < D$ShiftDown
            move D$BlockStartTextPtr eax, D$BlockEndTextPtr D$ShiftDown
            dec D$BlockEndTextPtr
        Else
            move D$BlockStartTextPtr D$ShiftDown, D$BlockEndTextPtr eax
        End_If

        mov D$BlockInside &TRUE, B$ShiftBlockInside &TRUE

L9: pop D$ShiftBlockLine, D$ShiftBlockCol
ret

____________________________________________________________________________________________

[PAINTSTRUCT.hdcDis 0
 PAINTSTRUCT.fEraseDis 4
 PAINTSTRUCT.rcPaint.leftDis 8
 PAINTSTRUCT.rcPaint.topDis 12
 PAINTSTRUCT.rcPaint.rightDis 16
 PAINTSTRUCT.rcPaint.bottomDis 20
 PAINTSTRUCT.fRestoreDis 24
 PAINTSTRUCT.fIncUpdateDis 28
 PAINTSTRUCT.rgbReservedDis 32]

[Size_Of_PAINTSTRUCT 64]

[IDB_SPLASH 5]

Proc SplashScreen:
    Arguments @hEdit
    Local @BitMapHandle, @hDC, @hMemDC, @nXDest, @nYDest, @ctx
    Structure @PAINTSTRUCT 64, @PAINTSTRUCT.hdcDis 0, @PAINTSTRUCT.fEraseDis 4,
                               @PAINTSTRUCT.rcPaint.X1Dis 8, @PAINTSTRUCT.rcPaint.Y1Dis 12, @PAINTSTRUCT.rcPaint.X2Dis 16, @PAINTSTRUCT.rcPaint.Y2Dis 20,
                               @PAINTSTRUCT.fRestoreDis 24, @PAINTSTRUCT.fIncUpdateDis 28, @PAINTSTRUCT.rgbReservedDis 32
    Uses ecx, edx

    call 'Rosmem.ZeroMemory' D@PAINTSTRUCT, Size_of_PAINTSTRUCT
    call 'USER32.BeginPaint' D@hEdit, D@PAINTSTRUCT | mov D@hDC eax
    call 'GDI32.SaveDC' eax | mov D@ctx eax

    mov eax D@PAINTSTRUCT.rcPaint.X2Dis | shr eax 1 | sub eax 75 | mov D@nXDest eax
    mov eax D@PAINTSTRUCT.rcPaint.Y2Dis | shr eax 1 | sub eax 75 | mov D@nYDest eax

    call 'USER32.LoadBitmapA' D$hInstance, IDB_SPLASH | mov D@BitMapHandle eax
    call 'GDI32.CreateCompatibleDC' D@hDC | mov D@hMemDC eax

    call 'GDI32.SelectObject' eax, D@BitMapHandle
    call 'GDI32.BitBlt' D@hDC, D@nXDest, D@nYDest, 150, 150, D@hMemDC, 0, 0, &SRCCOPY

    call 'GDI32.DeleteDC' D@hMemDC
    call 'GDI32.DeleteObject' D@BitMapHandle

    call 'GDI32.RestoreDC' D@hDC, D@ctx
    call 'USER32.EndPaint' D@hEdit, D@PAINTSTRUCT

EndP

____________________________________________________________________________________________
____________________________________________________________________________________________
;;
  BackUps.
;;

____________________________________________________________________________________________
____________________________________________________________________________________________























































