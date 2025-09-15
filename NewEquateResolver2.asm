TITLE NewEquateResolver2


____________________________________________________________________________________________
____________________________________________________________________________________________

;;
    Equate Resolver v 2.0
    
    Substitute nested equates by its values in the equate table to reduce compilation time
    and memory requirements.
    
    v 2.0 - Gustavo Trigueiros (guga) - 2.023
    
    v 1.0 - Nested Equate Resolver - Ludwig Haehne <wkx@gmx.li> 2.003/2.004
;;

;;
    ResolveEquates3     EquatesCounter  EquateExpressionType
;;
____________________________________________________________________________________________
____________________________________________________________________________________________

Proc ResolveEquates3:
    Arguments @pEquateList, @pEquateListSize, @pMacroData, @pMacroDataSize
    Local @hEquateListSize, @hEquateList, @EquateItemCount, @TmpMacroData, @pMaxContextSize,
          @pInputExpression, @pOutputExpression, @NewMacroData, @TmpArray, @RemainderArray, @RemainderCnt,
          @MaxExpressionSize, @pLastOutput, @TmpExpression3, @TmpVar
    Uses ecx, esi, edi, edx

    mov eax D@pEquateList | mov esi D$eax | mov D@hEquateList esi
    mov eax D@pEquateListSize | mov ecx D$eax | mov D@hEquateListSize ecx
    On ecx = 0, ExitP

    lea eax D@pMaxContextSize
    call EquatesCounter D@hEquateList, D@hEquateListSize, eax
    mov D@EquateItemCount eax ; the total amount of equate structurues

    ; create the buffers for compute the expressions if existent
    mov ecx D@pMaxContextSize | shl ecx 2 | mov D@MaxExpressionSize ecx
    lea eax D@TmpMacroData | mov D$eax 0
    call 'RosMem.VMemAlloc' eax, ecx
    mov D@pInputExpression eax

    lea eax D@TmpMacroData | mov D$eax 0
    call 'RosMem.VMemAlloc' eax, ecx
    mov D@pOutputExpression eax

    lea eax D@TmpVar | mov D$eax 0
    call 'RosMem.VMemAlloc' eax, ecx
    mov D@TmpExpression3 eax

    ; create the buffer to store the string data to be placed in EquateListItem.DataPtr
    mov eax D@pMacroDataSize | mov ecx D$eax
    lea eax D@TmpMacroData | mov D$eax 0
    call 'RosMem.VMemAlloc' eax, ecx
    mov edi eax | mov D@NewMacroData eax

    ; create a buffer t hold a array of reminer itens. For that we will create a array large enough to hold it.
    ; Therefore with the same size as EquateItemCount
    mov ecx D@EquateItemCount | shl ecx 2
    lea eax D@TmpArray | mov D$eax 0
    call 'RosMem.VMemAlloc' eax, ecx
    mov D@RemainderArray eax


;    lea ebx D@RemainderArray
    lea edx D@pLastOutput
    lea eax D@pInputExpression
    lea ecx D@pOutputExpression
    call FillSimpleEquateList D@hEquateList, edi, D@EquateItemCount, eax, ecx, D@hEquateListSize, D@RemainderArray, edx
    If eax = 0
        ;call ShowDevelopmentMessage { B$ "GUga", 0}

;        call ShowEquateResolved D@hEquateList, D@EquateItemCount, D@MaxExpressionSize ; for developments
        ; release the allocated memory for the expressions
        call 'RosMem.VMemFree' D@pInputExpression
        call 'RosMem.VMemFree' D@pOutputExpression
        call 'RosMem.VMemFree' D@TmpExpression3
        call 'RosMem.VMemFree' D@RemainderArray
        ExitP
    End_If
    mov D@RemainderCnt eax

    ; Now we need to find EQUATE_TYPE_EXPRESSION_EQUATE, EQUATE_TYPE_BRACKET_EXPRESSION_EQUATE, EQUATE_TYPE_BRACKET_MIXED, EQUATE_TYPE_BRACKET_EXPRESSION_MIXED
    lea ebx D@TmpExpression3
    lea edx D@pOutputExpression
    lea ecx D@MaxExpressionSize
    lea eax D@pInputExpression
    call FillExpressions D@hEquateList, D@hEquateListSize, D@pLastOutput, D@RemainderArray, D@RemainderCnt, eax, edx, ebx, ecx; D@pOutputExpression


    ; release the allocated memory for the expressions
    call 'RosMem.VMemFree' D@pInputExpression
    call 'RosMem.VMemFree' D@pOutputExpression
    call 'RosMem.VMemFree' D@TmpExpression3
    call 'RosMem.VMemFree' D@RemainderArray

;ShowTypes ViewCookedError
;    call ShowEquateResolved D@hEquateList, D@EquateItemCount, D@MaxExpressionSize ; for developments
    ;call ShowDevelopmentMessage { B$ "GUga", 0}


EndP
________________________________________________________________________________________________________________________________________________

Proc FillExpressions:
    Arguments @hEquateList, @hEquateListSize, @Output, @RemainderArray, @RemainderItemCount, @pTmpOutput1, @pTmpExpression1, @pTmpExpression2, @pTmpOutputSize
    Local @iCount, @RestoreByte, @DataSize, @iCounter
    Uses esi, edi, ecx, edx, ebx

    mov esi D@RemainderArray
    mov edi D@Output
    mov ecx D@RemainderItemCount | mov D@iCounter ecx
    ;xor ecx ecx
    ..Do
        xor ecx ecx
        .Do
            ...If D$esi+ecx*4 <> 0
                mov ebx D$esi+ecx*4
;            mov edx D$ebx+EquateListItem.DataPtrDis
                mov eax D$ebx+EquateListItem.DataSizeDis | mov D@DataSize eax
                movzx eax B$ebx+EquateListItem.DoneFlagDis
                ..If eax <> 0
                    call GetExpression D$ebx+EquateListItem.DataPtrDis, D$ebx+EquateListItem.DataSizeDis, D@pTmpOutput1, D@pTmpOutputSize, D@hEquateList, D@hEquateListSize
                    .If eax = 0
                        mov eax D@pTmpOutput1
                        mov edx D@pTmpOutputSize
                        call EquateResolver_FinishUnfold2 D$eax, D$edx, D@pTmpExpression1, D@pTmpExpression2
                        ; need a error case here if eax = 0
                        If eax <> 0
                            mov edx eax
                            mov eax D@pTmpExpression1
                            call 'RosMem.FastMemcpy' edi, D$eax, edx
                            mov D$ebx+EquateListItem.DataPtrDis edi
                            mov D$ebx+EquateListItem.DataSizeDis edx
                            mov B$ebx+EquateListItem.DoneFlagDis 0
                            add edi edx
                            mov D$esi+ecx*4 0  ; all is good, we no longer need to check here
                            dec D@iCounter
                        End_If
                    .Else
                        mov eax D@pTmpOutputSize | mov edx D$eax
                        mov eax D@pTmpOutput1 | mov edi D$eax
                        mov D$ebx+EquateListItem.DataPtrDis edi
                        mov D$ebx+EquateListItem.DataSizeDis edx
                        add edi edx | mov D$eax edi
                    .End_If
                ..End_If
            ...End_If
            inc ecx
        .Loop_Until ecx => D@RemainderItemCount

    ..Loop_Until D@iCounter = 0

EndP

Proc GetExpression:
    Arguments @pInputData, @MaxDataSize, @pTmpOutput, @pTmpOutputSize, @hEquateList, @hEquateListSize
    Local @FindNextEquate, @OriginalSize, @ExpressionEnd, @StartPtr
    Uses esi, edi, edx, ecx

    mov D@FindNextEquate 0
    mov esi D@pInputData
    mov eax esi | add eax D@MaxDataSize | mov D@ExpressionEnd eax
    mov eax D@pTmpOutput | mov edi D$eax | mov D@StartPtr edi

    ..Do
    ...If B$esi < TextSign
        movsb
        If_And W$esi = 'NO', B$esi+2 = 'T', B$esi+3 = space
            movsw | movsb
        End_If
    ...Else_If_And B$esi >= '0', B$esi <= '9'

        Do
            movsb
            If esi >= D@ExpressionEnd
                jmp L1>
            End_If
        Loop_Until B$esi <= TextSign
        L1:

    ...Else_If B$esi = TextSign
        call CopyStatementText esi, edi | add esi eax | add edi eax
    ...Else_If_And B$esi-1 = space, W$esi = 'OR', B$esi+2 = space
        movsw
    ...Else_If_And B$esi-1 = space, W$esi = 'XO', B$esi+2 = 'R', B$esi+3 = space
        movsw | movsb
    ...Else_If_And B$esi-1 = space, B$esi = 'S', W$esi+1 = 'HL', B$esi+3 = space
        movsw | movsb
    ...Else_If_And B$esi-1 = space, B$esi = 'S', W$esi+1 = 'HR', B$esi+3 = space
        movsw | movsb
    ...Else_If_And B$esi-1 = space, W$esi = 'AN', B$esi+2 = 'D', B$esi+3 = space
        movsw | movsb
    ...Else ; B$esi > '9'
        ;call GetFullStatementlenghtEx esi, EOI | mov D@OriginalSize eax
        call GetFullStatementlenght esi | mov D@OriginalSize eax
        call GetFromQwordCheckSum esi, D@hEquateList, D@hEquateListSize, CheckSumsRecords
        .If eax <> 0
            mov edx eax
            ;call GetFullStatementlenghtEx edx, EOI | add edx eax | inc edx
            add edx D@OriginalSize | inc edx
            mov ecx D$edx+EquateListItem.DataSizeDis
            On B$edx+EquateListItem.DoneFlagDis <> 0, inc D@FindNextEquate
