TITLE AssemblerNewFunctions


;;
    IsItaReg    SearchForEreg   IsItAnEreg
    IsitaReg2   Check2LetterReg     Check3LetterReg     Check4LetterReg
;;

;;

Key Improvements:
Lookup Table: The RegisterTable contains all register names, encodings, types, and sizes. This eliminates the need for repetitive checks.
Modular Functions: The LookupRegister function handles the lookup logic, making the code more modular and reusable.
Efficient String Handling: The Store8chars and Store4chars functions are used to load register names into op1-op8.
Elimination of Repetition: The repetitive checks for register names are replaced with a single lookup function.
Readability: The code is now easier to read and understand, with meaningful constants and structures.
________________________________________
How It Works:
Store8chars: Loads the first 8 characters of the register name into op1-op8.
LookupRegister: Searches the RegisterTable for a match. If found, it sets the encoding, type, and size.
IsitaReg: Calls Store8chars and LookupRegister. If the register is found, it updates esi and returns. Otherwise, it returns 0.
________________________________________
Example Usage:
If esi points to the string "EAX", the IsitaReg function will:
Load "EAX" into op1-op4.
Look up "EAX" in the RegisterTable.
Set al = 00_0000, ah = reg, and B$OneOperandwBit = doubleSize.
Return with esi pointing to the next character after "EAX".
________________________________________
This refactored version is cleaner, more efficient, and easier to maintain. Let me know if you need further assistance!


Explicação das Mudanças
Tabelas de Busca:
Reg2Letters: Mapeia registradores de 2 letras (AX, AH, ES, etc.) com código, tipo e tamanho.
Reg3Letters: Mapeia registradores de 3 letras (MM0, ST0, etc.) com prefixo, intervalo de dígitos, tipo e tamanho.
Reg4Letters: Mapeia registradores de 4 letras de 32 bits (EAX, EBX, etc.).
XMMReg: Mapeia registradores XMM (XMM0-XMM7).

Modularização:
IsitaRegRefactored: Procedure principal que verifica o comprimento e despacha para sub-rotinas.

Check2LetterReg, Check3LetterReg, Check4LetterReg: Verificam registradores por tamanho, usando tabelas.

UpdatePostMatch: Centraliza ajustes de ESI e OneOperandwBit.

Macros Usadas:
Proc, EndP, Arguments, Local: Para definir procedimentos e gerenciar stack.

If, Else_If, Else, End_If: Substituem IfNot e On antigos, com lógica mais clara.

mov, call: Macros básicas do novo conjunto.

Eficiência:
Comparações em cascata substituídas por busca em tabelas, reduzindo instruções.

Repetição de mov W$esi, 0, add esi, X, etc., eliminada com UpdatePostMatch.

Manutenibilidade:
Novo registrador? Basta adicionar uma entrada na tabela correspondente (ex.: db "NEW", regNEW, reg, WordSize).

Resultado
Legibilidade: Estrutura mais clara com tabelas e procedimentos nomeados.

Eficiência: Menos comparações e saltos, mais acesso direto via tabelas.

Manutenibilidade: Adicionar ou modificar registradores é só editar as tabelas.
;;


;;
; IsitaRegRefactored
; Identifies a register from a string at ESI and returns its code and type.
; Returns: AL = register code, AH = register type, ESI adjusted, OneOperandwBit set.
; If not a valid register, returns EAX = 0.
;
; Remarks:
;   Uses lookup tables for efficiency and readability. Modularized into sub-procedures
;   for checking register length, type, and size. Eliminates repetitive code by centralizing
;   ESI and OneOperandwBit updates. Supports 8-bit, 16-bit, 32-bit, segment, MMX, ST, DR, CR,
;   and XMM registers. Easily extensible by updating lookup tables.
;
; Example:
;   ESI = "EAX" -> AL = regEAX (00_0000), AH = reg (1), OneOperandwBit = DoubleSize
;   ESI = "XMM0" -> AL = 0, AH = XMMreg (10), OneOperandwBit = OctoSize
;   ESI = "ZZZ" -> EAX = 0
;;

