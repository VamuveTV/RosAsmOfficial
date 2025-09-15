TITLE DelayFunctionKiller


;;
    Functions used
    
    KillDelayedFunctions
    IsItDelayFunction01     KillDelayFunction01
    IsItDelayFunction02
    IsItDelayFunction03     KillDelayFunction03
    IsItDelayFunction04     GetDelayLoad_LoaderFunction     GetDelayLoad_TailFunction
    
    IsAddressInsidePE

;;



; this crap mainly is found on user32.dll
;;

http://msdn.microsoft.com/pt-br/library/2b054ds4.aspx
http://msdn.microsoft.com/pt-br/library/8yfshtha.aspx
http://msdn.microsoft.com/pt-br/library/151kt790.aspx

    __delayLoadHelper is now __delayLoadHelper2

    __pfnDliNotifyHook is now __pfnDliNotifyHook2

    __pfnDliFailureHook is now __pfnDliFailureHook2

    __FUnloadDelayLoadedDLL is now __FUnloadDelayLoadedDLL2

 If you have multiple versions of Visual C++ on your computer, make sure the linker matches delayimp.lib.
 If there is a mismatch, you will get a linker error reporting either ___delayLoadHelper2@8 or ___delayLoadHelper@8 as an unresolved external symbol.
 The former implies a new linker with an old delayimp.lib, and the latter implies an old linker with a new delayimp.lib.

If you get an unresolved linker error, run dumpbin /linkermember:1 on the delayimp.lib that you expect to contain the helper function to see which helper
function is defined instead. The helper function could also be defined in an object file; run dumpbin /symbols and look for delayLoadHelper(2).

If you know you have the Visual C++ 6.0 linker, then:

    Run dumpbin on the delay load helper's .lib or .obj file to determine whether it defines __delayLoadHelper2. If not, the link will fail.

    Define __delayLoadHelper in the delay load helper's .lib or .obj file.

User-Defined Helper Function

If you defined your own helper function and are using the current version of Visual C++, do the following:

    Rename the helper function to __delayLoadHelper2.

    Since the pointers in the delay descriptor (ImgDelayDescr in delayimp.h) have been changed from absolute addresses (VAs) to relative addresses (RVAs) to work
    as expected in both 32- and 64-bit programs, you need to convert these back to pointers. A new function has been introduced: PFromRva, found in delayhlp.cpp.
    You can use this function on each of the fields in the descriptor to convert them back to either 32- or 64-bit pointers.
    The default delay load helper function continues to be a good template to use as an example.

 The __HrLoadAllImportsForDll function, which is defined in delayhlp.cpp, tells the linker to load all imports from a DLL that was specified with the /delayload linker option.

Loading all imports allows you to put error handling in one place in your code and not have to use exception handling around the actual calls to the imports. It also avoids a situation where your application fails partially through a process as a result of the helper code failing to load an import.

Calling __HrLoadAllImportsForDll does not change the behavior of hooks and error handling; see Error Handling and Notification for more information.

The DLL name passed to __HrLoadAllImportsForDll is compared to the name stored inside the DLL itself and is case sensitive.

The following example shows how to call __HrLoadAllImportsForDll:

if (FAILED(__HrLoadAllImportsForDll("delay1.dll"))) {
   printf ( "failed on snap load, exiting\n" );
   exit(2);


;;

Proc KillDelayedFunctions:
    Arguments @Address, @PEImgBase, @PEStart, @PEEnd, @pSectionMap
    Uses eax, esi, edi

    mov esi D@Address
    mov esi D$esi
    sub esi D@PEImgBase
    add esi D@PEStart

    call IsItDelayFunction01 esi, D@PEImgBase, D@PEStart, D@PEEnd, D@pSectionMap
    If eax = &TRUE
        call KillDelayFunction01 esi, D@PEStart, D@pSectionMap
        ExitP
    End_If

    call IsItDelayFunction02 esi, D@PEImgBase, D@PEStart, D@PEEnd, D@pSectionMap
    If eax = &TRUE
        mov eax eax
    End_If

    call IsItDelayFunction03 esi, D@PEImgBase, D@PEStart, D@PEEnd, D@pSectionMap ; 179 bytes
    If eax = &TRUE
        call KillDelayFunction03 esi, D@PEStart, D@pSectionMap
        ExitP
    End_If

    call IsItDelayFunction04 esi, D@PEImgBase, D@pSectionMap

EndP

____________________________________________________________________________________________

Proc IsItDelayFunction01:
    Arguments @Addresse, @PEImgBase, @PEStart, @PEEnd, @pSectionMap
    uses esi, ecx, edx

    mov esi D@Addresse
    xor eax eax

    ; 1st check the contents of the functions
;;
    Is it the code below ?
Code076387FB5: L7:
    mov eax Data0763B1000             ; B8 00 10 3B 76 Pointer to the IMAGE_DELAY_DESCRIPTOR.pIATDis (Must already be flkagged as IMPORT)
    jmp Code0763829DC                 ; E9 1D AA FF FF 

    Or, also the short jmp
    
Code0763ADEB4: O8:
    mov eax Data0763B1028             ; B8 28 10 3B 76  Pointer to the IMAGE_DELAY_DESCRIPTOR.pIATDis (Must already be flkagged as IMPORT)
jmp J2<  ; Code0763ADE7C              ; EB C1

;;

    On B$esi <> 0B8, ExitP ; This is not the code, exit
    mov ecx D$esi+1 ; See if 00 10 3B 76  is a pointer to the Delay Import Data
    sub ecx D@PEImgBase
    add ecx D@pSectionMap
    ; If the pointer was not flaged with IMPORT, exit
    On D$ecx <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24), ExitP
    add esi 5 ; Bypass the identifier byte (0B8) and the next dword (0763B1000)
    ; now we are in jmp Code0763829DC

    ; Go to the address of the next code
    .If B$esi = 0E9
        mov ecx D$esi+1 ; bypass the byte
        If ecx s 0
            add ecx 5 ; go to the end of the jmp Code0763829DC (E9 1D AA FF FF) we are at the last 0FF
            neg ecx
            sub esi ecx
        Else
            add ecx 5 ; go to the end of the jmp Code0763829DC (E9 1D AA FF FF) we are at the last 0FF
            add esi ecx
        End_If

    .Else_If B$esi = 0EB
        movzx ecx B$esi+1 ; bypass the byte
        mov edx ecx

        ; Try finding short jmp
        and ecx 00_1000_0000
        add esi 2

        If ecx = 00_1000_0000
            neg dl
            mov ecx edx
        End_If

        sub esi ecx

    .Else
        ExitP
    .End_If
;;
    On B$esi <> 0E9, ExitP ; If it is not a jmp CodeXXXXX, exit
    mov ecx D$esi+1 ; bypass the byte

    ; Go to the address of the next code
    If ecx s 0
        add ecx 5 ; go to the end of the jmp Code0763829DC (E9 1D AA FF FF) we are at the last 0FF
        neg ecx
        sub esi ecx
    Else
        add ecx 5 ; go to the end of the jmp Code0763829DC (E9 1D AA FF FF) we are at the last 0FF
        add esi ecx
    End_If
