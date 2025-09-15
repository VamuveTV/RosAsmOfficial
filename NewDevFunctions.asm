TITLE NewDevFunctions


;;
    Below are functions to be inclued in FastCRT.dll (or others dlls created or rosasm)
;;

_________________________________________________________________________________________________________________________________________________


;;

v2.1 12/09/2024
    memcmp_SSE2

v 2.0 24/08/2024
    StringtoLowerSSE    StringtoUpper
    StringtoLowerEx  StringtoUpperEx


https://theasciicode.com.ar/extended-ascii-code/lowercase-letter-y-diaeresis-ascii-code-152.html
https://www.garykessler.net/library/ascii.html
;;


_________________________________________________________________________________________________________________________________________________
_________________________________________________________________________________________________________________________________________________

; For regular Ascii (A to Z) and (a to z)

; a) convert to lower case

[<16 ToCase_asciiA: Q$ 040_40_40_40_40_40_40_40, 040_40_40_40_40_40_40_40] ; 'A'-1
[<16 ToCase_asciiZ: Q$ 05A_5A_5A_5A_5A_5A_5A_5A, 05A_5A_5A_5A_5A_5A_5A_5A] ; 'Z'
[<16 ToCase_Diff: Q$ 020_20_20_20_20_20_20_20, 020_20_20_20_20_20_20_20] ; 'a'-'A'

; b) convert to upper case
[<16 ToLowCase_asciiA2: Q$ 060_60_60_60_60_60_60_60, 060_60_60_60_60_60_60_60] ; 'a'-1
[<16 ToLowCase_asciiZ2: Q$ 07A_7A_7A_7A_7A_7A_7A_7A, 07A_7A_7A_7A_7A_7A_7A_7A] ; 'z'


; for extended Ascii

; a) convert to lower case

[<16 ToCase_ascii_191: Q$ 0BF_BF_BF_BF_BF_BF_BF_BF, 0BF_BF_BF_BF_BF_BF_BF_BF] ; 'À'-1 (0C0-1)
[<16 ToCase_ascii_214: Q$ 0D6_D6_D6_D6_D6_D6_D6_D6, 0D6_D6_D6_D6_D6_D6_D6_D6] ; 'Ö' (0D6)

[<16 ToCase_ascii_215: Q$ 0D7_D7_D7_D7_D7_D7_D7_D7, 0D7_D7_D7_D7_D7_D7_D7_D7] ; 'Ø'-1 (0D8-1)
[<16 ToCase_ascii_221: Q$ 0DD_DD_DD_DD_DD_DD_DD_DD, 0DD_DD_DD_DD_DD_DD_DD_DD] ; 'Ý' (0DD)

[<16 ToCase_ascii_159: Q$ 09F_9F_9F_9F_9F_9F_9F_9F, 09F_9F_9F_9F_9F_9F_9F_9F] ; 'Ý' (159)

; b) convert to upper case

[<16 ToCase_ascii_223: Q$ 0DF_DF_DF_DF_DF_DF_DF_DF, 0DF_DF_DF_DF_DF_DF_DF_DF] ; 'à'-1 (0E0-1)
[<16 ToCase_ascii_246: Q$ 0F6_F6_F6_F6_F6_F6_F6_F6, 0F6_F6_F6_F6_F6_F6_F6_F6] ; 'ö' (0F6)

[<16 ToCase_ascii_247: Q$ 0F7_F7_F7_F7_F7_F7_F7_F7, 0F7_F7_F7_F7_F7_F7_F7_F7] ; 'ø'-1 (0F8-1)
[<16 ToCase_ascii_253: Q$ 0FD_FD_FD_FD_FD_FD_FD_FD, 0FD_FD_FD_FD_FD_FD_FD_FD] ; 'ý' (0FD)

[<16 ToCase_ascii_255: Q$ 0FF_FF_FF_FF_FF_FF_FF_FF, 0FF_FF_FF_FF_FF_FF_FF_FF] ; 'Ý' (255)

_________________________________________________________________________________________________________________________________________________

;;
    StrtoLower
        This function changes a string to lowercase. It is designed to change only basic latin, so from 'A' to 'Z' onto 'a' to 'z'

        Arguments:
            pString(in): Pointer to a null terminated Ascii string to be converted.
            StrLenght(in): The lenght of the string (in bytes) not counting the null terminated byte
            pOutput(out): A buffer to hold the converted string

        Return Values:
            Returns &TRUE if the conversion is successful. FALSE otherwise
            Also, it modifies the contents of pOutput with the lowercase version of the input string.

        Remarks:
            The function works converting 16 bytes at once. It is done in 2 main steps.
            1) See if the string  is a multiple of 16, and calculate 1st all data that aare not multiple of 16. So it calculated the remainder of 16 first.
               Example, if the string has 41 bytes long, it calculates the 1st 9 bytes and only then perform the computation of the other 32 (32+9 = 41).
               While doing the 1st step, it also calculated if those 9 bytes are multiple of 4 and also do other internal step, converting 1st
               1 byte and only then doing a loop (of 2) related to the other 8 bytes long. ((4*2)+1 = 9).
               So, the 1st stepp do only 2 short loops and compute the byte that left to complete 9.
               So, since on this step the maximum amount of alowed bytes to precalculate is 15 (16-1), it will always performs only a maximum of 2 loops plus the
               extra bytes to fill the gap for 16 bytes long. Since the algo calculates in 16 to 16 bytes, this step also calculates only 16-1 bytes long.
               If the string is 16 or any other multiple of 16 it will directly to the step 2 below.
            2) Convert all remainder bytes that are multiple of 16 only. So it will perform few loops, simply dividing the remaining bytes by 16.
               On our example, if the string has 41 bytes, this sep will calculate the remainder 32 bytes (9 calculated on the previous step) and perform
               only 2 loopg to complete the task (2*16 = 32)

        The main method envolves creating 2 mask after and them xorin them.
        
            movdqu xmm0 X$esi ; esi = Our String
            movdqu xmm1 xmm0 | pcmpgtb xmm1 X$ToCase_asciiA     ; xmm1 > 'A'-1, mask = 0FF. Else, mask = 0. Therefore, everything >= A will be marked as 0FF
            movdqu xmm2 xmm0 | pcmpgtb xmm2 X$ToCase_asciiZ2    ; xmm2 > 'Z'  , mask = 0FF. Else, mask = 0. Therefore,  everything > Z will be marked as 0FF
            pxor xmm1 xmm2 ; the final mask is now in xmm1

            The functionality for A to Z is like this:

                Char            @   A   B   C   D   E   F   G   H   I   J   K   L   M   N   O   P   Q   R   S   T   U   V   W   X   Y   Z   [   \   ]   ^   _
                Value           064 041 066 067 068 069 070 071 072 073 074 075 076 077 078 079 080 081 082 083 084 085 086 087 088 089 090 091 092 093 094 095
                MaskXmm1        0   0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF
                MaskXmm2        0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0FF 0FF 0FF 0FF 0FF 0FF
                xor xmm1 xmm2   0   0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0   0   0   0   0

            Therefore we sucessifully create a mask of 0FF on all chars from A to Z
            
            With the mask created we simply perform a AND operation with 020 on each char. Why 020 ? Because it is the difference between small and upper case for A to Z.
            So, Z-A = 020. It also works for small case when z-a = 020.
            The AND operating with a (020) upon the mask (0FF) will result in bytes positons marked as 020 (A to Z) whiule all others are flagged with 0
            To convert to small case, all we have to do is add this resultant mask to the bytes to perform the conversion.
            So, A (041) + 020 = a (061)
            
