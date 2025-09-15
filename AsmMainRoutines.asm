TITLE AsmMainRoutines

; 'AsmMain' 'EncodeLines'
 _________________________________________________________________________________________
 _________________________________________________________________________________________

; After Macros and Equates replacement, CodeSourceA is of no more use.
; we reused it for CodeList storage table:

; EvilBro: This next routine is evil, because it uses D$SourceLen. I will have to do something
; about that in the future.

Proc ReuseSourceAForCodeList:
    Arguments @Input, @pCodeListStart, @pCurCodeLst, @SrcSize
    Uses edi

    ; in fact we are subtracting CodeSourceby 16, since we added it at GetAsmTables
    mov eax D@Input | and eax (not 255) ; kill +16 margin in CodeSources tables

    mov edi D@pCodeListStart | mov D$edi eax
    mov edi eax                ; (needed for alignement)
    call 'RosMem.FastZeroMem' edi, D@SrcSize
    add eax (PAGESIZE/4) ; clear header and set the starting point of codelist
    mov edi D@pCurCodeLst | mov D$edi eax

EndP

;;
 This table is for the Debug routine. Each intruction got a pointer. When searching
 for some instruction in the Debugger, we read EIP reg and compare with this List
 in order to point to the source instruction (after error search with the computed
 number of instruction). This List is not closed after compilation.
;;

[IpTable: ?    IpTablePtr: ?    CodeOrigine: ?]

Proc InitDebugIpTable:

    ; is it necessary ? we are already releasing it on vmemalloc
    call 'RosMem.VMemFree' D$IpTable | mov D$IpTable 0
    mov eax D$SrcEditor.SourceLen | add eax PAGESIZE;01000
    call 'RosMem.VMemAlloc' IpTable, eax
    move D$IpTablePtr D$IpTable, D$CodeOrigine D$CodeListPtr

EndP


[Time1: ?  Time2: ?  Time3: ?  Time4: ?  Time5: ?  Time6: ?  Time7: ?] ; for usage in Statistics

[Alert: 'Something is overwriting the Resources Pointers!!!', 0
 AlertTitle: 'Internal Error!!!...', 0]


;;
    Analyse this errors:


Main:

        and al (not ('a'-'A')); error
        and al (not (97-65)) ; error
ret
;;

Proc AsmMain:

    mov D$EntryPointLabel 'MAIN', B$EntryPointLabel+4 0, D$EntryPointLabelLen 4

    If D$ResourcePointersSecurity <> 0
        call 'USER32.MessageBoxA' D$hwnd, Alert, AlertTitle, &MB_OK
        ExitP;ret
    End_If

    mov B$CompileErrorHappend &TRUE | On B$SourceReady = &FALSE, ExitP;ret
    mov eax D$SrcEditor.SourceStart | On D$SrcEditor.SourceEnd = eax, ExitP;ret

    call 'KERNEL32.GetTickCount' | mov D$Time1 eax

;    Ros_SaveStack   ; To restore stack on error jump

    mov D$NoMeanLabel 'ZZZZ', D$NoMeanLabel+4 'ZZZZ'
    mov B$CompileErrorHappend &FALSE, B$FirstPass &True

    If D$WeAreUnfolding = &FALSE
        call InitProgressBar PROGRESS_BAR_WIDTH, PROGRESS_BAR_HEIGHT, SzCleaning
    End_If

  ; Ensure Source is ended with at least one CR/LF for ease of line analyzes:
    mov eax D$SrcEditor.SourceEnd | mov bx W$eax-2
    If_And bx <> 0A0D, bx <> 0D0A
        mov W$eax 0A0D | add D$SrcEditor.SourceEnd 2 | add D$SrcEditor.SourceLen 2
    End_If

    ; files ready for read in 'CodeSource'
    call GetAsmTables CodeSourceA, CodeSourceB, D$SrcEditor.SourceLen | add D$CodeSourceA 16 | add D$CodeSourceB 16
    call ClearUserStubMainData UserStubData
    call AdjustProgressBar D$ProgressText, D$ProgressInst, D$WeAreUnfolding, SzFirstPass

    ; -------------------------------  First Parsers Jobs ---------------------------------

    ;If B$ProfilerFlag = &TRUE ; removed the profiler completelly. We already have a profile library for RosAsm called Codetune
     ;   call InjectedCopyToCodeSourceA, D$SrcEditor.SourceStart, D$CodeSourceA, SourceLen
    ;Else
     ;   call NewCopyToCodeSourceA D$SrcEditor.SourceStart, D$CodeSourceA, D$SourceLen, StripLen
    ;End_If
    call NewCopyToCodeSourceA D$SrcEditor.SourceStart, D$CodeSourceA, D$SrcEditor.SourceLen, StripLen

    call CoolParsers CodeSourceA, CodeSourceB, StripLen

    call NewCountStatements D$SrcEditor.SourceStart, D$CodeSourceA, D$StripLen, StatementsTable, StatementsTable2, StatementTblData

    call AdjustProgressBar D$ProgressText, D$ProgressInst, D$WeAreUnfolding, SzSecondPass

    call NewPrepareExport D$CodeSourceA, D$Striplen

    call HotParsers CodeSourceA, CodeSourceB, StripLen, StatementsTable, StatementsTable2, StatementTblData

    call NoAutomaticLabel D$CodeSourceA, D$Striplen ; needs to retrurn in case of error

