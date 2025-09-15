TITLE NewEquateResolver


____________________________________________________________________________________________
____________________________________________________________________________________________

;;
    Equate Resolver v 2.0
    
    Substitute nested equates by its values in the equate table to reduce compilation time
    and memory requirements.
    
    v 2.0 - Gustavo Trigueiros (guga) - 2.023
    
    v 1.0 - Nested Equate Resolver - Ludwig Haehne <wkx@gmx.li> 2.003/2.004
;;
____________________________________________________________________________________________
____________________________________________________________________________________________

;;
[ProcessedLimit:   D$ 0 #128]; ; address of the last resolved equate (in the iteration !)
;IsNested:         B$ ? ; equate contains nested equates and/or must be restored
[NumBrackets:      B$ ? ; number of bracket levels in expression
 UnpairedBrackets: B$ ? ; non-zero if brackets are unpaired
 UnknownSymbols:   B$ ? ; number of unresolved symbols (regs, macro emitted equates)
 ErrorText:        D$ ?]; points at the appropriate error text in case of resolving problems

; pExpressionA = pInputExpression
; pExpressionB = pOutputExpression

; Displacement of a ResolverFlags structure (3 dwords)
[ResolverFlags.NumBracketsDis 0         ; number of bracket levels in expression
 ResolverFlags.UnpairedBracketsDis 4    ; non-zero if brackets are unpaired
 ResolverFlags.UnknownSymbolsDis 8      ; number of unresolved symbols (regs, macro emitted equates)
]
[ListMarker: D$ 0 #1000]
[ReentryCount: D$ 0]
;;


;;
; Check if the referenced equate corresponds to an already listed equate in the
; nesting hierarchy.
; Return address is at [esp], therefore we scan from [esp+4] -> [esp+x]=0

Proc CheckCyclicDependency2:
    Arguments @pFindTxtAddress, @pTest, @hEquatList, @hEquateListSize
    Uses ecx, edi

    ;mov eax D@hEquatList | mov edi D$eax
    ;mov ecx D@pTest
    mov esi D@pFindTxtAddress
    mov edi D@pTest
    mov eax 0;1
    While D$edi+eax*4 <> 0 ; ProcessedLimit
        If esi = D$edi+eax*4 ; ProcessedLimit
            call CheckCyclicDependencyError
        End_If
        inc eax
    End_While

EndP

Proc CheckCyclicDependencyError:

  ; highlight first equate in the cycle

    mov edx D$esp+eax*4, edi edx
    mov ecx 0-1, al EOI
    repne scasb
    mov ebx 0-2 | sub ebx ecx
    ;call InternSearch
    call InternSearch edx, ebx, D$CodeSource, D$SourceLen
    mov D$ErrorText CyclicDependancy
    mov eax D$ErrorText
    mov B$ErrorLevel 13 ; TODO assign meaningful error level
    jmp OutOnError

EndP
;;


; Solve expressions inside an equate and replace with the compressed string.
; All registers must be preserved for the calling routine.
;   edx -> Start of expression
;   edi -> End of expression
;   ebx -> Number of bracket pairs '(...)'
;   (1+((2 shl 3)*0010011))
;   ^                      ^
;  edx     ebx=3          edi

;;
Proc MergeEquate2:
    Arguments @ExpressionStart, @ExpressionEnd, @NumBrackets, @pInputExpression, @pOutputExpression
    Uses ecx, edx, esi, edi

    mov edx D@ExpressionStart
    mov edi D@ExpressionEnd

    inc edx
    mov D$StartOfSourceExpression edx
    mov D$StartOfDestinationExpression edi
    mov esi edi
    call ComputeExpression esi, D$StartOfSourceExpression, D@NumBrackets, D@pInputExpression, D@pOutputExpression
    mov ecx eax | dec ecx
    mov eax D@pInputExpression | mov esi D$eax

    mov edi D@ExpressionStart

    call 'RosMem.FastMemcpy' edi, esi, ecx
    mov B$edi+ecx 0
    mov eax ecx

EndP

;;
________________________________________________________________________________________________________________________________________________

;;
Proc EquateExpressionFinder:
    Arguments @ExpressionStart, @ExpressioSize, @hEquateList, @hEquateListSize
    Local @NumBrackets, @UnpairedBrackets, @UnknownSymbols, @ExpressionEnd
    Uses edx, edi

    mov D@NumBrackets 0
    mov D@UnpairedBrackets 0
    mov D@UnknownSymbols 0

    ;mov edi D@pResolverFlags
    mov edx D@ExpressionStart | mov eax edx | add eax D@ExpressioSize | mov D@ExpressionEnd eax
    ; This is done here to keep the unfold loop simple.
    mov eax 0
    While edx < D@ExpressionEnd
        mov al B$edx
        If al = openSign
            inc D@NumBrackets;D$edi+ResolverFlags.NumBracketsDis;B$NumBrackets
            inc D@UnpairedBrackets;D$edi+ResolverFlags.UnpairedBracketsDis;B$UnpairedBrackets
        Else_If al = closeSign
            dec D@UnpairedBrackets;D$edi+ResolverFlags.UnpairedBracketsDis;B$UnpairedBrackets
        Else_If_And al > '9', ah < LowSigns
            inc D@UnknownSymbols;D$edi+ResolverFlags.UnknownSymbolsDis;B$UnknownSymbols
            call GetFromQwordCheckSum edx, D@hEquateList, D@hEquateListSize, CheckSumsRecords
            call GetFullStatementlenght edx | add edx eax
        End_If
        mov ah al
        inc edx
    End_While

    ; Merge expressions if brackets were found and it is a valid statement
    If_And D@NumBrackets <> 0, D@UnpairedBrackets = 0, D@UnknownSymbols = 0
        ;call MergeEquate2 D@ExpressionStart, D@ExpressionEnd, D$NumBrackets, D@pInputExpression, D@pOutputExpression
        ;call MergeEquate2 D@ExpressionStart, D@ExpressionEnd, D@NumBrackets, D@pInputExpression, D@pOutputExpression
        ;mov edx D@pIsNested | mov D$edx &TRUE
        xor eax eax ; numbers+equates
    Else
        mov eax 1 ; numbers only
    End_If

EndP
;;


;;

[EQUATE_TYPE_BRACKET_EXPRESSION_MIXED 10] ; NUmbers + Equates in expression, with brackets. Ex:[TEST2 (TEST+456)] ; IsBracket=TRUE, IsExpression = TRUE, IsSymbol =  TRUE, IsNumber = TRUE
[EQUATE_TYPE_BRACKET_EXPRESSION_NUMBER 6] ; Only Numbers in expression, with brackets. Ex:[TEST2 (1*(2+5)] IsBracket=TRUE, IsExpression = TRUE, IsSymbol =  FALSE, IsNumber = TRUE
[EQUATE_TYPE_BRACKET_EXPRESSION_EQUATE 8] ; Only Equates in expression, with brackets. Ex:[TEST2 (TEST+TEST3)] ; IsBracket=TRUE, IsExpression = TRUE, IsSymbol =  TRUE, IsNumber = FALSE

[DETOUR_PAGE_EXECUTE_ALL (&PAGE_EXECUTE__&PAGE_EXECUTE_READ__&PAGE_EXECUTE_READWRITE__&PAGE_EXECUTE_WRITECOPY)]
[DETOUR_PAGE_NO_EXECUTE_ALL (&PAGE_NOACCESS__&PAGE_READONLY__&PAGE_READWRITE__&PAGE_WRITECOPY)]
[DETOUR_PAGE_ATTRIBUTES <(not (DETOUR_PAGE_EXECUTE_ALL+DETOUR_PAGE_NO_EXECUTE_ALL))>]
;;

________________________________________________________________________________________________________________________________________________

;;
Proc CheckCyclicDependency3:
    Arguments @StartAddress, @hCurEquate, @hEquateList, @hEquateListSize, @IsIndirectPointer
    Uses esi, edx, ecx, ebx

    .Do
    mov esi D@hCurEquate
    call GetFullStatementlenghtEx esi, EOI | add esi eax | inc esi ; bypass EOI
    mov edx D$esi+EquateListItem.DataPtrDis
    If edx = D@StartAddress
        mov eax EQUATE_TYPE_EXPRESSION_ERROR3 ; error. loop ciclic. Ex: [Guga Guga]
        ExitP
    End_If

    While B$edx = openSign
        inc edx
    End_While

    .If_And B$edx >= '0', B$edx <= '9'
        mov esi D@IsIndirectPointer | mov D$esi edx
        ExitP
    .Else_If B$edx > '9'
        mov eax D$esi+EquateListItem.DataSizeDis
        lea ecx D$edx+eax | mov bl B$ecx | mov B$ecx 0
        call GetFromQwordCheckSum edx, D@hEquateList, D@hEquateListSize, CheckSumsRecords
        mov B$ecx bl
        mov D@hCurEquate eax
        ;call CheckCyclicDependency3 D@StartAddress, eax
    .Else
        mov esi D@IsIndirectPointer | mov D$esi 0
        ExitP
    .End_If

    While B$edx = openSign
        inc edx
    End_While

    .Loop_Until eax = 0;B$edx < '9'
    mov esi D@IsIndirectPointer | mov D$esi 0
ExitP
    .While B$edx > '9'

        If edx = D@StartAddress
            mov eax EQUATE_TYPE_EXPRESSION_ERROR3 ; error. loop ciclic. Ex: [Guga Guga]
            ExitP
        End_If
        mov eax D$esi+EquateListItem.DataSizeDis
        ;lea ecx D$edx+eax
        ;mov bl B$ecx | mov B$ecx 0
        lea ecx D$edx+eax | mov bl B$ecx | mov B$ecx 0

    .End_While

EndP
;;








































































