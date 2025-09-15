TITLE Config
 _______________________________________________________________________________________
 _______________________________________________________________________________________


;;
    Functions
        LoadConfigFile  SetMainConfigFilePath   WriteConfigFile     ReadConfigFile
        LoadOlderConfigFiles    GetOlderRegistryData

    Configuration

See also: RegistryData  ReadConfigFile ErrorMessageProcA

;;


; Configuration tab:
[ConfigTabHandle: ?]

[FirstTab:   B$ 'Tree View', 0       FirstTabLen: len
 SecondTab:  B$ 'Sources Editor', 0  SecondTabLen: len
 ThirdTab:   B$ 'Bad Habits' 0       ThirdTabLen: len
 FourthTab:   B$ 'Colors' 0          FourthTabLen: len
 FifthTab:  B$ 'Help Files' 0        FifthTabLen: len
 SixthTab:   B$ 'Companion Files' 0  SixthTabLen: len
 SeventhTab:   B$ 'User Menu' 0      SeventhTabLen: len
 HeigthTab: B$ 'Pos' 0               HeigthTabLen: len
 NinethTab: B$ 'Lang' 0              NinethTabLen: len
 DBPMenuTab: B$ 'DBP' 0              DBPMenuLen: len
 APItab:     B$ 'API', 0             APItabLen: len]

[CalcLinkName: 'C:\Program Files\BaseCalc\BASECALC.EXE', 0  OnCalc: 0] ; If Link to...

[EntryPointLabel: B$ 'MAIN' 0 0 0 0 0 0 0 0 0 0
 EntryPointLabelLen: len]       ; upper case needed
;;
  Take care, that since the implementation of the "Tag Main NewName" Feature, this 
  'EntryPointLabelLen' can no more be used as such, and must be re-computed:
;;
[Tag_CallBackName: B$ 'MainWindowProc'  Tag_CallBackNameLen: len]

[TC_ITEM:
 TC_imask: &TCIF_TEXT__&TCIF_IMAGE   TC_lpReserved1: 0   TC_lpReserved2: 0
 TC_pszText: 0   TC_cchTextMax: 0    TC_iImage: 0-1      TC_lParam: 0]


 ________________________________________________________________________

[ConfigTabbedDialogHandle: ?    ConfigTabIndex: ?]

;;
    All the configuration data will be stored on a single structure. We need now to place it here (temporarily - 10/04/2025)

CfgData.NormalBackColor
CfgData.StatementColor
CfgData.CommentColor
CfgData.TextColor
CfgData.BracketColor
CfgData.DialogsBackColor
CfgData.WantSizeMarkerColor
CfgData.StringsLanguage
CfgData.NATION_LOGFONT
CfgData.UNICODE_EDITION_LOGFONT
CfgData.BlinkingCaretWanted
CfgData.CaretTime
CfgData.CompletionWanted
CfgData.cbbuffer_LOGFONT
CfgData.ScrollBarWanted
CfgData.ToolBarWanted
CfgData.EditorLOGFONT
CfgData.MaxBackUp
CfgData.WindowX
CfgData.WindowY
CfgData.WindowW
CfgData.WindowH
CfgData.SaveMainPosFlag
CfgData.IsMaximizedFlag
CfgData.ShowOrphan
CfgData.ShowLabelsOnce
CfgData.AutoHideTreeView
CfgData.AutoRebuildTreeView
CfgData.TreeWidth
CfgData.AutoIndentFlag
CfgData.TabSpacesSize
CfgData.CtrlYflag
CfgData.LoadMRU
CfgData.BlockAutoDelete
CfgData.NoVirtualLimit
CfgData.WithControlA
CfgData.SecurityWanted
CfgData.SoundsWanted
CfgData.UseGlobalSym_Dollar
CfgData.WriteCheckerWanted
CfgData.GlobalSymbolPrefix
CfgData.CalcName
CfgData.EquatesName
CfgData.F2Name
CfgData.B_U_AsmName
CfgData.Win32HlpName
CfgData.MmediaHlpName
CfgData.OpenGlHlpName
CfgData.DxHlpName
CfgData.WinsockHlpName
CfgData.SDLRefName
CfgData.sqliteName
CfgData.DevILName
CfgData.ClipName
CfgData.UserMenu0String
CfgData.UserMenu1String
CfgData.UserMenu2String
CfgData.UserMenu3String
CfgData.UserMenu4String
CfgData.UserMenu5String
CfgData.UserMenu6String
CfgData.UserMenu7String
CfgData.UserMenu8String
CfgData.UserMenu9String
CfgData.UserMenu0Path
CfgData.UserMenu1Path
CfgData.UserMenu2Path
CfgData.UserMenu3Path
CfgData.UserMenu4Path
CfgData.UserMenu5Path
CfgData.UserMenu6Path
CfgData.UserMenu7Path
CfgData.UserMenu8Path
CfgData.UserMenu9Path
CfgData.MRU1
CfgData.MRU2
CfgData.MRU3
CfgData.MRU4
CfgData.DBPMenuOn
CfgData.ApiCheckFlag

;;


; Displacements for the CfgData structure
[CfgData.MagicSignatureDis 0
 CfgData.MajorVersionDis 4
 CfgData.MinorVersionDis 8
 CfgData.NormalBackColorDis 12
 CfgData.StatementColorDis 16
 CfgData.CommentColorDis 20
 CfgData.TextColorDis 24
 CfgData.BracketColorDis 28
 CfgData.DialogsBackColorDis 32
 CfgData.WantSizeMarkerColorDis 36
 CfgData.StringsLanguageDis 40
 CfgData.pNATION_LOGFONTDis 44
 CfgData.pUNICODE_EDITION_LOGFONTDis 48
 CfgData.BlinkingCaretWantedDis 52
 CfgData.CaretTimeDis 56
 CfgData.CompletionWantedDis 60
 CfgData.pcbbuffer_LOGFONTDis 64
 CfgData.ScrollBarWantedDis 68
 CfgData.ToolBarWantedDis 72
 CfgData.pEditorLOGFONTDis 76
 CfgData.pMaxBackUpDis 80
 CfgData.WindowXDis 84
 CfgData.WindowYDis 88
 CfgData.WindowWDis 92
 CfgData.WindowHDis 96
 CfgData.SaveMainPosFlagDis 100
 CfgData.IsMaximizedFlagDis 104
 CfgData.ShowOrphanDis 108
 CfgData.ShowLabelsOnceDis 112
 CfgData.AutoHideTreeViewDis 116
 CfgData.AutoRebuildTreeViewDis 120
 CfgData.TreeWidthDis 124
 CfgData.AutoIndentFlagDis 128
 CfgData.TabSpacesSizeDis 132
 CfgData.CtrlYflagDis 136
 CfgData.LoadMRUDis 140
 CfgData.BlockAutoDeleteDis 144
 CfgData.NoVirtualLimitDis 148
 CfgData.WithControlADis 152
 CfgData.SecurityWantedDis 156
 CfgData.SoundsWantedDis 160
 CfgData.UseGlobalSym_DollarDis 164
 CfgData.WriteCheckerWantedDis 168
 CfgData.GlobalSymbolPrefixDis 172
 CfgData.pCalcNameDis 176
 CfgData.pEquatesNameDis 180
 CfgData.pF2NameDis 184
 CfgData.pB_U_AsmNameDis 188
 CfgData.pWin32HlpNameDis 192
 CfgData.pMmediaHlpNameDis 196
 CfgData.pOpenGlHlpNameDis 200
 CfgData.pDxHlpNameDis 204
 CfgData.pWinsockHlpNameDis 208
 CfgData.pSDLRefNameDis 212
 CfgData.psqliteNameDis 216
 CfgData.pDevILNameDis 220
 CfgData.pClipNameDis 224
 CfgData.UserMnuDataCntDis 228
 CfgData.pArrayUserMnuDataDis 232
 CfgData.MRUCntDis 236
 CfgData.pArrayMRUDis 240
 CfgData.DBPMenuOnDis 244
 CfgData.ApiCheckFlagDis 248]

[Size_Of_CfgData 252]

[CFG_MAJOR_VER 1]
[CFG_MINOR_VER 2]

[CfgData:
 CfgData.MagicSignature: B$ 'RCFG'
 CfgData.MajorVersion: D$ CFG_MAJOR_VER
 CfgData.MinorVersion: D$ CFG_MINOR_VER
 CfgData.NormalBackColor:   B$ 255, 255, 255, 0      ; white BackGround color (Default: light yellow) RGBA format (It is COLORREF, but the byte order is the same except it don´ uses alpha)
 CfgData.StatementColor:    B$ 0, 0, 0, 0            ; black for instructions  RGBA format (It is COLORREF, but the byte order is the same except it don´ uses alpha)
 CfgData.CommentColor:      B$ 0, 0, 130, 0          ; blue for comments RGBA format  (It is COLORREF, but the byte order is the same except it don´ uses alpha)
 CfgData.TextColor:         B$ 0, 100, 0, 0          ; 'green' for text  RGBA format (It is COLORREF, but the byte order is the same except it don´ uses alpha)
 CfgData.BracketColor:      B$ 160, 0, 0, 0          ; [red] for Data / Equates / Macros RGBA format (It is COLORREF, but the byte order is the same except it don´ uses alpha)
 CfgData.DialogsBackColor:  B$ 242, 252, 255, 0      ; For Edit Controls, List Boxes (Default: Light Blue) RGBA format (It is COLORREF, but the byte order is the same except it don´ uses alpha)
 CfgData.WantSizeMarkerColor: D$ &TRUE
 CfgData.StringsLanguage: B$ '.en', 0                ; replace later for an equate
 CfgData.pNATION_LOGFONT: D$ CfgData.NATION_LOGFONT  ; EditorLOGFONT
 CfgData.pUNICODE_EDITION_LOGFONT: D$ CfgData.UNICODE_EDITION_LOGFONT
 CfgData.BlinkingCaretWanted: D$ &FALSE
 CfgData.CaretTime: D$ 600
 CfgData.CompletionWanted: D$ &FALSE
 CfgData.pcbbuffer_LOGFONT: D$ CfgData.CbBuffer_LOGFONT
 CfgData.ScrollBarWanted: D$ &TRUE
 CfgData.ToolBarWanted: D$ &FALSE
 CfgData.pEditorLOGFONT: D$ CfgData.EditorLOGFONT
 CfgData.pMaxBackUp: D$ 10;CfgData.MaxBackUp ; replace later for an integer
 CfgData.WindowX: D$ 5
 CfgData.WindowY: D$ 2
 CfgData.WindowW: D$ 790
 CfgData.WindowH: D$ 595
 CfgData.SaveMainPosFlag: D$ &FALSE
 CfgData.IsMaximizedFlag: D$ &SW_SHOWNORMAL ; Replace laterfor only TRUE or FALSE
 CfgData.ShowOrphan: D$ &FALSE
 CfgData.ShowLabelsOnce: D$ &TRUE
 CfgData.AutoHideTreeView: D$ &FALSE
 CfgData.AutoRebuildTreeView: D$ &FALSE
 CfgData.TreeWidth: D$ 0
 CfgData.AutoIndentFlag: D$ &TRUE
 CfgData.TabSpacesSize: D$ 4
 CfgData.CtrlYflag: D$ &FALSE
 CfgData.LoadMRU: D$ &FALSE
 CfgData.BlockAutoDelete: D$ &FALSE
 CfgData.NoVirtualLimit: D$ &FALSE
 CfgData.WithControlA: D$ &FALSE
 CfgData.SecurityWanted: D$ &FALSE
 CfgData.SoundsWanted: D$ &TRUE
 CfgData.UseGlobalSym_Dollar: D$ &FALSE
 CfgData.WriteCheckerWanted: D$ &FALSE ; Temporary locked. ('WriteChecker' ---> toDo as a Hook).
 CfgData.GlobalSymbolPrefix: D$ GLOBAL_SYM_DOLLAR     ; 36 or 167 ($ Dollar or § Paragraph)
 CfgData.pCalcName: D$ CfgData.CalcName
 CfgData.pEquatesName: D$ CfgData.EquatesName
 CfgData.pF2Name: D$ CfgData.F2Name
 CfgData.pB_U_AsmName: D$ CfgData.B_U_AsmName
 CfgData.pWin32HlpName: D$ CfgData.Win32HlpName
 CfgData.pMmediaHlpName: D$ CfgData.MmediaHlpName
 CfgData.pOpenGlHlpName: D$ CfgData.OpenGlHlpName
 CfgData.pDxHlpName: D$ CfgData.DxHlpName
 CfgData.pWinsockHlpName: D$ CfgData.WinsockHlpName
 CfgData.pSDLRefName: D$ CfgData.SDLRefName
 CfgData.psqliteName: D$ CfgData.sqliteName
 CfgData.pDevILName: D$ CfgData.DevILName
 CfgData.pClipName: D$ CfgData.ClipName
 CfgData.UserMnuDataCnt: D$ MAX_CFG_USER_MENUS
 CfgData.pArrayUserMnuData: D$ CfgData.ArrayUserMenu
 CfgData.MRUCnt: D$ MAX_CFG_MRU
 CfgData.pArrayMRU: D$ CfgData.ArrayMRU
 CfgData.DBPMenuOn: D$ DOUBLE_CLICK_ACTION
 CfgData.ApiCheckFlag: D$ 0] ; 0 // &DONT_RESOLVE_DLL_REFERENCES // No Verification Consider modifying CFG_DLL_CHECK_NORMAL to 0, 1, 2

; followed by a array of ArrayUserMenu structures. Currently 10 are allowed
[MAX_CFG_USER_MENUS 10]

[CfgData.ArrayUserMenu:
 CfgData.pUserMenu0String:  D$ CfgData.UserMenu0String
 CfgData.pUserMenu0Path:    D$ CfgData.UserMenu0Path
 CfgData.pUserMenu1String:  D$ CfgData.UserMenu1String
 CfgData.pUserMenu1Path:    D$ CfgData.UserMenu1Path
 CfgData.pUserMenu2String:  D$ CfgData.UserMenu2String
 CfgData.pUserMenu2Path:    D$ CfgData.UserMenu2Path
 CfgData.pUserMenu3String:  D$ CfgData.UserMenu3String
 CfgData.pUserMenu3Path:    D$ CfgData.UserMenu3Path
 CfgData.pUserMenu4String:  D$ CfgData.UserMenu4String
 CfgData.pUserMenu4Path:    D$ CfgData.UserMenu4Path
 CfgData.pUserMenu5String:  D$ CfgData.UserMenu5String
 CfgData.pUserMenu5Path:    D$ CfgData.UserMenu5Path
 CfgData.pUserMenu6String:  D$ CfgData.UserMenu6String
 CfgData.pUserMenu6Path:    D$ CfgData.UserMenu6Path
 CfgData.pUserMenu7String:  D$ CfgData.UserMenu7String
 CfgData.pUserMenu7Path:    D$ CfgData.UserMenu7Path
 CfgData.pUserMenu8String:  D$ CfgData.UserMenu8String
 CfgData.pUserMenu8Path:    D$ CfgData.UserMenu8Path
 CfgData.pUserMenu9String:  D$ CfgData.UserMenu9String
 CfgData.pUserMenu9Path:    D$ CfgData.UserMenu9Path
]

[ArrayUserMenu.StringDis 0
 ArrayUserMenu.PathDis 4]
[Size_Of_ArrayUserMenu 8]

[MAX_CFG_MRU 4]

[CfgData.ArrayMRU:
 CfgData.pMRU1: D$ CfgData.MRU1
 CfgData.pMRU2: D$ CfgData.MRU2
 CfgData.pMRU3: D$ CfgData.MRU3
 CfgData.pMRU4: D$ CfgData.MRU4
 CfgData.pMRU5: D$ CfgData.MRU5
 CfgData.pMRU6: D$ CfgData.MRU6
 CfgData.pMRU7: D$ CfgData.MRU7
 CfgData.pMRU8: D$ CfgData.MRU8
 CfgData.pMRU9: D$ CfgData.MRU9
 CfgData.pMRU10: D$ CfgData.MRU10
 CfgData.pMRU11: D$ CfgData.MRU11
 CfgData.pMRU12: D$ CfgData.MRU12
 CfgData.pMRU13: D$ CfgData.MRU13
 CfgData.pMRU14: D$ CfgData.MRU14
 CfgData.pMRU15: D$ CfgData.MRU15
 CfgData.pMRU16: D$ CfgData.MRU16
 CfgData.pMRU17: D$ CfgData.MRU17
 CfgData.pMRU18: D$ CfgData.MRU18
 CfgData.pMRU19: D$ CfgData.MRU19
 CfgData.pMRU20: D$ CfgData.MRU20]


