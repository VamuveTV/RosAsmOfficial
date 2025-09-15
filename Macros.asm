TITLE Macros


;;
    General_Purpose_Macros
    Screen_Coordinate_Macros    RGB_Macros
    Conditional_If_Macros       Logical_If_Macros       Fpu_If_Macros       SSE_If_Macros
    Loop_Macros                 ObjectTypeCall_Macros   Alignment_Macros
    Procedure_Macros            SSE_Shuffle_Macros


Labels used:
    Conditional_If_Macros   A0, A1, A2, A3, A4, A5, A6, A7, A8, A9, X0, X1, X2, X3, X4

    Logical_If_Macros       B0, B1, B2, B3, B4, B5, B6, B7, B8, B9, Y0, Y1, Y2, Y3, Y4

    Fpu_If_Macros           C0, C1, C2, C3, C4, C5, C6, C7, C8, C9, Y5, Y6, Y7, Y8, Y9

    SSE_If_Macros           D0, D1, D2, D3, D4, D5, D6, D7, D8, D9
                            E0, E1, E2, E3, E4, E5, E6, E7, E8, E9
                            Z0, Z1, Z2, Z3, Z4, Z5, Z6, Z7, Z8, Z9
    
    Loop_Macros             F0, F1, F2, F3, F4, F5, F6, F7, F8, F9
                            G0, G1, G2, G3, G4, G5, G6, G7, G8, G9
                            H0, H1, H2, H3, H4, H5, H6, H7, H8, H9 ; Used in Fpu_Do only until H4 in '....Fpu_Do'
                            I0, I1, I2, I3, I4, I5, I6, I7, I8, I9 ; Used in SSE_S_Do only until H4 in '....SSE_S_Do'
                            J0, J1, J2, J3, J4, J5, J6, J7, J8, J9 ; Used in SSE_D_Do only until H4 in '....SSE_D_Do'
                            K0, K1, K2, K3, K4, K5, K6, K7, K8, K9 ; Used in Loop_Until only until H4 in '....Loop_Until'

    General_Purpose_Macros  P0, P1, P2
    Procedure_Macros        P9
;;

_________________________________________________________________________________________

General_Purpose_Macros:


; General purpose macros:

