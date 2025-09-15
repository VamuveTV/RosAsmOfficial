TITLE ErrorNew

;;
    DisplayError    ViewCookedError2
    Error6New
;;

____________________________________________________________________________________________
;;
    mov D$ErrorMessagePtr eax

    mov B$CompileErrorHappend &TRUE, D$NextSearchPos 0

    On B$WeAreChecking = &TRUE, ret
    On D$WeAreUnfolding = &TRUE, jmp UnfoldingError
   ; Error in the second part of the Encode-DecodeBox 'B$Errorlevel 7'
    ;On B$Errorlevel = 7,  jmp EncodeError
    .If B$Errorlevel = 7
        If B$WeAreInTheCodeBox = &TRUE
            jmp EncodeBoxError
        Else
            jmp EncodeError
        End_If
    .End_If
    On B$WeAreInTheCodeBox = &TRUE, jmp EncodeBoxError
;;
[ERR_WE_ARE_CHECKING    1];00__0000_0001]
[ERR_WE_ARE_UNFOLDING   2];00__0000_0010]
[ERR_WE_ARE_IN_CODEBOX  3];00__0000_0100]
;[ERR_IS_COOKED_MSG      4];00__1000_0000]

Proc DisplayError:
    Arguments @InputErrContent, @OutputMessage, @ErrorLevel, @IsCooked, @ErrorType
    Structure @DecodedMsg 256, @DecodedMsg.DataDis 0
    Uses ecx, edx

    On D@ErrorLevel = ERR_WE_ARE_CHECKING, ExitP

    ;mov eax D@ErrorLevelType
    If D@IsCooked <> 0;.Test_If eax ERR_IS_COOKED_MSG
        call 'Rosmem.ZeroMemory' D@DecodedMsg, 256
        call ViewCookedError2 D@InputErrContent, D@DecodedMsg, 256
    End_If

    ..If D@ErrorType = ERR_WE_ARE_UNFOLDING
        ;call UnfoldingError
        call 'USER32.MessageBoxA' &NULL, D@DecodedMsg, {B$ "Unfold Macro error", 0}, &MB_OK__&MB_ICONWARNING__&MB_SYSTEMMODAL
    ..Else_If_Or D@ErrorType = ERR_WE_ARE_IN_CODEBOX, D@ErrorLevel = 7 ; Error in the second part of the Encode-DecodeBox 'B$Errorlevel 7'
        ;call EncodeBoxError
        call ErrorMessageBox 0, D@OutputMessage;@DecodedMsg
    ..Else_If D@ErrorLevel = 0
        call Error0        ; open text error in 'SourceCleaner'
    ..Else_If D@ErrorLevel = 1
        call Error1        ; error inside square bracket
    ..Else_If D@ErrorLevel = 2
        call Error2        ; error in statements
    ..Else_If D@ErrorLevel = 3
        call Error3        ; error inside     ;;;;;;;;;;;;StoreDatas
    ..Else_If D@ErrorLevel = 4
        call Error4        ; error in DLL name ; mov B$Errorlevel 1
    ..Else_If D@ErrorLevel = 5
        call Error5        ; error in api name  ; mov B$Errorlevel 5
    ..Else_If D@ErrorLevel = 6
        ;call Error6
        ; error in the form of api call
        call Error6New D@InputErrContent
    ..Else_If D@ErrorLevel = 8
        call Error8        ; error in Win Equate Name
    ..Else_If D@ErrorLevel = 11
        call Error11      ; error in ClASSes
    ..Else
        ; Error9 (or none) falls there:
        ; call AskForRedrawNow ; we can do it later on return
        If D@IsCooked <> 0
            call ErrorMessageBox CookedErrorMessage, D@OutputMessage;$ErrorMessagePtr
        Else
            call ErrorMessageBox 0, D@OutputMessage;$ErrorMessagePtr
        End_If
        ; call ReleaseAsmTables can do later
    ..End_If

EndP
____________________________________________________________________________________________

