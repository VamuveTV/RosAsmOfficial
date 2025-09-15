TITLE Main
 _______________________________________________________________________________________
 _______________________________________________________________________________________


[ListEditRect: ListERX:0   ListERY: 0   ListERW:0   ListERH: 0]
[WindowStyle: &WS_OVERLAPPEDWINDOW
 WindowExStyle: &WS_EX_CLIENTEDGE]
[MenuHandle: 0]

[FindString: 'commdlg_FindReplace' 0  FindStringMessage: 0]

[RosAsmMutexName: B$ 'RosAsmIsRuning', 0   MultiInstance: &FALSE]

[ClassName: B$ 'RosAsmWindowClass' 0   EditClassName: 'EDIT' 0]

[Sz_AppName: B$ "RosAsm", 0]
[Sz_AppDesctiption: B$ "The Lightweight Win32 Assembly Development Studio", 0]
[Sz_AppVersion: B$ "2.056 (alpha)", 0]

; WndClassEx

[WndClassEx:
 wc.cbSize: D$ len
 wc.style: D$ &CS_DBLCLKS__&CS_HREDRAW__&CS_VREDRAW
 wc.lpfnWndProc: D$ MainWindowProc
 wc.cbClsExtra: D$ 0
 wc.cbWndExtra: D$ 0
 wc.hInstance: D$ 0
 wc.hIcon: D$ 0
 wc.hCursor: D$ 0
 wc.hbrBackground: D$ &COLOR_SCROLLBAR+1
 wc.lpszMenuName: D$ 0
 wc.lpszClassName: D$ ClassName
 wc.hIconSm: D$ 0]



[Bp_hCursor: D$ 0]
[ActualCursor: D$ 0]
[WaitCursor: D$ 0]
 __________________________________________________________________________________

; First message structure is for the main loop (Get-Translate-DispatchMessage)
; Second is for Callback. They can't be only one because Wparam for ExitProcess is
; not the same as Wparam previously stored for CallBack.

[MSG.hwndDis 0
 MSG.messageDis 4
 MSG.wParamDis 8
 MSG.lParamDis 12
 MSG.timeDis 16
 MSG.pt.xDis 20
 MSG.pt.yDis 24]

[Size_Of_MSG 28]

[FirstMsg:
 FirstMsg.hwnd: D$ 0
 FirstMsg.message: D$ 0
 FirstMsg.wParam: D$ 0
 FirstMsg.lParam: D$ 0
 FirstMsg.time: D$ 0
 FirstMsg.pt.x: D$ 0
 FirstMsg.pt.y: D$ 0]

[hInstance: D$ 0]
[hwnd: D$ 0]
[hwndEdit: D$ 0]
[FindHandle: D$ 0]

[UserHaveClickDown: B$ 0]

; (UserHaveClickDown flag is to prevent block drawing when back from 'OpenFileName' api
 __________________________________

; Accelerators:

; [DRAWLINE 628]

;;
ACCELNUMBER 2    FLAGLAST 080]

;  ;  01  070  03E8  00    ;03E8 > about ID  (F1)
;  ;  01  071  03F4  00    ;03F4 > Save ID   (F2)
;  ;  01  072  03EC  00    ;03EC > Open ID   (F3)
;  ; 090  078  03ED  00    ;03ED > Exit ID   (Alt-X)  78 > 'x'

; &FCONTROL  &FNOINVERT  &FSHIFT  &FVIRTKEY  &FALT

[ACCELERATORS:
 U$ &FVIRTKEY__&FNOINVERT                        &VK_F1    M00_RosAsm
    &FVIRTKEY__&FCONTROL__&FNOINVERT+FLAGLAST    &VK_8     DRAWLINE]
;;