;;
_________________________________________________________________________________________________________________________________________________

Proc StringtoLowerSSE:
    Arguments @pString, @StrLenght, @pOutput
    Local @StringLenght, @BytesToAdd
    Structure @TmpStorage 288, @TmpStringDis 0, @Xmm0PreserveDis 32, @Xmm1PreserveDis 64, @Xmm2PreserveDis 96, @Xmm3PreserveDis 128,
                               @Xmm4PreserveDis 160, @Xmm5PreserveDis 192, @Xmm6PreserveDis 224, @Xmm7PreserveDis 256
    Uses esi, edi, edx, ecx

    ; Step1 - Check if the lenght is zeroed. If lenght is 0, jump over the whole function
    mov eax D@StrLenght
    ..Test_If_Not_Zero eax ; eax = 0 ? Lenght = 0, exit

        ; preserve uses xmm registers
        lea edi D@Xmm0PreserveDis | movdqu X$edi xmm0
        lea edi D@Xmm1PreserveDis | movdqu X$edi xmm1
        lea edi D@Xmm2PreserveDis | movdqu X$edi xmm2

        mov esi D@pString
        mov edi D@pOutput


        ; Step2 - Check if the lenght is divisible by 16. eax contains any reminder of the division by 16, edx contains the integer count.
        ;         If edx = 0, it means we have no divisor, so, the lenght is smaller then 16. Eax is the remainder bytes
        ;         Ex: Lenght = 41. edx = 41/16 = 2 (integers) and eax = 9. 2*16 + 9 = 41
        ;         So, whenever the remainder is 0 it means the lenght is a multiple of 16 integer, so we jump over to L1. Else, do the next line and calculate those remainders
        ;         On the below example, eax = 9, and edx = 32, therefore, we 1st go to the next line and compute the remmainders, and only later we go to L1
        and eax 0-16 | mov edx eax | xor eax D@StrLenght | jz L2>> ; When 0 means lenght is divisible by 16 and we have no remainders, jmp over to the main function

        ; the main comparition routine starts here. We are creating a mask.
        ; All chars => 'A' will be flagged as 0xFF. The rest will be flagged as 0. Therefore, bytes 0 to '@' (064) will be flagged as 0
        movdqu xmm0 X$esi
        movdqu xmm1 xmm0 | pcmpgtb xmm1 X$ToCase_asciiA     ; xmm1 > 'A'-1, mask = 0FF. Else, mask = 0. Therefore, everything >= A will be marked as 0FF
        movdqu xmm2 xmm0 | pcmpgtb xmm2 X$ToCase_asciiZ    ; xmm2 > 'Z'  , mask = 0FF. Else, mask = 0. Therefore,  everything > Z will be marked as 0FF
        pxor xmm1 xmm2                                      ; mask . Now everything in between A to Z is flagged as 0FF, all the rest is 0
        pand xmm1 X$ToCase_Diff
        paddb xmm0 xmm1

        ; Step2a - At xmm0 we have what we need to perform the convertion, but let´s make it a bit faster. We are now simply doing the same general steps as before, so calculating
        ;          we are calculating from the remainder bytes (in eax) if they are multiple of 4. Doing this we will be able count the number of loops and calculatee their new remainder.
        ;          On this step, since the maximum value for a remainder is only 15 (in eax), we will need a maximum of 3 loops plusg 3 bytes for a new remainder (3*4 + 3)

        ; eax contains the original amount of remainder bytes. So everythong that is not a multiple of 16)
        ; to avoid copying to a address in memory that is not allocated on the output buffer, we temporarily store the values in xmm0 to the stack
        ; (which now is in esi to we preserve the maximum amount of register as possible)
        lea esi D@TmpStringDis | movdqu X$esi xmm0
        ; Do the same as in Step2. So we calculate the amount oif integer and remainders (remainder of remainder in fact).
        ; So at ecx we have the value to calculate the multiples of 4 and eax we have what is left (Not multiple of 4. So a maximum of 3 only).
        ; If eax = 0 we have no multiple of 4 (no remainders), so we can jump to L7. Otherwise, do next line, byte by byte (we need only 3 checks, since the maximm remainder here is 3 bytes only)
        mov ecx eax | and eax 0-4 | xor eax ecx | jz L1> ; eax = remainder of the multiple of 4
            mov ebx D$esi
            inc esi | mov B$edi bl | inc edi | dec eax | jz L1> ; If reminder is only 1 byte jmp over
            inc esi | mov B$edi bh | inc edi | dec eax | jz L1> ; Here the remainder was 2, but we already calculated above. So, if reminder is only 1 byte jmp over
            shr ebx 16 | inc esi | mov B$edi bl | inc edi       ; Here the remainder was 3, but we already calculated above.
L1:
            mov B$edi 0
        ; ecx = amount of loops multiple of 4
        ; eax = remainder bytes. In case we have only 3 bytes long, or 5 or any other non multiple of 4
        shr ecx 2 | jz L0> ; how many loops multiple of 4 fits in ? No multiple of 4 ? jmp over
        .Do
            mov eax D$esi
            mov D$edi eax
            add esi 4
            add edi 4
            dec ecx
        .Repeat_Until_Zero
        mov B$edi 0
L0:
        ; calculate how many bytes we did so far so we can restore the pointer to the string at esi (we changed the pointer to esi to the buffer earlier, so we need to recover it now)
        mov eax edi | sub eax D@pOutput
        ; and restore esi to the original pointer + the bytes we already calculated
        mov esi D@pString | add esi eax

L2:

        ; Step3 - This is similar to step2
        .Test_If_Not_Zero edx ; edx = 0 ? no remainders exit
            ; get the multiple of 16 and divide by 16 to get the amount of needed loops
            shr edx 4 ; divide by 16. ecx now is the counter of multiple of 16 bytes
            .Do
                movdqu xmm0 X$esi
                movdqu xmm1 xmm0 | pcmpgtb xmm1 X$ToCase_asciiA     ; xmm1 > 'A'-1, mask = 0FF. Else, mask = 0. Therefore, everything >= A will be marked as 0FF
                movdqu xmm2 xmm0 | pcmpgtb xmm2 X$ToCase_asciiZ    ; xmm2 > 'Z'  , mask = 0FF. Else, mask = 0. Therefore,  everything > Z will be marked as 0FF
                pxor xmm1 xmm2                                      ; mask . Now everything in between A to Z is flagged as 0FF, all the rest is 0
                pand xmm1 X$ToCase_Diff
                paddb xmm0 xmm1                                      ; works with orps and xorps as well. But, it seems that with paddb is generaly a bit faster
                movdqu X$edi xmm0
                add edi 16
                add esi 16
                dec edx
            .Repeat_Until_Zero
            mov B$edi 0
        .Test_End
        mov eax &TRUE

        ; restore xmm registers
        lea edi D@Xmm0PreserveDis | movdqu xmm0 X$edi
        lea edi D@Xmm1PreserveDis | movdqu xmm1 X$edi
        lea edi D@Xmm2PreserveDis | movdqu xmm2 X$edi

    ..Test_End

