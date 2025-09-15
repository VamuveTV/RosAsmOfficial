TITLE Exception

;;
    General exception handler.
    
    October 2004 - Ludwig Haehne - wkx@gmx.li
    Auugust 2023 - Gustavo Trigueiros (Guga)

    Reports a description of the exception that occurred, writes a crash.log file
    and tries to save the source before RosAsm is terminated by the system. 
    
    TODO Create a crash dump (data, stack, context) that can be loaded on a different 
    machine to find the problem.

    Functions:
        FinalExceptionHandler   GetExceptionInfo    WriteCrashLog   ShowexceptionMessage
        AppendTextFile

        GetWindowsVersionString GetWin2000Version   GetWinNTVersion     GetWin98Version     TestWinNTSP6a
        GetWindowsProductInfo   Win2003ServerProductType    Win2000ServerProductType    RTLGetWindowsProductInfo
        UTF8toAnsi  AnsitoUnicode

References:
https://en.wikipedia.org/wiki/X86#32-bit
https://en.wikipedia.org/wiki/X86_memory_segmentation
https://en.wikipedia.org/wiki/X86_instruction_listings
;;
____________________________________________________________________________________________

[EXCEPTION_POINTERS.pExceptionRecordDis 0
 EXCEPTION_POINTERS.ContextRecordDis 4]

[EXCEPTION_RECORD.ExceptionCodeDis 0
 EXCEPTION_RECORD.ExceptionFlagsDis 4
 EXCEPTION_RECORD.pExceptionRecordDis 8
 EXCEPTION_RECORD.ExceptionAddressDis 12
 EXCEPTION_RECORD.NumberParametersDis 16
 EXCEPTION_RECORD.ExceptionInformationDis 20]

[EXCEPTION_RECORD_EXCEPTION_ACCESS_VIOLATION.ExceptionCodeDis 0
 EXCEPTION_RECORD_EXCEPTION_ACCESS_VIOLATION.ExceptionFlagsDis 4
 EXCEPTION_RECORD_EXCEPTION_ACCESS_VIOLATION.pExceptionRecordDis 8
 EXCEPTION_RECORD_EXCEPTION_ACCESS_VIOLATION.ExceptionAddressDis 12
 EXCEPTION_RECORD_EXCEPTION_ACCESS_VIOLATION.NumberParametersDis 16
 EXCEPTION_RECORD_EXCEPTION_ACCESS_VIOLATION.ExceptionInformation.ViolationTypeDis 20
 EXCEPTION_RECORD_EXCEPTION_ACCESS_VIOLATION.ExceptionInformation.VAddressDis 24
 EXCEPTION_RECORD_EXCEPTION_ACCESS_VIOLATION.ExceptionInformation.ReservedDis 28]

