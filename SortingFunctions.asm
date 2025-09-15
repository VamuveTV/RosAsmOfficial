TITLE SortingFunctions

___________________________________________________________________________________________________________

;;
    QuickSort   Sedgesort   nrQsortAEx

;;

___________________________________________________________________________________________________________

;;
    QuickSort Algorithm
    
    pBaseArray - A pointer to the Array of data we want to sort. It an be anything. A array of structures, bytes, words, dwords, etc
    ArrayNum - The total number of elements on the array. Ex: If we are sorting, 5 structures, we feed this parameter as 5.
    Width - The size of each array. Ex: If a structure have 20 bytes, we use 20 as the parameter
    compare - A pointer to a callback function that will be used to make the comparitions. The call back always contains only 2 parameters to be sorted.
              For convention, we can label them as "element1" and "element2",
              where element1 is the 1st element of the array (or the 1st structure, if we are comparing structures) and
              element2 is the next element of the array (or the 2nd structure, if we are comparing structures).
              The callback must return:
              0 if the elements match (so, if the data being compared is the same. element1 = element2)
              1 if element2 is smaller then element1
              -1 if element2 is bigger then element1
              

                The callback can be built as this:

                Proc CallBackSort:
                    Arguments @Element1, @Element2
                    Local @Var1, @Var2
                    Uses ecx, edx, ebx

                    mov ecx D@Element2
                    mov edx D@Element1
                    mov eax D$ecx+SomeStruct.Data1Dis | mov D@Var2 eax
                    mov eax D$edx+SomeStruct.Data1Dis | mov D@Var1 eax

                    .If D@Var2 > eax
                        mov eax 0-1
                    .Else_If D@Var2 < eax
                        mov eax 1
                    .Else
                        xor eax eax
                    .End_If

                EndP

    Return Values: None. The qsort function does not return any value. The only values that must be returned (as 0, 1 and -1) are the ones in the callback function.


    Example of usage:

    a) Array of a structure formed by 2 Floats (8 bytes). The total amount of structures are 5

    [TestingArray7:
        TestingArray7.Data1: F$ 5
        TestingArray7.Data1a: F$ 7

        TestingArray7.Data2: F$ 122
        TestingArray7.Data2a: F$ 1

        TestingArray7.Data3: F$ 7
        TestingArray7.Data3a: F$ 18

        TestingArray7.Data4: F$ 1120
        TestingArray7.Data4a: F$ 35

        TestingArray7.Data5: F$ 25
        TestingArray7.Data5a: F$ 11]

        call 'FastCRT.qsort' TestingArray7, 5, 8, CallBackSort

        ; You can use a displavement (equates) to better visualize the members of the structure. Let´s say we want to sort the data taking onto accouunt
        the 2nd member. We can label the displacement of structure of floats as:
        
        [Testing.Data1Dis 0
         Testing.Data2Dis 4]
        
        [Size_Of_Testing 8]

        If we want the array of "Testing" structures be sorted using the 1st member "Testing.Data1Dis", we simply do:


                Proc CallBackSort:
                    Arguments @Element1, @Element2
                    Local @Var1, @Var2
                    Uses ecx, edx, ebx

                    mov ecx D@Element2
                    mov edx D@Element1
                    mov eax D$ecx+Testing.Data1Dis | mov D@Var2 eax
                    mov eax D$edx+Testing.Data1Dis | mov D@Var1 eax

                    .If D@Var2 > eax
                        mov eax 0-1
                    .Else_If D@Var2 < eax
                        mov eax 1
                    .Else
                        xor eax eax
                    .End_If

                EndP


        On that way, the resultant data will be all 5 structures sorted taking onto account the 1st member of each array of structures.
        On the other hand, if we want to sort the data using the 2nd member as a parameter, we simply can use Testing.Data2Dis.
;;


[CUTOFF 8]