;;


;;
    Is it the code below ?

Code0763829DC: G0:
    push ecx                          ; 51 
    push edx                          ; 52 
    push eax                          ; 50 
    push Data0763AEC34                ; 68 34 EC 3A 76 Pointer to the start of IMAGE_DELAY_DESCRIPTOR
    call Code076382A3C                ; E8 53 00 00 00 ; The main delayLoadHelper function
    pop edx                           ; 5A 
    pop ecx                           ; 59 
    jmp eax                           ; FF E0 

;;

    On D$esi <> 068505251, ExitP ; (push ecx + push edx + push eax + 1st byte of the DwordPointer)
    add esi 4
    mov ecx D$esi ; get the Data0763AEC34 and see if the address points to a IMAGE_DELAY_DESCRIPTOR (Flagged all with IMPORTFLAG)
    sub ecx D@PEImgBase
    add ecx D@pSectionMap

    If_And D$ecx+IMAGE_DELAY_DESCRIPTOR.grAttrsDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.szNameDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.phmodDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.pIATDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.pINTDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.pBoundIATDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.pUnloadIATDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.dwTimeStampDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24)

        ExitP

    End_If

    add esi 4 ; Bypass the Data0763AEC34

    If_And B$esi <> 0E8, D$esi+5 <> 0E0FF595A ; (1st byte from call Code076382A3C + pop edx + pop ecx + jmp eax)
        ExitP
    End_If

    ; Follow call Code076382A3C

    mov ecx D$esi+1 ; Bypass the 0E8 (The 1st byte of the call instruction
    ; Go to the address of the next code

    If ecx s 0 ; Is ecx signed ? (Negative number)
        add ecx 5 ; go to the end of the call Code076382A3C ; E8 53 00 00 00 we are at the last 0FF
        neg ecx
        sub esi ecx
    Else
        add ecx 5 ; go to the end of the call Code076382A3C ; E8 53 00 00 00 we are at the last 0FF
        add esi ecx
    End_If

;;
    Is it the code below ?

Code076382A3C: P6:
    mov edi edi                       ; 8B FF 
    
Code076382A3E: P8:
    push ebp                          ; 55 
    mov ebp esp                       ; 8B EC 
    sub esp 028                       ; 83 EC 28 
    mov eax D$ebp+08                  ; 8B 45 08 
    push ebx                          ; 53 
    mov ebx D$eax+04                  ; 8B 58 04 
    push esi                          ; 56 
    mov esi D$eax+08                  ; 8B 70 08 
    push edi                          ; 57 
    mov edi D$ebp+0C                  ; 8B 7D 0C 
    sub edi D$eax+0C                  ; 2B 78 0C 
    mov eax D$eax+010                 ; 8B 40 10 
    mov ecx Data076380000                 ; B9 00 00 38 76 Points to the Start of the File 'MZ' DosHeader.e_magic
    sub edi ecx                       ; 2B F9 
    sar edi 02                        ; C1 FF 02 
    add esi ecx                       ; 03 F1 
    mov edx D$esi                     ; 8B 16 
    add ebx ecx                       ; 03 D9 
    lea eax D$eax+edi*4+Data076380000     ; 8D 84 B8 00 00 38 76  Points to the Start of the File 'MZ' DosHeader.e_magic
    mov ecx D$eax                     ; 8B 08 
    test ecx ecx                      ; 85 C9 
     | js Code076383C11               ; 0F 88 97 11 00 00 
    lea eax D$ecx+Data076380002       ; 8D 81 02 00 38 76 Points to DosHeader.e_cblp
    
Code076382A80: G4:
    test edx edx                      ; 85 D2 
    mov D$ebp-04 eax                  ; 89 45 FC 
     | je Code076383BBA               ; 0F 84 2F 11 00 00 
    
Code076382A8B: H5:
    push D$ebp-04                     ; FF 75 FC 
    push edx                          ; 52 
    call 'KERNEL32.GetProcAddress'    ; FF 15 A8 10 38 76 
    test eax eax                      ; 85 C0 
     | je Code076383C19               ; 0F 84 7C 11 00 00 
    
Code076382A9D: J3:
    mov ecx D$ebp+0C                  ; 8B 4D 0C 
    pop edi                           ; 5F 
    pop esi                           ; 5E 
    mov D$ecx  eax                    ; 89 01 
    pop ebx                           ; 5B 
    leave                             ; C9 
    ret 08                            ; C2 08 00
;;


   ; 1st check the initial data

    .If_And D$esi <> 08B55FF8B, D$esi+4 <> 028EC83EC, D$esi+8 <> 05308458B, D$esi+12 <> 05604588B, D$esi+16 <> 05708708B,
            D$esi+20 <> 02B0C7D8B, D$esi+24 <> 0408B0C78, W$esi+28 <> 0B910, D$esi+34 <> 0FFC1F92B, D$esi+38 <> 08BF10302,
            D$esi+42 <> 08DD90316, W$esi+46 <> 0B884, D$esi+52 <> 0C985088B, D$esi+56 <> 01197880F, D$esi+60 <> 0818D0000,
            D$esi+68 <> 04589D285, D$esi+72 <> 02F840FFC, D$esi+76 <> 0FF000011, D$esi+80 <> 0FF52FC75, B$esi+84 <> 015,
            D$esi+89 <> 0840FC085, D$esi+93 <> 0117C, D$esi+97 <> 05F0C4D8B, D$esi+101 <> 05B01895E, D$esi+105 <> 08C2C9
        ExitP
    .End_If

    ; Now we check the pointers
    mov ecx D$esi+30 ; offset image_base
    call IsAddressInsidePE ecx, D@PEImgBase, D@PEStart, D@PEEnd | On eax = &FALSE, ExitP
    sub ecx D@PEImgBase | add ecx D@PEStart
    On W$ecx = 'MZ', jmp L1> ; Is it DosHeader.e_magic ?
    On W$ecx = 'ZM', jmp L1> ; Is it the older version of DosHeader.e_magic ?
        ExitP ; This is not the DosHeader.e_magic, Exit
    L1:

    mov ecx D$esi+48 ; offset image_base,
    call IsAddressInsidePE ecx, D@PEImgBase, D@PEStart, D@PEEnd | On eax = &FALSE, ExitP
    sub ecx D@PEImgBase | add ecx D@PEStart
    On W$ecx = 'MZ', jmp L1> ; Is it DosHeader.e_magic ?
    On W$ecx = 'ZM', jmp L1> ; Is it the older version of DosHeader.e_magic ?
        ExitP ; This is not the DosHeader.e_magic, Exit
    L1:

    mov ecx D$esi+64 ; offset image_base.bytes_in_last,
    call IsAddressInsidePE ecx, D@PEImgBase, D@PEStart, D@PEEnd | On eax = &FALSE, ExitP
    sub ecx D@PEImgBase | add ecx D@PEStart
    On W$ecx-2 = 'MZ', jmp L1> ; Is it DosHeader.e_magic ?
    On W$ecx-2 = 'ZM', jmp L1> ; Is it the older version of DosHeader.e_magic ?
        ExitP ; This is not the DosHeader.e_magic, Exit
    L1:


    mov ecx D$esi+85 ; offset GetProcAddress,
    call IsAddressInsidePE ecx, D@PEImgBase, D@PEStart, D@PEEnd | On eax = &FALSE, ExitP
    sub ecx D@PEImgBase | add ecx D@pSectionMap
    ; If the pointer was not flaged with IMPORT, exit
    On D$ecx <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24), ExitP

    mov eax &TRUE