EndP
_________________________________________________________________________________________________________________________________________________

;;
    StringtoUpper
        This function changes a string to lowercase. It is designed to change only basic latin, so from 'A' to 'Z' onto 'a' to 'z'

        Arguments:
            pString(in): Pointer to a null terminated Ascii string to be converted.
            StrLenght(in): The lenght of the string (in bytes) not counting the null terminated byte
            pOutput(out): A buffer to hold the converted string

        Return Values:
            Returns &TRUE if the conversion is successful. FALSE otherwise
            Also, it modifies the contents of pOutput with the lowercase version of the input string.

        Remarks:
            The function works converting 16 bytes at once. It is done in 2 main steps.
            1) See if the string  is a multiple of 16, and calculate 1st all data that aare not multiple of 16. So it calculated the remainder of 16 first.
               Example, if the string has 41 bytes long, it calculates the 1st 9 bytes and only then perform the computation of the other 32 (32+9 = 41).
               While doing the 1st step, it also calculated if those 9 bytes are multiple of 4 and also do other internal step, converting 1st
               1 byte and only then doing a loop (of 2) related to the other 8 bytes long. ((4*2)+1 = 9).
               So, the 1st step do only 2 short loops and compute the byte that left to complete 9.
               So, since on this step the maximum amount of alowed bytes to precalculate is 15 (16-1), it will always performs only a maximum of 2 loops plus the
               extra bytes to fill the gap for 16 bytes long. Since the algo calculates in 16 to 16 bytes, this step also calculates only 16-1 bytes long.
               If the string is 16 or any other multiple of 16 it will directly to the step 2 below.
            2) Convert all remainder bytes that are multiple of 16 only. So it will perform few loops, simply dividing the remaining bytes by 16.
               On our example, if the string has 41 bytes, this sep will calculate the remainder 32 bytes (9 calculated on the previous step) and perform
               only 2 loopg to complete the task (2*16 = 32)

        The main method envolves creating 2 mask after and them xorin them.
        
            movdqu xmm0 X$esi ; esi = Our String
            movdqu xmm1 xmm0 | pcmpgtb xmm1 X$ToCase_asciiA     ; xmm1 > 'a'-1, mask = 0FF. Else, mask = 0. Therefore, everything >= a will be marked as 0FF
            movdqu xmm2 xmm0 | pcmpgtb xmm2 X$ToCase_asciiZ2    ; xmm2 > 'z'  , mask = 0FF. Else, mask = 0. Therefore,  everything > z will be marked as 0FF
            pxor xmm1 xmm2 ; the final mask is now in xmm1

            The functionality for A to Z is like this:

                Char            @   A   B   C   D   E   F   G   H   I   J   K   L   M   N   O   P   Q   R   S   T   U   V   W   X   Y   Z   [   \   ]   ^   _
                Value           064 041 066 067 068 069 070 071 072 073 074 075 076 077 078 079 080 081 082 083 084 085 086 087 088 089 090 091 092 093 094 095
                MaskXmm1        0   0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF
                MaskXmm2        0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0   0FF 0FF 0FF 0FF 0FF 0FF
                xor xmm1 xmm2   0   0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0FF 0   0   0   0   0

            Therefore we sucessifully create a mask of 0FF on all chars from A to Z
            
            With the mask created we simply perform a AND operation with 020 on each char. Why 020 ? Because it is the difference between small and upper case for A to Z.
            So, Z-A = 020. It also works for small case when z-a = 020.
            The AND operating with a (020) upon the mask (0FF) will result in bytes positons marked as 020 (A to Z) whiule all others are flagged with 0
            To convert to small case, all we have to do is add this resultant mask to the bytes to perform the conversion.
            So, A (041) + 020 = a (061)
            
;;

_________________________________________________________________________________________________________________________________________________

Proc StringtoUpper:
    Arguments @pString, @StrLenght, @pOutput
    Local @StringLenght, @BytesToAdd
    Structure @TmpStorage 288, @TmpStringDis 0, @Xmm0PreserveDis 32, @Xmm1PreserveDis 64, @Xmm2PreserveDis 96, @Xmm3PreserveDis 128,
                               @Xmm4PreserveDis 160, @Xmm5PreserveDis 192, @Xmm6PreserveDis 224, @Xmm7PreserveDis 256
    Uses esi, edi, edx, ecx

    ; Step1 - Check if the lenght is zeroed. If lenght is 0, jump over the whole function
    mov eax D@StrLenght
    ..Test_If_Not_Zero eax ; eax = 0 ? Lenght = 0, exit

        ; preserve uses xmm registers
        lea edi D@Xmm0PreserveDis | movdqu X$edi xmm0
        lea edi D@Xmm1PreserveDis | movdqu X$edi xmm1
        lea edi D@Xmm2PreserveDis | movdqu X$edi xmm2

        mov esi D@pString
        mov edi D@pOutput


        ; Step2 - Check if the lenght is divisible by 16. eax contains any reminder of the division by 16, edx contains the integer count.
        ;         If edx = 0, it means we have no divisor, so, the lenght is smaller then 16. Eax is the remainder bytes
        ;         Ex: Lenght = 41. edx = 41/16 = 2 (integers) and eax = 9. 2*16 + 9 = 41
        ;         So, whenever the remainder is 0 it means the lenght is a multiple of 16 integer, so we jump over to L1. Else, do the next line and calculate those remainders
        ;         On the below example, eax = 9, and edx = 32, therefore, we 1st go to the next line and compute the remmainders, and only later we go to L1
        and eax 0-16 | mov edx eax | xor eax D@StrLenght | jz L2>> ; When 0 means lenght is divisible by 16 and we have no remainders, jmp over to the main function

        ; the main comparition routine starts here. We are creating a mask.
        ; All chars => 'A' will be flagged as 0xFF. The rest will be flagged as 0. Therefore, bytes 0 to '@' (064) will be flagged as 0
        movdqu xmm0 X$esi
        movdqu xmm1 xmm0 | pcmpgtb xmm1 X$ToLowCase_asciiA2     ; xmm1 > 'a'-1, mask = 0FF. Else, mask = 0. Therefore, everything >= a will be marked as 0FF
        movdqu xmm2 xmm0 | pcmpgtb xmm2 X$ToLowCase_asciiZ2    ; xmm2 > 'z'  , mask = 0FF. Else, mask = 0. Therefore,  everything > z will be marked as 0FF
        pxor xmm1 xmm2                                      ; mask . Now everything in between a to z is flagged as 0FF, all the rest is 0
        pand xmm1 X$ToCase_Diff
        psubb xmm0 xmm1

        ; Step2a - At xmm0 we have what we need to perform the convertion, but let´s make it a bit faster. We are now simply doing the same general steps as before, so calculating
        ;          we are calculating from the remainder bytes (in eax) if they are multiple of 4. Doing this we will be able cunt the number of loops and calculatee their new remainder.
        ;          On this step, since the maximum value for a remainder is only 15 (in eax), we will need a maximum of 3 loops plusg 3 bytes for a new remainder (3*4 + 3)

        ; eax contains the original amount of remainder bytes. So everythong that is not a multiple of 16)
        ; to avoid copying to a address in memory that is not allocated on the output buffer, we temporarily store the values in xmm0 to the stack
        ; (which now is in esi to we preserve the maximum amount of register as possible)
        lea esi D@TmpStringDis | movdqu X$esi xmm0
        ; Do the same as in Step2. So we calculate the amount oif integer and remainders (remainder of remainder in fact).
        ; So at ecx we have the value to calculate the multiples of 4 and eax we have what is left (Not multiple of 4. So a maximum of 3 only).
        ; If eax = 0 we have no multiple of 4 (no remainders), so we can jump to L7. Otherwise, do next line, byte by byte (we need only 3 checks, since the maximm remainder here is 3 bytes only)
        mov ecx eax | and eax 0-4 | xor eax ecx | jz L1> ; eax = remaidner of the multiple of 4
            mov ebx D$esi
            inc esi | mov B$edi bl | inc edi | dec eax | jz L1> ; If reminder is only 1 byte jmp over
            inc esi | mov B$edi bh | inc edi | dec eax | jz L1> ; Here the remainder was 2, but we already calculated above. So, if reminder is only 1 byte jmp over
            shr ebx 16 | inc esi | mov B$edi bl | inc edi       ; Here the remainder was 3, but we already calculated above.