_______________________________________________________________________________

;;
; Global Variables (assumindo que ainda existem)
[OneOperandwBit: B$ 0]

; Equates (mantidos do original)
[regEax 00_0000  regAx 00_0000  regAl 00_0000  regEcx 00_0001  regCx 00_0001
 regCl 00_0001  regEdx 00_0010  regDx 00_0010  regDl 00_0010  regEbx 00_0011
 regBx 00_0011  regBl 00_0011  regEsp 00_0100  regSp 00_0100  regAh 00_0100
 regEbp 00_0101  regBp 00_0101  regCh 00_0101  regEsi 00_0110  regSi 00_0110
 regDh 00_0110  regEdi 00_0111  regDi 00_0111  regBh 00_0111]

[regEs 0000_0000  regCs 0000_1000  regSs 0001_0000  regDs 0001_1000
 regFs 0010_0000  regGs 0010_1000]

[regCr0 00_0000  regCr2 00_0010  regCr3 00_0011  regCr4 00_0100
 regDr0 00_0000  regDr1 00_0001  regDr2 00_0010  regDr3 00_0011
 regDr6 00_0110  regDr7 00_0111]

[regST0 0  regST1 1  regST2 2  regST3 3  regST4 4  regST5 5  regST6 6  regST7 7]

[regMM0 0  regMM1 1  regMM2 2  regMM3 3  regMM4 4  regMM5 5  regMM6 6  regMM7 7]

[ByteSize 0000  WordSize 0011  DoubleSize 0001  QuadSize 000100
 TenSize 001000  OctoSize 0010000]

[reg 1  sReg 2  cReg 3  dReg 4  STreg 8  MMreg 9  XMMreg 10]

[Separators 4]
;;
;;
; Lookup Tables
Virtual_Data
    ; 2-letter registers: name (2 chars), code, type, size
    Reg2Letters:
        db "AX", regAx, reg, WordSize
        db "BX", regBx, reg, WordSize
        db "CX", regCx, reg, WordSize
        db "DX", regDx, reg, WordSize
        db "AH", regAh, reg, ByteSize
        db "BH", regBh, reg, ByteSize
        db "CH", regCh, reg, ByteSize
        db "DH", regDh, reg, ByteSize
        db "AL", regAl, reg, ByteSize
        db "BL", regBl, reg, ByteSize
        db "CL", regCl, reg, ByteSize
        db "DL", regDl, reg, ByteSize
        db "BP", regBp, reg, WordSize
        db "SP", regSp, reg, WordSize
        db "SI", regSi, reg, WordSize
        db "DI", regDi, reg, WordSize
        db "ES", regEs, sReg, WordSize
        db "CS", regCs, sReg, WordSize
        db "SS", regSs, sReg, WordSize
        db "DS", regDs, sReg, WordSize
        db "FS", regFs, sReg, WordSize
        db "GS", regGs, sReg, WordSize
        db 0, 0, 0, 0  ; Terminator

    ; 3-letter registers: prefix (2 chars), min digit, max digit, type, size
    Reg3Letters:
        db "MM", '0', '7', MMreg, DoubleSize  ; MM0-MM7
        db "ST", '0', '7', STreg, DoubleSize  ; ST0-ST7
        db "DR", '0', '7', dReg, DoubleSize   ; DR0-DR7
        db "CR", '0', '4', cReg, DoubleSize   ; CR0-CR4
        db 0, 0, 0, 0, 0, 0  ; Terminator

    ; 4-letter registers (32-bit): prefix (1 char), middle (2 chars), code, type, size
    Reg4Letters:
        db 'E', "AX", regEAX, reg, DoubleSize
        db 'E', "BX", regEBX, reg, DoubleSize
        db 'E', "CX", regECX, reg, DoubleSize
        db 'E', "DX", regEDX, reg, DoubleSize
        db 'E', "SP", regESP, reg, DoubleSize
        db 'E', "BP", regEBP, reg, DoubleSize
        db 'E', "SI", regESI, reg, DoubleSize
        db 'E', "DI", regEDI, reg, DoubleSize
        db 0, 0, 0, 0, 0, 0  ; Terminator

    ; 4-letter XMM registers: prefix (3 chars), min digit, max digit, type, size
    XMMReg:
        db "XMM", '0', '7', XMMreg, OctoSize
        db 0, 0, 0, 0, 0, 0  ; Terminator