EndP
____________________________________________________________________________________________

Proc KillDelayFunction01:
    Arguments @Addresse, @PEStart, @pSectionMap
    uses esi, ecx, edi, edx

    mov esi D@Addresse
    mov edi esi
    sub edi D@PEStart
    add edi D@pSectionMap
;;
    Flag the whole code that contains 10 bytes

    mov eax Data0763B1000             ; B8 00 10 3B 76 Pointer to the IMAGE_DELAY_DESCRIPTOR.pIATDis (Must already be flkagged as IMPORT)
    jmp Code0763829DC                 ; E9 1D AA FF FF 

    Or, also the short jmp
    
Code0763ADEB4: O8:
    mov eax Data0763B1028             ; B8 28 10 3B 76  Pointer to the IMAGE_DELAY_DESCRIPTOR.pIATDis (Must already be flkagged as IMPORT)
jmp J2<  ; Code0763ADE7C              ; EB C1
;;

    .If B$esi+5 = 0E9
        mov ecx 10
        Do | mov B$edi KILLFLAG | inc edi | dec ecx | Loop_Until ecx = 0

        ; Go to the adrress of the jmp
        mov ecx D$esi+6
        add esi 5 ; Point to jmp Code0763829DC

        ; Go to the address of the next code
        If ecx s 0
            add ecx 5 ; go to the end of the jmp Code0763829DC (E9 1D AA FF FF) we are at the last 0FF
            neg ecx
            sub esi ecx
        Else
            add ecx 5 ; go to the end of the jmp Code0763829DC (E9 1D AA FF FF) we are at the last 0FF
            add esi ecx
        End_If
    .Else_If B$esi+5 = 0EB
        mov ecx 7
        Do | mov B$edi KILLFLAG | inc edi | dec ecx | Loop_Until ecx = 0

        add esi 5
        movzx ecx B$esi+1 ; bypass the byte

        mov edx ecx

        ; Try finding short jmp
        and ecx 00_1000_0000
        add esi 2

        If ecx = 00_1000_0000
            neg dl
            mov ecx edx
        End_If

        sub esi ecx


    .End_If

;;
    Flag the code below that contains 17 bytes

Code0763829DC: G0:
    push ecx                          ; 51 
    push edx                          ; 52 
    push eax                          ; 50 
    push Data0763AEC34                ; 68 34 EC 3A 76 Pointer to the start of IMAGE_DELAY_DESCRIPTOR
    call Code076382A3C                ; E8 53 00 00 00 
    pop edx                           ; 5A 
    pop ecx                           ; 59 
    jmp eax                           ; FF E0 

;;

    mov edi esi
    sub edi D@PEStart
    add edi D@pSectionMap

    mov ecx 17
    Do | mov B$edi KILLFLAG | inc edi | dec ecx | Loop_Until ecx = 0

    ; Follow call Code076382A3C

    add esi 8
    mov ecx D$esi+1 ; Bypass the 0E8 (The 1st byte of the call instruction
    ; Go to the address of the next code

    If ecx s 0 ; Is ecx signed ? (Negative number)
        add ecx 5 ; go to the end of the call Code076382A3C ; E8 53 00 00 00 we are at the last 0FF
        neg ecx
        sub esi ecx
    Else
        add ecx 5 ; go to the end of the call Code076382A3C ; E8 53 00 00 00 we are at the last 0FF
        add esi ecx
    End_If

;;
  Flag the code below that contains 109 bytes

Code076382A3C: P6:
    mov edi edi                       ; 8B FF 
    
Code076382A3E: P8:
    push ebp                          ; 55 
    mov ebp esp                       ; 8B EC 
    sub esp 028                       ; 83 EC 28 
    (...)
    ret 08                            ; C2 08 00
;;

    mov edi esi
    sub edi D@PEStart
    add edi D@pSectionMap

    mov ecx 109
    Do | mov B$edi KILLFLAG | inc edi | dec ecx | Loop_Until ecx = 0

EndP

____________________________________________________________________________________________

Proc IsItDelayFunction02:
    Arguments @Addresse, @PEImgBase, @PEStart, @PEEnd, @pSectionMap
    uses esi, ecx, edx

    mov esi D@Addresse
    xor eax eax

    ; 1st check the contents of the functions
;;
    Is it the code below ?
Code076387FB5: L7:
    mov eax Data0763B1000             ; B8 00 10 3B 76 Pointer to the IMAGE_DELAY_DESCRIPTOR.pIATDis (Must already be flkagged as IMPORT)
    jmp Code0763829DC                 ; E9 1D AA FF FF 

    Or, also the short jmp
    
Code0763ADEB4: O8:
    mov eax Data0763B1028             ; B8 28 10 3B 76  Pointer to the IMAGE_DELAY_DESCRIPTOR.pIATDis (Must already be flkagged as IMPORT)
jmp J2<  ; Code0763ADE7C              ; EB C1

;;

    On B$esi <> 0B8, ExitP ; This is not the code, exit
    mov ecx D$esi+1 ; See if 00 10 3B 76  is a pointer to the Delay Import Data
    sub ecx D@PEImgBase
    add ecx D@pSectionMap
    ; If the pointer was not flaged with IMPORT, exit
    On D$ecx <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24), ExitP
    add esi 5 ; Bypass the identifier byte (0B8) and the next dword (0763B1000)
    ; now we are in jmp Code0763829DC

    ; Go to the address of the next code
    .If B$esi = 0E9
        mov ecx D$esi+1 ; bypass the byte
        If ecx s 0
            add ecx 5 ; go to the end of the jmp Code0763829DC (E9 1D AA FF FF) we are at the last 0FF
            neg ecx
            sub esi ecx
        Else
            add ecx 5 ; go to the end of the jmp Code0763829DC (E9 1D AA FF FF) we are at the last 0FF
            add esi ecx
        End_If

    .Else_If B$esi = 0EB
        movzx ecx B$esi+1 ; bypass the byte
        mov edx ecx

        ; Try finding short jmp
        and ecx 00_1000_0000
        add esi 2

        If ecx = 00_1000_0000
            neg dl
            mov ecx edx
        End_If

        sub esi ecx

    .Else
        ExitP
    .End_If
;;
    On B$esi <> 0E9, ExitP ; If it is not a jmp CodeXXXXX, exit
    mov ecx D$esi+1 ; bypass the byte

    ; Go to the address of the next code
    If ecx s 0
        add ecx 5 ; go to the end of the jmp Code0763829DC (E9 1D AA FF FF) we are at the last 0FF
        neg ecx
        sub esi ecx
    Else
        add ecx 5 ; go to the end of the jmp Code0763829DC (E9 1D AA FF FF) we are at the last 0FF
        add esi ecx
    End_If