[CfgData.NATION_LOGFONT: ; EditorLOGFONT
 @lfHeight: D$ 0
 @lfWidth: D$ 0
 @lfEscapement: D$ 0
 @lfOrientation: D$ 0
 @lfWeight: D$ 0
 @lfItalic: B$ 0
 @lfUnderline: B$ 0
 @lfStrikeOut: B$ 0
 @lfCharSet: B$ 0
 @lfOutPrecision: B$ 0
 @lfClipPrecision: B$ 0
 @lfQuality: B$ 0
 @lfPitchAndFamily: B$ 0
 @lfFaceName: B$ 0 #&LF_FACESIZE]

[CfgData.UNICODE_EDITION_LOGFONT:
 @lfHeight: D$ 0
 @lfWidth: D$ 0
 @lfEscapement: D$ 0
 @lfOrientation: D$ 0
 @lfWeight: D$ 0
 @lfItalic: B$ 0
 @lfUnderline: B$ 0
 @lfStrikeOut: B$ 0
 @lfCharSet: B$ 0
 @lfOutPrecision: B$ 0
 @lfClipPrecision: B$ 0
 @lfQuality: B$ 0
 @lfPitchAndFamily: B$ 0
 @lfFaceName: U$ 0 #&LF_FACESIZE]


[CfgData.CbBuffer_LOGFONT:
 @lfHeight: D$ 0-19      ; (-19) (for details, see "LOGFONT" in win32.hlp)
 @lfWidth: D$ 0
 @lfEscapement: D$ 0
 @lfOrientation: D$ 0
 @lfWeight: D$ 400
 @lfItalic: B$ 0
 @lfUnderline: B$ 0
 @lfStrikeOut: B$ 0
 @lfCharSet: B$ 0
 @lfOutPrecision: B$ &OUT_STROKE_PRECIS
 @lfClipPrecision: B$ &CLIP_STROKE_PRECIS
 @lfQuality: B$ &DRAFT_QUALITY
 @lfPitchAndFamily: B$ (&FF_MODERN+&FIXED_PITCH)
 @lfFaceName: B$ 'Courier New'
 @Trailing1: B$ 0 #(&LF_FACESIZE-11)]


[CfgData.EditorLOGFONT:
 @lfHeight: D$ (0-15)   ; ~11pt at 96 DPI
 @lfWidth: D$ 0
 @lfEscapement: D$ 0
 @lfOrientation: D$ 0
 @lfWeight: D$ &FW_NORMAL  ; Normal weight (400)
 @lfItalic: B$ 0
 @lfUnderline: B$ 0
 @lfStrikeOut: B$ 0
 @lfCharSet: B$ &ANSI_CHARSET   ; Explicitly ANSI for compatibility
 @lfOutPrecision: B$ &OUT_TT_PRECIS  ; Prefer TrueType fonts ; &OUT_STROKE_PRECIS
 @lfClipPrecision: B$ &CLIP_DEFAULT_PRECIS;&CLIP_STROKE_PRECIS
 @lfQuality: B$ &CLEARTYPE_QUALITY  ; Enable ClearType ; &DRAFT_QUALITY &ANTIALIASED_QUALITY
 @lfPitchAndFamily: B$ (&FF_MODERN+&FIXED_PITCH)
 @lfFaceName: B$ 'Consolas', 0;'Courier New', 0
 @Trailing: B$ 0 #(&LF_FACESIZE-9)];0 #(&LF_FACESIZE-11)]


[CfgData.MaxBackUp: B$ '0010', 0]

[Sz_CalcName: B$ 'Calc.exe', 0]
[Sz_EquatesName: B$ 'Equates.equ', 0]
[Sz_B_U_AsmName: B$ 'B_U_Asm.exe', 0]
[Sz_Win32HlpName: B$ 'Win32Help.pdf', 0]
[Sz_MmediaHlpName: B$ 'Mmedia.hlp', 0]
[Sz_OpenGlHlpName: B$ 'OpenGl.hlp', 0]
[Sz_DxHlpName: B$ 'directx.chm', 0]
[Sz_WinsockHlpName: B$ 'Winsock.hlp', 0]
[Sz_SDLRefName: B$ 'SDLRef.chm', 0]
[Sz_sqliteName: B$ 'sqlite.hlp', 0]
[Sz_DevILName: B$ 'DevIL.html', 0]
[Sz_ClipName: B$ 'Clip.txt', 0]


[CfgData.CalcName: B$ 0 #&MAX_PATH]
[CfgData.EquatesName: B$ 0 #&MAX_PATH]
[CfgData.F2Name: B$ 0 #&MAX_PATH]
[CfgData.B_U_AsmName: B$ 0 #&MAX_PATH]
[CfgData.Win32HlpName: B$ 0 #&MAX_PATH]
[CfgData.MmediaHlpName: B$ 0 #&MAX_PATH]
[CfgData.OpenGlHlpName: B$ 0 #&MAX_PATH]
[CfgData.DxHlpName: B$ 0 #&MAX_PATH]
[CfgData.WinsockHlpName: B$ 0 #&MAX_PATH]
[CfgData.SDLRefName: B$ 0 #&MAX_PATH]
[CfgData.sqliteName: B$ 0 #&MAX_PATH]
[CfgData.DevILName: B$ 0 #&MAX_PATH]
[CfgData.ClipName: B$ 0 #&MAX_PATH]

[USER_MNU_NAME_SIZE 32]

[CfgData.UserMenu0String: B$ 0 #USER_MNU_NAME_SIZE
 CfgData.UserMenu1String: B$ 0 #USER_MNU_NAME_SIZE
 CfgData.UserMenu2String: B$ 0 #USER_MNU_NAME_SIZE
 CfgData.UserMenu3String: B$ 0 #USER_MNU_NAME_SIZE
 CfgData.UserMenu4String: B$ 0 #USER_MNU_NAME_SIZE
 CfgData.UserMenu5String: B$ 0 #USER_MNU_NAME_SIZE
 CfgData.UserMenu6String: B$ 0 #USER_MNU_NAME_SIZE
 CfgData.UserMenu7String: B$ 0 #USER_MNU_NAME_SIZE
 CfgData.UserMenu8String: B$ 0 #USER_MNU_NAME_SIZE
 CfgData.UserMenu9String: B$ 0 #USER_MNU_NAME_SIZE]

[CfgData.UserMenu0Path: B$ 0 #&MAX_PATH
 CfgData.UserMenu1Path: B$ 0 #&MAX_PATH
 CfgData.UserMenu2Path: B$ 0 #&MAX_PATH
 CfgData.UserMenu3Path: B$ 0 #&MAX_PATH
 CfgData.UserMenu4Path: B$ 0 #&MAX_PATH
 CfgData.UserMenu5Path: B$ 0 #&MAX_PATH
 CfgData.UserMenu6Path: B$ 0 #&MAX_PATH
 CfgData.UserMenu7Path: B$ 0 #&MAX_PATH
 CfgData.UserMenu8Path: B$ 0 #&MAX_PATH
 CfgData.UserMenu9Path: B$ 0 #&MAX_PATH]

[CfgData.MRU1: B$ 0 #&MAX_PATH
 CfgData.MRU2: B$ 0 #&MAX_PATH
 CfgData.MRU3: B$ 0 #&MAX_PATH
 CfgData.MRU4: B$ 0 #&MAX_PATH
 CfgData.MRU5: B$ 0 #&MAX_PATH
 CfgData.MRU6: B$ 0 #&MAX_PATH
 CfgData.MRU7: B$ 0 #&MAX_PATH
 CfgData.MRU8: B$ 0 #&MAX_PATH
 CfgData.MRU9: B$ 0 #&MAX_PATH
 CfgData.MRU10: B$ 0 #&MAX_PATH
 CfgData.MRU11: B$ 0 #&MAX_PATH
 CfgData.MRU12: B$ 0 #&MAX_PATH
 CfgData.MRU13: B$ 0 #&MAX_PATH
 CfgData.MRU14: B$ 0 #&MAX_PATH
 CfgData.MRU15: B$ 0 #&MAX_PATH
 CfgData.MRU16: B$ 0 #&MAX_PATH
 CfgData.MRU17: B$ 0 #&MAX_PATH
 CfgData.MRU18: B$ 0 #&MAX_PATH
 CfgData.MRU19: B$ 0 #&MAX_PATH
 CfgData.MRU20: B$ 0 #&MAX_PATH]


____________________________________________________________________________________________________________________

; Tag Dialog 3000 >>> Main
; Tag Dialog 4000 >>> ListView
; Tag Dialog 4100 >>> Sources Editor
; Tag Dialog 4200 >>> Bad Habit
; Tag Dialog 4300 >>> Colors
; Tag Dialog 4400 >>> Help Files
; Tag Dialog 4500 >>> Companion Files
; Tag Dialog 4600 >>> User Menu
; Tag Dialog 4700 >>> Pos
; Tag Dialog 4800 >>> National Language
; Tag Dialog 4900 >>> Definition of the BP Menu
; sizez 325 180, 10 120 50 12, tab max 344x230
; 325*180 2 40
[IDD_MAIN_CONFIG 3000]
    [IDC_MAIN_CONFIG_TAB 100]
    [IDB_MAIN_CONFIG_OK 1]
    [IDB_MAIN_CONFIG_HELP 9]

[IDD_CONFIG_TREEVIEW 4000]
    [IDC_CFG_ORPHANS_NFO 10]
    [IDC_CFG_CHECK_LIST_ORPHANS 11]
    [IDC_CFG_CHECK_FIRST_CALLS 12]
    [IDC_CFG_CHECK_AUTOHIDE 13]
    [IDC_CFG_CHECK_REBUILD 14]

[IDD_CONFIG_SRC_EDITOR 4100]
    [IDC_CFG_TAB_SIZE_2_SPACES 11]
    [IDC_CFG_TAB_SIZE_4_SPACES 12]
    [IDC_CFG_TAB_SIZE_8_SPACES 13]
    [IDC_CFG_CHOOSE_FONT 20]
    [IDC_CFG_VERTICAL_SCROOLBAR 50]
    [IDC_CFG_SECURITY_NEEDED 51]
    [IDC_CFG_USE_DOLLAR_KEYBOARD 52]
    [IDC_CFG_AUTOINDENT 53]
    [IDC_CFG_LOAD_LAST_USED 54]
    [IDC_CFG_TOOLBAR_NEEDED 55]
    [IDC_CFG_SOUNDS_NEEDED 56]
    [IDC_CFG_CODE_COMPLETION 57]
    [IDC_CFG_GLOBAL_SYMBOL_PREFIX 58]
    [IDC_CFG_EDIT_CTRL_MAX_BACKUP_FILES 200]
    [IDC_CFG_BTN_MAX_BACKUP_FILES 201]
    [IDC_CFG_CHKBOX_BLINKING_ON 301]
    [IDC_CFG_EDIT_CTRL_BLINKING_CARET 302]
    [IDC_CFG_BTN_USE_BLINKING_CARET 303]

[IDD_CONFIG_BAD_HABITS 4200]
    [IDC_CFG_EDIT_CONTROL_BAD_HABITS_NFO 10]
    [IDC_CFG_CHK_BOX_DELETE_LINE 20]
    [IDC_CFG_CHK_BOX_AUTO_DELETIONS 21]
    [IDC_CFG_CHK_BOX_UNLIMITED_VIRTUAL_DATA 22]
    [IDC_CFG_CHK_BOX_SELECT_ALL 23]

[IDD_CONFIG_COLORS 4300]
    [IDC_CFG_BACKGROUND_COLOR 20]
    [IDC_CFG_CONTROL_BACK_COLOR 21]
    [IDC_CFG_STATEMENTS_COLOR 10]
    [IDC_CFG_COMMENTS_COLOR 11]
    [IDC_CFG_TEXT_COLOR 12]
    [IDC_CFG_BRACKETS_COLOR 13]
    [IDC_CFG_CHK_COLORED_SIZE_MARKER 30]

[IDD_CONFIG_HELP_FILES 4400]
    [IDC_CFG_EDITCTRL_WINAPI_HLP 111]
    [IDC_CFG_EDITCTRL_MMEDIA_HLP 112]
    [IDC_CFG_EDITCTRL_OPENGL_HLP 113]
    [IDC_CFG_EDITCTRL_WINSOCK_HLP 118]
    [IDC_CFG_EDITCTRL_DIRECTX_HLP 117]
    [IDC_CFG_EDITCTRL_SDL_HLP 119]
    [IDC_CFG_EDITCTRL_SQLITE_HLP 120]
    [IDC_CFG_EDITCTRL_DEVIL_HLP 121]

    [IDC_CFG_BTN_WINAPI_HLP 11]
    [IDC_CFG_BTN_MMEDIA_HLP 12]
    [IDC_CFG_BTN_OPENGL_HLP 13]
    [IDC_CFG_BTN_WINSOCK_HLP 18]
    [IDC_CFG_BTN_DIRECTX_HLP 17]
    [IDC_CFG_BTN_SDL_HLP 19]
    [IDC_CFG_BTN_SQLITE_HLP 20]
    [IDC_CFG_BTN_DEVIL_HLP 21]
    [IDC_CFG_BTN_FIND_HLP 500]

[IDD_CONFIG_COMPANION_FILES 4500]
    [IDC_CFG_BTN_CALC 10]
    [IDC_CFG_BTN_CLIP 11]
    [IDC_CFG_BTN_B_U_ASM 12]
    [IDC_CFG_BTN_RUN_FILES 13]
    [IDC_CFG_BTN_BROWSE_EQUATES 14]
    [IDC_CFG_EDITCTRL_CALC 100]
    [IDC_CFG_EDITCTRL_CLIP 101]
    [IDC_CFG_EDITCTRL_BUASM 102]
    [IDC_CFG_EDITCTRL_FILE_RUN 103]
    [IDC_CFG_EDITCTRL_BROWSE_EQUATE 104]

[IDD_CONFIG_USER_MENU 4600]
    [IDC_CFG_EDITCTRL_USER_MNU_NAME_0 10]
    [IDC_CFG_EDITCTRL_USER_MNU_NAME_1 11]
    [IDC_CFG_EDITCTRL_USER_MNU_NAME_2 12]
    [IDC_CFG_EDITCTRL_USER_MNU_NAME_3 13]
    [IDC_CFG_EDITCTRL_USER_MNU_NAME_4 14]
    [IDC_CFG_EDITCTRL_USER_MNU_NAME_5 15]
    [IDC_CFG_EDITCTRL_USER_MNU_NAME_6 16]
    [IDC_CFG_EDITCTRL_USER_MNU_NAME_7 17]
    [IDC_CFG_EDITCTRL_USER_MNU_NAME_8 18]

    [IDC_CFG_EDITCTRL_USER_MNU_PATH_0 210]
    [IDC_CFG_EDITCTRL_USER_MNU_PATH_1 211]
    [IDC_CFG_EDITCTRL_USER_MNU_PATH_2 212]
    [IDC_CFG_EDITCTRL_USER_MNU_PATH_3 213]
    [IDC_CFG_EDITCTRL_USER_MNU_PATH_4 214]
    [IDC_CFG_EDITCTRL_USER_MNU_PATH_5 215]
    [IDC_CFG_EDITCTRL_USER_MNU_PATH_6 216]
    [IDC_CFG_EDITCTRL_USER_MNU_PATH_7 217]
    [IDC_CFG_EDITCTRL_USER_MNU_PATH_8 218]

[IDD_CONFIG_POSITION 4700]
    [IDC_CFG_CHKBOX_MAXIMIZED 52]
    [IDC_CFG_CHKBOX_SAVE_POS 20]
    [IDC_CFG_BTN_XPOS 10]
    [IDC_CFG_BTN_YPOS 11]
    [IDC_CFG_BTN_WIDTH 12]
    [IDC_CFG_BTN_HEIGHT 13]

[IDD_CONFIG_LANGUAGE 4800]
    [IDC_CFG_BTN_ENGLISH 10]
    [IDC_CFG_BTN_FRENCH 11]
    [IDC_CFG_BTN_PORTUGUESE_BR 12]
    [IDC_CFG_BTN_SPANISH 13]
    [IDC_CFG_BTN_CHINESE 14]
    [IDC_CFG_BTN_ITALIAN 15]
    [IDC_CFG_BTN_GERMAN 16]
    [IDC_CFG_BTN_NORWEGIAN 17]
    [IDC_CFG_BTN_CATALAN 18]
    [IDC_CFG_LANG_NFO 100]

[IDD_CONFIG_DINAMIC_BREAKPOINT 4900]
    [IDC_CFG_BTN_DBL_CLICK 11]
    [IDC_CFG_BTN_RIGHT_CLICK 12]

[IDD_CONFIG_DLL_API 5000]
    [IDC_CFG_EDITCTRL_DLL_NFO 100]

[CfgDlgIds: D$ IDD_CONFIG_TREEVIEW, IDD_CONFIG_SRC_EDITOR, IDD_CONFIG_BAD_HABITS,
            D$ IDD_CONFIG_COLORS, IDD_CONFIG_HELP_FILES, IDD_CONFIG_COMPANION_FILES,
            D$ IDD_CONFIG_USER_MENU, IDD_CONFIG_POSITION, IDD_CONFIG_LANGUAGE,
            D$ IDD_CONFIG_DINAMIC_BREAKPOINT, IDD_CONFIG_DLL_API]

[hCfgTab: D$ 0] ; Handle of the Tab Control in the resource, that is inside the main Config Dialog

; Dimensions and position of the tab control
[CFGPOS:
 CFGPOS.cx: D$ 0
 CFGPOS.cy: D$ 0
 CFGPOS.width: D$ 0
 CFGPOS.height: D$ 0]

; ---------------------------------------------------------------------------
; Tool Bar and menu Variables

; Config Menus
[M04_Menu  5000                  M04_Import_Config_File  5001    M04_Close  5002
 M04_Exit  5003                  M04_Next_Tab  5004              M04_Previous_Tab  5005
 M04_First_Tab  5006             M04_Last_Tab  5007              M04_About  5008]

[CFGNDLG_TOOLBAR 700]

[CfgToolbarButtons:
    CFG_TB01.iBitmap: D$ 0
    CFG_TB01.idCommand: D$ M04_Import_Config_File
    CFG_TB01.fsState: B$ &TBSTATE_ENABLED
    CFG_TB01.fsStyle: B$ &BTNS_AUTOSIZE
    CFG_TB01._wPad1: W$ 0
    CFG_TB01.dwData: D$ 0
    CFG_TB01.iString: D$ 0

    CFG_TB02.iBitmap: D$ 1
    CFG_TB02.idCommand: D$ M04_Close
    CFG_TB02.fsState: B$ &TBSTATE_ENABLED
    CFG_TB02.fsStyle: B$ &BTNS_AUTOSIZE
    CFG_TB02._wPad1: W$ 0
    CFG_TB02.dwData: D$ 0
    CFG_TB02.iString: D$ 0

    CFG_TB03.iBitmap: D$ 2
    CFG_TB03.idCommand: D$ M04_Exit
    CFG_TB03.fsState: B$ &TBSTATE_ENABLED
    CFG_TB03.fsStyle: B$ &BTNS_AUTOSIZE
    CFG_TB03._wPad1: W$ 0
    CFG_TB03.dwData: D$ 0
    CFG_TB03.iString: D$ 0

    CFG_TB04.iBitmap: D$ 3
    CFG_TB04.idCommand: D$ M04_Next_Tab
    CFG_TB04.fsState: B$ &TBSTATE_ENABLED
    CFG_TB04.fsStyle: B$ &BTNS_AUTOSIZE
    CFG_TB04._wPad1: W$ 0
    CFG_TB04.dwData: D$ 0
    CFG_TB04.iString: D$ 0

    CFG_TB05.iBitmap: D$ 4
    CFG_TB05.idCommand: D$ M04_Previous_Tab
    CFG_TB05.fsState: B$ &TBSTATE_ENABLED
    CFG_TB05.fsStyle: B$ &BTNS_AUTOSIZE
    CFG_TB05._wPad1: W$ 0
    CFG_TB05.dwData: D$ 0
    CFG_TB05.iString: D$ 0

    CFG_TB06.iBitmap: D$ 5
    CFG_TB06.idCommand: D$ M04_First_Tab
    CFG_TB06.fsState: B$ &TBSTATE_ENABLED
    CFG_TB06.fsStyle: B$ &BTNS_AUTOSIZE
    CFG_TB06._wPad1: W$ 0
    CFG_TB06.dwData: D$ 0
    CFG_TB06.iString: D$ 0

    CFG_TB07.iBitmap: D$ 6
    CFG_TB07.idCommand: D$ M04_Last_Tab
    CFG_TB07.fsState: B$ &TBSTATE_ENABLED
    CFG_TB07.fsStyle: B$ &BTNS_AUTOSIZE
    CFG_TB07._wPad1: W$ 0
    CFG_TB07.dwData: D$ 0
    CFG_TB07.iString: D$ 0

    CFG_TB08.iBitmap: D$ 7
    CFG_TB08.idCommand: D$ M04_About
    CFG_TB08.fsState: B$ &TBSTATE_ENABLED
    CFG_TB08.fsStyle: B$ &BTNS_AUTOSIZE
    CFG_TB08._wPad1: W$ 0
    CFG_TB08.dwData: D$ 0
    CFG_TB08.iString: D$ 0]

[CFG_TOOLBAR_STYLE &WS_CHILD__&WS_VISIBLE__&TBSTYLE_FLAT__&TBSTYLE_LIST__&TBSTYLE_AUTOSIZE__&TBSTYLE_TRANSPARENT__&TBSTYLE_TOOLTIPS__&CCS_TOP__&TBSTYLE_WRAPABLE]
[CfgShowTBText: D$ 0]

[CfgTbOpen:      'Import Config File' 0
 CfgTbClose:     'Close' 0
 CfgTbExit:      'Exit' 0
 CfgTbNextTab:   'Goto Next tab' 0
 CfgTbPrevTab:   'Goto Previous tab' 0
 CfgTbFirstTab:  'Goto First tab' 0
 CfgTbLastTab:   'Goto Last tab' 0
 CfgTbAbout:     'About' 0]

[CfgToolBarButtonsNumber 8]

[CfgToolBarTipsStrings: CfgTbOpen       CfgTbClose      CfgTbExit       CfgTbNextTab
                        CfgTbPrevTab    CfgTbFirstTab   CfgTbLastTab    CfgTbAbout]

[IDB_CfgEnableTB 204]
[IDB_CfgDisableTB 205]
[CfgToolBar_ImageList: D$ 0]
[hCfgToolbar: D$ 0] ; Handle for the toolbar

[CFGTBWin_Cmd:
 CFGTBWin_Cmd.bWidth: D$ 32
 CFGTBWin_Cmd.dwStyle: D$ CFG_TOOLBAR_STYLE
 CFGTBWin_Cmd.hMenu: D$ CFGNDLG_TOOLBAR
 CFGTBWin_Cmd.hIml: D$ CfgToolBar_ImageList
 CFGTBWin_Cmd.ShowTxtFlag: D$ CfgShowTBText]

; ---------------------------------------------------------------------------
;  Config Tab Variables and structures

; Tab Selection
[CfgSelTab_Treeview 0]
[CfgSelTab_SrcEditor 1]
[CfgSelTab_BadHabits 2]
[CfgSelTab_Colors 3]
[CfgSelTab_HelpFiles 4]
[CfgSelTab_CompanionFiles 5]
[CfgSelTab_UserMenu 6]
[CfgSelTab_Position 7]
[CfgSelTab_Language 8]
[CfgSelTab_DinamicBreakpoint 9]
[CfgSelTab_DllApi 10]


[ConfigDialogHandle: D$ 0]
[hConfigMenu: D$ 0]

[CfgSelTab: D$ 0] ; Selection Tab Index for the Config.

[hCfgTabDlgArray:
 hCfgDlgTreeView:   D$ 0
 hCfgDlgSrcEditor:  D$ 0
 hCfgDlgBadHabits:  D$ 0
 hCfgDlgColors:     D$ 0
 hCfgDlgHelpFiles:  D$ 0
 hCfgDlgCompanion:  D$ 0
 hCfgDlgUserMenu:   D$ 0
 hCfgDlgPosition:   D$ 0
 hCfgDlgLanguage:   D$ 0
 hCfgDinamicBp:     D$ 0
 hCfgDllApi:        D$ 0]

[ConfigTabControl:
 ConfigTabControl.TCITEM: D$ ts
 ConfigTabControl.iMaskFlag: D$ &TCIF_TEXT__&TCIF_IMAGE
 ConfigTabControl.ImageList: D$ CfgTab_ImageList
 ConfigTabControl.TabsAmount: D$ ConfigTabCtrlNumber
 ConfigTabControl.StringArray: D$ CfgTabToolTipStrings
 ConfigTabControl.StringLenArray: D$ CfgTabToolTipStringsLen]

[ConfigTabCtrlNumber 11]

; Config Tab Dialog Messages and Data

[CfgTabTitle1: B$ "TreeView" 0
 CfgTabTitle1Len: D$ len]

[CfgTabTitle2: B$ "Sources Editor" 0
 CfgTabTitle2Len: D$ len]

[CfgTabTitle3: B$ "Bad Habits" 0
 CfgTabTitle3Len: D$ len]

[CfgTabTitle4: B$ "Colors" 0
 CfgTabTitle4Len: D$ len]

[CfgTabTitle5: B$ "Help Files" 0
 CfgTabTitle5Len: D$ len]

[CfgTabTitle6: B$ "Companion Files" 0
 CfgTabTitle6Len: D$ len]

[CfgTabTitle7: B$ "User Menu" 0
 CfgTabTitle7Len: D$ len]

[CfgTabTitle8: B$ "Position" 0
 CfgTabTitle8Len: D$ len]

[CfgTabTitle9: B$ "Language" 0
 CfgTabTitle9Len: D$ len]

[CfgTabTitle10: B$ "Dinamic BreakPoints" 0
 CfgTabTitle10Len: D$ len]

[CfgTabTitle11: B$ "Dll Api" 0
 CfgTabTitle11Len: D$ len]

[CfgTabToolTipStrings: D$ CfgTabTitle1, CfgTabTitle2, CfgTabTitle3, CfgTabTitle4, CfgTabTitle5, CfgTabTitle6,
                       D$ CfgTabTitle7, CfgTabTitle8, CfgTabTitle9, CfgTabTitle10, CfgTabTitle11]
[CfgTabToolTipStringsLen: D$ CfgTabTitle1Len, CfgTabTitle2Len, CfgTabTitle3Len, CfgTabTitle4Len, CfgTabTitle5Len, CfgTabTitle6Len,
                          D$ CfgTabTitle7Len, CfgTabTitle8Len, CfgTabTitle9Len, CfgTabTitle10Len, CfgTabTitle11Len]

[IDB_CfgTabEnable 202]
[IDB_CfgTabDisable 203]
[CfgTab_ImageList: D$ 0]

[hCfgDialogBrush: D$ 0]

Proc Configuration:
    Uses ecx, edx

    If D$ConfigDialogHandle = 0
        call 'USER32.DialogBoxParamA' D$hinstance, IDD_MAIN_CONFIG, &NULL, ConfigTabProc2, &NULL
    Else
        call BeepIt D$CfgData.SoundsWanted
    End_If

EndP
____________________________________________________________________________________________________________________
; SetupDLLXRefIATListview
Proc ConfigTabProc2:
    Arguments @Adressee, @Message, @wParam, @lParam
    Local @Index;, @BtnMsg, @BtnCtrlId

;    pushad

    ...If D@Message = &WM_INITDIALOG

        call 'GDI32.CreateSolidBrush' {RGB 50, 50, 50} | mov D$hCfgDialogBrush eax
        call 'USER32.GetMenu' D@Adressee | mov D$hConfigMenu eax

        ; Create the image list for Toolbar Control
        call CoolControlTB_CreateImageList CfgToolBar_ImageList, IDB_CfgEnableTB, IDB_CfgDisableTB, 32, 32, &ILC_COLOR32+&ILC_MASK, CfgToolBarButtonsNumber, CfgToolBarButtonsNumber
        ; Create the image list for Tab Control
        call CoolControlTB_CreateImageList CfgTab_ImageList, IDB_CfgTabEnable, IDB_CfgTabDisable, 32, 32, &ILC_COLOR32+&ILC_MASK, ConfigTabCtrlNumber, ConfigTabCtrlNumber

        call CoolControlDlg_CreateTab D@Adressee, IDC_MAIN_CONFIG_TAB, hCfgTab, ConfigTabControl
        ; Create the tab dialogs
        mov D@Index ConfigTabCtrlNumber
        xor ebx ebx
        .Do
            call 'user32.CreateDialogParamA' D$hInstance, D$CfgDlgIds+ebx*4, D$hCfgTab, CfgTabProc, 0
            mov D$hCfgTabDlgArray+ebx*4 eax
            inc ebx
            dec D@Index
        .Loop_Until D@Index = 0

        call 'USER32.SetClassLongA' D$hCfgTab, &GCL_HBRBACKGROUND, D$hCfgDialogBrush ; change the tab color
        call InittabTreeView2 D$hCfgDlgTreeView

        call GetWindowPos D@Adressee, CFGPOS

        ; Create the toolbar
        call CoolControlWin_CreateToolbar D@Adressee, hCfgToolbar, CfgToolbarButtons, CfgToolBarButtonsNumber, CfgToolBarTipsStrings, CFGTBWin_Cmd

        ; Initialize the Menu state
        call ConfigDialog_EnableContinueMenu D$hConfigMenu, D$hCfgToolbar, &FALSE
        call CfgDialog_EnableContinuePrevTabMenu D$hConfigMenu, D$hCfgToolbar, &FALSE

    ...Else_If D@Message = &WM_COMMAND                      ; User action

        ..If_Or D@wParam = &IDCANCEL, D@wParam = M04_Exit   ; User clicks on upper right [X] or Exited through the menu
            call 'COMCTL32.ImageList_Destroy' D$CfgTab_ImageList
            call 'COMCTL32.ImageList_Destroy' D$CfgToolBar_ImageList
            call 'GDI32.DeleteObject' D$hCfgDialogBrush
            call 'USER32.EndDialog' D@Adressee, &NULL
            mov D$ConfigDialogHandle 0
            mov D$hCfgDialogBrush 0
        ..Else_If D@wParam = M04_Next_Tab
            call CoolControlWin_StepNextTab D$hConfigMenu, D$hCfgToolbar, D$hCfgTab, CfgSelTab_DllApi, CfgSelTab, hCfgTabDlgArray
        ..Else_If D@wParam = M04_Previous_Tab
            call CoolControlWin_StepPreviousTab D$hConfigMenu, D$hCfgToolbar, D$hCfgTab, CfgSelTab_Treeview, CfgSelTab, hCfgTabDlgArray
        ..Else_If D@wParam = M04_First_Tab
            call CoolControlWin_StepFirstTab D$hConfigMenu, D$hCfgToolbar, D$hCfgTab, CfgSelTab_Treeview, CfgSelTab, hCfgTabDlgArray
        ..Else_If D@wParam = M04_Last_Tab
            call CoolControlWin_StepLastTab D$hConfigMenu, D$hCfgToolbar, D$hCfgTab, CfgSelTab_DllApi, CfgSelTab, hCfgTabDlgArray
        ..Else_If_Or D@wParam = &IDHELP, D@wParam = M04_About
            call Help D$hwnd, CfgData.B_U_AsmName, ConfigHelp, ContextHlpMessage
        ..Else_If D@wParam = &IDOK
            call UpdateRegistry ConfigFilePath
        ..End_If

    ...Else_If D@Message = &WM_NOTIFY

        call CfgDialog_OnNotify D@Adressee, D@lParam

    ...Else_If D@Message = &WM_SIZING

        ; To prevent the window becomes too small
        call 'FastCRT.LimitWindowSize' D@wParam, D@lParam, D$CFGPOS.width, D$CFGPOS.height
        ;popad |
        mov eax &TRUE | ExitP

    ; &NM_NCHITTEST, &WM_PRINTCLIENT &WM_SETTINGCHANGE, WM_GETFONT; not trugered
;    ...Else_If D@Message = &WM_SETFONT, &WM_NCHITTEST; trigered
;        mov eax eax
;    ...Else_If D@Message = &WM_SETFONT
;        mov eax eax
;        call 'GDI32.GetObjectA' D@wParam, Size_Of_LOGFONTA, LOGFONTA
;    ...Else_If D@Message = &WM_NCMOUSEMOVE
;    ...Else_If D@Message = &WM_MOUSEMOVE
    ...Else_If D@Message = &WM_CLOSE
        call 'COMCTL32.ImageList_Destroy' D$CfgTab_ImageList
        call 'COMCTL32.ImageList_Destroy' D$CfgToolBar_ImageList
        call 'GDI32.DeleteObject' D$hCfgDialogBrush
        call 'USER32.EndDialog' D@Adressee &NULL
        mov D$ConfigDialogHandle 0
        mov D$hCfgDialogBrush 0
;;
    ...Else_If D@Message = &WM_CTLCOLORSTATIC ; never called
        mov eax D$hCfgDialogBrush
        ExitP
;;

    ...Else_If D@Message = &WM_CTLCOLORBTN
        call ChangeButtonControlEx D@Adressee, D@wParam, D@lParam, {RGB 255,255,255}
        mov eax D$hCfgDialogBrush
        ExitP


;    ...Else_If D@Message = &WM_CTLCOLOREDIT ; never reached
;;
        ; this changes the color of a static control
        call 'user32.WindowFromDC' D@wParam
        call 'user32.GetWindowLongA' eax, &GWL_ID
        call ChangeStaticControl D@Adressee, D@wParam, D@lParam, eax, {RGB 255,255,255}
;;
;        call 'GDI32.SetBkColor' D@wParam, {RGB 50, 50, 50};, D$DialogsBackColor
;        mov eax D$hCfgDialogBrush;D$DialogsBackGroundBrushHandle
;        ExitP


    ...Else_If D@Message = &WM_CTLCOLORDLG ; changes the color of the whole dialog

;    ; 1st change the ex_style of all static controls
;    call 'user32.GetWindowLongA' D@Adressee, &GWL_EXSTYLE ;// get current window styles
;    or eax &WS_EX_TRANSPARENT
;    call 'user32.SetWindowLongA' D@Adressee, &GWL_EXSTYLE, eax ;// set the new header styles
        mov eax D$hCfgDialogBrush
        ExitP

    ...Else
        ;popad |
        mov eax &FALSE | ExitP

    ...End_If

    ;popad |
    mov eax &TRUE

EndP
____________________________________________________________________________________________________________________
; CoolControlTabChange_OnNotify
Proc CoolControlWin_StepNextTab:
    Arguments @hMenu, @hToolBar, @hTab, @LastTabIndex, @pTabSelected, @pTabDlgArray
    Local @SelectedTabIndex
    Uses ecx, edx, edi, ebx

    mov edi D@pTabSelected
    call CfgDialog_EnableContinuePrevTabMenu D@hMenu, D@hToolBar, &TRUE
    call 'USER32.SendMessageA' D@hTab, &TCM_GETCURSEL, 0, 0
    .If eax <> D@LastTabIndex
        inc eax
        call 'USER32.SendMessageA' D@hTab, &TCM_SETCURSEL, eax, eax
        inc eax
        If eax <> D$edi
            mov ebx D@pTabDlgArray
            mov D@SelectedTabIndex eax
            mov eax D$edi
            call 'USER32.ShowWindow' D$ebx+eax*4, &SW_HIDE
            mov eax D@SelectedTabIndex
            mov D$edi eax
            call 'USER32.ShowWindow' D$ebx+eax*4, &SW_SHOWDEFAULT
        End_If
    .End_If
    mov ecx D@LastTabIndex
    If D$edi = ecx
        call CfgDialog_EnableContinueNextTabMenu D@hMenu, D@hToolBar, &FALSE
    End_If

EndP
____________________________________________________________________________________________________________________

Proc CoolControlWin_StepPreviousTab:
    Arguments @hMenu, @hToolBar, @hTab, @FirstTabIndex, @pTabSelected, @pTabDlgArray
    Local @SelectedTabIndex
    Uses ecx, edx, edi, ebx

    mov edi D@pTabSelected
    call 'USER32.SendMessageA' D@hTab, &TCM_GETCURSEL, 0, 0
    .If eax <> D@FirstTabIndex
        dec eax
        call 'USER32.SendMessageA' D@hTab, &TCM_SETCURSEL, eax, eax
        dec eax
        If eax <> D$edi
            mov ebx D@pTabDlgArray
            mov D@SelectedTabIndex eax
            mov eax D$edi
            call 'USER32.ShowWindow' D$ebx+eax*4, &SW_HIDE
            mov eax D@SelectedTabIndex
            mov D$edi eax
            call 'USER32.ShowWindow' D$ebx+eax*4, &SW_SHOWDEFAULT
        End_If
        call CfgDialog_EnableContinueNextTabMenu D@hMenu, D@hToolBar, &TRUE
    .End_If
    mov ecx D@FirstTabIndex
    If D$edi = ecx
        call CfgDialog_EnableContinuePrevTabMenu D@hMenu, D@hToolBar, &FALSE
    End_If

EndP
____________________________________________________________________________________________________________________

Proc CoolControlWin_StepFirstTab:
    Arguments @hMenu, @hToolBar, @hTab, @FirstTabIndex, @pTabSelected, @pTabDlgArray
    Local @SelectedTabIndex
    Uses ecx, edx, edi, ebx

    mov edi D@pTabSelected
    call 'USER32.SendMessageA' D@hTab, &TCM_SETCURSEL, D@FirstTabIndex, D@FirstTabIndex
    mov eax D@FirstTabIndex
    If eax <> D$edi
        mov ebx D@pTabDlgArray
        mov D@SelectedTabIndex eax
        mov eax D$edi
        call 'USER32.ShowWindow' D$ebx+eax*4, &SW_HIDE
        mov eax D@SelectedTabIndex
        mov D$edi eax
        call 'USER32.ShowWindow' D$ebx+eax*4, &SW_SHOWDEFAULT
    End_If
    call CfgDialog_EnableContinueNextTabMenu D@hMenu, D@hToolBar, &TRUE
    call CfgDialog_EnableContinuePrevTabMenu D@hMenu, D@hToolBar, &FALSE

EndP
____________________________________________________________________________________________________________________

Proc CoolControlWin_StepLastTab:
    Arguments @hMenu, @hToolBar, @hTab, @LastTabIndex, @pTabSelected, @pTabDlgArray
    Local @SelectedTabIndex
    Uses ecx, edx, edi, ebx

    mov edi D@pTabSelected
    call 'USER32.SendMessageA' D@hTab, &TCM_SETCURSEL, D@LastTabIndex, D@LastTabIndex
    mov eax D@LastTabIndex
    If eax <> D$edi
        mov ebx D@pTabDlgArray
        mov D@SelectedTabIndex eax
        mov eax D$edi
        call 'USER32.ShowWindow' D$ebx+eax*4, &SW_HIDE
        mov eax D@SelectedTabIndex
        mov D$edi eax
        call 'USER32.ShowWindow' D$ebx+eax*4, &SW_SHOWDEFAULT
    End_If
    call CfgDialog_EnableContinueNextTabMenu D@hMenu, D@hToolBar, &FALSE
    call CfgDialog_EnableContinuePrevTabMenu D@hMenu, D@hToolBar, &TRUE

EndP
____________________________________________________________________________________________________________________

; See also the key controls for this in: ProcessEditorCharInput

Proc CfgDialog_OnNotify:
    Arguments @Adressee, @Notification
    Uses ecx, edx, ebx

    mov ebx D@Notification
    mov edx D$ebx+NMHDR.idFromDis
    mov eax D$ebx+NMHDR.codeDis

    ...If edx = IDC_MAIN_CONFIG_TAB
        ..If eax = &TCN_SELCHANGE
            call CoolControlTabChange_OnNotify D@Notification, CfgSelTab, hCfgTabDlgArray
            mov ebx hCfgTabDlgArray
            mov eax D$CfgSelTab
            .If eax = CfgSelTab_Treeview
                call InittabTreeView2 D$ebx+eax*4
            .Else_If eax = CfgSelTab_SrcEditor
                call InitTabTextEditor2 D$ebx+eax*4
            .Else_If eax = CfgSelTab_BadHabits
                call InitBadHabits2 D$ebx+eax*4
            .Else_If eax = CfgSelTab_Colors
                call InitTabColors2 D$ebx+eax*4
            .Else_If eax = CfgSelTab_HelpFiles
                call InitTabHelpFiles2 D$ebx+eax*4
            .Else_If eax = CfgSelTab_CompanionFiles
                call InitTabOtherFiles2 D$ebx+eax*4
            .Else_If eax = CfgSelTab_UserMenu
                call InitTabUserMenu2 D$ebx+eax*4
            .Else_If eax = CfgSelTab_Position
                call InitTabPos2 D$ebx+eax*4
            .Else_If eax = CfgSelTab_Language
                call InitTabLang2 D$ebx+eax*4
            .Else_If eax = CfgSelTab_DinamicBreakpoint
                call InitTabDinamicBreakPoint D$ebx+eax*4
            .Else_If eax = CfgSelTab_DllApi
                call InitTabAPI2 D$ebx+eax*4
            .End_If
        ..End_If
;;
    .Else_If edx = IDC_LVIEW
        If eax = &LVN_COLUMNCLICK
            call CoolControl_ListViewAlternateSort ListViewLibSort, D@Notification, SortDecimal, D$hList, Lib_LVTotalCol
        Else_If eax = &NM_DBLCLK
            call SaveOneObjectFile D@Adressee
        End_If
;;
;    ...Else_If edx = IDC_CFG_TAB_SIZE_2_SPACES
;        mov ecx D$ebx+NMHDR.idFromDis
    ...Else_If eax = &TTN_NEEDTEXT

        If_And edx >= D$CFG_TB01.idCommand, edx <= D$CFG_TB08.idCommand
            call CoolControlTB_OnNotify D@Adressee, D@Notification, CfgToolbarButtons, CfgToolBarButtonsNumber, CfgToolBarTipsStrings
        Else_If_And edx >= CfgSelTab_Treeview, edx <= CfgSelTab_DllApi
            call CoolControlTabToolTip_OnNotify D@Notification, ConfigTabCtrlNumber, CfgTabToolTipStrings
        End_If

    ...End_If

EndP
____________________________________________________________________________________________________________________

;;
[M04_Menu  5000                  M04_Import_Config_File  5001    M04_Close  5002
 M04_Exit  5003                  M04_Next_Tab  5004              M04_Previous_Tab  5005
 M04_First_Tab  5006             M04_Last_Tab  5007              M04_About  5008]
;;
; Enable / Gray-out execution control commands.
Proc ConfigDialog_EnableContinueMenu:
    Arguments @hMenu, @hToolBar, @Enable
    Uses ecx, edx, ebx

    If D@Enable = 1
        mov ebx &MF_ENABLED
    Else
        mov ebx &MF_GRAYED
    EndIf

    call 'USER32.EnableMenuItem' D@hMenu, M04_Close, ebx

    call 'User32.SendMessageA' D@hToolBar, &TB_ENABLEBUTTON, M04_Close, D@Enable

  ; Invert
    If D@Enable = 1
        mov ebx &MF_GRAYED
        mov D@Enable 0
    Else
        mov ebx &MF_ENABLED
        mov D@Enable 1
    EndIf

EndP
____________________________________________________________________________________________

Proc CfgDialog_EnableContinueNextTabMenu:
    Arguments @hMenu, @hToolBar, @Enable

    If D@Enable = 1
        mov ebx &MF_ENABLED
    Else
        mov ebx &MF_GRAYED
    EndIf

    call 'USER32.EnableMenuItem' D@hMenu, M04_Next_Tab, ebx
    call 'User32.SendMessageA' D@hToolBar, &TB_ENABLEBUTTON, M04_Next_Tab, D@Enable

    call 'USER32.EnableMenuItem' D@hMenu, M03_Last_Tab, ebx
    call 'User32.SendMessageA' D@hToolBar, &TB_ENABLEBUTTON, M04_Last_Tab, D@Enable
  ; Invert
    If D@Enable = 1
        mov ebx &MF_GRAYED
        mov D@Enable 0
    Else
        mov ebx &MF_ENABLED
        mov D@Enable 1
    EndIf

EndP
____________________________________________________________________________________________

Proc CfgDialog_EnableContinuePrevTabMenu:
    Arguments @hMenu, @hToolBar, @Enable
    uses eax, ecx, edx

    If D@Enable = 1
        mov ebx &MF_ENABLED
    Else
        mov ebx &MF_GRAYED
    EndIf

    call 'USER32.EnableMenuItem' D@hMenu, M04_Previous_Tab, ebx
    call 'User32.SendMessageA' D@hToolBar, &TB_ENABLEBUTTON, M04_Previous_Tab, D@Enable

    call 'USER32.EnableMenuItem' D@hMenu, M04_First_Tab, ebx
    call 'User32.SendMessageA' D@hToolBar, &TB_ENABLEBUTTON, M04_First_Tab, D@Enable


  ; Invert
    If D@Enable = 1
        mov ebx &MF_GRAYED
        mov D@Enable 0
    Else
        mov ebx &MF_ENABLED
        mov D@Enable 1
    EndIf

EndP
____________________________________________________________________________________________________________________
; See SetupStringsRichEdit
Proc CfgTabProc:
    Arguments @hWin, @uMsg, @wParam, @lParam
    Local @BtnCtrlId, @BtnMsg
    Uses ecx, edx, ebx


    ...If D@uMsg = &WM_INITDIALOG
;        call 'user32.GetDC' D@hWin
;        call 'GDI32.SetBkColor' eax, {RGB 50, 50, 50}
        ;mov eax D@hWin
        ;.If eax = D$hCfgDlgTreeView
            ; see SetupStringsRichEdit
            call SetupRTFControls D@hWin, {RGB 255,255,255}, {RGB 50, 50, 50}
            ;call 'user32.GetDlgItem' D@hWin, IDC_CFG_ORPHANS_NFO
            ;call 'USER32.SendMessageA' eax, &EM_SETBKGNDCOLOR, 0, {RGB 50, 50, 50}

;        call 'USER32.SendMessageA' D@hRTF, &EM_SETBKGNDCOLOR, 0, D$esi+RTF_SETUP.ControlBackColorDis
;        call 'USER32.SendMessageA' D@lParam, &EM_SETSEL, 0-1, 0
;        call 'GDI32.SetBkColor' D@wParam, {RGB 50, 50, 50};D$DialogsBackColor; {RGB 50, 50, 50}

;        mov eax D$hCfgDialogBrush

;        mov eax D$DialogsBackGroundBrushHandle
        ;popad | mov eax D$DialogsBackGroundBrushHandle | ExitP
        mov eax &TRUE
    ...Else_If D@uMsg = &WM_COMMAND                      ; User action
        ;mov eax eax
        ;mov eax D@wParam | and D@wParam 0FFFF | shr eax 16
        LOWORD D@wParam | mov D@BtnCtrlId eax
        HIWORD D@wParam | mov D@BtnMsg eax
        mov eax D@hWin
        ..If D@BtnMsg = &BN_CLICKED
            .If eax = D$hCfgDlgTreeView
                call SetTreeView D@BtnCtrlId
            .Else_If eax = D$hCfgDlgSrcEditor
                call GetEditorConfig D@hWin, D@BtnCtrlId
            .Else_If eax = D$hCfgDlgBadHabits
                call SetBadHabits D@hWin, D@BtnCtrlId
            .Else_If eax = D$hCfgDlgColors
                call SetEditorColors D@hWin, D@BtnCtrlId
            .Else_If eax = D$hCfgDlgHelpFiles
                call SetConfigHlpFiles D@hWin, D@BtnCtrlId
            .Else_If eax = D$hCfgDlgCompanion
                call SetCompanionFiles D@hWin, D@BtnCtrlId
            .Else_If eax = D$hCfgDlgUserMenu
                mov eax eax
            .Else_If eax = D$hCfgDlgPosition
                mov eax eax
            .Else_If eax = D$hCfgDlgLanguage
                mov eax eax
            .Else_If eax = D$hCfgDinamicBp
                mov eax eax
            .Else_If eax = D$hCfgDllApi
                mov eax eax
            .End_If
        ..End_If
        mov eax &FALSE

    ...Else_If D@uMsg = &WM_NOTIFY
        call CfgDialog_OnNotify D@hWin, D@lParam
        mov eax &TRUE
    ...Else_If D@uMsg = &WM_CTLCOLORSTATIC
        ; this changes the color of a static control
        call 'user32.WindowFromDC' D@wParam
        call 'user32.GetWindowLongA' eax, &GWL_ID
        ;call ChangeStaticControl D@Adressee, D@wParam, D@lParam, IDC_STATIC_THUMBNAIL, {RGB 255,255,255}
        call ChangeStaticControl D@hWin, D@wParam, D@lParam, eax, {RGB 255,255,255}
        call 'GDI32.SetBkColor' D@wParam, {RGB 50, 50, 50}
        mov eax D$hCfgDialogBrush

    ...Else_If D@uMsg = &WM_CTLCOLORBTN
        call ChangeButtonControlEx D@hWin, D@wParam, D@lParam, {RGB 255,255,255}
        mov eax D$hCfgDialogBrush
        ExitP
;;
    ...Else_If D@uMsg = &WM_CTLCOLORBTN
        call 'GDI32.SetBkColor' D@wParam, {RGB 50, 50, 50}
        mov eax D$hCfgDialogBrush
;;

    ...Else_If D@uMsg = &WM_CTLCOLORDLG
        call 'GDI32.SetBkColor' D@wParam, {RGB 50, 50, 50}
        mov eax D$hCfgDialogBrush

    ...Else_If D@uMsg = &WM_CTLCOLOREDIT

        call 'GDI32.SetTextColor' D@wParam, {RGB 255, 255, 255}
        call 'GDI32.SetBkColor' D@wParam, {RGB 50, 50, 50}
        mov eax D$hCfgDialogBrush
    ...Else_If D@uMsg = &WM_DESTROY
        ; Destroy child windows
        call 'USER32.DestroyWindow' D@hWin
        mov eax &FALSE
    ...Else
        mov eax &FALSE
    ...End_If

EndP
____________________________________________________________________________________________________________________

Proc SetTreeView:
    Arguments @BtnCtrlId

    If D@BtnCtrlId = IDC_CFG_CHECK_LIST_ORPHANS     ; Check Orphans
        xor D$CfgData.ShowOrphan &TRUE
    Else_If D@BtnCtrlId = IDC_CFG_CHECK_FIRST_CALLS ; Check First call only
        xor D$CfgData.ShowLabelsOnce &TRUE
    Else_If D@BtnCtrlId = IDC_CFG_CHECK_AUTOHIDE    ; Check Tree View Auto-Hide
        call CloseTree
        xor D$CfgData.AutoHideTreeView &TRUE
    Else_If D@BtnCtrlId = IDC_CFG_CHECK_REBUILD     ; Rebuild tree after each Compilation
        xor D$CfgData.AutoRebuildTreeView &TRUE
    End_If

EndP
____________________________________________________________________________________________________________________

Proc GetEditorConfig:
    Argument @hWin, @BtnCtrlId

    ;mov eax D@BtnCtrlId
    .If D@BtnCtrlId = IDC_CFG_TAB_SIZE_2_SPACES     ; Tab is 2 spaces
        mov D$CfgData.TabSpacesSize 2
    .Else_If D@BtnCtrlId = IDC_CFG_TAB_SIZE_4_SPACES        ; Tab is 4 spaces
        mov D$CfgData.TabSpacesSize 4
    .Else_If D@BtnCtrlId = IDC_CFG_TAB_SIZE_8_SPACES                   ; Tab is 8 spaces
        mov D$CfgData.TabSpacesSize 8
    .Else_If D@BtnCtrlId = IDC_CFG_VERTICAL_SCROOLBAR
        ;call XorScrollBar
        xor D$CfgData.ScrollBarWanted &TRUE | call RedrawInterface
    .Else_If D@BtnCtrlId = IDC_CFG_SECURITY_NEEDED
        xor D$CfgData.SecurityWanted &TRUE
    .Else_If D@BtnCtrlId = IDC_CFG_USE_DOLLAR_KEYBOARD
        xor D$CfgData.UseGlobalSym_Dollar &TRUE
    .Else_If D@BtnCtrlId = IDC_CFG_AUTOINDENT                         ; Indent
        xor D$CfgData.AutoIndentFlag &TRUE
        On D$CfgData.AutoIndentFlag = &FALSE, mov D$AutoIndent 0
    .Else_If D@BtnCtrlId = IDC_CFG_LOAD_LAST_USED
        xor D$CfgData.LoadMRU &TRUE
    .Else_If D@BtnCtrlId = IDC_CFG_TOOLBAR_NEEDED
        ;call XorToolBar
        xor D$CfgData.ToolBarWanted &TRUE | call RedrawInterface
    .Else_If D@BtnCtrlId = IDC_CFG_SOUNDS_NEEDED
        xor D$CfgData.SoundsWanted &TRUE
    .Else_If D@BtnCtrlId = IDC_CFG_CODE_COMPLETION
        xor D$CfgData.CompletionWanted &TRUE
;    .Else_If D@BtnCtrlId = IDC_CFG_CHECKERS_WANTED ; To be developed
        ;xor D$CfgData.WriteCheckerWanted &TRUE
    .Else_If D@BtnCtrlId = IDC_CFG_GLOBAL_SYMBOL_PREFIX
        If D$CfgData.GlobalSymbolPrefix = GLOBAL_SYM_SECTION    ; Paragraph
            mov D$CfgData.GlobalSymbolPrefix GLOBAL_SYM_DOLLAR  ; Dollar
        Else
            mov D$CfgData.GlobalSymbolPrefix GLOBAL_SYM_SECTION
        End_If
    .Else_If D@BtnCtrlId = IDC_CFG_CHKBOX_BLINKING_ON
        ;call KillBlinkCursor D$hwnd
        xor D$CfgData.BlinkingCaretWanted &TRUE
        If D$CfgData.BlinkingCaretWanted = &TRUE
            call 'User32.GetDlgItemInt' D@hWin, IDC_CFG_EDIT_CTRL_BLINKING_CARET, 0, 0
            mov D$CfgData.CaretTime eax
            call ResetBlinkCursor D$hwnd
            ;call InitBlinkCursor D$hwnd
        Else
            call KillBlinkCursor D$hwnd
        End_If
        call AskForRedraw

    .Else_If D@BtnCtrlId = IDC_CFG_BTN_MAX_BACKUP_FILES
        call GetMaxBackUp D@hWin
    .Else_If D@BtnCtrlId = IDC_CFG_CHOOSE_FONT
        call SelectEditorFont D@hWin
    ;.Else
    ;    call CheckFontAndBlink D@hWin, D@BtnCtrlId
    .End_If

EndP
____________________________________________________________________________________________________________________

Proc GetMaxBackUp:
    Arguments @hWin
    Uses edx, ecx

;    mov D$CfgData.MaxBackUp 0
;    call 'USER32.GetDlgItemTextA' D$ConfigTabbedDialogHandle, IDC_CFG_EDIT_CTRL_MAX_BACKUP_FILES, CfgData.MaxBackUp, 5
    ; use CfgData.pMaxBackUp
    call 'USER32.GetDlgItemInt' D@hWin, IDC_CFG_EDIT_CTRL_MAX_BACKUP_FILES, 0, 0
    mov D$CfgData.MaxBackUp eax

;    On D$CfgData.MaxBackUp = 0, mov D$CfgData.MaxBackUp '0000'

;    While D$CfgData.MaxBackUp+3 = 0
;        shl D$CfgData.MaxBackUp 8 | mov D$CfgData.MaxBackUp '0'
;    End_While

;    call UpDateRegistry ConfigFilePath ; why here ?

EndP
____________________________________________________________________________________________________________________

Proc CheckFontAndBlink:
    Arguments @hWin, @BtnCtrlId

    .If D@BtnCtrlId > IDC_CFG_TAB_SIZE_8_SPACES
        If D@BtnCtrlId = IDC_CFG_CHOOSE_FONT
            call SelectEditorFont D@hWin
        Else
            call CheckBlinkCaret D@hWin, D@BtnCtrlId
        End_If
    .End_If

EndP
____________________________________________________________________________________________________________________

[CHOOSEFONTA.lStructSizeDis 0
 CHOOSEFONTA.hwndOwnerDis 4
 CHOOSEFONTA.hDCDis 8
 CHOOSEFONTA.lpLogFontDis 12
 CHOOSEFONTA.iPointSizeDis 16
 CHOOSEFONTA.FlagsDis 20
 CHOOSEFONTA.rgbColorsDis 24
 CHOOSEFONTA.lCustDataDis 28
 CHOOSEFONTA.lpfnHookDis 32
 CHOOSEFONTA.lpTemplateNameDis 36
 CHOOSEFONTA.hInstanceDis 40
 CHOOSEFONTA.lpszStyleDis 44
 CHOOSEFONTA.nFontTypeDis 48
 CHOOSEFONTA.AlignmentDis 50
 CHOOSEFONTA.nSizeMinDis 52
 CHOOSEFONTA.nSizeMaxDis 56]

[Size_Of_CHOOSEFONTA 60]
;;
[EditorCHOOSEFONT:
 @lStructSize: D$ len
 @hwndOwner: D$ 0
 @hDC: D$ &NULL
 @lpLogFont: D$ CfgData.EditorLOGFONT
 @iPointSize: D$ 0
 @Flags: D$ &CF_FIXEDPITCHONLY__&CF_SCREENFONTS__&CF_INITTOLOGFONTSTRUCT__&CF_APPLY__&CF_ENABLEHOOK__&CF_NOSIMULATIONS
 @rgbColors: D$ 0
 @lCustData: D$ 0
 @lpfnHook: D$ ChooseFontHook
 @lpTemplateName: D$ 0
 @hInstance: D$ 0
 @lpszStyle: D$ 0
 @nFontType: W$ &SCREEN_FONTTYPE
 @Alignment: W$ 0
 @nSizeMin: D$ 0
 @nSizeMax: D$ 0]
;;
Proc SelectEditorFont:
    Arguments @hWin
    Structure @CfntA 60, @CfntA.lStructSizeDis 0, @CfntA.hwndOwnerDis 4, @CfntA.hDCDis 8,
                         @CfntA.lpLogFontDis 12, @CfntA.iPointSizeDis 16, @CfntA.FlagsDis 20,
                         @CfntA.rgbColorsDis 24, @CfntA.lCustDataDis 28, @CfntA.lpfnHookDis 32,
                         @CfntA.lpTemplateNameDis 36, @CfntA.hInstanceDis 40, @CfntA.lpszStyleDis 44,
                         @CfntA.nFontTypeDis 48, @CfntA.AlignmentDis 50, @CfntA.nSizeMinDis 52,
                         @CfntA.nSizeMaxDis 56
    Uses ecx, edx

    call 'Rosmem.ZeroMemory' D@CfntA, Size_Of_CHOOSEFONTA
    mov D@CfntA.lStructSizeDis Size_Of_CHOOSEFONTA
    mov eax D@hWin | mov D@CfntA.hwndOwnerDis eax
    mov eax CfgData.EditorLOGFONT | mov D@CfntA.lpLogFontDis eax

    mov D@CfntA.FlagsDis &CF_SCALABLEONLY__&CF_TTONLY__&CF_INITTOLOGFONTSTRUCT__&CF_APPLY__&CF_FORCEFONTEXIST
    ;mov D@CfntA.FlagsDis &CF_FIXEDPITCHONLY__&CF_SCALABLEONLY__&CF_TTONLY__&CF_INITTOLOGFONTSTRUCT__&CF_APPLY__&CF_EFFECTS
    mov W@CfntA.nFontTypeDis &SCREEN_FONTTYPE


;    mov D@CfntA.FlagsDis &CF_FIXEDPITCHONLY__&CF_SCREENFONTS__&CF_INITTOLOGFONTSTRUCT__&CF_APPLY__&CF_ENABLEHOOK__&CF_NOSIMULATIONS
;    mov D@CfntA.FlagsDis &CF_FIXEDPITCHONLY__&CF_SCREENFONTS__&CF_INITTOLOGFONTSTRUCT__&CF_APPLY__&CF_NOSIMULATIONS
;    mov eax ChooseFontHook | mov D@CfntA.lpfnHookDis eax
;    mov W@CfntA.nFontTypeDis &SCREEN_FONTTYPE
    call 'Comdlg32.ChooseFontA' D@CfntA
    If eax = &TRUE
        call LoadFontFromConfig D$SrcEditor.EditWindowHandle
        ;call UpdateEditorFontMetrics  ; Explicit refresh
        ;call MainResize
        ;call 'User32.InvalidateRect' D$SrcEditor.EditWindowHandle, 0, &TRUE
        call AskForRedrawNow

    End_If

EndP
____________________________________________________________________________________________________________________

Proc CheckBlinkCaret:
    Arguments @hWin, @BtnCtrlId

    If D@BtnCtrlId = IDC_CFG_CHKBOX_BLINKING_ON
        call KillBlinkCursor D$hwnd
        xor D$CfgData.BlinkingCaretWanted &TRUE
        On D$CfgData.BlinkingCaretWanted = &TRUE, call InitBlinkCursor D$hwnd
        call AskForRedraw
    Else_If D@BtnCtrlId = IDC_CFG_BTN_USE_BLINKING_CARET
        call 'User32.GetDlgItemInt' D@hWin, IDC_CFG_EDIT_CTRL_BLINKING_CARET, 0, 0
        mov D$CfgData.CaretTime eax
        call ResetBlinkCursor D$hwnd
;    Else_If eax = IDC_CFG_CODE_COMPLETION
;        xor D$CfgData.CompletionWanted &TRUE
    End_If

EndP

____________________________________________________________________________________________________________________

Proc SetBadHabits:
    Arguments @hWin, @BtnCtrlId

    If D@BtnCtrlId = IDC_CFG_CHK_BOX_DELETE_LINE
        xor B$CfgData.CtrlYFlag &TRUE
    Else_If D@BtnCtrlId = IDC_CFG_CHK_BOX_AUTO_DELETIONS
        xor B$CfgData.BlockAutoDelete &TRUE
    Else_If D@BtnCtrlId = IDC_CFG_CHK_BOX_UNLIMITED_VIRTUAL_DATA
        xor B$CfgData.NoVirtualLimit &TRUE
    Else_If D@BtnCtrlId = IDC_CFG_CHK_BOX_SELECT_ALL
        xor B$CfgData.WithControlA &TRUE
    End_If
EndP
____________________________________________________________________________________________________________________

Proc SetEditorColors:
    Arguments @hWin, @BtnCtrlId

    .If D@BtnCtrlId = IDC_CFG_BACKGROUND_COLOR       ; D$Color1Handle
        call SetColor D@hWin, D$CfgData.NormalBackColor
        mov D$CfgData.NormalBackColor eax
        call ResetBackGroundColors
    .Else_If D@BtnCtrlId = IDC_CFG_STATEMENTS_COLOR  ; Color 2
        call SetColor D@hWin, D$CfgData.StatementColor
        mov D$CfgData.StatementColor eax
        call ResetBackGroundColors
    .Else_If D@BtnCtrlId = IDC_CFG_COMMENTS_COLOR    ; Color 3
        call SetColor D@hWin, D$CfgData.CommentColor
        mov D$CfgData.CommentColor eax
    .Else_If D@BtnCtrlId = IDC_CFG_TEXT_COLOR        ; Color 4
        call SetColor D@hWin, D$CfgData.TextColor
        mov D$CfgData.TextColor eax
    .Else_If D@BtnCtrlId = IDC_CFG_BRACKETS_COLOR    ; Color 5
        call SetColor D@hWin, D$CfgData.BracketColor
        mov D$CfgData.BracketColor eax
    .Else_If D@BtnCtrlId = IDC_CFG_CONTROL_BACK_COLOR    ; Color of Edit Controls, List Boxes,...
        call SetColor D@hWin, D$CfgData.DialogsBackColor
        mov D$CfgData.DialogsBackColor eax
        call ResetBackGroundColors
    .Else_If D@BtnCtrlId = IDC_CFG_CHK_COLORED_SIZE_MARKER
        xor D$CfgData.WantSizeMarkerColor &TRUE
    .End_If

    call AskForRedrawNow

EndP
____________________________________________________________________________________________________________________
;;
    See:    https://learn.microsoft.com/en-us/windows/win32/dlgbox/using-common-dialog-boxes?redirectedfrom=MSDN
            https://learn.microsoft.com/en-us/previous-versions/windows/embedded/ms928580(v=msdn.10)
            https://learn.microsoft.com/en-us/previous-versions/windows/embedded/ms928589(v=msdn.10)
;;

[CHOOSECOLORA.lStructSizeDis 0
 CHOOSECOLORA.hwndOwnerDis 4
 CHOOSECOLORA.hInstanceDis 8
 CHOOSECOLORA.rgbResultDis 12
 CHOOSECOLORA.lpCustColorsDis 16
 CHOOSECOLORA.FlagsDis 20
 CHOOSECOLORA.lCustDataDis 24
 CHOOSECOLORA.lpfnHookDis 28
 CHOOSECOLORA.lpTemplateNameDis 32]

[Size_Of_CHOOSECOLORA 36]

; Array of 4 COLORREF  values (0x00bbggrr) - Same as RGBA structure
[CustomColorsSet:
 CustomColorsSet.Color1: B$ 0, 0, 0, 0
 CustomColorsSet.Color2: B$ 0, 0, 0, 0
 CustomColorsSet.Color3: B$ 0, 0, 0, 0
 CustomColorsSet.Color4: B$ 0, 0, 0, 0]

Proc SetColor:
    Arguments @hWin, @ColorToSet
    Structure @cc 36, @cc.lStructSizeDis 0, @cc.hwndOwnerDis 4, @cc.hInstanceDis 8,
                                @cc.rgbResultDis 12, @cc.lpCustColorsDis 16, @cc.FlagsDis 20,
                                @cc.lCustDataDis 24, @cc.lpfnHookDis 28, @cc.lpTemplateNameDis 32

    call 'Rosmem.ZeroMemory' D@cc, Size_Of_CHOOSECOLORA
    mov D@cc.lStructSizeDis Size_Of_CHOOSECOLORA
    mov eax D@hWin | mov D@cc.hwndOwnerDis eax
    mov eax D$hInstance | mov D@cc.hInstanceDis eax
    mov eax D@ColorToSet | mov D@cc.rgbResultDis eax
    mov eax CustomColorsSet | mov D@cc.lpCustColorsDis eax
    mov D@cc.FlagsDis &CC_RGBINIT__&CC_FULLOPEN

    call 'COMDLG32.ChooseColorA' D@cc
    If eax = &FALSE
        mov eax D@ColorToSet    ; restore old color if no choice.
    Else
        mov eax D@cc.rgbResultDis;$CHOOSECOLORAPI_rgbResult
    End_If

EndP
____________________________________________________________________________________________________________________

Proc ResetBackGroundColors:
    Uses ecx, edx

    ; Delete old brushes (if they exist) and create new ones.
    If D$BackGroundBrushHandle <> 0
        call 'GDI32.DeleteObject' D$BackGroundBrushHandle
    End_If
    call 'GDI32.CreateSolidBrush' D$CfgData.NormalBackColor
    mov D$BackGroundBrushHandle eax

    If D$DialogsBackGroundBrushHandle <> 0
        call 'GDI32.DeleteObject' D$DialogsBackGroundBrushHandle
    End_If
    call 'GDI32.CreateSolidBrush' D$CfgData.DialogsBackColor
    mov D$DialogsBackGroundBrushHandle eax

    If D$CaretBrushHandle <> 0
        call 'GDI32.DeleteObject' D$CaretBrushHandle
    End_If
    call 'GDI32.CreateSolidBrush' D$CfgData.StatementColor
    mov D$CaretBrushHandle eax

    If D$BracketBrushHandle <> 0
        call 'GDI32.DeleteObject' D$BracketBrushHandle
    End_If
    call 'GDI32.CreateSolidBrush' D$CfgData.BracketColor
    mov D$BracketBrushHandle eax

EndP
____________________________________________________________________________________________________________________

Proc SetConfigHlpFiles:
    Arguments @hWin, @BtnCtrlId

    If D@BtnCtrlId = IDC_CFG_BTN_FIND_HLP
        call Help D$hwnd, CfgData.B_U_AsmName, HelPFiles, ContextHlpMessage
    Else
        call ConfigHelpFiles D@hWin, D@BtnCtrlId
    End_If

EndP
____________________________________________________________________________________________________________________

Proc ConfigHelpFiles:
    Arguments @hWin, @BtnCtrlId

    .If D@BtnCtrlId = IDC_CFG_BTN_WINAPI_HLP
        call InitTabHelpFiles D@hWin, IDC_CFG_EDITCTRL_WINAPI_HLP, CfgData.Win32HlpName
    .Else_If D@BtnCtrlId = IDC_CFG_BTN_MMEDIA_HLP
        call InitTabHelpFiles D@hWin, IDC_CFG_EDITCTRL_MMEDIA_HLP, CfgData.MmediaHlpName
    .Else_If D@BtnCtrlId = IDC_CFG_BTN_OPENGL_HLP
        call InitTabHelpFiles D@hWin, IDC_CFG_EDITCTRL_OPENGL_HLP, CfgData.OpenGlHlpName
    .Else_If D@BtnCtrlId = IDC_CFG_BTN_DIRECTX_HLP
        call InitTabHelpFiles D@hWin, IDC_CFG_EDITCTRL_DIRECTX_HLP, CfgData.DxHlpName
    .Else_If D@BtnCtrlId = IDC_CFG_BTN_WINSOCK_HLP
        call InitTabHelpFiles D@hWin, IDC_CFG_EDITCTRL_WINSOCK_HLP, CfgData.WinsockHlpName
    .Else_If D@BtnCtrlId = IDC_CFG_BTN_SDL_HLP
        call InitTabHelpFiles D@hWin, IDC_CFG_EDITCTRL_SDL_HLP, CfgData.SDLRefName
    .Else_If D@BtnCtrlId = IDC_CFG_BTN_SQLITE_HLP
        call InitTabHelpFiles D@hWin, IDC_CFG_EDITCTRL_SQLITE_HLP, CfgData.sqliteName
    .Else_If D@BtnCtrlId = IDC_CFG_BTN_DEVIL_HLP
        call InitTabHelpFiles D@hWin, IDC_CFG_EDITCTRL_DEVIL_HLP, CfgData.DevILName
    .End_If

EndP
____________________________________________________________________________________________________________________

Proc InitTabHelpFiles:
    Arguments @hWin, @EditCtrlId, @pTextToSet
    Uses ecx, edx

    call 'FastCRT.GetOpenFile' &NULL, D@pTextToSet, {B$ 'Choose the file to asign to the Menu', 0}, {B$ 'All Files', 0  '*.*', 0 0}, &NULL, &NULL
    If eax <> 0
        call 'USER32.SendDlgItemMessageA' D@hWin, D@EditCtrlId, &WM_SETTEXT 0, D@pTextToSet
        ;C_call 'FastCRT.FormatStr' edi, {'%s' 0}, {B$ "\Equates.equ", 0}
    End_If

EndP
____________________________________________________________________________________________________________________

Proc SetCompanionFiles:
    Arguments @hWin, @BtnCtrlId
    Uses ecx, edx
;;
    .If D@BtnCtrlId = IDC_CFG_BTN_BROWSE_EQUATES
L1:
        call BrowseForFolder D@hWin, PathTitle, FolderPath, PathInfo
        call VerifyEquatesPath
        On eax = &FALSE, jmp L1<
        On eax <> 0-1, jmp L1>
    .Else
        ; see InitTabHelpFiles
        call ConfigSearchFile       ; returns Ptr or 0 in eax
        On eax = 0, ExitP
        
    .End_If
L1:
;;
;    mov esi eax
    ...If D@BtnCtrlId = IDC_CFG_BTN_CALC
;        mov edi CfgData.CalcName
        call InitTabHelpFiles D@hWin, IDC_CFG_EDITCTRL_CALC, CfgData.CalcName
    ...Else_If D@BtnCtrlId = IDC_CFG_BTN_CLIP
        ;mov edi CfgData.ClipName
        call InitTabHelpFiles D@hWin, IDC_CFG_EDITCTRL_CLIP, CfgData.ClipName
    ...Else_If D@BtnCtrlId = IDC_CFG_BTN_B_U_ASM
        ;mov edi CfgData.B_U_AsmName
        call InitTabHelpFiles D@hWin, IDC_CFG_EDITCTRL_BUASM, CfgData.B_U_AsmName
    ...Else_If D@BtnCtrlId = IDC_CFG_BTN_RUN_FILES
        ;mov edi CfgData.F2Name
        call InitTabHelpFiles D@hWin, IDC_CFG_EDITCTRL_FILE_RUN, CfgData.F2Name
    ...Else_If D@BtnCtrlId = IDC_CFG_BTN_BROWSE_EQUATES
        ;mov edi CfgData.EquatesName
        call BrowseForFolder D@hWin, {B$ "Please choose the destination folder for your RosAsm files", 0}, CfgData.EquatesName,  {B$ "Select Project Location", 0}
        call VerifyEquatesPath CfgData.EquatesName
        .If_or eax = 0, eax = 0-1
        .Else
            ;call 'USER32.SendDlgItemMessageA' D@hWin, D@EditCtrlId, &WM_SETTEXT 0, FolderPath
        .End_if
    ...Else
        ExitP;jmp L2>
    ...End_If

ExitP
    Do
        lodsb | stosb
    Loop_Until al = 0
    call InitTabOtherFiles

;;
                pushad
                    push eax
                        If eax = IDC_CFG_BTN_BROWSE_EQUATES ; IDC_CFG_BTN_CALC
L1:                         call BrowseForFolder D@Adressee, PathTitle, FolderPath, PathInfo
                            call VerifyEquatesPath | On eax = &FALSE, jmp L1<
                                                     On eax <> 0-1, jmp L1>
                            pop eax | jmp L2>
                        Else
                            call ConfigSearchFile       ; returns Ptr or 0 in eax
                        End_If
L1:                 pop ebx
                    On eax = 0, jmp L2>>
                    mov esi eax
                    If ebx = 10
                        mov edi CfgData.CalcName
                    Else_If ebx = 11
                        mov edi CfgData.ClipName
                    Else_If ebx = 12
                        mov edi CfgData.B_U_AsmName
                    Else_If ebx = 13
                        mov edi CfgData.F2Name
                    Else_If ebx = 14
                        mov edi CfgData.EquatesName
                    Else
                        jmp L2>
                    End_If

                    Do
                        lodsb | stosb
                    Loop_Until al = 0

                    call InitTabOtherFiles
L2:             popad

;;

EndP
____________________________________________________________________________________________________________________

Proc InitTabOtherFiles:
    mov esi OthersFilesPathsPtrs, ebx IDC_CFG_EDITCTRL_CALC
L0: push ebx esi
        If D$esi = CfgData.EquatesName
            push esi
                mov esi CfgData.EquatesName
                While B$esi <> 0 | inc esi | End_While
                While D$esi <> 'Equa' | dec esi | End_While
                mov B$esi 0
            pop esi
        End_If
        call 'USER32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, ebx, &WM_SETTEXT, 0, D$esi
    pop esi ebx
    add esi 4 | inc ebx | cmp D$esi 0 | ja L0<

    mov esi CfgData.EquatesName
    While B$esi <> 0 | inc esi | End_While
    On D$esi+1 = 'quat', mov B$esi 'E'

EndP
____________________________________________________________________________________________________________________

;;
    hIcon - Handle to the Window were the control belong to
    hOldDC - Handle of thee Dc of the control as defined by WM_CTLCOLORBTN
    hCtrl - Handle to the Button control
;;

[LOGFONTA:
 LOGFONTA.lfHeight: D$ 0
 LOGFONTA.lfWidth: D$ 0
 LOGFONTA.lfEscapement: D$ 0
 LOGFONTA.lfOrientation: D$ 0
 LOGFONTA.lfWeight: D$ 0
 LOGFONTA.lfItalic: B$ 0
 LOGFONTA.lfUnderline: B$ 0
 LOGFONTA.lfStrikeOut: B$ 0
 LOGFONTA.lfCharSet: B$ 0
 LOGFONTA.lfOutPrecision: B$ 0
 LOGFONTA.lfClipPrecision: B$ 0
 LOGFONTA.lfQuality: B$ 0
 LOGFONTA.lfPitchAndFamily: B$ 0
 LOGFONTA.lfFaceName: B$ 0 #&LF_FACESIZE]

Proc DrawButtonEx:
    Arguments @hIcon, @hDCDest, @hCtrl
    Local @NewDC, @pvBits, @BtnWidth, @BtnHeight, @memBM, @hFont, @OldFont, @memBMOld, @BtnStatus, @IsGradientFill
    Structure @BtnRect 16, @BtnRect.leftDis 0,  @BtnRect.topDis 4,  @BtnRect.rightDis 8,  @BtnRect.bottomDis 12
    Uses ecx, edx, ebx

    mov D@IsGradientFill &FALSE ; later make it as a structure to be usd in the btn conrols
    mov D@BtnRect.leftDis 0
    mov D@BtnRect.topDis 0
    mov D@BtnRect.rightDis 0
    mov D@BtnRect.bottomDis 0

    call GetButtonStatus D@hCtrl
    mov D@BtnStatus eax

    ; 1st Create a compatible DC biased on the one from the control button. This Dc is the one we are going to paint in.
    call 'GDI32.CreateCompatibleDC' D@hDCDest | mov D@NewDC eax

    ; 2nd create a new font for the control and set it to our control....
    call CreateNewControlFontEx3 D@hCtrl, LOGFONTA | mov D@hFont eax
    call 'GDI32.SelectObject' D@NewDC, D@hFont
    mov D@OldFont eax


    ; Get the control dimensions and create a Dib image of it. So, we will retrieve their pixels to manipulate them directly
    lea ecx D@pvBits | mov D$ecx 0
    lea eax D@BtnWidth
    lea ebx D@BtnHeight
    call CreateDibButtonEx D@hCtrl, D@NewDC, D@BtnRect, eax, ebx, ecx, &FALSE, &TRUE
    mov D@memBM eax

    ; 3rd select the generated Dib image onto the Source Dc and save it to be blitted
    call 'GDI32.SelectObject' D@NewDC, D@memBM | mov D@memBMOld eax

    .If D@IsGradientFill = &FALSE
        ; Now we can start filling our pixels on the created image with whatever colorschema we like. Here i made a simple paint of
        ; the whole image with Red = 177, G = 179, B = 182
        mov eax D@BtnWidth | imul eax D@BtnHeight | shl eax 2
        call FastBtnFill D@pvBits, eax, {RGB 80,80,80}
    .Else
        call CreateGradientFill D@pvBits, D@BtnWidth, D@BtnHeight, {RGB 255,180, 0}, {RGB 180, 0,0}
    .End_If

    Test_If D@BtnStatus &BST_FOCUS
        call DrawFocusBtn D@NewDC, D@BtnWidth, D@BtnHeight, {RGB 0,0,0} ; here it is in RGB format
    Test_End

    Test_If D@BtnStatus &BST_PUSHED
        add D@BtnRect.leftDis 2
        add D@BtnRect.topDis 2
    Test_End
    call SetTextColorEx D@hCtrl, D@BtnRect, D@NewDC, {RGB 80,80,0}, &TRANSPARENT, {RGB 255,255,255} ; here color are in RGB format
    call PaintButton D@hCtrl, D@hDCDest, D@NewDC, D@BtnWidth, D@BtnHeight

    ; and finally start cleaning all of this
    call SafeCleanGDIObject D@NewDC, D@OldFont
    call SafeCleanGDIObject D@NewDC, D@memBMOld ; this will also delete the pixels RainbowData
    call 'GDI32.DeleteObject' D@memBM
    ; the new dc is no longer needed, since we blitted/painted onto the old one
    call 'GDI32.DeleteDC' D@NewDC

EndP
___________________________________________________________________________________________________________

Proc GetButtonStatus:
    Arguments @hCtrl
    Uses ecx, edx

    call 'USER32.SendMessageA' D@hCtrl, &BM_GETSTATE, 0, 0

EndP
___________________________________________________________________________________________________________

Proc CreateNewControlFontEx3:
    Arguments @hCtrl, @poldfontstruct
    Local @hFont, @NewFont
    Structure @LOGFONTA 60, @LOGFONTA.lfHeightDis 0,  @LOGFONTA.lfWidthDis 4, @LOGFONTA.lfEscapementDis 8,
                            @LOGFONTA.lfOrientationDis 12, @LOGFONTA.lfWeightDis 16, @LOGFONTA.lfItalicDis 20,
                            @LOGFONTA.lfUnderlineDis 21, @LOGFONTA.lfStrikeOutDis 22, @LOGFONTA.lfCharSetDis 23,
                            @LOGFONTA.lfOutPrecisionDis 24, @LOGFONTA.lfClipPrecisionDis 25, @LOGFONTA.lfQualityDis 26,
                            @LOGFONTA.lfPitchAndFamilyDis 27, @LOGFONTA.lfFaceNameDis 28
    Uses ecx, edx

    ; Retrieves the font with which the control is currently drawing its text.
    call 'USER32.SendMessageA' D@hCtrl, &WM_GETFONT, 0, 0
    If eax = &NULL
        ; if no font is found, get the system one
        call 'GDI32.GetStockObject' &SYSTEM_FONT
        mov ebx eax
        ; ... and apply it to our control
        call 'USER32.SendMessageA' D@hCtrl, &WM_SETFONT, eax, &TRUE
        mov eax ebx
    End_If
    On eax = 0, ExitP
    mov D@hFont eax

    call 'Rosmem.ZeroMemory' D@LOGFONTA, Size_Of_LOGFONTA

    mov edx D@poldfontstruct
    If D$edx+LOGFONTA.lfHeightDis = 0
        call 'GDI32.GetObjectA' D@hFont, Size_Of_LOGFONTA, D@LOGFONTA
        call 'RosMem.FastMemcpy' D@poldfontstruct, D@LOGFONTA, Size_Of_LOGFONTA
    End_If

    call 'GDI32.CreateFontIndirectA' D@poldfontstruct
    mov D@NewFont eax

    call 'GDI32.DeleteObject' D@hFont
    mov eax D@NewFont

EndP
____________________________________________________________________________________________________________________

[BITMAPINFO_V5.bmiHeaderV5.bv5SizeDis 0
 BITMAPINFO_V5.bmiHeaderV5.bv5WidthDis 4
 BITMAPINFO_V5.bmiHeaderV5.bv5HeightDis 8
 BITMAPINFO_V5.bmiHeaderV5.bv5PlanesDis 12
 BITMAPINFO_V5.bmiHeaderV5.bv5BitCountDis 14
 BITMAPINFO_V5.bmiHeaderV5.bV5CompressionDis 16
 BITMAPINFO_V5.bmiHeaderV5.bv5SizeImageDis 20
 BITMAPINFO_V5.bmiHeaderV5.bv5XPelsPerMeterDis 24
 BITMAPINFO_V5.bmiHeaderV5.bv5YPelsPerMeterDis 28
 BITMAPINFO_V5.bmiHeaderV5.bv5ClrUsedDis 32
 BITMAPINFO_V5.bmiHeaderV5.bv5ClrImportantDis 36
 BITMAPINFO_V5.bmiHeaderV5.bv5RedMaskDis 40
 BITMAPINFO_V5.bmiHeaderV5.bv5GreenMaskDis 44
 BITMAPINFO_V5.bmiHeaderV5.bv5BlueMaskDis 48
 BITMAPINFO_V5.bmiHeaderV5.bv5AlphaMaskDis 52
 BITMAPINFO_V5.bmiHeaderV5.bv5CSTypeDis 56
 BITMAPINFO_V5.bmiHeaderV5.bv5Endpoints.ciexyzRed.ciexyzXDis 60
 BITMAPINFO_V5.bmiHeaderV5.bv5Endpoints.ciexyzRed.ciexyzYDis 64
 BITMAPINFO_V5.bmiHeaderV5.bv5Endpoints.ciexyzRed.ciexyzZDis 68
 BITMAPINFO_V5.bmiHeaderV5.bv5Endpoints.ciexyzGreen.ciexyzXDis 72
 BITMAPINFO_V5.bmiHeaderV5.bv5Endpoints.ciexyzGreen.ciexyzYDis 76
 BITMAPINFO_V5.bmiHeaderV5.bv5Endpoints.ciexyzGreen.ciexyzZDis 80
 BITMAPINFO_V5.bmiHeaderV5.bv5Endpoints.ciexyzBlue.ciexyzXDis 84
 BITMAPINFO_V5.bmiHeaderV5.bv5Endpoints.ciexyzBlue.ciexyzYDis 88
 BITMAPINFO_V5.bmiHeaderV5.bv5Endpoints.ciexyzBlue.ciexyzZDis 92
 BITMAPINFO_V5.bmiHeaderV5.bv5GammaRedDis 96
 BITMAPINFO_V5.bmiHeaderV5.bv5GammaGreenDis 100
 BITMAPINFO_V5.bmiHeaderV5.bv5GammaBlueDis 104
 BITMAPINFO_V5.bmiHeaderV5.bV5IntentDis 108
 BITMAPINFO_V5.bmiHeaderV5.bV5ProfileDataDis 112
 BITMAPINFO_V5.bmiHeaderV5.bV5ProfileSizeDis 116
 BITMAPINFO_V5.bmiHeaderV5.bV5ReservedDis 120
 BITMAPINFO_V5.bmiColors.rgbBlueDis 124
 BITMAPINFO_V5.bmiColors.rgbGreenDis 125
 BITMAPINFO_V5.bmiColors.rgbRedDis 126
 BITMAPINFO_V5.bmiColors.rgbReservedDis 127]

[Size_of_BITMAPINFO_V5 128]

[Size_Of_BITMAPV5HEADER 124]

Proc CreateDibButtonEx:
    Arguments @hCtrl, @hDC, @pCtrlRect, @pBtnWidth, @pBtnHeight, @pvbits, @TopDown, @IsRGBA
    Structure @BtnBitMapInfoPlus 144, @BITMAPINFO_V5.bmiHeaderV5.bv5SizeDis 0, @BITMAPINFO_V5.bmiHeaderV5.bv5WidthDis 4, @BITMAPINFO_V5.bmiHeaderV5.bv5HeightDis 8,
                                      @BITMAPINFO_V5.bmiHeaderV5.bv5PlanesDis 12, @BITMAPINFO_V5.bmiHeaderV5.bv5BitCountDis 14, @BITMAPINFO_V5.bmiHeaderV5.bV5CompressionDis 16,
                                      @BITMAPINFO_V5.bmiHeaderV5.bv5SizeImageDis 20, @BITMAPINFO_V5.bmiHeaderV5.bv5XPelsPerMeterDis 24, @BITMAPINFO_V5.bmiHeaderV5.bv5YPelsPerMeterDis 28,
                                      @BITMAPINFO_V5.bmiHeaderV5.bv5ClrUsedDis 32, @BITMAPINFO_V5.bmiHeaderV5.bv5ClrImportantDis 36, @BITMAPINFO_V5.bmiHeaderV5.bv5RedMaskDis 40,
                                      @BITMAPINFO_V5.bmiHeaderV5.bv5GreenMaskDis 44, @BITMAPINFO_V5.bmiHeaderV5.bv5BlueMaskDis 48, @BITMAPINFO_V5.bmiHeaderV5.bv5AlphaMaskDis 52,
                                      @BITMAPINFO_V5.bmiHeaderV5.bv5CSTypeDis 56, @BITMAPINFO_V5.bmiHeaderV5.bv5Endpoints.ciexyzRed.ciexyzXDis 60,
                                      @BITMAPINFO_V5.bmiHeaderV5.bv5Endpoints.ciexyzRed.ciexyzYDis 64, @BITMAPINFO_V5.bmiHeaderV5.bv5Endpoints.ciexyzRed.ciexyzZDis 68,
                                      @BITMAPINFO_V5.bmiHeaderV5.bv5Endpoints.ciexyzGreen.ciexyzXDis 72, @BITMAPINFO_V5.bmiHeaderV5.bv5Endpoints.ciexyzGreen.ciexyzYDis 76,
                                      @BITMAPINFO_V5.bmiHeaderV5.bv5Endpoints.ciexyzGreen.ciexyzZDis 80, @BITMAPINFO_V5.bmiHeaderV5.bv5Endpoints.ciexyzBlue.ciexyzXDis 84,
                                      @BITMAPINFO_V5.bmiHeaderV5.bv5Endpoints.ciexyzBlue.ciexyzYDis 88, @BITMAPINFO_V5.bmiHeaderV5.bv5Endpoints.ciexyzBlue.ciexyzZDis 92,
                                      @BITMAPINFO_V5.bmiHeaderV5.bv5GammaRedDis 96, @BITMAPINFO_V5.bmiHeaderV5.bv5GammaGreenDis 100, @BITMAPINFO_V5.bmiHeaderV5.bv5GammaBlueDis 104,
                                      @BITMAPINFO_V5.bmiHeaderV5.bV5IntentDis 108, @BITMAPINFO_V5.bmiHeaderV5.bV5ProfileDataDis 112, @BITMAPINFO_V5.bmiHeaderV5.bV5ProfileSizeDis 116,
                                      @BITMAPINFO_V5.bmiHeaderV5.bV5ReservedDis 120, @BITMAPINFO_V5.bmiColors.rgbBlueDis 124, @BITMAPINFO_V5.bmiColors.rgbGreenDis 125,
                                      @BITMAPINFO_V5.bmiColors.rgbRedDis 126, @BITMAPINFO_V5.bmiColors.rgbReservedDis 127,
                                      @RECT.LeftDis 128, @RECT.TopDis 132, @RECT.RightDis 136, @RECT.BottomDis 140

    Uses ecx, edx

    ; The default RosAsm macro does not allows (yet) multiple structures inside a procedure/function such as:
    ; LOCAL wc   :WNDCLASSEX
    ; LOCAL msg  :MSG
    ; So, to overcome this, simply is needed to build the proper displacements of more then one structure in the same structure macro.
    ; Therefore, BtnBitMapInfoPlus is nothing more then the displacement of 2 structures BITMAPINFO and RECT one after the other
    ; and '144' is the total size of both. i.e: 128 for BITMAPINFO (Labelked here as: BMIHEADERV5, that is simply BITMAPINFO_V5 + one RGBQUAD) + 16 for RECT

    ; Important: In rosAsm, the structure macro ALWAYS comes after the Local macro. The macro 'uses' where created to preserves the registers (Push at beginning and pop before exiting the function)

    ; Clean the BtnBitMapInfoPlus structure before using it
    call 'Rosmem.ZeroMemory' D@BtnBitMapInfoPlus, 144

    ; 1st get the dimensions of the controls
    lea eax D@RECT.LeftDis
    call 'USER32.GetClientRect' D@hCtrl, eax

    ; Then we copy our Ctrl rect to the output
    If D@pCtrlRect <> 0
        mov ecx D@pCtrlRect
        mov eax D@RECT.LeftDis | mov D$ecx+RECT.LeftDis eax
        mov eax D@RECT.TopDis | mov D$ecx+RECT.TopDis eax
        mov eax D@RECT.RightDis | mov D$ecx+RECT.RightDis eax
        mov eax D@RECT.BottomDis | mov D$ecx+RECT.BottomDis eax
    End_If

    ; calculate the width and height for output and also to use those values on the BITMAPV5HEADER header structure
    mov ecx D@pBtnWidth | mov eax D@RECT.RightDis | sub eax D@RECT.LeftDis | mov D$ecx eax
    ; TopDown height = negative
    ; bottom-up , height = positive
    mov edx D@pBtnHeight | mov ecx D@RECT.BottomDis | sub ecx D@RECT.TopDis | mov D$edx ecx | On D@TopDown <> 0, neg ecx  ; Default for top-down bitmap is &FALSE.

    ; Fill BITMAPINFO structure with the dimensions of the control to the BITMAPINFOHEADER stucture used in CreateDIBSection and a minimum of information to generate the dib

    mov D@BITMAPINFO_V5.BMIHEADERV5.bv5SizeDis Size_Of_BITMAPV5HEADER ; set the size of BITMAPV5HEADER Info structure
    mov D@BITMAPINFO_V5.BMIHEADERV5.bv5WidthDis eax
    mov D@BITMAPINFO_V5.BMIHEADERV5.bv5HeightDis ecx

    mov W@BITMAPINFO_V5.BMIHEADERV5.bv5PlanesDis 1 ; at least one plane is necessary
    mov W@BITMAPINFO_V5.BMIHEADERV5.bv5BitCountDis 32 ; and make the image with 32 Bits. Enough for a good quality of a button

    ; Since we zeroed at start, it means our image compression is BI_RGB (value = 0 = uncompressed). Therefore, no need to set this member again
    ; Also, the bmicolors are set to zero too (NULL).
     ;mov D@BITMAPINFO_V5.BMIHEADERV5.bV5CompressionDis &BI_BITFIELDS
    ; mov B@BITMAPINFO_V5.bmiColors.rgbBlueDis 0
    ; mov D@BITMAPINFO_V5.bmiColors.rgbGreenDis 0
    ; mov D@BITMAPINFO_V5.bmiColors.rgbRedDis 0
    ; mov B@BITMAPINFO_V5.bmiColors.rgbReservedDis 0

    ; One last note. Since biCompression = BI_RGB, the biSizeImage member can also be settled to 0 (Already is, since we zeroed the whole structure at start)
    ; Therefore, we don´t have to calculate the size of the bitmap.
    ; All we need to understand is that for 32 bit images the pixels are in RGBA format, so 4 bytes, on a total array of width*height*4 bytes (Size of a dword = 4).
    ; Ref: https://docs.microsoft.com/pt-br/previous-versions/dd183376(v=vs.85)

    ; mov D@BITMAPINFO_V5.bmiHeader.biSizeImageDis 0

    ; Initializing the bitmap format to 32 bit ARGB. Ref: https://chromium.googlesource.com/chromium/chromium/+/master/ui/gfx/icon_util.cc
    If D@IsRGBA = &TRUE
        ; make it in RGBA order
        mov D@BITMAPINFO_V5.bmiHeaderV5.bv5RedMaskDis 0FF
        mov D@BITMAPINFO_V5.bmiHeaderV5.bv5GreenMaskDis 0FF00
        mov D@BITMAPINFO_V5.bmiHeaderV5.bv5BlueMaskDis 0FF0000
        mov D@BITMAPINFO_V5.bmiHeaderV5.bv5AlphaMaskDis 0FF000000
        mov D@BITMAPINFO_V5.BMIHEADERV5.bV5CompressionDis &BI_BITFIELDS
    Else
        ; Setting to know. Transform the pixel order to RGBQUAD (the default one)
        mov D@BITMAPINFO_V5.bmiHeaderV5.bv5RedMaskDis 0FF0000
        mov D@BITMAPINFO_V5.bmiHeaderV5.bv5GreenMaskDis 0FF00
        mov D@BITMAPINFO_V5.bmiHeaderV5.bv5BlueMaskDis 0FF
        mov D@BITMAPINFO_V5.bmiHeaderV5.bv5AlphaMaskDis 0FF000000
        mov D@BITMAPINFO_V5.BMIHEADERV5.bV5CompressionDis &BI_RGB
    End_If

    ; Use the system color space.  The default value is LCS_CALIBRATED_RGB, which
    ; causes us to crash if we don't specify the approprite gammas, etc.
    ; See: http://msdn.microsoft.com/en-us/library/ms536531(VS.85).aspx
    mov D@BITMAPINFO_V5.bmiHeaderV5.bv5CSTypeDis &LCS_WINDOWS_COLOR_SPACE

    ; Use a valid value for bV5Intent as 0 is not a valid one.
    ; See http://msdn.microsoft.com/en-us/library/dd183381(VS.85).aspx
    mov D@BITMAPINFO_V5.bmiHeaderV5.bV5IntentDis &LCS_GM_IMAGES


    ; Finally we can create our dib image and retrieve the pixel data that will be stored in pvbits
    call 'GDI32.CreateDIBSection' D@hDC, D@BtnBitMapInfoPlus, &DIB_RGB_COLORS, D@pvBits, &NULL, 0


EndP
___________________________________________________________________________________________________________

Proc FastBtnFill:
    Arguments @pDest, @Length, @Color
    Structure @FullSize 16, @DataSize1Dis 0, @DataSize2Dis 4, @DataSize3Dis 8, @DataSize4Dis 12
    Uses esi, edi, ecx, edx, eax

    mov edi D@pDest
    mov esi D@FullSize
    mov eax D@Color
    mov D$esi eax | mov D$esi+4 eax | mov D$esi+8 eax | mov D$esi+12 eax
    movdqu XMM1 X$esi

    ; we are copying a memory from 128 to 128 bytes at once
    mov ecx D@Length
    mov eax ecx | shr ecx 4 ; integer count. Divide by 16 (4 dwords)
    jz L0> ; The memory size if smaller then 16 bytes long. Jmp over

        ; No we must compute he remainder, to see how many times we will loop
        mov edx ecx | shl edx 4 | sub eax edx ; remainder. It can only have be 0 to 15 remainders bytes
        mov edx 0 ; here it is used as an index
        L1:
            movdqu X$edi+edx*8 XMM1 ; copy the 1st 4 dwords from register XMM to edi
            dec ecx
            lea edx D$edx+2
            jnz L1<
        test eax eax | jz L4> ; No remainders ? Exit
        jmp L9> ; jmp to the remainder computation

L0:
   ; If we are here, It means that the data is smaller then 16 bytes, and we ned to compute the remainder.
   mov edx ecx | shl edx 4 | sub eax edx ; remainder. It can only have be 0 to 15 remainders bytes

L2:

    ; If the memory is not 4 dword aligned we may have some remainder here So, just clean them.
    test eax eax | jz L4>  ; No remainders ? Exit
L9:
        lea edi D$edi+edx*8 ; mul edx by 8 to get the pos

L3:  movsb | dec eax | jnz L3<

L4:

EndP
___________________________________________________________________________________________________________

[InvertHeight: R$ 0]
[RGBA.RedDis 0
 RGBA.GreenDis 1
 RGBA.BlueDis 2
 RGBA.AlphaDis 3]

[Size_Of_RGBA 4]

; Same as

[COLORREF.RedDis 0
 COLORREF.GreenDis 1
 COLORREF.BlueDis 2
 COLORREF.AlphaDis 3]

[Size_of_COLORREF 4]

Proc CreateGradientFill:
    Arguments @pvBits, @Width, @Height, @TopColor, @BottomColor
    Local @NextLine, @Red1, @Green1, @Blue1, @Red2, @Green2, @Blue2, @DeltaRed, @DeltaGreen, @DeltaBlue, @CurX, @CurY,
          @TmpColor
    Uses ebx, ecx, esi, edi, edx

    fld1 | fidiv F@Height | fstp R$InvertHeight

    GET_RGBA_RED D@TopColor | mov D@Red1 eax
    GET_RGBA_GREEN D@TopColor | mov D@Green1 eax
    GET_RGBA_BLUE D@TopColor | mov D@Blue1 eax

    GET_RGBA_RED D@BottomColor | mov D@Red2 eax
    GET_RGBA_GREEN D@BottomColor | mov D@Green2 eax
    GET_RGBA_BLUE D@BottomColor | mov D@Blue2 eax

    mov eax D@Red2 | sub eax D@Red1 | mov D@DeltaRed eax | fild D@DeltaRed | fmul R$InvertHeight | fstp F@DeltaRed
    mov eax D@Green2 | sub eax D@Green1 | mov D@DeltaGreen eax | fild D@DeltaGreen | fmul R$InvertHeight | fstp F@DeltaGreen
    mov eax D@Blue2 | sub eax D@Blue1 | mov D@DeltaBlue eax | fild D@DeltaBlue | fmul R$InvertHeight | fstp F@DeltaBlue

    mov eax D@Width | shl eax 2 | mov D@NextLine eax
    mov edi D@pvBits
    xor ebx ebx
    mov D@CurY 0
    .Do
        xor ecx ecx
        mov D@CurX 0
        Do
            fild F@CurY | fmul F@DeltaRed | fiadd F@Red1 | fistp F@TmpColor | mov eax D@TmpColor | mov B$edi+ecx*4+RGBA.RedDis al
            fild F@CurY | fmul F@DeltaGreen | fiadd F@Green1 | fistp F@TmpColor | mov eax D@TmpColor | mov B$edi+ecx*4+RGBA.GreenDis al
            fild F@CurY | fmul F@DeltaBlue | fiadd F@Blue1 | fistp F@TmpColor | mov eax D@TmpColor | mov B$edi+ecx*4+RGBA.BlueDis al
            mov B$edi+ecx*4+RGBA.AlphaDis 0
            inc ecx
            mov D@CurX ecx
        Loop_Until ecx >= D@Width
        add edi D@NextLine
        inc ebx
        mov D@CurY ebx
    .Loop_Until ebx >= D@Height

EndP
___________________________________________________________________________________________________________
; FillbtnColorEx

[X_BORDERFOCUS 2]
[Y_BORDERFOCUS 2]

Proc DrawFocusBtn:
    Arguments @hDC, @Width, @Height, @Color
    Local @hPen, @hPenOld, @Cx, @Cy, @NewWidth, @NewHeight, @hBrush, @hBrushOld
    Structure @RECT 16, @RECT.leftDis 0,  @RECT.topDis 4,  @RECT.rightDis 8,  @RECT.bottomDis 12


    call 'GDI32.GetStockObject' &DC_BRUSH
    mov D@hBrush eax
    call 'GDI32.SelectObject' D@hDC, eax
    mov D@hBrushOld eax
    call 'GDI32.SetDCBrushColor' D@hDC, D@Color

    ; cx and cy will be located a biut before the border of the btn
    mov D@Cx X_BORDERFOCUS
    mov D@Cy Y_BORDERFOCUS
    mov eax D@Width | sub eax D@Cx | mov D@NewWidth eax | mov D@RECT.rightDis eax
    mov eax D@Height | sub eax D@Cy | mov D@NewHeight eax | mov D@RECT.bottomDis eax
    mov D@RECT.leftDis X_BORDERFOCUS
    mov D@RECT.topDis Y_BORDERFOCUS
    call 'USER32.FrameRect' D@hDC, D@RECT, D@hBrush

    call SafeCleanGDIObject D@hDC, D@hBrushOld
    call 'GDI32.DeleteObject' D@hBrush

EndP
___________________________________________________________________________________________________________

; this function cleans the gdi objectes previously selected onto a DC

Proc SafeCleanGDIObject:
    Arguments @hDC, @hObject
    Uses ecx, edx

    call 'GDI32.SelectObject' D@hDC, D@hObject
    call 'GDI32.DeleteObject' eax

EndP
___________________________________________________________________________________________________________

Proc SetTextColorEx:
    Arguments @hCtrl, @pRect, @hDC, @BgColor, @bkMode, @TextColor
    Local @TextSize, @CxCtrl, @CyCtrl, @WidthCtrl, @HeightCtrl, @WidthText, @HeightText
    Structure @ControlText 280, @TmpControlTextDis 0, @RECT.LeftDis 264, @RECT.TopDis 268, @RECT.RightDis 272, @RECT.BottomDis 276
    Uses ecx, edx

    mov D@RECT.LeftDis 0
    mov D@RECT.TopDis 0
    mov D@RECT.RightDis 0
    mov D@RECT.BottomDis 0

    If D@bkMode = &OPAQUE
        call 'GDI32.SetBkColor' D@hDC, D@BgColor
    End_If
    call 'GDI32.SetBkMode' D@hDC, D@bkMode
    call 'GDI32.SetTextColor' D@hDC, D@TextColor

    call 'USER32.SendMessageA' D@hCtrl, &WM_GETTEXT, 264, D@ControlText
    mov D@TextSize eax

    lea edx D@RECT.LeftDis
    call 'USER32.DrawTextA' D@hDC, D@ControlText, eax, edx, &DT_VCENTER+&DT_CENTER+&DT_CALCRECT
    mov eax D@RECT.RightDis | sub eax D@RECT.LeftDis | mov D@WidthText eax
    mov eax D@RECT.BottomDis | sub eax D@RECT.TopDis | mov D@HeightText eax

    mov ecx D@pRect
    mov eax D$ecx+RECT.rightDis | sub eax D$ecx+RECT.leftDis | mov D@WidthCtrl eax
    mov eax D$ecx+RECT.bottomDis | sub eax D$ecx+RECT.topDis | mov D@HeightCtrl eax
    mov eax D@WidthText
    mov ecx D@HeightText

    mov edx &DT_VCENTER+&DT_CENTER+&DT_SINGLELINE
    If_Or eax > D@WidthCtrl, ecx > D@HeightCtrl
        mov edx &DT_WORDBREAK+&DT_CENTER
    End_If

    mov eax D@TextSize
    call 'USER32.DrawTextA' D@hDC, D@ControlText, eax, D@pRect, edx

EndP
___________________________________________________________________________________________________________

Proc PaintButton:
    Arguments @hCtrl, @hDCDest, @hDCSrc, @BtnWidth, @BtnHeight
    Structure @PAINTSTRUCT 64, @PAINTSTRUCT.hdcDis 0, @PAINTSTRUCT.fEraseDis 4,
                               @PAINTSTRUCT.rcPaint.X1Dis 8, @PAINTSTRUCT.rcPaint.Y1Dis 12, @PAINTSTRUCT.rcPaint.X2Dis 16, @PAINTSTRUCT.rcPaint.Y2Dis 20,
                               @PAINTSTRUCT.fRestoreDis 24, @PAINTSTRUCT.fIncUpdateDis 28, @PAINTSTRUCT.rgbReservedDis 32
    Uses ecx, edx

    call 'Rosmem.ZeroMemory' D@PAINTSTRUCT, Size_of_PAINTSTRUCT

    call 'USER32.BeginPaint' D@hCtrl, D@PAINTSTRUCT

    mov eax D@hDCDest | mov D@PAINTSTRUCT.hdcDis eax

    ; make sure we are painting on the area only
    mov eax D@BtnWidth | mov D@PAINTSTRUCT.rcPaint.X2Dis eax
    mov eax D@BtnHeight | mov D@PAINTSTRUCT.rcPaint.Y2Dis eax

    ; Synchronize
    call 'GDI32.GdiFlush'
    call 'GDI32.BitBlt' D@PAINTSTRUCT.hdcDis, 0, 0, D@BtnWidth, D@BtnHeight, D@hDCSrc, 0, 0, &SRCCOPY

    ; release the DC and end the painting
    call 'USER32.ReleaseDC' D@hCtrl, D@PAINTSTRUCT.hdcDis
    call 'USER32.EndPaint' D@hCtrl, D@PAINTSTRUCT

EndP
___________________________________________________________________________________________________________

[Sz_Cfg_TreeViewInfo: B$ "In RosAsm, the Tree View is a hierarchical representation of your source code's structure, primarily focusing on labels (functions, routines, and data blocks).

Here’s a refined breakdown of its purpose and behavior:

What the Tree View Does:

    1 - Hierarchical Function/Routine Navigation

        * Disassembles and organizes your assembly code into a tree structure, showing:

            Main labels (entry points, functions, macros).
            Nested calls (where labels call other labels).

        * Helps visualize the execution flow of your program.

    2 - Dynamic Updating

        Normally, you must manually reopen the Tree View to refresh it.
        If 'Rebuild after each Compilation' is enabled, it updates automatically when you recompile.

    3 - Orphan Detection ('List Orphans')

        Orphan labels are routines/data blocks never referenced in your code.
        When enabled, these appear at the bottom of the tree, helping identify dead code.

    4 - Simplified View ('First Call Only')

        If a label is called multiple times, enabling this shows it only at its first occurrence in the tree.
        Reduces clutter in large projects.

    5 - Auto-Hide for Focus ('Auto-hide on source edition')

        When you edit the source, the Tree View minimizes automatically to free up screen space.

Practical Use Cases:

    * Debugging: Quickly locate where a function is called.

    * Code Cleanup: Find unused (orphan) labels for removal.

    * Navigation: Jump to functions/routines without manual searching.", 0 ]

____________________________________________________________________________________________________________________

Proc InittabTreeView2:
    Arguments @hTabDlg1
    Uses ecx, edx

    call 'User32.SendDlgItemMessageA' D@hTabDlg1, IDC_CFG_ORPHANS_NFO, &WM_SETTEXT, 0, Sz_Cfg_TreeViewInfo
    call 'User32.SendDlgItemMessageA' D@hTabDlg1, IDC_CFG_CHECK_LIST_ORPHANS, &BM_SETCHECK, D$CfgData.ShowOrphan, 0
    call 'User32.SendDlgItemMessageA' D@hTabDlg1, IDC_CFG_CHECK_FIRST_CALLS, &BM_SETCHECK, D$CfgData.ShowLabelsOnce, 0
    call 'User32.SendDlgItemMessageA' D@hTabDlg1, IDC_CFG_CHECK_AUTOHIDE, &BM_SETCHECK, D$CfgData.AutoHideTreeView, 0
    call 'User32.SendDlgItemMessageA' D@hTabDlg1, IDC_CFG_CHECK_REBUILD, &BM_SETCHECK, D$CfgData.AutoRebuildTreeView, 0

EndP
____________________________________________________________________________________________________________________

[GLOBAL_SYM_DOLLAR 36]      ; '$'
[GLOBAL_SYM_SECTION 167]    ; '§'
____________________________________________________________________________________________________________________

Proc InitTabTextEditor2:
    Arguments @hTabDlg2
    Local @hCtrl
    Uses ecx, edx

    mov ebx D$CfgData.TabSpacesSize | and ebx 2 | shr ebx 1
    call 'User32.SendDlgItemMessageA' D@hTabDlg2, IDC_CFG_TAB_SIZE_2_SPACES, &BM_SETCHECK, ebx, 0
    mov ebx D$CfgData.TabSpacesSize | and ebx 4 | shr ebx 2
    call 'User32.SendDlgItemMessageA' D@hTabDlg2, IDC_CFG_TAB_SIZE_4_SPACES, &BM_SETCHECK, ebx, 0
    mov ebx D$CfgData.TabSpacesSize | and ebx 8 | shr ebx 3
    call 'User32.SendDlgItemMessageA' D@hTabDlg2, IDC_CFG_TAB_SIZE_8_SPACES, &BM_SETCHECK, ebx, 0

    call 'User32.SendDlgItemMessageA' D@hTabDlg2, IDC_CFG_VERTICAL_SCROOLBAR, &BM_SETCHECK, D$CfgData.ScrollBarWanted, 0
    call 'User32.SendDlgItemMessageA' D@hTabDlg2, IDC_CFG_SECURITY_NEEDED, &BM_SETCHECK, D$CfgData.SecurityWanted, 0
    call 'User32.SendDlgItemMessageA' D@hTabDlg2, IDC_CFG_USE_DOLLAR_KEYBOARD, &BM_SETCHECK, D$CfgData.UseGlobalSym_Dollar, 0
    call 'User32.SendDlgItemMessageA' D@hTabDlg2, IDC_CFG_AUTOINDENT, &BM_SETCHECK, D$CfgData.AutoIndentFlag, 0
    call 'User32.SendDlgItemMessageA' D@hTabDlg2, IDC_CFG_LOAD_LAST_USED, &BM_SETCHECK, D$CfgData.LoadMRU, 0
    call 'User32.SendDlgItemMessageA' D@hTabDlg2, IDC_CFG_TOOLBAR_NEEDED, &BM_SETCHECK, D$CfgData.ToolBarWanted, 0
    call 'User32.SendDlgItemMessageA' D@hTabDlg2, IDC_CFG_SOUNDS_NEEDED, &BM_SETCHECK, D$CfgData.SoundsWanted, 0
    call 'User32.SendDlgItemMessageA' D@hTabDlg2, IDC_CFG_CODE_COMPLETION, &BM_SETCHECK, D$CfgData.CompletionWanted, 0
    If D$CfgData.GlobalSymbolPrefix = GLOBAL_SYM_SECTION
        mov eax &TRUE
    Else
        mov eax &FALSE
    End_If
    call 'User32.SendDlgItemMessageA' D@hTabDlg2,IDC_CFG_GLOBAL_SYMBOL_PREFIX, &BM_SETCHECK, eax, 0
    mov eax CfgData.MaxBackUp | While B$eax = '0' | inc eax | End_While
    On B$eax = 0, dec eax
    call 'USER32.SetDlgItemTextA' D@hTabDlg2, IDC_CFG_EDIT_CTRL_MAX_BACKUP_FILES, eax
    call 'USER32.SendDlgItemMessageA' D@hTabDlg2, IDC_CFG_EDIT_CTRL_MAX_BACKUP_FILES, &EM_SETLIMITTEXT, 4, 0

;    call 'user32.GetDlgItem' D@hTabDlg2, IDC_CFG_EDIT_CTRL_BLINKING_CARET
;    call 'user32.GetWindowLongA' D@hCtrl, &GWL_STYLE ;// get current window styles
;    or eax &ES_NUMBER
;    call 'user32.SetWindowLongA' D@hCtrl, &GWL_STYLE, eax ;// set the new header styles

    call 'User32.SendDlgItemMessageA' D@hTabDlg2, IDC_CFG_CHKBOX_BLINKING_ON, &BM_SETCHECK, D$CfgData.BlinkingCaretWanted, 0
    call 'User32.SetDlgItemInt' D@hTabDlg2, IDC_CFG_EDIT_CTRL_BLINKING_CARET, D$CfgData.CaretTime, 0

EndP

____________________________________________________________________________________________________________________

[Sz_BadHabits: B$ "About RosAsm's Source Editor

The RosAsm Source Editor operates fundamentally differently from standard text editors. This is why it was engineered from scratch rather than relying on pre-built Edit/RichEdit controls like conventional IDEs.

Important Notice Regarding Editor Shortcuts

While RosAsm includes common keyboard shortcuts (marked as 'Bad habits' in the key bindings list), we strongly advise against their use because:
    * They promote coding practices unsuitable for low-level development
    * They risk corrupting delicate assembly source structures
    * They circumvent the precision control essential for machine-level programming

Critical Recommendation

These shortcuts remain available for advanced users, but:
    * Maintain default configurations for routine assembly development
    * Only enable these options if you fully comprehend the consequences
    * The standard configuration actively safeguards your source integrity.", 0]

Proc InitBadHabits2:
    Arguments @hTabDlg3
    Uses ecx, edx

    call 'User32.SendDlgItemMessageA' D@hTabDlg3, IDC_CFG_EDIT_CONTROL_BAD_HABITS_NFO, &WM_SETTEXT, 0, Sz_BadHabits
    call 'User32.SendDlgItemMessageA' D@hTabDlg3, IDC_CFG_CHK_BOX_DELETE_LINE, &BM_SETCHECK, D$CfgData.CtrlYFlag, 0
    call 'User32.SendDlgItemMessageA' D@hTabDlg3, IDC_CFG_CHK_BOX_AUTO_DELETIONS, &BM_SETCHECK, D$CfgData.BlockAutoDelete, 0
    call 'User32.SendDlgItemMessageA' D@hTabDlg3, IDC_CFG_CHK_BOX_UNLIMITED_VIRTUAL_DATA, &BM_SETCHECK, D$CfgData.NoVirtualLimit, 0
    call 'User32.SendDlgItemMessageA' D@hTabDlg3, IDC_CFG_CHK_BOX_SELECT_ALL, &BM_SETCHECK, D$CfgData.WithControlA, 0

EndP
____________________________________________________________________________________________________________________

; see DialogsBackColor
Proc InitTabColors2:
    Arguments @hTabDlg4
    Uses ecx, edx

    call 'User32.SendDlgItemMessageA' D@hTabDlg4, IDC_CFG_CHK_COLORED_SIZE_MARKER, &BM_SETCHECK, D$CfgData.WantSizeMarkerColor, 0

EndP
____________________________________________________________________________________________________________________

;;
[HelpFilesPathsPtrs: Win32HlpName, MmediaHlpName, OpenGlHlpName,
                     DxHlpName, WinsockHlpName, SDLRefName, sqliteName, DevILName, 0]
;;


Proc InitTabHelpFiles2:
    Arguments @hTabDlg5
    Uses ecx, edx

    call 'USER32.SendDlgItemMessageA' D@hTabDlg5, IDC_CFG_EDITCTRL_WINAPI_HLP, &WM_SETTEXT 0, CfgData.Win32HlpName
    call 'USER32.SendDlgItemMessageA' D@hTabDlg5, IDC_CFG_EDITCTRL_MMEDIA_HLP, &WM_SETTEXT 0, CfgData.MmediaHlpName
    call 'USER32.SendDlgItemMessageA' D@hTabDlg5, IDC_CFG_EDITCTRL_OPENGL_HLP, &WM_SETTEXT 0, CfgData.OpenGlHlpName
    call 'USER32.SendDlgItemMessageA' D@hTabDlg5, IDC_CFG_EDITCTRL_DIRECTX_HLP, &WM_SETTEXT 0, CfgData.DxHlpName
    call 'USER32.SendDlgItemMessageA' D@hTabDlg5, IDC_CFG_EDITCTRL_WINSOCK_HLP, &WM_SETTEXT 0, CfgData.WinsockHlpName
    call 'USER32.SendDlgItemMessageA' D@hTabDlg5, IDC_CFG_EDITCTRL_SDL_HLP, &WM_SETTEXT 0, CfgData.SDLRefName
    call 'USER32.SendDlgItemMessageA' D@hTabDlg5, IDC_CFG_EDITCTRL_SQLITE_HLP, &WM_SETTEXT 0, CfgData.sqliteName
    call 'USER32.SendDlgItemMessageA' D@hTabDlg5, IDC_CFG_EDITCTRL_DEVIL_HLP, &WM_SETTEXT 0, CfgData.DevILName

EndP
____________________________________________________________________________________________________________________

; If same dir

; see AppendFileNameToPath SetAllIncludeFilesExtension
[OthersFilesPathsPtrs: D$ CfgData.CalcName, CfgData.ClipName, CfgData.B_U_AsmName, CfgData.F2Name, CfgData.EquatesName, 0]
; call GetRosAsmFilesPath EquatesName, RosAsmFilesPath
; see AppendToRosAsmPath

Proc InitTabOtherFiles2:
    Arguments @hTabDlg6
    Local @iCount
    Structure @TmpString 256, @TmpStringStartDis 0
    Uses ecx, edx, ebx, edi

    call 'RosMem.ZeroMemory' D@TmpString, 256
    mov D@iCount 5 ; currently, there are 5 fields to be filled
    mov esi OthersFilesPathsPtrs
    mov ebx IDC_CFG_EDITCTRL_CALC
    xor edi edi
    .Do
        mov eax D$esi+edi*4
        If ebx = IDC_CFG_EDITCTRL_BROWSE_EQUATE
            mov ecx D@TmpString
            call GetRosAsmFilesPath CfgData.EquatesName, ecx
            mov eax ecx
        End_If
        call 'USER32.SendDlgItemMessageA' D@hTabDlg6, ebx, &WM_SETTEXT, 0, eax
        inc edi
        inc ebx
        dec D@iCount
    .Loop_Until D@iCount = 0

EndP
____________________________________________________________________________________________________________________

[UserMenuItemsPtrs: D$  CfgData.UserMenu0String CfgData.UserMenu1String CfgData.UserMenu2String CfgData.UserMenu3String
                        CfgData.UserMenu4String CfgData.UserMenu5String CfgData.UserMenu6String CfgData.UserMenu7String
                        CfgData.UserMenu8String CfgData.UserMenu9String 0

 UserMenuPathsPtrs: D$  CfgData.UserMenu0Path CfgData.UserMenu1Path CfgData.UserMenu2Path CfgData.UserMenu3Path
                        CfgData.UserMenu4Path CfgData.UserMenu5Path CfgData.UserMenu6Path CfgData.UserMenu7Path
                        CfgData.UserMenu8Path CfgData.UserMenu9Path 0]

; &MAX_PATH = 0104   (0104/4) = 041 = 65
Proc InitTabUserMenu2:
    Arguments @hTabDlg7
    Local @iCount, @MnuNameId, @MnuPathId
    Uses ecx, edx, ebx, edi, esi

    mov D@iCount MAX_CFG_USER_MENUS ; currently, there are 9 fields to be filled
    mov esi UserMenuItemsPtrs
    mov D@MnuNameId IDC_CFG_EDITCTRL_USER_MNU_NAME_0
    mov edi UserMenuPathsPtrs
    mov D@MnuPathId IDC_CFG_EDITCTRL_USER_MNU_PATH_0

    mov eax D$CfgData.pArrayUserMnuData
    If eax = 0
        mov eax CfgData.ArrayUserMenu
        mov D$CfgData.pArrayUserMnuData eax
    End_If

    mov esi D$CfgData.ArrayUserMenu
    xor ebx ebx
    .Do

        mov eax D$esi+ebx*4+ArrayUserMenu.StringDis
        If_And eax = 0, D$esi+ebx*4+ArrayUserMenu.PathDis <> 0
            C_call 'FastCRT.FormatStr' D$esi+ebx*4+ArrayUserMenu.StringDis, {'%s%d' 0}, {B$ "UserMenu", 0}, D@MnuNameId
        End_If
        call 'USER32.SendDlgItemMessageA' D@hTabDlg7, D@MnuNameId, &WM_SETTEXT, 0, D$esi+ebx*4+ArrayUserMenu.StringDis
        call 'USER32.SendDlgItemMessageA' D@hTabDlg7, D@MnuPathId, &WM_SETTEXT, 0, D$esi+ebx*4+ArrayUserMenu.PathDis
        inc D@MnuNameId
        inc D@MnuPathId
        inc ebx
        dec D@iCount
    .Loop_Until D@iCount = 0

EndP
____________________________________________________________________________________________________________________

Proc InitTabPos2:
    Arguments @hTabDlg8
    Local @EnableBtn
    Uses ecx, edx

    call 'USER32.SetDlgItemInt' D@hTabDlg8, IDC_CFG_BTN_XPOS, D$CfgData.WindowX, &NULL
    call 'USER32.SetDlgItemInt' D@hTabDlg8, IDC_CFG_BTN_YPOS, D$CfgData.WindowY, &NULL
    call 'USER32.SetDlgItemInt' D@hTabDlg8, IDC_CFG_BTN_WIDTH, D$CfgData.WindowW, &NULL
    call 'USER32.SetDlgItemInt' D@hTabDlg8, IDC_CFG_BTN_HEIGHT, D$CfgData.WindowH, &NULL

    mov eax &TRUE
    If D$CfgData.IsMaximizedFlag = &SW_MAXIMIZE
        call 'User32.SendDlgItemMessageA' D@hTabDlg8, IDC_CFG_CHKBOX_MAXIMIZED, &BM_SETCHECK &TRUE, 0
        mov eax &FALSE
    Else_If D$CfgData.SaveMainPosFlag = &TRUE
        call 'User32.SendDlgItemMessageA' D@hTabDlg8, IDC_CFG_CHKBOX_SAVE_POS, &BM_SETCHECK &TRUE, 0
        mov eax &FALSE
    End_If
    mov D@EnableBtn eax

    call 'User32.SendDlgItemMessageA' D@hTabDlg8, IDC_CFG_BTN_XPOS, &WM_ENABLE, D@EnableBtn, 0
    call 'User32.SendDlgItemMessageA' D@hTabDlg8, IDC_CFG_BTN_YPOS, &WM_ENABLE, D@EnableBtn, 0
    call 'User32.SendDlgItemMessageA' D@hTabDlg8, IDC_CFG_BTN_WIDTH, &WM_ENABLE, D@EnableBtn, 0
    call 'User32.SendDlgItemMessageA' D@hTabDlg8, IDC_CFG_BTN_HEIGHT, &WM_ENABLE, D@EnableBtn, 0

EndP

____________________________________________________________________________________________________________________

[Sz_Cfg_LangNfo: B$ "This Tab is for the definition of the Language to be used for displaying the Errors Messages given at Compile-Time, by the Assembler. The method will be generalized to the other Messages progressively.

Before using, you must have the National Strings Files, in a '.../RosAsmFiles/Lang/' Folder. If you downloaded 'RosAsmFull.zip', you have nothing to do. If you dowloaded the partial Files, unzip 'LangFiles.zip', in such a Folder.

The [National Font] Button is for choosing the Font to be used for dispaying the Error Messages. For the 'Ascii Users', this is just an option, but for the 'Unicode Users', - actualy only the [Chinese] ones -, this Font MUST be defined.

If your Language is missing, in this list, and if you wish to do the translation work, go to your Directory of 'RosAsm Files', and, in the [Lang] Folder, take the 'RosAsmStrings.en' Files, in any Editor.

In this File:

The '$$$$1', '$$$$2', ... Markers are simple Strings IDs, that you have to leave the way they are. These IDs are used by RosAsm to point out what National String subsitution matches with the default one.

In case you would see some '#1', '#2', ... inside a String, let these special Markers, as they are. These ones are used by RosAsm to mark the Positions of some Components of the Strings.
For example, if an Error Message includes a Variable Number, these Markers are replaced on the fly, by the wished Numbers.

When you are over with a Translation, send me your work by email, at < gugagtg@gmail.com >, so that i could include it, and implement the needed Radio Button is this Tab.

", 0]

Proc InitTabLang2:
    Arguments @hTabDlg9
    Uses ecx, edx

    .If D$CfgData.StringsLanguage = '.en'
        call 'User32.SendDlgItemMessageA' D@hTabDlg9, IDC_CFG_BTN_ENGLISH, &BM_SETCHECK, &BST_CHECKED, 0
    .Else_If D$CfgData.StringsLanguage = '.fr'
        call 'User32.SendDlgItemMessageA' D@hTabDlg9, IDC_CFG_BTN_FRENCH, &BM_SETCHECK, &BST_CHECKED, 0
    .Else_If D$CfgData.StringsLanguage = '.br'
        call 'User32.SendDlgItemMessageA' D@hTabDlg9, IDC_CFG_BTN_PORTUGUESE_BR, &BM_SETCHECK, &BST_CHECKED, 0
    .Else_If D$CfgData.StringsLanguage = '.sp'
        call 'User32.SendDlgItemMessageA' D@hTabDlg9, IDC_CFG_BTN_SPANISH, &BM_SETCHECK, &BST_CHECKED, 0
    .Else_If D$CfgData.StringsLanguage = '.zh'
        call 'User32.SendDlgItemMessageA' D@hTabDlg9, IDC_CFG_BTN_CHINESE, &BM_SETCHECK, &BST_CHECKED, 0
    .Else_If D$CfgData.StringsLanguage = '.it'
        call 'User32.SendDlgItemMessageA' D@hTabDlg9, IDC_CFG_BTN_ITALIAN, &BM_SETCHECK, &BST_CHECKED, 0
    .Else_If D$CfgData.StringsLanguage = '.de'
        call 'User32.SendDlgItemMessageA' D@hTabDlg9, IDC_CFG_BTN_GERMAN, &BM_SETCHECK, &BST_CHECKED, 0
    .Else_If D$CfgData.StringsLanguage = '.no'
        call 'User32.SendDlgItemMessageA' D@hTabDlg9, IDC_CFG_BTN_NORWEGIAN, &BM_SETCHECK, &BST_CHECKED, 0
    .Else_If D$CfgData.StringsLanguage = '.ca'
        call 'User32.SendDlgItemMessageA' D@hTabDlg9, IDC_CFG_BTN_CATALAN, &BM_SETCHECK, &BST_CHECKED, 0
    .Else
        call 'User32.SendDlgItemMessageA' D@hTabDlg9, IDC_CFG_BTN_ENGLISH, &BM_SETCHECK, &BST_CHECKED, 0
    .End_If

    call 'User32.SendDlgItemMessageA' D@hTabDlg9, IDC_CFG_LANG_NFO, &EM_SETMARGINS, &EC_LEFTMARGIN__&EC_RIGHTMARGIN, {MAKE_LPARAM 16, 16}
    call 'User32.SendDlgItemMessageA' D@hTabDlg9, IDC_CFG_LANG_NFO, &WM_SETTEXT, 0, Sz_Cfg_LangNfo

EndP
____________________________________________________________________________________________________________________

[DOUBLE_CLICK_ACTION 2  RIGHT_CLICK_ACTION 3]

Proc InitTabDinamicBreakPoint:
    Arguments @hTabDlg10
    Uses ecx, edx

    If D$CfgData.DBPMenuOn = DOUBLE_CLICK_ACTION
        call 'User32.SendDlgItemMessageA' D@hTabDlg10, IDC_CFG_BTN_DBL_CLICK, &BM_SETCHECK, &BST_CHECKED, 0
        call 'User32.SendDlgItemMessageA' D@hTabDlg10, IDC_CFG_BTN_RIGHT_CLICK, &BM_SETCHECK, &BST_UNCHECKED, 0
    Else
        call 'User32.SendDlgItemMessageA' D@hTabDlg10, IDC_CFG_BTN_DBL_CLICK, &BM_SETCHECK, &BST_UNCHECKED, 0
        call 'User32.SendDlgItemMessageA' D@hTabDlg10, IDC_CFG_BTN_RIGHT_CLICK, &BM_SETCHECK, &BST_CHECKED, 0
    End_If

EndP
____________________________________________________________________________________________________________________

[Sz_ApiCheckInfo: B$ "Beginners: Let this Flag [Normal].

When compiling a Source, RosAsm does several verifications on your API calls, in order to point you to typos, missing DLLs, and so on...

In some exeptional cases (WDM drivers, General Hocks, ...) this may be a problem. So, if you perfectly know what you are doing, two Flags let you define the behaviour of RosAsm:

With the DONT_RESOLVE_DLL_REFERENCES Flag, the verifications of your calls will not address the references inside the concerned DLLS.

The last Flag will completely skip your API calls verifications. You do not need to set it for WDM Drivers, because, in the case of .SYS files, no such verification, is done, anyway.", 0]

[CFG_DLL_CHECK_NORMAL 10]               ; Normal behaviour. Same as LoadLibrary => ApiCheckFlag = 0
[CFG_DLL_CHECK_DONT_RESOLVE_DLL_REF 11] ; &DONT_RESOLVE_DLL_REFERENCES => ApiCheckFlag = 1
[CFG_DLL_CHECK_DONT_VERIFY 12]          ; &LOAD_LIBRARY_AS_DATAFILE => ApiCheckFlag = 2

Proc InitTabAPI2:
    Arguments @hTabDlg11
    Uses ecx, edx

    mov eax CFG_DLL_CHECK_NORMAL | add eax D$CfgData.ApiCheckFlag
    call 'User32.SendDlgItemMessageA' D@hTabDlg11, eax, &BM_SETCHECK, &BST_CHECKED, 0
    call 'User32.SendDlgItemMessageA' D@hTabDlg11, IDC_CFG_EDITCTRL_DLL_NFO, &WM_SETTEXT, 0, Sz_ApiCheckInfo

EndP
____________________________________________________________________________________________________________________
[RtfColorStyle.FontColorDis 0]
[RtfColorStyle.BackgroundColorDis 4]

Proc SetupRTFControls:
    Arguments @hWin, @FontColor, @BackGroundColor
    Structure @RtfColorStyle 8, @RtfFontColor.Dis 0, @RtfBackgroundColor.Dis 4

    mov eax D@FontColor | mov D@RtfFontColor.Dis eax
    mov eax D@BackGroundColor | mov D@RtfBackgroundColor.Dis eax
    ;call 'user32.@hWnd@hWndnumWindows' EnumRTFFunc, 0
    call 'USER32.EnumChildWindows' D@hWin, EnumRTFFunc, D@RtfColorStyle


EndP
____________________________________________________________________________________________________________________
;[lpClassName: B$ 0 #256]
Proc EnumRTFFunc:
    Arguments @hWnd, @lParam
    Structure @lpClassName 256, @StringPtr.Dis 0
    Uses ecx, edx, edi

    call 'RosMem.FastZeroMem' D@lpClassName, 256
    mov edi D@lpClassName
;;
    call 'USER32.FindWindowExA' D@hWnd, 0, {'RichEdit20A', 0}, 0
    If eax <> 0
        mov eax eax
    End_If
;;
;     HWND hwndParent,             ; handle to parent window
;     HWND hwndChildAfter,         ; handle to child window
;     LPCTSTR lpszClass,           ; class name
;     LPCTSTR lpszWindow           ; window name


    call 'USER32.GetClassNameA' D@hWnd, edi, 256
    If D$edi = 'Rich'; #32770 (normal dialog)70';'Rich';Edit20A
;        call 'USER32.SendMessageA' D@hWnd, &EM_SETBKGNDCOLOR, 0, {RGB 50, 50, 50}
        mov ecx D@lParam
        ;mov eax D$ecx+RtfColorStyle.FontColorDis
        ;mov eax D$ecx+RtfColorStyle.BackgroundColorDis
        call SetupStringsRichEditEx D@hWnd, D$ecx+RtfColorStyle.FontColorDis, D$ecx+RtfColorStyle.BackgroundColorDis
;;

    Else_If D$edi = 'Stat' ; Static
        call 'USER32.SetClassLongA' D@hWnd, &GCL_HBRBACKGROUND, D$hCfgDialogBrush ; change the tab color
    Else_If D$edi = 'Edit' ; Edit
        call 'USER32.SetClassLongA' D@hWnd, &GCL_HBRBACKGROUND, D$hCfgDialogBrush ; change the tab color
    Else_If D$edi = 'Butt' ; Button
        call 'USER32.SetClassLongA' D@hWnd, &GCL_HBRBACKGROUND, D$hCfgDialogBrush ; change the tab color
    Else;_If D$edi = '#327' ; #32770
        mov D$GugaDummy edi
        ;call 'USER32.SetClassLongA' D@hWnd, &GCL_HBRBACKGROUND, D$hCfgDialogBrush ; change the tab color
;;
    End_If

EndP
[GugaDummy: D$ 0]

Proc SetupStringsRichEditEx:
    Arguments  @Adressee, @FontColor, @BackGroundColor
    Local @hRTF
    Structure @RTF_SETUP 64, @RTF_SETUP.FontColorDis 0, @RTF_SETUP.ControlBackColorDis 4, @RTF_SETUP.nHeightDis 8,
                             @RTF_SETUP.nWidthDis 12, @RTF_SETUP.nEscapementDis 16, @RTF_SETUP.nOrientationDis 20,
                             @RTF_SETUP.fnWeightDis 24, @RTF_SETUP.fdwItalicDis 28, @RTF_SETUP.fdwUnderlineDis 32,
                             @RTF_SETUP.fdwStrikeOutDis 36, @RTF_SETUP.fdwCharSetDis 40, @RTF_SETUP.fdwOutputPrecisionDis 44,
                             @RTF_SETUP.fdwClipPrecisionDis 48, @RTF_SETUP.fdwQualityDis 52, @RTF_SETUP.fdwPitchAndFamilyDis 56,
                             @RTF_SETUP.lpszFaceDis 60
    Uses edi, ecx, edx

    ;mov edi D@phOut
;    call 'user32.GetDlgItem' D@Adressee, D@ctrlID | mov D$edi eax
    call 'USER32.SendMessageA' D@Adressee, &EM_SETLIMITTEXT, 0, 0 ; extends the text limit ot the edit control to 0-1

    call 'RosMem.ZeroMemory' D@RTF_SETUP, Size_Of_RTF_SETUP
    mov eax D@FontColor | mov D@RTF_SETUP.FontColorDis eax
    mov eax D@BackGroundColor | mov D@RTF_SETUP.ControlBackColorDis eax
;    mov D@RTF_SETUP.FontColorDis (160 or (22 shl 8) or (24 shl 16))
;    mov eax D$DialogsBackColor | mov D@RTF_SETUP.ControlBackColorDis eax;(224 or (221 shl 8) or (198 shl 16))
    mov D@RTF_SETUP.nHeightDis 14
    mov D@RTF_SETUP.nWidthDis 0
    mov D@RTF_SETUP.nEscapementDis 0
    mov D@RTF_SETUP.nOrientationDis 0
    mov D@RTF_SETUP.fnWeightDis &FW_DONTCARE
    mov D@RTF_SETUP.fdwItalicDis &FALSE
    mov D@RTF_SETUP.fdwUnderlineDis &FALSE
    mov D@RTF_SETUP.fdwStrikeOutDis &FALSE
    mov D@RTF_SETUP.fdwCharSetDis &DEFAULT_CHARSET
    mov D@RTF_SETUP.fdwOutputPrecisionDis &OUT_DEFAULT_PRECIS
    mov D@RTF_SETUP.fdwClipPrecisionDis &CLIP_DEFAULT_PRECIS
    mov D@RTF_SETUP.fdwQualityDis &DEFAULT_QUALITY
    mov D@RTF_SETUP.fdwPitchAndFamilyDis &DEFAULT_PITCH
    mov D@RTF_SETUP.lpszFaceDis Sz_RTFFontName


    ; Set Font
    call SetRTFFont D@Adressee, D@RTF_SETUP
    call ChangeEdit D@Adressee, &PFA_FULL_INTERWORD, &PFM_ALIGNMENT, 0, 0

EndP
____________________________________________________________________________________________________________________
____________________________________________________________________________________________________________________
____________________________________________________________________________________________________________________
____________________________________________________________________________________________________________________
____________________________________________________________________________________________________________________
____________________________________________________________________________________________________________________

; Providing the required Path for "RosAsm Files" (Equates.equ and friends).

[FolderPath: B$ 0 #&MAXPATH]
[PathInfo: B$ 'Choose a Path', 0]
[Sz_PathTitle: B$ 'For RosAsm Files', 0]

[BROWSEINFOA:
 BROWSEINFOA.hwndOwner: D$ 0
 BROWSEINFOA.pidlRoot: D$ 0
 BROWSEINFOA.pszDisplayName: D$ 0
 BROWSEINFOA.lpszTitle: D$ 0
 BROWSEINFOA.ulFlags: D$ &BIF_RETURNONLYFSDIRS__&BIF_DONTGOBELOWDOMAIN__&BIF_USENEWUI
 BROWSEINFOA.lpfn: D$ cbBrowse
 BROWSEINFOA.lParam: D$ PathInfo
 BROWSEINFOA.iImage: D$ 0]

[BROWSEINFOA.hwndOwnerDis 0
 BROWSEINFOA.pidlRootDis 4
 BROWSEINFOA.pszDisplayNameDis 8
 BROWSEINFOA.lpszTitleDis 12
 BROWSEINFOA.ulFlagsDis 16
 BROWSEINFOA.lpfnDis 20
 BROWSEINFOA.lParamDis 24
 BROWSEINFOA.iImageDis 28]

[Size_Of_BROWSEINFOA 32]

; Function suceeded, eax = &TRUE. User canceled or function failed, eax = false
;;
    BrowseForFolder
    
    Displays a folder selection dialog (Windows Shell API) allowing users to navigate and select a directory.

Parameters:
    @hParent(in) - Handle to parent window (can be 0 for no owner)
    @PathTitle(in) - Title text shown above the tree view (e.g., "Select destination folder")
    @pszPath(out) - Pointer to buffer (MAX_PATH size) that receives the selected path
    @InfoText(in) - Custom prompt text shown in the dialog (e.g., "Choose where to save files")

Return Values:
    Returns &TRUE (1) if user selected a folder and clicked OK
    Returns &FALSE (0) if user canceled the dialog

Flags Used:
    BIF_RETURNONLYFSDIRS - Only returns file system directories
    BIF_DONTGOBELOWDOMAIN - Doesn't include network folders below domain level
    BIF_USENEWUI - Uses modern dialog with new UI features

Memory Management:
    Automatically frees PIDL memory using CoTaskMemFree
    Clears output buffer before use

Example Usage:
    [FolderPath: B$ 0 #&MAX_PATH]
    [DialogTitle: B$ 'Select Project Directory', 0]
    [PromptText: B$ 'Where should we save the project files?', 0]

    call BrowseForFolder D$hWnd, DialogTitle, FolderPath, PromptText
    If eax = &TRUE
        ; Use the selected path in FolderPath
    End_If

References:
    MSDN SHBrowseForFolder: https://docs.microsoft.com/en-us/windows/win32/api/shlobj_core/nf-shlobj_core-shbrowseforfoldera
    MSDN BROWSEINFO: https://docs.microsoft.com/en-us/windows/win32/api/shlobj_core/ns-shlobj_core-browseinfoa
;;

Proc BrowseForFolder:
    Arguments @hParent, @PathTitle, @pszPath, @pInfoText
    Local @pidl, @Return
    Structure @bi 32, @bi.hwndOwnerDis 0, @bi.pidlRootDis 4, @bi.pszDisplayNameDis 8, @bi.lpszTitleDis 12, @bi.ulFlagsDis 16,
                      @bi.lpfnDis 20, @bi.lParamDis 24, @bi.iImageDis 28
    Uses ecx, edx

    call 'RosMem.FastZeroMem' D@bi, Size_Of_BROWSEINFOA
    mov eax D@pszPath | mov D$eax 0
    mov eax D@hParent | mov D@bi.hwndOwnerDis eax
    mov eax D@PathTitle | mov D@bi.lpszTitleDis eax
    mov D@bi.ulFlagsDis &BIF_RETURNONLYFSDIRS__&BIF_DONTGOBELOWDOMAIN__&BIF_USENEWUI
    mov D@bi.lpfnDis cbBrowse
    mov eax D@pInfoText | mov D@bi.lParamDis eax
    call 'SHELL32.SHBrowseForFolder' D@bi
    mov D@pidl eax
    If eax <> &FALSE
        call 'SHELL32.SHGetPathFromIDList' eax, D@pszPath
    End_If
    mov D@Return eax
    call 'OLE32.CoTaskMemFree' D@pidl
    mov eax D@Return

EndP
____________________________________________________________________________________________________________________

;;
    cbBrowse

        Handles dialog customization messages for BrowseForFolder

Parameters:
    @hWin - Handle to browse dialog window
    @uMsg - Windows message (WM_INITDIALOG)
    @lParam - Unused
    @lpData - Pointer to custom text string (passed via BROWSEINFO.lParam)

Operation:
    Sets custom prompt text when dialog initializes
;;

Proc cbBrowse:
    Argument @hWin, @uMsg, @lParam, @lpData

    call 'USER32.SetWindowTextA'  D@hWin, D@lpData

EndP
____________________________________________________________________________________________________________________

;;
    VerifyEquatesPath

    Validates whether the selected folder contains the required 'Equates.equ' file.
        Handles three possible scenarios with appropriate user feedback.

Parameters:
    @pszPath(in) - Pointer to the selected folder path (null-terminated string)

Return Values:
    - If path is valid and contains 'Equates.equ':
      Returns the original @pszPath pointer (success)
    
    - If path is invalid but user chooses to retry:
      Returns 0 (continue operation)
    
    - If path is invalid and user cancels:
      Returns -1 (operation aborted)
      May force exit if equates are mandatory

Behavior:
    1. Empty Path:
       - If EQU_MEMORY.IncludeFlag = FALSE: Forces immediate shutdown
       - Else: Returns -1 (abort)
    
    2. Invalid Path (missing Equates.equ):
       - Shows retry dialog
       - If user chooses NO and equates are mandatory: Forces shutdown
       - Else returns appropriate status
    
    3. Valid Path:
       - Returns the path pointer

Example Usage:
    call BrowseForFolder D@hWin, szFolderTitle, FolderPath, szFolderPrompt
    call VerifyEquatesPath FolderPath
    
    If eax = -1
        ; Operation aborted by user
    Else_If eax = 0
        ; User wants to retry selection
    Else
        ; Valid path in eax (pointer to FolderPath)
    End_If

Dependencies:
    Requires IsFileFound function to check file existence
    Uses FastCRT.StrLen and FastCRT.FormatStr
;;

[Sz_EquatesPathErrorTitle: B$ "Essential File Missing", 0]

[Sz_CriticalEquatesMissing: B$ "RosAsm cannot run without the OS equates database.

The file 'Equates.equ' contains essential system definitions
required for assembly. Without it, RosAsm cannot function.

Please specify the correct location containing 'Equates.equ'.
The application will now exit.

", 0]

[Sz_EquatesNotFound: B$ "The specified folder does not contain 'Equates.equ'.

This file is required for RosAsm to access system API definitions.

Would you like to:
• Try selecting another location? (YES)
• Continue without equates? (NO - Application will exit)

", 0]

Proc VerifyEquatesPath:
    Arguments @pszPath
    Uses ecx, edx

    mov edi D@pszPath
    ...If D$edi = 0
        If D$EQU_MEMORY.IncludeFlag = &FALSE
L1:         call 'USER32.MessageBoxA', &NULL, Sz_CriticalEquatesMissing, Sz_EquatesPathErrorTitle, &MB_SYSTEMMODAL+&MB_ICONERROR
            call 'KERNEL32.ExitProcess' 0
        End_If
        mov eax 0-1 ; Return -1 for empty path (abort)
    ...Else
        ; Path provided case
        ; Append "\Equates.equ" to the path
        call 'FastCRT.StrLen' edi
        add edi eax
        C_call 'FastCRT.FormatStr' edi, {'%s' 0}, {B$ "\Equates.equ", 0}
        ; Check file existence
        call IsFileFound D@pszPath
        ..If eax = &FALSE   ; File missing case
            call 'USER32.MessageBoxA' D$hwnd, Sz_EquatesNotFound, Sz_EquatesPathErrorTitle, &MB_YESNO+&MB_SYSTEMMODAL+&MB_ICONEXCLAMATION
            .If eax = &IDNO ; User chose to abort
                If D$EQU_MEMORY.IncludeFlag = &FALSE
                    call 'USER32.MessageBoxA', &NULL, Sz_CriticalEquatesMissing, Sz_EquatesPathErrorTitle, &MB_SYSTEMMODAL+&MB_ICONERROR
                    call 'KERNEL32.ExitProcess' 0
                End_If
                mov eax 0-1 ; Return -1 (abort)
            .Else
                ; User chose to retry
                mov eax 0
            .End_If
        ..Else
            mov eax D@pszPath
        ..End_If

    ...End_If

EndP
____________________________________________________________________________________________________________________

Proc InitConfigDialogTab:

    call 'USER32.GetDlgItem' D$ConfigDialogHandle, 100 | mov D$ConfigTabHandle eax

    mov D$TC_pszText FirstTab | move D$TC_cchTextMax, D$FirstTabLen
    call 'User32.SendMessageA' D$ConfigTabHandle, &TCM_INSERTITEM, 0, TC_ITEM

    move D$TC_pszText SecondTab | move D$TC_cchTextMax D$SecondTabLen
    call 'User32.SendMessageA' D$ConfigTabHandle, &TCM_INSERTITEM, 1, TC_ITEM

    move D$TC_pszText ThirdTab | move D$TC_cchTextMax, D$ThirdTabLen
    call 'User32.SendMessageA' D$ConfigTabHandle, &TCM_INSERTITEM, 2, TC_ITEM

    move D$TC_pszText FourthTab | move D$TC_cchTextMax D$FourthTabLen
    call 'User32.SendMessageA' D$ConfigTabHandle, &TCM_INSERTITEM, 3, TC_ITEM

    move D$TC_pszText FifthTab | move D$TC_cchTextMax D$FifthTabLen
    call 'User32.SendMessageA' D$ConfigTabHandle, &TCM_INSERTITEM, 4, TC_ITEM

    move D$TC_pszText SixthTab | move D$TC_cchTextMax D$SixthTabLen
    call 'User32.SendMessageA' D$ConfigTabHandle, &TCM_INSERTITEM, 5, TC_ITEM

    move D$TC_pszText SeventhTab | move D$TC_cchTextMax, D$SeventhTabLen
    call 'User32.SendMessageA' D$ConfigTabHandle, &TCM_INSERTITEM, 6, TC_ITEM

    move D$TC_pszText HeigthTab | move D$TC_cchTextMax D$HeigthTabLen
    call 'User32.SendMessageA' D$ConfigTabHandle, &TCM_INSERTITEM, 7, TC_ITEM

    move D$TC_pszText NinethTab | move D$TC_cchTextMax D$NinethTabLen
    call 'User32.SendMessageA' D$ConfigTabHandle, &TCM_INSERTITEM, 8, TC_ITEM

    move D$TC_pszText DBPMenuTab | move D$TC_cchTextMax D$DBPMenuLen
    call 'User32.SendMessageA' D$ConfigTabHandle, &TCM_INSERTITEM, 9, TC_ITEM

    move D$TC_pszText APItab | move D$TC_cchTextMax D$APItabLen
    call 'User32.SendMessageA' D$ConfigTabHandle, &TCM_INSERTITEM, 10, TC_ITEM

EndP
____________________________________________________________________________________________

; The Main Proc for Configuration:


; Tag Dialog 4100 [Text Editor]

Proc ConfigTabProc:
    Arguments @Adressee, @Message, @wParam, @lParam

    pushad

    ...If D@Message = &WM_INITDIALOG
        .If D$ConfigDialogHandle = 0
            move D$ConfigDialogHandle D@Adressee
            call InitConfigDialogTab
            call 'USER32.CreateDialogParamA' D$hinstance, 4000, D$ConfigTabHandle,
                                             ConfigTabProc, &NULL
            mov D$ConfigTabbedDialogHandle eax, D$ConfigTabIndex 0
            call InittabTreeView
            call 'USER32.SetClassLongA' D$ConfigDialogHandle &GCL_HICON D$wc.hIcon
        .End_If
        jmp L8>>

    ...Else_If D@Message = &WM_NOTIFY
        mov esi D@lParam, eax D$esi+8
        ..If eax = &TCN_SELCHANGE
            call 'User32.SendMessageA' D$ConfigTabHandle, &TCM_GETCURSEL, 0, 0
            mov D$ConfigTabIndex eax

            call 'User32.DestroyWindow' D$ConfigTabbedDialogHandle
            mov eax D$ConfigTabIndex, ecx 100 | mul ecx | add eax 4000
push D$CfgData.StringsLanguage ; !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
            call 'USER32.CreateDialogParamA' D$hinstance, eax, D$ConfigTabHandle, ConfigTabProc, &NULL
            mov D$ConfigTabbedDialogHandle eax
pop D$CfgData.StringsLanguage  ; !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
            .If D$ConfigTabIndex = 0
                call InittabTreeView
            .Else_If D$ConfigTabIndex = 1
                call InitTabTextEditor
            .Else_If D$ConfigTabIndex = 2
                call InitBadHabits
            .Else_If D$ConfigTabIndex = 3
                call InitTabColors
            .Else_If D$ConfigTabIndex = 4
                call InitTabHelpFiles
            .Else_If D$ConfigTabIndex = 5
                call InitTabOtherFiles
            .Else_If D$ConfigTabIndex = 6
                call InitTabUserMenu
            .Else_If D$ConfigTabIndex = 7
                call InitTabPos
            .Else_If D$ConfigTabIndex = 8
                call InitTabLang
            .Else_If D$ConfigTabIndex = 9
                call InitTabdbp
            .Else_If D$ConfigTabIndex = 10
; Tag Dialog 5000
                call InitTabAPI
            .End_If

        ..End_If

    ...Else_If D@Message = &WM_COMMAND
        mov eax D@wParam | and D@wParam 0FFFF | shr eax 16

        ..If D@wParam = &IDCANCEL
            jmp L1>

        ..Else_If D@wParam = &IDOK
            call UpdateRegistry ConfigFilePath

            If D$UserPopUpHandle > 0
                call 'USER32.DeleteMenu' D$MenuHandle 7 &MF_BYPOSITION
            End_If
            call AddUserMenu | call EnableMenuItens D$MenuHandle | call EnableHelpMenutems D$MenuHandle
            call 'USER32.DrawMenuBar' D$hwnd
L1:         call 'User32.DestroyWindow' D@Adressee
            mov D$ConfigDialogHandle 0

        ..Else_If D@wParam = &IDHELP
            call Help D$hwnd, CfgData.B_U_AsmName, ConfigHelp, ContextHlpMessage

        ..Else_If eax = &BN_CLICKED
            mov eax D@wParam
            .If D$ConfigTabIndex = 0                ; Tree View.
                If eax = 11                         ; Check Orphans
                    xor D$CfgData.ShowOrphan &TRUE
                Else_If eax = 12                    ; Check First call only
                    xor D$CfgData.ShowLabelsOnce &TRUE
                Else_If eax = 13                    ; Check Tree View Auto-Hide
                    call CloseTree
                    xor D$CfgData.AutoHideTreeView &TRUE
                Else_If eax = 14                    ; Rebuild tree after each Compilation
                    xor D$CfgData.AutoRebuildTreeView &TRUE
                End_If

            .Else_If D$ConfigTabIndex = 1           ; Text Editor.
                call GetEditorConfig D@Adressee


            .Else_If D$ConfigTabIndex = 2           ; Bad Habits.
                If eax = 20
                    xor D$CfgData.CtrlYFlag &TRUE
                Else_If eax = 21
                    xor D$CfgData.BlockAutoDelete &TRUE
                Else_If eax = 22
                    xor D$CfgData.NoVirtualLimit &TRUE
                Else_If eax = 23
                    xor D$CfgData.WithControlA &TRUE
                End_If

L2:         .Else_If D$ConfigTabIndex = 3           ; Colors.
                pushad
                    If eax = 20                     ;D$Color1Handle
                        mov eax D$CfgData.NormalBackColor | call SetColor
                        mov D$CfgData.NormalBackColor eax | call ResetBackGroundColors
                    Else_If eax = 10                ; Color 2
                        mov eax D$CfgData.StatementColor | call SetColor | mov D$CfgData.StatementColor eax
                    Else_If eax = 11                ; Color 3
                        mov eax D$CfgData.CommentColor | call SetColor | mov D$CfgData.CommentColor eax
                    Else_If eax = 12                ; Color 4
                        mov eax D$CfgData.TextColor | call SetColor | mov D$CfgData.TextColor eax
                    Else_If eax = 13                ; Color 5
                        mov eax D$CfgData.BracketColor | call SetColor | mov D$CfgData.BracketColor eax
                    Else_If eax = 21                ; Color of Edit Controls, List Boxes,...
                        mov eax D$CfgData.DialogsBackColor | call SetColor
                        mov D$CfgData.DialogsBackColor eax | call ResetBackGroundColors
                    Else_If eax = 30
                        xor D$CfgData.WantSizeMarkerColor &TRUE
                    End_If

                    call AskForRedrawNow
                popad

            .Else_If D$ConfigTabIndex = 4           ; Help Files.
                If eax = 500
                    call Help D$hwnd, CfgData.B_U_AsmName, HelpFiles, ContextHlpMessage
                Else
                    call ConfigHelpFiles
                End_If

            .Else_If D$ConfigTabIndex = 5           ; Other Files

                pushad
                    push eax
                        If eax = 14
L1:                         call BrowseForFolder D@Adressee, Sz_PathTitle, FolderPath, PathInfo
                            call VerifyEquatesPath FolderPath | On eax = &FALSE, jmp L1<
                                                     On eax <> 0-1, jmp L1>
                            pop eax | jmp L2>
                        Else
                            call ConfigSearchFile       ; returns Ptr or 0 in eax
                        End_If
L1:                 pop ebx
                    On eax = 0, jmp L2>>
                    mov esi eax
                    If ebx = 10
                        mov edi CfgData.CalcName
                    Else_If ebx = 11
                        mov edi CfgData.ClipName
                    Else_If ebx = 12
                        mov edi CfgData.B_U_AsmName
                    Else_If ebx = 13
                        mov edi CfgData.F2Name
                    Else_If ebx = 14
                        mov edi CfgData.EquatesName
                    Else
                        jmp L2>
                    End_If

                    Do
                        lodsb | stosb
                    Loop_Until al = 0

                    call InitTabOtherFiles
L2:             popad

            .Else_If D$ConfigTabIndex = 6           ; User Menu
                On eax < 310, jmp L1>
                    On eax > 320, jmp L1>
                        call StripOneMenuUserItem | jmp L7>>

L1:             pushad
                    call CheckUserMenuItemText | On eax = 0, jmp L2>>
                popad
                pushad
                    push eax
                        call ConfigSearchFile       ; returns Ptr or 0 in eax
                    pop ebx
                    On eax = 0, jmp L2>>
                    mov esi eax

                    If ebx = 110
                        mov edi CfgData.UserMenu0Path
                    Else_If ebx = 111
                        mov edi CfgData.UserMenu1Path
                    Else_If ebx = 112
                        mov edi CfgData.UserMenu2Path
                    Else_If ebx = 113
                        mov edi CfgData.UserMenu3Path
                    Else_If ebx = 114
                        mov edi CfgData.UserMenu4Path; | I9: jmp I9>    ; just because no more '.'If
                    Else_If ebx = 115
                        mov edi CfgData.UserMenu5Path
                    Else_If ebx = 116
                        mov edi CfgData.UserMenu6Path
                    Else_If ebx = 117
                        mov edi CfgData.UserMenu7Path
                    Else_If ebx = 118
                        mov edi CfgData.UserMenu8Path
                    Else_If ebx = 119
                        mov edi CfgData.UserMenu9Path
                    Else
                        jmp L2>
                    End_If

                    Do
                        lodsb | stosb
                    Loop_Until al = 0
                    call SaveUserMenuTab | call InitTabUserMenu
L2:             popad

            .Else_If D$ConfigTabIndex = 7           ; Pos
                If eax = 50
                    On D$CfgData.SaveMainPosFlag = &FALSE, call GetUserPosTab
                Else_If eax = 51
                    On D$CfgData.SaveMainPosFlag = &FALSE, call SaveUserPosTab
                Else_If eax = 52
                    call SetMaximized
                Else_If eax = 20
                    xor D$CfgData.SaveMainPosFlag &TRUE | call InitTabPos
                End_If

          ; Tag Dialog 4800

             .Else_If D$ConfigTabIndex = 8           ; Lang
                call SetNationalLanguage

             .Else_If D$ConfigTabIndex = 9           ; DBPMenu
                call SetDBPMenu

             .Else_If D$ConfigTabIndex = 10          ; API verifications
                ;sub eax 10 | mov D$ApiCheckFlag eax
                sub eax CFG_DLL_CHECK_NORMAL | mov D$CfgData.ApiCheckFlag eax

             .End_If

        ..End_If

    ...Else_If D@Message = &WM_CTLCOLOREDIT
        jmp L1>

    ...Else_If D@Message = &WM_CTLCOLORLISTBOX
L1:     call 'GDI32.SetBkColor' D@wParam D$CfgData.DialogsBackColor
        popad | mov eax D$DialogsBackGroundBrushHandle | jmp L9>

    ...Else
L8:     popad | mov eax &FALSE | jmp L9>

    ...End_If

L7: popad | mov eax &TRUE

L9: EndP
____________________________________________________________________________________________

[NATION_CHOOSEFONT: ; EditorCHOOSEFONT
 @lStructSize: D$ len
 @hwndOwner: D$ 0
 @hDC: D$ 0
 @lpLogFont: D$ CfgData.NATION_LOGFONT
 @iPointSize: D$ 0
 @Flags: D$ &CF_SCREENFONTS__&CF_INITTOLOGFONTSTRUCT
 @rgbColors: D$ 0
 @lCustData: D$ 0
 @lpfnHook: D$ 0
 @lpTemplateName: D$ 0
 @hInstance: D$ 0
 @lpszStyle: D$ &SCREEN_FONTTYPE
 @nFontType: W$ 0
 @Alignment: W$ 0
 @nSizeMin: D$ 0
 @nSizeMax: D$ 0]


[NationalFontHandle: ?]

GetNationalFont:
    move D$NATION_CHOOSEFONT@hwndOwner D$ConfigDialogHandle
    call 'Comdlg32.ChooseFontA' NATION_CHOOSEFONT

    If eax = &TRUE
        On D$NationalFontHandle <> 0, call 'GDI32.DeleteObject' D$NationalFontHandle
        call 'GDI32.CreateFontIndirectA' CfgData.NATION_LOGFONT | mov D$NationalFontHandle eax
    End_If
ret




;;
XorScrollBar:
    xor D$CfgData.ScrollBarWanted &TRUE | call RedrawInterface
ret
;;

;;
XorToolBar:
    xor D$CfgData.ToolBarWanted &TRUE | call RedrawInterface
ret
;;

InittabTreeView:
    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 10, &WM_SETTEXT, 0, Sz_Cfg_TreeViewInfo
    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 11, &BM_SETCHECK,
                                      D$CfgData.ShowOrphan, 0
    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 12, &BM_SETCHECK,
                                      D$CfgData.ShowLabelsOnce, 0
    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 13, &BM_SETCHECK,
                                      D$CfgData.AutoHideTreeView, 0
    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 14, &BM_SETCHECK,
                                      D$CfgData.AutoRebuildTreeView, 0
ret

;[NotYet: ' Will be available for next release...' 0]

InitTabTextEditor:
    mov ebx D$CfgData.TabSpacesSize | and ebx 2 | shr ebx 1
    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 11, &BM_SETCHECK, ebx, 0
    mov ebx D$CfgData.TabSpacesSize | and ebx 4 | shr ebx 2
    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 12, &BM_SETCHECK, ebx, 0
    mov ebx D$CfgData.TabSpacesSize | and ebx 8 | shr ebx 3
    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 13, &BM_SETCHECK, ebx, 0

    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 50, &BM_SETCHECK, D$CfgData.ScrollBarWanted, 0
    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 51, &BM_SETCHECK, D$CfgData.SecurityWanted, 0
    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 52, &BM_SETCHECK, D$CfgData.UseGlobalSym_Dollar, 0
    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 53, &BM_SETCHECK, D$CfgData.AutoIndentFlag, 0
    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 54, &BM_SETCHECK, D$CfgData.LoadMRU, 0
    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 55, &BM_SETCHECK, D$CfgData.ToolBarWanted, 0
    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 56, &BM_SETCHECK, D$CfgData.SoundsWanted, 0
    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 57, &BM_SETCHECK, D$CfgData.CompletionWanted, 0
   ; call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 58, &BM_SETCHECK, D$CfgData.WriteCheckerWanted, 0
    If D$CfgData.GlobalSymbolPrefix = 167
        mov eax &TRUE
    Else
        mov eax &FALSE
    End_If
    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 58, &BM_SETCHECK, eax, 0


    mov eax CfgData.MaxBackUp | While B$eax = '0' | inc eax | End_While
    On B$eax = 0, dec eax
    call 'USER32.SetDlgItemTextA' D$ConfigTabbedDialogHandle, 200, eax
    call 'USER32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 200, &EM_SETLIMITTEXT, 4, 0

    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 301, &BM_SETCHECK, D$CfgData.BlinkingCaretWanted, 0
    call 'User32.SetDlgItemInt' D$ConfigTabbedDialogHandle, 302, D$CfgData.CaretTime, 0
ret

____________________________________________________________________________________________

InitBadHabits:
    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 10, &WM_SETTEXT,
                                      0, Sz_BadHabits

    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 20, &BM_SETCHECK,
                                      D$CfgData.CtrlYFlag, 0

    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 21, &BM_SETCHECK,
                                      D$CfgData.BlockAutoDelete, 0

    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 22, &BM_SETCHECK,
                                      D$CfgData.NoVirtualLimit, 0

    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 23, &BM_SETCHECK,
                                      D$CfgData.WithControlA, 0
ret
____________________________________________________________________________________________


Proc InitTabColors:

    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 30, &BM_SETCHECK, D$CfgData.WantSizeMarkerColor, 0

EndP



;;
  Note: a Durty hack up there, because i don't want to rewrite all of the Routines
  concerned by 'CfgData.EquatesName' (providing the Path to all RosAsm Files, now). Previously
  i did not know how to do what 'BrowseForFolder' actually does, and i was retrieving
  the Path by runing a usual 'GetOpenFileName' pointing to Equates.equ.
;;



InitTabUserMenu:
    mov esi UserMenuItemsPtrs, edi UserMenuPathsPtrs, ebx 10, ecx 210

L0: push edi, ecx, esi, ebx
        call 'USER32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, ecx, &WM_SETTEXT,
                                          0, D$edi
        pop ebx, esi | push esi, ebx
        call 'USER32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, ebx, &WM_SETTEXT,
                                          0, D$esi
    pop ebx, esi, ecx, edi
    add esi 4 | add edi 4 | inc ebx | inc ecx
    cmp D$esi 0 | ja L0<
ret


; ebx = 310 Based ID of [x] Button.

StripOneMenuUserItem:
    sub eax 310
  ; 'CfgData.UserMenu0String' length is 8 dWords (32 Bytes per Record)
  ; 'UserMenu0Path' is 64 dWords (256 Bytes per Record)
  ; (sizes for ease of pointing).

    shl eax 5 ; * 32  (8 * dWord)

    lea edi D$CfgData.UserMenu0String+eax | mov esi edi | add esi (4*8)
    mov ecx (8*8) | rep movsd

    shl eax 3  ; this is 3 more times > * 256 (64 * dWord)

    lea edi D$CfgData.UserMenu0Path+eax | mov esi edi | add esi (4*64)
    mov ecx (64*8) | rep movsd

    call InitTabUserMenu
ret


; Tag Dialog 4700 >>> Pos

InitTabPos:
     call 'USER32.SetDlgItemInt' D$ConfigTabbedDialogHandle, 10, D$CfgData.WindowX, &NULL
     call 'USER32.SetDlgItemInt' D$ConfigTabbedDialogHandle, 11, D$CfgData.WindowY, &NULL
     call 'USER32.SetDlgItemInt' D$ConfigTabbedDialogHandle, 12, D$CfgData.WindowW, &NULL
     call 'USER32.SetDlgItemInt' D$ConfigTabbedDialogHandle, 13, D$CfgData.WindowH, &NULL

     If D$CfgData.IsMaximizedFlag = &SW_MAXIMIZE
        call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 52,
                                          &BM_SETCHECK &TRUE, 0
        mov eax &FALSE

     Else_If D$CfgData.SaveMainPosFlag = &TRUE
        call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 20,
                                          &BM_SETCHECK &TRUE, 0
        mov eax &FALSE

     End_If

     push eax
     call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 10, &WM_ENABLE, eax, 0
     pop eax | push eax
     call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 11, &WM_ENABLE, eax, 0
     pop eax | push eax
     call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 12, &WM_ENABLE, eax, 0
     pop eax
     call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 13, &WM_ENABLE, eax, 0
ret


SetMaximized:
     If D$CfgData.IsMaximizedFlag = &SW_SHOWNORMAL
        mov D$CfgData.IsMaximizedFlag &SW_MAXIMIZE
     Else
        mov D$CfgData.IsMaximizedFlag &SW_SHOWNORMAL
     End_If

     call 'USER32.ShowWindow'  D$hwnd, D$CfgData.IsMaximizedFlag
ret

; Tag Dialog 4800

InitTabLang:
    .If D$CfgData.StringsLanguage = '.en'
        call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 10, &BM_SETCHECK, 1, 0
    .Else_If D$CfgData.StringsLanguage = '.fr'
        call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 11, &BM_SETCHECK, 1, 0
    .Else_If D$CfgData.StringsLanguage = '.br'
        call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 12, &BM_SETCHECK, 1, 0
    .Else_If D$CfgData.StringsLanguage = '.sp'
        call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 13, &BM_SETCHECK, 1, 0
    .Else_If D$CfgData.StringsLanguage = '.zh'
        call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 14, &BM_SETCHECK, 1, 0
    .Else_If D$CfgData.StringsLanguage = '.it'
        call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 15, &BM_SETCHECK, 1, 0
    .Else_If D$CfgData.StringsLanguage = '.de'
        call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 16, &BM_SETCHECK, 1, 0
    .Else_If D$CfgData.StringsLanguage = '.no'
        call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 17, &BM_SETCHECK, 1, 0
    .Else_If D$CfgData.StringsLanguage = '.ca'
        call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 18, &BM_SETCHECK, 1, 0
    .Else
        call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 10, &BM_SETCHECK, 1, 0
    .End_If

    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 100, &EM_SETMARGINS,
                                      &EC_LEFTMARGIN__&EC_RIGHTMARGIN, 0100010

    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 100, &WM_SETTEXT, 0,
    {"
This Tab is for the definition of the Language to be used for displaying the Errors Messages given at Compile-Time, by the Assembler. The method will be generalized to the other Messages progressively.

Before using, you must have the National Strings Files, in a '.../RosAsmFiles/Lang/' Folder. If you downloaded 'RosAsmFull.zip', you have nothing to do. If you dowloaded the partial Files, unzip 'LangFiles.zip', in such a Folder.

The [National Font] Button is for choosing the Font to be used for dispaying the Error Messages. For the 'Ascii Users', this is just an option, but for the 'Unicode Users', - actualy only the [Chinese] ones -, this Font MUST be defined.

If your Language is missing, in this list, and if you wish to do the translation work, go to your Directory of 'RosAsm Files', and, in the [Lang] Folder, take the 'RosAsmStrings.en' Files, in any Editor.

In this File:

The '$$$$1', '$$$$2', ... Markers are simple Strings IDs, that you have to leave the way they are. These IDs are used by RosAsm to point out what National String subsitution matches with the default one.

In case you would see some '#1', '#2', ... inside a String, let these special Markers, as they are. These ones are used by RosAsm to mark the Positions of some Components of the Strings. For example, if an Error Message includes a Variable Number, these Markers are replaced on the fly, by the wished Numbers.

When you are over with a Translation, send me your work by Mail, at < betov@free.fr >, so that i could include it, and implement the needed Radio Button is this Tab.

", 0}
ret
____________________________________________________________________________________________

InitTabdbp:
    If D$CfgData.DBPMenuOn = DOUBLE_CLICK_ACTION
        call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 11, &BM_SETCHECK, 1, 0
        call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 12, &BM_SETCHECK, 0, 0
    Else
        call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 11, &BM_SETCHECK, 0, 0
        call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 12, &BM_SETCHECK, 1, 0
    End_If
ret


InitTabAPI:
    ;mov eax 10 | add eax D$ApiCheckFlag
    mov eax CFG_DLL_CHECK_NORMAL | add eax D$CfgData.ApiCheckFlag

    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, eax, &BM_SETCHECK, &BST_CHECKED, 0

    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 100, &WM_SETTEXT, 0, Sz_ApiCheckInfo
ret


SetDBPMenu:
    If eax = 11
        mov D$CfgData.DBPMenuOn DOUBLE_CLICK_ACTION
    Else
        mov D$CfgData.DBPMenuOn RIGHT_CLICK_ACTION
    End_If
ret


____________________________________________________________________________________________

; User ask for a 'ConfigSearchFile'. He must first set the Menu Item text:

[TitleErrorUserMenu: 'User Menu:', 0
 ErrorUserMenu:      'Enter the Menu item Text in the EditBox first.', 0]

CheckUserMenuItemText:
  ; > in: eax = ID of [File...] Button (first one = 110
    push eax
        sub eax 110 | shl eax 5
        lea edi D$CfgData.UserMenu0String+eax
    pop eax
    push edi
        sub eax 100                             ; Menu Item Edit Control (First one = 10)
        call 'USER32.GetDlgItem' D$ConfigTabbedDialogHandle eax
    pop edi
    call 'USER32.SendMessageA' eax &WM_GETTEXT 30 edi
    If eax = 0
        call 'USER32.MessageBoxA' D$hwnd, ErrorUserMenu, TitleErrorUserMenu, &MB_SYSTEMMODAL
        mov eax &FALSE
    Else
        mov eax &TRUE
    End_If
ret


SaveUserMenuTab:
    pushad
        mov edi CfgData.UserMenu0String, eax 10
L1:     push edi, eax
            call 'USER32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, eax,
                                              &WM_GETTEXT, 30, edi
        pop eax, edi
        inc eax | add edi 32 | cmp edi CfgData.UserMenu9String | jbe L1<

        mov esi CfgData.UserMenu0String, edi CfgData.UserMenu0Path
L1:     On B$esi = 0, mov B$edi 0
        add esi 32 | add edi 256 | cmp edi CfgData.UserMenu9Path | jbe L1<
    popad
ret



GetUserPosTab:
    call 'User32.GetWindowRect' D$hwnd CfgData.WindowX
    If D$CfgData.WindowX > 0FFF_FFFF
        mov D$CfgData.WindowX 0
        mov D$CfgData.WindowY 0
        call 'USER32.GetSystemMetrics' &SM_CXSCREEN | mov D$CfgData.WindowW eax
        call 'USER32.GetSystemMetrics' &SM_CYSCREEN | mov D$CfgData.WindowH eax
    Else
        mov eax D$CfgData.WindowX | sub D$CfgData.WindowW eax
        mov eax D$CfgData.WindowY | sub D$CfgData.WindowH eax
    End_If
    call InitTabPos
ret


[ConfigFilesFilters: B$ 'All'  0  '*.*'   0  0] [FullPathUserChoice: B$ ? #260]
[ConfigInitialDir: B$ ? #260]
[ConfigFileTitle: 'Choose the file to asign to the Menu', 0]

[CONFIGOPENFILENAME:
 @lStructSize: D$ LEN
 @hWndOwner: D$ 0
 @hInstance: D$ 0
 @lpstrFilter: D$ ConfigFilesFilters
 @lpstrCustomFilter: D$ 0
 @nMaxCustFilter: D$ 0
 @nFilterIndex: D$ 0
 @lpstrFile: D$ FullPathUserChoice
 @nMaxFile: D$ 260
 @lpstrFileTitle: D$ 0
 @nMaxFileTitle: D$ 0
 @lpstrInitialDir: D$ ConfigInitialDir
 @lpstrTitle: D$ ConfigFileTitle
 @Flags: D$ 0281804
 @nFileOffset: W$ 0
 @nFileExtension: W$ 0
 @lpstrDefExt: D$ 0
 @lCustData: D$ 0
 @lpfnHook: D$ 0
 @lpTemplateName: D$ 0]

ConfigSearchFile:
    move D$CONFIGOPENFILENAME@hWndOwner D$ConfigDialogHandle
    move D$CONFIGOPENFILENAME@hInstance D$hInstance
    mov edi FullPathUserChoice, al 0, ecx 260 | rep stosb
    call 'COMDLG32.GetOpenFileNameA' CONFIGOPENFILENAME
    If B$FullPathUserChoice <> 0
        mov eax FullPathUserChoice
    Else
        mov eax 0
    End_If
ret

SaveUserPosTab:
    call 'User32.SendDlgItemMessageA' D$ConfigTabbedDialogHandle, 20, &BM_GETCHECK, 0, 0
    mov D$CfgData.SaveMainPosFlag eax
    call 'User32.GetDlgItemInt' D$ConfigTabbedDialogHandle, 10, &NULL, &NULL
    mov D$CfgData.WindowX eax
    call 'User32.GetDlgItemInt' D$ConfigTabbedDialogHandle, 11, &NULL, &NULL
    mov D$CfgData.WindowY eax
    call 'User32.GetDlgItemInt' D$ConfigTabbedDialogHandle, 12, &NULL, &NULL
    mov D$CfgData.WindowW eax
    call 'User32.GetDlgItemInt' D$ConfigTabbedDialogHandle, 13, &NULL, &NULL
    mov D$CfgData.WindowH eax

    call 'User32.MoveWindow' D$hwnd, D$CfgData.WindowX, D$CfgData.WindowY, D$CfgData.WindowW, D$CfgData.WindowH, &TRUE

    mov eax D$CfgData.WindowX | or eax D$CfgData.WindowY
    ..If eax = 0
        call 'USER32.GetSystemMetrics' &SM_CXSCREEN
        .If eax = D$CfgData.WindowW
            call 'USER32.GetSystemMetrics' &SM_CYSCREEN
            If eax = D$CfgData.WindowH
                call 'USER32.ShowWindow' D$hwnd, &SW_MAXIMIZE
            End_if
        .End_If
    ..End_If
ret

____________________________________________________________________________________________
____________________________________________________________________________________________
____________________________________________________________________________________________
;;
    
    The default RegistryData is a array of RegistryData structures. The last value of the array is filled with 0
    
    RegistryData.pStringNameType: D$ 0 ; pointer to a null terminated string that helps identify the type of register
    RegistryData.RegType: D$ 0 ; The register value used to read or save files to registry. See OpenRegistry, ReadRegistry, UpdateRegistry, CloseRegistry etc
                               ; It can contains the following equates:
                                 &REG_DWORD - If this flag is set, the Data member of this structure contains a Dword
                                 &REG_BINARY - If this flag is set, the Data member of the structure is a pointer to a structure or data
                                 &REG_SZ - If this flag is set, the Data member of the struct8ur is a pointer to a nuull terminated string
    RegistryData.Data: D$ 0 ; The data of the register. It can be a pointer or a integer, depending of the pStringNameType


;;

[RegistryData.pStringNameTypeDis 0
 RegistryData.RegTypeDis 4
 RegistryData.Data 8]

[Size_of_RegistryData 12]

; See: Size_Of_LOGFONTA and Size_Of_LOGFONTW

; see UpdateRegistry2
Proc UpdateRegistry:
    Arguments @pConfigPath

    call WriteConfigFile D@pConfigPath

EndP

____________________________________________________________________________________________
____________________________________________________________________________________________

;;
  Auto initialize the companion Files registers if this is a first install done
  after unzipping the whole Package.
;;

; OpenEquFiles
Proc AutoInit:  ; 'RegistryData'
    Local @CurDir
    Structure @TmpDir &MAXPATH, @pActualDirDis 0
    Uses ecx, edx, edi

    mov edi D@TmpDir
    call 'RosMem.FastZeroMem' edi, &MAXPATH
    call GetDirectory edi
    If eax = 0
        call ReportWinError {'Failed to get initial working directory' 0}
        call 'Kernel32.ExitProcess' &NULL
    End_If
    add edi eax
    If B$edi-1 <> '\'
        mov B$edi '\' | inc edi
    End_If

    C_call 'FastCRT.FormatStr' edi, {'%s' 0}, {B$ "RosAsmFiles\", 0}
    add edi eax
    mov D@CurDir edi

    ; 'Equates.inc'
    C_call 'FastCRT.FormatStr' edi, {'%s' 0}, Sz_EquatesName
    add edi eax
    call IsFileFound D@TmpDir
    .If eax = &TRUE
        mov edi CfgData.EquatesName
        C_call 'FastCRT.FormatStr' edi, {'%s' 0}, D@TmpDir

        ; 'B_U_Asm.exe'
        mov edi D@CurDir
        C_call 'FastCRT.FormatStr' edi, {'%s' 0}, Sz_B_U_AsmName
        call IsFileFound D@TmpDir
        If eax = &TRUE
            mov edi CfgData.B_U_AsmName
            call 'RosMem.FastZeroMem' edi, &MAXPATH
            C_call 'FastCRT.FormatStr' edi, {'%s' 0}, D@TmpDir
        End_If

        ; 'Clip.txt'
        mov edi D@CurDir
        C_call 'FastCRT.FormatStr' edi, {'%s' 0}, Sz_ClipName
        call IsFileFound D@TmpDir
        If eax = &TRUE
            mov edi CfgData.ClipName
            call 'RosMem.FastZeroMem' edi, &MAXPATH
            C_call 'FastCRT.FormatStr' edi, {'%s' 0}, D@TmpDir
        End_If

    .End_If

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

; add a User Menu if any.

[UserPopUpHandle: 0    UserPopMenu: 'User', 0]

[MENUITEMINFO:
 @cbSize: D$ len
 @fMask: D$ 0
 @fType: D$ &MFT_STRING
 @fState: D$ 0
 @wID: D$ 0
 @hSubMenu: D$ 0
 @hbmpChecked: D$ 0
 @hbmpUnchecked: D$ 0
 @dwItemData: D$ 0
 @dwTypeData: D$ 0
 @cch: D$ 0]

[IDM_USER_MNU_0 2000]
[IDM_USER_MNU_1 2001]
[IDM_USER_MNU_2 2002]
[IDM_USER_MNU_3 2003]
[IDM_USER_MNU_4 2004]
[IDM_USER_MNU_5 2005]
[IDM_USER_MNU_6 2006]
[IDM_USER_MNU_7 2007]
[IDM_USER_MNU_8 2008]
[IDM_USER_MNU_9 2009]

AddUserMenu:
    On B$CfgData.UserMenu0Path = 0, jmp L9>>
    On B$CfgData.UserMenu0String = 0, jmp L9>>

    call 'USER32.CreatePopupMenu' | mov D$UserPopUpHandle eax
    call 'USER32.AppendMenuA' D$UserPopUpHandle &MF_STRING IDM_USER_MNU_0 CfgData.UserMenu0String

    On B$CfgData.UserMenu1Path = 0, jmp L8>>
    On B$CfgData.UserMenu1String = 0, jmp L8>>
        call 'USER32.AppendMenuA' D$UserPopUpHandle &MF_STRING IDM_USER_MNU_1 CfgData.UserMenu1String
    On B$CfgData.UserMenu2Path = 0, jmp L8>>
    On B$CfgData.UserMenu2String = 0, jmp L8>>
        call 'USER32.AppendMenuA' D$UserPopUpHandle &MF_STRING IDM_USER_MNU_2 CfgData.UserMenu2String
    On B$CfgData.UserMenu3Path = 0, jmp L8>>
    On B$CfgData.UserMenu3String = 0, jmp L8>>
        call 'USER32.AppendMenuA' D$UserPopUpHandle &MF_STRING IDM_USER_MNU_3 CfgData.UserMenu3String
    On B$CfgData.UserMenu4Path = 0, jmp L8>>
    On B$CfgData.UserMenu4String = 0, jmp L8>>
        call 'USER32.AppendMenuA' D$UserPopUpHandle &MF_STRING IDM_USER_MNU_4 CfgData.UserMenu4String
    On B$CfgData.UserMenu5Path = 0, jmp L8>>
    On B$CfgData.UserMenu5String = 0, jmp L8>>
        call 'USER32.AppendMenuA' D$UserPopUpHandle &MF_STRING IDM_USER_MNU_5 CfgData.UserMenu5String
    On B$CfgData.UserMenu6Path = 0, jmp L8>>
    On B$CfgData.UserMenu6String = 0, jmp L8>>
        call 'USER32.AppendMenuA' D$UserPopUpHandle &MF_STRING IDM_USER_MNU_6 CfgData.UserMenu6String
    On B$CfgData.UserMenu7Path = 0, jmp L8>>
    On B$CfgData.UserMenu7String = 0, jmp L8>>
        call 'USER32.AppendMenuA' D$UserPopUpHandle &MF_STRING IDM_USER_MNU_7 CfgData.UserMenu7String
    On B$CfgData.UserMenu8Path = 0, jmp L8>>
    On B$CfgData.UserMenu8String = 0, jmp L8>>
        call 'USER32.AppendMenuA' D$UserPopUpHandle &MF_STRING IDM_USER_MNU_8 CfgData.UserMenu8String
    On B$CfgData.UserMenu9Path = 0, jmp L8>>
    On B$CfgData.UserMenu9String = 0, jmp L8>>
        call 'USER32.AppendMenuA' D$UserPopUpHandle &MF_STRING IDM_USER_MNU_9 CfgData.UserMenu9String

 L8: call 'USER32.InsertMenuA' D$MenuHandle 7 &MF_BYPOSITION__&MF_STRING__&MF_POPUP, D$UserPopUpHandle  UserPopMenu

L9: ret

____________________________________________________________________________________________
____________________________________________________________________________________________

;;
    SetMainConfigFilePath
        This function sets the config file on the main rosasm directory (the currently working on)

    pConfigPath(out): Store the output path and filename of the config file in the main rosasm directory

    Return Values: none
;;

; Using a Config File instead of the Registry. Implemented by Eric, October the 19th of 2006

[ConfigBinaryName: B$ 'config.bin' 0]
[ConfigSizeReadWrite: D$ 0]
[ConfigDataSize: D$ 0]
[ConfigFilePath: B$ 0 #&MAX_PATH]

Proc SetMainConfigFilePath:
    Arguments @pOutputConfigPath, @pConfigFileName
    Uses edi, ecx, edx

    mov edi D@pOutputConfigPath
    call 'KERNEL32.GetCurrentDirectoryA' &MAX_PATH, edi
    add edi eax
    C_call 'FastCRT.FormatStr' edi, {'\%s' 0}, D@pConfigFileName

EndP

;;
    This function saves the conig data
        pConfigPath(in) - Path and filename of the config file, previously create with SetMainConfigFilePath
;;
; see RsrcWriteMasmStringScript
Proc WriteConfigFile:
    Arguments @pConfigPath
    Local @hCfgFile, @CfgSize, @pCfgmem, @pCurEnding, @iCount
    Uses esi, edi, ecx, edx


    mov esi CfgData
    call GetConfigFileSize esi
    mov D@CfgSize eax

    lea eax D@pCfgmem | mov D$eax 0
    call 'RosMem.VMemAlloc' eax, D@CfgSize
    mov edi eax
;    mov esi Size_Of_CfgData
    call 'RosMem.FastMemcpy' edi, esi, Size_Of_CfgData
    ; just to make sure we will have the proper Initial signatures
    mov D$edi+CfgData.MagicSignatureDis 'RCFG'
    mov D$edi+CfgData.MajorVersionDis CFG_MAJOR_VER
    mov D$edi+CfgData.MinorVersionDis CFG_MINOR_VER
    mov eax edi | add eax Size_Of_CfgData | Align_on 4 eax | mov D@pCurEnding eax
    mov esi edi ; Point at the start of the Cfg structure in memory to esi in order to we fill the proper offsets to the pointers

    ; start pointing the offset to CfgData.pNATION_LOGFONT in memory
    mov eax D@pCurEnding | sub eax esi | mov D$esi+CfgData.pNATION_LOGFONTDis eax
    ; fill the data at the end of the structure
    call 'RosMem.FastMemcpy' D@pCurEnding, CfgData.NATION_LOGFONT, Size_Of_LOGFONTA
    add D@pCurEnding Size_Of_LOGFONTA | Align_on 4 D@pCurEnding ; go to the next address to insert the next data

    ; start pointing the offset to CfgData.pUNICODE_EDITION_LOGFONT in memory
    mov eax D@pCurEnding | sub eax esi | mov D$esi+CfgData.pUNICODE_EDITION_LOGFONTDis eax
    ; fill the data at the end of the structure
    call 'RosMem.FastMemcpy' D@pCurEnding, CfgData.UNICODE_EDITION_LOGFONT, Size_Of_LOGFONTW
    add D@pCurEnding Size_Of_LOGFONTW | Align_on 4 D@pCurEnding ; go to the next address to insert the next data

    ; start pointing the offset to CfgData.pCbBuffer_LOGFONT in memory
    mov eax D@pCurEnding | sub eax esi | mov D$esi+CfgData.pcbbuffer_LOGFONTDis eax
    ; fill the data at the end of the structure
    call 'RosMem.FastMemcpy' D@pCurEnding, CfgData.CbBuffer_LOGFONT, Size_Of_LOGFONTA
    add D@pCurEnding Size_Of_LOGFONTA | Align_on 4 D@pCurEnding ; go to the next address to insert the next data

    ; start pointing the offset to CfgData.EditorLOGFONT in memory
    mov eax D@pCurEnding | sub eax esi | mov D$esi+CfgData.pEditorLOGFONTDis eax
    ; fill the data at the end of the structure
    call 'RosMem.FastMemcpy' D@pCurEnding, CfgData.EditorLOGFONT, Size_Of_LOGFONTA
    add D@pCurEnding Size_Of_LOGFONTA | Align_on 4 D@pCurEnding ; go to the next address to insert the next data

    ; start pointing the offset to CfgData.pCalcName in memory
    mov eax D@pCurEnding | sub eax esi | mov D$esi+CfgData.pCalcNameDis eax
    ; fill the data at the end of the structure
    C_call 'FastCRT.FormatStr' D@pCurEnding, {'%s' 0}, CfgData.CalcName
    If eax <> 0
        inc eax | add D@pCurEnding eax | Align_on 4 D@pCurEnding ; go to the next address to insert the next data - incremented eax to skip the null terminated byte
    Else
        mov D$esi+CfgData.pCalcNameDis 0
    End_If

    ; start pointing the offset to CfgData.pEquatesName in memory
    mov eax D@pCurEnding | sub eax esi | mov D$esi+CfgData.pEquatesNameDis eax
    ; fill the data at the end of the structure
    C_call 'FastCRT.FormatStr' D@pCurEnding, {'%s' 0}, CfgData.EquatesName
    If eax <> 0
        inc eax | add D@pCurEnding eax | Align_on 4 D@pCurEnding ; go to the next address to insert the next data - incremented eax to skip the null terminated byte
    Else
        mov D$esi+CfgData.pEquatesNameDis 0
    End_If

    ; start pointing the offset to CfgData.pF2Name in memory
    mov eax D@pCurEnding | sub eax esi | mov D$esi+CfgData.pF2NameDis eax
    ; fill the data at the end of the structure
    C_call 'FastCRT.FormatStr' D@pCurEnding, {'%s' 0}, CfgData.F2Name
    If eax <> 0
        inc eax | add D@pCurEnding eax | Align_on 4 D@pCurEnding ; go to the next address to insert the next data - incremented eax to skip the null terminated byte
    Else
        mov D$esi+CfgData.pF2NameDis 0
    End_If

    ; start pointing the offset to CfgData.pB_U_AsmName in memory
    mov eax D@pCurEnding | sub eax esi | mov D$esi+CfgData.pB_U_AsmNameDis eax
    ; fill the data at the end of the structure
    C_call 'FastCRT.FormatStr' D@pCurEnding, {'%s' 0}, CfgData.B_U_AsmName
    If eax <> 0
        inc eax | add D@pCurEnding eax | Align_on 4 D@pCurEnding
    Else
        mov D$esi+CfgData.pB_U_AsmNameDis 0
    End_If

    ; start pointing the offset to CfgData.pWin32HlpName in memory
    mov eax D@pCurEnding | sub eax esi | mov D$esi+CfgData.pWin32HlpNameDis eax
    ; fill the data at the end of the structure
    C_call 'FastCRT.FormatStr' D@pCurEnding, {'%s' 0}, CfgData.Win32HlpName
    If eax <> 0
        inc eax | add D@pCurEnding eax | Align_on 4 D@pCurEnding
    Else
        mov D$esi+CfgData.pWin32HlpNameDis 0
    End_If

    ; start pointing the offset to CfgData.pMmediaHlpName in memory
    mov eax D@pCurEnding | sub eax esi | mov D$esi+CfgData.pMmediaHlpNameDis eax
    ; fill the data at the end of the structure
    C_call 'FastCRT.FormatStr' D@pCurEnding, {'%s' 0}, CfgData.MmediaHlpName
    If eax <> 0
        inc eax | add D@pCurEnding eax | Align_on 4 D@pCurEnding
    Else
        mov D$esi+CfgData.pMmediaHlpNameDis 0
    End_If

    ; start pointing the offset to CfgData.pOpenGlHlpName in memory
    mov eax D@pCurEnding | sub eax esi | mov D$esi+CfgData.pOpenGlHlpNameDis eax
    ; fill the data at the end of the structure
    C_call 'FastCRT.FormatStr' D@pCurEnding, {'%s' 0}, CfgData.OpenGlHlpName
    If eax <> 0
        inc eax | add D@pCurEnding eax | Align_on 4 D@pCurEnding
    Else
        mov D$esi+CfgData.pOpenGlHlpNameDis 0
    End_If

    ; start pointing the offset to CfgData.pDxHlpName in memory
    mov eax D@pCurEnding | sub eax esi | mov D$esi+CfgData.pDxHlpNameDis eax
    ; fill the data at the end of the structure
    C_call 'FastCRT.FormatStr' D@pCurEnding, {'%s' 0}, CfgData.DxHlpName
    If eax <> 0
        inc eax | add D@pCurEnding eax | Align_on 4 D@pCurEnding
    Else
        mov D$esi+CfgData.pDxHlpNameDis 0
    End_If

    ; start pointing the offset to CfgData.pWinsockHlpName in memory
    mov eax D@pCurEnding | sub eax esi | mov D$esi+CfgData.pWinsockHlpNameDis eax
    ; fill the data at the end of the structure
    C_call 'FastCRT.FormatStr' D@pCurEnding, {'%s' 0}, CfgData.WinsockHlpName
    If eax <> 0
        inc eax | add D@pCurEnding eax | Align_on 4 D@pCurEnding
    Else
        mov D$esi+CfgData.pWinsockHlpNameDis 0
    End_If

    ; start pointing the offset to CfgData.pSDLRefName in memory
    mov eax D@pCurEnding | sub eax esi | mov D$esi+CfgData.pSDLRefNameDis eax
    ; fill the data at the end of the structure
    C_call 'FastCRT.FormatStr' D@pCurEnding, {'%s' 0}, CfgData.SDLRefName
    If eax <> 0
        inc eax | add D@pCurEnding eax | Align_on 4 D@pCurEnding
    Else
        mov D$esi+CfgData.pSDLRefNameDis 0
    End_If

    ; start pointing the offset to CfgData.psqliteName in memory
    mov eax D@pCurEnding | sub eax esi | mov D$esi+CfgData.psqliteNameDis eax
    ; fill the data at the end of the structure
    C_call 'FastCRT.FormatStr' D@pCurEnding, {'%s' 0}, CfgData.sqliteName
    If eax <> 0
        inc eax | add D@pCurEnding eax | Align_on 4 D@pCurEnding
    Else
        mov D$esi+CfgData.psqliteNameDis 0
    End_If

    ; start pointing the offset to CfgData.pDevILName in memory
    mov eax D@pCurEnding | sub eax esi | mov D$esi+CfgData.pDevILNameDis eax
    ; fill the data at the end of the structure
    C_call 'FastCRT.FormatStr' D@pCurEnding, {'%s' 0}, CfgData.DevILName
    If eax <> 0
        inc eax | add D@pCurEnding eax | Align_on 4 D@pCurEnding
    Else
        mov D$esi+CfgData.pDevILNameDis 0
    End_If

    ; start pointing the offset to CfgData.pClipName in memory
    mov eax D@pCurEnding | sub eax esi | mov D$esi+CfgData.pClipNameDis eax
    ; fill the data at the end of the structure
    C_call 'FastCRT.FormatStr' D@pCurEnding, {'%s' 0}, CfgData.ClipName
    If eax <> 0
        inc eax | add D@pCurEnding eax | Align_on 4 D@pCurEnding
    Else
        mov D$esi+CfgData.pClipNameDis 0
    End_If

;;
; deletar
C_call 'FastCRT.FormatStr' CfgData.UserMenu0String, {'%s' 0}, {"tygg", 0} | mov eax CfgData.UserMenu0String | mov D$CfgData.pUserMenu0String eax
C_call 'FastCRT.FormatStr' CfgData.UserMenu1String, {'%s' 0}, {"1tgg", 0} | mov eax CfgData.UserMenu1String | mov D$CfgData.pUserMenu1String eax
C_call 'FastCRT.FormatStr' CfgData.UserMenu2String, {'%s' 0}, {"12ygg", 0} | mov eax CfgData.UserMenu2String | mov D$CfgData.pUserMenu2String eax
C_call 'FastCRT.FormatStr' CfgData.UserMenu3String, {'%s' 0}, {"476ygg", 0} | mov eax CfgData.UserMenu3String | mov D$CfgData.pUserMenu3String eax
C_call 'FastCRT.FormatStr' CfgData.UserMenu4String, {'%s' 0}, {"**tygg", 0} | mov eax CfgData.UserMenu4String | mov D$CfgData.pUserMenu4String eax
C_call 'FastCRT.FormatStr' CfgData.UserMenu5String, {'%s' 0}, {"478ygg", 0} | mov eax CfgData.UserMenu5String | mov D$CfgData.pUserMenu5String eax
C_call 'FastCRT.FormatStr' CfgData.UserMenu6String, {'%s' 0}, {"123tygg", 0} | mov eax CfgData.UserMenu6String | mov D$CfgData.pUserMenu6String eax
C_call 'FastCRT.FormatStr' CfgData.UserMenu7String, {'%s' 0}, {"kktygg", 0} | mov eax CfgData.UserMenu7String | mov D$CfgData.pUserMenu7String eax
C_call 'FastCRT.FormatStr' CfgData.UserMenu8String, {'%s' 0}, {"pptygg", 0} | mov eax CfgData.UserMenu8String | mov D$CfgData.pUserMenu8String eax
C_call 'FastCRT.FormatStr' CfgData.UserMenu9String, {'%s' 0}, {"xxtygg", 0} | mov eax CfgData.UserMenu9String | mov D$CfgData.pUserMenu9String eax
C_call 'FastCRT.FormatStr' CfgData.UserMenu0Path, {'%s' 0}, {"trygg", 0} | mov eax CfgData.UserMenu0Path | mov D$CfgData.pUserMenu0Path eax
C_call 'FastCRT.FormatStr' CfgData.UserMenu1Path, {'%s' 0}, {"r1tgg", 0} | mov eax CfgData.UserMenu1Path | mov D$CfgData.pUserMenu1Path eax
C_call 'FastCRT.FormatStr' CfgData.UserMenu2Path, {'%s' 0}, {"r12ygg", 0} | mov eax CfgData.UserMenu2Path | mov D$CfgData.pUserMenu2Path eax
C_call 'FastCRT.FormatStr' CfgData.UserMenu3Path, {'%s' 0}, {"s476ygg", 0} | mov eax CfgData.UserMenu3Path | mov D$CfgData.pUserMenu3Path eax
C_call 'FastCRT.FormatStr' CfgData.UserMenu4Path, {'%s' 0}, {"*3*tygg", 0} | mov eax CfgData.UserMenu4Path | mov D$CfgData.pUserMenu4Path eax
C_call 'FastCRT.FormatStr' CfgData.UserMenu5Path, {'%s' 0}, {"t478ygg", 0} | mov eax CfgData.UserMenu5Path | mov D$CfgData.pUserMenu5Path eax
C_call 'FastCRT.FormatStr' CfgData.UserMenu6Path, {'%s' 0}, {"kjhg123tygg", 0} | mov eax CfgData.UserMenu6Path | mov D$CfgData.pUserMenu6Path eax
C_call 'FastCRT.FormatStr' CfgData.UserMenu7Path, {'%s' 0}, {"mkktygg", 0} | mov eax CfgData.UserMenu7Path | mov D$CfgData.pUserMenu7Path eax
C_call 'FastCRT.FormatStr' CfgData.UserMenu8Path, {'%s' 0}, {"mpptygg", 0} | mov eax CfgData.UserMenu8Path | mov D$CfgData.pUserMenu8Path eax
C_call 'FastCRT.FormatStr' CfgData.UserMenu9Path, {'%s' 0}, {"dxxtygg", 0} | mov eax CfgData.UserMenu9Path | mov D$CfgData.pUserMenu9Path eax

; -----
;;
    ; start pointing the offset to CfgData.pArrayUserMnuData in memory
    ..If D$esi+CfgData.pArrayUserMnuDataDis <> 0
        mov D@iCount MAX_CFG_USER_MENUS
        mov eax (MAX_CFG_USER_MENUS*Size_Of_ArrayUserMenu) | add eax D@pCurEnding | mov ecx eax ; ecx = starting point of the usermenu string
        mov edi D$esi+CfgData.pArrayUserMnuDataDis
        mov eax D@pCurEnding | sub eax esi | mov D$esi+CfgData.pArrayUserMnuDataDis eax
        mov edx D@pCurEnding ; start of our array pointer CfgData.ArrayUserMenu
        .Do
            .If D$edi+ArrayUserMenu.StringDis <> 0
                C_call 'FastCRT.FormatStr' ecx, {'%s' 0}, D$edi+ArrayUserMenu.StringDis
                mov D$edx+ArrayUserMenu.StringDis ecx
                add ecx eax | inc ecx | Align_on 4 ecx ; inc ecx to skip the null terminated byte
                If eax = 0
                    mov D$edx+ArrayUserMenu.StringDis 0
                Else
                    mov eax D$edx+ArrayUserMenu.StringDis | sub eax esi | mov D$edx+ArrayUserMenu.StringDis eax ; update pointer to offset
                End_If
            .End_If
            .If D$edi+ArrayUserMenu.PathDis <> 0
                C_call 'FastCRT.FormatStr' ecx, {'%s' 0}, D$edi+ArrayUserMenu.PathDis
                mov D$edx+ArrayUserMenu.PathDis ecx
                add ecx eax | inc ecx | Align_on 4 ecx ; inc ecx to skip the null terminated byte
                If eax = 0
                    mov D$edx+ArrayUserMenu.PathDis 0
                Else
                    mov eax D$edx+ArrayUserMenu.PathDis | sub eax esi | mov D$edx+ArrayUserMenu.PathDis eax ; update pointer to offset
                End_If
            .End_If
            add edx Size_Of_ArrayUserMenu
            add edi Size_Of_ArrayUserMenu
        .Loop_Until_Zero D@iCount
        inc ecx | Align_on 4 ecx | mov D@pCurEnding ecx
    ..Else
        mov D$esi+CfgData.UserMnuDataCntDis 0
    ..End_If

    ; start pointing the offset to CfgData.pArrayMRU in memory
    ..If D$esi+CfgData.pArrayMRUDis <> 0
        mov D@iCount MAX_CFG_MRU
        mov eax (MAX_CFG_MRU*4) | add eax D@pCurEnding | mov ecx eax ; ecx = starting point of the usermenu string
        mov edi D$esi+CfgData.pArrayMRUDis
        mov eax D@pCurEnding | sub eax esi | mov D$esi+CfgData.pArrayMRUDis eax
        mov edx D@pCurEnding ; start of our array pointer CfgData.ArrayMRU
        .Do
            .If D$edi <> 0
                C_call 'FastCRT.FormatStr' ecx, {'%s' 0}, D$edi
                mov D$edx+ArrayUserMenu.StringDis ecx
                add ecx eax | inc ecx | Align_on 4 ecx ; inc ecx to skip the null terminated byte
                If eax = 0
                    mov D$edx 0
                Else
                    mov eax D$edx | sub eax esi | mov D$edx eax ; update pointer to offset
                End_If
            .End_If
            add edx 4
            add edi 4
        .Loop_Until_Zero D@iCount
        inc ecx | Align_on 4 ecx | mov D@pCurEnding ecx
    ..Else
        mov D$esi+CfgData.MRUCntDis 0
    ..End_If



    mov ecx D@pCurEnding | sub ecx esi
    ;mov eax D@pConfigPath
    call 'FastCRT.FileCreate' D@pConfigPath, D@pCfgmem, ecx

    call 'RosMem.VMemFree' D@pCfgmem

EndP

;;
    This function reads the config data
        pConfigPath(in/out) - Path and filename of the config file, previously create with SetMainConfigFilePath
;;

[RegistryData2.SizeDis 0
 RegistryData2.Data 4]

[Size_of_RegistryData2 8]

[Sz_OldCfgNfo: B$ "You are using an outdated Config.bin file.  
RosAsm now uses a new format for better compatibility.  

You must update to the new format to ensure proper functionality.  

Choose:  
• [Yes] - Automatically update now (recommended)  
• [No] - Update manually later in Settings", 0]

[Sz_TitleConfigUpdate: B$ "Configuration Update Required", 0]

Proc ReadConfigFile:
    Arguments @pConfigPath
    Local @hCfgFile, @pCfgFileMem, @pFileSize
    Uses esi, ecx, edx

    lea eax D@pCfgFileMem
    lea esi D@pFileSize
    call 'FastCRT.ReadOpenedFile' &NULL, D@pConfigPath, eax, esi, 0

    mov esi D@pCfgFileMem
    .If D$esi = 'RCFG' ; new Config data file
        call LoadRosAsmConfig D@pCfgFileMem
    .Else
        call 'USER32.MessageBoxA' D$hwnd, Sz_OldCfgNfo, Sz_TitleConfigUpdate, &MB_ICONQUESTION+&MB_SYSTEMMODAL+&MB_YESNO
        If eax = &IDYES
            ; Load older config files
            call LoadOlderConfigFiles D@pCfgFileMem
            ; update the old verson to the new one. see RsrcWriteMasmStringScript
            call WriteConfigFile D@pConfigPath
        End_If
    .End_If
    call 'RosMem.VMemFree' D@pCfgFileMem

EndP

Proc LoadRosAsmConfig:
    Arguments @pInput
    Local @iCount
    Uses esi, edi

    mov esi D@pInput
    mov edi CfgData
    call 'RosMem.FastMemcpy' edi, esi, Size_Of_CfgData

    ; update all paths and start filling our CfgData structure pointers
    mov edx D@pInput
    xor eax eax
    If D$esi+CfgData.pNATION_LOGFONTDis <> 0
        add D$esi+CfgData.pNATION_LOGFONTDis edx
        call 'RosMem.FastMemcpy' CfgData.NATION_LOGFONT, D$esi+CfgData.pNATION_LOGFONTDis, Size_Of_LOGFONTA
        mov eax CfgData.NATION_LOGFONT
    End_If
    mov D$CfgData.pNATION_LOGFONT eax

    xor eax eax
    If D$esi+CfgData.pUNICODE_EDITION_LOGFONTDis <> 0
        add D$esi+CfgData.pUNICODE_EDITION_LOGFONTDis edx
        call 'RosMem.FastMemcpy' CfgData.UNICODE_EDITION_LOGFONT, D$esi+CfgData.pUNICODE_EDITION_LOGFONTDis, Size_Of_LOGFONTW
        mov eax CfgData.UNICODE_EDITION_LOGFONT
    End_If
    mov D$CfgData.pUNICODE_EDITION_LOGFONT eax

    xor eax eax
    If D$esi+CfgData.pcbbuffer_LOGFONTDis <> 0
        add D$esi+CfgData.pcbbuffer_LOGFONTDis edx
        call 'RosMem.FastMemcpy' CfgData.CbBuffer_LOGFONT, D$esi+CfgData.pcbbuffer_LOGFONTDis, Size_Of_LOGFONTA
        mov eax CfgData.CbBuffer_LOGFONT
    End_If
    mov D$CfgData.pcbbuffer_LOGFONT eax

    xor eax eax
    If D$esi+CfgData.pEditorLOGFONTDis <> 0
        add D$esi+CfgData.pEditorLOGFONTDis edx
        call 'RosMem.FastMemcpy' CfgData.EditorLOGFONT, D$esi+CfgData.pEditorLOGFONTDis, Size_Of_LOGFONTA
        mov eax CfgData.EditorLOGFONT
    End_If
    mov D$CfgData.pEditorLOGFONT eax

    ; CfgData.pCalcName
    xor eax eax
    .If D$esi+CfgData.pCalcNameDis <> 0
        add D$esi+CfgData.pCalcNameDis edx
        C_call 'FastCRT.FormatStr' CfgData.CalcName, {'%s' 0}, D$esi+CfgData.pCalcNameDis
        If eax <> 0
            mov eax CfgData.CalcName
        End_If
    .End_If
    mov D$CfgData.pCalcName eax

    ; CfgData.pEquatesName
    xor eax eax
    .If D$esi+CfgData.pEquatesNameDis <> 0
        add D$esi+CfgData.pEquatesNameDis edx
        C_call 'FastCRT.FormatStr' CfgData.EquatesName, {'%s' 0}, D$esi+CfgData.pEquatesNameDis
        If eax <> 0
            mov eax CfgData.EquatesName
        End_If
    .End_If
    mov D$CfgData.pEquatesName eax

    ; CfgData.pF2Name
    xor eax eax
    .If D$esi+CfgData.pF2NameDis <> 0
        add D$esi+CfgData.pF2NameDis edx
        C_call 'FastCRT.FormatStr' CfgData.F2Name, {'%s' 0}, D$esi+CfgData.pF2NameDis
        If eax <> 0
            mov eax CfgData.F2Name
        End_If
    .End_If
    mov D$CfgData.pF2Name eax

    ; CfgData.pB_U_AsmName
    xor eax eax
    .If D$esi+CfgData.pB_U_AsmNameDis <> 0
        add D$esi+CfgData.pB_U_AsmNameDis edx
        C_call 'FastCRT.FormatStr' CfgData.B_U_AsmName, {'%s' 0}, D$esi+CfgData.pB_U_AsmNameDis
        If eax <> 0
            mov eax CfgData.B_U_AsmName
        End_If
    .End_If
    mov D$CfgData.pB_U_AsmName eax

    ; CfgData.pWin32HlpName
    xor eax eax
    .If D$esi+CfgData.pWin32HlpNameDis <> 0
        add D$esi+CfgData.pWin32HlpNameDis edx
        C_call 'FastCRT.FormatStr' CfgData.Win32HlpName, {'%s' 0}, D$esi+CfgData.pWin32HlpNameDis
        If eax <> 0
            mov eax CfgData.Win32HlpName
        End_If
    .End_If
    mov D$CfgData.pWin32HlpName eax

    ; CfgData.pMmediaHlpName
    xor eax eax
    .If D$esi+CfgData.pMmediaHlpNameDis <> 0
        add D$esi+CfgData.pMmediaHlpNameDis edx
        C_call 'FastCRT.FormatStr' CfgData.MmediaHlpName, {'%s' 0}, D$esi+CfgData.pMmediaHlpNameDis
        If eax <> 0
            mov eax CfgData.MmediaHlpName
        End_If
    .End_If
    mov D$CfgData.pMmediaHlpName eax

    ; CfgData.pOpenGlHlpName
    xor eax eax
    .If D$esi+CfgData.pOpenGlHlpNameDis <> 0
        add D$esi+CfgData.pOpenGlHlpNameDis edx
        C_call 'FastCRT.FormatStr' CfgData.OpenGlHlpName, {'%s' 0}, D$esi+CfgData.pOpenGlHlpNameDis
        If eax <> 0
            mov eax CfgData.OpenGlHlpName
        End_If
    .End_If
    mov D$CfgData.pOpenGlHlpName eax

    ; CfgData.pDxHlpName
    xor eax eax
    .If D$esi+CfgData.pDxHlpNameDis <> 0
        add D$esi+CfgData.pDxHlpNameDis edx
        C_call 'FastCRT.FormatStr' CfgData.DxHlpName, {'%s' 0}, D$esi+CfgData.pDxHlpNameDis
        If eax <> 0
            mov eax CfgData.DxHlpName
        End_If
    .End_If
    mov D$CfgData.pDxHlpName eax

    ; CfgData.pWinsockHlpName
    xor eax eax
    .If D$esi+CfgData.pWinsockHlpNameDis <> 0
        add D$esi+CfgData.pWinsockHlpNameDis edx
        C_call 'FastCRT.FormatStr' CfgData.WinsockHlpName, {'%s' 0}, D$esi+CfgData.pWinsockHlpNameDis
        If eax <> 0
            mov eax CfgData.WinsockHlpName
        End_If
    .End_If
    mov D$CfgData.pWinsockHlpName eax

    ; CfgData.pSDLRefName
    xor eax eax
    .If D$esi+CfgData.pSDLRefNameDis <> 0
        add D$esi+CfgData.pSDLRefNameDis edx
        C_call 'FastCRT.FormatStr' CfgData.SDLRefName, {'%s' 0}, D$esi+CfgData.pSDLRefNameDis
        If eax <> 0
            mov eax CfgData.SDLRefName
        End_If
    .End_If
    mov D$CfgData.pSDLRefName eax

    ; CfgData.psqliteName
    xor eax eax
    .If D$esi+CfgData.psqliteNameDis <> 0
        add D$esi+CfgData.psqliteNameDis edx
        C_call 'FastCRT.FormatStr' CfgData.sqliteName, {'%s' 0}, D$esi+CfgData.psqliteNameDis
        If eax <> 0
            mov eax CfgData.sqliteName
        End_If
    .End_If
    mov D$CfgData.psqliteName eax

    ; CfgData.pDevILName
    xor eax eax
    .If D$esi+CfgData.pDevILNameDis <> 0
        add D$esi+CfgData.pDevILNameDis edx
        C_call 'FastCRT.FormatStr' CfgData.DevILName, {'%s' 0}, D$esi+CfgData.pDevILNameDis
        If eax <> 0
            mov eax CfgData.DevILName
        End_If
    .End_If
    mov D$CfgData.pDevILName eax

    ; CfgData.pClipName
    xor eax eax
    .If D$esi+CfgData.pClipNameDis <> 0
        add D$esi+CfgData.pClipNameDis edx
        C_call 'FastCRT.FormatStr' CfgData.ClipName, {'%s' 0}, D$esi+CfgData.pClipNameDis
        If eax <> 0
            mov eax CfgData.ClipName
        End_If
    .End_If
    mov D$CfgData.pClipName eax


    ; CfgData.pArrayUserMnuData
    xor eax eax
    .If D$esi+CfgData.pArrayUserMnuDataDis <> 0
        add D$esi+CfgData.pArrayUserMnuDataDis edx
        ;C_call 'FastCRT.FormatStr' CfgData.ArrayUserMnuData, {'%s' 0}, D$esi+CfgData.pArrayUserMnuDataDis
        ;If eax <> 0
            mov eax CfgData.ArrayUserMenu
        ;End_If
    .End_If
    mov D$CfgData.pArrayUserMnuData eax

    ; CfgData.pArrayMRU
    xor eax eax
    .If D$esi+CfgData.pArrayMRUDis <> 0
        add D$esi+CfgData.pArrayMRUDis edx
        ;C_call 'FastCRT.FormatStr' CfgData.ArrayMRU, {'%s' 0}, D$esi+CfgData.pArrayMRUDis
        ;If eax <> 0
            mov eax CfgData.ArrayMRU
        ;End_If
    .End_If
    mov D$CfgData.pArrayMRU eax

    mov D@iCount MAX_CFG_USER_MENUS
    mov edi D$esi+CfgData.pArrayUserMnuDataDis
    mov ebx CfgData.ArrayUserMenu
    .Do
        ..If D$edi+ArrayUserMenu.StringDis <> 0
            add D$edi+ArrayUserMenu.StringDis edx
            C_call 'FastCRT.FormatStr' ebx, {'%s' 0}, D$edi+ArrayUserMenu.StringDis
            add ebx &MAX_PATH
        ..End_If
        ..If D$edi+ArrayUserMenu.PathDis <> 0
            add D$edi+ArrayUserMenu.PathDis edx
            C_call 'FastCRT.FormatStr' ebx, {'%s' 0}, D$edi+ArrayUserMenu.PathDis
            add ebx &MAX_PATH
        ..End_If
        add edi Size_Of_ArrayUserMenu
    .Loop_Until_Zero D@iCount

    mov D@iCount MAX_CFG_MRU
    mov edi D$esi+CfgData.pArrayMRUDis
    mov ebx CfgData.MRU1
    .Do
        .If D$edi <> 0
            add D$edi edx
            C_call 'FastCRT.FormatStr' ebx, {'%s' 0}, D$edi
            add ebx &MAX_PATH
        .End_If
        add edi 4
    .Loop_Until_Zero D@iCount


    ; Now start filling our CfgData structure pointers
;    call 'KERNEL32.ExitProcess'  0

EndP

Proc LoadOlderConfigFiles:
    Arguments @pInput
    Local @iCounter
    Structure @TmpString 64, @pStringStartDis 0
    Uses esi

    call 'RosMem.ZeroMemory' D@TmpString, 64 ; not exactly needed, just in case some weird thing happened at CfgData.MaxBackUp

    mov esi D@pInput
    call GetOlderRegistryData esi, CfgData.NormalBackColor, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.StatementColor, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.CommentColor, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.TextColor, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.BracketColor, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.DialogsBackColor, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.WantSizeMarkerColor, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.StringsLanguage, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.NATION_LOGFONT, Size_Of_LOGFONTA | mov esi eax
    call GetOlderRegistryData esi, CfgData.UNICODE_EDITION_LOGFONT, Size_Of_LOGFONTW | mov esi eax
    call GetOlderRegistryData esi, CfgData.BlinkingCaretWanted, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.CaretTime, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.CompletionWanted, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.CbBuffer_LOGFONT, Size_Of_LOGFONTA | mov esi eax
    call GetOlderRegistryData esi, CfgData.ScrollBarWanted, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.ToolBarWanted, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.EditorLOGFONT, Size_Of_LOGFONTA

    mov eax D$esi | add esi eax | add esi 4 ; in cases where i made a mistake in the pEditorLOGFONT size
    lea eax D@pStringStartDis
    call GetOlderRegistryData esi, eax, D$esi+RegistryData2.SizeDis
    lea eax D@pStringStartDis
    call 'FastCRT.atodw' eax | mov D$CfgData.pMaxBackUp eax
    mov eax D$esi | add esi eax | add esi 4 ; in cases where i made a mistake in the pEditorLOGFONT size

    call GetOlderRegistryData esi, CfgData.WindowX, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.WindowY, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.WindowW, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.WindowH, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.SaveMainPosFlag, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.IsMaximizedFlag, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.ShowOrphan, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.ShowLabelsOnce, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.AutoHideTreeView, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.AutoRebuildTreeView, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.TreeWidth, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.AutoIndentFlag, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.TabSpacesSize, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.CtrlYflag, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.LoadMRU, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.BlockAutoDelete, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.NoVirtualLimit, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.WithControlA, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.SecurityWanted, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.SoundsWanted, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.UseGlobalSym_Dollar, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.WriteCheckerWanted, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.GlobalSymbolPrefix, D$esi+RegistryData2.SizeDis | mov esi eax

    call GetOlderRegistryData esi, CfgData.CalcName, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.EquatesName, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.F2Name, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.B_U_AsmName, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.Win32HlpName, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.MmediaHlpName, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.OpenGlHlpName, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.DxHlpName, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.WinsockHlpName, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.SDLRefName, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.sqliteName, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.DevILName, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.ClipName, D$esi+RegistryData2.SizeDis | mov esi eax

    call GetOlderRegistryData esi, CfgData.UserMenu0String, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.UserMenu1String, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.UserMenu2String, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.UserMenu3String, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.UserMenu4String, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.UserMenu5String, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.UserMenu6String, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.UserMenu7String, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.UserMenu8String, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.UserMenu9String, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.UserMenu0Path, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.UserMenu1Path, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.UserMenu2Path, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.UserMenu3Path, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.UserMenu4Path, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.UserMenu5Path, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.UserMenu6Path, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.UserMenu7Path, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.UserMenu8Path, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.UserMenu9Path, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.MRU1, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.MRU2, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.MRU3, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.MRU4, D$esi+RegistryData2.SizeDis | mov esi eax

    call GetOlderRegistryData esi, CfgData.DBPMenuOn, D$esi+RegistryData2.SizeDis | mov esi eax
    call GetOlderRegistryData esi, CfgData.ApiCheckFlag, D$esi+RegistryData2.SizeDis | mov esi eax
;;
    ; start filling the main pointers
    mov D@iCounter 10
    If D$CfgData.pArrayUserMnuData = 0
        mov eax CfgData.ArrayUserMenu
        mov D$CfgData.pArrayUserMnuData eax
    End_If
    mov esi CfgData.UserMenu0String
    mov ebx CfgData.UserMenu0Path
    mov edi CfgData.ArrayUserMenu
    xor eax eax
    Do
        If B$esi <> 0
            mov D$edi+ArrayUserMenu.StringDis esi
            inc eax
        Else
            mov D$edi+ArrayUserMenu.StringDis 0
        End_If
        If B$ebx <> 0
            mov D$edi+ArrayUserMenu.PathDis ebx
            inc eax
        Else
            mov D$edi+ArrayUserMenu.PathDis 0
        End_If
        add esi &MAX_PATH
        add ebx &MAX_PATH
        add edi 4
        dec D@iCounter
    Loop_Until D@iCounter = 0
;;
    ; start filling the main pointers
    mov D@iCounter 4
    mov esi CfgData.MRU1
    mov edi CfgData.pMRU1
    xor eax eax
    Do
        If B$esi <> 0
            mov D$edi esi
            inc eax
        Else
            mov D$edi 0
        End_If
        add esi &MAX_PATH
        add edi 4
        dec D@iCounter
    Loop_Until D@iCounter = 0
    mov esi CfgData.pArrayMRU
    mov D$esi CfgData.ArrayMRU

    ; start organizing MRU
    call OrganizePointerArray CfgData.ArrayMRU, 20

;call 'KERNEL32.ExitProcess'  0
EndP



Proc OrganizePointerArray:
    Arguments @pArray, @TotalElements
    Local @DestIndex, @SrcIndex
    Uses esi, edi, ecx, ebx

    mov esi D@pArray       ; Source pointer (current array)
    mov edi esi            ; Destination pointer (same array, in-place compaction)
    xor ecx ecx            ; Counter for non-zero entries

    ; --- First pass: Compact non-zero entries ---
    xor eax eax ; SrcIndex
    xor ebx ebx ; DestIndex
    .Do
        mov ecx D$esi+eax*4  ; Load current pointer
        If ecx <> 0 ; Is it zero?. Is not zero, do next line, else, skip
            ; If non-zero, copy to current compact position
            mov D$edi+ebx*4 ecx
            inc ebx
        End_If
        inc eax
    .Loop_Until eax >= D@TotalElements; Total entries (adjust if needed)

    ; --- Second pass: Zero out remaining slots ---
    If ebx < D@TotalElements
        lea esi D$edi+ebx*4
        mov eax D@TotalElements | sub eax ebx | shl eax 2
        call 'RosMem.FastZeroMem' esi, eax
    End_If

EndP

Proc GetConfigFileSize:
    Arguments @pConfigStruct
    Local @MaxSize, @iCount
    Uses ecx, esi

    mov D@MaxSize Size_Of_CfgData
    mov ecx Size_Of_CfgData
    Align_on 4 ecx

    mov esi D@pConfigStruct
    If D$esi+CfgData.pNATION_LOGFONTDis <> 0
        add ecx Size_Of_LOGFONTA | Align_on 4 ecx
    End_If

    If D$esi+CfgData.pUNICODE_EDITION_LOGFONTDis <> 0
        add ecx Size_Of_LOGFONTW | Align_on 4 ecx
    End_If

    If D$esi+CfgData.pcbbuffer_LOGFONTDis <> 0
        add ecx Size_Of_LOGFONTA | Align_on 4 ecx
    End_If

    If D$esi+CfgData.pEditorLOGFONTDis <> 0
        add ecx Size_Of_LOGFONTA | Align_on 4 ecx
    End_If

    .If D$esi+CfgData.pCalcNameDis <> 0
        mov eax D$esi+CfgData.pCalcNameDis
        If B$eax <> 0
            call 'FastCRT.StrLen' D$esi+CfgData.pCalcNameDis
            inc eax | add ecx eax | Align_on 4 ecx ; inc eax to skip the null terminated byte
        Else
            mov D$esi+CfgData.pCalcNameDis 0
        End_If
    .End_If

    .If D$esi+CfgData.pEquatesNameDis <> 0
        mov eax D$esi+CfgData.pEquatesNameDis
        If B$eax <> 0
            call 'FastCRT.StrLen' D$esi+CfgData.pEquatesNameDis
            inc eax | add ecx eax | Align_on 4 ecx ; inc eax to skip the null terminated byte
        Else
            mov D$esi+CfgData.pEquatesNameDis 0
        End_If
    .End_If

    .If D$esi+CfgData.pF2NameDis <> 0
        mov eax D$esi+CfgData.pF2NameDis
        If B$eax <> 0
            call 'FastCRT.StrLen' D$esi+CfgData.pF2NameDis
            inc eax | add ecx eax | Align_on 4 ecx ; inc eax to skip the null terminated byte
        Else
            mov D$esi+CfgData.pF2NameDis 0
        End_If
    .End_If

    .If D$esi+CfgData.pB_U_AsmNameDis <> 0
        mov eax D$esi+CfgData.pB_U_AsmNameDis
        If B$eax <> 0
            call 'FastCRT.StrLen' D$esi+CfgData.pB_U_AsmNameDis
            inc eax | add ecx eax | Align_on 4 ecx ; inc eax to skip the null terminated byte
        Else
            mov D$esi+CfgData.pB_U_AsmNameDis 0
        End_If
    .End_If

    .If D$esi+CfgData.pWin32HlpNameDis <> 0
        mov eax D$esi+CfgData.pWin32HlpNameDis
        If B$eax <> 0
            call 'FastCRT.StrLen' D$esi+CfgData.pWin32HlpNameDis
            inc eax | add ecx eax | Align_on 4 ecx ; inc eax to skip the null terminated byte
        Else
            mov D$esi+CfgData.pWin32HlpNameDis 0
        End_If
    .End_If

    .If D$esi+CfgData.pMmediaHlpNameDis <> 0
        mov eax D$esi+CfgData.pMmediaHlpNameDis
        If B$eax <> 0
            call 'FastCRT.StrLen' D$esi+CfgData.pMmediaHlpNameDis
            inc eax | add ecx eax | Align_on 4 ecx ; inc eax to skip the null terminated byte
        Else
            mov D$esi+CfgData.pMmediaHlpNameDis 0
        End_If
    .End_If

    .If D$esi+CfgData.pOpenGlHlpNameDis <> 0
        mov eax D$esi+CfgData.pOpenGlHlpNameDis
        If B$eax <> 0
            call 'FastCRT.StrLen' D$esi+CfgData.pOpenGlHlpNameDis
            inc eax | add ecx eax | Align_on 4 ecx ; inc eax to skip the null terminated byte
        Else
            mov D$esi+CfgData.pOpenGlHlpNameDis 0
        End_If
    .End_If

    .If D$esi+CfgData.pDxHlpNameDis <> 0
        mov eax D$esi+CfgData.pDxHlpNameDis
        If B$eax <> 0
            call 'FastCRT.StrLen' D$esi+CfgData.pDxHlpNameDis
            inc eax | add ecx eax | Align_on 4 ecx
        Else
            mov D$esi+CfgData.pDxHlpNameDis 0
        End_If
    .End_If

    .If D$esi+CfgData.pWinsockHlpNameDis <> 0
        mov eax D$esi+CfgData.pWinsockHlpNameDis
        If B$eax <> 0
            call 'FastCRT.StrLen' D$esi+CfgData.pWinsockHlpNameDis
            inc eax | add ecx eax | Align_on 4 ecx ; inc eax to skip the null terminated byte
        Else
            mov D$esi+CfgData.pWinsockHlpNameDis 0
        End_If
    .End_If

    .If D$esi+CfgData.pSDLRefNameDis <> 0
        mov eax D$esi+CfgData.pSDLRefNameDis
        If B$eax <> 0
            call 'FastCRT.StrLen' D$esi+CfgData.pSDLRefNameDis
            inc eax | add ecx eax | Align_on 4 ecx ; inc eax to skip the null terminated byte
        Else
            mov D$esi+CfgData.pSDLRefNameDis 0
        End_If
    .End_If

    .If D$esi+CfgData.psqliteNameDis <> 0
        mov eax D$esi+CfgData.psqliteNameDis
        If B$eax <> 0
            call 'FastCRT.StrLen' D$esi+CfgData.psqliteNameDis
            inc eax | add ecx eax | Align_on 4 ecx ; inc eax to skip the null terminated byte
        Else
            mov D$esi+CfgData.psqliteNameDis 0
        End_If
    .End_If

    .If D$esi+CfgData.pDevILNameDis <> 0
        mov eax D$esi+CfgData.pDevILNameDis
        If B$eax <> 0
            call 'FastCRT.StrLen' D$esi+CfgData.pDevILNameDis
            inc eax | add ecx eax | Align_on 4 ecx ; inc eax to skip the null terminated byte
        Else
            mov D$esi+CfgData.pDevILNameDis 0
        End_If
    .End_If

    .If D$esi+CfgData.pClipNameDis <> 0
        mov eax D$esi+CfgData.pClipNameDis
        If B$eax <> 0
            call 'FastCRT.StrLen' D$esi+CfgData.pClipNameDis
            inc eax | add ecx eax | Align_on 4 ecx ; inc eax to skip the null terminated byte
        Else
            mov D$esi+CfgData.pClipNameDis 0
        End_If
    .End_If

    mov D$esi+CfgData.UserMnuDataCntDis MAX_CFG_USER_MENUS ; This value is fixed.
    ..If D$esi+CfgData.pArrayUserMnuDataDis <> 0
        mov D@iCount MAX_CFG_USER_MENUS
        mov edi D$esi+CfgData.pArrayUserMnuDataDis
        .Do
            .If D$edi+ArrayUserMenu.StringDis <> 0
                call 'FastCRT.StrLen' D$edi+ArrayUserMenu.StringDis
                add ecx eax | inc ecx | Align_on 4 ecx ; inc ecx to skip the null terminated byte
                ;If eax = 0
                 ;   mov D$edi+ArrayUserMenu.StringDis 0
                ;End_If
            .End_If
            .If D$edi+ArrayUserMenu.PathDis <> 0
                call 'FastCRT.StrLen' D$edi+ArrayUserMenu.PathDis
                add ecx eax | inc ecx | Align_on 4 ecx ; inc ecx to skip the null terminated byte
                ;If eax = 0
                 ;   mov D$edi+ArrayUserMenu.PathDis 0
                ;End_If
            .End_If
            add ecx Size_Of_ArrayUserMenu
            add edi Size_Of_ArrayUserMenu
        .Loop_Until_Zero D@iCount
        Align_on 4 ecx
    ..Else
        mov D$esi+CfgData.UserMnuDataCntDis 0
    ..End_If

    mov D$esi+CfgData.MRUCntDis MAX_CFG_MRU ; This value is fixed.
    ..If D$esi+CfgData.pArrayMRUDis <> 0
        mov D@iCount MAX_CFG_MRU
        mov edi D$esi+CfgData.pArrayMRUDis
        .Do
            .If D$edi <> 0
                call 'FastCRT.StrLen' D$edi
                add ecx eax | inc ecx | Align_on 4 ecx ; inc ecx to skip the null terminated byte
                If eax = 0
                    mov D$edi 0
                End_If
            .End_If
            add ecx 4 ; Only array of dwords, so, here the update is only 4 bytes
            add edi 4
        .Loop_Until_Zero D@iCount
        Align_on 4 ecx
    ..Else
        mov D$esi+CfgData.UserMnuDataCntDis 0
    ..End_If

    mov eax ecx
    ; Add some extra bytes just for safety
    add eax Size_Of_CfgData
    Align_on 4 eax

EndP


____________________________________________________________________________________________

Proc GetOlderRegistryData:
    Arguments @Input, @Output, @Size

    mov eax D@Input | add eax RegistryData2.Data  ; skip size and got to the actual data
    If D@Size <> 0
        call 'RosMem.FastMemcpy' D@Output, eax, D@Size
    End_If
    add eax D@Size

EndP
____________________________________________________________________________________________

;;
  When the Config.bin file is being used on an USB Memory Stick, if the user moves from
  Computer to computer, the Drive may be different, and force to re-initialize if the
  Drive Char is different.
  
  To avoid this problem, we give a try to substitute, with the actual one.
  
  'RegistryData'
;;

Proc CheckPaths:
    Arguments @pCfgPath
    Uses ebx

    mov eax D@pCfgPath
    movzx eax B$eax
    mov bl B$CfgData.EquatesName

    .If al <> bl
        If D$CfgData.EquatesName <> 'Equa'
            mov B$CfgData.EquatesName al
        End_If
        If D$CfgData.B_U_AsmName <> 'B_U_'
            mov B$CfgData.B_U_AsmName al
        End_If

    .End_If

EndP
____________________________________________________________________________________________

; see CheckMRUFile

Proc LoadConfigFile:  ; 'Main'
    Arguments @pSzConfigPath, @pConfigFileName

    call SetMainConfigFilePath D@pSzConfigPath, D@pConfigFileName

    call IsFileFound D@pSzConfigPath
    If eax = &TRUE
        call ReadConfigFile D@pSzConfigPath
        call CheckPaths D@pSzConfigPath
    Else
        call AutoInit
        call WriteConfigFile D@pSzConfigPath
    End_If

EndP

____________________________________________________________________________________________

[Sz_Config_Bin_Nfo: B$ "Do you want to create a 'config.bin' file in the current
Directory?

When a 'config.bin' is found aside RosAsm, this file is
used, instead of the Registry.

If you mean, later to recover the Registry functionalities,    
you will just have to delete this file", 0]


Proc Create_Config_bin:

    call 'USER32.MessageBoxA' 0, Sz_Config_Bin_Nfo, {B$ 'Configuration File', 0}, &MB_YESNO
    If eax = &IDYES
        call SetMainConfigFilePath ConfigFilePath, ConfigBinaryName
        call WriteConfigFile ConfigFilePath
    End_If

EndP
____________________________________________________________________________________________


































