;[CookedErrorMessage: ? #20] [EndOfCookedErrorMessage: ? ?]

;;
  This shows the internal Source of error. Can't work actually as i don't know how to
  to make sure that esi points to something inside the Assembler Tables Memory, and i
  don't find any function that would say if the pointer is valid or not. Nothing like
  'ReadProcessmemory' in the Debugger. There is 'KERNEL32.SetErrorMode', but i don't
  know if it works or not for x86, and what Message is suppose to be sent back.
  
  Would probably require SEH...
;;

Proc ViewCookedError2:
    Arguments @pContent, @pOutPutTxt, @TxtSize
    Uses esi, edi, ecx

    mov esi D@pContent
    mov edi D@pOutPutTxt

    While B$esi > EOI
        dec esi
    End_While
    inc esi

    mov ecx D@TxtSize

    .Do
        .If B$esi = TextSign
            movsb | mov B$edi-1 '"'
        .Else_If B$esi = numSign
            movsb | mov B$edi-1 '#'
        .Else_If B$esi = CommaSign
            movsb | mov B$edi-1 ','
        .Else_If B$esi = OpenVirtual
            movsb | mov B$edi-1 '{'
        .Else_If B$esi = CloseVirtual
            movsb | mov B$edi-1 '}'
        .Else_If B$esi = Openbracket
            movsb | mov B$edi-1 '['
        .Else_If B$esi = Closebracket
            movsb | mov B$edi-1 ']'
        .Else_If B$esi = memMarker
            movsb | mov B$edi-1 '$'
        .Else_If B$esi = colonSign
            movsb | mov B$edi-1 ':'
        .Else_If B$esi = openSign
            movsb | mov B$edi-1 '('
        .Else_If B$esi = closeSign
            movsb | mov B$edi-1 ')'
        .Else_If B$esi = addSign
            movsb | mov B$edi-1 '+'
        .Else_If B$esi = subSign
            movsb | mov B$edi-1 '-'
        .Else_If B$esi = mulSign
            movsb | mov B$edi-1 '*'
        .Else_If B$esi = divSign
            movsb | mov B$edi-1 '/'
        .Else_If B$esi = expSign
            movsb | mov B$edi-1 '^'
        .Else_If B$esi = Space
            movsb | mov B$edi-1 ' '
        .Else_If B$esi = EOI
            mov B$edi 0 | ExitP
        .Else_If B$esi = meEOI
            movsb | mov B$edi-1 '|'
        .Else_If B$esi = 0
            mov B$edi 0 | ExitP
        .Else
            movsb
        .End_If

        dec ecx
    .Loop_Until ecx = 0

    mov B$edi 0

EndP

____________________________________________________________________________________________________________

; for bad api call formulation:

Proc Error6New:
    Arguments @InputString
    Uses esi, edi, ecx
    ;push esi
    mov B$CompileErrorHappend &TRUE

;L9: ;pushad
      ;call 'USER32.MessageBoxA' D$hwnd, esi, eax, &MB_SYSTEMMODAL
    ;  call ErrorMessageBox esi, D$ErrorMessagePtr
    ;popad

;    mov esi D@InputString

    mov edi SearchString
    mov B$DownSearch &TRUE
    mov B$WholeWordSearch &FALSE
    move D$SrcEditor.CurrentWritingPos D$SrcEditor.SourceStart
;    mov ecx 0

;L0: inc ecx | lodsb | stosb | cmp al 0 | jne L0<
;    dec ecx | mov D$LenOfSearchedString ecx

    C_call 'FastCRT.FormatStr' edi, {'%s' 0}, D@InputString
    ;add edi eax
    mov D$LenOfSearchedString eax

    call StringSearchNew SearchString

    call AskForRedrawNow

    ;pop esi
    mov esi D@InputString

    call ErrorMessageBox esi, D$ErrorMessagePtr

    call ReleaseAsmTables

EndP

____________________________________________________________________________________________________________





















































