;;


;;
    Is it the code below ?

Code0763829DC: G0:
    push ecx                          ; 51 
    push edx                          ; 52 
    push eax                          ; 50 
    push Data0763AEC34                ; 68 34 EC 3A 76 Pointer to the start of IMAGE_DELAY_DESCRIPTOR
    call Code076382A3C                ; E8 53 00 00 00 ; The main delayLoadHelper function
    pop edx                           ; 5A 
    pop ecx                           ; 59 
    jmp eax                           ; FF E0 

;;

    On D$esi <> 068505251, ExitP ; (push ecx + push edx + push eax + 1st byte of the DwordPointer)
    add esi 4
    mov ecx D$esi ; get the Data0763AEC34 and see if the address points to a IMAGE_DELAY_DESCRIPTOR (Flagged all with IMPORTFLAG)
    sub ecx D@PEImgBase
    add ecx D@pSectionMap

    If_And D$ecx+IMAGE_DELAY_DESCRIPTOR.grAttrsDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.szNameDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.phmodDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.pIATDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.pINTDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.pBoundIATDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.pUnloadIATDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.dwTimeStampDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24)

        ExitP

    End_If

    add esi 4 ; Bypass the Data0763AEC34

    If_And B$esi <> 0E8, D$esi+5 <> 0E0FF595A ; (1st byte from call Code076382A3C + pop edx + pop ecx + jmp eax)
        ExitP
    End_If

    ; Follow call Code076382A3C

    mov ecx D$esi+1 ; Bypass the 0E8 (The 1st byte of the call instruction
    ; Go to the address of the next code

    If ecx s 0 ; Is ecx signed ? (Negative number)
        add ecx 5 ; go to the end of the call Code076382A3C ; E8 53 00 00 00 we are at the last 0FF
        neg ecx
        sub esi ecx
    Else
        add ecx 5 ; go to the end of the call Code076382A3C ; E8 53 00 00 00 we are at the last 0FF
        add esi ecx
    End_If

;;
    Is it the code below ?

Code076382A3C: P6:
    mov edi edi                       ; 8B FF 
    
Code076382A3E: P8:
    push ebp                          ; 55 
    mov ebp esp                       ; 8B EC 
    sub esp 028                       ; 83 EC 28 
    mov eax D$ebp+08                  ; 8B 45 08 
    push ebx                          ; 53 
    mov ebx D$eax+04                  ; 8B 58 04 
    push esi                          ; 56 
    mov esi D$eax+08                  ; 8B 70 08 
    push edi                          ; 57 
    mov edi D$ebp+0C                  ; 8B 7D 0C 
    sub edi D$eax+0C                  ; 2B 78 0C 
    mov eax D$eax+010                 ; 8B 40 10 
    mov ecx Data076380000                 ; B9 00 00 38 76 Points to the Start of the File 'MZ' DosHeader.e_magic
    sub edi ecx                       ; 2B F9 
    sar edi 02                        ; C1 FF 02 
    add esi ecx                       ; 03 F1 
    mov edx D$esi                     ; 8B 16 
    add ebx ecx                       ; 03 D9 
    lea eax D$eax+edi*4+Data076380000     ; 8D 84 B8 00 00 38 76  Points to the Start of the File 'MZ' DosHeader.e_magic
    mov ecx D$eax                     ; 8B 08 
    test ecx ecx                      ; 85 C9 
     | js Code076383C11               ; 0F 88 97 11 00 00 
    lea eax D$ecx+Data076380002       ; 8D 81 02 00 38 76 Points to DosHeader.e_cblp
    
Code076382A80: G4:
    test edx edx                      ; 85 D2 
    mov D$ebp-04 eax                  ; 89 45 FC 
     | je Code076383BBA               ; 0F 84 2F 11 00 00 
    
Code076382A8B: H5:
    push D$ebp-04                     ; FF 75 FC 
    push edx                          ; 52 
    call 'KERNEL32.GetProcAddress'    ; FF 15 A8 10 38 76 
    test eax eax                      ; 85 C0 
     | je Code076383C19               ; 0F 84 7C 11 00 00 
    
Code076382A9D: J3:
    mov ecx D$ebp+0C                  ; 8B 4D 0C 
    pop edi                           ; 5F 
    pop esi                           ; 5E 
    mov D$ecx  eax                    ; 89 01 
    pop ebx                           ; 5B 
    leave                             ; C9 
    ret 08                            ; C2 08 00
;;


   ; 1st check the initial data

    .If_And D$esi <> 08B55FF8B, D$esi+4 <> 028EC83EC, D$esi+8 <> 05308458B, D$esi+12 <> 05604588B, D$esi+16 <> 05708708B,
            D$esi+20 <> 02B0C7D8B, D$esi+24 <> 0408B0C78, W$esi+28 <> 0B910, D$esi+34 <> 0FFC1F92B, D$esi+38 <> 08BF10302,
            D$esi+42 <> 08DD90316, W$esi+46 <> 0B884, D$esi+52 <> 0C985088B, D$esi+56 <> 01197880F, D$esi+60 <> 0818D0000,
            D$esi+68 <> 04589D285, D$esi+72 <> 02F840FFC, D$esi+76 <> 0FF000011, D$esi+80 <> 0FF52FC75, B$esi+84 <> 015,
            D$esi+89 <> 0840FC085, D$esi+93 <> 0117C, D$esi+97 <> 05F0C4D8B, D$esi+101 <> 05B01895E, D$esi+105 <> 08C2C9
        ExitP
    .End_If

    ; Now we check the pointers
    mov ecx D$esi+30 ; offset image_base
    call IsAddressInsidePE ecx, D@PEImgBase, D@PEStart, D@PEEnd | On eax = &FALSE, ExitP
    sub ecx D@PEImgBase | add ecx D@PEStart
    On W$ecx = 'MZ', jmp L1> ; Is it DosHeader.e_magic ?
    On W$ecx = 'ZM', jmp L1> ; Is it the older version of DosHeader.e_magic ?
        ExitP ; This is not the DosHeader.e_magic, Exit
    L1:

    mov ecx D$esi+48 ; offset image_base,
    call IsAddressInsidePE ecx, D@PEImgBase, D@PEStart, D@PEEnd | On eax = &FALSE, ExitP
    sub ecx D@PEImgBase | add ecx D@PEStart
    On W$ecx = 'MZ', jmp L1> ; Is it DosHeader.e_magic ?
    On W$ecx = 'ZM', jmp L1> ; Is it the older version of DosHeader.e_magic ?
        ExitP ; This is not the DosHeader.e_magic, Exit
    L1:

    mov ecx D$esi+64 ; offset image_base.bytes_in_last,
    call IsAddressInsidePE ecx, D@PEImgBase, D@PEStart, D@PEEnd | On eax = &FALSE, ExitP
    sub ecx D@PEImgBase | add ecx D@PEStart
    On W$ecx-2 = 'MZ', jmp L1> ; Is it DosHeader.e_magic ?
    On W$ecx-2 = 'ZM', jmp L1> ; Is it the older version of DosHeader.e_magic ?
        ExitP ; This is not the DosHeader.e_magic, Exit
    L1:


    mov ecx D$esi+85 ; offset GetProcAddress,
    call IsAddressInsidePE ecx, D@PEImgBase, D@PEStart, D@PEEnd | On eax = &FALSE, ExitP
    sub ecx D@PEImgBase
    add ecx D@pSectionMap
    ; If the pointer was not flaged with IMPORT, exit
    On D$ecx <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24), ExitP

    mov eax &TRUE