;            mov eax D$edx+EquateListItem.DataPtrDis
            mov B$edi openSign | inc edi
                call 'RosMem.FastMemcpy' edi, D$edx+EquateListItem.DataPtrDis, ecx | add esi D@OriginalSize | add edi ecx
                ;call CopyStatementText D$edx+EquateListItem.DataPtrDis, edi | add esi D@OriginalSize | add edi eax
            mov B$edi closeSign | inc edi
        .Else
            movsb
        .End_If
    ...End_If

    ..Loop_Until esi >= D@ExpressionEnd

    mov eax edi | sub eax D@StartPtr
    mov edi D@pTmpOutputSize | mov D$edi eax
    xor eax eax
    If D@FindNextEquate <> &FALSE ; If this flag is bigger then 0, it means we stil need to retrieve the values of the equates inside the expression
        mov eax &TRUE
    End_If


EndP

Proc FillSimpleExpression:
    Arguments @hEquateList, @hEquateListSize, @Output, @ItemCount, @pInputExpression, @pOutputExpression
    Local @iCount, @RestoreByte
    Uses esi, edi, ecx, edx, ebx


    mov esi D@hEquateList | add esi Size_Of_EquateListStart ; bypass header
    mov edi D@Output
    mov eax D@ItemCount | mov D@iCount eax

    mov ecx D@ItemCount
    .Do

        call GetFullStatementlenghtEx esi, EOI | add esi eax | inc esi ; bypass EOI
        ..If B$esi+EquateListItem.DoneFlagDis = EQUATE_TYPE_EXPRESSION
            mov ebx D$esi+EquateListItem.DataPtrDis
            call GetFullStatementlenghtEx ebx, EOI | add ebx eax | inc ebx ; bypass EOI
            .If B$ebx+EquateListItem.DoneFlagDis <> 0
                mov eax D$ebx+EquateListItem.DataPtrDis
                call GetInternalSimpleExpression eax, D@hEquateList, D@hEquateListSize
                If eax <> 0
                    mov B$esi+EquateListItem.DoneFlagDis 0
                    mov edx eax
                    mov eax D$edx+EquateListItem.DataPtrDis | mov D$esi+EquateListItem.DataPtrDis eax
                    mov eax D$edx+EquateListItem.DataSizeDis | mov D$esi+EquateListItem.DataSizeDis eax
                End_If
            .Else
                mov B$esi+EquateListItem.DoneFlagDis 0
                mov eax D$ebx+EquateListItem.DataPtrDis | mov D$esi+EquateListItem.DataPtrDis eax
                mov eax D$ebx+EquateListItem.DataSizeDis | mov D$esi+EquateListItem.DataSizeDis eax
            .End_If
;;
            mov eax D$esi+EquateListItem.DataPtrDis
            If eax <> 0
                call GetInternalSimpleExpression eax, D@hEquateList, D@hEquateListSize
            End_if
;;
        ..Else_If B$esi+EquateListItem.DoneFlagDis = EQUATE_TYPE_BRACKET_EXPRESSION
            mov ebx D$esi+EquateListItem.DataPtrDis
            call GetFullStatementlenghtEx ebx, EOI | add ebx eax | inc ebx ; bypass EOI
            .If B$ebx+EquateListItem.DoneFlagDis <> 0
                mov eax D$ebx+EquateListItem.DataPtrDis
                call GetInternalSimpleExpression eax, D@hEquateList, D@hEquateListSize
                If eax <> 0
                    mov B$esi+EquateListItem.DoneFlagDis 0
                    mov edx eax
                    mov eax D$edx+EquateListItem.DataPtrDis | mov D$esi+EquateListItem.DataPtrDis eax
                    mov eax D$edx+EquateListItem.DataSizeDis | mov D$esi+EquateListItem.DataSizeDis eax
                End_If
            .Else
                mov B$esi+EquateListItem.DoneFlagDis 0
                mov eax D$ebx+EquateListItem.DataPtrDis | mov D$esi+EquateListItem.DataPtrDis eax
                mov eax D$ebx+EquateListItem.DataSizeDis | mov D$esi+EquateListItem.DataSizeDis eax
            .End_If
        ..End_If
        add esi Size_Of_EquateListItem
        dec ecx
    .Loop_Until ecx = 0

EndP
________________________________________________________________________________________________________________________________________________

; On sucess, returns the pointer to EquateListItem where the data was found. Or return 0 on failure
Proc GetInternalSimpleExpression:
    Arguments @pEquateLstDataPr, @hEquateList, @hEquateListSize;, @DataSize
    Uses esi

    mov esi D@pEquateLstDataPr; | add esi Size_Of_EquateListStart ; bypass header
    ;add esi D@DataSize
    call GetFullStatementlenghtEx esi, EOI | add esi eax | inc esi ; bypass EOI

    .If B$esi+EquateListItem.DoneFlagDis = EQUATE_TYPE_EXPRESSION
        mov eax D$esi+EquateListItem.DataPtrDis
        call GetFromQwordCheckSum eax, D@hEquateList, D@hEquateListSize, CheckSumsRecords
        If eax <> 0
            call GetInternalSimpleExpression eax, D@hEquateList, D@hEquateListSize
        End_If
    .Else_If B$esi+EquateListItem.DoneFlagDis = EQUATE_TYPE_BRACKET_EXPRESSION
        mov eax D$esi+EquateListItem.DataPtrDis | inc eax
        call GetFromQwordCheckSum eax, D@hEquateList, D@hEquateListSize, CheckSumsRecords
        If eax <> 0
            call GetInternalSimpleExpression eax, D@hEquateList, D@hEquateListSize
        End_If
    .Else_If B$esi+EquateListItem.DoneFlagDis = 0
        ;lea eax D$esi+EquateListItem.DataPtrDis
        mov eax esi
    .Else
        xor eax eax
    .End_If


EndP
________________________________________________________________________________________________________________________________________________

; see EquateResolver_FinishUnfold and ComputeExpression
[EQUATE_TYPE_NUMBER 1] ; Number only , no brackets, no expressions. Ex: [TEST 1235]
[EQUATE_TYPE_BRACKET_NUMBER 2] ; Number in between brackets, no expressions. Ex: [TEST (1235)]
[EQUATE_TYPE_EXPRESSION 3] ; Named equate only. No brackets, no expressions. Ex: [TEST2 TEST]
[EQUATE_TYPE_BRACKET_EXPRESSION 4] ; Named equate only in between brackets, no expressions. Ex: [TEST2 (TEST)]
[EQUATE_TYPE_EXPRESSION_NUMBER 5] ; Only Numbers in expression, no brackets. Ex:[TEST2 1+2+5]
[EQUATE_TYPE_BRACKET_EXPRESSION_NUMBER 6] ; Only Numbers in expression, with brackets. Ex:[TEST2 (1*(2+5)]
[EQUATE_TYPE_EXPRESSION_EQUATE 7] ; Only Equates in expression, no brackets. Ex:[TEST2 TEST+TEST3]
[EQUATE_TYPE_BRACKET_EXPRESSION_EQUATE 8] ; Only Equates in expression, with brackets. Ex:[TEST2 (TEST+TEST3)]
[EQUATE_TYPE_BRACKET_MIXED 9] ; NUmbers + Equates in expression, without brackets. Ex:[TEST2 TEST+456]
[EQUATE_TYPE_BRACKET_EXPRESSION_MIXED 10] ; NUmbers + Equates in expression, with brackets. Ex:[TEST2 (TEST+456)]

[EQUATE_TYPE_EXPRESSION_ERROR 11] ; Error in expression , it contains only tokens. Ex: [TEST shr + ]
[EQUATE_TYPE_EXPRESSION_ERROR2 12] ; Error in expression , it contains only tokens. Ex: [TEST (shr + )]
[EQUATE_TYPE_EXPRESSION_ERROR3 13] ; Cyclic redundant error. Ex: [TEST TEST]
[EQUATE_TYPE_EXPRESSION_ERROR4 14] ; error in not operation
[EQUATE_TYPE_EXPRESSION_ERROR5 15] ; uNKNOWN SYMBOL ERROR

;;

    This function covers the major cases regarding equates. 
    
    Specially designed to find indirect pointers in simple expresions such as EQUATE_TYPE_EXPRESSION or EQUATE_TYPE_BRACKET_EXPRESSION
    The EQUATE_TYPE_BRACKET_EXPRESSION expressions (Ex: [TEST2 (TEST5)]) will be trnansformed onto EQUATE_TYPE_EXPRESSION
    Then the final goal is to transform all indirect simple pointers EQUATE_TYPE_EXPRESSION onto the pointers to the final values EQUATE_TYPE_NUMBER or EQUATE_TYPE_BRACKET_NUMBER

Cyclic dependeni error cases

a)
[mov | mov #1 #2 | #+2]
[Guga Guga]
Main:

    mov esi Guga

b) force a infinite loop here
[mov | mov #1 #2 | #+2]
[Guga Guga5]
[Guga2 Guga]
[Guga3 Guga2]
[Guga4 Guga3]
[Guga5 Guga4]

Main:

    mov esi Guga

c) force a infinite loop here
[mov | mov #1 #2 | #+2]
[Guga Guga5]
[Guga2 Guga4]
[Guga3 Guga2]
[Guga4 Guga3]
[Guga5 Guga4]

Main:

    mov esi Guga

d)