;;
 The Source is no longer a crude Ascii but a cooked translation.
 For example, spaces are no longer ' ' (020), but 'Space' (03), and so on.
 See 'LowSigns' and 'MyAsciiTable'.
;;
    call ReplaceWin32Equates CodeSourceA, CodeSourceB, StripLen, D$NewWinEquatesMem ; Ok so far (05/03/2025)

    ; here we create memory for LabelList, EquateList, MacroList, MacroEquTxtData
    call InitIndex1 D$StripLen, StatementTblData

   ;On B$ParseOOA = &TRUE, call ClassParser     ; <<<<<<<<< Delayed (doesn't work at all).
    On B$ParseEqual = &TRUE, call EqualParser
    On B$ParseNew = &TRUE, call NewParser       ; Volunteers private room
    On B$ParseBinInclude = &TRUE, call BinIncluderParser

    call AdjustProgressBar D$ProgressText, D$ProgressInst, D$WeAreUnfolding, Storing

    call ClearQwordCheckSum


; ------------------------  Start of the Macros and Equates Jobs ------------------------

L1:
    call StoreEquatesAndMacros CodeSourceA, CodeSourceB, StripLen, StatementsTable, EquateList, EquateListSize,
                               MacroEquTxtData, MacroDataSize, MacroList, MacroListSize,
                               ExpressionA, ExpressionB

    call AdjustProgressBar D$ProgressText, D$ProgressInst, D$WeAreUnfolding, Replacing
;    call BarProgress D$ProgressInst, D$WeAreUnfolding
;    call SetPBText D$hwndForBar, Replacing

    call NewReplaceMacAndEqu CodeSourceA, CodeSourceB, StripLen

    call NewBrackets CodeSourceA, CodeSourceB, StripLen

    If B$MoreBracket = &TRUE
        mov B$FirstPass &FALSE
        call ResetForNewBrackets
        On D$WeAreUnfolding = &TRUE, call UnfoldOutput D$CodeSourceA
        jmp L1<<
    End_If

    On D$WeAreUnfolding = &TRUE, ExitP;ret

; ------------------------  End of the Macros and Equates Jobs ------------------------

L2: call ExtendLocalSymbols CodeSourceA, CodeSourceB, StripLen
;;
  Do not remove this 'Exchange': There must be one, at the end of 'ExtendLocalSymbols',
  because it is also called from inside the 'HotParsers', for the @Locals first Pass.
;;

;    Exchange D$CodeSourceA D$CodeSourceB
    call ExchangPointers CodeSourceA, CodeSourceB

;;
  Down to here, we alway operated by reading at 'CodeSourceA' and writting at
  'CodeSourceB'. These manipulation are over: From here, we take source in
  'CodeSourceB', and will reuse CodeSourceA for building the Binary
;;

;;
    ; Important. Resources must be assembled before the dll import, due to some Manifest resources.
    ; If a dll is assembled without a manifest it can have an runtime error R6034
    ; "attempt to load the C runtime library incorrectly..."
    ; More info at: http://msdn.microsoft.com/en-us/library/ms235560(v=vs.80).aspx
    ; Example: msvcr90.dll

    call InitIndex3
    call BarProgress D$ProgressInst, D$WeAreUnfolding
    call SetPBText D$hwndForBar, BuildingRsrc
    ;call 'User32.SendMessageA' D$hwndForBar, &WM_SETTEXT, 0, BuildingRsrc
    call ReuseSourceAForCodeList ;| jmp L7>>
    call BuildRsrc

    ; now we are safe to build the import
    call InitIndex2 D$StripLen
    call SetPBText D$hwndForBar, BuildingImport
    ;call 'User32.SendMessageA' D$hwndForBar, &WM_SETTEXT, 0, BuildingImport
    call BarProgress D$ProgressInst, D$WeAreUnfolding

    call ReuseSourceAForCodeList ;| jmp L7>>

    call BuildImport D$CodeSourceB, D$StripLen

;;

    ; Step related to imports Apis
    call InitIndex2 D$StripLen ; Relocation
    call AdjustProgressBar D$ProgressText, D$ProgressInst, D$WeAreUnfolding, BuildingImport
;    call BarProgress D$ProgressInst, D$WeAreUnfolding
;    call SetPBText D$hwndForBar, BuildingImport

    call ReuseSourceAForCodeList D$CodeSourceA, CodeList, CodeListPtr, D$AsmTablesLength

    call BuildImport D$CodeSourceB, D$StripLen

;jmp L7>>
    call InitIndex3
    call AdjustProgressBar D$ProgressText, D$ProgressInst, D$WeAreUnfolding, BuildingRsrc
;    call BarProgress D$ProgressInst, D$WeAreUnfolding
;    call SetPBText D$hwndForBar, BuildingRsrc

    call BuildRsrc

    call 'KERNEL32.GetTickCount' | mov D$Time2 eax
    call AdjustProgressBar D$ProgressText, D$ProgressInst, D$WeAreUnfolding, BuildingData
;    call BarProgress D$ProgressInst, D$WeAreUnfolding
;    call SetPBText D$hwndForBar, BuildingData


    ; result 'CodeSourceB' > 'CodeSourceB'
    call BuildData

    call AdjustProgressBar D$ProgressText, D$ProgressInst, D$WeAreUnfolding, Encoding

    call InitDebugIpTable


    If B$ShortenJumpsWanted = &TRUE
        call InitShortenJmpsTable
        call EncodeLines D$CodeSourceB
        call JmpsOptimize
        call ReleaseShortenJmpsTable

    ;Else_If B$ProfilerFlag = &TRUE ;  ; removed the profiler completelly. We already have a profile library for RosAsm called Codetune
     ;   call EncodeLines D$CodeSourceB
      ;  call CreateProfilerTables

    Else
        call EncodeLines D$CodeSourceB ; Line > Para > Code > op
    End_If

;jmp L7>>
    call 'KERNEL32.GetTickCount' | mov D$Time3 eax
    call AdjustProgressBar D$ProgressText, D$ProgressInst, D$WeAreUnfolding, BuildingHeader

    call PreparePeHeader UserStubData | call FixTableSizes

    call AdjustProgressBar D$ProgressText, D$ProgressInst, D$WeAreUnfolding, Fixing

    call BuildRelocationAndFillSymbols

    If B$ExportsectionWanted = &TRUE
        call PrepareDllVariables | call FillExportSection
    End_If

    call WritePeHeaders
    call AdjustProgressBar D$ProgressText, D$ProgressInst, D$WeAreUnfolding, Writing

    call 'KERNEL32.GetTickCount' | mov D$Time4 eax

    call CloseProgressBar

    .If B$ShowStats = &TRUE
        mov D$UnusedSymbolsDialogWanted &FALSE
        call 'USER32.DialogBoxParamA', D$hInstance, IDD_STATISTICS, D$hWnd, Statistics, 0
    .Else
        call WritePE
        call RecordMRU
        ;On D$BookMarks > 0, call SaveBookMarks
        If D$BookMarks > 0
            call SaveBookMarks
        End_If
    .End_If

L8:
    On D$CfgData.CompletionWanted = &TRUE, call BuildCompletionTable

    If D$UnusedSymbolsDialogWanted = &TRUE
        call DisplayUnusedSymbolsDialog D$hInstance
    End_If

    call ReleaseAsmTables

    If_And D$ShowTreeHandle <> 0, D$CfgData.AutoRebuildTreeView = &TRUE
        call TreeUpDate
    End_If
   ;call TestStatementsTable

EndP
;;
  ; For developments tests only (comments at "WriteDestination:"):
L7: call SetTestSavingName |  call WriteDestination | call CloseProgressBar | jmp L8<<
;;

;QuickOut:    call CloseProgressBar | call ReleaseAsmTables | ret

____________________________________________________________________________________________
____________________________________________________________________________________________

[MultipleCompileFindHandle: ?    OneOfMultiplePathNamePointer: ?]

[MultipleCompilePathTitle: 'For Multiple Compilations Test', 0]

[MultipleCompilePath: B$ ? #&MAXPATH]


Proc MultipleCompileTests:

    call BrowseForFolder D$hwnd, MultipleCompilePathTitle, FolderPath, PathInfo
    On eax = &FALSE, ExitP
    ;On B$BrowseForFolderAborted = &TRUE, ExitP

    mov esi FolderPath, edi MultipleCompilePath
    While B$esi <> 0 | movsb | End_While | mov B$edi '\' | inc edi
    mov D$OneOfMultiplePathNamePointer edi

    mov edi FolderPath | While B$edi <> 0 | inc edi | End_While
    mov D$edi '\*.e', D$edi+4 'xe'

    call 'KERNEL32.FindFirstFileA' FolderPath, FindFileData

    .If eax <> &INVALID_HANDLE_VALUE

        mov D$MultipleCompileFindHandle eax
        .Do
            mov esi FindFileData.cFileName, edi D$OneOfMultiplePathNamePointer
            While B$esi <> 0 | movsb | End_While | movsb
            mov esi MultipleCompilePath, edi SaveFilter
            While D$esi <> 0 | movsb | End_While | movsb

            call DirectLoad
            call 'USER32.MessageBoxA' D$hwnd, SaveFilter, {B$ 'Ready to Compile...', 0}, &MB_SYSTEMMODAL

            call AsmMain; | Ros_ClearStack
            If B$CompileErrorHappend = &TRUE
                call 'KERNEL32.FindClose' D$MultipleCompileFindHandle
                ExitP
            End_If

            call 'KERNEL32.FindNextFileA' D$MultipleCompileFindHandle, FindFileData
        .Loop_Until eax <> &TRUE
    .End_If

    call 'KERNEL32.FindClose' D$MultipleCompileFindHandle

EndP
____________________________________________________________________________________________























