EndP

____________________________________________________________________________________________

Proc IsItDelayFunction03:
    Arguments @Addresse, @PEImgBase, @PEStart, @PEEnd, @pSectionMap
    uses esi, ecx, edx

    mov esi D@Addresse
    xor eax eax

    ; 1st check the contents of the functions
;;
    Is it the code below ?
Code076387FB5: L7:
    mov eax Data0763B1000             ; B8 00 10 3B 76 Pointer to the IMAGE_DELAY_DESCRIPTOR.pIATDis (Must already be flkagged as IMPORT)
    jmp Code0763829DC                 ; E9 1D AA FF FF 

    Or, also the short jmp
    
Code0763ADEB4: O8:
    mov eax Data0763B1028             ; B8 28 10 3B 76  Pointer to the IMAGE_DELAY_DESCRIPTOR.pIATDis (Must already be flkagged as IMPORT)
jmp J2<  ; Code0763ADE7C              ; EB C1

;;

    On B$esi <> 0B8, ExitP ; This is not the code, exit
    mov ecx D$esi+1 ; See if 00 10 3B 76  is a pointer to the Delay Import Data
    sub ecx D@PEImgBase
    add ecx D@pSectionMap
    ; If the pointer was not flaged with IMPORT, exit
    On D$ecx <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24), ExitP
    add esi 5 ; Bypass the identifier byte (0B8) and the next dword (0763B1000)
    ; now we are in jmp Code0763829DC

    ; Go to the address of the next code
    .If B$esi = 0E9
        mov ecx D$esi+1 ; bypass the byte
        If ecx s 0
            add ecx 5 ; go to the end of the jmp Code0763829DC (E9 1D AA FF FF) we are at the last 0FF
            neg ecx
            sub esi ecx
        Else
            add ecx 5 ; go to the end of the jmp Code0763829DC (E9 1D AA FF FF) we are at the last 0FF
            add esi ecx
        End_If

    .Else_If B$esi = 0EB
        movzx ecx B$esi+1 ; bypass the byte
        mov edx ecx

        ; Try finding short jmp
        and ecx 00_1000_0000
        add esi 2

        If ecx = 00_1000_0000
            neg dl
            mov ecx edx
        End_If

        sub esi ecx

    .Else
        ExitP
    .End_If
;;
    On B$esi <> 0E9, ExitP ; If it is not a jmp CodeXXXXX, exit
    mov ecx D$esi+1 ; bypass the byte

    ; Go to the address of the next code
    If ecx s 0
        add ecx 5 ; go to the end of the jmp Code0763829DC (E9 1D AA FF FF) we are at the last 0FF
        neg ecx
        sub esi ecx
    Else
        add ecx 5 ; go to the end of the jmp Code0763829DC (E9 1D AA FF FF) we are at the last 0FF
        add esi ecx
    End_If
;;


;;
    Is it the code below ?

Code07E43D09A: J0:
    push ecx                          ; 51 
    push edx                          ; 52 
    push eax                          ; 50 
    push 07E46E34C                    ; 68 4C E3 46 7E  Pointer to the start of IMAGE_DELAY_DESCRIPTOR
    call Code07E43D0B0                ; E8 09 00 00 00 ; The main delayLoadHelper function
    pop edx                           ; 5A 
    pop ecx                           ; 59 
    jmp eax                           ; FF E0 