[push | push #1 | #+1]  [pop | pop #1 | #+1]

[mov | mov #1 #2 | #+2]

[inc | inc #1 | #+1]    [dec | dec #1 | #+1]

[call | push #L>2 | call #1]

[move | push #2 | pop #1 | #+2]      ; (for mem to mem moves, for example)

[Exchange | push #1 | push #2 | pop #1 | pop #2 | #+2]

[Agree | cmp #1 #3 | j#2 P0> | #+3]
[Reject | cmp #1 #3 | j#2 P1> | #+3 | jmp P0> | P1: | ret | P0:]

[On | cmp #1 #3 | jn#2 P2> | #4>L | P2:]

;;
    MAKE_LPARAM and MAKE_LPARAM2

        Creates a value for use as an lParam parameter in a message.
        The macro concatenates the specified values.

    Syntax:
        MAKE_LPARAM l, h
        MAKE_LPARAM2 l, h

    Parameters:
        l: The low-order word of the new value.
        h: The high-order word of the new value.
    
    Return value:
        If using MAKE_LPARAM, it will return no value.
        If using MAKE_LPARAM2, it will return in eax the new value

;;


[MAKE_LPARAM | (#1 or (#2 shl 16))] ; 1st arguments is LowWord, 2nd is HiWord
[MAKE_LPARAM2 | mov eax #2 | shl eax 16 | or eax #1]

;;
    HIWORD macro

        Retrieves the high-order word from the specified value.
        
        Syntax:
            HIWORD dwValue

        Parameters:
            dwValue: The value to be converted

        Return value:
            The macro returns in eax the high-order word of the specified value

        Example of usage:
            
            HIWORD 0_FF_1234
            
              Will return: eax = 0_FF

Older version: [HIWORD | mov eax #1 | shr eax 16 | and eax 0FFFF | movzx eax ax]
;;

[HIWORD | mov eax #1 | shr eax 16]

;;
    LOWORD macro

        Retrieves the low-order word from the specified value.
        
        Syntax:
            LOWORD dwValue

        Parameters:
            dwValue: The value to be converted

        Return value:
            The macro returns in eax the low-order word of the specified value

        Example of usage:
            
            LOWORD 0_FF_1234
            
              Will return: eax = 0_1234

Older version: [LOWORD | mov eax #1 | and eax 0FFFF | movzx eax ax]
;;

[LOWORD | mov eax #1 | and eax 0FFFF]

[MAKELONG | mov eax #1 | push ecx | mov ecx #2 | shl ecx 16 | or eax ecx | pop ecx]

_________________________________________________________________________________________

Screen_Coordinate_Macros:

;;
    GET_X_LPARAM and GET_X_LPARAM2 macros

        Retrieves the signed x-coordinate from the specified LPARAM value.

    Syntax:
        GET_X_LPARAM lp
        GET_X_LPARAM2 lp

    Parameters:
    
        lp: The data from which the x-coordinate is to be extracted.

    Return value:
        The macro returns in eax the X-Coordinate

    Remarks:
        Use GET_X_LPARAM GET_X_LPARAM2 and instead of LOWORD to extract signed coordinate data.
        Negative screen coordinates may be returned on multiple monitor systems.
;;

[GET_X_LPARAM | mov eax #1 | and eax 0FFFF | movsx eax ax]
[GET_X_LPARAM2 | mov eax #1 | and eax 0FFFF | movzx eax ax]

;;
    GET_Y_LPARAM and GET_Y_LPARAM2 macros

        Retrieves the signed y-coordinate from the specified LPARAM value.

    Syntax:
        GET_Y_LPARAM lp
        GET_Y_LPARAM2 lp

    Parameters:
    
        lp: The data from which the y-coordinate is to be extracted.

    Return value:
        The macro returns in eax the Y-Coordinate

    Remarks:
        Use GET_Y_LPARAM GET_Y_LPARAM2 and instead of HIWORD to extract signed coordinate data.
        Negative screen coordinates may be returned on multiple monitor systems.
;;

[GET_Y_LPARAM | mov eax #1 | shr eax 16 | movsx eax ax]
[GET_Y_LPARAM2 | mov eax #1 | shr eax 16 | and eax 0FFFF | movzx eax ax]

_________________________________________________________________________________________

RGB_Macros:

; return {RGB 011,022,033}
[RGB | (#1 or (#2 shl 8) or (#3 shl 16))]

; return Red Green, Blue values from a RGB color
[GET_RGBA_RED | mov eax #1 | and eax 0FF]
[GET_RGBA_GREEN | mov eax #1 | and eax 0FF00 | shr eax 8]
[GET_RGBA_BLUE | mov eax #1 | and eax 0FF0000 | shr eax 16]
[GET_RGBA_ALPHA | mov eax #1 | and eax 0FF000000 | shr eax 24]

[COLOR_RGBQUAD | (#1 or (#2 shl 8) or (#3 shl 16))]
; RBBQUAD is the same as BGRA => Blue+Green+Red+Alpha
[COLOR_BGRA | (#1 or (#2 shl 8) or (#3 shl 16))]
; return Red Green, Blue values from a RGBQUAD color
[GET_RGBQUAD_ALPHA | mov eax #1 | and eax 0FF000000 | shr eax 24]
[GET_RGBQUAD_RED | mov eax #1 | and eax 0FF0000 | shr eax 16]
[GET_RGBQUAD_GREEN | mov eax #1 | and eax 0FF00 | shr eax 8]
[GET_RGBQUAD_BLUE | mov eax #1 | and eax 0FF]

_________________________________________________________________________________________

Conditional_If_Macros:

; Equates for HLL comparisons (with 'If' and friends):

[= e   < b    > a    <s l    >s g    =< be    <= be    => ae    >= ae    <> ne]
[=<s le     <s= le      =>s ge      >s= ge]


;;

    Conditional If Macro Set. Labels used: A0, A1, A2, A3, A4, A5, A6, A7, A8, A9
                                           X0, X1, X2, X3, X4
    
    The Normal If, .If, ..If etc macro cannot be used nested. Neither their variations of If_and and If_Or.
    If_And macro is not the same as the logical AND operation. It is a condition that is achieved when all of the parameters obbey it.
    Ex:
    a) If a "and" b = YY, do this
        ecx = 17 whenever eax is bigger then 6 and smaller then 9. Otherwise ecx = 10. So if all of those conditions are set, ecx = 17
        mov eax 8 
        If_And eax > 6, eax < 9
            mov ecx 17
        Else
            mov ecx 10
        End_If

    If_Or macro is not the same as the logical OR operation. It is a condition that is achieved when any of one of the parameters obbey it.
    b) If a "or" b = YY, do this
        ecx = 17 whenever eax is equal to 6 or ecx is smaller then 200. Otherwise ecx = 10. So if any of those conditions are set, ecx = 17
        mov eax 8 
        If_Or eax = 6, ecx < 200
            mov ecx 17
        Else
            mov ecx 10
        End_If 

    The If macro is written on a level of organization. So, each "." before the If represents 1 nesting level. You cannot have 2 nesting conditions of the same level.
    If macros works in blocks. So, starts with no dot, then 1 dot, 2 dots, 3 dots and so on. Ex: "If", ".If", "..If" etc
    Ex:
    
    This is wrong. The 1st "If" (outter) will jmp to the 2nd End_If (Inner) instead the last one.
    a) If eax = 3       -----------------------
         mov ecx 17                 Wrong      |
         If ebx = 15    -------->    jump      |
            mov edx 1           |  destination |
         End_If         <------- <-------------
       End_if

    This is wrong. The 1st "If_Or" (outter) will jmp to the 2nd End_If (Inner) instead the last one. The same thing for If_And
    b) If_Or eax = 3, ecx = 5  -----------------------
         mov ecx 17                       Wrong      |
         If ebx = 15    -------->          jump      |
            mov edx 1           |        destination |
         End_If         <------- <--------------------
       End_if

    This is correct. The 1st ".If" (outter) will jmp to the last .End_If.
    a) .If eax = 3       -----------------------
         mov ecx 17                 Wrong      |
         If ebx = 15    -------->    jump      |
            mov edx 1           |  destination |
         End_If         <------- <-------------
       .End_if

    This is correct. The 1st "If_Or" (outter) will jmp to the 2nd End_If (Inner) instead the last one. The same thing for If_And
    b) .If_Or eax = 3, ecx = 5  ----------------------
         mov ecx 17                       Correct    |
         If ebx = 15    -------->          jump      |
            mov edx 1           |        destination |
         End_If         <-------                     |
       .End_if          <-----------------------------

    This is correct. The 1st "If_Or" (outter) will jmp to the 2nd End_If (Inner) instead the last one. The same thing for If_And
    b)  ...If_And ebx = 7, edx = 14  -----------------------------
            .If_Or eax = 3, ecx = 5  -----------------------      |
               mov ecx 17                       Correct    |      |
               If ebx = 15    -------->          jump      |      |
                  mov edx 1           |        destination |      |
               End_If         <-------                     |      |
            .End_if   <------------------------------------       |
        ...End_If   <----------------------------------------------

;;


[If | #=3 | cmp #1 #3 | jn#2 A0>]
[Else | jmp A1> | A0:]
[Else_if | Else | If #1 #2 #3]
[If_And    | If #1 #2 #3    | #+3]
[Else_If_And    | Else    | If_And    #F>L]
[If_Or    | cmp #1 #3 | j#2 X0> | #+3 | jmp A0> | X0:]
[Else_If_Or    | Else    | If_Or    #F>L]
[End_if | A0: | A1:]

[.If | #=3 | cmp #1 #3 | jn#2 A2>>]
[.Else | jmp A3>> | A2:]
[.Else_if | .Else | .If #1 #2 #3]
[.If_And    | .If #1 #2 #3    | #+3]
[.Else_If_And    | .Else    | .If_And    #F>L]
[.If_Or    | cmp #1 #3 | j#2 X1>> | #+3 | jmp A2>> | X1:]
[.Else_If_Or    | .Else    | .If_Or    #F>L]
[.End_if | A2: | A3:]

[..If | #=3 | cmp #1 #3 | jn#2 A4>>]
[..Else | jmp A5>> | A4:]
[..Else_if | ..Else | ..If #1 #2 #3]
[..If_And    | ..If #1 #2 #3    | #+3]
[..Else_If_And    | ..Else    | ..If_And    #F>L]
[..If_Or    | cmp #1 #3 | j#2 X2>> | #+3 | jmp A4>> | X2:]
[..Else_If_Or    | ..Else    | ..If_Or    #F>L]
[..End_if | A4: | A5:]

[...If | #=3 | cmp #1 #3 | jn#2 A6>>]
[...Else | jmp A7>> | A6:]
[...Else_if | ...Else | ...If #1 #2 #3]
[...If_And    | ...If #1 #2 #3    | #+3]
[...Else_If_And    | ...Else    | ...If_And    #F>L]
[...If_Or    | cmp #1 #3 | j#2 X3>> | #+3 | jmp A6>> | X3:]
[...Else_If_Or    | ...Else    | ...If_Or    #F>L]
[...End_if | A6: | A7:]

[....If | #=3 | cmp #1 #3 | jn#2 A8>>]
[....Else | jmp A9>> | A8:]
[....Else_if | ....Else | ....If #1 #2 #3]
[....If_And    | ....If #1 #2 #3    | #+3]
[....Else_If_And    | ....Else    | ....If_And    #F>L]
[....If_Or    | cmp #1 #3 | j#2 X4>> | #+3 | jmp A8>> | X4:]
[....Else_If_Or    | ....Else    | ....If_Or    #F>L]
[....End_if | A8: | A9:]

_________________________________________________________________________________________

Logical_If_Macros:

;;

    Logical If Macro Set. Labels used: B0, B1, B2, B3, B4, B5, B6, B7, B8, B9
                                       Y0, Y1, Y2, Y3, Y4

    The Logical Test_If, .Test_If, ..Test_If etc macro cannot be used nested. Neither their variations of Test_If_and and Test_If_Or.
    Test_If_And macro is not the same as the logical AND operation (Although it used conditional operations). It is a condition that is achieved when all of the parameters obbey it.
    The behaviour of those macros are similar to the Conditional If Macro Set, but using the test mnemonic to perform a logical comparation rather then a cmp.
    This is particulary usefull to check either a register or memory variable contains Bit operations such some Equates in the form of 00__1000_0000, since we are checking which
    Bit matches to the ones we are trying to compare to.
    
    Also we can use the macro sets to compare either a register contains a zero value or not.
    
    Examples of usage:
    
    a) Check if a certain register contains some equates.

        mov eax &BS_LEFT+&BS_TOP
        Test_If eax &BS_LEFT
            mov ecx 5
        Test_End

    b) Check if all registers obbey the rule. On this example, ecx will only be equal to 5 if eax and ecx contains BS_LEFT and BS_TOP, respectivelly

        mov eax &BS_LEFT
        Test_If_And eax &BS_LEFT, ecx &BS_TOP
            mov ecx 5
        Test_End

    c) Check if one of the registers obbey the rule. On this example, ecx will only be equal to 5 if eax or ecx contains BS_LEFT and BS_TOP, respectivelly

        mov eax &BS_LEFT
        Test_If_Or eax &BS_LEFT, ecx &BS_TOP
            mov ecx 5
        Test_End

    Special cases:

    a) Check the values simulating a NOT operator

        mov eax &BS_LEFT+&BS_TOP
        Test_If_Not eax &BS_LEFT
            mov ecx 5
        Test_End

        works similar to:

        mov eax &BS_LEFT+&BS_TOP
        Test_If eax (NOT &BS_LEFT)
            mov ecx 5
        Test_End

        The same thing goes to the others And and Or macros, that functionality is the samme as in itens "b' and "c' above

    b) Check if a value is zero. There are 2 situations where you can see if a register is zero. One of them is using the
       Test macro with both registers or addresses are the same. Or you can also use a specialized macro called Test_If_Zero that uses only 1 parameter
       to perform the check

       Examples:
        a) the two parameters are the same register eax
            Test_If_Not eax eax
                mov ecx 5
            Test_End

            This situation is the same as
            
            If eax = 0
                mov ecx 5
            End_If

        b) Using the Test_If_Zero maacro:

            Test_If_Zero eax
                mov ecx 100
            Test_End

        Also, another similaarity is this:

            Test_If eax eax
                mov ecx 5
            Test_End

            Is the same as:

            If eax <> 0
                mov ecx 5
            End_If
;;


[Test_If    |#=2| test #1 #2 | jz B0>]
[Test_Else  | jmp B1>  | B0:]
[Test_Else_If | Test_Else | Test_If #1 #2]
[Test_If_And  | Test_If #1 #2 | #+2]
[Test_Else_If_And  | Test_Else | Test_If_And  #F>L]
[Test_If_Or  | test #1 #2 | jnz Y0> | #+2 | jmp B0> | Y0:]
[Test_Else_If_Or  | Test_Else | Test_If_Or  #F>L]
[Test_If_Not     |#=2| test #1 #2 | jnz B0> ]
[Test_Else_If_Not    | Test_Else    | Test_If_Not    #1 #2]
[Test_If_Not_And    | Test_If_Not    #1 #2 | #+2]
[Test_Else_If_Not_And    | Test_Else    | Test_If_Not_And    #F>L ]
[Test_If_Zero  |#=1| test #1 #1 | jnz B0>]
[Test_If_Not_Zero  |#=1| test #1 #1 | jz B0>]
[Test_End | B0: | B1:]


[.Test_If    |#=2| test #1 #2 | jz B2>>]
[.Test_Else  | jmp B3>>  | B2:]
[.Test_Else_If | .Test_Else | .Test_If #1 #2]
[.Test_If_And  | .Test_If #1 #2 | #+2]
[.Test_Else_If_And  | .Test_Else | .Test_If_And  #F>L]
[.Test_If_Or  | test #1 #2 | jnz Y1> | #+2 | jmp B2>> | Y1:]
[.Test_Else_If_Or  | .Test_Else | .Test_If_Or  #F>L]
[.Test_If_Not     |#=2| test #1 #2 | jnz B2>> ]
[.Test_Else_If_Not    | .Test_Else    | .Test_If_Not    #1 #2]
[.Test_If_Not_And    | .Test_If_Not    #1 #2 | #+2]
[.Test_Else_If_Not_And    | .Test_Else    | .Test_If_Not_And    #F>L ]
[.Test_If_Zero  |#=1| test #1 #1 | jnz B2>>]
[.Test_If_Not_Zero  |#=1| test #1 #1 | jz B2>>]
[.Test_End | B2: | B3:]

[..Test_If    |#=2| test #1 #2 | jz B4>>]
[..Test_Else  | jmp B5>>  | B4:]
[..Test_Else_If | ..Test_Else | ..Test_If #1 #2]
[..Test_If_And  | ..Test_If #1 #2 | #+2]
[..Test_Else_If_And  | ..Test_Else | ..Test_If_And  #F>L]
[..Test_If_Or  | test #1 #2 | jnz Y2> | #+2 | jmp B4>> | Y2:]
[..Test_Else_If_Or  | ..Test_Else | ..Test_If_Or  #F>L]
[..Test_If_Not     |#=2| test #1 #2 | jnz B4>> ]
[..Test_Else_If_Not    | ..Test_Else    | ..Test_If_Not    #1 #2]
[..Test_If_Not_And    | ..Test_If_Not    #1 #2 | #+2]
[..Test_Else_If_Not_And    | ..Test_Else    | ..Test_If_Not_And    #F>L ]
[..Test_If_Zero  |#=1| test #1 #1 | jnz B4>>]
[..Test_If_Not_Zero  |#=1| test #1 #1 | jz B4>>]
[..Test_End | B4: | B5:]

[...Test_If    |#=2| test #1 #2 | jz B6>>]
[...Test_Else  | jmp B7>>  | B6:]
[...Test_Else_If | ...Test_Else | ...Test_If #1 #2]
[...Test_If_And  | ...Test_If #1 #2 | #+2]
[...Test_Else_If_And  | ...Test_Else | ...Test_If_And  #F>L]
[...Test_If_Or  | test #1 #2 | jnz Y3> | #+2 | jmp B6>> | Y3:]
[...Test_Else_If_Or  | ...Test_Else | ...Test_If_Or  #F>L]
[...Test_If_Not     |#=2| test #1 #2 | jnz B6>> ]
[...Test_Else_If_Not    | ...Test_Else    | ...Test_If_Not    #1 #2]
[...Test_If_Not_And    | ...Test_If_Not    #1 #2 | #+2]
[...Test_Else_If_Not_And    | ...Test_Else    | ...Test_If_Not_And    #F>L ]
[...Test_If_Zero  |#=1| test #1 #1 | jnz B6>>]
[...Test_If_Not_Zero  |#=1| test #1 #1 | jz B6>>]
[...Test_End | B6: | B7:]

[....Test_If    |#=2| test #1 #2 | jz B8>>]
[....Test_Else  | jmp B9>>  | B8:]
[....Test_Else_If | ....Test_Else | ....Test_If #1 #2]
[....Test_If_And  | ....Test_If #1 #2 | #+2]
[....Test_Else_If_And  | ....Test_Else | ....Test_If_And  #F>L]
[....Test_If_Or  | test #1 #2 | jnz Y4> | #+2 | jmp B8>> | Y4:]
[....Test_Else_If_Or  | ....Test_Else | ....Test_If_Or  #F>L]
[....Test_If_Not     |#=2| test #1 #2 | jnz B8>> ]
[....Test_Else_If_Not    | ....Test_Else    | ....Test_If_Not    #1 #2]
[....Test_If_Not_And    | ....Test_If_Not    #1 #2 | #+2]
[....Test_Else_If_Not_And    | ....Test_Else    | ....Test_If_Not_And    #F>L ]
[....Test_If_Zero  |#=1| test #1 #1 | jnz B8>>]
[....Test_If_Not_Zero  |#=1| test #1 #1 | jz B8>>]
[....Test_End | B8: | B9:]

_________________________________________________________________________________________

Fpu_If_Macros:

;;

    Fpu If Macro Set. Labels used: C0, C1, C2, C3, C4, C5, C6, C7, C8, C9
                                                       Y5, Y6, Y7, Y8, Y9

    The Fpu_If, .Fpu_If, ..Fpu_If, etc macro cannot be used nested. Neither their variations of Fpu_If_And and Fpu_If_Or.
    The macro set was designed to work with FPU data (Real4 or Real8) - non integer. The parameters can be a mem32, mem64, mem80 or fpu registers
    Fpu_If_And and Fpu_If_Or macros are not the same as the logical AND/OR operations (Although it used conditional operations). It is a condition that is achieved when all of the parameters obbey it.
    The behaviour of those macros are similar to the Conditional If Macro Set, but using the test mnemonic to perform a logical comparation rather then a cmp.
    
    Examples of usage:
    
    a) Check if a certain register contains some equates.

        Fpu_If F$MyValue <= F$Float_Zero
            mov ecx 5
        Fpu_End_If

    b) Check if all registers obbey the rule. On this example, ecx will only be equal to 5 if ST0 is bigger then MyValue and also if Myvalue2 = MyValue5

        Fpu_If_And ST0 > F$MyValue, R$Myvalue2 = R$MyValue5
            mov ecx 5
        Fpu_Else
            mov ebx 210
        Fpu_End_If

    c) Check if one of the registers obbey the rule. On this example, ecx will only be equal to 5 whenever ST0 is bigger then MyValue or if Myvalue2 = MyValue5

        Fpu_If_Or ST0 > F$MyValue, R$Myvalue2 = R$MyValue5
            mov ecx 5
        Fpu_Else
            mov ebx 210
        Fpu_End_If

    Special cases:

;;

[Fpu_If | #=3 | fld #3 | fld #1 | fcompp | fstsw ax | fwait | sahf | jn#2 C0>>]
[Fpu_Else_If | Fpu_Else | Fpu_If #1 #2 #3]
[Fpu_Else | jmp C1>> | C0:]
[Fpu_End_If | C0: | C1:]
[Fpu_If_And | Fpu_If #1 #2 #3 | #+3]
[Fpu_Else_If_And | Fpu_Else | Fpu_If_And #F>L]
[Fpu_If_Or | fld #3 | fld #1 | fcompp | fstsw ax | fwait | sahf | j#2 Y5> | #+3 | jmp C0> | Y5:]
[Fpu_Else_If_Or | Fpu_Else | Fpu_If_Or   #F>L]


[.Fpu_If | #=3 | fld #3 | fld #1 | fcompp | fstsw ax | fwait | sahf | jn#2 C2>>]
[.Fpu_Else_If | .Fpu_Else | .Fpu_If #1 #2 #3]
[.Fpu_Else | jmp C3>> | C2:]
[.Fpu_End_If | C2: | C3:]
[.Fpu_If_And | .Fpu_If #1 #2 #3 | #+3]
[.Fpu_Else_If_And | .Fpu_Else | .Fpu_If_And #F>L]
[.Fpu_If_Or | fld #3 | fld #1 | fcompp | fstsw ax | fwait | sahf | j#2 Y6> | #+3 | jmp C2> | Y6:]
[.Fpu_Else_If_Or | .Fpu_Else | .Fpu_If_Or   #F>L]


[..Fpu_If | #=3 | fld #3 | fld #1 | fcompp | fstsw ax | fwait | sahf | jn#2 C4>>]
[..Fpu_Else_If | ..Fpu_Else | ..Fpu_If #1 #2 #3]
[..Fpu_Else | jmp C5>> | C4:]
[..Fpu_End_If | C4: | C5:]
[..Fpu_If_And | ..Fpu_If #1 #2 #3 | #+3]
[..Fpu_Else_If_And | ..Fpu_Else | ..Fpu_If_And #F>L]
[..Fpu_If_Or | fld #3 | fld #1 | fcompp | fstsw ax | fwait | sahf | j#2 Y7> | #+3 | jmp C4> | Y7:]
[..Fpu_Else_If_Or | ..Fpu_Else | ..Fpu_If_Or   #F>L]


[...Fpu_If | #=3 | fld #3 | fld #1 | fcompp | fstsw ax | fwait | sahf | jn#2 C6>>]
[...Fpu_Else_If | ...Fpu_Else | ...Fpu_If #1 #2 #3]
[...Fpu_Else | jmp C7>> | C6:]
[...Fpu_End_If | C6: | C7:]
[...Fpu_If_And | ...Fpu_If #1 #2 #3 | #+3]
[...Fpu_Else_If_And | ...Fpu_Else | ...Fpu_If_And #F>L]
[...Fpu_If_Or | fld #3 | fld #1 | fcompp | fstsw ax | fwait | sahf | j#2 Y8> | #+3 | jmp C6> | Y8:]
[...Fpu_Else_If_Or | ...Fpu_Else | ...Fpu_If_Or   #F>L]


[....Fpu_If | #=3 | fld #3 | fld #1 | fcompp | fstsw ax | fwait | sahf | jn#2 C8>>]
[....Fpu_Else_If | ....Fpu_Else | ....Fpu_If #1 #2 #3]
[....Fpu_Else | jmp C9>> | C8:]
[....Fpu_End_If | C8: | C9:]
[....Fpu_If_And | ....Fpu_If #1 #2 #3 | #+3]
[....Fpu_Else_If_And | ....Fpu_Else | ....Fpu_If_And #F>L]
[....Fpu_If_Or | fld #3 | fld #1 | fcompp | fstsw ax | fwait | sahf | j#2 Y9> | #+3 | jmp C8> | Y9:]
[....Fpu_Else_If_Or | ....Fpu_Else | ....Fpu_If_Or   #F>L]


_________________________________________________________________________________________

SSE_If_Macros:

;;

    SSE If Macro Set. Labels used: D0, D1, D2, D3, D4, D5, D6, D7, D8, D9
                                   E0, E1, E2, E3, E4, E5, E6, E7, E8, E9
                                   Z0, Z1, Z2, Z3, Z4, Z5, Z6, Z7, Z8, Z9

    The Fpu_If, .Fpu_If, ..Fpu_If, etc macro cannot be used nested. Neither their variations of Fpu_If_And and Fpu_If_Or.
    The macro set was designed to work with FPU data (Real4 or Real8) - non integer. The parameters can be a mem32, mem64, mem80 or fpu registers
    Fpu_If_And and Fpu_If_Or macros are not the same as the logical AND/OR operations (Although it used conditional operations). It is a condition that is achieved when all of the parameters obbey it.
    The behaviour of those macros are similar to the Conditional If Macro Set, but using the test mnemonic to perform a logical comparation rather then a cmp.
    
    Examples of usage:
;;

;   SSE comparision macros to use Double (Real8) data as input

[SSE_D_If | #=3 | comisd #1 #3 | jn#2 D0>]
[SSE_D_Else | jmp D1> | D0:]
[SSE_D_Else_if | SSE_D_Else | SSE_D_If #1 #2 #3]
[SSE_D_If_And    | SSE_D_If #1 #2 #3    | #+3]
[SSE_D_Else_If_And    | SSE_D_Else    | SSE_D_If_And    #F>L]
[SSE_D_If_Or    | comisd #1 #3 | j#2 Z0> | #+3 | jmp D0> | Z0:]
[SSE_D_Else_If_Or    | SSE_D_Else    | SSE_D_If_Or    #F>L]
[SSE_D_End_If | D0: | D1:]

[.SSE_D_If | #=3 | comisd #1 #3 | jn#2 D2>>]
[.SSE_D_Else | jmp D3>> | D2:]
[.SSE_D_Else_if | .SSE_D_Else | .SSE_D_If #1 #2 #3]
[.SSE_D_If_And    | .SSE_D_If #1 #2 #3    | #+3]
[.SSE_D_Else_If_And    | .SSE_D_Else    | .SSE_D_If_And    #F>L]
[.SSE_D_If_Or    | comisd #1 #3 | j#2 Z1>> | #+3 | jmp D2>> | Z1:]
[.SSE_D_Else_If_Or    | .SSE_D_Else    | .SSE_D_If_Or    #F>L]
[.SSE_D_End_If | D2: | D3:]

[..SSE_D_If | #=3 | comisd #1 #3 | jn#2 D4>>]
[..SSE_D_Else | jmp D5>> | D4:]
[..SSE_D_Else_if | ..SSE_D_Else | ..SSE_D_If #1 #2 #3]
[..SSE_D_If_And    | ..SSE_D_If #1 #2 #3    | #+3]
[..SSE_D_Else_If_And    | ..SSE_D_Else    | ..SSE_D_If_And    #F>L]
[..SSE_D_If_Or    | comisd #1 #3 | j#2 Z2>> | #+3 | jmp D4>> | Z2:]
[..SSE_D_Else_If_Or    | ..SSE_D_Else    | ..SSE_D_If_Or    #F>L]
[..SSE_D_End_If | D4: | D5:]

[...SSE_D_If | #=3 | comisd #1 #3 | jn#2 D6>>]
[...SSE_D_Else | jmp D7>> | D6:]
[...SSE_D_Else_if | ...SSE_D_Else | ...SSE_D_If #1 #2 #3]
[...SSE_D_If_And    | ...SSE_D_If #1 #2 #3    | #+3]
[...SSE_D_Else_If_And    | ...SSE_D_Else    | ...SSE_D_If_And    #F>L]
[...SSE_D_If_Or    | comisd #1 #3 | j#2 Z3>> | #+3 | jmp D6>> | Z3:]
[...SSE_D_Else_If_Or    | ...SSE_D_Else    | ...SSE_D_If_Or    #F>L]
[...SSE_D_End_If | D6: | D7:]

[....SSE_D_If | #=3 | comisd #1 #3 | jn#2 D8>>]
[....SSE_D_Else | jmp D9>> | D8:]
[....SSE_D_Else_if | ....SSE_D_Else | ....SSE_D_If #1 #2 #3]
[....SSE_D_If_And    | ....SSE_D_If #1 #2 #3    | #+3]
[....SSE_D_Else_If_And    | ....SSE_D_Else    | ....SSE_D_If_And    #F>L]
[....SSE_D_If_Or    | comisd #1 #3 | j#2 Z4>> | #+3 | jmp D8>> | Z4:]
[....SSE_D_Else_If_Or    | ....SSE_D_Else    | ....SSE_D_If_Or    #F>L]
[....SSE_D_End_If | D8: | D9:]

;   SSE comparision macros to use Single (Real4) data as input

[SSE_S_If | #=3 | comiss #1 #3 | jn#2 E0>]
[SSE_S_Else | jmp E1> | E0:]
[SSE_S_Else_if | SSE_S_Else | SSE_S_If #1 #2 #3]
[SSE_S_If_And    | SSE_S_If #1 #2 #3    | #+3]
[SSE_S_Else_If_And    | SSE_S_Else    | SSE_S_If_And    #F>L]
[SSE_S_If_Or    | comiss #1 #3 | j#2 Z5> | #+3 | jmp E0> | Z5:]
[SSE_S_Else_If_Or    | SSE_S_Else    | SSE_S_If_Or    #F>L]
[SSE_S_End_If | E0: | E1:]

[.SSE_S_If | #=3 | comiss #1 #3 | jn#2 E2>>]
[.SSE_S_Else | jmp E3>> | E2:]
[.SSE_S_Else_if | .SSE_S_Else | .SSE_S_If #1 #2 #3]
[.SSE_S_If_And    | .SSE_S_If #1 #2 #3    | #+3]
[.SSE_S_Else_If_And    | .SSE_S_Else    | .SSE_S_If_And    #F>L]
[.SSE_S_If_Or    | comiss #1 #3 | j#2 Z6>> | #+3 | jmp E2>> | Z6:]
[.SSE_S_Else_If_Or    | .SSE_S_Else    | .SSE_S_If_Or    #F>L]
[.SSE_S_End_If | E2: | E3:]

[..SSE_S_If | #=3 | comiss #1 #3 | jn#2 E4>>]
[..SSE_S_Else | jmp E5>> | E4:]
[..SSE_S_Else_if | ..SSE_S_Else | ..SSE_S_If #1 #2 #3]
[..SSE_S_If_And    | ..SSE_S_If #1 #2 #3    | #+3]
[..SSE_S_Else_If_And    | ..SSE_S_Else    | ..SSE_S_If_And    #F>L]
[..SSE_S_If_Or    | comiss #1 #3 | j#2 Z7>> | #+3 | jmp E4>> | Z7:]
[..SSE_S_Else_If_Or    | ..SSE_S_Else    | ..SSE_S_If_Or    #F>L]
[..SSE_S_End_If | E4: | E5:]

[...SSE_S_If | #=3 | comiss #1 #3 | jn#2 E6>>]
[...SSE_S_Else | jmp E7>> | E6:]
[...SSE_S_Else_if | ...SSE_S_Else | ...SSE_S_If #1 #2 #3]
[...SSE_S_If_And    | ...SSE_S_If #1 #2 #3    | #+3]
[...SSE_S_Else_If_And    | ...SSE_S_Else    | ...SSE_S_If_And    #F>L]
[...SSE_S_If_Or    | comiss #1 #3 | j#2 Z8>> | #+3 | jmp E6>> | Z8:]
[...SSE_S_Else_If_Or    | ...SSE_S_Else    | ...SSE_S_If_Or    #F>L]
[...SSE_S_End_If | E6: | E7:]

[....SSE_S_If | #=3 | comiss #1 #3 | jn#2 E8>>]
[....SSE_S_Else | jmp E9>> | E8:]
[....SSE_S_Else_if | ....SSE_S_Else | ....SSE_S_If #1 #2 #3]
[....SSE_S_If_And    | ....SSE_S_If #1 #2 #3    | #+3]
[....SSE_S_Else_If_And    | ....SSE_S_Else    | ....SSE_S_If_And    #F>L]
[....SSE_S_If_Or    | comiss #1 #3 | j#2 Z9>> | #+3 | jmp E8>> | Z9:]
[....SSE_S_Else_If_Or    | ....SSE_S_Else    | ....SSE_S_If_Or    #F>L]
[....SSE_S_End_If | E8: | E9:]

_________________________________________________________________________________________

Loop_Macros:

;;
    Looping Macro Set. Labels used: F0, F1, F2, F3, F4, F5, F6, F7, F8, F9
                                    G0, G1, G2, G3, G4, G5, G6, G7, G8, G9
                                    H0, H1, H2, H3, H4, H5, H6, H7, H8, H9 ; Used in Fpu_Do only until H4 in '....Fpu_Do'
                                    I0, I1, I2, I3, I4, I5, I6, I7, I8, I9 ; Used in SSE_S_Do only until H4 in '....SSE_S_Do'
                                    J0, J1, J2, J3, J4, J5, J6, J7, J8, J9 ; Used in SSE_D_Do only until H4 in '....SSE_D_Do'
                                    K0, K1, K2, K3, K4, K5, K6, K7, K8, K9 ; Used in Loop_Until only until H4 in '....Loop_Until'


    Guga Note:
        Create a set of AND macro such as:
            [.While | #=5 | F2: | cmp #1 #3 | jn#2 F3>> | cmp #4 #5 | jn#2 F3>>]
            [.End_While | jmp F2<< | F3:]
        And also some to brea the conditional oloops
        [Break_If | #=3 | cmp #1 #3 | j#2 F3>>]

        Create While OR
            [.While_OR | #=5 | F2: | cmp #1 #3 | j#2 F4> | cmp #4 #5 | jn#2 F3>> | F4: ]
            [.End_While_OR | jmp F2<< | F3:]

;;

[While | #=3 | F0: | cmp #1 #3 | jn#2 F1>]
[While_And   | F0: | While_And2   #F>L ]
[While_And2  | cmp #1 #3 | jn#2 F1> | #+3]
[While_Or    | F0: | While_Or2 #F>L]
[While_Or2 | cmp #1 #3 | j#2 M0> | #+3 | jmp F1> | M0:]
[End_While | jmp F0< | F1:]

[.While | #=3 | F2: | cmp #1 #3 | jn#2 F3>>]
[.While_And   | F2: | .While_And2   #F>L ]
[.While_And2  | cmp #1 #3 | jn#2 F3>> | #+3]
[.While_Or    | F2: | .While_Or2 #F>L]
[.While_Or2 | cmp #1 #3 | j#2 M1> | #+3 | jmp F3> | M1:]
[.End_While | jmp F2<< | F3:]

[..While | #=3 | F4: | cmp #1 #3 | jn#2 F5>>]
[..While_And   | F4: | ..While_And2   #F>L ]
[..While_And2  | cmp #1 #3 | jn#2 F5>> | #+3]
[..While_Or    | F4: | ..While_Or2 #F>L]
[..While_Or2 | cmp #1 #3 | j#2 M2> | #+3 | jmp F5> | M2:]
[..End_While | jmp F4<< | F5:]

[...While | #=3 | F6: | cmp #1 #3 | jn#2 F7>>]
[...While_And   | F6: | ...While_And2   #F>L ]
[...While_And2  | cmp #1 #3 | jn#2 F7>> | #+3]
[...While_Or    | F6: | ...While_Or2 #F>L]
[...While_Or2 | cmp #1 #3 | j#2 M3> | #+3 | jmp F7> | M3:]
[...End_While | jmp F6<< | F7:]

[....While | #=3 | F8: | cmp #1 #3 | jn#2 F9>>]
[....While_And   | F8: | ....While_And2   #F>L ]
[....While_And2  | cmp #1 #3 | jn#2 F9>> | #+3]
[....While_Or    | F8: | ....While_Or2 #F>L]
[....While_Or2 | cmp #1 #3 | j#2 M4> | #+3 | jmp F9> | M4:]
[....End_While | jmp F8<< | F9:]


[Fpu_While | G0: | fld #3 | fld #1 | fcompp | fstsw ax | fwait | sahf | jn#2 G1>]
[Fpu_End_While | jmp G0< | G1:]

[.Fpu_While | G2: | fld #3 | fld #1 | fcompp | fstsw ax | fwait | sahf | jn#2 G3>>]
[.Fpu_End_While | jmp G2<< | G3:]

[..Fpu_While | G4: | fld #3 | fld #1 | fcompp | fstsw ax | fwait | sahf | jn#2 G5>>]
[..Fpu_End_While | jmp G4<< | G5:]

[...Fpu_While | G6: | fld #3 | fld #1 | fcompp | fstsw ax | fwait | sahf | jn#2 G7>>]
[...Fpu_End_While | jmp G6<< | G7:]

[....Fpu_While | G8: | fld #3 | fld #1 | fcompp | fstsw ax | fwait | sahf | jn#2 G9>>]
[....Fpu_End_While | jmp G8<< | G9:]


[Fpu_Do | H0:]
[Fpu_Loop_Until | fld #3 | fld #1 | fcompp | fstsw ax | fwait | sahf | jn#2 H0<]

[.Fpu_Do | H1:]
[.Fpu_Loop_Until | fld #3 | fld #1 | fcompp | fstsw ax | fwait | sahf | jn#2 H1<<]

[..Fpu_Do | H2:]
[..Fpu_Loop_Until | fld #3 | fld #1 | fcompp | fstsw ax | fwait | sahf | jn#2 H2<<]

[...Fpu_Do | H3:]
[...Fpu_Loop_Until | fld #3 | fld #1 | fcompp | fstsw ax | fwait | sahf | jn#2 H3<<]

[....Fpu_Do | H4:]
[....Fpu_Loop_Until | fld #3 | fld #1 | fcompp | fstsw ax | fwait | sahf | jn#2 H4<<]


[SSE_S_Do | I0:]
[SSE_S_Loop_Until | comiss #1 #3 | jn#2 I0<]

[.SSE_S_Do | I1:]
[.SSE_S_Loop_Until | comiss #1 #3 | jn#2 I1<<]

[..SSE_S_Do | I2:]
[..SSE_S_Loop_Until | comiss #1 #3 | jn#2 I2<<]

[...SSE_S_Do | I3:]
[...SSE_S_Loop_Until | comiss #1 #3 | jn#2 I3<<]

[....SSE_S_Do | I4:]
[....SSE_S_Loop_Until | comiss #1 #3 | jn#2 I4<<]


[SSE_D_Do | J0:]
[SSE_D_Loop_Until | comisd #1 #3 | jn#2 J0<]

[.SSE_D_Do | J1:]
[.SSE_D_Loop_Until | comisd #1 #3 | jn#2 J1<<]

[..SSE_D_Do | J2:]
[..SSE_D_Loop_Until | comisd #1 #3 | jn#2 J2<<]

[...SSE_D_Do | J3:]
[...SSE_D_Loop_Until | comisd #1 #3 | jn#2 J3<<]

[....SSE_D_Do | J4:]
[....SSE_D_Loop_Until | comisd #1 #3 | jn#2 J4<<]



[Do | K0:]
[Loop_Until | #=3 | cmp #1 #3 | jn#2 K0<]
[Loop_Until_Zero | dec #1 | jne K0<]
[Do_Loop | jmp K0<]
[Test_Until_Zero | test #1 #1 | jne K0<] ; same as Loop_Until ecx = 0, but faster
[Test_Until_Not_Zero | test #1 #1 | je K0<] ; same as Loop_Until ecx = 0, but faster
[Test_Until | test #1 #3 | jn#2 K0<] ; same as Loop_Until ecx = 0, but faster
[Repeat_Until_Zero | jne K0<]

[.Do | K1:]
[.Loop_Until | #=3 | cmp #1 #3 | jn#2 K1<<]
[.Loop_Until_Zero | dec #1 | jne K1<<]
[.Test_Until_Zero | test #1 #1 | jne K1<<] ; same as Loop_Until ecx = 0, but faster
[.Test_Until_Not_Zero | test #1 #1 | je K1<<] ; same as Loop_Until ecx = 0, but faster
[.Test_Until | test #1 #3 | jn#2 K1<<] ; same as Loop_Until ecx = 0, but faster
[.Repeat_Until_Zero | jne K1<<]


[..Do | K2:]
[..Loop_Until | #=3 | cmp #1 #3 | jn#2 K2<<]
[..Loop_Until_Zero | dec #1 | jne K2<<]
[..Test_Until_Zero | test #1 #1 | jne K2<<] ; same as Loop_Until ecx = 0, but faster
[..Test_Until_Not_Zero | test #1 #1 | je K2<<] ; same as Loop_Until ecx = 0, but faster
[..Test_Until | test #1 #3 | jn#2 K2<<] ; same as Loop_Until ecx = 0, but faster
[..Repeat_Until_Zero | jne K2<<]


[...Do | K3:]
[...Loop_Until | #=3 | cmp #1 #3 | jn#2 K3<<]
[...Loop_Until_Zero | dec #1 | jne K3<<]
[...Test_Until_Zero | test #1 #1 | jne K3<<] ; same as Loop_Until ecx = 0, but faster
[...Test_Until_Not_Zero | test #1 #1 | je K3<<] ; same as Loop_Until ecx = 0, but faster
[...Test_Until | test #1 #3 | jn#2 K3<<] ; same as Loop_Until ecx = 0, but faster
[...Repeat_Until_Zero | jne K3<<]

[....Do | K4:]
[....Loop_Until | #=3 | cmp #1 #3 | jn#2 K4<<]
[....Loop_Until_Zero | dec #1 | jne K4<<]
[....Test_Until_Zero | test #1 #1 | jne K4<<] ; same as Loop_Until ecx = 0, but faster
[....Test_Until_Not_Zero | test #1 #1 | je K4<<] ; same as Loop_Until ecx = 0, but faster
[....Test_Until | test #1 #3 | jn#2 K4<<] ; same as Loop_Until ecx = 0, but faster
[....Repeat_Until_Zero | jne K4<<]


_________________________________________________________________________________________

ObjectTypeCall_Macros:

[C_call | &9=0 | C_Call2 #1 #L>2]
[C_Call2 | &9=&9+4 | push #2 | #+1 | call #F | add esp &9]

;;
 For calling the Api that do not clear the Stack. Example:

 > C_call 'USER32.wsprintfA' Buffer ExitProc DÂ§Total

 Note that i am not sure it is worthy spoiling one of the
 precious '&x' Storages for calling C Routines from Asm 
 Code. If you do so reserve &9 for all such temporary tricks.

;;

;;
    icall macros example:

[iCall_Martin ; dxCall lpdd,CreateSurface ddsd, lpdds, &NULL
    mov eax D$#1
    mov eax D$eax
    push #L>3
    call D$eax+#2 D$#1]

; Guga

[iCall
    push #L>4
    mov eax #3
    push eax
    mov eax D$eax
    call D$eax+#2]

; Eric´s icall
[iCall | mov eax #2 | mov eax D$eax | push #L>3 | push #2 | call D$eax+#1]

;;

; for direct draw or other com objects
[iCall | mov eax #2 | mov eax D$eax | call D$eax+#1 #2 #3>L]

[GetVTableStart | mov eax D$#1 | mov eax D$eax]
[ComCall | GetVTableStart #1 | push #L>3 | push D$#1 | call D$eax+#2]

; same as above
[coinvoke | GetVTableStart #1 | push #L>3 | push D$#1 | call D$eax+#2]


_________________________________________________________________________________________

Alignment_Macros:

[Align_on | add #2 #1-1 | and #2 0-#1]

; Same for Aligning on a Variable-defined-Alignment (eax broken):
[Align_on_Variable | push eax
                         mov eax #1 | dec eax | add #2 eax | xor eax 0-1 | and #2 eax
                     pop eax]

_________________________________________________________________________________________

Procedure_Macros:

;;
____________________________________________________________________________________________

    Proc Macros and Equates. Labels used: P9

    Internal storages are:

 &1 <<< Size of Argument(s) (for ending Ret n, in EndP). Set by Argument(s)
 &2 <<< Size of Local (for Stack Management). Set by Local
 &3 <<< What to pop before ret. Set by Uses.
____________________________________________________________________________________________
  &1 = Size of arguments 
  &2 = Size of local data (local+structures) 
  &3 = preserved regs 
____________________________________________________________________________________________

 Proc Macros and Equates. Internal storages are:

 &1 <<< Size of Argument(s) (for ending Ret n, in EndP). Set by Argument(s)
 &2 <<< Size of Local (for Stack Management). Set by Local
 &3 <<< What to pop before ret. Set by Uses.
____________________________________________________________________________________________

;;

[Proc | Align 16 | &1=0 | &2=0 | &3= | #1 | push ebp | mov ebp esp]

[ExitP | jmp P9>>]
[return | mov eax #1 | ExitP]

[Arguments | {#1 Arg#x} | #+1 | &1=SizeOf#x]
[Argument  | {#1 Arg#x} | #+1 | &1=SizeOf#x]

[Local | {#1 Local#x} | #+1 | sub esp SizeOf#x | &2=SizeOf#x]

[StrucPtrs | {#3 ebp+#2+#F} | #+2]

; The structure macro should always be placed after the local macro
[Structure | {#1 ebp-&2-4} | sub esp #2+4 | mov D$#1 esp | StrucPtrs 0-&2-#2-4 #L>3]

[Uses | push #1>L | &3=pop #L>1]
[Uses_All | push ebx,ecx,edx,esi,edi | &3=pop edi,esi,edx,ecx,ebx]

[EndP | P9: | &3 | mov esp ebp | pop ebp | ret &1 | Align 16]
[EndSTD | P9: | &3 | mov esp ebp | pop ebp | ret | Align 16]

; For pointing to transmitted parameters (upper "Arg#x" fall here):

[Arg1 ebp+8    Arg2 ebp+12    Arg3 ebp+16    Arg4 ebp+20   Arg5 ebp+24
 Arg6 ebp+28   Arg7 ebp+32    Arg8 ebp+36    Arg9 ebp+40   Arg10 ebp+44
 Arg11 ebp+48  Arg12 ebp+52   Arg13 ebp+56   Arg14 ebp+60  Arg15 ebp+64
 Arg16 ebp+68  Arg17 ebp+72   Arg18 ebp+76   Arg19 ebp+80  Arg20 ebp+84
 Arg21 ebp+88]

; For pointing Local Stack declared data (upper "Local#x" fall here):

[Local1 ebp-4     Local2 ebp-8     Local3 ebp-12    Local4 ebp-16    Local5 ebp-20
 Local6 ebp-24    Local7 ebp-28    Local8 ebp-32    Local9 ebp-36    Local10 ebp-40
 Local11 ebp-44   Local12 ebp-48   Local13 ebp-52   Local14 ebp-56   Local15 ebp-60
 Local16 ebp-64   Local17 ebp-68   Local18 ebp-72   Local19 ebp-76   Local20 ebp-80
 Local21 ebp-84   Local22 ebp-88   Local23 ebp-92   Local24 ebp-96   Local25 ebp-100]

; To help preventing from stack sizes' mistakes (upper "SizeOf#x" fall here):

[SizeOf1 4     SizeOf2 8     SizeOf3 12    SizeOf4 16    SizeOf5 20
 SizeOf6 24    SizeOf7 28    SizeOf8 32    SizeOf9 36    SizeOf10 40
 SizeOf11 44   SizeOf12 48   SizeOf13 52   SizeOf14 56   SizeOf15 60
 SizeOf16 64   SizeOf17 68   SizeOf18 72   SizeOf19 76   SizeOf20 80
 SizeOf21 84   SizeOf22 88   SizeOf23 92   SizeOf24 96   SizeOf25 100]


____________________________________________________________________________________________

SSE_Shuffle_Macros:

_________________________________________________________________________________________

;;

    ______________________________________________________________________________________________

    pshufd works shuffling the order of dwords inside a xmm register. So, it computes all 128 bits and rearrange
    the order of dwords of it.
    
    A 128bit xmm have the follwoing structure
    
    [DataOutput:
        DataOutput.Data4: D$ 0 ; bit 96 to 127
        DataOutput.Data3: D$ 0 ; bit 64 to 95
        DataOutput.Data2: D$ 0 ; bit 31 to 63
        DataOutput.Data1: D$ 0 ; bit 0 to 31
    ]

    Represented as the following displacements
    
    [DataOutput.Data4Dis 0
     DataOutput.Data3Dis 4
     DataOutput.Data2Dis 8
     DataOutput.Data1Dis 12]

    [Size_Of_DataOutput 16]

    From the debugger we see that the order (in binary is biased in word pos (in bits)):
      F-E    |    D-C    |   B-A |    9-8    |  7-6 |   5-4 |   3-2 |   1-0  | => 31...0..|.63...32..|..95...64..|.127..96
    15...01     31...16
    
    In Dwords the order is expressed as:
    
    D1 D2 D3 D4 = 1 2 3 4 (Pos) --> HiQWord to Low Qword
        18 11 -16 -17
        DataOutput.Data4: D$ -17 ; bit 96 to 127 Least significand doubleword for SSE operand 
        DataOutput.Data3: D$ -16 ; bit 64 to 95 doubledword 1 of SSE operand
        DataOutput.Data2: D$ 11 ; bit 31 to 63  doubledword 2 of SSE operand
        DataOutput.Data1: D$ 18 ; bit 0 to 31   Most significand doubleword for SSE operand 

    D4 and D3 = Low Quadword of SSE operand
    D1 and D2 = High Quadword of SSE operand


    The pshufd rearranges (shuffle) the order of te Dwords, floats, ints etc as from D1|D2|D3|D4 to another one you wish. Ex:
    
    pshufd XMM0 XMM0 {SHUFFLE 3,3,3,2} ; will put the values in D3 to D1, D3 to D2, D3 to D4 and D4 to D2

    The limit of the values used on the macro must be between 1 and 4.
    
    [SHUFFLE | (((4-#1) shl 6) or ((4-#2) shl 4) or ((4-#3) shl 2) or (4-#4))]
    [pshufd | pshufd #1 #2 #3]


    Alternativelly you can also represent the order in termos of 0 to 3 rather then 1 to 4, similar we have in masm (but, in the reverted order of the position)
    The Masm version can be written as (Tks to Sikemanski):

    Shuffle MACRO V0,V1,V2,V3
        EXITM %((V0 shl 6) or (V1 shl 4) or (V2 shl 2) or (V3))
    ENDM

        pshufd  xmm0,xmm0,Shuffle(1,0,3,2)
            is equal to:
        pshufd  xmm0,xmm0,01001110b
        
        In RosAsm the order is inverted, like this: pshufd XMM0 XMM0 {SHUFFLE2 2,3,0,1}

    So, in RosAsm, the structure of XMM data can also be represented as:

    D0 D1 D2 D3 = 0  1  2  3 (Pos) --> HiQWord to Low Qword

        DataOutput.Data3: D$ -17 ; bit 96 to 127 Least significand doubleword for SSE operand 
        DataOutput.Data2: D$ -16 ; bit 64 to 95 doubledword 1 of SSE operand
        DataOutput.Data1: D$ 11 ; bit 31 to 63  doubledword 2 of SSE operand
        DataOutput.Data0: D$ 18 ; bit 0 to 31   Most significand doubleword for SSE operand 

    On this case ou can use the following macro:

    [SHUFFLE2 | (255 - ((#1 shl 6) or (#2 shl 4) or (#3 shl 2) or #4))]
    [pshufd | pshufd #1 #2 #3]
    
    Ex:

        pshufd XMM0 XMM0 {SHUFFLE2 2,3,0,1}
            which is the same as:
        pshufd XMM0 XMM0 {SHUFFLE 3,4,1,2}
        

    For standardization the best would be choose one of them to use always. So to make easier understand (and also port to masm, if needed)
    we choose the 2nd macro. So the limits of the values are from 0 to 3 and can be written simply as:
    
    ; Shuffle Dword original order (Pos) = 0 1 2 3 (Most significand dword to least sigfnificand dword of SSE data)
    [SHUFFLE | (255 - ((#1 shl 6) or (#2 shl 4) or (#3 shl 2) or #4))]
    [pshufd | pshufd #1 #2 #3]
    
    Ex: pshufd XMM0 XMM0 {SHUFFLE 2,3,0,1}

______________________________________________________________________________________________


    A few Full Name talking equates to make easier to follow. Below i included a set of some equates to be used with pshufd mnemonic to make easier
    to perform the Dword operations rather then using the SHUFFLE paramacro form.


;[SSE_SWAP_QWORDS 78] SSE_COPY_1234_3412 SSE_ROTATE_LEFT_64BITS SSE_ROTATE_RIGHT_64BITS

[SSE_ROTATE_RIGHT_96BITS   147] ; Rotate Right 96 bits the data in a xmm register. Dwords in xmm are copied from 0123 to 1230 ordering. Therefore, it is rotating right 96 bits. (Which is the same as rotating left 32 bits).
                                ; The same as: pshufd XMM0 XMM0 {SHUFFLE 1,2,3,0}
[SSE_ROTATE_LEFT_32BITS 147]    ; the same things and result as SSE_ROTATE_RIGHT_96BITS

[SSE_ROTATE_LEFT_96BITS     57] ; Rotate Left 96 bits the data in a xmm register. Dwords in xmm are copied from 0123 to 3012 ordering. Therefore, it is rotating left 96 bits. (Which is the same as rotating right 32 bits)
                                ; The same as: pshufd XMM0 XMM0 {SHUFFLE 3,0,1,2}
[SSE_ROTATE_RIGHT_32BITS  57]   ; the same things and result as SSE_ROTATE_LEFT_96BITS


    for 64 bits (The 2 qwords of a xmm), we have a simple Swaping of both Qwords inside xmm, therefore we are rotating (left and right) 64 bits. Rotating left and right 64 bits are the same thing

[SSE_SWAP_QWORDS 78]            ; Dwords in xmm are copied from 0123 to 2301 ordering. Therefore, it is rotating right and left left 64 bits. The same as: pshufd XMM0 XMM0 {SHUFFLE 2,3,0,1}
[SSE_ROTATE_LEFT_64BITS 78]     ; the same things and result as SSE_SWAP_QWORDS, SSE_ROTATE_RIGHT_64BITS, SSE_ROTATE_64BITS
[SSE_ROTATE_RIGHT_64BITS 78]    ; same as above
[SSE_ROTATE_64BITS 78]          ; same as above


    We can also use pshufd to invert the order of dwords simple as:
[SSE_INVERT_DWORDS 27]      ; Dwords in xmm are copied from 0123 to 3210 ordering. The same as: pshufd XMM0 XMM0 {SHUFFLE 3,2,1,0}

[SSE_SWAP_DWORDS 78]        ; Dwords in xmm are copied from 0123 to 1032 ordering. The same as: pshufd XMM0 XMM0 {SHUFFLE 1,0,3,2}

[SSE_SWAP_LOQWORD 225]      ; Only the 2 dwords in the LowQword are swaped. Dwords in xmm are copied from 0123 to 0132 ordering. The same as: pshufd XMM0 XMM0 {SHUFFLE 0,1,3,2}
[SSE_SWAP_HIQWORD 180]      ; Only the 2 dwords in the HighQword are swaped. Dwords in xmm are copied from 0123 to 1023 ordering. The same as: pshufd XMM0 XMM0 {SHUFFLE 1,0,2,3}

Example of usage:

pshufd xmm1 xmm0 SSE_INVERT_DWORDS ; xmm1 will contains the inverted order of dwords in xmm0
pshufd xmm0 xmm0 SSE_INVERT_DWORDS ; inverted the order of dwords in xmm0

pshufd xmm1 xmm0 SSE_SWAP_QWORDS ; swap qwords and copy them from xmm0 to xmm1
pshufd xmm0 xmm0 SSE_SWAP_QWORDS ; swap qwords in xmm0

pshufd xmm1 xmm0 SSE_ROTATE_RIGHT_96BITS ; rotate 96 bits left in xmm0 and copy them onto xmm1

etc etc

;;

[SSE_ROTATE_RIGHT_96BITS    147]
[SSE_ROTATE_LEFT_32BITS     147]

[SSE_ROTATE_LEFT_96BITS     57]
[SSE_ROTATE_RIGHT_32BITS    57]

[SSE_SWAP_QWORDS 78]         ; the same things and result as SSE_SWAP_QWORDS, SSE_ROTATE_RIGHT_64BITS, SSE_ROTATE_LEFT_64BITS, SSE_ROTATE_64BITS
[SSE_ROTATE_LEFT_64BITS 78]  ; the same things and result as SSE_SWAP_QWORDS, SSE_ROTATE_RIGHT_64BITS, SSE_ROTATE_LEFT_64BITS, SSE_ROTATE_64BITS
[SSE_ROTATE_RIGHT_64BITS 78] ; the same things and result as SSE_SWAP_QWORDS, SSE_ROTATE_RIGHT_64BITS, SSE_ROTATE_LEFT_64BITS, SSE_ROTATE_64BITS
[SSE_ROTATE_64BITS 78]       ; the same things and result as SSE_SWAP_QWORDS, SSE_ROTATE_RIGHT_64BITS, SSE_ROTATE_LEFT_64BITS, SSE_ROTATE_64BITS

[SSE_INVERT_DWORDS 27]      ; invert the order of dwords
[SSE_SWAP_DWORDS 177]       ; Dwords in xmm are copied from 0123 to 1032 ordering. The same as: pshufd XMM0 XMM0 {SHUFFLE 1,0,3,2}
[SSE_SWAP_LOQWORD 225]      ; Only the 2 dwords in the LowQword are swaped. Dwords in xmm are copied from 0123 to 0132 ordering. The same as: pshufd XMM0 XMM0 {SHUFFLE 0,1,3,2}
[SSE_SWAP_HIQWORD 180]      ; Only the 2 dwords in the HighQword are swaped. Dwords in xmm are copied from 0123 to 1023 ordering. The same as: pshufd XMM0 XMM0 {SHUFFLE 1,0,2,3}

[SSE_FILL_DWORDS 0]         ; Fill all 4 Dwords in a xmm register with the value of the 1st Dword. So, we are copying the 1st Dword to all others 3
                            ; Ex: mov al 053 | imul eax eax 01010101 | movd xmm1 ax | pshufd xmm1 xmm1 SSE_FILL_DWORDS ; the contents of each one of all 8 words in xmm1 will be 053


; using values from 0 to 3
[SHUFFLE | (255 - ((#1 shl 6) or (#2 shl 4) or (#3 shl 2) or #4))]

[pshufd | pshufd #1 #2 #3]
[shufps | shufps #1 #2 #3]
[shufpd | shufpd #1 #2 #3]
[pshuflw | pshuflw #1 #2 #3]
[pshufhw | pshufhw #1 #2 #3]






____________________________________________________________________________________________
____________________________________________________________________________________________




;;







; General purpose macros:

[push | push #1 | #+1]  [pop | pop #1 | #+1]

[mov | mov #1 #2 | #+2]

[inc | inc #1 | #+1]    [dec | dec #1 | #+1]

[On | cmp #1 #3 | jn#2 M1> | #4>L | M1:]

[call | push #L>2 | call #1]

[move | push #2 | pop #1 | #+2]      ; (for mem to mem moves, for exemple)

[If | #=3 | cmp #1 #3 | jn#2 I1>]
[Else_if | #=3 | jmp I9> | I1: | cmp #1 #3 | jn#2 I1>]
[Else | Jmp I9> | I1:]
[End_if | I1: | I9:]

[.If | #=3 | cmp #1 #3 | jn#2 J1>>]
[.Else_if | #=3 | jmp J9>> | J1: | cmp #1 #3 | jn#2 j1>>]
[.Else | Jmp j9>> | j1:]
[.End_if | j1: | j9:]

[..If | #=3 | cmp #1 #3 | jn#2 K1>>]
[..Else_if | #=3 | jmp K9>> | K1: | cmp #1 #3 | jn#2 K1>>]
[..Else | Jmp K9>> | K1:]
[..End_if | K1: | K9:]

[...If | #=3 | cmp #1 #3 | jn#2 Z1>>]
[...Else_if | #=3 | jmp Z9>> | Z1: | cmp #1 #3 | jn#2 Z1>>]
[...Else | Jmp Z9>> | Z1:]
[...End_if | Z1: | Z9:]


[....If | #=3 | cmp #1 #3 | jn#2 N7>>]
[....Else_if | #=3 | jmp N8>> | N7: | cmp #1 #3 | jn#2 N7>>]
[....If_And    | ....If #1 #2 #3    | #+3]
[....Else_If_And    | ....Else    | ....If_And    #F>L]
[....Else | Jmp N8>> | N7:]
[....End_if | N7: | N8:]


[While | #=3 | W0: | cmp #1 #3 | jn#2 W9>]
[End_While | jmp W0< | W9:]

[.While | #=3 | X0: | cmp #1 #3 | jn#2 X9>>]
[.End_While | jmp X0<< | X9:]

[..While | #=3 | Y0: | cmp #1 #3 | jn#2 Y9>>]
[..End_While | jmp Y0<< | Y9:]


[Do | K0:]
[Loop_Until | #=3 | cmp #1 #3 | jn#2 K0<]
[Loop_Until_Zero | dec #1 | jne K0<]
[Do_Loop | jmp K0<]
[Test_Until_Zero | test #1 #1 | jne K0<] ; same as Loop_Until ecx = 0, but faster
[Test_Until_Not_Zero | test #1 #1 | je K0<] ; same as Loop_Until ecx = 0, but faster
[Test_Until | test #1 #3 | jn#2 K0<] ; same as Loop_Until ecx = 0, but faster
[Repeat_Until_Zero | jne K0<]

[.Do | E0:]
[.Loop_Until | #=3 | cmp #1 #3 | jn#2 E0<<]
[.Loop_Until_Zero | dec #1 | jne E0<<]

[..Do | F0:]
[..Loop_Until | #=3 | cmp #1 #3 | jn#2 F0<<]

[...Do | G0:]
[...Loop_Until | #=3 | cmp #1 #3 | jn#2 G0<<]

[Exchange | push #1 | push #2 | pop #1 | pop #2 | #+2]


[Agree | cmp #1 #3 | j#2 A9> | #+3]
[Reject | cmp #1 #3 | j#2 A8> | #+3 | jmp A9> | A8: | ret | A9:]

_________________________________________________________________________________________
_________________________________________________________________________________________
; Proc Macros and Equates. Internal storages are:
;
; &1 <<< Size of Argument(s) (for ending Ret n, in EndP). Set by Argument(s)
; &2 <<< Size of Local (for Stack Management). Set by Local
; &3 <<< What to pop before ret. Set by Uses.

;[Proc | &1=0 | &2=0 | &3= | #1 | push ebp | mov ebp esp]
[Proc | Align 16 | &1=0 | &2=0 | &3= | #1 | push ebp | mov ebp esp]

[ExitP | jmp P9>>]

[Arguments | {#1 Arg#x} | #+1 | &1=SizeOf#x]
[Argument  | {#1 Arg#x} | #+1 | &1=SizeOf#x]

[Local | {#1 Local#x} | #+1 | sub esp SizeOf#x | &2=SizeOf#x]

[StrucPtrs | {#3 ebp+#2+#F} | #+2]

; The structure macro comes always after the local macro
[Structure | {#1 ebp-&2-4} | sub esp #2+4 | mov D$#1 esp | StrucPtrs 0-&2-#2-4 #L>3]

[Uses | push #1>L | &3=pop #L>1]

;[EndP | P9: | &3 | mov esp ebp | pop ebp | ret &1]
;[EndSTD | P9: | &3 | mov esp ebp | pop ebp | ret]

[EndP | P9: | &3 | mov esp ebp | pop ebp | ret &1 | Align 16]
[EndSTD | P9: | &3 | mov esp ebp | pop ebp | ret | Align 16]

; For pointing to transmitted parameters (upper "Arg#x" fall here):

;[Arg1 ebp+8    Arg2 ebp+12    Arg3 ebp+16    Arg4 ebp+20   Arg5 ebp+24
; Arg6 ebp+28   Arg7 ebp+32    Arg8 ebp+36    Arg9 ebp+40   Arg10 ebp+44]

[Arg1 ebp+8    Arg2 ebp+12    Arg3 ebp+16    Arg4 ebp+20   Arg5 ebp+24
 Arg6 ebp+28   Arg7 ebp+32    Arg8 ebp+36    Arg9 ebp+40   Arg10 ebp+44
 Arg11 ebp+48  Arg12 ebp+52   Arg13 ebp+56   Arg14 ebp+60  Arg15 ebp+64
 Arg16 ebp+68  Arg17 ebp+72   Arg18 ebp+76   Arg19 ebp+80  Arg20 ebp+84]

; For pointing Local Stack declared data (upper "Local#x" fall here):

;[Local1 ebp-4     Local2 ebp-8     Local3 ebp-12    Local4 ebp-16    Local5 ebp-20
; Local6 ebp-24    Local7 ebp-28    Local8 ebp-32    Local9 ebp-36    Local10 ebp-40]

[Local1 ebp-4     Local2 ebp-8     Local3 ebp-12    Local4 ebp-16    Local5 ebp-20
 Local6 ebp-24    Local7 ebp-28    Local8 ebp-32    Local9 ebp-36    Local10 ebp-40
 Local11 ebp-44    Local12 ebp-48    Local13 ebp-52    Local14 ebp-56    Local15 ebp-60
 Local16 ebp-64    Local17 ebp-68    Local18 ebp-72    Local19 ebp-76    Local20 ebp-80
 Local21 ebp-84    Local22 ebp-88    Local23 ebp-92    Local24 ebp-96    Local25 ebp-100]

; To help preventing from stack sizes' mistakes (upper "SizeOf#x" fall here):

;[SizeOf1 4     SizeOf2 8     SizeOf3 12    SizeOf4 16    SizeOf5 20
 ;SizeOf6 24    SizeOf7 28    SizeOf8 32    SizeOf9 36    SizeOf10 40]

[SizeOf1 4     SizeOf2 8     SizeOf3 12    SizeOf4 16    SizeOf5 20
 SizeOf6 24    SizeOf7 28    SizeOf8 32    SizeOf9 36    SizeOf10 40
 SizeOf11 44    SizeOf12 48    SizeOf13 52    SizeOf14 56    SizeOf15 60
 SizeOf16 64    SizeOf17 68    SizeOf18 72    SizeOf19 76    SizeOf20 80
 SizeOf21 84    SizeOf22 88    SizeOf23 92    SizeOf24 96    SizeOf25 100]
____________________________________________________________________________________________
____________________________________________________________________________________________
; Equates for HLL comparisons (with 'If' and friends):

;[= e   < b    > a    <s l    >s g    =< be    <= be    => ae    >= ae    <> ne]
[= e   < b    > a    <s l    >s g    =< be    <= be    => ae    >= ae    <> ne]
[=<s le     <s= le      =>s ge      >s= ge]



; Eric´s icall
; be carefull with thie mcros. It uses eax. So we must preserve eax before using it, and not using eax as a parameter of the call whatsoever
[iCall | mov eax #2 | mov eax D$eax | push #L>3 | push #2 | call D$eax+#1]

; eax = HIWORD #1
; Use :
;        HIWORD 0_FF_1234
; Result:
;        eax = 0_FF
[HIWORD | mov eax #1 | shr eax 16]

; eax = LOWORD #1
; Use :
;        LOWORD 0_FF_1234
; Result:
;        eax = 0_1234
[LOWORD | mov eax #1 | and eax 0FFFF]







[Test_If    |#=2| test #1 #2 | jz B0>]
[Test_Else  | jmp B1>  | B0:]
[Test_Else_If | Test_Else | Test_If #1 #2]
[Test_If_And  | Test_If #1 #2 | #+2]
[Test_Else_If_And  | Test_Else | Test_If_And  #F>L]
[Test_If_Or  | test #1 #2 | jnz Y0> | #+2 | jmp B0> | Y0:]
[Test_Else_If_Or  | Test_Else | Test_If_Or  #F>L]
[Test_If_Not     |#=2| test #1 #2 | jnz B0> ]
[Test_Else_If_Not    | Test_Else    | Test_If_Not    #1 #2]
[Test_If_Not_And    | Test_If_Not    #1 #2 | #+2]
[Test_Else_If_Not_And    | Test_Else    | Test_If_Not_And    #F>L ]
[Test_If_Zero  |#=1| test #1 #1 | jnz B0>]
[Test_If_Not_Zero  |#=1| test #1 #1 | jz B0>]
[Test_End | B0: | B1:]


[.Test_If    |#=2| test #1 #2 | jz B2>>]
[.Test_Else  | jmp B3>>  | B2:]
[.Test_Else_If | .Test_Else | .Test_If #1 #2]
[.Test_If_And  | .Test_If #1 #2 | #+2]
[.Test_Else_If_And  | .Test_Else | .Test_If_And  #F>L]
[.Test_If_Or  | test #1 #2 | jnz Y1> | #+2 | jmp B2>> | Y1:]
[.Test_Else_If_Or  | .Test_Else | .Test_If_Or  #F>L]
[.Test_If_Not     |#=2| test #1 #2 | jnz B2>> ]
[.Test_Else_If_Not    | .Test_Else    | .Test_If_Not    #1 #2]
[.Test_If_Not_And    | .Test_If_Not    #1 #2 | #+2]
[.Test_Else_If_Not_And    | .Test_Else    | .Test_If_Not_And    #F>L ]
[.Test_If_Zero  |#=1| test #1 #1 | jnz B2>>]
[.Test_If_Not_Zero  |#=1| test #1 #1 | jz B2>>]
[.Test_End | B2: | B3:]

[..Test_If    |#=2| test #1 #2 | jz B4>>]
[..Test_Else  | jmp B5>>  | B4:]
[..Test_Else_If | ..Test_Else | ..Test_If #1 #2]
[..Test_If_And  | ..Test_If #1 #2 | #+2]
[..Test_Else_If_And  | ..Test_Else | ..Test_If_And  #F>L]
[..Test_If_Or  | test #1 #2 | jnz Y2> | #+2 | jmp B4>> | Y2:]
[..Test_Else_If_Or  | ..Test_Else | ..Test_If_Or  #F>L]
[..Test_If_Not     |#=2| test #1 #2 | jnz B4>> ]
[..Test_Else_If_Not    | ..Test_Else    | ..Test_If_Not    #1 #2]
[..Test_If_Not_And    | ..Test_If_Not    #1 #2 | #+2]
[..Test_Else_If_Not_And    | ..Test_Else    | ..Test_If_Not_And    #F>L ]
[..Test_If_Zero  |#=1| test #1 #1 | jnz B4>>]
[..Test_If_Not_Zero  |#=1| test #1 #1 | jz B4>>]
[..Test_End | B4: | B5:]

[...Test_If    |#=2| test #1 #2 | jz B6>>]
[...Test_Else  | jmp B7>>  | B6:]
[...Test_Else_If | ...Test_Else | ...Test_If #1 #2]
[...Test_If_And  | ...Test_If #1 #2 | #+2]
[...Test_Else_If_And  | ...Test_Else | ...Test_If_And  #F>L]
[...Test_If_Or  | test #1 #2 | jnz Y3> | #+2 | jmp B6>> | Y3:]
[...Test_Else_If_Or  | ...Test_Else | ...Test_If_Or  #F>L]
[...Test_If_Not     |#=2| test #1 #2 | jnz B6>> ]
[...Test_Else_If_Not    | ...Test_Else    | ...Test_If_Not    #1 #2]
[...Test_If_Not_And    | ...Test_If_Not    #1 #2 | #+2]
[...Test_Else_If_Not_And    | ...Test_Else    | ...Test_If_Not_And    #F>L ]
[...Test_If_Zero  |#=1| test #1 #1 | jnz B6>>]
[...Test_If_Not_Zero  |#=1| test #1 #1 | jz B6>>]
[...Test_End | B6: | B7:]

[....Test_If    |#=2| test #1 #2 | jz B8>>]
[....Test_Else  | jmp B9>>  | B8:]
[....Test_Else_If | ....Test_Else | ....Test_If #1 #2]
[....Test_If_And  | ....Test_If #1 #2 | #+2]
[....Test_Else_If_And  | ....Test_Else | ....Test_If_And  #F>L]
[....Test_If_Or  | test #1 #2 | jnz Y4> | #+2 | jmp B8>> | Y4:]
[....Test_Else_If_Or  | ....Test_Else | ....Test_If_Or  #F>L]
[....Test_If_Not     |#=2| test #1 #2 | jnz B8>> ]
[....Test_Else_If_Not    | ....Test_Else    | ....Test_If_Not    #1 #2]
[....Test_If_Not_And    | ....Test_If_Not    #1 #2 | #+2]
[....Test_Else_If_Not_And    | ....Test_Else    | ....Test_If_Not_And    #F>L ]
[....Test_If_Zero  |#=1| test #1 #1 | jnz B8>>]
[....Test_If_Not_Zero  |#=1| test #1 #1 | jz B8>>]
[....Test_End | B8: | B9:]



; same as Loop_Until ecx = 0, but faster
;[Test_Until_Zero | test #1 #1 | jne D0<]

[If_Or    | cmp #1 #3 | j#2 O0>  | #+3 | jmp I1>  | O0:]
[.If_Or   | cmp #1 #3 | j#2 O1>> | #+3 | jmp J1>> | O1:]
[..If_Or  | cmp #1 #3 | j#2 O2>> | #+3 | jmp K1>> | O2:]
[...If_Or | cmp #1 #3 | j#2 O3>> | #+3 | jmp Z1>> | O3:]

[Else_If_Or    | Else    | If_Or    #F>L]
[.Else_If_Or   | .Else   | .If_Or   #F>L]
[..Else_If_Or  | ..Else  | ..If_Or  #F>L]
[...Else_If_Or | ...Else | ...If_Or #F>L]


[If_And    | If #1 #2 #3    | #+3]
[.If_And   | .If #1 #2 #3   | #+3]
[..If_And  | ..If #1 #2 #3  | #+3]
[...If_And | ...If #1 #2 #3 | #+3]

[Else_If_And    | Else    | If_And    #F>L]
[.Else_If_And   | .Else   | .If_And   #F>L]
[..Else_If_And  | ..Else  | ..If_And  #F>L]
[...Else_If_And | ...Else | ...If_And #F>L]


;;













































