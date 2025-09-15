TITLE FontFuctions


;;
    All font related functions must stay in here for better development

    CreateFontForDialogEdition
    LoadFontFromConfig
;;

; general usage variables:

; For DIALOG EDITOR (Resource Editor) DialogFont
[DialogFont:
 DialogFont.hFont: D$ 0    ; Font for dialog controls (Arial 10pt)
 DialogFont.hDC: D$ 0      ; Measurement DC for dialogs
 DialogFont.Height: D$ 0   ; Font height
 DialogFont.Width: D$ 0    ; Font width
]



___________________________________________________________________________________________________________

;;

    ------------- For dialogs ---------------

;;
___________________________________________________________________________________________________________

[StaticClassName: B$ 'STATIC', 0
 ButtonClassName: B$ 'BUTTON' 0]

[DialogMenuTrueID: ?]
[Sz_TypeFace: B$ 'Arial', 0]
[Sz_Helv: B$ 'Helv', 0]

; Called only once at Main

Proc CreateFontForDialogEdition:
    Arguments @pSzFontName
    Uses ecx, edx


    ; Delete old font if exists
    If D$DialogFont.hFont <> 0
        call 'GDI32.DeleteObject' D$DialogFont.hFont
    End_If

    ; Create new font (same parameters as before)
    call 'GDI32.CreateFontA' 10, 5, 0, 0, &FW_REGULAR,
                             &FALSE, &FALSE, &FALSE,
                             &DEFAULT_CHARSET, &OUT_DEFAULT_PRECIS, &CLIP_DEFAULT_PRECIS,
                             &DEFAULT_QUALITY, &DEFAULT_PITCH, D@pSzFontName
    mov D$DialogFont.hFont eax  ; Store separately from editor font

EndP

___________________________________________________________________________________________________________

;;

    ------------- From the config.bin ---------------

;;
___________________________________________________________________________________________________________

; called in: Main  ChooseFontHook   SelectEditorFont

[TEXTMETRICA.tmHeightDis 0
 TEXTMETRICA.tmAscentDis 4
 TEXTMETRICA.tmDescentDis 8
 TEXTMETRICA.tmInternalLeadingDis 12
 TEXTMETRICA.tmExternalLeadingDis 16
 TEXTMETRICA.tmAveCharWidthDis 20
 TEXTMETRICA.tmMaxCharWidthDis 24
 TEXTMETRICA.tmWeightDis 28
 TEXTMETRICA.tmOverhangDis 32
 TEXTMETRICA.tmDigitizedAspectXDis 36
 TEXTMETRICA.tmDigitizedAspectYDis 40
 TEXTMETRICA.tmFirstCharDis 44
 TEXTMETRICA.tmLastCharDis 45
 TEXTMETRICA.tmDefaultCharDis 46
 TEXTMETRICA.tmBreakCharDis 47
 TEXTMETRICA.tmItalicDis 48
 TEXTMETRICA.tmUnderlinedDis 49
 TEXTMETRICA.tmStruckOutDis 50
 TEXTMETRICA.tmPitchAndFamilyDis 51
 TEXTMETRICA.tmCharSetDis 52]

[Size_of_TEXTMETRICA 56]

___________________________________________________________________________________________________________

Proc LoadFontFromConfig:
    Arguments @hMainWnd
    Structure @TxtMetric 56, @TxtMetric.tmHeightDis 0, @TxtMetric.tmAscentDis 4, @TxtMetric.tmDescentDis 8, @TxtMetric.tmInternalLeadingDis 12, @TxtMetric.tmExternalLeadingDis 16,
                             @TxtMetric.tmAveCharWidthDis 20, @TxtMetric.tmMaxCharWidthDis 24, @TxtMetric.tmWeightDis 28, @TxtMetric.tmOverhangDis 32,
                             @TxtMetric.tmDigitizedAspectXDis 36, @TxtMetric.tmDigitizedAspectYDis 40, @TxtMetric.tmFirstCharDis 44,
                             @TxtMetric.tmLastCharDis 45, @TxtMetric.tmDefaultCharDis 46, @TxtMetric.tmBreakCharDis 47, @TxtMetric.tmItalicDis 48,
                             @TxtMetric.tmUnderlinedDis 49, @TxtMetric.tmStruckOutDis 50, @TxtMetric.tmPitchAndFamilyDis 51, @TxtMetric.tmCharSetDis 52
    Uses ecx, edx

    call 'RosMem.FastZeroMem' D@TxtMetric, Size_of_TEXTMETRICA

    ; Cleanup old font if exists
    If D$SrcEditor.hFont <> 0
        call 'GDI32.DeleteObject' D$SrcEditor.hFont
        mov D$SrcEditor.hFont 0
    End_If

;    call AdjustFontDpi CfgData.EditorLOGFONT@lfHeight

    ; Create Font from config.bin
    call 'GDI32.CreateFontIndirectA' CfgData.EditorLOGFONT
    mov D$SrcEditor.hFont eax
    If eax = 0
        ; Fallback to system font if creation fails
        call 'GDI32.GetStockObject' &ANSI_FIXED_FONT
        mov D$SrcEditor.hFont eax
    End_If

    ; Initialize DC if needed
    If D$SrcEditor.hDC = 0
        call 'USER32.GetDC' D$SrcEditor.EditWindowHandle
        mov D$SrcEditor.hDC eax
    End_If

    ; Configure DC
    call 'GDI32.SetMapMode' D$SrcEditor.hDC, &MM_TEXT
    call 'GDI32.SelectObject' D$SrcEditor.hDC, D$SrcEditor.hFont