;;

    On D$esi <> 068505251, ExitP ; (push ecx + push edx + push eax + 1st byte of the DwordPointer)
    add esi 4
    mov ecx D$esi ; get the Data0763AEC34 and see if the address points to a IMAGE_DELAY_DESCRIPTOR (Flagged all with IMPORTFLAG)
    sub ecx D@PEImgBase
    add ecx D@pSectionMap

    If_And D$ecx+IMAGE_DELAY_DESCRIPTOR.grAttrsDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.szNameDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.phmodDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.pIATDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.pINTDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.pBoundIATDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.pUnloadIATDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.dwTimeStampDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24)

        ExitP

    End_If

    add esi 4 ; Bypass the Data0763AEC34

    If_And B$esi <> 0E8, D$esi+5 <> 0E0FF595A ; (1st byte from call Code076382A3C + pop edx + pop ecx + jmp eax)
        ExitP
    End_If

    ; Follow call Code07E43D0B0

    mov ecx D$esi+1 ; Bypass the 0E8 (The 1st byte of the call instruction
    ; Go to the address of the next code

    If ecx s 0 ; Is ecx signed ? (Negative number)
        add ecx 5 ; go to the end of the call Code07E43D0B0 ; E8 53 00 00 00 we are at the last 0FF
        neg ecx
        sub esi ecx
    Else
        add ecx 5 ; go to the end of the call Code07E43D0B0 ; E8 53 00 00 00 we are at the last 0FF
        add esi ecx
    End_If

;;
    Is it the code below ?

Code07E43D0B0: L2:
    mov edi edi                       ; 8B FF 
    
Code07E43D0B2: L4:
    push ebp                          ; 55 
    mov ebp esp                       ; 8B EC 
    sub esp 028                       ; 83 EC 28 
    mov eax D$ebp+08                  ; 8B 45 08 
    push ebx                          ; 53 
    mov ebx D$eax+04                  ; 8B 58 04 
    push esi                          ; 56 
    mov esi D$eax+08                  ; 8B 70 08 
    push edi                          ; 57 
    mov edi D$ebp+0C                  ; 8B 7D 0C 
    sub edi D$eax+0C                  ; 2B 78 0C 
    mov eax D$eax+010                 ; 8B 40 10 
    mov ecx 07E410000                 ; B9 00 00 41 7E  Points to the Start of the File 'MZ' DosHeader.e_magic
    sub edi ecx                       ; 2B F9 
    sar edi 02                        ; C1 FF 02 
    add esi ecx                       ; 03 F1 
    mov edx D$esi                     ; 8B 16 
    add ebx ecx                       ; 03 D9 
    lea eax D$eax+edi*4+07E410000     ; 8D 84 B8 00 00 41 7E   Points to the Start of the File 'MZ' DosHeader.e_magic
    mov ecx D$eax                     ; 8B 08 
    test ecx ecx                      ; 85 C9 
     | js N1>  ; Code07E43D163        ; 78 79 
    lea eax D$ecx+Data07E410002       ; 8D 81 02 00 41 7E  Points to DosHeader.e_cblp
    
Code07E43D0F0: B6:
    test edx edx                      ; 85 D2 
    mov D$ebp-04 eax                  ; 89 45 FC 
     | jne K5>  ; Code07E43D149       ; 75 52 
    push ebx                          ; 53 
    call 'KERNEL32.LoadLibraryA'      ; FF 15 F4 12 41 7E 
    mov edi eax                       ; 8B F8 
    test edi edi                      ; 85 FF 
    mov D$ebp+08 edi                  ; 89 7D 08 
     | je N6>  ; Code07E43D168        ; 74 61 
    push 00                           ; 6A 00 
    push edi                          ; 57 
    push esi                          ; 56 
    call 'KERNEL32.InterlockedCompareExchange'  ; FF 15 C4 12 41 7E 
    mov esi eax                       ; 8B F0 
    test esi esi                      ; 85 F6 
     | jne Code07E44E2EB              ; 0F 85 D0 11 01 00 
    push 08                           ; 6A 08 
    pop ecx                           ; 59 
    lea edi D$ebp-024                 ; 8D 7D DC 
    rep stosd                         ; F3 AB 
    mov eax D$ebp+08                  ; 8B 45 08 
    mov D$ebp-010 eax                 ; 89 45 F0 
    mov eax D$Data07E4717E8           ; A1 E8 17 47 7E 
    test eax eax                      ; 85 C0 
    mov D$ebp-028 024                 ; C7 45 D8 24 00 00 00 
    mov D$ebp-01C ebx                 ; 89 5D E4 
     | jne Code07E44E2DE              ; 0F 85 9E 11 01 00 
    
Code07E43D140: J6:
    cmp D$ebp+08 00                   ; 83 7D 08 00 
     | je N6>  ; Code07E43D168        ; 74 22 
    mov edx D$ebp+08                  ; 8B 55 08 
    
Code07E43D149: K5:
    push D$ebp-04                     ; FF 75 FC 
    push edx                          ; 52 
    call 'KERNEL32.GetProcAddress'    ; FF 15 3C 13 41 7E 
    test eax eax                      ; 85 C0 
     | je N6>  ; Code07E43D168        ; 74 11 
    
Code07E43D157: L9:
    mov ecx D$ebp+0C                  ; 8B 4D 0C 
    pop edi                           ; 5F 
    pop esi                           ; 5E 
    mov D$ecx  eax                    ; 89 01 
    pop ebx                           ; 5B 
    leave                             ; C9 
    ret 08                            ; C2 08 00 
    
Code07E43D163: N1:
    movzx eax W$eax                   ; 0F B7 00 
jmp B6<  ; Code07E43D0F0              ; EB 88 
    
Code07E43D168: N6:
    push D$ebp-04                     ; FF 75 FC 
    push ebx                          ; 53 
    call 'KERNEL32.DelayLoadFailureHook'  ; E8 0E 10 03 00 
jmp L9<  ; Code07E43D157              ; EB E4 

;;


   ; 1st check the initial data

    .If_And D$esi <> 08B55FF8B, D$esi+4 <> 028EC83EC, D$esi+8 <> 05308458B, D$esi+12 <> 05604588B, D$esi+16 <> 05708708B,
            D$esi+20 <> 02B0C7D8B, D$esi+24 <> 0408B0C78, W$esi+28 <> 0B910, D$esi+34 <> 0FFC1F92B, D$esi+38 <> 08BF10302,
            D$esi+42 <> 08DD90316, W$esi+46 <> 0B884, D$esi+52 <> 0C985088B, D$esi+56 <> 01197880F, D$esi+60 <> 0818D0000,
            D$esi+68 <> 04589D285, D$esi+72 <> 02F840FFC, D$esi+76 <> 0FF000011, D$esi+80 <> 0FF52FC75, B$esi+84 <> 015,
            D$esi+89 <> 0840FC085, D$esi+93 <> 0117C, D$esi+97 <> 05F0C4D8B, D$esi+101 <> 05B01895E, D$esi+105 <> 08C2C9
        ExitP
    .End_If

    ; Now we check the pointers
    mov ecx D$esi+30 ; offset image_base
    call IsAddressInsidePE ecx, D@PEImgBase, D@PEStart, D@PEEnd | On eax = &FALSE, ExitP
    sub ecx D@PEImgBase | add ecx D@PEStart
    On W$ecx = 'MZ', jmp L1> ; Is it DosHeader.e_magic ?
    On W$ecx = 'ZM', jmp L1> ; Is it the older version of DosHeader.e_magic ?
        ExitP ; This is not the DosHeader.e_magic, Exit
    L1:

    mov ecx D$esi+48 ; offset image_base,
    call IsAddressInsidePE ecx, D@PEImgBase, D@PEStart, D@PEEnd | On eax = &FALSE, ExitP
    sub ecx D@PEImgBase | add ecx D@PEStart
    On W$ecx = 'MZ', jmp L1> ; Is it DosHeader.e_magic ?
    On W$ecx = 'ZM', jmp L1> ; Is it the older version of DosHeader.e_magic ?
        ExitP ; This is not the DosHeader.e_magic, Exit
    L1:

    mov ecx D$esi+60 ; offset image_base.bytes_in_last,
    call IsAddressInsidePE ecx, D@PEImgBase, D@PEStart, D@PEEnd | On eax = &FALSE, ExitP
    sub ecx D@PEImgBase | add ecx D@PEStart
    On W$ecx-2 = 'MZ', jmp L1> ; Is it DosHeader.e_magic ?
    On W$ecx-2 = 'ZM', jmp L1> ; Is it the older version of DosHeader.e_magic ?
        ExitP ; This is not the DosHeader.e_magic, Exit
    L1:


    mov ecx D$esi+159 ; offset GetProcAddress,
    call IsAddressInsidePE ecx, D@PEImgBase, D@PEStart, D@PEEnd | On eax = &FALSE, ExitP
    sub ecx D@PEImgBase
    add ecx D@pSectionMap
    ; If the pointer was not flaged with IMPORT, exit
    On D$ecx <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24), ExitP

    mov eax &TRUE

EndP

____________________________________________________________________________________________

Proc KillDelayFunction03:
    Arguments @Addresse, @PEStart, @pSectionMap
    uses esi, ecx, edi, edx

    mov esi D@Addresse
    mov edi esi
    sub edi D@PEStart
    add edi D@pSectionMap
;;
    Flag the whole code that contains 10 bytes

    mov eax Data0763B1000             ; B8 00 10 3B 76 Pointer to the IMAGE_DELAY_DESCRIPTOR.pIATDis (Must already be flkagged as IMPORT)
    jmp Code0763829DC                 ; E9 1D AA FF FF 

    Or, also the short jmp
    
Code0763ADEB4: O8:
    mov eax Data0763B1028             ; B8 28 10 3B 76  Pointer to the IMAGE_DELAY_DESCRIPTOR.pIATDis (Must already be flkagged as IMPORT)