L1:
            mov B$edi 0
        ; ecx = amount of loops multiple of 4
        ; eax = remainder bytes. In case we have only 3 bytes long, or 5 or any other non multiple of 4
        shr ecx 2 | jz L0> ; how many loops multiple of 4 fits in ? No multiple of 4 ? jmp over
        .Do
            mov eax D$esi
            mov D$edi eax
            add esi 4
            add edi 4
            dec ecx
        .Repeat_Until_Zero
        mov B$edi 0
L0:
        ; calculate how many bytes we did so far so we can restore the pointer to the string at esi (we changed the pointer to esi to the buffer earlier, so we need to recover it now)
        mov eax edi | sub eax D@pOutput
        ; and restore esi to the original pointer + the bytes we already calculated
        mov esi D@pString | add esi eax

L2:

        ; Step3 - This is similar to step2
        .Test_If_Not_Zero edx ; edx = 0 ? no remainders exit
            ; get the multiple of 16 and divide by 16 to get the amount of needed loops
            shr edx 4 ; divide by 16. ecx now is the counter of multiple of 16 bytes
            .Do
                movdqu xmm0 X$esi
                movdqu xmm1 xmm0 | pcmpgtb xmm1 X$ToLowCase_asciiA2  ; xmm1 > 'a'-1, mask = 0FF. Else, mask = 0. Therefore, everything >= a will be marked as 0FF
                movdqu xmm2 xmm0 | pcmpgtb xmm2 X$ToLowCase_asciiZ2  ; xmm2 > 'z'  , mask = 0FF. Else, mask = 0. Therefore,  everything > z will be marked as 0FF
                pxor xmm1 xmm2                                      ; mask . Now everything in between A to Z is flagged as 0FF, all the rest is 0
                pand xmm1 X$ToCase_Diff
                psubb xmm0 xmm1                                      ; works with orps and xorps as well. But, it seems that with paddb is generaly a bit faster
                movdqu X$edi xmm0
                add edi 16
                add esi 16
                dec edx
            .Repeat_Until_Zero
            mov B$edi 0
        .Test_End
        mov eax &TRUE

        ; restore xmm registers
        lea edi D@Xmm0PreserveDis | movdqu xmm0 X$edi
        lea edi D@Xmm1PreserveDis | movdqu xmm1 X$edi
        lea edi D@Xmm2PreserveDis | movdqu xmm2 X$edi

    ..Test_End

EndP

_________________________________________________________________________________________________________________________________________________

;;

    StringtoLowerEx

        The StringtoLowerEx function converts an input string to lowercase using SIMD (SSE) instructions,
        handling both standard ASCII characters and extended ASCII characters (like 'ñ', 'ý', 'ç', 'ã' etc).
        The function handles extended ASCII characters, including special characters used in various languages.
        It also ensures that special characters are correctly transformed into their lowercase equivalents.

    Parameters:

        pString(in):    Pointer to the input string.
        StrLenght(in):  Length of the input string in bytes.
        pOutput(out):   Pointer to the output buffer where the lowercase string will be stored.

    Return Values:

        Returns &TRUE if the conversion is successful. FALSE otherwise
        Also, it modifies the contents of pOutput with the lowercase version of the input string.

    Remarks:

        Preserves xmm registers to avoid overwriting.
        Handles strings in chunks of 16 bytes and processes any remaining bytes separately.
        Converts ASCII characters to uppercase and handles special extended ASCII characters like 'Ÿ'.
        Restores pointers and xmm registers at the end.

        The function works with:
            Basic ASCII: English alphabets and common punctuation.
            Extended ASCII: Includes characters used in various languages, such as accented characters in Latin-based languages
                            (e.g., French, Spanish) and special characters (e.g., 'Ÿ').
            This function ensures that characters beyond the basic ASCII set are properly handled, making it suitable for applications
            dealing with a variety of text inputs.

    Language Support

        Given the characters handled by the function, here’s a breakdown of the languages that are supported:
        German: The function handles German characters like Ä, Ö, Ü, and their lowercase counterparts.
                It also processes characters such as ß (sharp S), which is not handled directly but can be converted
                to uppercase as SS.
        French: French characters such as À, É, Ç, Â, Ê, Ô, and Ù are supported.
        Spanish: Spanish characters like Á, É, Í, Ó, Ú, Ñ, and ü are supported.
        Portuguese: Portuguese characters such as Á, Ê, Ó, Ú, ã, õ, ç are supported.
        Italian: Italian characters like À, È, É, Ì, Ò, and Ù are supported.
        Swiss: Swiss German, which includes characters like Ä, Ö, Ü, and ß, is supported.
        Scandinavian Languages (Danish, Norwegian, Swedish): Characters such as Å, Ä, Ö are supported.

        This covers most Western European languages that use extended Latin characters.
        If you need support for more specific or additional characters from other languages
        (e.g., Cyrillic or non-Latin scripts), additional handling would be required.

;;
_________________________________________________________________________________________________________________________________________________

