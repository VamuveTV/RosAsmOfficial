TITLE FastStrFunctions



;;
    FastStrNchr
    
        The function searches for the first occurrence of the character c (an unsigned char) in the string pointed to by the argument str.
     
        An strchr() function is used to find the first occurrence of a specified character within the original string.
        In other words, an strchr() function checks whether the original string contains defined characters.
        If the character is found inside the string, it returns a pointer value; otherwise, it returns a null pointer.

    Arguments:
        InputString(in)- The string to be searched from.
        Char(in) - Character to be located. The function is case sentivive, so the char to be located is restricted to either Caps or not case.
        StringSize(in) - The size (in bytes) of the inpuut string
    
    Return Value:
        Returns a pointer to the first occurrence of the Char in the string, or &NULL if the Char isn't found.

    Remarks:
        The function is a variation of the C fuuction Strchr, but much faster. The user must provide the size of the inputed string
        so the function can easilly (and faster) locate the char. It will return the exact address where the 1st occurence of the char is found.
        If you want to skip to the next position of the string, all yopu need to do is simply increment the returning addres y 1 bytes.
        This will bypass the founded char to the next byte.

        

    Example of usage:
        [EquateStr: B$ "(((654+12) OR (170*2)) +3) SHR 4 AND 37", 0]
            
            mov esi EquateStr
            call StrLen esi
            mov ecx eax | add ecx esi
            call FastStrNchr esi, 'D', eax
            ; at eax it will return the adress staring at "D", so eax will be:
            (((654+12) OR (170*2)) +3).....D 37
            .............................> eax
            
;;

Proc FastStrNchr:
    Arguments @InputString, @Char, @StringSize
    Uses esi, ecx, ebx

    mov esi D@InputString

    ; Copý single Char to all bytes in xmm1 register
    movzx eax B@Char; | mov ebx eax
    imul eax 01010101 ; Broadcast Char into all bytes of eax
    movd xmm1 eax
    pshufd xmm1 xmm1 {SHUFFLE 3,3,3,3}; Broadcast cHar into all bytes of xmm1

    ; we start looking for the 1st 16 bytes (or less, if the string is smaller then 16)
    movups xmm0 X$esi
    pcmpeqb xmm0 xmm1
    pmovmskb eax xmm0 ; if 1 means it found it at the 1st pos
    .Test_If eax 1
        ; 1 means the char was found at the 1st byte. So we are poinitng eax at the start of the string, sicne the byte was found at pos 0 (1st byte)
        mov eax esi
    .Test_Else

        ; 0 Means that the char was not found or it is located at pos 0 (1st byte of the string).
        ; Since we used test before we already skiped the case of 1st byte being found
        bsf ax ax ; at eax will contains the position where the char was found (or zero if the char was not found)
        ; now we need to check if the string is smaller then 16 bytes. To do that we divide the string by 16 (4 dwords).
        ; If ecx results in 0 it means that the string size is smaller then 16 bytes long. So we are safe to jmp over to L0
        mov ecx D@StringSize | shr ecx 4 | jz L1> ; The String size if smaller then 16 bytes long. End the function

        mov ebx ecx ; the loop counter necessary to calculate and stop the loop of multiples of 16

        ; We already calculated the 1st 16 bytes. Therefore, we need o calculate the remainder bytes on the string.
        ; Since we are using multiples of 16 bytes, all we need to do if calculatre the amount of X loops that are multiple of 16
        ; Ex: String Size = 40 bytes. It means that we will perform 2 loops + 8 bytes = 16*2 + 8
        ; Since we already calculated the 1st 16 bytes at the start of the function, we need only to calculate the remainder
        ; bytes multiples of 16. So, the remainder on the example is 8 bytes that we already computed.
        ; Therefore, we only need to adjust esi to point 8 bytes ahead. That´s because, 8 + 16*2 = 40 bytes in total
        ; even if on the 1st loop we have partially precalculated it. (After all on the 1st loop we have 16 bytes from where the early
        ; 8 was already computed, it is uunecessary to perfoirm aditional computations to skip it. We simply compute it again, but with 8 bytes ahead

        ; calculate the amount of bytes to be incremented at the start of the string (in esi)
        mov eax ecx | mov ecx D@StringSize | shl eax 4 | sub ecx eax; | add esi ecx
        ; esi now points to the correct location advanced by xxx bytes. Therefore whatever goes from esi untill the end of the string is
        ; definitelly a multiple of 16
        Do
            movups xmm0 X$esi+ecx
            pcmpeqb xmm0 xmm1
            add esi 16
            pmovmskb eax xmm0
            dec ebx | jz L0>
        Test_Until_Not_Zero ax
L0:
        sub esi D@InputString | add esi 0-16
        bsf ax ax
        add eax esi
L1:
        ; Test if eax is not zero. If zero, means the char was not found. Else, add the starting string onto it to go to the proper address on exit
        Test_If_Not_Zero eax
            add eax ecx
            add eax D@InputString
        Test_End
    .Test_End

EndP





















