jmp J2<  ; Code0763ADE7C              ; EB C1
;;

    .If B$esi+5 = 0E9
        mov ecx 10
        Do | mov B$edi KILLFLAG | inc edi | dec ecx | Loop_Until ecx = 0

        ; Go to the adrress of the jmp
        mov ecx D$esi+6
        add esi 5 ; Point to jmp Code0763829DC

        ; Go to the address of the next code
        If ecx s 0
            add ecx 5 ; go to the end of the jmp Code0763829DC (E9 1D AA FF FF) we are at the last 0FF
            neg ecx
            sub esi ecx
        Else
            add ecx 5 ; go to the end of the jmp Code0763829DC (E9 1D AA FF FF) we are at the last 0FF
            add esi ecx
        End_If
    .Else_If B$esi+5 = 0EB
        mov ecx 7
        Do | mov B$edi KILLFLAG | inc edi | dec ecx | Loop_Until ecx = 0

        add esi 5
        movzx ecx B$esi+1 ; bypass the byte

        mov edx ecx

        ; Try finding short jmp
        and ecx 00_1000_0000
        add esi 2

        If ecx = 00_1000_0000
            neg dl
            mov ecx edx
        End_If

        sub esi ecx


    .End_If

;;
    Flag the code below that contains 17 bytes

Code0763829DC: G0:
    push ecx                          ; 51 
    push edx                          ; 52 
    push eax                          ; 50 
    push Data0763AEC34                ; 68 34 EC 3A 76 Pointer to the start of IMAGE_DELAY_DESCRIPTOR
    call Code076382A3C                ; E8 53 00 00 00 
    pop edx                           ; 5A 
    pop ecx                           ; 59 
    jmp eax                           ; FF E0 

;;

    mov edi esi
    ;sub edi D$DisImageBase
    sub edi D@PEStart
    add edi D@pSectionMap

    mov ecx 17
    Do | mov B$edi KILLFLAG | inc edi | dec ecx | Loop_Until ecx = 0

    ; Follow call Code076382A3C

    add esi 8
    mov ecx D$esi+1 ; Bypass the 0E8 (The 1st byte of the call instruction
    ; Go to the address of the next code

    If ecx s 0 ; Is ecx signed ? (Negative number)
        add ecx 5 ; go to the end of the call Code076382A3C ; E8 53 00 00 00 we are at the last 0FF
        neg ecx
        sub esi ecx
    Else
        add ecx 5 ; go to the end of the call Code076382A3C ; E8 53 00 00 00 we are at the last 0FF
        add esi ecx
    End_If

;;
  Flag the code below that contains 179 bytes (Untill the ret 08)

Code076382A3C: P6:
    mov edi edi                       ; 8B FF 
    
Code076382A3E: P8:
    push ebp                          ; 55 
    mov ebp esp                       ; 8B EC 
    sub esp 028                       ; 83 EC 28 
    (...)
    ret 08                            ; C2 08 00
;;

    mov edi esi
    sub edi D@PEStart
    add edi D@pSectionMap

    mov ecx 179
    Do | mov B$edi KILLFLAG | inc edi | dec ecx | Loop_Until ecx = 0

EndP

____________________________________________________________________________________________


Proc IsItDelayFunction04:
    Arguments @Addresse, @PEImgBase, @pSectionMap
    Local @pOutputLoader, @pOutputLoaderSize, @pOutputTailLoader, @pOutputTailLoaderSize
    Uses esi, ecx, edx

    mov D@pOutputLoader 0
    mov D@pOutputLoaderSize 0
    lea eax D@pOutputLoader
    lea ecx D@pOutputLoaderSize
    call GetDelayLoad_LoaderFunction D@Addresse, eax, ecx, D@PEImgBase, D@pSectionMap
    On eax = 0, ExitP

    ; eax now points to the "Tail" function. let큦 see if it is also a valid one.
    mov esi eax
    mov D@pOutputTailLoader 0
    mov D@pOutputTailLoaderSize 0
    lea eax D@pOutputTailLoader
    lea ecx D@pOutputTailLoaderSize
    call GetDelayLoad_TailFunction esi, eax, ecx, D@PEImgBase, D@pSectionMap
    On eax = 0, ExitP

EndP
____________________________________________________________________________________________

; 1st check the contents of the functions
;;

    The 1st function of any delayload is formed by a
    mov instruction whose register points to a global adress. The pointer is to the IMAGE_DELAY_DESCRIPTOR.pIATDis on the PE
    then it is followed by a jmp instruction (Short or long) to what is called a "tail" function, that is where the pointers
    to the DELAY_IMPORT_DESCRIPTOR and the main delayLoadHelper function works.
    
    So, let큦 identify this 1st step and if sucessfull, get it큦 size as well.

Examples:

    Is it the code below ?
Code076387FB5: L7:
    mov eax Data0763B1000             ; B8 00 10 3B 76 Pointer to the IMAGE_DELAY_DESCRIPTOR.pIATDis (Must already be flagged as IMPORT)
    jmp Code0763829DC                 ; E9 1D AA FF FF 

    Or, also the short jmp
    
Code0763ADEB4: O8:
    mov eax Data0763B1028             ; B8 28 10 3B 76  Pointer to the IMAGE_DELAY_DESCRIPTOR.pIATDis (Must already be flkagged as IMPORT)
jmp J2<  ; Code0763ADE7C              ; EB C1


With labels, the above instructions can be represented as:

 __imp_load__GetLayout@4 proc near

    mov     eax, offset __imp__GetLayout@4 ; GetLayout(x)
    jmp     __tailMerge_ext_ms_win_gdi_dc_l1_2_1_dll

__imp_load__GetLayout@4 endp


    GetDelayLoad_LoaderFunction Function

    Parameters:
        Addresse (in)       - Address of the PE file where the loader function starts.
                              It is located at IMAGE_DELAY_DESCRIPTOR.pIATDis+the start of the PE (The begin of MZ tag = DisImageBase)
        pOutputLoader  (out) - A pointer to a variable to store the inputed adress, it is just a place to we save the starting address of teh PE in case the function succeds
        pOutputLoaderSize (out) - A pointer to a variable to store the total size of the Loader function.

    Return Value:
        If the function suceeeds, it will return the pointer to the "tail" function and also will save the address of the Loader function and it큦 size
        If the function fails, it will return 0, meaning that the code is not a loader of the DelayLoader function. (or a unknown version of it)
;;

Proc GetDelayLoad_LoaderFunction:
    Arguments @Addresse, @pOutputLoader, @pOutputLoaderSize, @PEImgBase, @pSectionMap
    Uses esi, ecx, edx, ebx, edi

    xor eax eax
    mov esi D@Addresse

    On B$esi <> 0B8, ExitP ; This is not a Loader function, exit

    mov ecx D$esi+1 ; See if 00 10 3B 76  is a pointer to the Delay Import Data (IMAGE_DELAY_DESCRIPTOR)
    sub ecx D@PEImgBase
    ; and place it onto th sections map to we see if it was already properly flagged
    add ecx D@pSectionMap

    ; If the pointer was not flagged with IMPORT, exit
    On D$ecx <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24), ExitP
    add esi 5 ; Bypass the identifier byte (0B8) and the next dword (0763B1000). i.e: the short ot jmp to the "tail" function

    mov ebx esi
    mov edi D@pOutputLoader
    ; now we are in jmp Code0763829DC/Code0763ADE7C/__tailMerge_ext_ms_win_gdi_dc_l1_2_1_dll

    ; Go to the address of the next code and see if we are jmp short, long backward or forward

    .If B$esi = 0E9 ; Is it a long jmp ?
        mov ecx D$esi+1 ; bypass the byte
        If ecx s 0
            add ecx 5 ; go to the end of the jmp Code0763829DC (E9 1D AA FF FF) we are at the last 0FF
            neg ecx
            sub esi ecx
        Else
            add ecx 5 ; go to the end of the jmp Code0763829DC (E9 1D AA FF FF) we are at the last 0FF
            add esi ecx
        End_If

        add ebx 5
        sub ebx D@Addresse
        mov eax D@Addresse | mov D$edi eax
        mov edi D@pOutputLoaderSize | mov D$edi ebx

    .Else_If B$esi = 0EB ; Is it a short jmp ?
        movzx ecx B$esi+1 ; bypass the byte
        mov edx ecx

        ; Try finding short jmp
        and ecx 00_1000_0000
        add esi 2

        If ecx = 00_1000_0000
            neg dl
            mov ecx edx
        End_If

        sub esi ecx

        add ebx 2
        sub ebx D@Addresse
        mov eax D@Addresse | mov D$edi eax
        mov edi D@pOutputLoaderSize | mov D$edi ebx

    .Else
        xor esi esi
    .End_If

    mov eax esi ; eax will return the proper address of the tail function (or 0, if the function failed, meaning it is not a loader)