[TEST2 (TEST5)]
[TEST 1235]
[TEST4 TEST3]
[TEST3 (TEST5)]
[TEST5 (TEST)]

Main:

ret

e)
[TEST2 TEST5]
[TEST 1235]
[TEST4 TEST3]
[TEST3 (TEST5)]
[TEST5 (TEST)]

Main:

ret

f)
[TEST2 (TEST)+456]
[TEST 1235]
Main:

ret
;;

Proc EquatesCounter:
    Arguments @hEquateList, @hEquateListSize, @pMaxContextSize
    Local @IsIndirectPointer, @iCounter, @IndirectPointerSize, @RestorePointer, @OldPointerSize, @StartItemStruct,
          @StartEquateStruct, @OldPointer2, @IsInfiniteLoop, @OldPointer, @MaxContentSize, @ExpressionSize
    Uses esi, ecx, edx, ebx, edi

    mov D@IsIndirectPointer 0
    mov D@MaxContentSize 0
    mov esi D@hEquateList
    add esi Size_Of_EquateListStart ; bypass header
    mov D@iCounter 0
    .Do

        mov D@StartEquateStruct esi
        call GetFullStatementlenghtEx esi, EOI | add esi eax | inc esi ; bypass EOI
        mov edx D$esi+EquateListItem.DataPtrDis | mov D@StartItemStruct esi
        mov eax D$esi+EquateListItem.DataSizeDis; | add D@FinalSize eax
        If eax > D@MaxContentSize
             mov D@MaxContentSize eax
        End_If

        ...If_And B$edx >= '0', B$edx <= '9'
            lea ecx D@IndirectPointerSize
            lea eax D@IsIndirectPointer
;            inc D@NumberCounter ; check if this is a single number, a expression using only numbers or mixed expression (numbers+equates)
            call EquateExpressionType edx, D$esi+EquateListItem.DataSizeDis, D@hEquateList, D@hEquateListSize, eax, ecx
            mov B$esi+EquateListItem.DoneFlagDis al
        ...Else_If B$edx = TextSign ; tex signt won´ be used, it will be copy anyway on the ongoing function
;            inc D@TextSigns
        ...Else_If B$edx = openSign
            lea ecx D@IndirectPointerSize
            lea eax D@IsIndirectPointer
            ;inc D@OpenSign
            call EquateExpressionType edx, D$esi+EquateListItem.DataSizeDis, D@hEquateList, D@hEquateListSize, eax, ecx
            mov B$esi+EquateListItem.DoneFlagDis al
            If al = EQUATE_TYPE_BRACKET_EXPRESSION
                mov eax D$esi+EquateListItem.DataSizeDis ; (Guga) = 6
                ;inc edx
                lea ecx D$edx+eax-1 | mov bl B$ecx | mov B$ecx 0 | mov D@RestorePointer ecx
                mov ecx D$esi+EquateListItem.DataSizeDis | sub ecx 2 | mov D@ExpressionSize ecx ; subtract 2 due to the ( and ) chars
                inc edx
                jmp L2>
            End_If
        ...Else_If B$edx <= LowSigns
            lea ecx D@IndirectPointerSize
            lea eax D@IsIndirectPointer
            ;inc D@LowSigns
            call EquateExpressionType edx, D$esi+EquateListItem.DataSizeDis, D@hEquateList, D@hEquateListSize, eax, ecx
            mov B$esi+EquateListItem.DoneFlagDis al
        ...Else

            ; The equate string contains a text token. Check if it is an equate
            mov ecx D$esi+EquateListItem.DataSizeDis | mov D@ExpressionSize ecx ; subtract 2 due to the ( and ) chars
            lea ecx D$edx+eax | mov bl B$ecx | mov B$ecx 0 | mov D@RestorePointer ecx;mov bl B$edx+eax | mov B$edx+eax 0
L2:
            call GetFromQwordCheckSum edx, D@hEquateList, D@hEquateListSize, CheckSumsRecords
            ..If eax <> 0
                ;call CheckCyclicDependency3 D@hEquateList, eax
                lea ecx D@IndirectPointerSize
                lea eax D@IsIndirectPointer
               ; inc D@TextEquate
                ;call EquateExpressionType edx, D$esi+EquateListItem.DataSizeDis, D@hEquateList, D@hEquateListSize, eax, ecx
                call EquateExpressionType edx, D@ExpressionSize, D@hEquateList, D@hEquateListSize, eax, ecx
                mov B$esi+EquateListItem.DoneFlagDis al

                .If_And eax >= EQUATE_TYPE_EXPRESSION, eax <= EQUATE_TYPE_BRACKET_EXPRESSION
                   ; mov D@DoneFlag eax
                    mov ecx D@RestorePointer | mov B$ecx bl ; restore byte
                    ;call CheckCyclicDependency3 D@ExpressionStart, eax, D@hEquateList, D@hEquateListSize, D@IsIndirectPointer

                    mov edi D@IsIndirectPointer
                    mov D@OldPointer2 0
                    mov D@IsInfiniteLoop 0
                    L1:
                        mov D@OldPointer edi
                        call GetFullStatementlenghtEx edi, EOI | add edi eax | inc edi
                        mov edx D$edi+EquateListItem.DataPtrDis
                        mov eax D$edi+EquateListItem.DataSizeDis | mov D@OldPointerSize eax
                        lea ecx D$edx+eax | mov bl B$ecx | mov B$ecx 0 | mov D@RestorePointer ecx
                        lea ecx D@IndirectPointerSize
                        lea eax D@IsIndirectPointer
                        call EquateExpressionType edx, D$edi+EquateListItem.DataSizeDis, D@hEquateList, D@hEquateListSize, eax, ecx

                        ; prepare to check for infinite loop
                        If D@OldPointer2 = 0
                            mov ecx D@IsIndirectPointer | mov D@OldPointer2 ecx
                        End_If
                        mov edi D@IsIndirectPointer
                        If edi = D@StartEquateStruct ; found cyclic redundance; Ex: [Guga Guga]
                            ; create error cases such as CheckCyclicDependencyError EQUATE_TYPE_EXPRESSION_ERROR3
                            xor eax eax | ExitP
                        End_If

                        If edi = D@OldPointer2
                            inc D@IsInfiniteLoop
                        End_If

                        If D@IsInfiniteLoop > 10 ;  1 is more then enough but let´s make it 10 just in case. EQUATE_TYPE_EXPRESSION_ERROR3
                            xor eax eax | ExitP
                        End_If

                        ; cycling loop check over. Restore byte and check to see if indirect address is over
                        mov ecx D@RestorePointer | mov B$ecx bl ; restore byte
                        mov ecx D@IndirectPointerSize
                        ;call GetFromQwordCheckSum edi, D@hEquateList, D@hEquateListSize, CheckSumsRecords
                        If edi <> 0
                            On eax = EQUATE_TYPE_EXPRESSION, jmp L1<<
                            On eax = EQUATE_TYPE_BRACKET_EXPRESSION, jmp L1<<
                        End_If

                    ; indirect pointers are ok, now start rewitting the proper addresses, sizes and flags
                    mov ebx D@StartItemStruct
                    mov edi D@OldPointer | call GetFullStatementlenghtEx edi, EOI | add edi eax | inc edi
                    mov eax D$edi+EquateListItem.DataPtrDis | mov D$ebx+EquateListItem.DataPtrDis eax ; EquatesCounter
                    mov eax D$edi+EquateListItem.DataSizeDis | mov eax D@OldPointerSize | mov D$ebx+EquateListItem.DataSizeDis eax
                    call EquateExpressionType D$ebx+EquateListItem.DataPtrDis, eax, D@hEquateList, D@hEquateListSize, &NULL, &NULL
                    mov B$ebx+EquateListItem.DoneFlagDis al

                .Else
                    mov ecx D@RestorePointer | mov B$ecx bl ; restore byte
                .End_If

            ..Else
                ;inc D@Others
                mov B$ecx bl ; restore byte
            ..End_If
        ...End_If
        add esi Size_Of_EquateListItem
        inc D@iCounter
    .Loop_Until D$esi = 02020202

    mov edi D@pMaxContextSize | mov eax D@MaxContentSize | mov D$edi eax
    mov eax D@iCounter ; return the total amount of structures in the array.

EndP

________________________________________________________________________________________________________________________________________________

;;
[EQUATE_TYPE_NUMBER 1] ; Number only , no brackets, no expressions. Ex: [TEST 1235] ; IsBracket=FALSE, IsExpression = FALSE, IsSymbol =  FALSE, IsNumber = TRUE
[EQUATE_TYPE_BRACKET_NUMBER 2] ; Number in between brackets, no expressions. Ex: [TEST (1235)] ; IsBracket=TRUE, IsExpression = FALSE, IsSymbol =  FALSE, IsNumber = TRUE
[EQUATE_TYPE_EXPRESSION 3] ; Named equate only. NO brackets, no expressions. Ex: [TEST2 TEST] ; IsBracket=FALSE, IsExpression = FALSE, IsSymbol =  TRUE, IsNumber = FALSE
[EQUATE_TYPE_BRACKET_EXPRESSION 4] ; Named equate onlyin between brackets, no expressions. Ex: [TEST2 (TEST)] ; IsBracket=TRUE, IsExpression = FALSE, IsSymbol =  TRUE, IsNumber = FALSE

