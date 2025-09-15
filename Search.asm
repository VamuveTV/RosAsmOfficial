TITLE Search
 _______________________________________________________________________________________
 _______________________________________________________________________________________

;                              Search / replace routines:
 _______________________________________________________________________________________
 _______________________________________________________________________________________

;;
    SetSimpleSearchBox
;;


;;
    Search Dialog Control Flags
;;

[IDD_SEARCH_TXT 32520]
[IDC_SEARCH_TXT_COMBOBOX 300]
[IDB_SEARCH_TXT_SEARCHBTN &FR_FINDNEXT]
[IDB_SEARCH_TXT_CLOSEBTN &FR_DIALOGTERM]
[IDB_SEARCH_TXT_UP FR_UP]
[IDB_SEARCH_TXT_DOWN FR_DOWN]
[IDB_SEARCH_TXT_CASE FR_MATCHCASE]
[IDB_SEARCH_TXT_WHOLEWORD FR_WHOLEWORD]

;;
    Replace Dialog Control Flags
;;

[IDD_REPLACE_TXT 32530]
[IDC_REPLACE_TXT_COMBOBOX 300]
[IDB_REPLACE_TXT_SEARCHBTN &FR_FINDNEXT]
[IDB_REPLACE_TXT_CLOSEBTN &FR_DIALOGTERM]
[IDB_REPLACE_TXT_UP FR_UP]
[IDB_REPLACE_TXT_DOWN FR_DOWN]
[IDB_REPLACE_TXT_CASE FR_MATCHCASE]
[IDB_REPLACE_TXT_WHOLEWORD FR_WHOLEWORD]
[IDB_REPLACE_TXT_ALL FR_REPLACEALL]
[IDB_REPLACE_FIND_REPLACE FR_REPLACE]
[IDC_REPLACE_TXT_REPLACE_COMBOBOX 310]
______________________________________________________________________________________________________________________________

[hFindDlg: D$ 0]

Proc SetSimpleSearchBox2:

    If D$hFindDlg = 0
        call 'USER32.DialogBoxParamA' D$hinstance, IDD_SEARCH_TXT, D$hwnd, FindProc, &NULL
    Else
        ;Beep
        call BeepIt D$CfgData.SoundsWanted
    End_If

EndP
______________________________________________________________________________________________________________________________

;[FindOrReplace: ?    FindReplaceHandle: ?]

Proc FindProc:
    Arguments @Adressee, @Message, @wParam, @lParam

    pushad

    ...If D@Message  = &WM_INITDIALOG
        mov B$FindOrReplace &FALSE                  ; flag 0 for Search / 1 Replace
        mov B$ShiftBlockInside &FALSE

        mov eax D@Adressee | mov D$FindReplaceHandle eax
        ;move D$FindReplaceHandle D@Adressee

        call 'User32.GetDlgItem' D@Adressee, IDC_SEARCH_TXT_COMBOBOX | mov D$UserSearchStringHandle eax
        ;call 'User32.GetDlgItem' D@Adressee, IDC_REPLACE_TXT_REPLACE_COMBOBOX |  mov D$UserReplaceStringHandle eax
        call RestoreSearchStrings2 D$UserSearchStringHandle, STR01
        call SetSearchFlagButtons
        call 'User32.SetFocus' D$UserSearchStringHandle  ; return 0  to
        call 'USER32.SetClassLongA' D@Adressee, &GCL_HICON, D$wc.hIcon
        ;jmp L8>>                                        ; keep focus to first edit control

    ...Else_If D@Message = &WM_COMMAND

        ..If_Or D@wParam = IDB_SEARCH_TXT_CLOSEBTN, D@wParam = &IDCANCEL ; &FR_DIALOGTERM
            call StoreSearchStrings
            mov D$hFindDlg 0
            call 'User32.DestroyWindow' D@Adressee
        ..Else_If_Or D@wParam = IDB_SEARCH_TXT_SEARCHBTN, D@wParam = &IDOK ; &FR_FINDNEXT
            call GetUserSearchString D$UserSearchStringHandle, SearchString, ControlString
            If D$LenOfSearchedString = 0
                popad | mov eax &FALSE | ExitP
            End_If
            call RestoreRealSource
            call StringSearch
            On D$BlockInside = &TRUE, mov B$FindOrReplace &TRUE ; ready for Replace if whished
            call SetPartialEditionFromPos
        ..Else_If D@wParam = IDB_SEARCH_TXT_DOWN ; FR_DOWN
            mov B$DownSearch &TRUE, B$FindOrReplace &FALSE
        ..Else_If D@wParam = IDB_SEARCH_TXT_UP ; FR_UP
            mov B$DownSearch &FALSE, B$FindOrReplace &FALSE
        ..Else_If D@wParam = IDB_SEARCH_TXT_CASE ; FR_MATCHCASE
            xor B$CaseSearch &TRUE | mov B$FindOrReplace &FALSE
        ..Else_If D@wParam = IDB_SEARCH_TXT_WHOLEWORD ; FR_WHOLEWORD
            xor B$WholeWordSearch &TRUE | mov B$FindOrReplace &FALSE
        ..Else_If D@wParam = IDB_REPLACE_FIND_REPLACE ; FR_REPLACE
            call GetUserSearchString D$UserSearchStringHandle, SearchString, ControlString
            call GetUserReplaceString
            .If B$FindOrReplace = &TRUE
                If B$StringChange = &TRUE   ; see "StringChange" comment in GetUserSearchString
                    mov B$FindOrReplace &FALSE
                    call RestoreRealSource
                    call StringSearch
                    call SetPartialEditionFromPos
                Else_If D$LenOfSearchedString > 0
                    call StringReplace  ; &TRUE > Replace
                ;Else
                 ;   On D$LenOfSearchedString > 0, call StringReplace  ; &TRUE > Replace
                End_If
            .Else
                call RestoreRealSource
                call StringSearch    ; false > Search
                call SetPartialEditionFromPos
            .End_If
            xor B$FindOrReplace &TRUE
        ..Else_If D@wParam = IDB_REPLACE_TXT_ALL ; FR_REPLACEALL
            call RestoreRealSource
            call GetUserReplaceString
            call GetUserSearchString D$UserSearchStringHandle, SearchString, ControlString
            If D$LenOfSearchedString > 0
                call StringReplaceAll
            End_If
            call SetPartialEditionFromPos
        ..Else
            popad | mov eax &FALSE | ExitP
        ..End_If
        call 'USER32.SetFocus' D@Adressee