[Sz_ExceptionMessage: B$ "An exception occurred inside RosAsm. It must terminate now.

                    YOUR WORK IS NOT LOST!
                
Your source has been saved at the path of your application.
To continue working restart RosAsm, open your application
and replace the source.

Please post a bug report describing how to reproduce this
problem along with the crash.log (in the applications folder)
at RosAsm board.

Thank you and sorry for the inconvenience.
", 0]


Proc FinalExceptionHandler:
    Arguments @ExceptionInfo
    Structure @OutputBuff 2048, @OutputBuffStringDis 0
    Uses ebx, esi, edi, ecx, edx

    call 'RosMem.ZeroMemory' D@OutputBuff, 2048

    ; Save whole source
    On B$RealSourceRestored = &FALSE, call RestoreRealSource
    mov B$WeAreSavingPart &FALSE | call SaveSource

    mov edi D@ExceptionInfo
    call GetExceptionInfo D@OutputBuff, D$edi+EXCEPTION_POINTERS.pExceptionRecordDis
    call WriteCrashLog Sz_StartAppName, D@OutputBuff, D$edi+EXCEPTION_POINTERS.ContextRecordDis


    call ShowexceptionMessage Sz_ExceptionMessage, D@OutputBuff

    call 'KERNEL32.SetErrorMode' &SEM_NOGPFAULTERRORBOX

    mov eax &EXCEPTION_CONTINUE_SEARCH

EndP
____________________________________________________________________________________________

Proc ShowexceptionMessage:
    Arguments @WarningHeader, @MessageContent
    Structure @OutputBuff 2048, @OutputBuffStringDis 0
    Uses edi, ecx, edx

    call 'RosMem.ZeroMemory' D@OutputBuff, 2048
    mov edi D@OutputBuff

    C_call 'FastCRT.FormatStr' edi, {B$ "%s%s", 0}, D@WarningHeader, D@MessageContent
    call 'User32.MessageBoxA' 0, edi, {'RosAsm crashed' 0}, &MB_OK+&MB_ICONEXCLAMATION

EndP
____________________________________________________________________________________________

; https://blog.csdn.net/zhou191954/article/details/8857101 winnt.h
[ExcepCode.data1: B$ "EXCEPTION_ACCESS_VIOLATION", 0
 ExcepDescr.Data1: B$ "The thread tried to read from or write to a virtual address for which it does not have the appropriate access.", 0
 ExcepCode.data2: B$ "EXCEPTION_ARRAY_BOUNDS_EXCEEDED", 0
 ExcepDescr.Data2: B$ "The thread tried to access an array element that is out of bounds and the underlying hardware supports bounds checking.", 0
 ExcepCode.data3: B$ "EXCEPTION_BREAKPOINT", 0
 ExcepDescr.Data3: B$ "A breakpoint was encountered.", 0
 ExcepCode.data4: B$ "EXCEPTION_DATATYPE_MISALIGNMENT", 0
 ExcepDescr.Data4: B$ "The thread tried to read or write data that is misaligned on hardware that does not provide alignment. For example, 16-bit values must be aligned on 2-byte boundaries, 32-bit values on 4-byte boundaries, and so on.", 0
 ExcepCode.data5: B$ "EXCEPTION_FLT_DENORMAL_OPERAND", 0
 ExcepDescr.Data5: B$ "One of the operands in a floating-point operation is denormal. A denormal value is one that is too small to represent as a standard floating-point value.", 0
 ExcepCode.data6: B$ "EXCEPTION_FLT_DIVIDE_BY_ZERO", 0
 ExcepDescr.Data6: B$ "The thread tried to divide a floating-point value by a floating-point divisor of zero.", 0
 ExcepCode.data7: B$ "EXCEPTION_FLT_INEXACT_RESULT", 0
 ExcepDescr.Data7: B$ "The result of a floating-point operation cannot be represented exactly as a decimal fraction.", 0
 ExcepCode.data8: B$ "EXCEPTION_FLT_INVALID_OPERATION", 0
 ExcepDescr.Data8: B$ "This exception represents any floating-point exception not included in this list.", 0
 ExcepCode.data9: B$ "EXCEPTION_FLT_OVERFLOW", 0
 ExcepDescr.Data9: B$ "The exponent of a floating-point operation is greater than the magnitude allowed by the corresponding type.", 0
 ExcepCode.data10: B$ "EXCEPTION_FLT_STACK_CHECK", 0
 ExcepDescr.Data10: B$ "The stack overflowed or underflowed as the result of a floating-point operation.", 0
 ExcepCode.data11: B$ "EXCEPTION_FLT_UNDERFLOW", 0
 ExcepDescr.Data11: B$ "The exponent of a floating-point operation is less than the magnitude allowed by the corresponding type.", 0
 ExcepCode.data12: B$ "EXCEPTION_ILLEGAL_INSTRUCTION", 0
 ExcepDescr.Data12: B$ "The thread tried to execute an invalid instruction.", 0
 ExcepCode.data13: B$ "EXCEPTION_IN_PAGE_ERROR", 0
 ExcepDescr.Data13: B$ "The thread tried to access a page that was not present, and the system was unable to load the page. For example, this exception might occur if a network connection is lost while running a program over the network.", 0
 ExcepCode.data14: B$ "EXCEPTION_INT_DIVIDE_BY_ZERO", 0
 ExcepDescr.Data14: B$ "The thread tried to divide an integer value by an integer divisor of zero.", 0
 ExcepCode.data15: B$ "EXCEPTION_INT_OVERFLOW", 0
 ExcepDescr.Data15: B$ "The result of an integer operation caused a carry out of the most significant bit of the result.", 0
 ExcepCode.data16: B$ "EXCEPTION_INVALID_DISPOSITION", 0
 ExcepDescr.Data16: B$ "An exception handler returned an invalid disposition to the exception dispatcher. Programmers using a high-level language such as C should never encounter this exception.", 0
 ExcepCode.data17: B$ "EXCEPTION_NONCONTINUABLE_EXCEPTION", 0
 ExcepDescr.Data17: B$ "The thread tried to continue execution after a noncontinuable exception occurred.", 0
 ExcepCode.data18: B$ "EXCEPTION_PRIV_INSTRUCTION", 0
 ExcepDescr.Data18: B$ "The thread tried to execute an instruction whose operation is not allowed in the current machine mode.", 0
 ExcepCode.data19: B$ "EXCEPTION_SINGLE_STEP", 0
 ExcepDescr.Data19: B$ "A trace trap or other single-instruction mechanism signaled that one instruction has been executed.", 0
 ExcepCode.data20: B$ "EXCEPTION_STACK_OVERFLOW", 0
 ExcepDescr.Data20: B$ "The thread used up its stack.", 0
 ExcepCode.data21: B$ "UNKNOWN EXCEPTION EQUATE", 0
 ExcepDescr.Data21: B$ "Unknown type of exception. equate name no found", 0]

; eax returns the total size of the string

Proc GetExceptionInfo:
    Arguments @OutputString, @ExceptionRecord
    Local @ExceptionAddress, @ExceptionTypeStr, @ExceptionEquateStr, @ExceptionEquateDescript
    Uses ebx, edi

    mov ebx D@ExceptionRecord
    mov eax D$ebx+EXCEPTION_RECORD.ExceptionAddressDis ; Address
    mov D@ExceptionAddress eax

    mov edi D@OutputString
    C_call 'FastCRT.FormatStr' edi, ExceptionInfo, eax
    add edi eax

    mov eax D$ebx+EXCEPTION_RECORD.ExceptionCodeDis
    .If eax = &EXCEPTION_ACCESS_VIOLATION
        mov eax D$ebx+EXCEPTION_RECORD_EXCEPTION_ACCESS_VIOLATION.ExceptionInformation.ViolationTypeDis;EXCEPTION_RECORD.ExceptionInformationDis ; read/write
        If eax = &EXCEPTION_READ_FAULT ; Access violation was caused by a read &ACCESS_VIOLATION_TYPE_READ &EXCEPTION_WRITE_FAULT
            mov eax {B$ "read from ", 0}
        Else_If eax = &EXCEPTION_WRITE_FAULT ; Access violation was caused by a write
            mov eax {B$ "write at ", 0}
        Else
            mov eax {B$ "fetch instruction at ", 0} ; Access violation was caused by an instruction fetch &EXCEPTION_EXECUTE_FAULT
        End_If
        mov D@ExceptionTypeStr eax

        mov eax D$ebx+EXCEPTION_RECORD_EXCEPTION_ACCESS_VIOLATION.ExceptionInformation.VAddressDis
        C_call 'FastCRT.FormatStr' edi, ExceptionDescriptionAV, D@ExceptionTypeStr, eax
        add edi eax
    .Else
        C_call 'FastCRT.FormatStr' edi, {B$ "%s", 0}, ExceptionDescriptionUnknown
        add edi eax
    .EndIf

    .If D$ebx+EXCEPTION_RECORD.ExceptionCodeDis = &EXCEPTION_ACCESS_VIOLATION
        mov eax ExcepCode.data1 | mov D@ExceptionEquateStr eax
        mov eax ExcepDescr.Data1 | mov D@ExceptionEquateDescript eax
    .Else_If D$ebx+EXCEPTION_RECORD.ExceptionCodeDis = &EXCEPTION_ARRAY_BOUNDS_EXCEEDED
        mov eax ExcepCode.data2 | mov D@ExceptionEquateStr eax
        mov eax ExcepDescr.Data2 | mov D@ExceptionEquateDescript eax
    .Else_If D$ebx+EXCEPTION_RECORD.ExceptionCodeDis = &EXCEPTION_ARRAY_BOUNDS_EXCEEDED
        mov eax ExcepCode.data2 | mov D@ExceptionEquateStr eax
        mov eax ExcepDescr.Data2 | mov D@ExceptionEquateDescript eax
    .Else_If D$ebx+EXCEPTION_RECORD.ExceptionCodeDis = &EXCEPTION_BREAKPOINT
        mov eax ExcepCode.data3 | mov D@ExceptionEquateStr eax
        mov eax ExcepDescr.Data3 | mov D@ExceptionEquateDescript eax
    .Else_If D$ebx+EXCEPTION_RECORD.ExceptionCodeDis = &EXCEPTION_DATATYPE_MISALIGNMENT
        mov eax ExcepCode.data4 | mov D@ExceptionEquateStr eax
        mov eax ExcepDescr.Data4 | mov D@ExceptionEquateDescript eax
    .Else_If D$ebx+EXCEPTION_RECORD.ExceptionCodeDis = &EXCEPTION_FLT_DENORMAL_OPERAND
        mov eax ExcepCode.data5 | mov D@ExceptionEquateStr eax
        mov eax ExcepDescr.Data5 | mov D@ExceptionEquateDescript eax
    .Else_If D$ebx+EXCEPTION_RECORD.ExceptionCodeDis = &EXCEPTION_FLT_DIVIDE_BY_ZERO
        mov eax ExcepCode.data6 | mov D@ExceptionEquateStr eax
        mov eax ExcepDescr.Data6 | mov D@ExceptionEquateDescript eax
    .Else_If D$ebx+EXCEPTION_RECORD.ExceptionCodeDis = &EXCEPTION_FLT_INEXACT_RESULT
        mov eax ExcepCode.data7 | mov D@ExceptionEquateStr eax
        mov eax ExcepDescr.Data7 | mov D@ExceptionEquateDescript eax
    .Else_If D$ebx+EXCEPTION_RECORD.ExceptionCodeDis = &EXCEPTION_FLT_INVALID_OPERATION
        mov eax ExcepCode.data8 | mov D@ExceptionEquateStr eax
        mov eax ExcepDescr.Data8 | mov D@ExceptionEquateDescript eax
    .Else_If D$ebx+EXCEPTION_RECORD.ExceptionCodeDis = &EXCEPTION_FLT_OVERFLOW
        mov eax ExcepCode.data9 | mov D@ExceptionEquateStr eax
        mov eax ExcepDescr.Data9 | mov D@ExceptionEquateDescript eax
    .Else_If D$ebx+EXCEPTION_RECORD.ExceptionCodeDis = &EXCEPTION_FLT_STACK_CHECK
        mov eax ExcepCode.data10 | mov D@ExceptionEquateStr eax
        mov eax ExcepDescr.Data10 | mov D@ExceptionEquateDescript eax
    .Else_If D$ebx+EXCEPTION_RECORD.ExceptionCodeDis = &EXCEPTION_FLT_UNDERFLOW
        mov eax ExcepCode.data11 | mov D@ExceptionEquateStr eax
        mov eax ExcepDescr.Data11 | mov D@ExceptionEquateDescript eax
    .Else_If D$ebx+EXCEPTION_RECORD.ExceptionCodeDis = &EXCEPTION_ILLEGAL_INSTRUCTION
        mov eax ExcepCode.data12 | mov D@ExceptionEquateStr eax
        mov eax ExcepDescr.Data12 | mov D@ExceptionEquateDescript eax
    .Else_If D$ebx+EXCEPTION_RECORD.ExceptionCodeDis = &EXCEPTION_IN_PAGE_ERROR
        mov eax ExcepCode.data13 | mov D@ExceptionEquateStr eax
        mov eax ExcepDescr.Data13 | mov D@ExceptionEquateDescript eax
    .Else_If D$ebx+EXCEPTION_RECORD.ExceptionCodeDis = &EXCEPTION_INT_DIVIDE_BY_ZERO
        mov eax ExcepCode.data14 | mov D@ExceptionEquateStr eax
        mov eax ExcepDescr.Data14 | mov D@ExceptionEquateDescript eax
    .Else_If D$ebx+EXCEPTION_RECORD.ExceptionCodeDis = &EXCEPTION_INT_OVERFLOW
        mov eax ExcepCode.data15 | mov D@ExceptionEquateStr eax
        mov eax ExcepDescr.Data15 | mov D@ExceptionEquateDescript eax
    .Else_If D$ebx+EXCEPTION_RECORD.ExceptionCodeDis = &EXCEPTION_INVALID_DISPOSITION
        mov eax ExcepCode.data16 | mov D@ExceptionEquateStr eax
        mov eax ExcepDescr.Data16 | mov D@ExceptionEquateDescript eax
    .Else_If D$ebx+EXCEPTION_RECORD.ExceptionCodeDis = &EXCEPTION_NONCONTINUABLE_EXCEPTION
        mov eax ExcepCode.data17 | mov D@ExceptionEquateStr eax
        mov eax ExcepDescr.Data17 | mov D@ExceptionEquateDescript eax
    .Else_If D$ebx+EXCEPTION_RECORD.ExceptionCodeDis = &EXCEPTION_PRIV_INSTRUCTION
        mov eax ExcepCode.data18 | mov D@ExceptionEquateStr eax
        mov eax ExcepDescr.Data18 | mov D@ExceptionEquateDescript eax
    .Else_If D$ebx+EXCEPTION_RECORD.ExceptionCodeDis = &EXCEPTION_SINGLE_STEP
        mov eax ExcepCode.data19 | mov D@ExceptionEquateStr eax
        mov eax ExcepDescr.Data19 | mov D@ExceptionEquateDescript eax
    .Else_If D$ebx+EXCEPTION_RECORD.ExceptionCodeDis = &EXCEPTION_STACK_OVERFLOW
        mov eax ExcepCode.data20 | mov D@ExceptionEquateStr eax
        mov eax ExcepDescr.Data20 | mov D@ExceptionEquateDescript eax
    .Else
        mov eax ExcepCode.data21 | mov D@ExceptionEquateStr eax
        mov eax ExcepDescr.Data21 | mov D@ExceptionEquateDescript eax
    .End_If

    C_call 'FastCRT.FormatStr' edi, ExceptionEquateDescription, D@ExceptionEquateStr, D$ebx+EXCEPTION_RECORD.ExceptionCodeDis, D@ExceptionEquateDescript
    add eax edi
    sub eax D@OutputString

EndP

____________________________________________________________________________________________

;;
; Write a log-file which is really helpful.
   * dump exception information (exc code, inaccessible address, access type)
   * rosasm version
   * OS information (NT/9x/2000/XP/Win7/Win8/Win10)
   * register contents

 https://learn.microsoft.com/en-us/windows/win32/api/winnt/ns-winnt-context
 https://github.com/Alexpux/mingw-w64/blob/master/mingw-w64-tools/widl/include/winnt.h
 https://github.com/professor-nishui/olanguage/blob/master/OIDE%E6%BA%90%E4%BB%A3%E7%A0%81/OLIDE/Debugger/DebugData.h
 https://github.com/facebookarchive/ds2/blob/master/Sources/Target/Windows/X86/ThreadX86.cpp
 https://cpp.hotexamples.com/pt/examples/-/-/GetThreadContext/cpp-getthreadcontext-function-examples.html
 https://people.cs.kuleuven.be/~frank.piessens/mastertheses/thesis_ulviyya_mammadzada.pdf

https://en.wikipedia.org/wiki/X86_debug_register
https://en.wikipedia.org/wiki/FLAGS_register
https://chromium.googlesource.com/chromium/src/+/c4d7eaed0fcac839f1fd4f2a763bcb1ee52fd227/third_party/crashpad/crashpad/minidump/minidump_context.h

64-bit is represented as:
//
// Context Frame
//
//  This frame has a several purposes: 1) it is used as an argument to
//  NtContinue, 2) is is used to constuct a call frame for APC delivery,
//  and 3) it is used in the user level thread creation routines.
//
//
// The flags field within this record controls the contents of a CONTEXT
// record.
//
// If the context record is used as an input parameter, then for each
// portion of the context record controlled by a flag whose value is
// set, it is assumed that that portion of the context record contains
// valid context. If the context record is being used to modify a threads
// context, then only that portion of the threads context is modified.
//
// If the context record is used as an output parameter to capture the
// context of a thread, then only those portions of the thread's context
// corresponding to set flags will be returned.
//
// CONTEXT_CONTROL specifies SegSs, Rsp, SegCs, Rip, and EFlags.
//
// CONTEXT_INTEGER specifies Rax, Rcx, Rdx, Rbx, Rbp, Rsi, Rdi, and R8-R15.
//
// CONTEXT_SEGMENTS specifies SegDs, SegEs, SegFs, and SegGs.
//
// CONTEXT_DEBUG_REGISTERS specifies Dr0-Dr3 and Dr6-Dr7.
//
// CONTEXT_MMX_REGISTERS specifies the floating point and extended registers
//     Mm0/St0-Mm7/St7 and Xmm0-Xmm15).
//

typedef struct DECLSPEC_ALIGN(16) _CONTEXT {

    //
    // Register parameter home addresses.
    //
    // N.B. These fields are for convience - they could be used to extend the
    //      context record in the future.
    //

    DWORD64 P1Home;
    DWORD64 P2Home;
    DWORD64 P3Home;
    DWORD64 P4Home;
    DWORD64 P5Home;
    DWORD64 P6Home;

    //
    // Control flags.
    //

    DWORD ContextFlags;
    DWORD MxCsr;

    //
    // Segment Registers and processor flags.
    //

    WORD   SegCs;
    WORD   SegDs;
    WORD   SegEs;
    WORD   SegFs;
    WORD   SegGs;
    WORD   SegSs;
    DWORD EFlags;

    //
    // Debug registers
    //

    DWORD64 Dr0;
    DWORD64 Dr1;
    DWORD64 Dr2;
    DWORD64 Dr3;
    DWORD64 Dr6;
    DWORD64 Dr7;

    //
    // Integer registers.
    //

    DWORD64 Rax;
    DWORD64 Rcx;
    DWORD64 Rdx;
    DWORD64 Rbx;
    DWORD64 Rsp;
    DWORD64 Rbp;
    DWORD64 Rsi;
    DWORD64 Rdi;
    DWORD64 R8;
    DWORD64 R9;
    DWORD64 R10;
    DWORD64 R11;
    DWORD64 R12;
    DWORD64 R13;
    DWORD64 R14;
    DWORD64 R15;

    //
    // Program counter.
    //

    DWORD64 Rip;

    //
    // Floating point state.
    //

    union {
        XMM_SAVE_AREA32 FltSave;
        struct {
            M128A Header[2];
            M128A Legacy[8];
            M128A Xmm0;
            M128A Xmm1;
            M128A Xmm2;
            M128A Xmm3;
            M128A Xmm4;
            M128A Xmm5;
            M128A Xmm6;
            M128A Xmm7;
            M128A Xmm8;
            M128A Xmm9;
            M128A Xmm10;
            M128A Xmm11;
            M128A Xmm12;
            M128A Xmm13;
            M128A Xmm14;
            M128A Xmm15;
        };
    };

    //
    // Vector registers.
    //

    M128A VectorRegister[26];
    DWORD64 VectorControl;

    //
    // Special debug control registers.
    //

    DWORD64 DebugControl;
    DWORD64 LastBranchToRip;
    DWORD64 LastBranchFromRip;
    DWORD64 LastExceptionToRip;
    DWORD64 LastExceptionFromRip;
} CONTEXT, *PCONTEX

;;

; CONTEXT_WIN10 Structure

[CONTEXT.ContextFlagsDis 0
 CONTEXT.iDr0Dis 4
 CONTEXT.iDr1Dis 8
 CONTEXT.iDr2Dis 12
 CONTEXT.iDr3Dis 16
 CONTEXT.iDr6Dis 20
 CONTEXT.iDr7Dis 24
 CONTEXT.FloatSave.ControlWordDis 28
 CONTEXT.FloatSave.StatusWordDis 32
 CONTEXT.FloatSave.TagWordDis 36
 CONTEXT.FloatSave.ErrorOffsetDis 40
 CONTEXT.FloatSave.ErrorSelectorDis 44
 CONTEXT.FloatSave.DataOffsetDis 48
 CONTEXT.FloatSave.DataSelectorDis 52
 CONTEXT.FloatSave.RegisterAreaDis 56
 CONTEXT.FloatSave.Cr0NpxStateDis 136
 CONTEXT.regGsDis 140
 CONTEXT.regFsDis 144
 CONTEXT.regEsDis 148
 CONTEXT.regDsDis 152
 CONTEXT.regEdiDis 156
 CONTEXT.regEsiDis 160
 CONTEXT.regEbxDis 164
 CONTEXT.regEdxDis 168
 CONTEXT.regEcxDis 172
 CONTEXT.regEaxDis 176
 CONTEXT.regEbpDis 180
 CONTEXT.regEipDis 184
 CONTEXT.regCsDis 188
 CONTEXT.regFlagDis 192
 CONTEXT.regEspDis 196
 CONTEXT.regSsDis 200
 CONTEXT.ExtendedRegistersDis 204
 CONTEXT.regMM0Dis 236
 CONTEXT.regMM1Dis 252
 CONTEXT.regMM2Dis 268
 CONTEXT.regMM3Dis 284
 CONTEXT.regMM4Dis 300
 CONTEXT.regMM5Dis 316
 CONTEXT.regMM6Dis 332
 CONTEXT.regMM7Dis 348
 CONTEXT.regXMM0Dis 364
 CONTEXT.regXMM1Dis 380
 CONTEXT.regXMM2Dis 396
 CONTEXT.regXMM3Dis 412
 CONTEXT.regXMM4Dis 428
 CONTEXT.regXMM5Dis 444
 CONTEXT.regXMM6Dis 460
 CONTEXT.regXMM7Dis 476
 CONTEXT.UnknownExtendedRegsDis 492]

[Sise_Of_CONTEXT 716]

;;
Proc EmitNewLine:
    Arguments @File
    Local @lpNumberOfBytesWritten, @NewLineSeq
    Uses ecx, edx

    lea eax D@lpNumberOfBytesWritten
    mov D@NewLineSeq 0 | lea ecx D@NewLineSeq | mov W$ecx CRLF
    call 'Kernel32.WriteFile' D@File, ecx, 2, eax, 0

EndP
;;
____________________________________________________________________________________________

[ExceptionInfo: B$ "Exception occurred at address: 0x%xh.", 0]

[ExceptionDescriptionAV: B$ "
______________________________________________
Exception Description

Access Violation! Attempt to %s adress: 0x%xh.
", 0]

[ExceptionDescriptionUnknown: B$ "
______________________________________________
Exception Description

Unknown Exception.
", 0]

[ExceptionEquateDescription: B$ "
______________________________________________
Exception Code: %s = (0x%xh).
%s", 0]

[RegContent: B$ "32-bit Main registers
eax = 0x%xh (Accumulator)
ebx = 0x%xh (Base index: for use with arrays)
ecx = 0x%xh (Counter: for use with loops and strings)
edx = 0x%xh (Extend the precision of the accumulator (e.g. combine 32-bit EAX and EDX for 64-bit integer operations in 32-bit code)
esi = 0x%xh (Source index for string operations)
edi = 0x%xh (Destination index for string operations)
ebp = 0x%xh (Stack base pointer for holding the address of the current stack frame)
esp = 0x%xh (Stack pointer for top address of the stack)
eip = 0x%xh (Instruction pointer. Holds the program counter, the address of next instruction)
", 0]

[SegmentContent: B$ "16-bit segment registers
cs = 0x%xh (Code segment)
ds = 0x%xh (Data segment)
ss = 0x%xh (Stack segment)
es = 0x%xh (Extra Data segment)
fs = 0x%xh (Extra Data2 segment)
gs = 0x%xh (Extra Data3 segment)
", 0]

[Sz_Separator: B$ "
______________________________________________

", 0]

Proc WriteCrashLog:
    Arguments @FileName, @pExceptionNfo, @Context
    Local @File, @lpNumberOfBytesWritten
    Structure @OutputBuff 2048, @OutputBuffStringDis 0
    Uses edi, ecx, edx, ebx

    mov D@lpNumberOfBytesWritten 0

    call 'Kernel32.CreateFileA' {B$ 'crash.log' 0}, &GENERIC_WRITE, &FILE_SHARE_READ, &NULL, &CREATE_ALWAYS, &FILE_ATTRIBUTE_NORMAL, &NULL
    mov D@File eax

    .If D@File <> &INVALID_HANDLE_VALUE

        call 'RosMem.ZeroMemory' D@OutputBuff, 2048
        mov edi D@OutputBuff

        ; Output RosAsm version
        lea ecx D@lpNumberOfBytesWritten
        call AppendTextFile D@File, D@FileName, ecx
        lea ecx D@lpNumberOfBytesWritten
        call AppendTextFile D@File, Sz_Separator, ecx

        ; Output Windows version
        call GetWindowsVersionString edi
        lea ecx D@lpNumberOfBytesWritten
        call AppendTextFile D@File, edi, ecx
        lea ecx D@lpNumberOfBytesWritten
        call AppendTextFile D@File, Sz_Separator, ecx

        ; Output exception info
        lea ecx D@lpNumberOfBytesWritten
        call AppendTextFile D@File, D@pExceptionNfo, ecx
        lea ecx D@lpNumberOfBytesWritten
        call AppendTextFile D@File, Sz_Separator, ecx

        ; Output Main Register contents
        mov ebx D@Context
        C_call 'FastCRT.FormatStr' edi, RegContent, D$ebx+CONTEXT.regEaxDis, D$ebx+CONTEXT.regEbxDis, D$ebx+CONTEXT.regEcxDis,
                              D$ebx+CONTEXT.regEdxDis, D$ebx+CONTEXT.regEsiDis, D$ebx+CONTEXT.regEdiDis,
                              D$ebx+CONTEXT.regEbpDis, D$ebx+CONTEXT.regEspDis, D$ebx+CONTEXT.regEipDis
        mov B$edi+eax 0

        lea ecx D@lpNumberOfBytesWritten
        call AppendTextFile D@File, edi, ecx
        lea ecx D@lpNumberOfBytesWritten
        call AppendTextFile D@File, Sz_Separator, ecx

        ; Output Segment Register contents
        mov ebx D@Context
        C_call 'FastCRT.FormatStr' edi, SegmentContent, D$ebx+CONTEXT.regCsDis, D$ebx+CONTEXT.regDsDis, D$ebx+CONTEXT.regSsDis,
                              D$ebx+CONTEXT.regEsDis, D$ebx+CONTEXT.regFsDis, D$ebx+CONTEXT.regGsDis
        mov B$edi+eax 0
        lea ecx D@lpNumberOfBytesWritten
        call AppendTextFile D@File, edi, ecx

        call 'Kernel32.CloseHandle' D@File

    .End_If

EndP
____________________________________________________________________________________________

Proc AppendTextFile:
    Arguments @File, @pStringtoAppend, @pNumberofBytesWritten
    Uses ecx, edx

    call 'FastCRT.StrLen' D@pStringtoAppend
    call 'Kernel32.WriteFile' D@File, D@pStringtoAppend, eax, D@pNumberofBytesWritten, &NULL

EndP
____________________________________________________________________________________________
____________________________________________________________________________________________

; Get windows version information. Original C code from MSDN converted to RosAsm.
; https://docs.microsoft.com/pt-br/windows/win32/sysinfo/operating-system-version?redirectedfrom=MSDN
; https://stackoverflow.com/questions/32115255/c-how-to-detect-windows-10/32115326
; Updated in 21/08/2020


[OSVERSIONINFO_EX.dwOSVersionInfoSizeDis 0
 OSVERSIONINFO_EX.dwMajorVersionDis 4
 OSVERSIONINFO_EX.dwMinorVersionDis 8
 OSVERSIONINFO_EX.dwBuildNumberDis 12
 OSVERSIONINFO_EX.dwPlatformIdDis 16
 OSVERSIONINFO_EX.szCSDVersionDis 20
 OSVERSIONINFO_EX.ServicePackMajorDis 148
 OSVERSIONINFO_EX.ServicePackMinorDis 150
 OSVERSIONINFO_EX.SuiteMaskDis 152
 OSVERSIONINFO_EX.ProductTypeDis 154
 OSVERSIONINFO_EX.ReservedDis 155]

[Size_of_OSVersion 148]
[Size_of_OSVersion_Ex 156]

; eax returns the lenght of the string

Proc GetWindowsVersionString:
    Arguments @Output
    Local @hNtdll, @hRtlGetVersion
    Uses ecx, edx

    call 'kernel32.GetModuleHandleA' {B$ "ntdll", 0} | mov D@hNtdll eax
    ..If eax <> 0
        call 'kernel32.GetProcAddress' eax, {B$ "RtlGetVersion", 0}
        .If eax <> 0
            ; Check for Win 2000, XP, 2007, 2008, Windows 7, 8, 10 version
            call GetWin2000Version D@Output, eax
        .Else
            ; Check for Win NT version
            call GetWinNTVersion D@Output
        .End_If
    ..Else
        ; Keep only for Historical reasons. Check WinME, Win98, 95, 311
        call GetWin98Version D@Output
    ..End_If

EndP
____________________________________________________________________________________________


[RTL_OSVERSIONINFOEXW.dwOSVersionInfoSizeDis 0
 RTL_OSVERSIONINFOEXW.dwMajorVersionDis 4
 RTL_OSVERSIONINFOEXW.dwMinorVersionDis 8
 RTL_OSVERSIONINFOEXW.dwBuildNumberDis 12
 RTL_OSVERSIONINFOEXW.dwPlatformIdDis 16
 RTL_OSVERSIONINFOEXW.szCSDVersionDis 20
 RTL_OSVERSIONINFOEXW.ServicePackMajorDis 276
 RTL_OSVERSIONINFOEXW.ServicePackMinorDis 278
 RTL_OSVERSIONINFOEXW.SuiteMaskDis 280
 RTL_OSVERSIONINFOEXW.ProductTypeDis 282
 RTL_OSVERSIONINFOEXW.ReservedDis 283]

[Size_of_RTL_OSVERSIONINFOEXW 284]

; eax returns the lenght of the string
Proc GetWin2000Version:
    Arguments @Output, @hRtlGetVersion
    Structure @RTL_OSVerNfo 284,@RTL_OSVerNfo.dwOSVersionInfoSizeDis 0, @RTL_OSVerNfo.dwMajorVersionDis 4, @RTL_OSVerNfo.dwMinorVersionDis 8, @RTL_OSVerNfo.dwBuildNumberDis 12,
                                @RTL_OSVerNfo.dwPlatformIdDis 16, @RTL_OSVerNfo.szCSDVersionDis 20, @RTL_OSVerNfo.ServicePackMajorDis 276, @RTL_OSVerNfo.ServicePackMinorDis 278,
                                @RTL_OSVerNfo.SuiteMaskDis 280, @RTL_OSVerNfo.ProductTypeDis 282, @RTL_OSVerNfo.ReservedDis 283
    Uses edi, ecx, edx

    mov edi D@Output
    call 'RosMem.ZeroMemory' D@RTL_OSVerNfo, Size_of_RTL_OSVERSIONINFOEXW
    mov D@RTL_OSVerNfo.dwOSVersionInfoSizeDis Size_of_RTL_OSVERSIONINFOEXW
    call D@hRtlGetVersion D@RTL_OSVerNfo
    ...If D@RTL_OSVerNfo.dwPlatformIdDis = &VER_PLATFORM_WIN32_NT

        ; Major versions
        ..If D@RTL_OSVerNfo.dwMajorVersionDis = 10
            .If D@RTL_OSVerNfo.dwMinorVersionDis = 0
                mov eax {'MS Windows 10' 0}
            .Else
                mov eax {'Unknown Windows 10 Version' 0}
            .End_If
        ..Else_If D@RTL_OSVerNfo.dwMajorVersionDis = 6
            .If D@RTL_OSVerNfo.dwMinorVersionDis = 3
                mov eax {'MS Windows 8.1' 0}
            .Else_If D@RTL_OSVerNfo.dwMinorVersionDis = 2
                mov eax {'MS Windows 8' 0}
            .Else_If D@RTL_OSVerNfo.dwMinorVersionDis = 1
                mov eax {'MS Windows 7' 0}
            .Else_If D@RTL_OSVerNfo.dwMinorVersionDis = 0
                mov eax {'MS Windows Vista' 0}
            .End_If
        ..Else_If D@RTL_OSVerNfo.dwMajorVersionDis = 5
            .If D@RTL_OSVerNfo.dwMinorVersionDis = 2
                mov eax {'MS Windows Server 2003' 0}
            .Else_If D@RTL_OSVerNfo.dwMinorVersionDis = 1
                mov eax {'MS Windows XP' 0}
            .Else_If D@RTL_OSVerNfo.dwMinorVersionDis = 0
                mov eax {'MS Windows 2000' 0}
            .End_If
        ..Else
            mov eax {'Unknown Windows NT version' 0}
        ..End_If

        C_call 'FastCRT.FormatStr' edi, {'%s ' 0}, eax
        add edi eax

        ; Service pack number
        mov esi D@RTL_OSVerNfo.szCSDVersionDis
        If esi <> 0
            call UTF8toAnsi esi, edi, 0
            add edi eax
        End_If

        ; Build number
        movzx eax W@RTL_OSVerNfo.dwBuildNumberDis
        C_call 'FastCRT.FormatStr' edi, {B$ " Build %d ", 0}, eax
        add edi eax

      ; Home / Professional / ...
        call RTLGetWindowsProductInfo D@RTL_OSVerNfo
        If eax <> 0
            C_call 'FastCRT.FormatStr' edi, {B$ " %s ", 0}, eax
            add edi eax
        End_If

    ...Else
        C_call 'FastCRT.FormatStr' edi, {B$ " %s ", 0}, {B$ 'Unknown Windows NT Version' 0}
        add edi eax
    ...End_If

    mov B$edi 0

    mov eax edi
    sub eax D@Output

EndP
____________________________________________________________________________________________
; eax returns the lenght of the string
Proc GetWinNTVersion:
    Arguments @Output
    Local @Key, @WinNTPTLen
    Structure @OSVerNfo 236, @OSVerNfo.dwOSVersionInfoSizeDis 0, @OSVerNfo.dwMajorVersionDis 4, @OSVerNfo.dwMinorVersionDis 8, @OSVerNfo.dwBuildNumberDis 12,
                             @OSVerNfo.dwPlatformIdDis 16, @OSVerNfo.szCSDVersionDis 20, @OSVerNfo.ServicePackMajorDis 148, @OSVerNfo.ServicePackMinorDis 150,
                             @OSVerNfo.SuiteMaskDis 152, @OSVerNfo.ProductTypeDis 154, @OSVerNfo.ReservedDis 155, @WinNTProductType 156
    Uses edi, ecx, edx

    mov edi D@Output
    call 'RosMem.ZeroMemory' D@OSVerNfo, (Size_of_OSVersion_Ex+80)
    mov D@OSVerNfo.dwOSVersionInfoSizeDis Size_of_OSVersion_Ex
    call 'Kernel32.GetVersionExA' D@OSVerNfo
    ...If D@OSVerNfo.dwPlatformIdDis = &VER_PLATFORM_WIN32_NT
        .If D@OSVerNfo.dwMajorVersionDis <= 4

            C_call 'FastCRT.FormatStr' edi, {'%s' 0}, {B$ 'MS Windows NT ' 0}
            add edi eax
            ; Service pack number
            mov esi D@OSVerNfo.szCSDVersionDis
            If esi <> 0
                C_call 'FastCRT.FormatStr' edi, {'%s' 0}, esi
                add edi eax
                call TestWinNTSP6a edi, D@OSVerNfo.dwMajorVersionDis
                mov edi eax
            End_If

            ; Build number
            movzx eax W@OSVerNfo.dwBuildNumberDis
            C_call 'FastCRT.FormatStr' edi, {B$ " Build %d ", 0}, eax
            add edi eax

            ; Home / Professional / ...
            call GetWindowsProductInfo D@OSVerNfo
            If eax <> 0
                C_call 'FastCRT.FormatStr' edi, {B$ " %s ", 0}, eax
                add edi eax
            EndIf

        .Else
            C_call 'FastCRT.FormatStr' edi, {B$ " %s ", 0}, {'Unknown Windows NT Version' 0}
            add edi eax
        .End_If
    ...Else
        lea eax D@Key
        call 'ADVAPI32.RegOpenKeyExA' &HKEY_LOCAL_MACHINE,
            {'SYSTEM\CurrentControlSet\Control\ProductOptions' 0}, &NULL, &KEY_QUERY_VALUE, eax
        ..If eax <> &ERROR_SUCCESS
            mov eax {B$ 'Unknown Windows NT Version' 0}
        ..Else

            mov D@WinNTPTLen 80
            lea eax D@WinNTPTLen
            lea ecx D@WinNTProductType
            call 'ADVAPI32.RegQueryValueExA' D@Key, {'ProductType' 0}, &NULL, &NULL, ecx, eax
            .If_Or eax <> &ERROR_SUCCESS, D@WinNTPTLen > 80
                mov eax {B$ 'Unknown Windows NT Version' 0}
                call 'ADVAPI32.RegCloseKey' D@Key
            .Else
                call 'ADVAPI32.RegCloseKey' D@Key
                If D@WinNTProductType = 'WINN'
                    mov eax {B$ 'Workstation' 0}
                Else_If D@WinNTProductType = 'LANM'
                    mov eax {B$ 'Server' 0}
                Else_If D@WinNTProductType = 'SERV'
                    mov eax {B$ 'Advanced Server' 0}
                Else
                    mov eax {B$ 'Unknown Windows NT Version' 0}
                End_If
            .End_If
        ..End_If
        C_call 'FastCRT.FormatStr' edi, {'%s ' 0}, eax
        add edi eax
    ...End_If

    mov B$edi 0
    mov eax edi
    sub eax D@Output

EndP
____________________________________________________________________________________________
; eax returns the lenght of the string
Proc GetWin98Version:
    Arguments @Output
    Structure @OSVerNfo 156, @OSVerNfo.dwOSVersionInfoSizeDis 0, @OSVerNfo.dwMajorVersionDis 4, @OSVerNfo.dwMinorVersionDis 8, @OSVerNfo.dwBuildNumberDis 12,
                             @OSVerNfo.dwPlatformIdDis 16, @OSVerNfo.szCSDVersionDis 20, @OSVerNfo.ServicePackMajorDis 148, @OSVerNfo.ServicePackMinorDis 150,
                             @OSVerNfo.SuiteMaskDis 152, @OSVerNfo.ProductTypeDis 154, @OSVerNfo.ReservedDis 155
    Uses edi, ecx, edx

    mov edi D@Output
    call 'RosMem.ZeroMemory' D@OSVerNfo, Size_of_OSVersion_Ex
    mov D@OSVerNfo.dwOSVersionInfoSizeDis Size_of_OSVersion
    call 'Kernel32.GetVersionExA' D@OSVerNfo

    ...If D@OSVerNfo.dwPlatformIdDis = &VER_PLATFORM_WIN32_WINDOWS
        ; Major versions
        ..If D@OSVerNfo.dwMajorVersionDis = 4
            .If D@OSVerNfo.dwMinorVersionDis = 90
                mov eax {'MS Windows ME' 0}
            .Else_If D@OSVerNfo.dwMinorVersionDis = 10
                mov eax {'MS Windows 98' 0}
                On B@OSVerNfo.szCSDVersionDis+1 = 'A', mov eax {B$ 'MS Windows 98 SE' 0}
            .Else_If D@OSVerNfo.dwMinorVersionDis = 0
                mov eax {'MS Windows 95 ' 0}
                On B@OSVerNfo.szCSDVersionDis+1 = 'B', mov eax {B$ 'MS Windows 95 OSR2.1' 0}
                On B@OSVerNfo.szCSDVersionDis+1 = 'C', mov eax {B$ 'MS Windows 95 OSR2.5' 0}
            .Else
                mov eax {'Unknown MS Windows 95, 98 or ME version ' 0}
            .End_If
        ..EndIf
    ...Else_If D@OSVerNfo.dwPlatformIdDis = &VER_PLATFORM_WIN32S
        mov eax {'MS Win32s' 0}
    ...Else
        mov eax {'Unknown Windows Version' 0}
    ...End_If

    C_call 'FastCRT.FormatStr' edi, {'%s ' 0}, eax
    add eax edi
    mov B$eax 0 ; force it to be null terminated
    sub eax D@Output

EndP
____________________________________________________________________________________________

Proc TestWinNTSP6a:
    Arguments @Output, @MajorVersion
    Local @Key
    Uses edi, ecx, edx

    mov edi D@Output
    .If D@MajorVersion = 4

        lea eax D@Key
        call 'ADVAPI32.RegOpenKeyExA' &HKEY_LOCAL_MACHINE,
            {'SOFTWARE\Microsoft\Windows NT\CurrentVersion\Hotfix\Q246009' 0},
            0, &KEY_QUERY_VALUE, eax

        If eax = &ERROR_SUCCESS
            mov B$edi 'a' | inc edi
        EndIf

        call 'ADVAPI32.RegCloseKey' D@Key

    .EndIf

    mov eax edi

EndP
____________________________________________________________________________________________

Proc GetWindowsProductInfo:
    Arguments @pOSVerNfo

    mov eax D@pOSVerNfo
    ..If B$eax+OSVERSIONINFO_EX.ProductTypeDis = &VER_NT_WORKSTATION
        .If D$eax+OSVERSIONINFO_EX.dwMajorVersionDis = 4
            mov eax {'Workstation 4.0' 0}
        .Else
            movzx eax W$eax+OSVERSIONINFO_EX.SuiteMaskDis
            and ax &VER_SUITE_PERSONAL
            If ax <> 0
                mov eax {'Home Edition' 0}
            Else
                mov eax {'Professional' 0}
            End_If
        .End_If
    ..Else
        .If D$eax+OSVERSIONINFO_EX.dwMajorVersionDis = 5
            If D$eax+OSVERSIONINFO_EX.dwMinorVersionDis = 2
                movzx eax W$eax+OSVERSIONINFO_EX.SuiteMaskDis
                call Win2003ServerProductType eax
            Else_If D$eax+OSVERSIONINFO_EX.dwMinorVersionDis = 0
                movzx eax W$eax+OSVERSIONINFO_EX.SuiteMaskDis
                call Win2000ServerProductType eax
            Else
                xor eax eax ; Unknown Server Info returns 0
            EndIf
        .Else
            movzx eax W$eax+OSVERSIONINFO_EX.SuiteMaskDis
            and ax &VER_SUITE_ENTERPRISE
            If ax <> 0
                mov eax {'Server 4.0 Enterprise' 0}
            Else
                mov eax {'Server 4.0' 0}
            EndIf
        .EndIf
    ..End_If

EndP
____________________________________________________________________________________________

Proc RTLGetWindowsProductInfo:
    Arguments @pRTL_OSVerNfo

    mov eax D@pRTL_OSVerNfo
    ..If B$eax+RTL_OSVERSIONINFOEXW.ProductTypeDis = &VER_NT_WORKSTATION
        .If D$eax+RTL_OSVERSIONINFOEXW.dwMajorVersionDis = 4
            mov eax {'Workstation 4.0' 0}
        .Else
            movzx eax W$eax+RTL_OSVERSIONINFOEXW.SuiteMaskDis
            and ax &VER_SUITE_PERSONAL
            If ax <> 0
                mov eax {'Home Edition' 0}
            Else
                mov eax {'Professional' 0}
            End_If
        .End_If
    ..Else
        .If D$eax+RTL_OSVERSIONINFOEXW.dwMajorVersionDis = 5
            If D$eax+RTL_OSVERSIONINFOEXW.dwMinorVersionDis = 2
                movzx eax W$eax+RTL_OSVERSIONINFOEXW.SuiteMaskDis
                call Win2003ServerProductType eax
            Else_If D$eax+RTL_OSVERSIONINFOEXW.dwMinorVersionDis = 0
                movzx eax W$eax+RTL_OSVERSIONINFOEXW.SuiteMaskDis
                call Win2000ServerProductType eax
            Else
                xor eax eax ; Unknown Server Info returns 0
            EndIf
        .Else
            movzx eax W$eax+RTL_OSVERSIONINFOEXW.SuiteMaskDis
            and ax &VER_SUITE_ENTERPRISE
            If ax <> 0
                mov eax {'Server 4.0 Enterprise' 0}
            Else
                mov eax {'Server 4.0' 0}
            EndIf
        .EndIf
    ..End_If

EndP

____________________________________________________________________________________________

Proc Win2003ServerProductType:
    Arguments @SuiteMask

    mov eax D@SuiteMask

    Test_If ax &VER_SUITE_DATACENTER
        mov eax {'Datacenter Edition' 0}
    Test_Else_If ax &VER_SUITE_ENTERPRISE
        mov eax {'Enterprise Edition' 0}
    Test_Else_If ax &VER_SUITE_BLADE
        mov eax {'Web Edition' 0}
    Test_Else
        mov eax {'Standard Edition' 0}
    Test_End

EndP
____________________________________________________________________________________________

Proc Win2000ServerProductType:
    Arguments @SuiteMask

    mov eax D@SuiteMask
    Test_If ax &VER_SUITE_DATACENTER
        mov eax {'Datacenter server' 0}
    Test_Else_If ax &VER_SUITE_ENTERPRISE
        mov eax {'Advanced server' 0}
    Test_Else
        mov eax {'Server' 0}
    Test_End

EndP
____________________________________________________________________________________________

; eax will return the lenght of the converted string
Proc UTF8toAnsi:
    Arguments @pszUTF8, @pszAscii, @BomFlag
    Local @lenUTF8, @pUnicode, @lenUnicode, @pTempUnicode
    Uses ecx, edx, edi, ebx

    xor eax eax
    On D@pszAscii = 0, ExitP
    On D@pszUTF8 = 0, ExitP

    mov edi D@pszAscii
    ; length of pszUTF8 must be enough; its maximum is (lenASCII*3 + 1)
    call 'FastCRT.StrLen' D@pszUTF8
    If eax = 0
        mov B$edi 0 | ExitP
    End_If
    mov ecx eax
    mov D@lenUTF8 ecx

    call 'KERNEL32.MultiByteToWideChar' &CP_UTF8, 0, D@pszUTF8, D@lenUTF8, D@pUnicode, 0
    mov D@lenUnicode eax
    mov ecx eax
    shl eax 1
    lea edi D@pTempUnicode | mov D$edi 0
    call 'RosMem.VMemAlloc' edi, eax
    If eax = 0
        mov B$edi 0 | ExitP
    End_If
    mov D@pUnicode eax

    call 'KERNEL32.MultiByteToWideChar' &CP_UTF8, 0, D@pszUTF8, D@lenUTF8, D@pUnicode, D@lenUnicode

    call 'KERNEL32.WideCharToMultiByte' &CP_ACP, 0, D@pUnicode, D@lenUnicode, D@pszAscii, 256, 0, 0
    mov ebx eax

    call 'RosMem.VMemFree' D@pUnicode
    mov edi D@pszAscii
    add edi ebx | mov B$edi 0

    mov eax ebx

EndP
____________________________________________________________________________________________


;;
    AnsitoUnicode
    
        This function converts a Ansi string to Unicode (UTF16 format)

    Parameters:
        pszAscii(in) - Pointer to a Null terminated Ansi string to be converted
        pszUnicode(out) - Pointer to a buffer to receive the converted string.
        GetSize(in) -  A flag to retrieve only the required size (in bytes) of the output Buffer (pszUnicode)
                       including the null terminated word, without converting the string.
                       Set this Flag to &TRUE to only pre-calculate the required size
                       Set this Flag to &FALSE if you don´t need to pre-calculate the size of the buffer

    Return Values:
        If the function suceeds, it will return the total size (In bytes) of the Unicode String including the null terminated word.
        If the function fails, it returns &NULL


    Example of usage:

        [OutputBuff: W$ 0 #256]

            call AnsitoUnicode {B$ "Hello World", 0}, OutputBuff, &FALSE

    References:
        https://stackoverflow.com/questions/215963/how-do-you-properly-use-widechartomultibyte
        http://www.asmcommunity.net/forums/topic/?id=21171
        http://masm32.com/board/index.php?topic=7647.msg85449#msg85449

;;


Proc AnsitoUnicode:
    Arguments @pszAscii, @pszUnicode, @GetSize
    Local @lenASCII, @pTempUnicode, @pUTF16, @lenUTF16
    Uses ecx, edx

    xor eax eax
    On D@pszAscii = 0, ExitP
    On D@pszUnicode = 0, ExitP

    ; length of pszUTF8 must be enough; its maximum is (lenASCII*2 + 1)
    call 'FastCRT.StrLen' D@pszAscii
    If eax = 0
        mov ecx D@pszUnicode
        mov B$ecx 0 | ExitP
    End_If
    inc eax
    mov D@lenASCII eax

    If D@GetSize <> 0
        call 'KERNEL32.MultiByteToWideChar' &CP_ACP, 0, D@pszASCII, 0-1, 0, 0
        shl eax 1
        ExitP
    End_If

    shl eax 1 ; double it to have enough memory including the null termination word
    mov D@lenUTF16 eax

    lea ecx D@pTempUnicode | mov D$ecx 0
    call 'RosMem.VMemAlloc' ecx, eax
    If eax = 0
        mov ecx D@pszUnicode
        mov B$ecx 0 | ExitP
    End_If
    mov D@pUTF16 eax

    call 'KERNEL32.MultiByteToWideChar' &CP_ACP, 0, D@pszASCII, 0-1, D@pUTF16, D@lenASCII
    call 'RosMem.FastMemcpy' D@pszUnicode, D@pUTF16, D@lenUTF16
    call 'RosMem.VMemFree' D@pUTF16
    mov ecx D@pszUnicode | add ecx D@lenUTF16 | mov W$ecx-2 0

    mov eax D@lenUTF16

EndP


;;
    UnicodetoAnsi
    
        This function converts a Unicode (UTF16 format) to Ansi string

    Parameters:
        pszUnicode(in) - Pointer to a Null terminated Unicode string to be converted (In UTF16 format).
        pszAscii(out) - Pointer to a buffer to receive the converted Ansi string
        GetSize(in) -  A flag to retrieve only the required size (in bytes) of the output Buffer (pszAscii)
                       including the null terminated byte, without converting the string.
                       Set this Flag to &TRUE to only pre-calculate the required size
                       Set this Flag to &FALSE if you don´t need to pre-calculate the size of the buffer

    Return Values:
        If the function suceeds, it will return the size (In bytes) of the Ansi String including the null terminated byte.
        If the function fails, it returns &NULL


    Example of usage:

        [OutputBuff: B$ 0 #256]

            call UnicodetoAnsi {U$ "Hello World", 0}, OutputBuff, &FALSE

    References:
        https://stackoverflow.com/questions/215963/how-do-you-properly-use-widechartomultibyte
        http://www.asmcommunity.net/forums/topic/?id=21171
        http://masm32.com/board/index.php?topic=7647.msg85449#msg85449

;;


Proc UnicodetoAnsi:
    Arguments @pszUnicode, @pszAscii, @GetSize
    Local @lenUnicode, @pTempAnsi, @pAnsi
    Uses ecx, edx

    xor eax eax
    On D@pszAscii = 0, ExitP
    On D@pszUnicode = 0, ExitP

    ; length of pszUTF8 must be enough; its maximum is (lenASCII*2 + 1)
    call 'FastCRT.StrLenW' D@pszUnicode
    If eax = 0
        mov ecx D@pszAscii
        mov B$ecx 0 | ExitP
    End_If
    inc eax
    mov D@lenUnicode eax

    If D@GetSize <> 0
        call 'KERNEL32.WideCharToMultiByte' &CP_ACP, 0, D@pszUnicode, 0-1, 0, 0, &NULL, &FALSE
        ExitP
    End_If

    lea ecx D@pTempAnsi | mov D$ecx 0
    call 'RosMem.VMemAlloc' ecx, eax
    If eax = 0
        mov ecx D@pszAscii
        mov B$ecx 0 | ExitP
    End_If
    mov D@pAnsi eax

    call 'KERNEL32.WideCharToMultiByte' &CP_ACP, 0, D@pszUnicode, D@lenUnicode, D@pAnsi, D@lenUnicode, &NULL, &FALSE
    call 'RosMem.FastMemcpy' D@pszAscii, D@pAnsi, D@lenUnicode
    call 'RosMem.VMemFree' D@pAnsi
    mov ecx D@pszAscii | add ecx D@lenUnicode | mov B$ecx-1 0

EndP














