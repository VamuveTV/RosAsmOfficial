TITLE RichEditFunctions


_____________________________________________________________________________________________

;;
    SetupStringsRichEdit
        This function is used to configure how the text and colors of a richedit control on a diaglogbox are to be displayed
        
    Adressee(in) - Handle of the Dialog where the RichEdit Controle belongs to
    ctrlID(in) - Id of the richEdit Control
    phOut(out) - Pointer to a Buffer where the handle of the Richedit control will be saved

    Return Values: This function does not return any value, except the handle of the Richdit Control saved on the phOut buffer
;;

Proc SetupStringsRichEdit:
    Arguments  @Adressee, @ctrlID, @phOut
    Local @hRTF
    Structure @RTF_SETUP 64, @RTF_SETUP.FontColorDis 0, @RTF_SETUP.ControlBackColorDis 4, @RTF_SETUP.nHeightDis 8,
                             @RTF_SETUP.nWidthDis 12, @RTF_SETUP.nEscapementDis 16, @RTF_SETUP.nOrientationDis 20,
                             @RTF_SETUP.fnWeightDis 24, @RTF_SETUP.fdwItalicDis 28, @RTF_SETUP.fdwUnderlineDis 32,
                             @RTF_SETUP.fdwStrikeOutDis 36, @RTF_SETUP.fdwCharSetDis 40, @RTF_SETUP.fdwOutputPrecisionDis 44,
                             @RTF_SETUP.fdwClipPrecisionDis 48, @RTF_SETUP.fdwQualityDis 52, @RTF_SETUP.fdwPitchAndFamilyDis 56,
                             @RTF_SETUP.lpszFaceDis 60
    Uses edi, ecx, edx

    mov edi D@phOut
    call 'user32.GetDlgItem' D@Adressee, D@ctrlID | mov D$edi eax
    call 'USER32.SendMessageA' D$edi, &EM_SETLIMITTEXT, 0, 0 ; extends the text limit ot the edit control to 0-1

    call 'RosMem.ZeroMemory' D@RTF_SETUP, Size_Of_RTF_SETUP
    mov D@RTF_SETUP.FontColorDis (160 or (22 shl 8) or (24 shl 16))
    mov eax D$CfgData.DialogsBackColor | mov D@RTF_SETUP.ControlBackColorDis eax;(224 or (221 shl 8) or (198 shl 16))
    mov D@RTF_SETUP.nHeightDis 16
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
    call SetRTFFont D$edi, D@RTF_SETUP
    call ChangeEdit D$edi, &PFA_FULL_INTERWORD, &PFM_ALIGNMENT, 0, 0

EndP
_____________________________________________________________________________________________

; http://www.functionx.com/visualc/controls/richedit.htm

[RTF_SETUP:
 RTF_SETUP.FontColor: D$ (160 or (22 shl 8) or (24 shl 16))
 RTF_SETUP.ControlBackColor: D$ (224 or (221 shl 8) or (198 shl 16))
 RTF_SETUP.nHeight: D$ 16
 RTF_SETUP.nWidth: D$ 0
 RTF_SETUP.nEscapement: D$ 0
 RTF_SETUP.nOrientation: D$ 0
 RTF_SETUP.fnWeight: D$ &FW_DONTCARE
 RTF_SETUP.fdwItalic: D$ &FALSE
 RTF_SETUP.fdwUnderline: D$ &FALSE
 RTF_SETUP.fdwStrikeOut: D$ &FALSE
 RTF_SETUP.fdwCharSet: D$ &DEFAULT_CHARSET
 RTF_SETUP.fdwOutputPrecision: D$ &OUT_DEFAULT_PRECIS
 RTF_SETUP.fdwClipPrecision: D$ &CLIP_DEFAULT_PRECIS
 RTF_SETUP.fdwQuality: D$ &DEFAULT_QUALITY
 RTF_SETUP.fdwPitchAndFamily: D$ &DEFAULT_PITCH
 RTF_SETUP.lpszFace: D$ Sz_RTFFontName]

[Sz_RTFFontName: B$ "MS Sans Serif", 0]

[RTF_SETUP.FontColorDis 0
 RTF_SETUP.ControlBackColorDis 4
 RTF_SETUP.nHeightDis 8
 RTF_SETUP.nWidthDis 12
 RTF_SETUP.nEscapementDis 16
 RTF_SETUP.nOrientationDis 20
 RTF_SETUP.fnWeightDis 24
 RTF_SETUP.fdwItalicDis 28
 RTF_SETUP.fdwUnderlineDis 32
 RTF_SETUP.fdwStrikeOutDis 36
 RTF_SETUP.fdwCharSetDis 40
 RTF_SETUP.fdwOutputPrecisionDis 44
 RTF_SETUP.fdwClipPrecisionDis 48
 RTF_SETUP.fdwQualityDis 52
 RTF_SETUP.fdwPitchAndFamilyDis 56
 RTF_SETUP.lpszFaceDis 60]