Proc StringtoLowerEx:
    Arguments @pString, @StrLenght, @pOutput
    Local @StringLenght, @BytesToAdd
    Structure @TmpStorage 288, @TmpStringDis 0, @Xmm0PreserveDis 32, @Xmm1PreserveDis 64, @Xmm2PreserveDis 96, @Xmm3PreserveDis 128,
                               @Xmm4PreserveDis 160, @Xmm5PreserveDis 192, @Xmm6PreserveDis 224, @Xmm7PreserveDis 256
    Uses esi, edi, edx, ecx

    ; Step1 - Check if the lenght is zeroed. If lenght is 0, jump over the whole function
    mov eax D@StrLenght
    ..Test_If_Not_Zero eax ; eax = 0 ? Lenght = 0, exit

        ; preserve uses xmm registers
        lea edi D@Xmm0PreserveDis | movdqu X$edi xmm0
        lea edi D@Xmm1PreserveDis | movdqu X$edi xmm1
        lea edi D@Xmm2PreserveDis | movdqu X$edi xmm2
        lea edi D@Xmm3PreserveDis | movdqu X$edi xmm3

        mov esi D@pString
        mov edi D@pOutput


        ; Step2 - Check if the lenght is divisible by 16. eax contains any reminder of the division by 16, edx contains the integer count.
        ;         If edx = 0, it means we have no divisor, so, the lenght is smaller then 16. Eax is the remainder bytes
        ;         Ex: Lenght = 41. edx = 41/16 = 2 (integers) and eax = 9. 2*16 + 9 = 41
        ;         So, whenever the remainder is 0 it means the lenght is a multiple of 16 integer, so we jump over to L1. Else, do the next line and calculate those remainders
        ;         On the below example, eax = 9, and edx = 32, therefore, we 1st go to the next line and compute the remmainders, and only later we go to L1
        and eax 0-16 | mov edx eax | xor eax D@StrLenght | jz L2>> ; When 0 means lenght is divisible by 16 and we have no remainders, jmp over to the main function

        ; the main comparition routine starts here. We are creating a mask.
        ; All chars => 'A' will be flagged as 0xFF. The rest will be flagged as 0. Therefore, bytes 0 to '@' (064) will be flagged as 0
        movdqu xmm0 X$esi
        movdqu xmm1 xmm0 | pcmpgtb xmm1 X$ToCase_asciiA     ; xmm1 > 'A'-1, mask = 0FF. Else, mask = 0. Therefore, everything >= A will be marked as 0FF
        movdqu xmm2 xmm0 | pcmpgtb xmm2 X$ToCase_asciiZ     ; xmm2 > 'Z'  , mask = 0FF. Else, mask = 0. Therefore,  everything > Z will be marked as 0FF
        pxor xmm1 xmm2                                      ; mask . Now everything in between A to Z is flagged as 0FF, all the rest is 0

        movdqu xmm2 xmm0 | pcmpgtb xmm2 X$ToCase_ascii_191
        movdqu xmm3 xmm0 | pcmpgtb xmm3 X$ToCase_ascii_214
        pxor xmm2 xmm3
        por xmm1 xmm2

        movdqu xmm2 xmm0 | pcmpgtb xmm2 X$ToCase_ascii_215
        movdqu xmm3 xmm0 | pcmpgtb xmm3 X$ToCase_ascii_221
        pxor xmm2 xmm3
        por xmm1 xmm2

        movdqu xmm2 xmm0 | pcmpeqb xmm2 X$ToCase_ascii_159  ; Identify 'Ÿ' (ascii 159) in the Input.
                                                            ; If found, it will set 0FF on the matched pos and zero the non matches
                                                            ; But, the mask itself (0FF) is also the small caps of Ÿ
                                                            ; therefore we don´ need to do much; except adding it at the end

        pand xmm1 X$ToCase_Diff
        paddb xmm0 xmm1

        ; Now we can simply or the result with our precalculated 0FF mask that will put the proper 'Ÿ' char in small caps
        por xmm0 xmm2

        ; Step2a - At xmm0 we have what we need to perform the convertion, but let´s make it a bit faster. We are now simply doing the same general steps as before, so calculating
        ;          we are calculating from the remainder bytes (in eax) if they are multiple of 4. Doing this we will be able cunt the number of loops and calculatee their new remainder.
        ;          On this step, since the maximum value for a remainder is only 15 (in eax), we will need a maximum of 3 loops plusg 3 bytes for a new remainder (3*4 + 3)

        ; eax contains the original amount of remainder bytes. So everythong that is not a multiple of 16)
        ; to avoid copying to a address in memory that is not allocated on the output buffer, we temporarily store the values in xmm0 to the stack
        ; (which now is in esi to we preserve the maximum amount of register as possible)
        lea esi D@TmpStringDis | movdqu X$esi xmm0
        ; Do the same as in Step2. So we calculate the amount oif integer and remainders (remainder of remainder in fact).
        ; So at ecx we have the value to calculate the multiples of 4 and eax we have what is left (Not multiple of 4. So a maximum of 3 only).
        ; If eax = 0 we have no multiple of 4 (no remainders), so we can jump to L7. Otherwise, do next line, byte by byte (we need only 3 checks, since the maximm remainder here is 3 bytes only)
        mov ecx eax | and eax 0-4 | xor eax ecx | jz L1> ; eax = remaidner of the multiple of 4
            mov ebx D$esi
            inc esi | mov B$edi bl | inc edi | dec eax | jz L1> ; If reminder is only 1 byte jmp over
            inc esi | mov B$edi bh | inc edi | dec eax | jz L1> ; Here the remainder was 2, but we already calculated above. So, if reminder is only 1 byte jmp over
            shr ebx 16 | inc esi | mov B$edi bl | inc edi       ; Here the remainder was 3, but we already calculated above.
L1:
            mov B$edi 0
        ; ecx = amount of loops multiple of 4
        ; eax = remainder bytes. In case we have only 3 bytes long, or 5 or any other non multiple of 4
        shr ecx 2 | jz L0> ; how many loops multiple of 4 fits in ? No multiple of 4 ? jmp over
        .Do
            mov eax D$esi
            mov D$edi eax
            add esi 4
            add edi 4
            dec ecx
        .Repeat_Until_Zero
        mov B$edi 0
L0:
        ; calculate how many bytes we did so far so we can restore the pointer to the string at esi (we changed the pointer to esi to the buffer earlier, so we need to recover it now)
        mov eax edi | sub eax D@pOutput
        ; and restore esi to the original pointer + the bytes we already calculated
        mov esi D@pString | add esi eax

L2:

        ; Step3 - This is similar to step2
        .Test_If_Not_Zero edx ; edx = 0 ? no remainders exit
            ; get the multiple of 16 and divide by 16 to get the amount of needed loops
            shr edx 4 ; divide by 16. ecx now is the counter of multiple of 16 bytes
            .Do
                movdqu xmm0 X$esi
                movdqu xmm1 xmm0 | pcmpgtb xmm1 X$ToCase_asciiA     ; xmm1 > 'A'-1, mask = 0FF. Else, mask = 0. Therefore, everything >= A will be marked as 0FF
                movdqu xmm2 xmm0 | pcmpgtb xmm2 X$ToCase_asciiZ    ; xmm2 > 'Z'  , mask = 0FF. Else, mask = 0. Therefore,  everything > Z will be marked as 0FF
                pxor xmm1 xmm2                                      ; mask . Now everything in between A to Z is flagged as 0FF, all the rest is 0

                movdqu xmm2 xmm0 | pcmpgtb xmm2 X$ToCase_ascii_191
                movdqu xmm3 xmm0 | pcmpgtb xmm3 X$ToCase_ascii_214
                pxor xmm2 xmm3
                por xmm1 xmm2

                movdqu xmm2 xmm0 | pcmpgtb xmm2 X$ToCase_ascii_215
                movdqu xmm3 xmm0 | pcmpgtb xmm3 X$ToCase_ascii_221
                pxor xmm2 xmm3
                por xmm1 xmm2

                movdqu xmm2 xmm0 | pcmpeqb xmm2 X$ToCase_ascii_159  ; Identify 'Ÿ' (ascii 159) in the Input.
                                                                    ; If found, it will set 0FF on the matched pos and zero the non matches
                                                                    ; But, the mask itself (0FF) is also the small caps of Ÿ
                                                                    ; therefore we don´ need to do much; except adding it at the end


                pand xmm1 X$ToCase_Diff
                paddb xmm0 xmm1                                      ; works with orps and xorps as well. But, it seems that with paddb is generaly a bit faster

                ; Now we can simply or the result with our precalculated 0FF mask that will put the proper 'Ÿ' char in small caps
                por xmm0 xmm2

                movdqu X$edi xmm0
                add edi 16
                add esi 16
                dec edx
            .Repeat_Until_Zero
            mov B$edi 0
        .Test_End
        mov eax &TRUE

        ; restore xmm registers
        lea edi D@Xmm0PreserveDis | movdqu xmm0 X$edi
        lea edi D@Xmm1PreserveDis | movdqu xmm1 X$edi
        lea edi D@Xmm2PreserveDis | movdqu xmm2 X$edi
        lea edi D@Xmm3PreserveDis | movdqu xmm3 X$edi

    ..Test_End

