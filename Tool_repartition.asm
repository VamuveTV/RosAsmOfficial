TITLE Tool_repartition


;;
    TestRepartition
;;


___________________________________________________________________________________________________________________
____________________________________________________________________________________________

;;
  This test is for viewing the Records distribution, in the CheckSums Table.
  
  The first Pixels square shows the occupied Records in the first half Part of
  the Table (black Pixels). The occupied Records, in the second half of the
  Table are represented by red Pixels. They, of course, come in the form of
  a red _line_.
  
  The actual distribution seems to be pretty close to a good random one.
;;

      ; Comment out to have the total number of Pixel and how many Linked Records:
      ; (On RosAsm, for V.1.24e: 64,536 // 313)

      ; Hexprint D$CheckSumsPixelsCount
      ; hexprint D$CheckSumsLinkedRecordsPixels

;;
  __________________________
  Results on RosAsm V.1.25d:
  
  Total = 019D9 = 6617
  Links =  0139 =  313

  Total of available Records in the Table first half = 010000 = 65536

  6617 / 65536 = 10.09 % of the Table is occupied by Records(+Linked Records)

  313 / 6617 = 4.73 % of the Records require a linkage
  
  In short: 5% of the Records are Linked when 10% of the table first half is occupied
;;

Proc TestRepartition:
    Arguments @hWndMain, @hEdit, @pMsgStruct
    Local @hDC, @ctx, @CheckSumsPixelsCount, @CheckSumsLinkedRecordsPixels
    Structure @PAINTSTRUCT 64, @PAINTSTRUCT.hdcDis 0
    Uses ecx, edx, esi, ebx

    mov D@CheckSumsPixelsCount 0, D@CheckSumsLinkedRecordsPixels 0

    call 'Rosmem.ZeroMemory' D@PAINTSTRUCT, Size_of_PAINTSTRUCT
    call 'User32.BeginPaint' D@hEdit, D@PAINTSTRUCT | mov D@hDC eax

    mov esi CheckSumsRecords
    Do
        mov eax D$esi+SymData.dwLowCheckSum64Dis | or eax D$esi+SymData.dwHighCheckSum64Dis;4
        If eax <> 0
            mov eax esi | sub eax CheckSumsRecords | shr eax 4 ; divide by 16 (Size_Of_SymData)
            mov ebx eax | shr eax 8 ; divide by 256
            and ebx 0FF
            inc D@CheckSumsPixelsCount
            call 'GDI32.SetPixel' D@hDC, eax, ebx, 0
        End_If
        add esi Size_Of_SymData;16
    Loop_Until esi => CheckSumsLinkedRecords

    Do
        mov eax D$esi+SymData.dwLowCheckSum64Dis | or eax D$esi+SymData.dwHighCheckSum64Dis;4
        If eax <> 0
            mov eax esi | sub eax CheckSumsLinkedRecords | shr eax 4 ; divide by 16 (Size_Of_SymData)
            mov ebx eax | shr eax 8 ; divide by 256
            and ebx 0FF | add eax 256;0100
            inc D@CheckSumsPixelsCount
            inc D@CheckSumsLinkedRecordsPixels
            call 'GDI32.SetPixel' D@hDC, ebx, eax, 0FF
        End_If
        add esi Size_Of_SymData;16
    Loop_Until esi => PointerToCheckSumsLinkedRecords

    call 'GDI32.RestoreDC' D@hDC, D@ctx
    call 'USER32.ReleaseDC' D@hEdit, D@hDC
    call 'USER32.EndPaint' D@hEdit, D@PAINTSTRUCT

    If D@CheckSumsPixelsCount > 0
       call WaitForUserAction D@hWndMain, D@pMsgStruct
    Else
        call 'USER32.MessageBoxA' 0, {"The Symbolics'CheckSums'Table can be viewed only after a Compilation.", 0},
                                     {'Nothing to show', 0}, &MB_OK
    End_If

EndP
___________________________________________________________________________________________________________________






























































