[Size_Of_RTF_SETUP 64]

Proc SetRTFFont:
    Arguments @hRTF, @RTF_Struct
    Local @hFont
    Structure @ChrFmt 84, @ChrFmt_cbSizeDis 0, @ChrFmt_dwMaskDis 4, @ChrFmt_dwEffectsDis 8, @ChrFmt_yHeightDis 12, @ChrFmt_yOffsetDis 16, @ChrFmt_crTextColorDis 20,
                          @ChrFmt_bCharSetDis 24, @ChrFmt_bPitchAndFamilyDis 25, @ChrFmt_szFaceNameDis 26, @ChrFmt__wPad2Dis 58, @ChrFmt_wWeightDis 60,
                          @ChrFmt_sSpacingDis 62, @ChrFmt_crBackColorDis 64, @ChrFmt_lcidDis 68, @ChrFmt_dwReservedDis 72, @ChrFmt_sStyleDis 76,
                          @ChrFmt_wKerningDis 78, @ChrFmt_bUnderlineTypeDis 80, @ChrFmt_bAnimationDis 81, @ChrFmt_bRevAuthorDis 82, @ChrFmt_bReserved1Dis 83

    Uses esi, edi, ebx, ecx, eax, edx

    mov esi D@RTF_Struct
    call 'GDI32.GetStockObject' &DEFAULT_GUI_FONT
    call 'USER32.SendMessageA' D@hRTF &WM_SETFONT, eax, &FALSE
    call 'GDI32.CreateFontA' D$esi+RTF_SETUP.nHeightDis, D$esi+RTF_SETUP.nWidthDis, D$esi+RTF_SETUP.nEscapementDis, D$esi+RTF_SETUP.nOrientationDis, D$esi+RTF_SETUP.fnWeightDis,
                             D$esi+RTF_SETUP.fdwItalicDis, D$esi+RTF_SETUP.fdwUnderlineDis, D$esi+RTF_SETUP.fdwStrikeOutDis, D$esi+RTF_SETUP.fdwCharSetDis,
                             D$esi+RTF_SETUP.fdwOutputPrecisionDis, D$esi+RTF_SETUP.fdwClipPrecisionDis, D$esi+RTF_SETUP.fdwQualityDis, D$esi+RTF_SETUP.fdwPitchAndFamilyDis,
                             D$esi+RTF_SETUP.lpszFaceDis

    mov D@hFont eax ; our font handle
    call 'USER32.SendMessageA' D@hRTF, &WM_SETFONT, eax, &TRUE
    call 'RosMem.FastZeroMem' D@ChrFmt, 84
    mov D@ChrFmt_cbSizeDis 84
    mov D@ChrFmt_dwMaskDis &CFM_COLOR
    move D@ChrFmt_crTextColorDis D$esi+RTF_SETUP.FontColorDis
    call 'USER32.SendMessageA' D@hRTF, &EM_SETCHARFORMAT, &SCF_ALL, D@ChrFmt

    ;call 'USER32.SendMessageA' D@hRTF, &EM_GETEDITSTYLE, 0, 0
    ;call 'USER32.SendMessageA' D@hRTF, &EM_SETEDITSTYLE, &SES_EXTENDBACKCOLOR, &SES_EXTENDBACKCOLOR ; &EM_SCROLLCARET
    ; SES_EXTENDBACKCOLOR

    call 'RosMem.FastZeroMem' D@ChrFmt, 84
    mov D@ChrFmt_cbSizeDis 84
    mov D@ChrFmt_dwMaskDis &CFM_BACKCOLOR
    move D@ChrFmt_crBackColorDis D$esi+RTF_SETUP.ControlBackColorDis
    call 'USER32.SendMessageA' D@hRTF, &EM_SETCHARFORMAT, &SCF_ALL, D@ChrFmt

    call 'USER32.SendMessageA' D@hRTF, &EM_SETBKGNDCOLOR, 0, D$esi+RTF_SETUP.ControlBackColorDis

    ; delete our new font.
    call 'gdi32.DeleteObject' D@hFont

EndP

____________________________________________________________________________________