EndP
_________________________________________________________________________________________________________________________________________________

;;

    StringtoUpperEx

        The StringtoUpperEx function converts an input string to uppercase using SIMD (SSE) instructions,
        handling both standard ASCII characters and extended ASCII characters (like 'Ñ', 'Ÿ', 'Ç', 'Å' etc).
        The function handles extended ASCII characters, including special characters used in various languages.
        It also ensures that special characters are correctly transformed into their uppercase equivalents.

    Parameters:

        pString(in):    Pointer to the input string.
        StrLenght(in):  Length of the input string in bytes.
        pOutput(out):   Pointer to the output buffer where the uppercase string will be stored.

    Return Values:

        Returns &TRUE if the conversion is successful. FALSE otherwise
        Also, it modifies the contents of pOutput with the uppercase version of the input string.

    Remarks:

        Preserves xmm registers to avoid overwriting.
        Handles strings in chunks of 16 bytes and processes any remaining bytes separately.
        Converts ASCII characters to uppercase and handles special extended ASCII characters like 'Ÿ'.
        Restores pointers and xmm registers at the end.

        The function works with:
            Basic ASCII: English alphabets and common punctuation.
            Extended ASCII: Includes characters used in various languages, such as accented characters in Latin-based languages
                            (e.g., French, Spanish) and special characters (e.g., 'Ÿ').
            This function ensures that characters beyond the basic ASCII set are properly handled, making it suitable for applications
            dealing with a variety of text inputs.

    Language Support

        Given the characters handled by the function, here’s a breakdown of the languages that are supported:
        German: The function handles German characters like Ä, Ö, Ü, and their lowercase counterparts.
                It also processes characters such as ß (sharp S), which is not handled directly but can be converted
                to uppercase as SS.
        French: French characters such as À, É, Ç, Â, Ê, Ô, and Ù are supported.
        Spanish: Spanish characters like Á, É, Í, Ó, Ú, Ñ, and ü are supported.
        Portuguese: Portuguese characters such as Á, Ê, Ó, Ú, ã, õ, ç are supported.
        Italian: Italian characters like À, È, É, Ì, Ò, and Ù are supported.
        Swiss: Swiss German, which includes characters like Ä, Ö, Ü, and ß, is supported.
        Scandinavian Languages (Danish, Norwegian, Swedish): Characters such as Å, Ä, Ö are supported.

        This covers most Western European languages that use extended Latin characters.
        If you need support for more specific or additional characters from other languages
        (e.g., Cyrillic or non-Latin scripts), additional handling would be required.

;;
_________________________________________________________________________________________________________________________________________________

Proc StringtoUpperEx:
    Arguments @pString, @StrLenght, @pOutput
    Local @StringLenght, @BytesToAdd
    Structure @TmpStorage 288, @TmpStringDis 0, @Xmm0PreserveDis 32, @Xmm1PreserveDis 64, @Xmm2PreserveDis 96, @Xmm3PreserveDis 128,
                               @Xmm4PreserveDis 160, @Xmm5PreserveDis 192, @Xmm6PreserveDis 224, @Xmm7PreserveDis 256
    Uses esi, edi, edx, ecx

    ; Step1 - Check if the lenght is zeroed. If lenght is 0, jump over the whole function
    mov eax D@StrLenght
    ..Test_If_Not_Zero eax ; eax = 0 ? Lenght = 0, exit

        ; preserve uses xmm registers
        lea edi D@Xmm0PreserveDis | movdqu X$edi xmm0
        lea edi D@Xmm1PreserveDis | movdqu X$edi xmm1
        lea edi D@Xmm2PreserveDis | movdqu X$edi xmm2
        lea edi D@Xmm3PreserveDis | movdqu X$edi xmm3

        mov esi D@pString
        mov edi D@pOutput


        ; Step2 - Check if the lenght is divisible by 16. eax contains any reminder of the division by 16, edx contains the integer count.
        ;         If edx = 0, it means we have no divisor, so, the lenght is smaller then 16. Eax is the remainder bytes
        ;         Ex: Lenght = 41. edx = 41/16 = 2 (integers) and eax = 9. 2*16 + 9 = 41
        ;         So, whenever the remainder is 0 it means the lenght is a multiple of 16 integer, so we jump over to L1. Else, do the next line and calculate those remainders
        ;         On the below example, eax = 9, and edx = 32, therefore, we 1st go to the next line and compute the remmainders, and only later we go to L1
        and eax 0-16 | mov edx eax | xor eax D@StrLenght | jz L2>> ; When 0 means lenght is divisible by 16 and we have no remainders, jmp over to the main function

        ; the main comparition routine starts here. We are creating a mask.
        ; All chars => 'A' will be flagged as 0xFF. The rest will be flagged as 0. Therefore, bytes 0 to '@' (064) will be flagged as 0
        movdqu xmm0 X$esi
        movdqu xmm1 xmm0 | pcmpgtb xmm1 X$ToLowCase_asciiA2     ; xmm1 > 'a'-1, mask = 0FF. Else, mask = 0. Therefore, everything >= a will be marked as 0FF
        movdqu xmm2 xmm0 | pcmpgtb xmm2 X$ToLowCase_asciiZ2     ; xmm2 > 'z'  , mask = 0FF. Else, mask = 0. Therefore,  everything > z will be marked as 0FF
        pxor xmm1 xmm2                                          ; mask . Now everything in between a to z is flagged as 0FF, all the rest is 0

        movdqu xmm2 xmm0 | pcmpgtb xmm2 X$ToCase_ascii_223
        movdqu xmm3 xmm0 | pcmpgtb xmm3 X$ToCase_ascii_246
        pxor xmm2 xmm3
        por xmm1 xmm2

        movdqu xmm2 xmm0 | pcmpgtb xmm2 X$ToCase_ascii_247
        movdqu xmm3 xmm0 | pcmpgtb xmm3 X$ToCase_ascii_253
        pxor xmm2 xmm3
        por xmm1 xmm2

        movdqu xmm2 xmm0 | pcmpeqb xmm2 X$ToCase_ascii_255  ; Identify 'Ÿ' (ascii 255) in the Input. Must be turned onto 159
                                                            ; If found, it will set 0FF on the matched pos and zero the non matches
                                                            ; But, the mask itself (0FF) is also the small caps of Ÿ
                                                            ; therefore we don´ need to do much; except adding it at the end

        ; Copy the input string to xmm2 and  Compare xmm0 to 255 ('Ÿ'), result is 0xFF where true
        movdqu xmm3 xmm2 | pand xmm3 X$ToCase_ascii_159
        pand xmm1 X$ToCase_Diff ; AND mask with 159 to prepare replacement value
        psubb xmm0 xmm1         ; Subtract to convert uppercase letters to lowercase
        pandn xmm2 xmm0         ; Use the mask to zero out places for 'Ÿ'
        por xmm2 xmm3           ; Replace those zeroed spots with 159
        movdqu xmm0 xmm2        ; copy the result to xmm0



        ; Now we can simply or the result with our precalculated 0FF mask that will put the proper 'Ÿ' char in small caps
       ; pxor xmm0 xmm2

        ; Step2a - At xmm0 we have what we need to perform the convertion, but let´s make it a bit faster. We are now simply doing the same general steps as before, so calculating
        ;          we are calculating from the remainder bytes (in eax) if they are multiple of 4. Doing this we will be able cunt the number of loops and calculatee their new remainder.
        ;          On this step, since the maximum value for a remainder is only 15 (in eax), we will need a maximum of 3 loops plusg 3 bytes for a new remainder (3*4 + 3)

        ; eax contains the original amount of remainder bytes. So everythong that is not a multiple of 16)
        ; to avoid copying to a address in memory that is not allocated on the output buffer, we temporarily store the values in xmm0 to the stack
        ; (which now is in esi to we preserve the maximum amount of register as possible)
        lea esi D@TmpStringDis | movdqu X$esi xmm0
        ; Do the same as in Step2. So we calculate the amount oif integer and remainders (remainder of remainder in fact).
        ; So at ecx we have the value to calculate the multiples of 4 and eax we have what is left (Not multiple of 4. So a maximum of 3 only).
        ; If eax = 0 we have no multiple of 4 (no remainders), so we can jump to L7. Otherwise, do next line, byte by byte (we need only 3 checks, since the maximm remainder here is 3 bytes only)
        mov ecx eax | and eax 0-4 | xor eax ecx | jz L1> ; eax = remaidner of the multiple of 4
            mov ebx D$esi
            inc esi | mov B$edi bl | inc edi | dec eax | jz L1> ; If reminder is only 1 byte jmp over
            inc esi | mov B$edi bh | inc edi | dec eax | jz L1> ; Here the remainder was 2, but we already calculated above. So, if reminder is only 1 byte jmp over
            shr ebx 16 | inc esi | mov B$edi bl | inc edi       ; Here the remainder was 3, but we already calculated above.