;;
        mov eax D@wParam
        .If eax = &FR_DIALOGTERM
L0:         call StoreSearchStrings
            mov D$FindReplaceHandle 0
            call 'User32.DestroyWindow' D@Adressee
        .Else_If eax = &FR_FINDNEXT
L1:         call GetUserSearchString D$UserSearchStringHandle, SearchString, ControlString
            On D$LenOfSearchedString = 0, jmp L8>>
                call RestoreRealSource
                    call StringSearch
                    On D$BlockInside = &TRUE, mov B$FindOrReplace &TRUE ; ready for Replace if whished
                call SetPartialEditionFromPos
        .Else_If eax = &IDCANCEL
            jmp L0<
        .Else_If eax = &IDOK
            jmp L1<
        .Else_If eax = FR_DOWN
            mov B$DownSearch &TRUE, B$FindOrReplace &FALSE
        .Else_If eax = FR_UP
           mov B$DownSearch &FALSE, B$FindOrReplace &FALSE
        .Else_If eax = FR_MATCHCASE
           xor B$CaseSearch &TRUE | mov B$FindOrReplace &FALSE
        .Else_If eax = FR_WHOLEWORD
           xor B$WholeWordSearch &TRUE | mov B$FindOrReplace &FALSE
        .Else_If eax = FR_REPLACE
           call GetUserSearchString D$UserSearchStringHandle, SearchString, ControlString
           call GetUserReplaceString
           ..If B$FindOrReplace = &TRUE
                If B$StringChange = &TRUE   ; see "StringChange" comment in GetUserSearchString
                    mov B$FindOrReplace &FALSE
                    call RestoreRealSource
                        call StringSearch
                    call SetPartialEditionFromPos
                Else
                  On D$LenOfSearchedString > 0, call StringReplace  ; &TRUE > Replace
                End_If
           ..Else
                call RestoreRealSource
                    call StringSearch                               ; false > Search
                call SetPartialEditionFromPos
           ..End_If
           xor B$FindOrReplace &TRUE
        .Else_If eax = FR_REPLACEALL
           call RestoreRealSource
                call GetUserReplaceString
                call GetUserSearchString D$UserSearchStringHandle, SearchString, ControlString
                On D$LenOfSearchedString > 0,  call StringReplaceAll
           call SetPartialEditionFromPos
        .Else
           ;jmp L8>
           popad | mov eax &FALSE | ExitP
        .End_If

        call 'USER32.SetFocus' D@Adressee