[PARAFORMAT2.cbSizeDis 0
 PARAFORMAT2.dwMaskDis 4
 PARAFORMAT2.wNumberingDis 8
 PARAFORMAT2.wEffectsDis 10
 PARAFORMAT2.dxStartIndentDis 12
 PARAFORMAT2.dxRightIndentDis 16
 PARAFORMAT2.dxOffsetDis 20
 PARAFORMAT2.wAlignmentDis 24
 PARAFORMAT2.cTabCountDis 26
 PARAFORMAT2.rgxTabsDis 28
 PARAFORMAT2.dySpaceBeforeDis 156
 PARAFORMAT2.dySpaceAfterDis 160
 PARAFORMAT2.dyLineSpacingDis 164
 PARAFORMAT2.sStyleDis 168
 PARAFORMAT2.bLineSpacingRuleDis 170
 PARAFORMAT2.bOutlineLevelDis 171
 PARAFORMAT2.wShadingWeightDis 172
 PARAFORMAT2.wShadingStyleDis 174
 PARAFORMAT2.wNumberingStartDis 176
 PARAFORMAT2.wNumberingStyleDis 178
 PARAFORMAT2.wNumberingTabDis 180
 PARAFORMAT2.wBorderSpaceDis 182
 PARAFORMAT2.wBorderWidthDis 184
 PARAFORMAT2.wBordersDis 186]

[Size_Of_PARAFORMAT2 188]

[TWIPS_PER_INCH 1440]

;;
#define TWIPS_PER_INCH 1440
#define PIXELS_PER_H_INCH 75
#define PIXELS_PER_V_INCH 75

;;

Proc ChangeEdit:
    Arguments @hedit, @Alignment, @Mask, @Numbering, @dxOffset
    Structure @PARAFORMAT2 188, @PARAFORMAT2_cbSizeDis 0, @PARAFORMAT2_dwMaskDis 4, @PARAFORMAT2_wNumberingDis 8,
                                @PARAFORMAT2_wEffectsDis 10, @PARAFORMAT2_dxStartIndentDis 12, @PARAFORMAT2_dxRightIndentDis 16,
                                @PARAFORMAT2_dxOffsetDis 20, @PARAFORMAT2_wAlignmentDis 24, @PARAFORMAT2_cTabCountDis 26,
                                @PARAFORMAT2_rgxTabsDis 28, @PARAFORMAT2_dySpaceBeforeDis 156, @PARAFORMAT2_dySpaceAfterDis 160,
                                @PARAFORMAT2_dyLineSpacingDis 164, @PARAFORMAT2_sStyleDis 168, @PARAFORMAT2_bLineSpacingRuleDis 170,
                                @PARAFORMAT2_bOutlineLevelDis 171, @PARAFORMAT2_wShadingWeightDis 172, @PARAFORMAT2_wShadingStyleDis 174,
                                @PARAFORMAT2_wNumberingStartDis 176, @PARAFORMAT2_wNumberingStyleDis 178, @PARAFORMAT2_wNumberingTabDis 180,
                                @PARAFORMAT2_wBorderSpaceDis 182, @PARAFORMAT2_wBorderWidthDis 184, @PARAFORMAT2_wBordersDis 186
    Uses esi, edi, ebx, ecx, edx

    call 'USER32.SendMessageA' D@hedit, &EM_GETPARAFORMAT, 0, D@PARAFORMAT2

    call 'RosMem.FastZeroMem' D@PARAFORMAT2, Size_Of_PARAFORMAT2
    mov D@PARAFORMAT2_cbSizeDis Size_Of_PARAFORMAT2
    mov D@PARAFORMAT2_rgxTabsDis &MAX_TAB_STOPS

    mov eax D@Alignment
    mov W@PARAFORMAT2_wAlignmentDis ax
    move D@PARAFORMAT2_dwMaskDis D@Mask
    ;If ax = &PFM_NUMBERING__&PFM_OFFSET
     ;   mov D$RtfFmt.dxOffset (TWIPS_PER_INCH / 8)
    ;Else
     ;   mov D$RtfFmt.dxOffset (TWIPS_PER_INCH / 8)
    ;End_If


    move D@PARAFORMAT2_dxOffsetDis D@dxOffset
    mov eax D@Numbering
    mov W@PARAFORMAT2_wNumberingDis ax


    call 'riched20.RichEdit10ANSIWndProc' D@hedit, &EM_SETPARAFORMAT, 0, D@PARAFORMAT2

    call 'USER32.SetFocus' D@hedit

EndP

____________________________________________________________________________________

























