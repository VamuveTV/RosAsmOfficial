TITLE CoolControlsNew
 _______________________________________________________________________________________
 _______________________________________________________________________________________

;;
    ; For Static Controls
        ChangeStaticControl     SetTextColor

    ; For buttons
        ChangeButtonControl     ChangeButtonControlEx
;;
 _______________________________________________________________________________________
 _______________________________________________________________________________________

Proc ChangeStaticControl::
    Arguments @hWnd, @hdc, @hControl, @CtlId, @Color
    Local @hControlFrom
    Uses ecx, edx

    ; 1st change the ex_style of all static controls
    call 'user32.GetWindowLongA' D@hControl, &GWL_EXSTYLE ;// get current window styles
    or eax &WS_EX_TRANSPARENT
    call 'user32.SetWindowLongA' D@hControl, &GWL_EXSTYLE, eax ;// set the new header styles

    ; 2nd get the static control we want to change the text color or dimensions etc

    call 'user32.GetDlgItem' D@hWnd, D@CtlId
    If eax = D@hControl
        call SetTextColor D@hDC, D@Color
    End_If

EndP
____________________________________________________________________________________________________________________

Proc SetTextColor:
    Arguments @hDC, @Color
    Uses ecx, edx

    call 'GDI32.SetTextColor' D@hDC, D@Color
    call 'GDI32.SetBkMode' D@hDC, &TRANSPARENT

EndP

____________________________________________________________________________________________________________________


; RGBQUAD RGBQUAD.rgbBlueDis = RGBA.RedDis
[COLORREF:
 COLORREF.Red: B$ 30
 COLORREF.Green: B$ 10
 COLORREF.Blue: B$ 20
 COLORREF.Alpha: B$ 0]

[RGBQUAD:
 RGBQUAD.Blue: B$ 20
 RGBQUAD.Green: B$ 10
 RGBQUAD.Red: B$ 30
 RGBQUAD.Alpha: B$ 0]

___________________________________________________________________________________________________________

[CoolCtrlBtn:
 CoolCtrlBtn.BgColor: D$ 0
 CoolCtrlBtn.TxtColor: D$ 0]

Proc ChangeButtonControl::
    Arguments @hWnd, @hdc, @hControl, @CtlId, @Color
    Local @hControlFrom
    Uses ecx, edx

    ; 1st change the ex_style of all static controls
    call 'user32.GetWindowLongA' D@hControl, &GWL_EXSTYLE ;// get current window styles
    or eax &WS_EX_TRANSPARENT
    call 'user32.SetWindowLongA' D@hControl, &GWL_EXSTYLE, eax ;// set the new header styles

    ; 2nd get the Button control we want to change the text color or dimensions etc

    call 'user32.GetDlgItem' D@hWnd, D@CtlId
    If eax = D@hControl
        call DrawButtonEx D@hWnd, D@hdc, eax
    End_If

EndP
___________________________________________________________________________________________________________

Proc ChangeButtonControlEx::
    Arguments @hWnd, @hdc, @hControl, @Color
    Local @hControlFrom
    Uses ecx, edx

    ; 1st change the ex_style of all static controls
    call 'user32.GetWindowLongA' D@hControl, &GWL_EXSTYLE ;// get current window styles
    or eax &WS_EX_TRANSPARENT
    call 'user32.SetWindowLongA' D@hControl, &GWL_EXSTYLE, eax ;// set the new header styles

    ; 2nd get the Button control we want to change the text color or dimensions etc
    call DrawButtonEx D@hWnd, D@hdc, D@hControl


EndP







































