L1:
            mov B$edi 0
        ; ecx = amount of loops multiple of 4
        ; eax = remainder bytes. In case we have only 3 bytes long, or 5 or any other non multiple of 4
        shr ecx 2 | jz L0> ; how many loops multiple of 4 fits in ? No multiple of 4 ? jmp over
        .Do
            mov eax D$esi
            mov D$edi eax
            add esi 4
            add edi 4
            dec ecx
        .Repeat_Until_Zero
        mov B$edi 0
L0:
        ; calculate how many bytes we did so far so we can restore the pointer to the string at esi (we changed the pointer to esi to the buffer earlier, so we need to recover it now)
        mov eax edi | sub eax D@pOutput
        ; and restore esi to the original pointer + the bytes we already calculated
        mov esi D@pString | add esi eax

L2:

        ; Step3 - This is similar to step2
        .Test_If_Not_Zero edx ; edx = 0 ? no remainders exit
            ; get the multiple of 16 and divide by 16 to get the amount of needed loops
            shr edx 4 ; divide by 16. ecx now is the counter of multiple of 16 bytes
            .Do
                movdqu xmm0 X$esi
                movdqu xmm1 xmm0 | pcmpgtb xmm1 X$ToLowCase_asciiA2  ; xmm1 > 'A'-1, mask = 0FF. Else, mask = 0. Therefore, everything >= A will be marked as 0FF
                movdqu xmm2 xmm0 | pcmpgtb xmm2 X$ToLowCase_asciiZ2  ; xmm2 > 'Z'  , mask = 0FF. Else, mask = 0. Therefore,  everything > Z will be marked as 0FF
                pxor xmm1 xmm2                                       ; mask . Now everything in between A to Z is flagged as 0FF, all the rest is 0

                movdqu xmm2 xmm0 | pcmpgtb xmm2 X$ToCase_ascii_223
                movdqu xmm3 xmm0 | pcmpgtb xmm3 X$ToCase_ascii_246
                pxor xmm2 xmm3
                por xmm1 xmm2

                movdqu xmm2 xmm0 | pcmpgtb xmm2 X$ToCase_ascii_247
                movdqu xmm3 xmm0 | pcmpgtb xmm3 X$ToCase_ascii_253
                pxor xmm2 xmm3
                por xmm1 xmm2

                movdqu xmm2 xmm0 | pcmpeqb xmm2 X$ToCase_ascii_255  ; Identify 'Ÿ' (ascii 159) in the Input.
                                                                    ; If found, it will set 0FF on the matched pos and zero the non matches
                                                                    ; But, the mask itself (0FF) is also the small caps of Ÿ
                                                                    ; therefore we don´ need to do much; except adding it at the end

                movdqu xmm3 xmm2 | pand xmm3 X$ToCase_ascii_159
                pand xmm1 X$ToCase_Diff
                psubb xmm0 xmm1
                pandn xmm2 xmm0
                por xmm2 xmm3
                movdqu xmm0 xmm2

                movdqu X$edi xmm0
                add edi 16
                add esi 16
                dec edx
            .Repeat_Until_Zero
            mov B$edi 0
        .Test_End
        mov eax &TRUE

        ; restore xmm registers
        lea edi D@Xmm0PreserveDis | movdqu xmm0 X$edi
        lea edi D@Xmm1PreserveDis | movdqu xmm1 X$edi
        lea edi D@Xmm2PreserveDis | movdqu xmm2 X$edi
        lea edi D@Xmm3PreserveDis | movdqu xmm3 X$edi

    ..Test_End

EndP
_________________________________________________________________________________________________________________________________________________