EndP
____________________________________________________________________________________________

;;

    The 2nd function of any delayload is formed by a serie of 4 push instructions, a call to the main DelayLoadhelper function and
    2 pop instructions follow by a jmp eax
    
    The 4th push (from top to bottom) is a pointer to the IMAGE_DELAY_DESCRIPTOR on the PE
    then it is followed by a call instruction (backward or forward) to what is called a "DelayLoadHelper" function, that is
    the actual inner function responsible for the delay loader to work.
    
    So, let큦 identify this 2nd step and if sucessifull, get it큦 size as well.
    
Examples:

    Is it the code below ?

Code0763829DC: G0:
    push ecx                          ; 51 
    push edx                          ; 52 
    push eax                          ; 50 
    push Data0763AEC34                ; 68 34 EC 3A 76 Pointer to the start of IMAGE_DELAY_DESCRIPTOR
    call Code076382A3C                ; E8 53 00 00 00 ; The main delayLoadHelper function
    pop edx                           ; 5A 
    pop ecx                           ; 59 
    jmp eax                           ; FF E0 

With labels, the above instructions can be represented as:

__tailMerge_ext_ms_win_gdi_dc_l1_2_1_dll proc near
    push    ecx
    push    edx
    push    eax
    push    offset __DELAY_IMPORT_DESCRIPTOR_ext_ms_win_gdi_dc_l1_2_1_dll
    call    ___delayLoadHelper2@8 ; __delayLoadHelper2(x,x)
    pop     edx
    pop     ecx
    jmp     eax
__tailMerge_ext_ms_win_gdi_dc_l1_2_1_dll endp


    GetDelayLoad_TailFunction Function

    Parameters:
        Addresse (in)       - Address of the PE file where the loader function starts.
                              It is located at IMAGE_DELAY_DESCRIPTOR.pIATDis+the start of the PE (The begin of MZ tag = DisImageBase)
        pOutputLoader  (out) - A pointer to a variable to store the inputed adress, it is just a place to we save the starting address of the PE in case the function succeds
        pOutputLoaderSize (out) - A pointer to a variable to store the total size of the Loader function.

    Return Value:
        If the function suceeeds, it will return the pointer to the "delayLoadHelper" function and also will save the address of the Loader function and it큦 size
        If the function fails, it will return 0, meaning that the code is not a loader of the DelayLoader function. (or a unknown version of it)
;;

Proc GetDelayLoad_TailFunction:
    Arguments @Addresse, @pOutputLoader, @pOutputLoaderSize, @PEImgBase, @pSectionMap
    Uses esi, ecx, edx, ebx, edi

    xor eax eax
    mov esi D@Addresse

    On D$esi <> 068505251, ExitP ; (push ecx + push edx + push eax + 1st byte of the DwordPointer)
    add esi 4
    mov ecx D$esi ; get the Data0763AEC34 and see if the address points to a IMAGE_DELAY_DESCRIPTOR (Flagged all with IMPORTFLAG)
    sub ecx D@PEImgBase
    ; and place it onto th sections map to we see if it was already properly flagged
    add ecx D@pSectionMap

    ; If the pointer was not flagged with IMPORT, exit
    If_And D$ecx+IMAGE_DELAY_DESCRIPTOR.grAttrsDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.szNameDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.phmodDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.pIATDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.pINTDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.pBoundIATDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.pUnloadIATDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24),
            D$ecx+IMAGE_DELAY_DESCRIPTOR.dwTimeStampDis <> IMPORTFLAG+(IMPORTFLAG shl 8)+(IMPORTFLAG shl 16)+(IMPORTFLAG shl 24)

        ExitP

    End_If

    add esi 4 ; Bypass the Data0763AEC34

    mov ebx esi
    mov edi D@pOutputLoader
    ; now we are in call Code076382A3C/call  ___delayLoadHelper2@8

    ; Go to the address of the call (Byte 0E8) and see if we after the call, we have 2 pop and 1 jmp eax
    If_And B$esi <> 0E8, D$esi+5 <> 0E0FF595A ; (1st byte from call Code076382A3C + pop edx + pop ecx + jmp eax)
        ExitP
    End_If

    ; find the end of the tail function
    add ebx 9 ; (5 bytes for the call + 2 for the pop  + 2 for jmp eax)


    ; Now, follow the call at Code076382A3C, and save it� pointer (forward or backward)

    mov ecx D$esi+1 ; Bypass the 0E8 (The 1st byte of the call instruction
    ; Go to the address of the next code

    If ecx s 0 ; Is ecx signed ? (Negative number)
        add ecx 5 ; go to the end of the call Code076382A3C ; E8 53 00 00 00 we are at the last 0FF
        neg ecx
        sub esi ecx
    Else
        add ecx 5 ; go to the end of the call Code076382A3C ; E8 53 00 00 00 we are at the last 0FF
        add esi ecx
    End_If

    sub ebx D@Addresse
    mov eax D@Addresse | mov D$edi eax
    mov edi D@pOutputLoaderSize | mov D$edi ebx

    ; eax will return the proper address of the delayLoadHelper function (or 0, if the function failed, meaning it is not a loader)
    mov eax esi

EndP




____________________________________________________________________________________________

Proc IsAddressInsidePE:
    Arguments @AddressValue, @ImageBase, @PEStart, @PEEnd
    Uses esi, edx
; UserPeStart
    mov edx D@PEEnd
    mov esi D@AddressValue
    sub esi D@ImageBase | add esi D@PEStart
    If_And esi >= D@PEStart , esi < D@PEEnd
        mov eax &TRUE
    Else
        xor eax eax
    End_If

EndP

































































