;    call AdjustTransparentDC D$SrcEditor.hDC

    ; Get metrics
    call 'GDI32.GetTextMetricsA' D$SrcEditor.hDC, D@TxtMetric

    ; Store critical values
    mov eax D@TxtMetric.tmHeightDis | mov D$SrcEditor.FontHeight eax | mov D$SrcEditor.CharHeight eax
    mov eax D@TxtMetric.tmAveCharWidthDis | mov D$SrcEditor.FontWidth eax
    mov eax D@TxtMetric.tmExternalLeadingDis | mov D$SrcEditor.ExtLeading eax

    ; Calculate full line spacing
    mov eax D$SrcEditor.CharHeight | add eax D$SrcEditor.ExtLeading | mov D$SrcEditor.LineSpacing eax

    ; Apply to editor window
    call 'USER32.SendMessageA' D@hMainWnd, &WM_SETFONT, D$SrcEditor.hFont, &TRUE

    call UpdateEditorFontMetrics  ; Refresh all measurements
    call MainResize              ; Adjust layout for new font metrics
;;
    ; Release DC to prevent leaks
    call 'USER32.ReleaseDC' D$SrcEditor.EditWindowHandle, D$SrcEditor.hDC
    mov D$SrcEditor.hDC, 0
;;
EndP
________________________________________________________________________________________________________________________________________________________

; Add DPI Adjustment to scales the font size (e.g., -15 at 96 DPI becomes -20 at 120 DPI) for consistent readability.
Proc AdjustFontDpi:
    Arguments @pNewFontHeight
    Local @NewDC, @SystemDPI
    Uses ecx, edx

    ; Get DPI
    call 'USER32.GetDC' 0
    mov D@NewDC eax
    call 'GDI32.GetDeviceCaps' ebx &LOGPIXELSY
    mov D@SystemDPI eax
    call 'USER32.ReleaseDC' 0, D@NewDC

    ; Adjust lfHeight: target 11pt font
    mov eax 11  ; 11pt
    mul D@SystemDPI
    mov ecx 72
    div ecx
    neg eax  ; Negative for pixel-based height
    mov edx D@pNewFontHeight
    mov D$edx eax

EndP
________________________________________________________________________________________________________________________________________________________

Proc AdjustTransparentDC:
    Arguments @hWnd
    Uses ecx, edx

    call 'GDI32.SetBkMode' D@hWnd, &TRANSPARENT
    call 'GDI32.SetTextColor' D@hWnd, {RGB 0,0,0}
    ;call 'GDI32.SetFontQuality' D$SrcEditor.hDC, &CLEARTYPE_QUALITY  ; Enable ClearType

EndP
________________________________________________________________________________________________________________________________________________________


Proc UpdateEditorFontMetrics:
    Structure @TxtMetric 56, @TxtMetric.tmHeightDis 0, @TxtMetric.tmAscentDis 4, @TxtMetric.tmDescentDis 8, @TxtMetric.tmInternalLeadingDis 12, @TxtMetric.tmExternalLeadingDis 16,
                             @TxtMetric.tmAveCharWidthDis 20, @TxtMetric.tmMaxCharWidthDis 24, @TxtMetric.tmWeightDis 28, @TxtMetric.tmOverhangDis 32,
                             @TxtMetric.tmDigitizedAspectXDis 36, @TxtMetric.tmDigitizedAspectYDis 40, @TxtMetric.tmFirstCharDis 44,
                             @TxtMetric.tmLastCharDis 45, @TxtMetric.tmDefaultCharDis 46, @TxtMetric.tmBreakCharDis 47, @TxtMetric.tmItalicDis 48,
                             @TxtMetric.tmUnderlinedDis 49, @TxtMetric.tmStruckOutDis 50, @TxtMetric.tmPitchAndFamilyDis 51, @TxtMetric.tmCharSetDis 52
    Uses ecx, edx

    call 'RosMem.FastZeroMem' D@TxtMetric, Size_of_TEXTMETRICA

    ; Ensure DC exists
    If D$SrcEditor.hDC = 0
        call 'USER32.GetDC' D$SrcEditor.EditWindowHandle
        mov D$SrcEditor.hDC eax
        call 'GDI32.SelectObject' eax, D$SrcEditor.hFont
    End_If

    ; Get fresh measurements
    call 'GDI32.GetTextMetricsA' D$SrcEditor.hDC, D@TxtMetric

    ; Store critical values
    mov eax D@TxtMetric.tmHeightDis | mov D$SrcEditor.FontHeight eax | mov D$SrcEditor.CharHeight eax
    mov eax D@TxtMetric.tmAveCharWidthDis | mov D$SrcEditor.FontWidth eax
    ;mov eax D$tmHeight
    ;mov D$SrcEditor.FontHeight eax

    ;mov eax D$tmAveCharWidth
    ;mov D$SrcEditor.FontWidth eax

    ; Calculate true line spacing (height + external leading)
    mov eax D@TxtMetric.tmHeightDis | add eax D@TxtMetric.tmExternalLeadingDis | mov D$SrcEditor.LineSpacing eax

    ; Update breakpoint margin (2 characters wide)
    mov eax D$SrcEditor.FontWidth | shl eax 1 | mov D$SrcEditor.BpMarginWidth eax

EndP











