End_Virtual_Data
;;

;;

Register information structure

[RegisterInfo:
 RegisterInfo.Name: D$ 0 ; Pointer to the name of the register. Ex: EAX, AX, AL< EBX, EBP etc
 RegisterInfo.NameLenght: D$ 0 ; The lenght of the name of the register
 RegisterInfo.NfoValue: D$ 0 ; An equate associated to the Register Name
 RegisterInfo.Encoding: D$ 0 ; Register Encoding Ex: 00_0000 for EAX
 RegisterInfo.Type: D$ 0 ; Register Type. Ex: reg, sReg
                            reg   1    ; for general registers
                            sReg  2    ; for segment register
                            cReg  3    ; for control registers
                            dReg  4    ; for debug registers
                            imm   5    ; immediate values
                            mem   6    ; for memory symbolic adresses (.$ Labels)
                            dis   7
                            STreg 8    ; for FPU regs
                            MMreg 9    ; for MMX regs
                            XMMreg 10 ; for XMM regs
 RegisterInfo.Size: Operand Size. Ex: ByteSize, WordSize
                            ByteSize    0000        ; true wBit, when encoding, can only be 0 (byte size) or
                            wordSize    0011        ; 1 (full size). Word / Double size discrimination
                            doubleSize  0001        ; will be done by Operand-size override (066 if bit 2 set)
                            QuadSize  000100        ; for FPU
                            TenSize   001000        ; for FPU
                            HalfSize  001111        ; for Packed BCD
                            FPUsize   001010        ; for 108 bytes of FPU image > now X$ !!!!!
                            OctoSize 0010000        ; for XMM memories
                            Xsize        0FF       ; for 'Fitting' with specific unregular size Opcodes
 ]

;;

; General Macros