Proc memcmp_SSE2:
    Arguments @pBuffer1, @pBuffer2, @Lenght
    Local @Reminder
    Structure @XmmPreserve 80, @XMMReg0Dis 0, @XMMReg1Dis 16, @XMMReg2Dis 32, @XMMReg3Dis 48, @XMMReg4Dis 64
    Uses esi, edi, edx

    ; save the contents xmm registers to avoid altering them
    lea eax D@XMMReg0Dis | movdqu X$eax XMM0
    lea eax D@XMMReg1Dis | movdqu X$eax XMM1

    ; Step1 - Check if the lenght is zeroed. If lenght is 0, jump over the whole function
    mov eax D@Lenght
    ..Test_If_Not_Zero eax ; eax = 0 ? Lenght = 0, exit
        mov edx eax
        mov esi D@pBuffer1
        mov edi D@pBuffer2
        and edx 0-16 | mov eax edx | xor edx D@Lenght ; When 0 means lenght is divisible by 16 and we have no remainders, jmp over to the main function


        ; Step3 - This is similar to step2
        .Test_If_Not_Zero eax ; edx = 0 ? no remainders exit
            mov D@Reminder edx
            ; We are working with multiples of 16 bytes, therefore, we can get rid of using shr eax 4 and directly subtract 16 bytes on each loop
            ; On this way we get a bit more of speed while keeping performance. Interesting is that add eax 0-16 seems a bit faster then sub eax 16
            .Do
                movdqu xmm0 X$esi
                movdqu xmm1 X$edi
                pcmpeqd xmm0 xmm1
                movmskps edx xmm0
                If edx <> 0F
                    xor eax eax | jmp L4>>
                End_If
                add esi 16
                add edi 16
                add eax 0-16 ; subtract by 16 bytes. Faster then sub
            .Repeat_Until_Zero
            mov edx D@Reminder
        .Test_End

        .Test_If_Not_Zero edx

            ; Now becomes the trick. Here we will calculate the remainders of our previous routine stored in edx
            ; So, assuming our initial value was 43, we now have only 11 as remainder, which is 2 Dwords (8 bytes) + 3 bytes
            ; So we have 2 main blocks to check. One containing only the dwords checking. So, a value whose range is 0 to 12 (multiple of 4 only, so, 0, 4, 8, 12
            ; and other related to the final bytes (3), whose values are a maximum of 3, so 0, 1, 2, 3
            ; We will store the Dwords computation in dl and the Byte computation in dh
            ; This way is faster then we use shr eax 2 or something to divid the dword by 4 and later compute the opther byte remainders

            mov dh dl
            and dl 0-4 ; dl = our Dword computation. So, values multiples of 4 only, on a maximum of 12
            xor dh dl ; dh = our byte computation. So, values are multples of 1 only, on a maximum of 3
            Test_If_Not_Zero dl
                ; If dl = 0, so if we have no dwords remainder, jmp over to compute the byte remainders
                mov eax D$esi | cmp eax D$edi | jz L1> | xor eax eax | jmp L4> | L1: | add esi 4 | add edi 4 | add dl 0-4 | jz L2>
                mov eax D$esi | cmp eax D$edi | jz L1> | xor eax eax | jmp L4> | L1: | add esi 4 | add edi 4 | add dl 0-4 | jz L2>
                mov eax D$esi | cmp eax D$edi | jz L1> | xor eax eax | jmp L4> | L1: | add esi 4 | add edi 4
            Test_End
            L2:

            ; check if we have no byte remainders
            Test_If_Not_Zero dh ; dh = our byte computation. So, values are multples of 1 only, on a maximum of 3
                mov eax 0 ; surprisinly a bit faster then xor eax eax
                mov dl B$esi | cmp dl B$edi | jnz L4> | dec dh | jz L2>
                mov dl B$esi+1 | cmp dl B$edi+1 | jnz L4> | dec dh | jz L2>
                mov dl B$esi+2 | cmp dl B$edi+2 | jnz L4>
                L2:
            Test_End
        .Test_End
        mov eax &TRUE
    ..Test_End
L4:
    lea esi D@XMMReg0Dis | movdqu XMM0 X$esi
    lea edi D@XMMReg1Dis | movdqu XMM1 X$edi

EndP

Proc memmove:
    Arguments @pDest, @pSource, @Length
    Local @Dest, @Src;, @Chunk, @Remain, @Pos
    Uses esi, edi, ecx, edx

    ; Initialize
    mov ecx D@Length
    mov edi D@pDest | mov D@Dest edi
    mov esi D@pSource | mov D@Src esi
    lea edx D$esi+ecx ; Src+lenght

    ; Overlap check: if (dest >= src && dest < src + n)
    ..If_And edi >= esi, edi < edx
        .If ecx >s= 16
            Do
                 ; remain -= chunk . Chunk = 16 always
                sub ecx 16
                movdqu XMM0 X$esi+ecx   ; load from src + remain
                movdqu X$edi+ecx XMM0   ; store to dest + remain
            Loop_Until ecx < 16
        .End_If
        If ecx >s 0
            Do
                dec ecx
                mov al B$esi+ecx    ; load from src + remain
                mov B$edi+ecx al    ; store to dest + remain
            Loop_Until ecx =<s 0
        End_If
    ..Else
        ; Non overlap (Failing)
        mov eax ecx | shr ecx 4 ; ecx = n / 16
        jz L0>                           ; if 0 chunks, jump to remainder
            mov edx ecx | shl edx 4 | sub eax edx  ; remainder = n - (ecx * 16)
            mov edx 0                        ; index = 0
            Do
                movdqu XMM0 X$esi+edx*8      ; load 16 bytes from src + index*8
                movdqu X$edi+edx*8 XMM0      ; store to dest + index*8
                lea edx D$edx+2              ; increment index by 2 ( *8 = 16)
            Loop_Until_Zero ecx
            test eax eax | jz L4>            ; no remainder, exit
            jmp L9>                          ; jump to remainder
        L0:
            mov edx ecx | shl edx 4 | sub eax edx  ; remainder if <16
        L2:
            test eax eax | jz L4>            ; no remainder, exit
        L9:
            lea edi D$edi+edx*8              ; dest + index*8
            lea esi D$esi+edx*8              ; src + index*8
            Do
                movsb
            Loop_Until_Zero eax
        L4:
    ..End_If

    mov eax D@Dest

EndP

Proc MemMove_Old:
    Arguments @pDest, @pSource, @Length
    Uses esi, edi, ecx, edx

    mov edi D@pDest
    mov esi D@pSource
    mov ecx D@Length
    mov edx ecx ; Preserve original length

    ; Check for overlap and direction. If the destination is AFTER the source, copy backwards.
    ..If edi < esi
        ; We need to copy backwards to avoid overwriting unread data
        add esi ecx
        add edi ecx
        ; Now esi and edi point to the end of the data to be copied.
        ; Divide by 16 for 128-bit blocks
        shr ecx 4 | jz @L_Handle_Remainder_Backward
        Do
            sub esi 16
            sub edi 16
            movdqu XMM0 X$esi
            movdqu X$edi XMM0
        Loop_Until_Zero ecx
@L_Handle_Remainder_Backward:
        ; Handle the remaining bytes (using std)
        ; Get the remainder (length % 16)
        and edx 15 | jz @L_End
        ; Instead usind std and cld, we need to use point esi and edi to the proper positions
        sub esi edx ; point esi to the corrected position
        sub edi edx ; point esi to the corrected position
        Do
            movsb
        Loop_Until_Zero edx
    ..Else
        ; *** YOUR ORIGINAL CODE GOES HERE ***
        ; This block is for non-overlapping or Dest < Source
        ; It copies from the beginning forward (esi to edi)
        ; Divide by 16 for 128-bit blocks
        shr ecx 4 | jz @L_Handle_Remainder_Forward
        Do
            movdqu XMM0 X$esi
            movdqu X$edi XMM0
            add esi 16
            add edi 16
        Loop_Until_Zero ecx
@L_Handle_Remainder_Forward:
        ; Handle the remaining bytes (using movsb)
        ; Get the remainder (length % 16)
        and edx 15 | jz @L_End
        ; The loop for movsb is more efficient here
        Do
            movsb
        Loop_Until_Zero edx
    ..End_If
@L_End:

EndP



















































































































































































































































































































