;;
    ...Else_If D@Message = &WM_CTLCOLOREDIT
        call 'GDI32.SetBkColor' D@wParam, D$CfgData.DialogsBackColor
        popad | mov eax D$DialogsBackGroundBrushHandle

    ...Else

        popad | mov eax &FALSE | ExitP

    ...End_If

    popad | mov eax &TRUE

EndP

______________________________________________________________________________________________________________________________

Proc RestoreSearchStrings2:
    Arguments @hCtrl, @InputString
    Uses ecx, edx, esi, ebx

    mov esi D@InputString
    xor ebx ebx
    While B$esi > 0
        call 'User32.SendMessageA' D@hCtrl, &CB_INSERTSTRING, ebx, esi
        inc ebx | add esi MAX_STRING_SEARCH
    End_While


EndP
______________________________________________________________________________________________________________________________

; Dialog Box for Find/Replace and simple search. writing
; "U$ 04 0 0 0CA 03D" at FRdialog+4 turns it simple search

[FRdialog: D$ 090C008C2 0      ; Style
 U$ 0C 0 0 0CB 06A             ; Dim  >>>   U$ 04 0 0 0CA 03D  ; Dim for search only
 0                             ; Menu (not yet)
 0                             ; Class(not yet)
 'Search what' 0               ; Title
 08 'Helv' 0]                  ; Font

[FRC0: D$ 050000202 0          ; Style
 U$ 02 0 0C8 093               ; Dim
 012C                          ; ID
 0FFFF 085                     ; Class combobox
 '' 0                          ; Title
 0]                            ; No creation data

[FRC1: D$ 050000001 0          ; Style
 U$ 089 02A 03F 011            ; Dim
 &FR_FINDNEXT                   ; ID
 0FFFF 080                     ; Class Static
 'Search' 0                    ; Title
 0]                            ; No creation data

[FRC2: D$ 050000000 0          ; Style
 U$ 089 013 03F 011            ; Dim
 &FR_DIALOGTERM                 ; ID
 0FFFF 080                     ; Class
 'Close' 0                     ; Title
 0]                            ; No creation data

[FRC3: D$ 050000003 0          ; Style
 U$ 047 029 036 010            ; Dim
 FR_WHOLEWORD                  ; ID
 0FFFF 080                     ; Class
 'Whole word' 0                 ; Title
 0]                            ; No creation data

[FRC4: D$ 050000007 0          ; Style
 U$ 02 0F 080 02C              ; Dim
 041                           ; ID
 0FFFF 080                     ; Class
 'Search Flags' 0              ; Title
 0]                            ; No creation data

[FRC5: D$ 050000009 0          ; Style
 U$ 07 019 038 010             ; Dim
 FR_UP                         ; ID
 0FFFF 080                     ; Class
 'Upward' 0                    ; Title
 0]                            ; No creation data

[FRC6: D$ 050000009 0          ; Style
 U$ 07 029 038 010             ; Dim
 FR_DOWN                       ; ID
 0FFFF 080                     ; Class
 'Downward' 0                  ; Title
 0]                            ; No creation data

[FRC7: D$ 050000003 0          ; Style
 U$ 047 01B 032 0E             ; Dim
 FR_MATCHCASE                  ; ID
 0FFFF 080                     ; Class
 'Case' 0                      ; Title
 0]                            ; No creation data    <<<<<<<<<<<< end of simple search

[FRC8: D$ 050000027 0          ; Style
 U$ 0 049 0CC 07               ; Dim
 0133                          ; ID
 0FFFF 080                     ; Class
 'Replace with' 0              ; Title
 0]                            ; No creation data

[FRC9: D$ 050000000 0          ; Style
 U$ 042 046 040 011            ; Dim
 FR_REPLACEALL                 ; ID
 0FFFF 080                     ; Class
 'Replace all' 0               ; Title
 0]                            ; No creation data

[FRC10: D$ 050000000 0         ; Style
 U$ 089 046 03F 011            ; Dim
 FR_REPLACE                    ; ID
 0FFFF 080                     ; Class
 'Find/Replace' 0              ; Title
 0]                            ; No creation data

[FRC11: D$ 050000202 0         ; Style
 U$ 01 05B 0C8 093             ; Dim
 0136                          ; ID
 0FFFF 085                     ; Class
 '' 0                          ; Title
 0]                            ; No creation data



[FR_UP 150    FR_DOWN 151    FR_WHOLEWORD 154    FR_MATCHCASE 155
 FR_REPLACEALL 156    FR_REPLACE 157]

