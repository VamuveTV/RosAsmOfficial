TITLE ToolBarFunctions

____________________________________________________________________________________________
____________________________________________________________________________________________

;                                   ToolBar Job.
____________________________________________________________________________________________
____________________________________________________________________________________________






[ToolBarHandle: ?]
[TOOLBUTTONS_NUMBER 18] ; (zero based).

[ToolBarButtons:
 D$  0  M00_Tree  B$ &TBSTATE_ENABLED  &TBSTYLE_BUTTON  0 0  D$ 0 0
 D$  0 0 B$ &TBSTATE_ENABLED  &TBSTYLE_SEP 0 0  D$ 0 0
 D$  1  M00_Open  B$ &TBSTATE_ENABLED  &TBSTYLE_BUTTON  0 0  D$ 0 0
 D$  2  M00_New  B$ &TBSTATE_ENABLED  &TBSTYLE_BUTTON  0 0  D$ 0 0
 D$ 0 0 B$ &TBSTATE_ENABLED  &TBSTYLE_SEP 0 0  D$ 0 0
 D$  3  M00_Compile  B$ &TBSTATE_ENABLED  &TBSTYLE_BUTTON  0 0  D$ 0 0
 D$  4  M00_Run  B$ &TBSTATE_ENABLED  &TBSTYLE_BUTTON  0 0  D$ 0 0
 D$ 0 0 B$ &TBSTATE_ENABLED  &TBSTYLE_SEP 0 0  D$ 0 0
 D$ 14  M00_About_ToolBar  B$ &TBSTATE_ENABLED  &TBSTYLE_BUTTON  0 0  D$ 0 0

 D$ 0 0 B$ &TBSTATE_ENABLED  &TBSTYLE_SEP 0 0  D$ 0 0
 D$  5  M00_Calc  B$ &TBSTATE_ENABLED  &TBSTYLE_BUTTON  0 0  D$ 0 0
 D$  6  M00_Clip_File  B$ &TBSTATE_ENABLED  &TBSTYLE_BUTTON  0 0  D$ 0 0
 D$  7  M00_Structures  B$ &TBSTATE_ENABLED  &TBSTYLE_BUTTON  0 0  D$ 0 0
 D$  8  M00_New_Dialog   B$ &TBSTATE_ENABLED  &TBSTYLE_BUTTON  0 0  D$ 0 0
 D$  9  M00_Find  B$ &TBSTATE_ENABLED  &TBSTYLE_BUTTON  0 0  D$ 0 0
 D$ 10  M00_Replace  B$ &TBSTATE_ENABLED  &TBSTYLE_BUTTON  0 0  D$ 0 0
 D$ 11  M00_Ascii_Table   B$ &TBSTATE_ENABLED  &TBSTYLE_BUTTON  0 0  D$ 0 0
 D$ 12  M00_Configuration   B$ &TBSTATE_ENABLED  &TBSTYLE_BUTTON  0 0  D$ 0 0
 D$ 13  M00_B_U_Asm  B$ &TBSTATE_ENABLED  &TBSTYLE_BUTTON  0 0  D$ 0 0
 D$ 15  M00_Print   B$ &TBSTATE_ENABLED  &TBSTYLE_BUTTON  0 0  D$ 0 0
 D$ 16  M00_Main_Icon   B$ &TBSTATE_ENABLED  &TBSTYLE_BUTTON  0 0  D$ 0 0
 D$ 17  M00_Save_Source_Only  B$ &TBSTATE_ENABLED  &TBSTYLE_BUTTON  0 0  D$ 0 0
 D$ 18  M00_Exit  B$ &TBSTATE_ENABLED  &TBSTYLE_BUTTON  0 0  D$ 0 0
 D$ 19 12  B$ &TBSTATE_ENABLED  &TBSTYLE_BUTTON  0 0  D$ 0 0
 ]

[toolbar00_str_00: B$ 'Tree', 0
 toolbar00_str_01: '', 0
 toolbar00_str_02: 'Open', 0
 toolbar00_str_03: 'New', 0
 toolbar00_str_04: '', 0
 toolbar00_str_05: 'Compile', 0
 toolbar00_str_06: 'Run', 0
 toolbar00_str_07: '', 0
 toolbar00_str_08: 'About ToolBar', 0
 toolbar00_str_09: '', 0
 toolbar00_str_10: 'Calc', 0
 toolbar00_str_11: 'Clip', 0
 toolbar00_str_12: 'Structures', 0
 toolbar00_str_13: 'New Dialog', 0
 toolbar00_str_14: 'Find', 0
 toolbar00_str_15: 'Replace', 0
 toolbar00_str_16: 'Ascii Table', 0
 toolbar00_str_17: 'Configuration', 0
 toolbar00_str_18: 'B_U_Asm', 0
 toolbar00_str_19: 'Print', 0
 toolbar00_str_20: 'Main Icon', 0
 toolbar00_str_21: 'Save Source',0
 toolbar00_str_22: 'Exit', 0
 toolbar00_str_23: 'Wizards', 0, 0]

 [PointersToToolTipsStrings: toolbar00_str_00   toolbar00_str_01
                              toolbar00_str_02
                             toolbar00_str_03   toolbar00_str_04
                             toolbar00_str_05
                             toolbar00_str_06   toolbar00_str_07
                              toolbar00_str_08
                             toolbar00_str_09
                            toolbar00_str_10   toolbar00_str_11
                             toolbar00_str_12   toolbar00_str_13   toolbar00_str_14
                             toolbar00_str_15   toolbar00_str_16   toolbar00_str_17
                             toolbar00_str_18   toolbar00_str_19   toolbar00_str_20
                             toolbar00_str_21   toolbar00_str_22   toolbar00_str_23]