[RichEditHandle: ? RichEditXPHandle: ?]
[Sz_StartAppName: B$ 0 #256]

;;
; THis is causing an error in RosAsm. it is computing Ros_Init_All_Common_Controls.dwICC = 1412 instead 0FFFF and also is adding extra Dwords on it.
[Ros_Init_All_Common_Controls:
 Ros_Init_All_Common_Controls.dwSize: D$ len
 Ros_Init_All_Common_Controls.dwICC: D$ &ICC_ANIMATE_CLASS+&ICC_BAR_CLASSES+&ICC_COOL_CLASSES+&ICC_DATE_CLASSES,
                                        +&ICC_HOTKEY_CLASS+&ICC_INTERNET_CLASSES+&ICC_LINK_CLASS+&ICC_LISTVIEW_CLASSES,
                                        +&ICC_NATIVEFNTCTL_CLASS+&ICC_PAGESCROLLER_CLASS+&ICC_PROGRESS_CLASS,
                                        +&ICC_STANDARD_CLASSES+&ICC_TAB_CLASSES+&ICC_TREEVIEW_CLASSES,
                                        +&ICC_UPDOWN_CLASS+&ICC_USEREX_CLASSES+&ICC_WIN95_CLASSES]
;;


[Ros_Init_All_Common_Controls:
 Ros_Init_All_Common_Controls.dwSize: D$ len
 Ros_Init_All_Common_Controls.dwICC: D$ &ICC_ANIMATE_CLASS+&ICC_BAR_CLASSES+&ICC_COOL_CLASSES+&ICC_DATE_CLASSES+&ICC_HOTKEY_CLASS+&ICC_INTERNET_CLASSES+&ICC_LINK_CLASS+&ICC_LISTVIEW_CLASSES+&ICC_NATIVEFNTCTL_CLASS+&ICC_PAGESCROLLER_CLASS+&ICC_PROGRESS_CLASS+&ICC_STANDARD_CLASSES+&ICC_TAB_CLASSES+&ICC_TREEVIEW_CLASSES+&ICC_UPDOWN_CLASS+&ICC_USEREX_CLASSES+&ICC_WIN95_CLASSES]

Main:

    call 'ComCtl32.InitCommonControlsEx' Ros_Init_All_Common_Controls

    ; For the SSE faster routines. Check if procesor is capacble of SSE opcodes to use faster routines.
    ; Always initialize the faster routines inside RosMem dll with this Function.
    call 'RosMem.SSECheck'

    ; For the Resources Editor:
    call 'KERNEL32.LoadLibraryA' {'riched20.dll',0} | mov D$RichEditHandle eax
    call 'KERNEL32.LoadLibraryA' {"Msftedit.dll", 0} | mov D$RichEditXPHandle eax;show RichEdit50Wclass for resources edition ShowDialogResult

    ; Install exception handler
    call 'KERNEL32.SetUnhandledExceptionFilter' FinalExceptionHandler

    ; Ensure mono-instance:
    call 'KERNEL32.CreateMutexA' &NULL, &TRUE, RosAsmMutexName
    call 'KERNEL32.GetLastError'
    On eax = &ERROR_ALREADY_EXISTS, mov B$MultiInstance &TRUE

    call 'Kernel32.GetModuleHandleA' 0
    mov D$hInstance eax
    mov D$wc.hInstance eax

    call 'User32.LoadIconA' eax 1
    mov D$wc.hIcon eax, D$wc.hIconSm eax

    call 'User32.LoadCursorA' 0, &IDC_ARROW  | mov D$Bp_hCursor eax
    call 'User32.LoadCursorA' 0, &IDC_IBEAM | mov D$wc.hCursor eax
    mov D$ActualCursor eax
    call 'User32.LoadCursorA' 0, &IDC_WAIT | mov D$WaitCursor eax

    call LoadConfigFile ConfigFilePath, ConfigBinaryName

    mov D$CfgData.WriteCheckerWanted 0 ; Temporary locked. ('WriteChecker' ---> toDo as a Hook).

    call ResetBackGroundColors | move D$wc.hbrBackground D$BackGroundBrushHandle

    call 'User32.RegisterClassExA' WndClassEx

    call 'User32.LoadMenuA' D$hInstance, M00_Menu | mov D$MenuHandle eax

    call GetWheelInfo

    call AddUserMenu

    call NewBuildWin32Equates

    .If D$EQU_MEMORY.IncludeFlag = &TRUE
        If D$CfgData.EquatesName = 'Equa'
            call AppendToCurrentDirectory
        End_If
        call PrepareStructuresFiles
    .End_If

    C_call 'FastCRT.FormatStr' Sz_StartAppName, {B$ "%s - %s - %s", 0}, Sz_AppName, Sz_AppDesctiption, Sz_AppVersion
    call 'User32.CreateWindowExA' D$WindowExStyle, ClassName, Sz_StartAppName, D$WindowStyle,
                                  D$CfgData.WindowX, D$CfgData.WindowY, D$CfgData.WindowW, D$CfgData.WindowH, 0,
                                  D$MenuHandle, D$hInstance, 0

   ; for a 'full screen 'window's user area (ex: screen-saver):
   ;
   ; call 'User32.CreateWindowExA' 04030D0  ClassName  AppName  096000000,
   ;                               D$WindowX  D$WindowY  D$WindowW  D$WindowH  0,
   ;                               0  D$hInstance  0

    mov D$hwnd eax
    mov D$PD_hWndOwner eax

    On D$CfgData.StringsLanguage <> '.en', call OpenStringsFile

    call EnableMenuItens D$MenuHandle
    call EnableHelpMenutems D$MenuHandle
    call EnableVisualTutsMenu D$MenuHandle, M00_Visual_Tuts, M01_Visual_Tutorial, {B$ 'Visual Tutorial', 0}
    call EnableWizardsMenu D$MenuHandle, M00_Wizards, M01_Wizards_Tutorial, { B$ 'Wizards', 0}
    call EnableClipMenu D$MenuHandle, M00_Clip_File, M01_Clip_Tutorial, { B$ 'Code Snippets', 0}

    call CreateStatusBar
    On D$CfgData.ToolBarWanted = &TRUE, call CreateToolBar
    On D$CfgData.ScrollBarWanted = &TRUE, call CreateScrollBar
    call CreateEditWindow

    ; (D$IsMaximizedFlag = &SW_SHOWNORMAL or &SW_MAXIMIZE):
    call 'USER32.ShowWindow'  D$hwnd, D$CfgData.IsMaximizedFlag

    call 'USER32.UpdateWindow' D$hwnd
    call 'USER32.RegisterWindowMessageA' FindString | mov D$FindStringMessage eax

    ;inc D$InitialWindowsLoad ; delete this later. Temporary soluton. The disassembler may have causing the problem See: MainWindowProc and PeDisassemble

    ; Rotary table for moving inside text:
    call SetBackTableMemory BackTable
    call InitUndo

    call CreateFontForDialogEdition Sz_TypeFace
    call LoadFontFromConfig D$SrcEditor.EditWindowHandle

    If D$CfgData.NATION_LOGFONT@lfWeight <> 0
        call LoadNationalFont
    End_If

    call SetUndoDirectory
    call DeleteOldUndoFiles

    call CheckAllMRUFile CfgData.ArrayMRU, MAX_CFG_MRU
    call SetMRUmenu D$MenuHandle
    If D$CfgData.LoadMRU = &TRUE
        call LoadLastMRUFile
    End_If
;inc D$InitialWindowsLoad
  ; copying compilable version of icon in case user compiles without defining any icon:
    ;call StoreIcon
     ; No longer needed. It will compile the default Icon and group Icon at NewTemporaryFillRsrcList after checking the NoMainIcon variable
    ; call 'IconEdit.StoreIcon' iIcon, uIcon

    On D$CfgData.BlinkingCaretWanted = &TRUE, call InitBlinkCursor D$hwnd

    call InitExpressionBuffers

;    call 'USER32.CreateAcceleratorTableA' ACCELERATORS ACCELNUMBER
;    mov D$AccelHandle eax


  __________________________________________________________________________________

   ; Our main loop: when 'DispatchMessageA' called, Win calls upper CallBack:
  __________________________________________________________________________________

    call 'User32.GetMessageA' FirstMsg, &NULL, 0, 0
    .While eax <> 0
        call 'User32.IsDialogMessageA' D$FindReplaceHandle, Firstmsg
        .If eax = 0
            If B$IsDebugging = &TRUE
                call 'User32.TranslateAcceleratorA' D$DebugDialogHandle, D$DbgAccelHandle, FirstMsg
                cmp eax &TRUE | je L1>
                call 'User32.IsDialogMessageA' D$CurrentDataPageHandle, FirstMsg
                cmp eax &TRUE | je L1>
                call 'User32.IsDialogMessageA' D$DebugDialogHandle, FirstMsg
                cmp eax &TRUE | je L1>
            End_If
            call 'User32.TranslateMessage' Firstmsg
            call 'User32.DispatchMessageA' Firstmsg
        .End_If
L1:
        call 'User32.GetMessageA' FirstMsg, &NULL, 0, 0
    .End_While

    call UpdateRegistry ConfigFilePath
    call 'KERNEL32.FreeLibrary' D$RichEditHandle
    call 'KERNEL32.FreeLibrary' D$RichEditXPHandle

  ; call 'USER32.DestroyAcceleratorTable' D$AccelHandle

    call 'Kernel32.ExitProcess' D$FirstMsg.wParam

____________________________________________________________________________________________

[ShowCaret: D$ &TRUE]

Proc ResetBlinkCursor:
    Arguments @hWnd

    call KillBlinkCursor D@hwnd
    call InitBlinkCursor D@hwnd

EndP
____________________________________________________________________________________________

[BLINK_TIMER_ID 1]

Proc InitBlinkCursor:
    Arguments @hWnd
    Uses ecx, edx

    call 'User32.SetTimer' D@hwnd, BLINK_TIMER_ID, D$CfgData.CaretTime, BlinkProc

EndP
____________________________________________________________________________________________

[CaretOnlyRedraw: ?]
; updated in 12/02/2019

Proc BlinkProc:
    Arguments @hWnd, @uMsg, @idTimer, @dwTime

    .If_Or D$BlockInside = &FALSE, D$ShowCaret = &FALSE
        xor D$ShowCaret &TRUE
        If D$CaretArea.Width <> 0
            mov B$CaretOnlyRedraw &TRUE
            call AskForRedraw
        End_If
    .End_If

EndP
____________________________________________________________________________________________

Proc KillBlinkCursor:
    Arguments @hWnd
    Uses ecx, edx

    call 'User32.KillTimer' D@hwnd, BLINK_TIMER_ID
    mov D$ShowCaret &TRUE

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________
; Init the Deleted Blocks Undo Folder and delete Undo Files if any:

[UndoDirectory: UndoFile: B$ ? #&MAX_PATH]
[PointerToUndoNumber: '000.'] ; Old nUndoFile
[AllUndoFiles2: B$ ? #&MAX_PATH]

;[UndoFile: 'RosAsmUndo' nUndoFile: '000.$$$' 0  ; 17 Bytes.
; AllUndoFiles: 'RosAsmUndo???.$$$' 0]
;
; The full name looks like this:
; 'E:\RosAsm3\RosAsmUndo\Undo000.$$$'
;
; 'PointerToUndoNumber' points to '000.$$$'
;
; 'AllUndoFiles', used to search for Files to be deleted, looks like this:
; 'E:\RosAsm3\RosAsmUndo\Undo???.$$$'

[UndoExist: "
Block-Delete Undo-Files have been found in the
Temporary Directory (...\RosAsmUndo\).

The existing Undo-Files are going to be deleted and
the previous instance of RosAsm will no more be able to
UnDelete its saved Blocks.
"

MultiUndo: "
You are runing several instances of RosAsm. Do not        
Delete/UnDelete Blocks of text [Ctrl][X] / [Ctrl][Z]
The results could be unwished.

" 0]

SetUndoDirectory:
    mov edi UndoDirectory, ecx &MAX_PATH, al 0 | rep stosb
    call 'KERNEL32.GetTempPathA' &MAX_PATH UndoDirectory

    mov edi UndoDirectory, al 0, ecx &MAX_PATH | repne scasb | dec edi
    On B$edi-1 = '\', dec edi
    mov eax '\Ros' | stosd | mov eax 'AsmU' | stosd | mov ax 'nd' | stosw | mov al 'o' | stosb

    push edi
        call 'KERNEL32.CreateDirectoryA' UndoDirectory &NULL | mov ebx eax
    pop edi

    If B$MultiInstance = &FALSE
        push edi
            mov D$edi '\Und', D$edi+4 'o*.$', W$edi+8 '$$', B$edi+9 0
            call 'KERNEL32.DeleteFileA' UndoDirectory
        pop edi
    End_If

    mov eax '\Und' | stosd | mov eax 'o001' | stosd | mov eax '.$$$' | stosd | mov B$edi 0
    sub edi 5
    mov D$PointerToUndoNumber edi | sub D$PointerToUndoNumber 2

    mov esi UndoDirectory, edi AllUndoFiles2, ecx &MAX_PATH | rep movsb
    mov eax D$PointerToUndoNumber | sub eax UndoDirectory
    mov edi AllUndoFiles2 | add edi eax | mov eax '???.' | stosd

    ..If ebx = 0   ; 'CreateDirectoryA failed to create a new Dir >>> Already exist.

        call 'KERNEL32.FindFirstFileA' AllUndoFiles2 FindFileData
        .If eax <> &INVALID_HANDLE_VALUE
            If B$MultiInstance = &TRUE
                call 'USER32.MessageBoxA' D$hwnd, UndoExist, Argh, &MB_OKCANCEL__&MB_ICONHAND
                On eax = &IDCANCEL, call 'KERNEL32.ExitProcess' 0
            End_If

            call DeleteOldUndoFiles

        .Else
            call 'KERNEL32.FindClose' eax
            If B$MultiInstance = &TRUE
                call 'USER32.MessageBoxA' D$hwnd, MultiUndo, Argh, 0
            End_If

        .End_If
    ..End_If

    mov edi D$PointerToUndoNumber, eax '000.' | stosd
ret
____________________________________________________________________________________________
____________________________________________________________________________________________


; see RightClickOnBlock CreateToolBar GetWindowPos

Proc CreateStatusBar:
    Structure @WinPos 16, @XPosDis 0, @YPosDis 4, @WidthDis 8, @HeightDis 12
    Uses ecx, edx

    call 'COMCTL32.CreateStatusWindowA' &WS_CHILD__&WS_VISIBLE__&WS_DLGFRAME__&WS_BORDER__&SBARS_SIZEGRIP,
                                         0, D$hwnd, STATUSBAR_ID
    mov D$SrcEditor.StatusbarHandle eax

    call 'USER32.SendMessageA' D$SrcEditor.StatusbarHandle, &SB_SETPARTS, 7, StatusPartsPos

    call GetClientPos D$SrcEditor.StatusbarHandle, D@WinPos
    ;call GetWindowPosEx D$StatusbarHandle, D@WinPos
    mov eax D@HeightDis | mov D$SrcEditor.StatusBarHeight eax
    call 'USER32.ShowWindow' D$SrcEditor.StatusBarHandle, &SW_SHOW

EndP

____________________________________________________________________________________________

; see RightClickOnBlock
[SRC_EDITOR_CHILD_ID 100]
[BREAKPOINT_CHILD_ID 200]

Proc CreateEditWindow:

    mov eax D$SrcEditor.FontWidth | shl eax 1 | mov D$SrcEditor.BpMarginWidth eax

    call 'USER32.GetClientRect' D$hWnd, SrcEditor.EditWindowX
    mov eax D$SrcEditor.BpMarginWidth | add D$SrcEditor.EditWindowX eax

    If D$CfgData.ToolBarWanted = &TRUE
        mov eax D$ToolBarPixelsHeight
        add D$SrcEditor.EditWindowY eax
        sub D$SrcEditor.EditWindowH eax
    End_If

    If D$CfgData.ScrollBarWanted = &TRUE
        mov eax D$ScrollBarW | sub D$SrcEditor.EditWindowW eax
    End_If

    mov eax D$SrcEditor.StatusBarHeight | sub D$SrcEditor.EditWindowH eax
    mov eax D$SrcEditor.BpMarginWidth | sub D$SrcEditor.EditWindowW eax

    ; The classname for both (Source editor and breakpoint window, must be the same as the main window)
    ; but they can have differents IDs and window name
    call 'USER32.CreateWindowExA' 0, ClassName, {B$ "SrcEditClass", 0},
                                  &WS_CHILD__&WS_VISIBLE,
                                  D$SrcEditor.EditWindowX, D$SrcEditor.EditWindowY, D$SrcEditor.EditWindowW, D$SrcEditor.EditWindowH,
                                  D$hWnd, SRC_EDITOR_CHILD_ID, D$hInstance, 0
    mov D$SrcEditor.EditWindowHandle eax

    ; Prepare the Client area for printing:
    ; Create the BP Margin Window:
    call 'USER32.CreateWindowExA' 0, ClassName, {B$ "BpClass", 0},
                                  &WS_CHILD__&WS_VISIBLE,
                                  0, D$SrcEditor.EditWindowY, D$SrcEditor.EditWindowX, D$SrcEditor.EditWindowH,
                                  D$hwnd, BREAKPOINT_CHILD_ID, D$hInstance, 0
    mov D$SrcEditor.BpWindowHandle eax

;    call SetupHyperLink D$SrcEditor.EditWindowHandle ; to be developed further
    ;call CalculateLinesPerPage

EndP
____________________________________________________________________________________________

; MainResize2 only works for edit controls or richedit SetRTFFont
Proc CalculateLinesPerPage:
    Arguments @hWnd
    Local @LineHeight
    Structure @WinPos 16, @XPosDis 0, @YPosDis 4, @WidthDis 8, @HeightDis 12
    Uses ecx, edx

    call GetClientPos D@hWnd, D@WinPos

    mov eax D@HeightDis
    xor edx edx
    div D$SrcEditor.FontHeight
    mov D$SrcEditor.LinesPerPage eax

;   call TruncatedYtoLine D$SrcEditor.EditWindowH, D$SrcEditor.FontHeight, eax

EndP


; CreateToolBar
Proc MainResize:
    Structure @WinPos 16, @XPosDis 0, @YPosDis 4, @WidthDis 8, @HeightDis 12

;    call MainResize2
;ExitP
    ; 1. StatusBar (unchanged from original)
    call GetClientPos D$SrcEditor.StatusbarHandle, D@WinPos
    call 'USER32.MoveWindow' D$SrcEditor.StatusBarHandle,
                             0, D@YPosDis, D@WidthDis, D@HeightDis,
                            &TRUE

    ; 2. ToolBar (from original, but with metrics update)
    If D$CfgData.ToolBarWanted = &TRUE
        call 'USER32.SendMessageA' D$ToolBarHandle, &TB_AUTOSIZE, 0, 0
        call GetClientPos D$ToolBarHandle, D@WinPos
        ; Keep original variable name
        mov eax D@HeightDis | mov D$ToolBarPixelsHeight eax
        mov D$SrcEditor.ToolbarHeight eax  ; Update new metric
    Else
        mov D$ToolBarPixelsHeight 0
        mov D$SrcEditor.ToolbarHeight 0
    End_If

    ; 3. Calculate editor dimensions (modified version)
    call CalculateEditorWindowRect

    ; 4. ScrollBar (improved positioning)
    If D$CfgData.ScrollBarWanted = &TRUE
        ; Position scrollbar to right of editor
        ; Use system metrics for width
        call 'USER32.GetSystemMetrics' &SM_CXVSCROLL
        mov D$ScrollBarW eax
        mov D$SrcEditor.ScrollbarWidth eax
        ; Position at right of editor
        mov eax D$SrcEditor.EditWindowX | add eax D$SrcEditor.EditWindowW | mov D$ScrollBarX eax
        ; Match editor height
        move D$ScrollBarY D$SrcEditor.EditWindowY,
             D$ScrollBarH D$SrcEditor.EditWindowH

        call 'USER32.MoveWindow' D$SrcEditor.ScrollWindowHandle,
                                D$ScrollBarX, D$ScrollBarY,
                                D$ScrollBarW, D$ScrollBarH,
                                &TRUE

    End_If

    ; 5. Main Editor Window
    call 'USER32.MoveWindow' D$SrcEditor.EditWindowHandle,
                            D$SrcEditor.EditWindowX, D$SrcEditor.EditWindowY,
                            D$SrcEditor.EditWindowW, D$SrcEditor.EditWindowH,
                            &TRUE

    ; 6. Breakpoint Margin (unchanged from original)
    call 'USER32.MoveWindow' D$SrcEditor.BpWindowHandle,
                            0, D$SrcEditor.EditWindowY, D$SrcEditor.BpMarginWidth, D$SrcEditor.EditWindowH,
                            &TRUE
EndP

Proc CalculateEditorWindowRect:

    ; Get full client area first
    call 'USER32.GetClientRect' D$hWnd, SrcEditor.EditWindowX

    ; X position (breakpoint margin)
    mov eax D$SrcEditor.FontWidth
    shl eax 1  ; 2 character width
    mov D$SrcEditor.BpMarginWidth eax
    mov D$SrcEditor.EditWindowX eax

    ; Y position (below toolbar)
    mov eax D$ToolBarPixelsHeight  ; Use original variable
    mov D$SrcEditor.EditWindowY eax

    ; Width (account for scrollbar and margin)
    mov eax D$SrcEditor.BpMarginWidth
    sub D$SrcEditor.EditWindowW eax
    If D$CfgData.ScrollBarWanted = &TRUE
        mov eax D$SrcEditor.ScrollbarWidth | sub D$SrcEditor.EditWindowW eax
    End_If

    ; Height (above statusbar and below toolbar)
    mov eax D$SrcEditor.StatusbarHeight | add eax D$ToolBarPixelsHeight | sub D$SrcEditor.EditWindowH eax

EndP

Proc MainResize2:
    Local @MainXPos, @MainYPos, @MainWidthPos, @MainHeightPos,
          @StatusXPos, @StatusYPos, @StatusWidthPos, @StatusHeightPos,
          @ToolBarXPos, @ToolBarYPos, @ToolBarWidthPos, @ToolBarHeightPos,
          @ScrollBarXPos, @ScrollBarYPos, @ScrollBarWidthPos, @ScrollBarHeightPos,
          @BpMarginWidth
    Structure @WinPos 16, @XPosDis 0, @YPosDis 4, @WidthDis 8, @HeightDis 12
    Uses ecx, edx

    ; 0 - Calculate breakpointmargin width
    mov eax D$SrcEditor.FontWidth | shl eax 1 | mov D@BpMarginWidth eax

    ; 1- Calculate the full editor dimensions
    ;call 'USER32.GetClientRect' D$hWnd, D@WinPos
    call GetClientPos D$hWnd, D@WinPos
    mov eax D@XPosDis | mov D@MainXPos eax
    mov eax D@YPosDis | mov D@MainYPos eax
    mov eax D@WidthDis | mov D@MainWidthPos eax
    mov eax D@HeightDis | mov D@MainHeightPos eax

    ; 2- Calculate the statusbar dimensions
    call GetClientPos D$SrcEditor.StatusbarHandle, D@WinPos
    ;mov eax D@XPosDis | mov D@StatusXPos eax
    mov eax 0 | mov D@StatusXPos eax ; always starts at 0
    mov eax D@YPosDis | mov D@StatusYPos eax
    mov eax D@WidthDis | mov D@StatusWidthPos eax
    mov eax D@HeightDis | mov D@StatusHeightPos eax

    ; 3. ToolBar (from original, but with metrics update)
    If D$CfgData.ToolBarWanted = &TRUE
        call GetClientPos D$ToolBarHandle, D@WinPos
        mov eax D@XPosDis | mov D@ToolBarXPos eax
        mov eax D@YPosDis | mov D@ToolBarYPos eax
        mov eax D@WidthDis | mov D@ToolBarWidthPos eax
        mov eax D@HeightDis | mov D@ToolBarHeightPos eax
    Else
        mov D@XPosDis 0 | mov D@ToolBarXPos eax
        mov D@YPosDis 0 | mov D@ToolBarYPos eax
        mov D@WidthDis 0 | mov D@ToolBarWidthPos eax
        mov D@HeightDis 0 | mov D@ToolBarHeightPos eax
    End_If
    mov eax D@ToolBarHeightPos | mov D$ToolBarPixelsHeight eax | mov D$SrcEditor.ToolbarHeight eax; see if this is mandatory
;;

    ; 3 - Calculate the toolbar dimensions
    call GetClientPos D$ToolBarHandle, D@WinPos
    mov eax D@XPosDis | mov D@ToolBarXPos eax
    mov eax D@YPosDis | mov D@ToolBarYPos eax
    mov eax D@WidthDis | mov D@ToolBarWidthPos eax
    mov eax D@HeightDis | mov D@ToolBarHeightPos eax
;;
    ; 4 - Calculate the Scrollbar dimensions
    If D$CfgData.ScrollBarWanted = &TRUE
        call GetClientPos D$SrcEditor.ScrollWindowHandle, D@WinPos
        mov eax D@XPosDis | mov D@ScrollBarXPos eax
        mov eax D@YPosDis | mov D@ScrollBarYPos eax
        mov eax D@BpMarginWidth | mov D@ScrollBarWidthPos eax
        mov eax D@HeightDis | mov D@ScrollBarHeightPos eax
    Else
        mov D@XPosDis 0 | mov D@ScrollBarXPos eax
        mov D@YPosDis 0 | mov D@ScrollBarYPos eax
        mov D@BpMarginWidth 0 | mov D@ScrollBarWidthPos eax
        mov D@HeightDis 0 | mov D@ScrollBarHeightPos eax
    End_If
;;
    ; 4 - Calculate the Scrollbar dimensions
    call GetClientPos D$ScrollWindowHandle, D@WinPos
    mov eax D@XPosDis | mov D@ScrollBarXPos eax
    mov eax D@YPosDis | mov D@ScrollBarYPos eax
    ;mov eax D@WidthDis | mov D@ScrollBarWidthPos eax
    mov eax D@BpMarginWidth | mov D@ScrollBarWidthPos eax
    mov eax D@HeightDis | mov D@ScrollBarHeightPos eax
;;
    ; 5 - calculate the new dimensions of the main client area
    mov eax D@ToolBarHeightPos | mov D@MainYPos eax
    mov eax D@BpMarginWidth  | mov D@MainXPos eax
    shl eax 1 | sub D@MainWidthPos eax
    mov eax D@StatusHeightPos | add eax D@MainYPos | sub D@MainHeightPos eax

    ; 6 - calculate the new dimentions of the scrollbar
    mov eax D@MainXPos | add eax D@MainWidthPos | mov D@ScrollBarXPos eax
    mov eax D@MainYPos | mov D@ScrollBarYPos eax
    mov eax D@MainHeightPos | mov D@ScrollBarHeightPos eax

        ; Position at right of editor
;        .mov eax D$EditWindowX | add eax D$EditWindowW | mov D$ScrollBarX eax
        ; Match editor height
;        move D$ScrollBarY D$EditWindowY,
;             D$ScrollBarH D$EditWindowH

    ; now move our windows
    call 'USER32.MoveWindow' D$SrcEditor.StatusBarHandle,
                             D@StatusXPos, D@StatusYPos, D@MainWidthPos, D@MainHeightPos,
                             &TRUE

    call 'USER32.SendMessageA' D$ToolBarHandle, &TB_AUTOSIZE, 0, 0

    call 'USER32.MoveWindow' D$SrcEditor.ScrollWindowHandle,
                             D@ScrollBarXPos, D@ScrollBarYPos,
                             D@ScrollBarWidthPos, D@ScrollBarHeightPos,
                             &TRUE
    ; 5. Main Editor Window
    call 'USER32.MoveWindow' D$SrcEditor.EditWindowHandle,
                             D@MainXPos, D@MainYPos,
                             D@MainWidthPos, D@MainHeightPos,
                             &TRUE

    ; 6. Breakpoint Margin (unchanged from original)
    call 'USER32.MoveWindow' D$SrcEditor.BpWindowHandle,
                             0, D@MainYPos, D$SrcEditor.BpMarginWidth, D@MainHeightPos,
                             &TRUE


    mov eax D@MainXPos | mov D$SrcEditor.EditWindowX eax
    mov eax D@MainYPos | mov D$SrcEditor.EditWindowY eax
    mov eax D@MainWidthPos | mov D$SrcEditor.EditWindowW eax
    mov eax D@MainHeightPos | mov D$SrcEditor.EditWindowH eax

    mov eax D@ScrollBarXPos | mov D$ScrollBarX eax
    mov eax D@ScrollBarYPos | mov D$ScrollBarY eax
    mov eax D@ScrollBarWidthPos | mov D$ScrollBarW eax | mov D$SrcEditor.ScrollbarWidth eax
    mov eax D@ScrollBarHeightPos | mov D$ScrollBarH eax

EndP
;;
Proc CacheControlDimensions:
    ; Get statusbar height once
    call 'USER32.GetWindowRect' D$StatusbarHandle, StatusBarX
    mov eax D$StatusBarH | sub eax D$StatusBarY
    mov D$SrcEditor.StatusbarHeight eax

EndP
;;

Proc RedrawInterface:
  ; Use of 'ScrollBarProc' for killing the various windows because this Proc.
  ; (As MainWindowProc would close RosAsm)

  ; Edit:
    call 'USER32.SetWindowLongA' D$SrcEditor.EditWindowHandle, &GWL_WNDPROC, ScrollBarProc
    call 'USER32.DestroyWindow' D$SrcEditor.EditWindowHandle

  ; ScrollBar
    If D$SrcEditor.ScrollWindowHandle <> 0
        call 'USER32.DestroyWindow' D$SrcEditor.ScrollWindowHandle
        mov D$SrcEditor.ScrollWindowHandle 0
    End_If

  ; ToolBar:
    If D$ToolBarHandle <> 0
        call 'USER32.SetWindowLongA' D$ToolBarHandle, &GWL_WNDPROC, ScrollBarProc
        call 'USER32.DestroyWindow' D$ToolBarHandle
        mov D$ToolBarHandle 0
    End_If

  ; StatusBar:
    call 'USER32.SetWindowLongA' D$SrcEditor.StatusbarHandle, &GWL_WNDPROC, ScrollBarProc
    call 'USER32.DestroyWindow' D$SrcEditor.StatusbarHandle

  ; BpWindow
    call 'USER32.SetWindowLongA' D$SrcEditor.BpWindowHandle, &GWL_WNDPROC, ScrollBarProc
    call 'USER32.DestroyWindow' D$SrcEditor.BpWindowHandle

    call CreateStatusBar
    On D$CfgData.ToolBarWanted = &TRUE,  call CreateToolBar
    On D$CfgData.ScrollBarWanted = &TRUE, call CreateScrollBar
    call CreateEditWindow

EndP


________________________________________________________________________________________________________________











































