________________________________________________________________________________________

; these setting use the same Dialog Box data for both options:

SetFindReplaceBox:
    mov B$Replace &TRUE
    mov edi FRdialog | add edi 8
    mov ax 0C | stosw | mov eax 0 | stosd | mov eax 06A_00CB | stosd  ; U$ 0C 0 0 0CB 06A
    jmp L9>

SetSimpleSearchBox:
    mov B$Replace &FALSE
    mov edi FRdialog | add edi 8
    mov ax 08 | stosw | mov eax 0 | stosd | mov eax 0_3D_00CB | stosd  ; U$ 04 0 0 0CB 03D

L9: If D$FindReplaceHandle = 0
        call 'User32.CreateDialogIndirectParamA' D$hinstance, FRdialog, D$hwnd, FRproc, 0
    Else
        ;Beep
        call BeepIt D$CfgData.SoundsWanted
    End_If
ret


[UserSearchStringHandle: ?  UserReplaceStringHandle: ?  OnReplace: ?
 LenOfSearchedString: ?     LenOfReplaceString: ?]

[StringChange: ?]

Proc GetUserSearchString:
    Arguments @hSrcCtrl, @Input, @Output

    mov edi ControlString, esi SearchString
    call 'RosMem.FastMemcpy' edi, esi, MAX_STRING_SEARCH
    mov edi SearchString
    call 'RosMem.FastZeroMem' edi, MAX_STRING_SEARCH

;    mov edi ControlString, esi SearchString, ecx 120 | rep movsb
;    mov edi SearchString, al 0, ecx 120 | rep stosb
    call 'User32.SendMessageA' D@hSrcCtrl, &WM_GETTEXTLENGTH, 0, 0
    mov D$LenOfSearchedString eax
    On eax = 0, ExitP;ret
    mov D$LenOfSearchedString eax
 ; "WM_GETTEXTLENGTH" message does not include end mark. "WM_GETTEXT" does >>> inc eax
    inc eax
    call 'User32.SendMessageA' D@hSrcCtrl, &WM_GETTEXT, eax, SearchString
    mov B$OnReplace &FALSE

  ; Control if user changed the string for FindOrReplace flag in FRproc. (if he changed
  ; between a Find and a Replace, we have to reset to search again):
    mov B$StringChange &FALSE
    ;call 'FastCRT.FastStringCompare' ControlString, SearchString
    mov edi ControlString, esi SearchString, ecx MAX_STRING_SEARCH | rep cmpsb | je L5>
      mov B$StringChange &TRUE

  ; add (only new) string to List and delete last one (limit=15 strings):

L5:
    call 'User32.SendMessageA' D@hSrcCtrl, &CB_FINDSTRINGEXACT, 0-1, SearchString
    If eax = &CB_ERR
        call 'User32.SendMessageA' D@hSrcCtrl, &CB_INSERTSTRING, 0,  SearchString
        call 'User32.SendMessageA' D@hSrcCtrl, &CB_DELETESTRING, 15, 0
    End_If
;ret
EndP

GetUserReplaceString:
    mov edi ReplaceWithString, al 0, ecx 120 | rep stosb
    call 'User32.SendMessageA' D$UserReplaceStringHandle, &WM_GETTEXTLENGTH, 0, 0
    mov D$LenOfReplaceString eax
    On eax = 0, ret
    inc eax
    call 'User32.SendMessageA' D$UserReplaceStringHandle, &WM_GETTEXT, eax, ReplaceWithString
    mov B$OnReplace &TRUE

  ; add (only new) string to List and delete last one (limit=15 strings):
    call 'User32.SendMessageA' D$UserReplaceStringHandle, &CB_FINDSTRINGEXACT, 0-1, ReplaceWithString
    If eax = &CB_ERR
      call 'User32.SendMessageA' D$UserReplaceStringHandle, &CB_INSERTSTRING, 0, ReplaceWithString
      call 'User32.SendMessageA' D$UserReplaceStringHandle, &CB_DELETESTRING, 15, 0
    End_If
ret


; Set them all to previous state (third parameter) at initialisation time:

