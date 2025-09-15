TITLE DisasmProgressBar



[hDisProgress: D$ 0]
[hwndForDisBar: D$ 0]
[hDisProgressText: D$ 0]

[DisBarStep: D$ 0]
[NextDisBarPos: D$ 0]

[Sz_DisasmStart: B$ 'Starting disassemble the file...', 0
 Sz_CodeRouting: B$ 'Disassemble for Code Routing...', 0
 WritingData: B$ 'Writing Data...', 0
 DisPasses: B$ 'Analyze of the Code flow...', 0
 PointersAnalyzes: B$ 'Analyzes of pointers to Code. Wait...', 0
 NegativeAnalyze: B$ 'Negative Analysis of Code. May be slow...', 0
 SymbolsWriting: B$ 'Symbolic Analyze of Api calls Parameters...', 0]

[Sz_RosAsmPBClass: B$ "RosAsmPB", 0 ]
[Sz_RosAsmPBWindowName: B$ 'RosAsm ProgressBar', 0]

; See also: InitProgressBar
Proc CreateProgressBar:
    Arguments @pbWidth, @pbHeight;, @SzStartText
    Local @PBarWindowX, @PBarWindowY
    Structure @wc 48, @wc.cbSizeDis 0, @wc.styleDis 4, @wc.lpfnWndProcDis 8, @wc.cbClsExtraDis 12,
                      @wc.cbWndExtraDis 16, @wc.hInstanceDis 20, @wc.hIconDis 24, @wc.hCursorDis 28,
                      @wc.hbrBackgroundDis 32, @wc.lpszMenuNameDis 36, @wc.lpszClassNameDis 40, @wc.hIconSmDis 44
    Uses ecx, edx, eax

    mov D$DisBarStep 0
    mov D$NextDisBarPos 0
    call 'RosMem.FastZeroMem' D@wc, Size_Of_WNDCLASSEX

    mov D@wc.cbSizeDis Size_Of_WNDCLASSEX
    mov D@wc.lpfnWndProcDis ProgressBarFormProc
    mov D@wc.lpszClassNameDis Sz_RosAsmPBClass
    mov D@wc.hbrBackgroundDis (&COLOR_BTNFACE+1)
    call 'User32.RegisterClassExA' D@wc

    mov D$DisBarStep 0
    mov D$NextDisBarPos 0

    ; Center window on screen
    call 'User32.GetSystemMetrics' &SM_CXSCREEN
    sub eax D@pbWidth | shr eax 1 | mov D@PBarWindowX eax
    call 'User32.GetSystemMetrics' &SM_CYSCREEN
    sub eax D@pbHeight | shr eax 1 | mov D@PBarWindowY eax

    ; Create window
    call 'User32.CreateWindowExA' &WS_EX_TOOLWINDOW+&WS_EX_TOPMOST,
                                  Sz_RosAsmPBClass, Sz_RosAsmPBWindowName,
                                  &WS_POPUP__&WS_VISIBLE__&WS_BORDER,
                                  D@PBarWindowX, D@PBarWindowY,
                                  D@pbWidth, D@pbHeight,
                                  0, 0, D$hInstance, 0
    mov D$hwndForDisBar eax

EndP

Proc ProgressBarFormProc:
    Arguments @handle, @Message, @wParam, @lParam
    Structure @PaintStructDis 64, @hdcDis 0
    Uses ecx, edx


    .If D@Message = &WM_CREATE
        ; Create progress control
        mov eax PROGRESS_BAR_WIDTH | sub eax 20
        call 'User32.CreateWindowExA' &NULL, {B$ "msctls_progress32" 0},
                                      &NULL,
                                      &WS_CHILD__&WS_VISIBLE,
                                      10, 40,
                                      eax, 20,
                                      D@handle, &NULL, D$hInstance, 0
        mov D$hDisProgress eax

        ; Set steping and Title:
        call 'User32.SendMessageA' D$hDisProgress, &PBM_SETRANGE, 0, (100 shl 16)
        call 'User32.SendMessageA' D$hDisProgress, &PBM_SETSTEP, 1, 0  ; 1/100
        call 'User32.SendMessageA' D$hDisProgress, &PBM_SETBARCOLOR, 0, PROGRESS_BAR_COLOR  ; Cor da barra
        call 'User32.SendMessageA' D$hDisProgress, &PBM_SETBKCOLOR, 0, PROGRESS_BG_COLOR   ; Cor de fundo

        ; Create status text
        call 'User32.CreateWindowExA' &NULL,
                                      {B$ "STATIC" 0},            ; Controle de texto
                                      &NULL,
                                      &WS_CHILD__&WS_VISIBLE__&SS_CENTER,  ; Centralizado
                                      0, 10, PROGRESS_BAR_WIDTH, 20,       ; Posição e tamanho
                                      D@handle, &NULL, D$hInstance, 0
        mov D$hDisProgressText eax
        call SetDisPBText D$hDisProgressText, DisPasses
        mov eax &TRUE
    .Else_If D@Message = &WM_CLOSE
        call CloseDisProgressBar
        mov eax &TRUE

    .Else_If D@Message = &WM_DESTROY
        call CloseDisProgressBar
        mov eax &TRUE
    .Else
        call 'User32.DefWindowProcA' D@handle D@Message D@wParam D@lParam
    .End_If

EndP

____________________________________________________________________________________________

Proc AdjustDisPBPos:
    Arguments @hWnd, @CurPos, @BarSize, @pNextPos
    Uses esi, eax, ecx, edx

    mov ecx D@pNextPos
    mov esi D@CurPos
    If esi > D$ecx
        mov eax esi | add eax D@BarSize | mov D$ecx eax
        call 'USER32.SendMessageA' D@hWnd, &PBM_STEPIT, 0, 0
    End_If

EndP
____________________________________________________________________________________________

Proc CloseDisProgressBar:
    Uses ecx, edx, eax

    On D$hDisProgressText <> 0, call 'User32.DestroyWindow' D$hDisProgressText
    On D$hDisProgress <> 0, call 'User32.DestroyWindow' D$hDisProgress
    On D$hwndForDisBar <> 0, call 'User32.DestroyWindow' D$hwndForDisBar
    mov D$hDisProgressText 0, D$hwndForDisBar 0, D$hDisProgress 0

EndP
____________________________________________________________________________________________

Proc SetDisPBText:
    Arguments @hWnd, @pSzText
    Uses ecx, edx, eax

    call 'User32.SendMessageA' D@hWnd, &WM_SETTEXT, 0, D@pSzText

EndP
____________________________________________________________________________________________
























































