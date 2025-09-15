TITLE AboutFnctions








____________________________________________________________________________________________
____________________________________________________________________________________________

[Sz_AboutFmt: B$ "%s - %s
v: %s

Main Author: Guga (Gustavo Trigueiros)

Original/Former Author: René Tournois

Download last version at:
    https://www.tapatalk.com/groups/rosasm
    https://masm32.com/board/index.php?board=28.0", 0]

[AboutTitle: B$ "About", 0]

[Sz_AboutMessage: B$ 0 #(256*2)]

Proc AboutBox:
; GetWindowsVersionString
    Uses ecx, edx

    C_call 'FastCRT.FormatStr' Sz_AboutMessage, Sz_AboutFmt, Sz_AppName, Sz_AppDesctiption, Sz_AppVersion
    call 'USER32.MessageBoxA' D$hwnd, Sz_AboutMessage, AboutTitle, &MB_ICONINFORMATION__&MB_SYSTEMMODAL

EndP

____________________________________________________________________________________________
____________________________________________________________________________________________





































