[TOOLTIPTEXT_NMHDR_hwndFrom 0            ; With WM_NOTIFY Message, Win sends in
 TOOLTIPTEXT_NMHDR_idfrom   4          ; lParam a pointer to a TOOLTIPTEXT
 TOOLTIPTEXT_NMHDR_code     8          ; Structure (which win GIVES to us).

 TOOLTIPTEXT_lpszText       12         ; Item
 TOOLTIPTEXT_szText         16         ; These Equates are to ease accesses to
 TOOLTIPTEXT_hInst          96         ; this Structure (which doesn't belong
 TOOLTIPTEXT_uFlags         100]       ; to our Data area).


[TB_NOTIFY_NMHDR_hwndFrom     0          ; And same for "TBN_GETBUTTONINFO" answers:
 TB_NOTIFY_NMHDR__idfrom      4
 TB_NOTIFY_NMHDR__code        8

 TB_NOTIFY_Item      12

 TB_NOTIFY_TBBUTTON_iBitmap   16
 TB_NOTIFY_TBBUTTON_idCommand 20
 TB_NOTIFY_TBBUTTON_fsState   24
 TB_NOTIFY_TBBUTTON_fsStyle   23
 TB_NOTIFY_TBBUTTON_dwData    28
 TB_NOTIFY_TBBUTTON_iString   32

 TB_NOTIFY_CharCount 36
 TB_NOTIFY_TextPtr   40]

;[TbRECT: TbRECTleft: ?  TbRECTtop: ?  TbRECTright: ?  TbRECTbottom: ?]
[ToolBarPixelsHeight: ?];    ToolBarLinesHight: ?]


[HelpToolBar: 'Sure you need some help???!!!!', 0
 HelpToolBarTitle: 'Poor you!' 0]

[ToolBar_Registry:
 TB_hkr: &HKEY_CURRENT_USER
 TB_SubKey: ToolBarSubKey
 TB_ValueName: ToolBarValueName]

[ToolBarChange: B$ 0   ToolBarSubKey: 'Software\RosAsm\ToolBar' 0
                       ToolBarValueName: 'ToolBarState' 0]

[IDC_MAIN_TOOLBAR 768]

; see KillBpMenu
Proc CreateToolBar:
    Structure @WinPos 16, @XPosDis 0, @YPosDis 4, @WidthDis 8, @HeightDis 12
    Uses ecx, edx

    call 'COMCTL32.CreateToolbarEx' D$hWnd,
                                    &CCS_TOP__&TBSTYLE_TOOLTIPS__&WS_CHILD__&WS_VISIBLE__&TBSTYLE_ALTDRAG__&CCS_ADJUSTABLE__&WS_BORDER,
                                    IDC_MAIN_TOOLBAR, TOOLBUTTONS_NUMBER,
                                    D$hInstance, 2, ToolBarButtons, 9, 0, 0, 20, 20, 20
    mov D$ToolBarHandle eax

    call 'USER32.SendMessageA' D$ToolBarHandle, &TB_AUTOSIZE, 0, 0

;    call 'RosMem.ZeroMemory' D@RECT, Size_Of_RECT
    call GetClientPos D$ToolBarHandle, D@WinPos
;    call GetWindowPosEx D$ToolBarHandle, D@WinPos
;    call 'USER32.GetWindowRect' D$ToolBarHandle, D@RECT
    ;mov eax D@RECT.bottomDis | sub eax D@TbYPosDis | dec eax | mov D$ToolBarPixelsHeight eax
    ;mov eax D@HeightDis | dec eax | mov D$ToolBarPixelsHeight eax
    mov eax D@HeightDis | mov D$ToolBarPixelsHeight eax

    ; FALSE > restore
    call 'USER32.SendMessageA' D$ToolBarHandle, &TB_SAVERESTORE, &FALSE, ToolBar_Registry
    call SaveToolBar

EndP

Proc SaveToolBar:
    ; TRUE > save
    call 'USER32.SendMessageA' D$ToolBarHandle, &TB_SAVERESTORE, &TRUE, ToolBar_Registry

EndP





Proc About_ToolBar:
    Uses ecx, edx

    call 'USER32.MessageBoxA' D$hwnd, {B$ "
    
    Double-Click on the ToolBar for customization
    
    You can move the ToolBar Buttons by [Alt]+Drag             
    ", 0}, {'ToolBar Info:', 0}, &MB_ICONINFORMATION__&MB_SYSTEMMODAL

EndP





















