TITLE Progress
 _______________________________________________________________________________________
 _______________________________________________________________________________________

; Progress Bar

;;
    InitProgressBar     SetPBText   BarProgress     AdjustProgressBar   CloseProgressBar
    
    Older versions:
    InitProgressBar_Original
;;
_______________________________________________________________________________________

[PWindowW: 300 PWindowH: 10]

[PBarWindowW: 340  PBarWindowH: 45
 ProgressInst: 0   hwndForBar: 0]
[ProgressText: D$ 0]

[PROGRESS_BAR_WIDTH 320    PROGRESS_BAR_HEIGHT 70]
[PROGRESS_BG_COLOR   0FFEEDD]     ; Cor de fundo suave (ex.: bege claro)
[PROGRESS_BAR_COLOR  0AAFF]     ; Cor vibrante para a barra (ex.: azul claro)
; https://github.com/microsoft/Windows-classic-samples/blob/18cbd05ee44455cd7552804dcf2c9d6db619b412/Samples/Win7Samples/begin/LearnWin32/HelloWorld/cpp/main.cpp
Proc InitProgressBar:
    Arguments @pbWidth, @pbHeight, @SzStartText
    Local @PBarWindowX, @PBarWindowY
    Uses ecx, edx

    ; Center the bar:
;    mov D$PBarWindowW PROGRESS_BAR_WIDTH, D$PBarWindowH, PROGRESS_BAR_HEIGHT
    mov D$DisBarStep 0
    mov D$NextDisBarPos 0
    ; Center the bar:
    call 'User32.GetSystemMetrics' &SM_CXSCREEN
    sub eax D@pbWidth | shr eax 1 | mov D@PBarWindowX eax
    call 'User32.GetSystemMetrics' &SM_CYSCREEN
    sub eax D@pbHeight | shr eax 1 | mov D@PBarWindowY eax

    call 'User32.CreateWindowExA' &WS_EX_TOOLWINDOW+&WS_EX_TOPMOST,
                                  ClassName, D@SzStartText,
                                  &WS_POPUP__&WS_VISIBLE__&WS_BORDER,
                                  D@PBarWindowX, D@PBarWindowY,
                                  D@pbWidth, D@pbHeight,
                                  D$hwnd, &NULL, D$hInstance, 0
    mov D$hwndForBar eax

    call 'USER32.ShowWindow' D$hwndForBar, &SW_SHOWNORMAL
    call 'USER32.UpdateWindow' D$hwndForBar

    mov eax D@pbWidth | sub eax 20
    call 'User32.CreateWindowExA' &NULL, {B$ "msctls_progress32" 0},
                                  &NULL,
                                  &WS_CHILD__&WS_VISIBLE,
                                  10, 40,
                                  eax, 20,
                                  D$hwndForBar, &NULL, D$hInstance, 0
    mov D$ProgressInst eax

    ; Set steping and Title:
    call 'User32.SendMessageA' D$ProgressInst, &PBM_SETRANGE, 0, (100 shl 16)
    call 'User32.SendMessageA' D$ProgressInst, &PBM_SETSTEP, 1, 0  ; 1/100
    call 'User32.SendMessageA' D$ProgressInst, &PBM_SETBARCOLOR, 0, PROGRESS_BAR_COLOR  ; Cor da barra
    call 'User32.SendMessageA' D$ProgressInst, &PBM_SETBKCOLOR, 0, PROGRESS_BG_COLOR   ; Cor de fundo

    ; Adicionar um texto estático acima da barra (sem depender de temas)
    call 'User32.CreateWindowExA' &NULL,
                                  {B$ "STATIC" 0},            ; Controle de texto
                                  D@SzStartText,
                                  &WS_CHILD__&WS_VISIBLE__&SS_CENTER,  ; Centralizado
                                  0, 10, D@pbWidth, 20,       ; Posição e tamanho
                                  D$hwndForBar, &NULL, D$hInstance, 0
    mov D$ProgressText eax


    ;call SetPBText D$hwndForBar, D@SzStartText;SzCleaning
    call 'User32.SendMessageA' D$hwndForBar, &WM_SETTEXT, 0, {B$ " HI there", 0}

EndP


__________________________________________________________________________________________________________________________________

[Writing:   B$ '[Writing PE__<<<<<__' , 0
 Fixing:    B$ 'Resolving__<<<<<__' , 0
 BuildingHeader:    B$ 'PE headers__<<<<<__' , 0
 Encoding:  B$ 'Encoding__<<<<<__' , 0
 BuildingData:  B$ 'Data job__<<<<<__' , 0
 BuildingRsrc:  B$ 'Resources__<<<<<__' , 0
 BuildingImport:    B$ 'Import Section__<<<<<__', 0
 Replacing:     B$ 'Replacing__<<<<<__' , 0
 Storing:       B$ 'Storing Mac/Equ__<<<<<__', 0
 SzCleaning:    B$ 'Cleaning]', 0
 SzFirstPass:    B$ 'Setting CoolParser', 0
 SzSecondPass:    B$ 'Setting HotParser', 0]
;;
; set the texts to the corresponding progressbar
Proc SetPBText:
    Arguments @hWnd, @pSzText

    call 'User32.SendMessageA' D@hWnd, &WM_SETTEXT, 0, D@pSzText

EndP
;;
__________________________________________________________________________________________________________________________________

Proc BarProgress:
    Arguments @hProgressBar, @IsUnfold
    Uses ecx, edx

    On D@IsUnfold = &TRUE, ExitP

    call 'USER32.SendMessageA' D@hProgressBar, &PBM_STEPIT, 0, 0

EndP
__________________________________________________________________________________________________________________________________

Proc AdjustProgressBar:
    Arguments @hWnd, @hProgressBar, @IsUnfold, @pSzText
    Uses ecx, edx

    If D@IsUnfold = &FALSE
        call 'USER32.SendMessageA' D@hProgressBar, &PBM_STEPIT, 0, 0
        call 'User32.SendMessageA' D@hWnd, &WM_SETTEXT, 0, D@pSzText
;        call 'User32.SendMessageA' D$ProgressText, &WM_SETTEXT, 0, D@pSzText
    End_If

EndP
__________________________________________________________________________________________________________________________________

Proc CloseProgressBar:
    Uses ecx, edx

    On D$ProgressText <> 0, call 'User32.DestroyWindow' D$ProgressText
    On D$ProgressInst <> 0, call 'User32.DestroyWindow' D$ProgressInst
    On D$hwndForBar <> 0, call 'User32.DestroyWindow' D$hwndForBar
    mov D$ProgressInst 0, D$hwndForBar 0, D$ProgressInst 0

EndP
__________________________________________________________________________________________________________________________________
























