Proc SetSearchFlagButtons:

    call 'User32.GetDlgItem' D$FindReplaceHandle, FR_DOWN
    call 'User32.SendMessageA' eax, &BM_SETCHECK, D$DownSearch, 0

    call 'User32.GetDlgItem' D$FindReplaceHandle, FR_UP
    mov ebx D$DownSearch | xor ebx &TRUE
    call 'User32.SendMessageA' eax, &BM_SETCHECK, ebx, 0

    call 'User32.GetDlgItem' D$FindReplaceHandle, FR_MATCHCASE
    call 'User32.SendMessageA' eax, &BM_SETCHECK, D$CaseSearch, 0

    call 'User32.GetDlgItem' D$FindReplaceHandle, FR_WHOLEWORD
    call 'User32.SendMessageA' eax, &BM_SETCHECK, D$WholeWordSearch, 0

EndP
;;
[STR01: B$ 0 #MAX_STRING_SEARCH] [STR02: B$ 0 #MAX_STRING_SEARCH] [STR03: B$ 0 #MAX_STRING_SEARCH] [STR04: B$ 0 #MAX_STRING_SEARCH] [STR05: B$ 0 #MAX_STRING_SEARCH]
[STR06: B$ 0 #MAX_STRING_SEARCH] [STR07: B$ 0 #MAX_STRING_SEARCH] [STR08: B$ 0 #MAX_STRING_SEARCH] [STR09: B$ 0 #MAX_STRING_SEARCH] [STR10: B$ 0 #MAX_STRING_SEARCH]
[STR11: B$ 0 #MAX_STRING_SEARCH] [STR12: B$ 0 #MAX_STRING_SEARCH] [STR13: B$ 0 #MAX_STRING_SEARCH] [STR14: B$ 0 #MAX_STRING_SEARCH] [STR15: B$ 0 #MAX_STRING_SEARCH]
[STR16: 0]
[RTR01: B$ 0 #MAX_STRING_SEARCH] [RTR02: B$ 0 #MAX_STRING_SEARCH] [RTR03: B$ 0 #MAX_STRING_SEARCH] [RTR04: B$ 0 #MAX_STRING_SEARCH] [RTR05: B$ 0 #MAX_STRING_SEARCH]
[RTR06: B$ 0 #MAX_STRING_SEARCH] [RTR07: B$ 0 #MAX_STRING_SEARCH] [RTR08: B$ 0 #MAX_STRING_SEARCH] [RTR09: B$ 0 #MAX_STRING_SEARCH] [RTR10: B$ 0 #MAX_STRING_SEARCH]
[RTR11: B$ 0 #MAX_STRING_SEARCH] [RTR12: B$ 0 #MAX_STRING_SEARCH] [RTR13: B$ 0 #MAX_STRING_SEARCH] [RTR14: B$ 0 #MAX_STRING_SEARCH] [RTR15: B$ 0 #MAX_STRING_SEARCH]
[RTR16: 0] [STR_RTR_len: RTR16-STR01]
;;
[STR01: B$ 0 #MAX_STRING_SEARCH
 STR02: B$ 0 #MAX_STRING_SEARCH
 STR03: B$ 0 #MAX_STRING_SEARCH
 STR04: B$ 0 #MAX_STRING_SEARCH
 STR05: B$ 0 #MAX_STRING_SEARCH
 STR06: B$ 0 #MAX_STRING_SEARCH
 STR07: B$ 0 #MAX_STRING_SEARCH
 STR08: B$ 0 #MAX_STRING_SEARCH
 STR09: B$ 0 #MAX_STRING_SEARCH
 STR10: B$ 0 #MAX_STRING_SEARCH
 STR11: B$ 0 #MAX_STRING_SEARCH
 STR12: B$ 0 #MAX_STRING_SEARCH
 STR13: B$ 0 #MAX_STRING_SEARCH
 STR14: B$ 0 #MAX_STRING_SEARCH
 STR15: B$ 0 #MAX_STRING_SEARCH
 STR16: D$ 0
 RTR01: B$ 0 #MAX_STRING_SEARCH
 RTR02: B$ 0 #MAX_STRING_SEARCH
 RTR03: B$ 0 #MAX_STRING_SEARCH
 RTR04: B$ 0 #MAX_STRING_SEARCH
 RTR05: B$ 0 #MAX_STRING_SEARCH
 RTR06: B$ 0 #MAX_STRING_SEARCH
 RTR07: B$ 0 #MAX_STRING_SEARCH
 RTR08: B$ 0 #MAX_STRING_SEARCH
 RTR09: B$ 0 #MAX_STRING_SEARCH
 RTR10: B$ 0 #MAX_STRING_SEARCH
 RTR11: B$ 0 #MAX_STRING_SEARCH
 RTR12: B$ 0 #MAX_STRING_SEARCH
 RTR13: B$ 0 #MAX_STRING_SEARCH
 RTR14: B$ 0 #MAX_STRING_SEARCH
 RTR15: B$ 0 #MAX_STRING_SEARCH
 RTR16: D$ 0]

[Size_of_StringSearch 3608]

StoreSearchStrings:
  ; ecx = [(120 bytes * 30) / 4] + 2 (edges) = 902
    ;mov edi STR01, eax 0, ecx D$STR_RTR_len | rep stosb                  ; clear all tables
    mov edi STR01, eax 0, ecx Size_of_StringSearch | rep stosb                  ; clear all tables
    call 'User32.SendMessageA' D$UserSearchStringHandle, &CB_GETCOUNT, 0, 0
    On eax = &CB_ERR, ret

    mov edi STR01, ebx 0

    While eax > 0
      push eax, ebx, edi
        call 'User32.SendMessageA' D$UserSearchStringHandle, &CB_GETLBTEXT, ebx, edi
      pop edi, ebx, eax
      dec eax | inc ebx | add edi MAX_STRING_SEARCH
    End_While

    call 'User32.SendMessageA' D$UserReplaceStringHandle, &CB_GETCOUNT, 0, 0
    On eax = &CB_ERR, ret

    mov edi RTR01, ebx 0

    While eax > 0
      push eax, ebx, edi
        call 'User32.SendMessageA' D$UserReplaceStringHandle, &CB_GETLBTEXT, ebx, edi
      pop edi, ebx, eax
      dec eax | inc ebx | add edi MAX_STRING_SEARCH
    End_While
ret


Proc RestoreSearchStrings:

    mov esi STR01, ebx 0
    While B$esi > 0
        push ebx, esi
            call 'User32.SendMessageA' D$UserSearchStringHandle, &CB_INSERTSTRING, ebx, esi
        pop esi, ebx
        inc ebx | add esi MAX_STRING_SEARCH
    End_While

    mov esi RTR01, ebx 0
    While B$esi > 0
        push ebx, esi
            call 'User32.SendMessageA' D$UserReplaceStringHandle, &CB_INSERTSTRING, ebx, esi
        pop esi, ebx
        inc ebx | add esi MAX_STRING_SEARCH
    End_While

EndP
_____________________________________________________________________________________

[FindOrReplace: ?    FindReplaceHandle: ?]

Proc FRproc:
    Arguments @Adressee, @Message, @wParam, @lParam

    pushad

    ...If D@Message  = &WM_INITDIALOG
        mov B$ShiftBlockInside &FALSE

        move D$FindReplaceHandle D@Adressee
        mov B$FindOrReplace &FALSE                  ; flag 0 for Search / 1 Replace
        call 'User32.GetDlgItem' D@Adressee 300;012C     ; 012C = our Find Edit Box
        mov D$UserSearchStringHandle eax
        call 'User32.GetDlgItem' D@Adressee 310;0136     ; 0136 = our Replace Edit Box
        mov D$UserReplaceStringHandle eax
        call RestoreSearchStrings
        call SetSearchFlagButtons
        call 'User32.SetFocus' D$UserSearchStringHandle  ; return 0  to
        call 'USER32.SetClassLongA' D$FindReplaceHandle &GCL_HICON D$wc.hIcon
        jmp L8>>                                        ; keep focus to first edit control

    ...Else_If D@Message = &WM_COMMAND
        mov eax D@wParam
        .If eax = &FR_DIALOGTERM
L0:         call StoreSearchStrings
            mov D$FindReplaceHandle 0
            call 'User32.DestroyWindow' D@Adressee
        .Else_If eax = &FR_FINDNEXT
L1:         call GetUserSearchString D$UserSearchStringHandle, SearchString, ControlString
            On D$LenOfSearchedString = 0, jmp L8>>
                call RestoreRealSource
                    call StringSearch
                    On D$BlockInside = &TRUE, mov B$FindOrReplace &TRUE ; ready for Replace if whished
                call SetPartialEditionFromPos
        .Else_If eax = &IDCANCEL
            jmp L0<
        .Else_If eax = &IDOK
            jmp L1<
        .Else_If eax = FR_DOWN
            mov B$DownSearch &TRUE, B$FindOrReplace &FALSE
        .Else_If eax = FR_UP
           mov B$DownSearch &FALSE, B$FindOrReplace &FALSE
        .Else_If eax = FR_MATCHCASE
           xor B$CaseSearch &TRUE | mov B$FindOrReplace &FALSE
        .Else_If eax = FR_WHOLEWORD
           xor B$WholeWordSearch &TRUE | mov B$FindOrReplace &FALSE
        .Else_If eax = FR_REPLACE
           call GetUserSearchString D$UserSearchStringHandle, SearchString, ControlString
           call GetUserReplaceString
           ..If B$FindOrReplace = &TRUE
                If B$StringChange = &TRUE   ; see "StringChange" comment in GetUserSearchString
                    mov B$FindOrReplace &FALSE
                    call RestoreRealSource
                    call StringSearch
                    call SetPartialEditionFromPos
                Else
                  On D$LenOfSearchedString > 0, call StringReplace  ; &TRUE > Replace
                End_If
           ..Else
                call RestoreRealSource
                    call StringSearch                               ; false > Search
                call SetPartialEditionFromPos
           ..End_If
           xor B$FindOrReplace &TRUE
        .Else_If eax = FR_REPLACEALL
           call RestoreRealSource
                call GetUserReplaceString
                call GetUserSearchString D$UserSearchStringHandle, SearchString, ControlString
                On D$LenOfSearchedString > 0,  call StringReplaceAll
           call SetPartialEditionFromPos
        .Else
           jmp L8>
        .End_If

        call 'USER32.SetFocus' D@Adressee

    ...Else_If D@Message = &WM_CTLCOLOREDIT
        call 'GDI32.SetBkColor' D@wParam D$CfgData.DialogsBackColor
        popad | mov eax D$DialogsBackGroundBrushHandle | jmp L9>

    ...Else
L8:     popad | mov eax &FALSE | jmp L9>

    ...End_If

    popad | mov eax &TRUE

L9: EndP

[MAX_STRING_SEARCH 120]

[SearchString: B$ ? #MAX_STRING_SEARCH]  [ReplaceWithString: B$ ? #MAX_STRING_SEARCH]  [ControlString:B$ ? #MAX_STRING_SEARCH]

[DownSearch:  ?  CaseSearch: ?  WholeWordSearch: ?   SkipDashLines: ?
 Replace: ?   StringFound: ?]
[StringNotFound: B$ 'String not found', 0]

[NextSearchPos: ?    SearchFirstChar: ?]


[Lowcase | cmp #1 'A' | jb C9> | cmp #1 'Z' | ja C9> | or #1 020 | C9:]

; If user change the searched string inside a Find/Replace process, we have to reset
; the "FindOrReplace" flag in FRproc:

; see StringSearchNew

StringSearch::
    mov B$ShiftBlockInside &FALSE, B$StringFound &TRUE

    On D$LenOfSearchedString = 0, ret
    mov D$BlockInside &FALSE

L0: mov edi SearchString, esi edi, edx D$LenOfSearchedString
    dec edx                                                     ; - first tested char
    If B$DownSearch = &TRUE
        mov ah B$edi | inc edi | mov ebx 1
    Else
        add edi edx | mov ah B$edi | dec edi | std | mov ebx 0-1; ebx > inc/dec edi in L4 loop
    End_If

    On B$CaseSearch = &FALSE, LowCase ah

    If D$NextSearchPos = 0
        mov esi D$SrcEditor.CurrentWritingPos
    Else
        mov esi D$NextSearchPos
        On esi > D$SrcEditor.SourceEnd, mov esi D$SrcEditor.CurrentWritingPos       ; case of massive block delete
    End_If

L2: cmp esi D$SrcEditor.SourceEnd | ja L8>>                               ; search for fitting first Char:
    cmp esi D$SrcEditor.SourceStart | jb L8>>
        lodsb | On B$CaseSearch = &FALSE, LowCase al
        cmp al ah | jne L2<

    ..If edx = 0                                                ; len = 1 > string found
        mov D$NextSearchPos esi
    ..Else
       mov ecx edx                                              ; first letter found:
       push eax, esi, edi
L4:      .If esi > D$SrcEditor.SourceEnd
             pop edi, esi, eax | jmp L8>>
         .Else_If esi < D$SrcEditor.SourceStart
             pop edi, esi, eax | jmp L8>>
         .Else
K0:          lodsb | mov ah al
             If B$SkipDashLines = &TRUE
                cmp ah '_' | je K0<
             End_If
K0:          mov al B$edi | add edi ebx
             If B$SkipDashLines = &TRUE
                cmp al '_' | je K0<
             End_If
             If B$CaseSearch = &FALSE
                LowCase ah
                LowCase al
             End_If
             If ah = al
                loop L4<
             Else
                 pop edi, esi, eax | jmp L2<<
             End_If
             mov D$NextSearchPos esi
         .End_If
L5:   pop edi, esi, eax
    ..End_If

    mov eax D$NextSearchPos                                 ; string found
    If B$DownSearch = &TRUE
        mov bl B$eax | dec eax | mov D$BlockEndTextPtr eax
        sub eax edx | mov D$SrcEditor.CurrentWritingPos eax | mov D$BlockStartTextPtr eax
        mov bh B$eax-1
    Else
        mov bl B$eax | inc eax | mov D$SrcEditor.CurrentWritingPos eax | mov D$BlockStartTextPtr eax
        mov D$NextSearchPos eax
        add eax edx | mov D$BlockEndTextPtr eax
        mov bh B$eax+1
    End_If

    .If B$WholeWordSearch = &TRUE
        mov al bl | call WordEdge
        If B$Edge = &TRUE
            mov al bh | call WordEdge
        End_If
        If B$Edge = &FALSE
            jmp L0<<
        End_If
    .End_If

    std | mov D$BlockInside &TRUE, D$SrcEditor.RightScroll 0
L6: lodsb | cmp al LF | ja L6<
        dec esi | mov ebx esi | add ebx 2                     ; for caret h. Pos. count
L6: lodsb | cmp al LF | ja L6<                              ; start printing 2 lines upper
        dec esi
L6: lodsb | cmp al LF | ja L6<
        add esi 2

    If esi >= D$SrcEditor.SourceStart
        mov D$SrcEditor.UpperLine esi
    Else
        move D$SrcEditor.UpperLine D$SrcEditor.SourceStart
    End_If

    call SetCaret SrcEditor, D$BlockEndtextPtr | jmp L9>

L8: cld
    If B$OnReplaceAll = &FALSE
        mov eax StringNotFound | call MessageBox            ; if not found
        mov B$StringFound &FALSE
    End_If
    mov D$NextSearchPos 0

L9: cld | On B$Disassembling = &FALSE, call AskForRedrawNow
ret


[ReplaceStart: ?]

StringReplace:
    mov B$ShiftBlockInside &FALSE

    .If D$BlockInside = &TRUE
        call ControlX
        mov ecx D$BlockEndTextPtr
        mov D$ReplaceStart ecx
        sub ecx D$BlockStartTextPtr | inc ecx
        dec D$SrcEditor.CaretRow | dec D$SrcEditor.PhysicalCaretRow
        mov esi ReplaceWithString
        While B$esi <> 0
            lodsb
            pushad
                movzx eax al | call InsertSource
            popad
            inc D$SrcEditor.CaretRow | inc D$SrcEditor.PhysicalCaretRow
            If al = LF
                mov D$SrcEditor.CaretRow 1
            End_If
        End_While
    .Else
       jmp StringSearch
    .End_If

    If B$DownSearch = &TRUE
        move D$NextSearchPos D$SrcEditor.CurrentWritingPos
    Else
        move D$NextSearchPos D$ReplaceStart
    End_If

    call AskForRedrawNow
ret


[AllDanger: "

  Are you sure you want 'replace all' ?

", 0  AllTitle: 'Danger:', 0]

[OnReplaceAll: SilentSearch: ?]

StringReplaceAll:
    call 'USER32.MessageBoxA' D$hwnd, AllDanger, AllTitle, &MB_ICONQUESTION+&MB_YESNO+&MB_SYSTEMMODAL

    ..If eax = &IDYES
        mov B$OnReplaceAll &TRUE

L0:     call RestoreRealSource
            call StringSearch
        call SetPartialEditionFromPos

        cmp D$BlockInside &TRUE | jne L9>

        call AskForRedrawNow
        call StringReplace

        jmp L0<

L9:     mov B$OnReplaceAll &FALSE
    ..End_If
ret

;StringReplaceAll:
    mov B$ShiftBlockInside &FALSE

    call 'USER32.MessageBoxA' D$hwnd, AllDanger, AllTitle,
                              &MB_ICONQUESTION+&MB_YESNO+&MB_SYSTEMMODAL

    ..If eax = &IDYES
        mov B$OnReplaceAll &TRUE
L0:     call RestoreRealSource
        call StringSearch | cmp D$BlockInside &TRUE | jne L9>
        call StringReplace
        call SetPartialEditionFromPos | jmp L0<

L9:     mov B$OnReplaceAll &FALSE
        call SetPartialEditionFromPos
    ..End_If
ret




































