[lostk: D$ 0 #30
 histk: D$ 0 #30]


Proc qsort:
    Arguments @pBaseArray, @ArrayNum, @width, @compare
    Local @stkptr, @lo, @hi, @mid
    Uses esi, edi, ebx, edx, ecx


    ; * Note: the number of stack entries required is no more than
    ;        1 + log2(size), so 30 is sufficient for any array
    If_Or D@ArrayNum < 2, D@width = 0
        mov eax &EINVAL
        ExitP
    End_If

    mov D@stkptr 0 ; initialize stack
    mov esi D@ArrayNum
    mov edi D@width
    mov ebx D@pBaseArray
    dec esi | imul esi edi | add esi ebx ; esi = ((esi-1)*edi)+ebx
    mov D@lo ebx
    mov D@hi esi
    ; this entry point is for pseudo-recursion calling:
    ; setting lo and hi and jumping to here is like recursion,
    ; but stkptr is  preserved, locals aren't, so we preserve stuff on the stack

@Recursive2:

    ; number of el's to sort
    mov eax esi | sub eax ebx | xor edx edx | div D@width | inc eax ; eax = ((eax-ebx)/edi)+1 ; (((A-C)/B)+1)
    ; on 1st loop, eax = esi. http://www.wolframalpha.com/input/?i=%28%28%28%28%28A-C%29%2FB%29%2B1%29-1%29*B%29%2BC
    ; below a certain size, it is faster to use a O(n^2) sorting method
    ...If eax <= CUTOFF

        call shortsort esi, ebx, D@width, D@compare


    ...Else
        ; First we pick a partititioning element.  The efficiency of the algorithm demands
        ; that we find one that is approximately the median of the values, but also that we select one fast.
        ; Using the first one produces bad performace if the array is already sorted, so we use the middle one,
        ; which would require a very  wierdly arranged array for worst case performance.
        ; Testing shows  that a median-of-three algorithm does not, in general, increase performance.
        shr eax 1 | imul eax D@width | add eax ebx | mov edi eax ; find middle element

        ; swap it to beginning of array
        call Swap ebx, edi, D@width, D@compare
        call Swap ebx, esi, D@width, D@compare
        call Swap edi, esi, D@width, D@compare

        call Routine1 edi, D@hi, D@width, D@compare

        add esi D@width
        cmp edi esi | jae D9>
            Do
                sub esi D@width
                cmp esi edi | jbe D9>
                push edi
                push esi
                    call D@compare esi, edi
                pop esi
                pop edi
            Loop_Until eax <> 0
        cmp edi esi | jb G3>

D9:
    Do
        mov eax D@lo | sub esi D@width
        cmp esi eax | jbe G6>

        push edi
        push esi
            call D@compare esi, edi
        pop esi
        pop edi

    Loop_Until eax <> 0

G3:
    mov eax D@lo

G6:
    mov edx D@hi
    mov ecx edx | sub ecx ebx
    mov edi esi | sub edi eax
    cmp edi ecx | jl M4>
    If eax < esi
        mov ecx D@stkptr
        mov D$lostk+ecx*4 eax
        mov D$histk+ecx*4 esi
        inc D@stkptr
    End_If

    mov edi D@width
    cmp ebx edx | jae A7>
    mov esi D@hi | mov edi D@width | mov D@lo ebx
    jmp @Recursive2

M4:

    If ebx < edx
        mov ecx D@stkptr
        mov D$lostk+ecx*4 ebx
        mov D$histk+ecx*4 edx
        inc D@stkptr
    End_If

    cmp eax esi | jae A7>
    mov ebx D@lo | mov edi D@width | mov D@hi esi
    jmp @Recursive2

    ...End_If

A7:

    dec D@stkptr | js E8>
    mov eax D@stkptr
    mov edx D$lostk+eax*4
    mov eax D$histk+eax*4
    mov D@lo edx
    mov D@hi eax
    mov esi eax ; hi
    mov ebx edx ; low
    jmp @Recursive2

E8:

EndP

_________________________________________________________________
Proc shortsort:
    Arguments @lo, @hi, @width, @comp
    Local @pChar

    mov ecx D@hi
    mov edi D@lo
    ..If edi > ecx

        mov edx D@width | lea eax D$ecx+edx | mov D@pChar eax

        .Do

            mov esi D@pChar
            mov ebx ecx
            .If esi <= edi
                Do
                    push edi
                    push ebx
                    push esi
                        call D@comp esi, ebx
                    pop esi
                    pop ebx
                    pop edi

                    If eax >s 0
                        mov ebx esi
                    End_If
                    add esi D@width
                Loop_Until esi > edi
            .End_If

            .If_And ebx <> edi, D@width <> 0
                mov eax edi
                mov ecx ebx | sub ecx edi | mov esi D@width
                L1:
                    mov dh B$ecx+eax
                    mov dl B$eax | mov B$ecx+eax dl
                    mov B$eax dh
                    inc eax
                    dec esi | jne L1<
            .End_If
            sub edi D@width
            mov ecx D@hi
        .Loop_Until edi <= D@hi

    ..End_If

EndP
______________________________________________

Proc Swap:
    Arguments @Struct1, @Struct2, @Width, @compare
    Local @Distance
    Uses ebx, ecx, edx, esi, edi

    mov ebx D@Struct1 | sub ebx D@Struct2 | jz L1> | mov D@Distance ebx
    call D@compare D@Struct1, D@Struct2
    .If eax >s 0
        mov ebx D@Distance
        mov eax D@Struct2
        mov ecx D@width
        L1:
            mov dh B$eax+ebx
            mov dl B$eax | mov B$eax+ebx dl
            mov B$eax dh
            inc eax
        dec ecx | jne L1<
    .End_If
L1:

EndP
__________________________________________________________________________________________

; ebx, edi, esi is altered and is being used in the main function. Do not changed it !!!

Proc Routine1:
    Arguments @Element2, @hi, @width, @compare
    Local @mid

@Recursive1:

    cmp D@Element2 ebx | jbe L1>

        Do
            add ebx D@width
            cmp ebx D@Element2 | jae L1>
            push ebx
                call D@compare ebx, D@Element2
            pop ebx
        Loop_Until eax >s 0 ; i inverted it accidentally. it must loop only if it is smaller or equal to zero

            ...If D@Element2 <= ebx
L1:

                Do
                    mov ecx D@width
                    mov eax D@hi
                    add ebx ecx
                    cmp ebx eax | ja L2>
                    push ebx
                        call D@compare ebx, D@Element2
                    pop ebx
                Loop_Until eax >s 0
            ...End_If

L2:
           Do
                sub esi D@width
                cmp esi D@Element2 | jbe L3>
                push esi
                    call D@compare esi, D@Element2
                pop esi
           Loop_Until eax <s= 0

L3:

        cmp ebx esi | ja L7>

        If ebx <> esi
            mov eax esi
            mov edx D@width
            mov ecx ebx | sub ecx esi | mov D@mid edx
            L0:
                mov dh B$eax+ecx
                mov dl B$eax | mov B$eax+ecx dl
                mov B$eax dh

                inc eax
                dec D@mid | jnz L0<
        End_If

        If D@Element2 = esi
            mov D@Element2 ebx
        End_If

    jmp @Recursive1

L7:

    mov edi D@Element2

EndP




___________________________________________________________________________________________________________



Proc Sedgesort:
    Arguments @pArray, @ArrayLen
    Uses ebx, esi, edi

    mov eax D@ArrayLen | dec eax
    call partial_quickersort D@pArray, 0, eax
    call insort D@pArray, D@ArrayLen

EndP

Proc partial_quickersort:
    Arguments @pArray, @Lower, @Upper
    Local @iCounter
    Uses ebx, esi, edi, edx

    mov edi D@pArray
    mov eax D@Upper
    sub eax D@Lower
    .If eax >s= 50
        mov esi D@Lower
        mov eax D@Upper | add eax esi | shr eax 1
        mov ebx D$edi+esi*4
        mov ecx D$edi+eax*4
        mov D$edi+esi*4 ecx
        mov D$edi+eax*4 ebx
        mov eax D@Upper
        inc eax | mov ebx eax
        mov ecx D$edi+esi*4

L1:
        Do
            inc esi
        Loop_Until D$edi+esi*4 => ecx

        Do
            dec ebx
        Loop_Until D$edi+ebx*4 <= ecx
        mov edx esi
        sub edx ebx
        dec edx | je L2>
            mov eax D$edi+esi*4
            mov edx D$edi+ebx*4
            mov D$edi+esi*4 edx
            mov D$edi+ebx*4 eax
L2:
            jne L1<

        mov D@iCounter esi
        mov esi D@Lower
        mov ecx D$edi+esi*4
        mov edx D$edi+ebx*4
        mov D$edi+esi*4 edx
        mov D$edi+ebx*4 ecx
        dec ebx
        call partial_quickersort D@pArray, esi, ebx
        call partial_quickersort D@pArray, D@iCounter, D@Upper
    .End_If

EndP

Proc insort:
    Arguments @pArray, @ArrayLen
    Uses edi, ebx

    mov edi D@pArray
    mov eax 1
    sub eax D@ArrayLen | jge @OutInsort
    xor ebx ebx
    mov esi D@ArrayLen
    dec esi

    .Do
        lea ebx D$ebx+1
        mov ecx D$edi+ebx*4

        Do
            mov eax D$edi+ebx*4-04
            cmp eax ecx | jbe @OutInsortInternalLoop
            mov D$edi+ebx*4 eax
        Loop_Until_Zero ebx
@OutInsortInternalLoop:
        mov D$edi+ebx*4 ecx
    .Loop_Until_Zero esi

@OutInsort:

EndP
__________________________________________________________________________________________________________________


Proc nrQsortAEx:
    Arguments @Array, @Count, @StructSize, @pFcn
    Local @cntr, @IndexFirst, @IndexLast, @MidPointer
    Structure @pArrayMem (60*4), @ArrayMemData1Dis 0
    Uses ebx, esi, edi, ecx, edx

    mov esi D@Array
    mov D@cntr 0

    ; allocate temporary storage in edi 60 dwords are more then enough to handle a structure with 10 Gb
    mov edi D@pArrayMem

    ; set First and Last reference values (They are indexes to the structure)
    mov D@IndexFirst 0
    mov eax D@Count | dec eax | mov D@IndexLast eax ; Last = count - 1

@outer_loop: B0:

    ; calculate midpoint
    mov eax D@IndexLast | add eax D@IndexFirst | shr eax 1
    imul eax D@StructSize | add eax D@Array | mov D@MidPointer eax

    mov ecx D@IndexFirst
    mov edx D@IndexLast

    .Do
        Do
            mov eax ecx | imul eax D@StructSize | add eax D@Array
            call D@pFcn eax, D@MidPointer
            ; <----- Guga Note: review this macro later. a simple cmp is enough and faster. If eax is signed and bigger or equal to 0, do jmp. Since CompareFunc2 returns 0,1, 0-1, a simple cmp with 0-1 should be enough
            inc ecx
        Loop_Until eax >s= 0
        dec ecx

        Do
            mov eax edx | imul eax D@StructSize | add eax D@Array
            call D@pFcn eax, D@MidPointer
            dec edx
        Loop_Until eax <s= 0
        inc edx

        cmp ecx edx | jg @exit_innerx ; If ecx > edx, exit inner loop

        mov ebx ecx | imul ebx D@StructSize | add ebx D@Array
        mov eax edx | imul eax D@StructSize | add eax D@Array
        call SwapStructures ebx, eax, D@StructSize
        inc ecx
        dec edx
    .Loop_Until ecx >s edx

@exit_innerx:
    If ecx =<s D@IndexLast ; compare only the addresses and not the values (they are indexes)
        mov eax D@cntr
        mov D$edi+eax*4 ecx
        mov ebx D@IndexLast
        mov D$edi+eax*4+4 ebx
        add D@cntr 2
    End_If

    ; retrieve last index from edx
    mov D@IndexLast edx  ; Last  = EDX
    cmp edx D@IndexFirst | jg @outer_loop    ; compare Last & First
    cmp D@cntr 0 | je @qsOut

        sub D@cntr 2
        mov eax D@cntr
        mov ebx D$edi+eax*4 | mov D@IndexFirst ebx
        mov ebx D$edi+eax*4+4 | mov D@IndexLast ebx
jmp @outer_loop

@qsOut:


EndP


Proc SwapStructures:
    Arguments @Struct1, @Struct2, @StructSize
    Uses ecx, edx, eax, ebx

    mov ecx D@Struct1 | mov eax ecx
    mov edx D@Struct2 | mov ebx edx

    mov ecx D@StructSize | dec ecx
        L1:
            mov dh B$eax+ecx
            mov dl B$ebx+ecx | mov B$eax+ecx dl
            mov B$ebx+ecx dh
        dec ecx | jnl L1<
EndP

