[EQUATE_TYPE_EXPRESSION_NUMBER 5] ; Only Numbers in expression, no brackets. Ex:[TEST2 1+2+5] ; IsBracket=FALSE, IsExpression = TRUE, IsSymbol =  FALSE, IsNumber = TRUE
[EQUATE_TYPE_BRACKET_EXPRESSION_NUMBER 6] ; Only Numbers in expression, with brackets. Ex:[TEST2 (1*(2+5)] IsBracket=TRUE, IsExpression = TRUE, IsSymbol =  FALSE, IsNumber = TRUE
[EQUATE_TYPE_EXPRESSION_EQUATE 7] ; Only Equates in expression, no brackets. Ex:[TEST2 TEST+TEST3] ; IsBracket=FALSE, IsExpression = TRUE, IsSymbol =  TRUE, IsNumber = FALSE
[EQUATE_TYPE_BRACKET_EXPRESSION_EQUATE 8] ; Only Equates in expression, with brackets. Ex:[TEST2 (TEST+TEST3)] ; IsBracket=TRUE, IsExpression = TRUE, IsSymbol =  TRUE, IsNumber = FALSE

[EQUATE_TYPE_BRACKET_MIXED 9] ; NUmbers + Equates in expression, without brackets. Ex:[TEST2 TEST+456] ; IsBracket=FALSE, IsExpression = TRUE, IsSymbol =  TRUE, IsNumber = TRUE
[EQUATE_TYPE_BRACKET_EXPRESSION_MIXED 10] ; NUmbers + Equates in expression, with brackets. Ex:[TEST2 (TEST+456)] ; IsBracket=TRUE, IsExpression = TRUE, IsSymbol =  TRUE, IsNumber = TRUE

[mov | mov #1 #2 | #+2]
[Guga 30+10]
[Guga2 Guga]
[Guga3 Guga2]
[Guga4 Guga3]
[Guga5 Guga4]

Main:

    mov esi Guga

More indirect pointers
[mov | mov #1 #2 | #+2]
[Guga 30+10]
[Guga2 Guga]
[Guga3 Guga2]
[Guga4 Guga3]
[Guga5 Guga4]

Main:

    mov esi Guga


[mov | mov #1 #2 | #+2]
[Guga Guga]
Main:

    mov esi Guga

;;

Proc EquateExpressionType:
    Arguments @ExpressionStart, @ExpressionSize, @hEquateList, @hEquateListSize, @IsIndirectPointer, @IndirectPointerSize
    Local @ExpressionEnd, @Type, @IsBracket, @IsNumber, @IsExpression, @IsSymbol, @SymbolSize
    Uses esi, edx

    ; will receive the value of the pointer if it is indirect
    mov esi D@IndirectPointerSize | On esi <> 0, mov D$esi 0
    mov esi D@IsIndirectPointer | On esi <> 0, mov D$esi 0 ; will receive the value of the pointer if it is indirect
    mov D@IsSymbol &FALSE
    mov D@IsBracket &FALSE
    mov D@IsNumber &FALSE
    mov D@IsExpression &FALSE

    mov D@Type 0
    mov esi D@ExpressionStart | mov eax esi | add eax D@ExpressionSize | mov D@ExpressionEnd eax
    ; This is done here to keep the unfold loop simple.

    .While esi < D@ExpressionEnd

        mov eax D$esi | and al 00_0111_1111     ; clear possible 'Done Flag'.

        ..If B$esi = openSign
            mov D@IsBracket &TRUE
            inc esi
        ..Else_If B$esi = closeSign
            inc esi
        ..Else_If_And B$esi >= '0', B$esi <= '9'
            inc D@IsNumber
            Do
                inc esi
                On esi >= D@ExpressionEnd, jmp L1>>
            Loop_Until B$esi <= TextSign
            mov eax esi | sub eax esi | mov D@SymbolSize eax

        ..Else_If_Or B$esi = AddSign, B$esi = SubSign, B$esi = MulSign, B$esi = DivSign
            mov D@IsExpression &TRUE
            inc esi
        ..Else_If_And esi > D@ExpressionStart, B$esi-1 = space, ax = 'OR', B$esi+2 = space
            mov D@IsExpression &TRUE
            add esi 3
        ..Else_If_And esi > D@ExpressionStart, B$esi-1 = space, ax = 'XO', B$esi+2 = 'R', B$esi+3 = space
            mov D@IsExpression &TRUE
            add esi 4
        ..Else_If_And esi > D@ExpressionStart, B$esi-1 = space, al = 'S', W$esi+1 = 'HL', B$esi+3 = space
            mov D@IsExpression &TRUE
            add esi 4
        ..Else_If_And esi > D@ExpressionStart, B$esi-1 = space, al = 'S', W$esi+1 = 'HR', B$esi+3 = space
            mov D@IsExpression &TRUE
            add esi 4
        ..Else_If_And esi > D@ExpressionStart, B$esi-1 = space, ax = 'AN', B$esi+2 = 'D', B$esi+3 = space
            mov D@IsExpression &TRUE
            add esi 4
        ..Else_If_And ax = 'NO', B$esi+2 = 'T', B$esi+3 = space
            mov D@IsExpression &TRUE
            add esi 4
        ..Else_If al > '9'
            call GetFromQwordCheckSum esi, D@hEquateList, D@hEquateListSize, CheckSumsRecords
            .If eax <> 0
                mov edx D@IsIndirectPointer | On edx <> 0, mov D$edx eax
                mov edx eax
                call GetFullStatementlenghtEx edx, EOI | add edx eax | inc edx
                mov eax D$edx+EquateListItem.DataSizeDis
                mov edx D@IndirectPointerSize |  On edx <> 0, mov D$edx eax
;                call CheckCyclicDependency3 D@ExpressionStart, eax, D@hEquateList, D@hEquateListSize, D@IsIndirectPointer
                inc D@IsSymbol
                Do
                    inc esi
                    On esi >= D@ExpressionEnd, jmp L1>>
                Loop_Until B$esi <= TextSign
            .Else
                xor eax eax ; Error. We are dealing with symbols to be calculated. Ex: [ContextSize (EndOfContext-Context)] where EndOfContext and Context are addresses. But no error msg needed here
                ExitP
            .End_if
        ..Else
            inc esi
        ..End_If
    .End_While

L1:

    ...If D@IsExpression = &FALSE
        ..If D@IsBracket = &FALSE
            .If D@IsNumber <> 0
                mov eax EQUATE_TYPE_NUMBER
            .Else
                mov eax EQUATE_TYPE_EXPRESSION
            .End_If
        ..Else
            .If D@IsNumber <> 0
                mov eax EQUATE_TYPE_BRACKET_NUMBER
            .Else
                mov eax EQUATE_TYPE_BRACKET_EXPRESSION
            .End_If
        ..End_If
    ...Else
        ..If D@IsBracket = &FALSE
            .If D@IsNumber <> 0
                If D@IsSymbol <> 0 ; Number is true, symbol is true
                    mov eax EQUATE_TYPE_BRACKET_MIXED
                Else ; Number is true, symbol is false
                    mov eax EQUATE_TYPE_EXPRESSION_NUMBER
                End_If
            .Else
                ; Number is false, symbol = true
                If D@IsSymbol <> 0
                    mov eax EQUATE_TYPE_EXPRESSION_EQUATE
                Else ; number is false, symbols is also false
                    mov eax EQUATE_TYPE_EXPRESSION_ERROR ; error. Expression with no equates and no numbers. Ex: [TEST shr + ]
                End_If
            .End_If
        ..Else
            .If D@IsNumber <> 0 ; Number = TRUE, Symbol = TRUE
                If D@IsSymbol <> 0
                    mov eax EQUATE_TYPE_BRACKET_EXPRESSION_MIXED
                Else ; Number = TRUE, Symbol = FALSE
                    mov eax EQUATE_TYPE_BRACKET_EXPRESSION_NUMBER
                End_If
            .Else ; Number = FALSE Symbol = TRUE
                If D@IsSymbol <> 0
                    mov eax EQUATE_TYPE_BRACKET_EXPRESSION_EQUATE
                Else; Number = FALSE Symbol = FALSE
                    mov eax EQUATE_TYPE_EXPRESSION_ERROR2 ; error. Expression with no equates and no numbers. Ex: [TEST (shr + )]
                End_If
            .End_If
        ..End_If
    ...End_If

EndP

________________________________________________________________________________________________________________________________________________

;;
    See also: EquateResolver_FinishUnfold
    We need 1st to uuse this fuction to compute the values for 0 (all text), EQUATE_TYPE_NUMBER, EQUATE_TYPE_BRACKET_NUMBER,
    EQUATE_TYPE_EXPRESSION_NUMBER, EQUATE_TYPE_BRACKET_EXPRESSION_NUMBER.
    So, we are calculating initially everything that is only related to numbers and not text (expressions)
    
    Return in eax the number of itens that still needs to be computed. Also, return in pOutputExpression
    the ending address of the output

    Note: At this point we already fixed the EQUATE_TYPE_EXPRESSION and EQUATE_TYPE_BRACKET_EXPRESSION  turning them pointers to either
    expression or mixed expression EQUATE_TYPE_EXPRESSION_EQUATE, EQUATE_TYPE_BRACKET_MIXED  and their bracket types) or either
    pointers to numbers, therefore we don´ see to try to find them here. Btw, they were previsously found/transformed at 
    EquatesCounter function
;;

Proc FillSimpleEquateList:
    Arguments @hEquateList, @Output, @ItemCount, @pInputExpression, @pOutputExpression, @hEquateListSize, @pRemainderArray, @pLastOutput
    Local @iCount, @RestoreByte, @RemainderCount
    Uses esi, edi, ecx, edx, ebx


    mov esi D@hEquateList | add esi Size_Of_EquateListStart ; bypass header
    mov edi D@Output
    mov eax D@ItemCount | mov D@iCount eax

    mov D@RemainderCount 0 ; for reminder array count
    .Do
        call GetFullStatementlenghtEx esi, EOI | add esi eax | inc esi ; bypass EOI
        mov edx D$esi+EquateListItem.DataPtrDis
        mov eax D$esi+EquateListItem.DataSizeDis

        ..If B$esi+EquateListItem.DoneFlagDis = 0
            call 'RosMem.FastMemcpy' edi, D$esi+EquateListItem.DataPtrDis, D$esi+EquateListItem.DataSizeDis
            mov B$esi+EquateListItem.DoneFlagDis 0
            mov D$esi+EquateListItem.DataPtrDis edi
            add edi D$esi+EquateListItem.DataSizeDis
            dec D@ItemCount
        ..Else_If B$esi+EquateListItem.DoneFlagDis = EQUATE_TYPE_NUMBER
            ;mov ecx D$esi+EquateListItem.DataPtrDis |
            movzx ecx B$edx+eax | mov B$edx+eax 0 | lea ebx D$edx+eax
            call ConvertEquateNumber D$esi+EquateListItem.DataPtrDis, edi
            mov B$ebx cl ; restore byte
            ;call 'RosMem.FastMemcpy' edi, D$esi+EquateListItem.DataPtrDis, D$esi+EquateListItem.DataSizeDis
            mov B$esi+EquateListItem.DoneFlagDis 0
            mov D$esi+EquateListItem.DataSizeDis eax
            mov D$esi+EquateListItem.DataPtrDis edi
            add edi eax
            dec D@ItemCount
        ..Else_If B$esi+EquateListItem.DoneFlagDis = EQUATE_TYPE_BRACKET_NUMBER

            mov ecx D$esi+EquateListItem.DataPtrDis
            While B$ecx = openSign ;  skip open signs at start
                inc ecx
            End_While
            call GetFullStatementlenght ecx
            movzx edx B$ecx+eax | mov B$ecx+eax 0 | lea ebx D$ecx+eax
            call ConvertEquateNumber ecx, edi
            mov B$ebx dl ; restore byte
            mov B$esi+EquateListItem.DoneFlagDis 0
            mov D$esi+EquateListItem.DataSizeDis eax
            mov D$esi+EquateListItem.DataPtrDis edi
            add edi eax
            dec D@ItemCount

        ..Else_If B$esi+EquateListItem.DoneFlagDis = EQUATE_TYPE_EXPRESSION_NUMBER

            call EquateResolver_FinishUnfold2 D$esi+EquateListItem.DataPtrDis, D$esi+EquateListItem.DataSizeDis, D@pInputExpression, D@pOutputExpression
            .If eax <> 0
                mov ecx D@pInputExpression
                call 'RosMem.FastMemcpy' edi, D$ecx, eax
                mov B$esi+EquateListItem.DoneFlagDis 0
                mov D$esi+EquateListItem.DataSizeDis eax
                mov D$esi+EquateListItem.DataPtrDis edi
                add edi eax
                dec D@ItemCount
            .End_If

        ..Else_If B$esi+EquateListItem.DoneFlagDis = EQUATE_TYPE_BRACKET_EXPRESSION_NUMBER

            call EquateResolver_FinishUnfold2 D$esi+EquateListItem.DataPtrDis, D$esi+EquateListItem.DataSizeDis, D@pInputExpression, D@pOutputExpression
            .If eax <> 0
                mov ecx D@pInputExpression
                call 'RosMem.FastMemcpy' edi, D$ecx, eax
                mov B$esi+EquateListItem.DoneFlagDis 0
                mov D$esi+EquateListItem.DataSizeDis eax
                mov D$esi+EquateListItem.DataPtrDis edi
                add edi eax
                dec D@ItemCount
            .End_If
;;
        ; EQUATE_TYPE_EXPRESSION
        ; call GetFromQwordCheckSum esi, D$EquateList, D$EquateListLimit, CheckSumsRecords
        ..Else_if_Or B$esi+EquateListItem.DoneFlagDis = EQUATE_TYPE_EXPRESSION, B$esi+EquateListItem.DoneFlagDis = EQUATE_TYPE_EXPRESSION_EQUATE,
                     B$esi+EquateListItem.DoneFlagDis = EQUATE_TYPE_BRACKET_MIXED
            ; here we set the pointer to EquateList onto EquateListItem.DataPtr on equates not starting with a (
            mov eax D$esi+EquateListItem.DataPtrDis
            call GetFromQwordCheckSum eax, D@hEquateList, D@hEquateListSize, CheckSumsRecords
            If eax <> 0
                mov D$esi+EquateListItem.DataPtrDis eax
            End_If
;;

;;
        ..Else
            ; at his point we only need to save the pointer in hEquateList found for non number equates
            mov eax D$esi+EquateListItem.DataPtrDis
            If_Or B$esi+EquateListItem.DoneFlagDis = EQUATE_TYPE_BRACKET_EXPRESSION, B$esi+EquateListItem.DoneFlagDis = EQUATE_TYPE_BRACKET_EXPRESSION_EQUATE,
                  B$esi+EquateListItem.DoneFlagDis = EQUATE_TYPE_BRACKET_EXPRESSION_MIXED
                ; here we increase the pointer to EquateList onto EquateListItem.DataPtr on equates starting with a (
                inc eax
            End_If
            ; EQUATE_TYPE_BRACKET_EXPRESSION, EQUATE_TYPE_BRACKET_EXPRESSION_EQUATE, EQUATE_TYPE_BRACKET_EXPRESSION_MIXED
            ;mov eax D$esi+EquateListItem.DataPtrDis | inc eax
            ; get the address in Equatelist retrieved from the chesksum of the equates to the placed on the proper member structure
            call GetFromQwordCheckSum eax, D@hEquateList, D@hEquateListSize, CheckSumsRecords
            If eax <> 0
                mov D$esi+EquateListItem.DataPtrDis eax
            End_If
;;
        ..Else
            mov ebx D@RemainderCount
            mov eax D@pRemainderArray
            mov D$eax+ebx*4 esi ; save starting hequatelist adress on the remainder. At this point we will save only the non numerical expression equates
            inc D@RemainderCount
        ..End_If

        add esi Size_Of_EquateListItem
        dec D@iCount
    .Loop_Until D@iCount = 0

    mov eax D@pLastOutput | mov D$eax edi
    mov eax D@ItemCount

EndP

Proc ConvertEquateNumber:
    Arguments @InputNumberString, @OutputString
    Uses esi, ebx, ecx, edi, edx

    mov esi D@InputNumberString

    If W$esi = '00'
        call TranslateBinary
    Else_If B$esi = '0'
        call TranslateHexa
    Else
        and B$esi 00_0111_1111
        call TranslateDecimal
    End_If
    On edx > 0, error D$TooMuchExpressionPtr

    mov edi D@OutputString
    call dwtoHex_Ex2 eax, edi, &TRUE
    ;add edi eax

EndP

; need to build a error case


Proc EquateResolver_FinishUnfold2:
    Arguments @ExpressionStart, @ExpressionSize, @pInputExpression, @pOutputExpression
    Local @NumBrackets, @UnpairedBrackets, @UnknownSymbols, @ExpressionEnd
    Uses edx, edi

    mov D@NumBrackets 0
    mov D@UnpairedBrackets 0
    mov D@UnknownSymbols 0

   ; mov edi D@pResolverFlags
    mov edx D@ExpressionStart
    mov eax edx | add eax D@ExpressionSize | mov D@ExpressionEnd eax
    ; This is done here to keep the unfold loop simple.
    mov eax 0
    While edx < D@ExpressionEnd
        mov al B$edx
        .If al = openSign
            inc D@NumBrackets
            inc D@UnpairedBrackets
        .Else_If al = closeSign
            dec D@UnpairedBrackets
        .Else_If_And al > '9', ah < LowSigns, ah <> Space
            If_And esi => D@ExpressionStart, W$edx = 'NO', B$edx+2 = 'T', B$edx+3 = space
            Else
                inc D@UnknownSymbols
                mov eax EQUATE_TYPE_EXPRESSION_ERROR5 | ExitP
            End_if
        .End_If
        mov ah al
        inc edx
    End_While

    ; Merge expressions if brackets were found and it is a valid statement
    If_And D@UnpairedBrackets = 0, D@UnknownSymbols = 0
        call ComputeEquateExpression D@ExpressionEnd, D@ExpressionStart, D@NumBrackets, D@pInputExpression, D@pOutputExpression
    Else
        ; error in expression. need a error case here
        xor eax eax
    End_If

EndP


; similar to ComputeExpression error in things like: (30+10)*2+(5-25)
Proc ComputeEquateExpression:
    Arguments @SrcExpressionEnd, @SrcExpressionStart, @OpenSignCount, @pInputExpression, @pOutputExpression
    Local @OperatorType, @CurOpenSign, @InputExpression, @OutputExpression, @pStartSubExpression, @pEndSubExpression, @ExpressionSize, @IsPreCalculated
    Structure @ExpressionResult 8, @ExpressionResult.dwLowValueDis 0, @ExpressionResult.dwHighValueDis 4
    Uses esi, ecx, edi, edx, ebx

    mov eax D@pInputExpression | mov ecx D$eax | mov D@InputExpression ecx
    mov eax D@pOutputExpression | mov ecx D$eax | mov D@OutputExpression ecx
    mov esi D@SrcExpressionEnd | mov ecx esi

    ; copy the Expression to 'ExpressionA'.
    mov esi D@SrcExpressionStart
    mov edi D@InputExpression
    sub ecx esi | mov D@ExpressionSize ecx
    mov B$edi OpenSign | inc edi
    call 'RosMem.FastMemcpy' edi, esi, ecx | mov B$edi+ecx CloseSign | mov B$edi+ecx+1 0
    inc D@OpenSignCount ; increment one more bracket sicne we added it before copying

    .Do
        mov D@ExpressionResult.dwLowValueDis 0
        mov D@ExpressionResult.dwHighValueDis 0
        mov D@OperatorType OP_TYPE_OPEN_SIGN
        mov D@IsPreCalculated &FALSE
        mov eax D@pInputExpression | mov esi D$eax
        mov eax D@pOutputExpression | mov edi D$eax | mov D@OutputExpression edi
        lea ecx D@pEndSubExpression
        lea eax D@pStartSubExpression
        call IsSubExpression esi, eax, ecx
        ...If eax = EQUATE_EXPRESSION;<> 0

            lea ecx D@pEndSubExpression
            lea eax D@pStartSubExpression
            call PreCalculateExpression eax, ecx;, D@ExpressionResult
            If eax = EQUATE_TYPE_EXPRESSION_ERROR4
                xor eax eax | ExitP
            End_If
            mov D@IsPreCalculated eax
            call CalculateExpression D@pStartSubExpression, D@pEndSubExpression, D@ExpressionResult
            call ReWriteExpression2 D@pInputExpression, D@pOutputExpression, D@pStartSubExpression, D@pEndSubExpression, D@ExpressionResult.dwLowValueDis, D@IsPreCalculated
            mov D@ExpressionSize eax
            dec D@OpenSignCount
            mov eax &TRUE
        ...Else_If eax = EQUATE_NAKED_EXPRESSION ; Ex: 30+(10)*2+(5-(148+25)) is rewritten as: 30+10*2+(5-(148+25))
            call RewriteNakedExpression D@pInputExpression, D@pOutputExpression, D@pStartSubExpression, D@pEndSubExpression
            mov D@ExpressionSize eax
            mov eax &TRUE
        ...End_if

    .Loop_Until eax = &FALSE

    mov eax D@ExpressionSize


EndP



;;
    A Sub expression is a expression without the brackets. Or one that is inside braackets. Ex:
    [EquateStr: B$ "(30+10)*2+(5-25)", 0]
    
    On this example, we have 2 subexpessions:
    (30+10) and (5-25)
    
    So, the function checks for the 1st "(" before the next ")". IF present, we have found the limits
    of this subexpression. Otherwise, return false, meaning this is a naked expression (without any brackets)
    
;;

[EQUATE_NAKED_EXPRESSION 2]
[EQUATE_EXPRESSION 1]

Proc IsSubExpression:
    Arguments @ExpressionStart, @pStartSubExpression, @pEndSubExpression
    Local @PreviousOpenSign
    Uses esi

    mov esi D@ExpressionStart
    mov D@PreviousOpenSign 0
    xor eax eax
    .Do
        ...If B$esi = opensign
            mov D@PreviousOpenSign esi
            inc esi
        ...Else_If B$esi = closeSign
            mov eax D@pEndSubExpression | mov D$eax esi
            mov eax D@PreviousOpenSign | inc eax ; bypass '('
            mov esi D@pStartSubExpression | mov D$esi eax
            call IsNakedSubExpression2 D$esi
            If eax = &TRUE
                mov eax EQUATE_NAKED_EXPRESSION
            Else
                mov eax EQUATE_EXPRESSION
            End_If
            ExitP
            ;sub esi D@PreviousOpenSign | mov eax esi
        ...Else
            inc esi
        ...End_If
    .Loop_Until B$esi = 0

;L1:
    mov eax D@pEndSubExpression | mov D$eax esi
    mov esi D@pStartSubExpression | mov eax D@ExpressionStart | mov D$esi eax
    xor eax eax

EndP

;;
    The expressions needs to be checked 1st to see if they are ok.
    We need to find if the multiplications and divisions follows the correct way, and also if we have isolated brackets.
    Example:
    
    a) (30+(10)*2+(5-(148+25)))
        should be rewritten as:
       (30+(10*2)+(5-(148+25)))

    b) 30+(10)*2*2*2*2*9+5-(148+25)
        should be rewritten as:
       30+(10*2*2*2*2*9)+5-(148+25)
    
    c) 30 + 10/5/2/2/2/9 + 5 - (148 + 25)
        should be rewritten as:
       30 + (10/5/2/2/2/9) + 5 - (148 + 25)

    All of this is to avoid erros such as:
    
    30+10*2 without the fix will result in: 30+10 * 2 = 80
    insetad of:
    30+(10*2) = 30+20 = 50
;;

Proc IsNakedSubExpression2:
    Arguments @StartSubExpression
    Local @PreviousOpenSign
    Uses esi

    mov esi D@StartSubExpression
    xor eax eax
    .Do
        On B$esi = Space, inc esi
        mov eax D$esi | and al 00_0111_1111     ; clear possible 'Done Flag'.
        ..If al >= 'A'
            .If_And esi > D@StartSubExpression, B$esi-1 = Space, ax = 'OR', B$esi+2 = space
                xor eax eax | ExitP
            .Else_If_And esi > D@StartSubExpression, B$esi-1 = Space, ax = 'XO', B$esi+2 = 'R', B$esi+3 = space
                xor eax eax | ExitP
            .Else_If_And esi > D@StartSubExpression, B$esi-1 = Space, al = 'S', W$esi+1 = 'HL', B$esi+3 = space
                xor eax eax | ExitP
            .Else_If_And esi > D@StartSubExpression, B$esi-1 = Space, al = 'S', W$esi+1 = 'HR', B$esi+3 = space
                xor eax eax | ExitP
            .Else_If_And esi > D@StartSubExpression, B$esi-1 = Space, ax = 'AN', B$esi+2 = 'D', B$esi+3 = space
                xor eax eax | ExitP
            .Else_If_And esi => D@StartSubExpression, ax = 'NO', B$esi+2 = 'T', B$esi+3 = space
                xor eax eax | ExitP
                ;add esi 3
                ;If B$esi = Space
                 ;   xor eax eax | ExitP
                ;End_If
                ; see also how to perform modulus as described in: https://masm32.com/board/index.php?topic=1792.0
                ; https://www.tutorialspoint.com/cprogramming/c_operators.htm
                ; https://saturncloud.io/blog/what-is-the-assembly-mod-algorithm-on-a-processor-with-no-division-operator/
                ; https://stackoverflow.com/questions/8021772/assembly-language-how-to-do-modulo
                ; https://godbolt.org/z/64zKGr
                ; https://www.google.com/search?client=firefox-b-d&q=what+is+this+%25+sign+in+C+%3F+
                ; also implement neg NOT - Reverse each bit of operand. NEG - Make operand negative (two's complement). Actually it reverses each bit of operand and then adds 1 to it. For example 5 will become -5, and -2 will become 2.
            .Else
                ; most likelly this is a common equate
                call GetFullStatementlenght esi | add esi eax
            .End_If

        ..Else_If_Or al = AddSign, al = SubSign, al = MulSign, al = DivSign, al = openSign

            xor eax eax | ExitP

        ..Else_If al = closeSign
            mov eax &TRUE | ExitP
        ..Else_If_And al >= '0', al <= '9'
            call GetFullStatementlenght esi | add esi eax
        ..Else
            call GetFullStatementlenght esi | add esi eax
        ..End_If

    .Loop_Until B$esi = 0;esi >= D@EndSubExpression

    xor eax eax

EndP


;;
    While calculating, we need to check if the formula fits the correct way to perform.
    The function calculates 1st everything in between brackets. But we need to check if math is ok
    when dealing with multiplications or divisions.
    Example, this: "148+25*9+2" results in 375. But, to achieve this result we need to isolate everything
                    that preceeds or suceeds the multiplication. This is because this can be rewritten as:
                    148+(25*9)+2 . So we check the values before and after the * or /, isolate them and create another subexpression or those.
                    
                    On previous versions we were getting wrong results, because the math operations were opcurring in line.
                    So, the above equation was calculated as: (148+25)*9 + 2 resulting in 1559 and not 375 which is the correct value
;;

Proc PreCalculateExpression:
    Arguments @pStartSubExpression, @pEndSubExpression;, @pExpressionResult
    Local @OperatorType, @PreviousNumber, @ExpressionStart, @ExpressionEnd, @StartSubExpression
    Uses esi, edx, ecx

    mov D@PreviousNumber 0
    mov D@OperatorType OP_TYPE_OPEN_SIGN
    mov eax D@pStartSubExpression | mov esi D$eax | mov D@StartSubExpression esi
    mov eax D@pEndSubExpression | mov ecx D$eax | mov D@ExpressionEnd ecx

    .Do
        On B$esi = Space, inc esi
        mov eax D$esi | and al 00_0111_1111     ; clear possible 'Done Flag'.
        ...If al >= 'A'
            ..If_And esi > D@StartSubExpression, B$esi-1 = Space, ax = 'OR', B$esi+2 = space
                mov D@PreviousNumber 0
                mov D@OperatorType OP_TYPE_OR | add esi 3
            ..Else_If_And esi > D@StartSubExpression, B$esi-1 = Space, ax = 'XO', B$esi+2 = 'R', B$esi+3 = space
                mov D@PreviousNumber 0
                mov D@OperatorType OP_TYPE_XOR | add esi 4
            ..Else_If_And esi > D@StartSubExpression, B$esi-1 = Space, al = 'S', W$esi+1 = 'HL', B$esi+3 = space
                mov D@PreviousNumber 0
                mov D@OperatorType OP_TYPE_SHL | add esi 4
            ..Else_If_And esi > D@StartSubExpression, B$esi-1 = Space, al = 'S', W$esi+1 = 'HR', B$esi+3 = space
                mov D@PreviousNumber 0
                mov D@OperatorType OP_TYPE_SHR | add esi 4
            ..Else_If_And esi > D@StartSubExpression, B$esi-1 = Space, ax = 'AN', B$esi+2 = 'D', B$esi+3 = space
                mov D@PreviousNumber 0
                mov D@OperatorType OP_TYPE_AND | add esi 4
            ..Else_If_And esi => D@StartSubExpression, ax = 'NO', B$esi+2 = 'T', B$esi+3 = space;, D@PreviousNumber = 0

                .If D@PreviousNumber = 0
                    mov D@OperatorType OP_TYPE_NOT | add esi 4
                .Else
                    mov eax EQUATE_TYPE_EXPRESSION_ERROR4
                    ;xor eax eax ; error  also can be number in case of not
                    ExitP
                .End_if
                ;mov D@OperatorType OP_TYPE_NOT | add esi 3 | On B$esi = Space, inc esi
                ; see also how to perform modulus as described in: https://masm32.com/board/index.php?topic=1792.0
                ; https://www.tutorialspoint.com/cprogramming/c_operators.htm
                ; https://www.google.com/search?client=firefox-b-d&q=what+is+this+%25+sign+in+C+%3F+
                ; also implement neg NOT - Reverse each bit of operand. NEG - Make operand negative (two's complement). Actually it reverses each bit of operand and then adds 1 to it. For example 5 will become -5, and -2 will become 2.
            ..Else
                ;mov D@PreviousNumber 0 also can be number in case of not
                xor eax eax ; error
                ExitP
            ..End_If

        ...Else_If al = AddSign

            mov D@PreviousNumber 0
            mov D@OperatorType OP_TYPE_ADD | inc esi

        ...Else_If al = SubSign

            mov D@PreviousNumber 0
            mov D@OperatorType OP_TYPE_SUB | inc esi

        ...Else_If al = MulSign

            If D@PreviousNumber <> 0
                mov eax D@pStartSubExpression | mov ecx D@PreviousNumber | mov D$eax ecx
            End_If
            mov D@OperatorType OP_TYPE_MUL | inc esi

        ...Else_If al = DivSign

            If D@PreviousNumber <> 0
                mov eax D@pStartSubExpression | mov ecx D@PreviousNumber | mov D$eax ecx
            End_If
            mov D@OperatorType OP_TYPE_DIV | inc esi

;;
        ...Else_If al = OpenSign ; No longer needed

                If D@OpenSignCount > 1
                    mov D@OperatorType OP_TYPE_OPEN_SIGN
                End_If
                inc esi
;;
        ...Else_If al < '0'

            mov D@PreviousNumber 0
            movzx eax al
            mov D@OperatorType eax | inc esi

        ...Else_If al <= '9'

            .If D@OperatorType <> OP_TYPE_NOT
                If D@PreviousNumber = 0
                    mov D@PreviousNumber esi
                End_If
            .End_If

            If ax = '00'
                call TranslateBinary
            Else_If al = '0'
                call TranslateHexa
            Else
                and B$esi 00_0111_1111     ; clear possible 'Done Flag'.
                call TranslateDecimal
            End_If

            .If_And D@OperatorType = OP_TYPE_MUL, D@PreviousNumber <> 0 ; found multiplicand operators. Ex: 25*9 . So save start and end to we create a new subexpression
                dec esi | mov eax D@pEndSubExpression | mov ecx esi | mov D$eax ecx
                mov eax &TRUE | ExitP
            .Else_If_And D@OperatorType = OP_TYPE_DIV, D@PreviousNumber <> 0 ; found multiplicand operators. Ex: 25*9 . So save start and end to we create a new subexpression
                If eax = 0
                    xor eax eax | ExitP ; need a error message here. Division by 0
                End_If
                dec esi | mov eax D@pEndSubExpression | mov ecx esi | mov D$eax ecx
                mov eax &TRUE | ExitP
            .Else_If_And D@OperatorType = OP_TYPE_AND, D@PreviousNumber <> 0 ; found multiplicand operators. Ex: 25*9 . So save start and end to we create a new subexpression
                dec esi | mov eax D@pEndSubExpression | mov ecx esi | mov D$eax ecx
                mov eax &TRUE | ExitP
            .Else_If_And D@OperatorType = OP_TYPE_SHR, D@PreviousNumber <> 0 ; found multiplicand operators. Ex: 25*9 . So save start and end to we create a new subexpression
                If eax > 32
                    xor eax eax | ExitP ; need a error message here. The maximum amount of shift is 32 in a 32 bit enviroment
                End_If
                dec esi | mov eax D@pEndSubExpression | mov ecx esi | mov D$eax ecx
                mov eax &TRUE | ExitP
            .Else_If_And D@OperatorType = OP_TYPE_SHL, D@PreviousNumber <> 0 ; found multiplicand operators. Ex: 25*9 . So save start and end to we create a new subexpression
                If eax > 32
                    xor eax eax | ExitP ; need a error message here. The maximum amount of shift is 32 in a 32 bit enviroment
                End_If
                dec esi | mov eax D@pEndSubExpression | mov ecx esi | mov D$eax ecx
                mov eax &TRUE | ExitP
            .Else_If_And D@OperatorType = OP_TYPE_XOR, D@PreviousNumber <> 0 ; found multiplicand operators. Ex: 25*9 . So save start and end to we create a new subexpression
                dec esi | mov eax D@pEndSubExpression | mov ecx esi | mov D$eax ecx
                mov eax &TRUE | ExitP
            .Else_If_And D@OperatorType = OP_TYPE_OR, D@PreviousNumber <> 0 ; found multiplicand operators. Ex: 25*9 . So save start and end to we create a new subexpression
                dec esi | mov eax D@pEndSubExpression | mov ecx esi | mov D$eax ecx
                mov eax &TRUE | ExitP
            .Else_If_And D@OperatorType = OP_TYPE_NOT, D@PreviousNumber = 0
                ; we cannot have any number before the not operation. ( ex: 555 not 2. W#hat does 555 will do ?).
                ; This is because it needs to start at the beginning of the expression of preceeded by any oiperation such as and, + - / etc
                dec esi | mov eax D@pEndSubExpression | mov ecx esi | mov D$eax ecx
                mov eax &TRUE | ExitP
            .End_If

            dec esi
        ...Else
            xor eax eax ; error
            ExitP
        ...End_If

    .Loop_Until esi >= D@ExpressionEnd
    xor eax eax

EndP


Proc CalculateExpression:
    Arguments @ExpressionStart, @ExpressionEnd, @pExpressionResult
    Local @OperatorType
    Uses esi, edx, ecx

    mov D@OperatorType OP_TYPE_OPEN_SIGN
    mov esi D@ExpressionStart

    .Do
        On B$esi = Space, inc esi
        mov eax D$esi | and al 00_0111_1111     ; clear possible 'Done Flag'.
        ..If al >= 'A'
            .If_And esi > D@ExpressionStart, B$esi-1 = Space, ax = 'OR', B$esi+2 = space
                mov D@OperatorType OP_TYPE_OR | add esi 3
            .Else_If_And esi > D@ExpressionStart, B$esi-1 = Space, ax = 'XO', B$esi+2 = 'R', B$esi+3 = space
                mov D@OperatorType OP_TYPE_XOR | add esi 4
            .Else_If_And esi > D@ExpressionStart, B$esi-1 = Space, al = 'S', W$esi+1 = 'HL', B$esi+3 = space
                mov D@OperatorType OP_TYPE_SHL | add esi 4
            .Else_If_And esi > D@ExpressionStart, B$esi-1 = Space, al = 'S', W$esi+1 = 'HR', B$esi+3 = space
                mov D@OperatorType OP_TYPE_SHR | add esi 4
            .Else_If_And esi > D@ExpressionStart, B$esi-1 = Space, ax = 'AN', B$esi+2 = 'D', B$esi+3 = space
                mov D@OperatorType OP_TYPE_AND | add esi 4
            .Else_If_And esi => D@ExpressionStart, ax = 'NO', B$esi+2 = 'T', B$esi+3 = space
                mov D@OperatorType OP_TYPE_NOT | add esi 4
                ; see also how to perform modulus as described in: https://masm32.com/board/index.php?topic=1792.0
                ; https://www.tutorialspoint.com/cprogramming/c_operators.htm
                ; https://www.google.com/search?client=firefox-b-d&q=what+is+this+%25+sign+in+C+%3F+
                ; also implement neg NOT - Reverse each bit of operand. NEG - Make operand negative (two's complement). Actually it reverses each bit of operand and then adds 1 to it. For example 5 will become -5, and -2 will become 2.
            .Else
                xor eax eax ; error
                ExitP
            .End_If

        ..Else_If al = AddSign

            mov D@OperatorType OP_TYPE_ADD | inc esi

        ..Else_If al = SubSign

            mov D@OperatorType OP_TYPE_SUB | inc esi

        ..Else_If al = MulSign

            mov D@OperatorType OP_TYPE_MUL | inc esi

        ..Else_If al = DivSign

            mov D@OperatorType OP_TYPE_DIV | inc esi

        ..Else_If al < '0'

            movzx eax al
            mov D@OperatorType eax | inc esi

        ..Else_If al <= '9'
            If ax = '00'
                call TranslateBinary
            Else_If al = '0'
                call TranslateHexa
            Else
                and B$esi 00_0111_1111
                call TranslateDecimal
            End_If
            dec esi
            call StoreOnExpression D@OperatorType, eax, edx, D@pExpressionResult
        ..Else
            xor eax eax ; error
            ExitP
        ..End_If

    .Loop_Until esi >= D@ExpressionEnd

EndP



; return in eax the lenght of the new expression
Proc ReWriteExpression2:
    Arguments @pInputExpression, @pOutputExpression, @SubExpressionStart, @SubExpressionEnd, @ExpressionResult, @IsPreCalculated
    Local @StartOfHexaExpression, @StartOutput, @SubExpressionSize, @StartInput
    Uses ebx, ecx, esi, edi

    mov eax D@SubExpressionEnd | sub eax D@SubExpressionStart | mov D@SubExpressionSize eax
    mov eax D@pInputExpression | mov esi D$eax | mov D@StartInput esi ; decrease esi because we must skip the subexpressions (starts with '(' and end with ')')
    mov eax D@pOutputExpression | mov edi D$eax | mov D@StartOutput edi

    ; copy 1st part
    mov ecx D@SubExpressionStart | sub ecx D@StartInput

    call 'RosMem.FastMemcpy' edi, esi, ecx | add esi ecx | On B$edi = OpenSign, dec ecx | add edi ecx
    If D@IsPreCalculated = &TRUE
        inc edi
    End_If

    ; copy the result
    call dwtoHex_Ex2 D@ExpressionResult, edi, &TRUE
    add edi eax

    ; now copy the remainder expression
    mov esi D@SubExpressionEnd
    If D@IsPreCalculated <> &TRUE
        inc esi ; bypass ')'
    End_If
    ;inc esi ; bypass ')'
    call 'FastCRT.StrCpyEx' edi, esi
    add edi eax | mov B$edi 0

    sub edi D@StartOutput
    call ExchangPointers D@pInputExpression, D@pOutputExpression
    mov eax edi

EndP



; return in eax the lenght of the new expression
Proc ReWriteNakedExpression:
    Arguments @pInputExpression, @pOutputExpression, @SubExpressionStart, @SubExpressionEnd
    Local @StartOfHexaExpression, @StartOutput, @SubExpressionSize, @StartInput
    Uses ebx, ecx, esi, edi

    mov eax D@SubExpressionEnd | sub eax D@SubExpressionStart | mov D@SubExpressionSize eax
    mov eax D@pInputExpression | mov esi D$eax | mov D@StartInput esi ; decrease esi because we must skip the subexpressions (starts with '(' and end with ')')
    mov eax D@pOutputExpression | mov edi D$eax | mov D@StartOutput edi

    ; copy 1st part
    mov ecx D@SubExpressionStart | sub ecx D@StartInput

    call 'RosMem.FastMemcpy' edi, esi, ecx | add esi ecx | On B$edi = OpenSign, dec ecx | add edi ecx

    ; copy the nakjed subexpression content
    mov ecx D@SubExpressionEnd | sub ecx D@SubExpressionStart
    call 'RosMem.FastMemcpy' edi, esi, ecx | add edi ecx
;    call dwtoHex_Ex2 D@ExpressionResult, edi, &TRUE
;    add edi eax

    ; now copy the remainder expression
    ;mov ecx D@SubExpressionEnd | sub ecx D@StartInput | add esi ecx
    mov esi D@SubExpressionEnd | inc esi ; bypass ')'
    call 'FastCRT.StrCpyEx' edi, esi
    add edi eax | mov B$edi 0

    sub edi D@StartOutput
    call ExchangPointers D@pInputExpression, D@pOutputExpression
    mov eax edi

EndP


________________________________________________________________________________________________________________________________________________

;;
    See also: EquateResolver_FinishUnfold
    We need 1st to uuse this fuction to compute the values for 0 (all text), EQUATE_TYPE_NUMBER, EQUATE_TYPE_BRACKET_NUMBER,
    EQUATE_TYPE_EXPRESSION_NUMBER, EQUATE_TYPE_BRACKET_EXPRESSION_NUMBER.
    So, we are calculating initially everything that is only related to numbers and not text (expressions)
    
    Return in eax the number of itens that still needs to be computed.
;;

Proc FillExpressionEquateList:
    Arguments @hEquateList, @Output, @ItemCount, @pInputExpression, @pOutputExpression
    Local @iCount, @RestoreByte
    Uses esi, edi, ecx, edx, ebx


    mov esi D@hEquateList | add esi Size_Of_EquateListStart ; bypass header
    mov edi D@Output
    mov eax D@ItemCount | mov D@iCount eax

    .Do
        call GetFullStatementlenghtEx esi, EOI | add esi eax | inc esi ; bypass EOI
        mov edx D$esi+EquateListItem.DataPtrDis
        mov eax D$esi+EquateListItem.DataSizeDis
;;
        ..If B$esi+EquateListItem.DoneFlagDis = 0
           call 'RosMem.FastMemcpy' edi, D$esi+EquateListItem.DataPtrDis, D$esi+EquateListItem.DataSizeDis
            mov B$esi+EquateListItem.DoneFlagDis 0
            mov D$esi+EquateListItem.DataPtrDis edi
            add edi D$esi+EquateListItem.DataSizeDis
            dec D@ItemCount
;;
        ..If B$esi+EquateListItem.DoneFlagDis = EQUATE_TYPE_EXPRESSION
            ;mov ecx D$esi+EquateListItem.DataPtrDis |
            movzx ecx B$edx+eax | mov B$edx+eax 0 | lea ebx D$edx+eax
            call ConvertEquateNumber D$esi+EquateListItem.DataPtrDis, edi
            mov B$ebx cl ; restore byte
            ;call 'RosMem.FastMemcpy' edi, D$esi+EquateListItem.DataPtrDis, D$esi+EquateListItem.DataSizeDis
            mov B$esi+EquateListItem.DoneFlagDis 0
            mov D$esi+EquateListItem.DataSizeDis eax
            mov D$esi+EquateListItem.DataPtrDis edi
            add edi eax
            dec D@ItemCount
        ..Else_If B$esi+EquateListItem.DoneFlagDis = EQUATE_TYPE_BRACKET_EXPRESSION

            mov ecx D$esi+EquateListItem.DataPtrDis
            While B$ecx = openSign ;  skip open signs at start
                inc ecx
            End_While
            call GetFullStatementlenght ecx
            movzx edx B$ecx+eax | mov B$ecx+eax 0 | lea ebx D$ecx+eax
            call ConvertEquateNumber ecx, edi
            mov B$ebx dl ; restore byte
            mov B$esi+EquateListItem.DoneFlagDis 0
            mov D$esi+EquateListItem.DataSizeDis eax
            mov D$esi+EquateListItem.DataPtrDis edi
            add edi eax
            dec D@ItemCount

        ..Else_If B$esi+EquateListItem.DoneFlagDis = EQUATE_TYPE_EXPRESSION_NUMBER

            call EquateResolver_FinishUnfold2 D$esi+EquateListItem.DataPtrDis, D$esi+EquateListItem.DataSizeDis, D@pInputExpression, D@pOutputExpression
            .If eax <> 0
                mov ecx D@pInputExpression
                call 'RosMem.FastMemcpy' edi, D$ecx, eax
                mov B$esi+EquateListItem.DoneFlagDis 0
                mov D$esi+EquateListItem.DataSizeDis eax
                mov D$esi+EquateListItem.DataPtrDis edi
                add edi eax
                dec D@ItemCount
            .End_If

        ..Else_If B$esi+EquateListItem.DoneFlagDis = EQUATE_TYPE_BRACKET_EXPRESSION_NUMBER

            call EquateResolver_FinishUnfold2 D$esi+EquateListItem.DataPtrDis, D$esi+EquateListItem.DataSizeDis, D@pInputExpression, D@pOutputExpression
            .If eax <> 0
                mov ecx D@pInputExpression
                call 'RosMem.FastMemcpy' edi, D$ecx, eax
                mov B$esi+EquateListItem.DoneFlagDis 0
                mov D$esi+EquateListItem.DataSizeDis eax
                mov D$esi+EquateListItem.DataPtrDis edi
                add edi eax
                dec D@ItemCount
            .End_If
        ..End_If

        add esi Size_Of_EquateListItem
        dec D@iCount
    .Loop_Until D@iCount = 0

    mov eax D@ItemCount

EndP
