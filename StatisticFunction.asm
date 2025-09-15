TITLE StatisticFunction




; Tag Dialog 1

[IDD_STATISTICS 2]
[IDC_STAT_INSTRUCTIONS 110]
[IDC_STAT_DATA_LABEL 111]
[IDC_STAT_CODE_LABEL 112]
[IDC_STAT_PARSING_TIME 120]
[IDC_STAT_COMPILE_TIME 121]
[IDC_STAT_CREATION_TIME 122]
[IDC_STAT_TOTAL_TIME 129]
[IDC_STAT_SOURCE_SIZE 130]
[IDC_STAT_CODE_SIZE 131]
[IDC_STAT_TOTAL_SIZE 139]
[IDC_STAT_CLOSE 2]
[IDC_STAT_ORPHAN_LIST 3]

;[StatsHandle: ?   TotalTime: ?   UnusedSymbolsWanted: ?]
[StatsHandle: ?  UnusedSymbolsWanted: ?]

Proc Statistics:
    Arguments @Adressee, @Message, @wParam, @lParam
    Local @TotalTime

    pushad

    ..If D@Message = &WM_COMMAND
        If D@wParam = &IDCANCEL
            call 'USER32.EndDialog' D@Adressee, 0
        Else_If D@wParam = 3 ; same as &IDABORT
            ;call DisplayUnusedSymbolsDialog D@Adressee
            call 'USER32.EndDialog' D@Adressee, 0
            mov D$UnusedSymbolsDialogWanted &TRUE
        End_If

    ..Else_If D@Message = &WM_INITDIALOG
        move D$StatsHandle D@Adressee

        call 'USER32.SetClassLongA' D@Adressee, &GCL_HICON, D$wc.hIcon

      ; Number of Instructions:
        call 'USER32.SetDlgItemInt' D@Adressee, 110, D$InstructionsCounter, 0
      ; Number of Code and Data Labels:
        call 'USER32.SetDlgItemInt' D@Adressee, 111, D$DataLabelsCounter, 0
        call 'USER32.SetDlgItemInt' D@Adressee, 112, D$CodeLabelsCounter, 0

      ; Parsing Time:
        mov eax D$Time2 | sub eax D$Time1 | mov D@TotalTime eax
        call 'USER32.SetDlgItemInt' D@Adressee, 120, eax, 0
      ; Compile Time:
        mov eax D$Time3 | sub eax D$Time2 | add D@TotalTime eax
        call 'USER32.SetDlgItemInt' D@Adressee, 121, eax, 0
      ; Creation Time:
        mov eax D$Time4 | sub eax D$Time3 | add D@TotalTime eax
        call 'USER32.SetDlgItemInt' D@Adressee, 122, eax, 0
      ; Total Time:
        call 'USER32.SetDlgItemInt' D@Adressee, 129, D@TotalTime, 0

      ; Source Size:
        call 'USER32.SetDlgItemInt' D@Adressee, 130, D$SrcEditor.SourceLen, 0
      ; Code Size:
        call 'USER32.SetDlgItemInt' D@Adressee, 131, D$LenOfCode, 0
      ; Total Size:
        mov eax D$LenOfCode | add eax D$SrcEditor.SourceLen
        call 'USER32.SetDlgItemInt' D@Adressee, 139, eax, 0

        call WritePE | call RecordMRU
        On D$BookMarks > 0, call SaveBookMarks

        If B$UnusedSymbolsWanted = &TRUE
            call DisplayUnusedSymbolsDialog D@Adressee
        Else
            mov D$UnusedCodeIndex 0, D$UnusedDataIndex 0
        End_If

    ..Else
        popad | mov eax &FALSE | ExitP

    ..End_If

    popad | mov eax &TRUE
EndP
































































