; Clear Hi-Byte of a Dword. Ex: 05648_9654 will turn onto 048_9654
[CLEAR_HI_BYTE | and #1 00_00000000_11111111__11111111_11111111]
[CLEAR_HI_WORD | and #1 00_00000000_00000000__11111111_11111111]


[RegisterInfo.NameDis 0
 RegisterInfo.NameLenghtDis 4
 RegisterInfo.NfoValueDis 8
 RegisterInfo.EncodingDis 12
 RegisterInfo.TypeDis 16
 RegisterInfo.SizeDis 20]

[Size_Of_RegisterInfo 24]

[REGNFO_2_LETTERS_DATACNT 22] ; The total amount of RegisterInfo structures 2 Letters Registers ad displayed in the RegNfo_Data array of structures
[REGNFO_3_LETTERS_DATACNT 24] ; The total amount of RegisterInfo structures 3 Letters Registers ad displayed in the RegNfo_Data array of structures
[REGNFO_4_LETTERS_DATACNT 8]  ; The total amount of RegisterInfo structures 4 Letters Registers ad displayed in the RegNfo_Data array of structures

[RegNfo_Data:
 Reg2Letters:
 RegNfo_AH:     D$ Sz_RegName_AH, 2, X86_REG_NFO_AH, regAh, reg, byteSize
 RegNfo_AL:     D$ Sz_RegName_AL, 2, X86_REG_NFO_AL, regAl, reg, byteSize
 RegNfo_AX:     D$ Sz_RegName_AX, 2, X86_REG_NFO_AX, regAx, reg, wordSize
 RegNfo_BH:     D$ Sz_RegName_BH, 2, X86_REG_NFO_BH, regBh, reg, byteSize
 RegNfo_BL:     D$ Sz_RegName_BL, 2, X86_REG_NFO_BL, regBl, reg, byteSize
 RegNfo_BP:     D$ Sz_RegName_BP, 2, X86_REG_NFO_BP, regBp, reg, wordSize
 RegNfo_BX:     D$ Sz_RegName_BX, 2, X86_REG_NFO_BX, regBx, reg, wordSize
 RegNfo_CH:     D$ Sz_RegName_CH, 2, X86_REG_NFO_CH, regCh, reg, byteSize
 RegNfo_CL:     D$ Sz_RegName_CL, 2, X86_REG_NFO_CL, regCl, reg, byteSize
 RegNfo_CX:     D$ Sz_RegName_CX, 2, X86_REG_NFO_CX, regCx, reg, wordSize
 RegNfo_DH:     D$ Sz_RegName_DH, 2, X86_REG_NFO_DH, regDh, reg, byteSize
 RegNfo_DI:     D$ Sz_RegName_DI, 2, X86_REG_NFO_DI, regDi, reg, wordSize
 RegNfo_DL:     D$ Sz_RegName_DL, 2, X86_REG_NFO_DL, regDl, reg, byteSize
 RegNfo_DX:     D$ Sz_RegName_DX, 2, X86_REG_NFO_DX, regDx, reg, wordSize
 RegNfo_SI:     D$ Sz_RegName_SI, 2, X86_REG_NFO_SI, regSi, reg, wordSize
 RegNfo_SP:     D$ Sz_RegName_SP, 2, X86_REG_NFO_SP, regSp, reg, wordSize
 RegNfo_CS:     D$ Sz_RegName_CS, 2, X86_REG_NFO_CS, regCs, sReg, wordSize
 RegNfo_DS:     D$ Sz_RegName_DS, 2, X86_REG_NFO_DS, regDs, sReg, wordSize
 RegNfo_ES:     D$ Sz_RegName_ES, 2, X86_REG_NFO_ES, regEs, sReg, wordSize
 RegNfo_FS:     D$ Sz_RegName_FS, 2, X86_REG_NFO_FS, regFs, sReg, wordSize
 RegNfo_GS:     D$ Sz_RegName_GS, 2, X86_REG_NFO_GS, regGs, sReg, wordSize
 RegNfo_SS:     D$ Sz_RegName_SS, 2, X86_REG_NFO_SS, regSs, sReg, wordSize
 Reg3Letters:
 RegNfo_MM0:    D$ Sz_RegName_MM0, 3, X86_REG_NFO_MM0, 0, MMreg, doubleSize
 RegNfo_MM1:    D$ Sz_RegName_MM1, 3, X86_REG_NFO_MM1, 1, MMreg, doubleSize
 RegNfo_MM2:    D$ Sz_RegName_MM2, 3, X86_REG_NFO_MM2, 2, MMreg, doubleSize
 RegNfo_MM3:    D$ Sz_RegName_MM3, 3, X86_REG_NFO_MM3, 3, MMreg, doubleSize
 RegNfo_MM4:    D$ Sz_RegName_MM4, 3, X86_REG_NFO_MM4, 4, MMreg, doubleSize
 RegNfo_MM5:    D$ Sz_RegName_MM5, 3, X86_REG_NFO_MM5, 5, MMreg, doubleSize
 RegNfo_MM6:    D$ Sz_RegName_MM6, 3, X86_REG_NFO_MM6, 6, MMreg, doubleSize
 RegNfo_MM7:    D$ Sz_RegName_MM7, 3, X86_REG_NFO_MM7, 7, MMreg, doubleSize
 RegNfo_EAX:    D$ Sz_RegName_EAX, 3, X86_REG_NFO_EAX, regEax, reg, doubleSize
 RegNfo_EBP:    D$ Sz_RegName_EBP, 3, X86_REG_NFO_EBP, regEbp, reg, doubleSize
 RegNfo_EBX:    D$ Sz_RegName_EBX, 3, X86_REG_NFO_EBX, regEbx, reg, doubleSize
 RegNfo_ECX:    D$ Sz_RegName_ECX, 3, X86_REG_NFO_ECX, regEcx, reg, doubleSize
 RegNfo_EDI:    D$ Sz_RegName_EDI, 3, X86_REG_NFO_EDI, regEdi, reg, doubleSize
 RegNfo_EDX:    D$ Sz_RegName_EDX, 3, X86_REG_NFO_EDX, regEdx, reg, doubleSize
 RegNfo_ESI:    D$ Sz_RegName_ESI, 3, X86_REG_NFO_ESI, regEsi, reg, doubleSize
 RegNfo_ESP:    D$ Sz_RegName_ESP, 3, X86_REG_NFO_ESP, regEsp, reg, doubleSize
 RegNfo_ST0:    D$ Sz_RegName_ST0, 3, X86_REG_NFO_ST0, 0, STreg, doubleSize
 RegNfo_ST1:    D$ Sz_RegName_ST1, 3, X86_REG_NFO_ST1, 1, STreg, doubleSize
 RegNfo_ST2:    D$ Sz_RegName_ST2, 3, X86_REG_NFO_ST2, 2, STreg, doubleSize
 RegNfo_ST3:    D$ Sz_RegName_ST3, 3, X86_REG_NFO_ST3, 3, STreg, doubleSize
 RegNfo_ST4:    D$ Sz_RegName_ST4, 3, X86_REG_NFO_ST4, 4, STreg, doubleSize
 RegNfo_ST5:    D$ Sz_RegName_ST5, 3, X86_REG_NFO_ST5, 5, STreg, doubleSize
 RegNfo_ST6:    D$ Sz_RegName_ST6, 3, X86_REG_NFO_ST6, 6, STreg, doubleSize
 RegNfo_ST7:    D$ Sz_RegName_ST7, 3, X86_REG_NFO_ST7, 7, STreg, doubleSize
 Reg4Letters:
 RegNfo_XMM0:   D$ Sz_RegName_XMM0, 4, X86_REG_NFO_XMM0, 0, XMMreg, OctoSize
 RegNfo_XMM1:   D$ Sz_RegName_XMM1, 4, X86_REG_NFO_XMM1, 1, XMMreg, OctoSize
 RegNfo_XMM2:   D$ Sz_RegName_XMM2, 4, X86_REG_NFO_XMM2, 2, XMMreg, OctoSize
 RegNfo_XMM3:   D$ Sz_RegName_XMM3, 4, X86_REG_NFO_XMM3, 3, XMMreg, OctoSize
 RegNfo_XMM4:   D$ Sz_RegName_XMM4, 4, X86_REG_NFO_XMM4, 4, XMMreg, OctoSize
 RegNfo_XMM5:   D$ Sz_RegName_XMM5, 4, X86_REG_NFO_XMM5, 5, XMMreg, OctoSize
 RegNfo_XMM6:   D$ Sz_RegName_XMM6, 4, X86_REG_NFO_XMM6, 6, XMMreg, OctoSize
 RegNfo_XMM7:   D$ Sz_RegName_XMM7, 4, X86_REG_NFO_XMM7, 7, XMMreg, OctoSize]

[Sz_RegName_EAX: B$ "EAX", 0]
[Sz_RegName_AX: B$ "AX", 0]
[Sz_RegName_AL: B$ "AL", 0]
[Sz_RegName_ECX: B$ "ECX", 0]
[Sz_RegName_CX: B$ "CX", 0]
[Sz_RegName_CL: B$ "CL", 0]
[Sz_RegName_EDX: B$ "EDX", 0]
[Sz_RegName_DX: B$ "DX", 0]
[Sz_RegName_DL: B$ "DL", 0]
[Sz_RegName_EBX: B$ "EBX", 0]
[Sz_RegName_BX: B$ "BX", 0]
[Sz_RegName_BL: B$ "BL", 0]
[Sz_RegName_ESP: B$ "ESP", 0]
[Sz_RegName_SP: B$ "SP", 0]
[Sz_RegName_AH: B$ "AH", 0]
[Sz_RegName_EBP: B$ "EBP", 0]
[Sz_RegName_BP: B$ "BP", 0]
[Sz_RegName_CH: B$ "CH", 0]
[Sz_RegName_ESI: B$ "ESI", 0]
[Sz_RegName_SI: B$ "SI", 0]
[Sz_RegName_DH: B$ "DH", 0]
[Sz_RegName_EDI: B$ "EDI", 0]
[Sz_RegName_DI: B$ "DI", 0]
[Sz_RegName_BH: B$ "BH", 0]
[Sz_RegName_ES: B$ "ES", 0]
[Sz_RegName_CS: B$ "CS", 0]
[Sz_RegName_SS: B$ "SS", 0]
[Sz_RegName_DS: B$ "DS", 0]
[Sz_RegName_FS: B$ "FS", 0]
[Sz_RegName_GS: B$ "GS", 0]
[Sz_RegName_MM0: B$ "MM0", 0]
[Sz_RegName_MM1: B$ "MM1", 0]
[Sz_RegName_MM2: B$ "MM2", 0]
[Sz_RegName_MM3: B$ "MM3", 0]
[Sz_RegName_MM4: B$ "MM4", 0]
[Sz_RegName_MM5: B$ "MM5", 0]
[Sz_RegName_MM6: B$ "MM6", 0]
[Sz_RegName_MM7: B$ "MM7", 0]
[Sz_RegName_ST0: B$ "ST0", 0]
[Sz_RegName_ST1: B$ "ST1", 0]
[Sz_RegName_ST2: B$ "ST2", 0]
[Sz_RegName_ST3: B$ "ST3", 0]
[Sz_RegName_ST4: B$ "ST4", 0]
[Sz_RegName_ST5: B$ "ST5", 0]
[Sz_RegName_ST6: B$ "ST6", 0]
[Sz_RegName_ST7: B$ "ST7", 0]
[Sz_RegName_XMM0: B$ "XMM0", 0]
[Sz_RegName_XMM1: B$ "XMM1", 0]
[Sz_RegName_XMM2: B$ "XMM2", 0]
[Sz_RegName_XMM3: B$ "XMM3", 0]
[Sz_RegName_XMM4: B$ "XMM4", 0]
[Sz_RegName_XMM5: B$ "XMM5", 0]
[Sz_RegName_XMM6: B$ "XMM6", 0]
[Sz_RegName_XMM7: B$ "XMM7", 0]

[X86_REG_NFO_AH 1]
[X86_REG_NFO_AL 2]
[X86_REG_NFO_AX 3]
[X86_REG_NFO_BH 4]
[X86_REG_NFO_BL 5]
[X86_REG_NFO_BP 6]
[X86_REG_NFO_BX 7]
[X86_REG_NFO_CH 8]
[X86_REG_NFO_CL 9]
[X86_REG_NFO_CX 10]
[X86_REG_NFO_DH 11]
[X86_REG_NFO_DI 12]
[X86_REG_NFO_DL 13]
[X86_REG_NFO_DX 14]
[X86_REG_NFO_SI 15]
[X86_REG_NFO_SP 16]
[X86_REG_NFO_CS 17]
[X86_REG_NFO_DS 18]
[X86_REG_NFO_ES 19]
[X86_REG_NFO_FS 20]
[X86_REG_NFO_GS 21]
[X86_REG_NFO_SS 22]
[X86_REG_NFO_MM0 23]
[X86_REG_NFO_MM1 24]
[X86_REG_NFO_MM2 25]
[X86_REG_NFO_MM3 26]
[X86_REG_NFO_MM4 27]
[X86_REG_NFO_MM5 28]
[X86_REG_NFO_MM6 29]
[X86_REG_NFO_MM7 30]
[X86_REG_NFO_EAX 31]
[X86_REG_NFO_EBP 32]
[X86_REG_NFO_EBX 33]
[X86_REG_NFO_ECX 34]
[X86_REG_NFO_EDI 35]
[X86_REG_NFO_EDX 36]
[X86_REG_NFO_ESI 37]
[X86_REG_NFO_ESP 38]
[X86_REG_NFO_ST0 39]
[X86_REG_NFO_ST1 40]
[X86_REG_NFO_ST2 41]
[X86_REG_NFO_ST3 42]
[X86_REG_NFO_ST4 43]
[X86_REG_NFO_ST5 44]
[X86_REG_NFO_ST6 45]
[X86_REG_NFO_ST7 46]
[X86_REG_NFO_XMM0 47]
[X86_REG_NFO_XMM1 48]
[X86_REG_NFO_XMM2 49]
[X86_REG_NFO_XMM3 50]
[X86_REG_NFO_XMM4 51]
[X86_REG_NFO_XMM5 52]
[X86_REG_NFO_XMM6 53]
[X86_REG_NFO_XMM7 54]


; Main Procedure

Proc IsitaReg2:
    Arguments @pInputStr
    Uses esi

    xor eax eax
    mov esi D@pInputStr

    ; Check length and dispatch to appropriate handler
    .If_Or B$esi < Separators, B$esi+1 < Separators
    .Else_If B$esi+2 < Separators
        call Check2LetterReg esi, Reg2Letters
        If eax <> 0
            mov W$esi 0
            ;mov B$OneOperandwBit [ecx + RegisterInfo.size]
            mov esi D$eax+RegisterInfo.SizeDis | mov D$OneOperandwBit esi ; this can be removed later
        End_If
    .Else_If B$esi+3 < Separators
        call Check3LetterReg esi, Reg3Letters
        If eax <> 0
            and D$esi 0FF000000
            ;mov B$OneOperandwBit, [ecx + RegisterInfo.size]
            mov esi D$eax+RegisterInfo.SizeDis | mov D$OneOperandwBit esi ; this can be removed later
        End_If
    .Else_If B$esi+4 < Separators; esi, Reg4Letters
        call Check4LetterReg esi, Reg4Letters
        If eax <> 0
            mov D$esi 0
            ;mov B$OneOperandwBit, [ecx + RegisterInfo.size]
            mov esi D$eax+RegisterInfo.SizeDis | mov D$OneOperandwBit esi ; this can be removed later
        End_If
    .End_If

EndP


; Check 2-letter registers
Proc Check2LetterReg:
    Arguments @pInputStr, @pRegNfoStruct
    Local @iCounter
    Uses ecx, edi

    mov eax D@pInputStr | mov eax D$eax; | CLEAR_HI_WORD eax;movzx eax ax
    mov edi D@pRegNfoStruct
    mov D@iCounter REGNFO_2_LETTERS_DATACNT
    .Do
        mov ecx D$edi+RegisterInfo.NameDis | mov ecx D$ecx
        If ax = cx ; If string matches
            mov eax edi
            ExitP
        End_If
        add edi Size_Of_RegisterInfo
        dec D@iCounter
    .Repeat_Until_Zero

    xor eax eax ; not a register

EndP


; Check 3-letter registers
Proc Check3LetterReg:
    Arguments @pInputStr, @pRegNfoStruct
    Local @StrType, @iCounter
    Uses ecx, edi

    ;and eax 00_00000000_11111111__11111111_11111111
    mov eax D@pInputStr | mov eax D$eax | CLEAR_HI_BYTE eax;shr eax 8 | shl eax 8; | mov D@StrType eax
    mov edi D@pRegNfoStruct
    mov D@iCounter REGNFO_3_LETTERS_DATACNT
    .Do
        mov ecx D$edi+RegisterInfo.NameDis; | mov ecx D$ecx
        If eax = D$ecx ; If string matches
            mov eax edi
            ExitP
        End_If
        add edi Size_Of_RegisterInfo
        dec D@iCounter
    .Repeat_Until_Zero

    xor eax eax ; not a register

EndP

; Check 4-letter registers
Proc Check4LetterReg:
    Arguments @pInputStr, @pRegNfoStruct
    Local @StrType, @iCounter
    Uses ecx, edi

    mov eax D@pInputStr | mov eax D$eax | mov D@StrType eax
    mov edi D@pRegNfoStruct
    mov D@iCounter REGNFO_4_LETTERS_DATACNT
    .Do
        mov ecx D$edi+RegisterInfo.NameDis; | mov ecx D$ecx
        If eax = D$ecx ; If string matches
            mov eax edi
            ExitP
        End_If
        add edi Size_Of_RegisterInfo
        dec D@iCounter
    .Repeat_Until_Zero

    xor eax eax ; not a register

EndP


















