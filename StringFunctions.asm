TITLE StringFunctions

 _______________________________________________________________________________________
 _______________________________________________________________________________________

                            ; Strings Resources Management.
 _______________________________________________________________________________________
 _______________________________________________________________________________________

; Read resources when loading a new RosAsm PE:

; Editing Resources Strings. A simple EditBox holds the Strings. Each String begins with
; leading '#n ' 'n' being decimal Ascii. CR/LF are allowed inside Strings:

;;
    String inside resources are a true hell.

    1 - The organization on the resources structures are made like this:
    
[IMAGE_RESOURCE_DIRECTORY:
 IMAGE_RESOURCE_DIRECTORY.Characteristics: D$ 0
 IMAGE_RESOURCE_DIRECTORY.TimeDateStamp: D$ 0
 IMAGE_RESOURCE_DIRECTORY.MajorVersion: W$ 0
 IMAGE_RESOURCE_DIRECTORY.MinorVersion: W$ 0
 IMAGE_RESOURCE_DIRECTORY.NumberOfNamedEntries: W$ 0
 IMAGE_RESOURCE_DIRECTORY.NumberOfIdEntries: W$ 0]

[IMAGE_RESOURCE_DIRECTORY_ENTRY:
 IMAGE_RESOURCE_DIRECTORY_ENTRY.Name1: Id: D$ 129 ; Id of the resource String
 IMAGE_RESOURCE_DIRECTORY_ENTRY.OffsetToData: D$ ImgResStringDir1]

[ImgResStringDir1:
 ImgResStringDir1.Characteristics: D$ 0
 ImgResStringDir1.TimeDateStamp: D$ 0
 ImgResStringDir1.MajorVersion: W$ 0
 ImgResStringDir1.MinorVersion: W$ 0
 ImgResStringDir1.NumberOfNamedEntries: W$ 0
 ImgResStringDir1.NumberOfIdEntries: W$ 0]
[ImgResStringEntry1:
 ImgResStringEntry1.Name1: Id: D$ 0 ; always 0
 ImgResStringEntry1.OffsetToData: D$ IMAGE_RESOURCE_DATA_ENTRY]

[IMAGE_RESOURCE_DATA_ENTRY:
 IMAGE_RESOURCE_DATA_ENTRY.OffsetToData: D$ ResourceStringdata1 ; Pointer to a ResourceStringdata1 formed by 16 Words that represents
                                                                ; The Unicode Strings. Each Word when is not empty, is filled
                                                                ; by a UNICODE String (A word containign it´s size followed by the Unicode string itself)
 IMAGE_RESOURCE_DATA_ENTRY.Size1: D$ 188 ; Size of the whole Strings Data
 IMAGE_RESOURCE_DATA_ENTRY.CodePage: D$ 0
 IMAGE_RESOURCE_DATA_ENTRY.Reserved: D$ 0]

[ResourceStringdata1:
 ResourceStringdata1.Data1: W$ 0
 ResourceStringdata1.Data2: W$ 0
 ResourceStringdata1.Data3: W$ 0
 ResourceStringdata1.Data4: W$ 0
 ResourceStringdata1.Data5: W$ 0
 ResourceStringdata1.Data6: W$ 0
 ResourceStringdata1.Data7: W$ 0
 ResourceStringdata1.Data8: W$ 0
 ResourceStringdata1.Data9: W$ 0
 ResourceStringdata1.Data10: W$ 0
 ResourceStringdata1.Data11: W$ 0
 ResourceStringdata1.Data12: W$ 0
 ResourceStringdata1.Data13: W$ 0
 ResourceStringdata1.Data14: W$ 0
 ResourceStringdata1.Data15: W$ 0
 ResourceStringdata1.Data16: W$ 0]

2 - The Resource String data. A group of 16 Unicode strings

The data related to Strings resources are formed by a groupf of 16 words each.
When a string needs to be filled it insert a Unicode String (In the same style as in pascal strings of 2 lenght or a UTF-16LE)
what is represented as:
[Unicode_String:
 Unicode_String.Size: W$ 5
 Unicode_String.Data: U$ "Hello"]

where:
Size = The size of the unicode string (in Words and not bytes) not counting the null terminated word
Data = The Unicode String without the null terminated word

The Unicode Data will be inserted at a given position in the 16 words chunck (ResourceStringdata1)
and the zeroed word at that position will be replaced by the Unicode Data. Like this:

We want a Unicode string at the 2nd position of our group

[ResourceStringdata1:
 ResourceStringdata1.Data1: W$ 0
 ResourceStringdata1.Data2.Size: W$ 5
 ResourceStringdata1.Data2.Data: U$ "Hello"
 ResourceStringdata1.Data3: W$ 0
 ResourceStringdata1.Data4: W$ 0
 ResourceStringdata1.Data5: W$ 0
 ResourceStringdata1.Data6: W$ 0
 ResourceStringdata1.Data7: W$ 0
 ResourceStringdata1.Data8: W$ 0
 ResourceStringdata1.Data9: W$ 0
 ResourceStringdata1.Data10: W$ 0
 ResourceStringdata1.Data11: W$ 0
 ResourceStringdata1.Data12: W$ 0
 ResourceStringdata1.Data13: W$ 0
 ResourceStringdata1.Data14: W$ 0
 ResourceStringdata1.Data15: W$ 0
 ResourceStringdata1.Data16: W$ 0]

We can also use a multiline Unicode String. But, it is mandatory to use a Line Feed for the next paragraph and not a full CR+LF
So, each next line will be added one byte (0xA). Like this:

[ResourceStringdata1:
 ResourceStringdata1.Data1: W$ 0
 ResourceStringdata1.Data2.Size: W$ 15
 ResourceStringdata1.Data2.Data: U$ "Hello", 0A, "Multiline"
 ResourceStringdata1.Data3: W$ 0
 ResourceStringdata1.Data4: W$ 0
 ResourceStringdata1.Data5: W$ 0
 ResourceStringdata1.Data6: W$ 0
 ResourceStringdata1.Data7: W$ 0
 ResourceStringdata1.Data8: W$ 0
 ResourceStringdata1.Data9: W$ 0
 ResourceStringdata1.Data10: W$ 0
 ResourceStringdata1.Data11: W$ 0
 ResourceStringdata1.Data12: W$ 0
 ResourceStringdata1.Data13: W$ 0
 ResourceStringdata1.Data14: W$ 0
 ResourceStringdata1.Data15: W$ 0
 ResourceStringdata1.Data16: W$ 0]

3 - String Id in raw data, in resoruce script and the relation between the position inside the data file.

When you create a String resources you need to insert a Numbered Id (from 0 to 65535) wollowed by the wanetd string

Ids in Resources are created with a Text file. Typically it is used a Rc file for that with the following syntax:

#define IDS_HELLO    1
#define IDS_GOODBYE  2

STRINGTABLE
{
    IDS_HELLO,   "Hello"
    IDS_GOODBYE, "Goodbye"
} 


In RosAsm the strings Ids are represented by '#' char followed by the number of ids, plus a space followed by the Ansi String
(That will be converted to unicode string internally). Ex:


#51549 SC_LOCK
#51550 PSID_NAME_USE
#51551 LPQUERY_SERVICE_CONFIG
#51552 LPQUERY_SERVICE_LOCK_STATUS

or with multiline

#58019 The thread used up its stack.
 Another exception code is likely
to occur when debugging console
meant to be handled by applications.
#58020 TOKEN_INFORMATION_CLASS


Strings Id have a range of 0 to 65535

The values are encoded as:

The lower 4 bits represents the position of the sitrng in the 16 words group. (I.e: In he ResourceStringdata1 array)
The next 12 bits represents the actual Raw Id. Thus, the range for the Raw Id is from 1 to 4096 and the Range for Pos = 0 to 15

Ex:
   
RawId = 4000 = 00__0000_1111__1010_0000 + pos 1 = 00__0000_1111__1010_0000_0001 = 64001 (resultant String Id)
RawId = 4001 = 00__0000_1111__1010_0001 + pos 1 = 00__0000_1111__1010_0001_0001 = 64017 (resultant String Id)

RawId = 4000 = 00__0000_1111__1010_0000 + pos 8 = 00__0000_1111__1010_0000_1000 = 64008 (resultant String Id)
RawId = 4001 = 00__0000_1111__1010_0001 + pos 8 = 00__0000_1111__1010_0001_1000 = 64024 (resultant String Id)

or vice-versa:

StringId = 64001 = 00__1111_1010__0000_0001 = RawId = 00__1111_1010__0000 Pos = 00_0001. Therefore:
RawId = 4000
Pos = 1

StringI = 64024 = 00__1111_1010__0001_1000 = RawId = 00__1111_1010__0001 Pos = 00_1000
RawId = 4001
Pos = 8

We could also rebuild teh syntax in RosAsm to allow things like these:
1st # with digits = Raw ID (From 1 to 4096)
2nd #with digits = Position in the group (from 0 to 15)
#126#0 This is a string
#3627#1 This is another string from group 3627 at pos 1
#3627#4 This is another string from group 3627 at pos 4
#3627#8 This is another string from group 3627 at pos 8

But it would be a bit hard to follow and a unecessary usage of the space. So better stay simple as it is already:

#51552 LPQUERY_SERVICE_LOCK_STATUS

;;

____________________________________________________________________________________________

[IDD_STRING_VIEW 100]
[IDC_EDIT_STRINGS 4]
[IDC_STRING_HELP 3]
[IDC_STRING_OK 1]
[IDC_STRING_CANCEL 2]

Proc StringsResources:
    Arguments @pStringList
    Uses ecx, edx

    mov eax D@pStringList
    On eax  = 0, ExitP
    If D$eax+CustomListArray.CountDis = 0
        call 'USER32.MessageBoxA' D$hwnd, {B$ "No Strings in This file", 0}, {B$ "Warning", 0}, &MB_SYSTEMMODAL
    Else
        call 'USER32.DialogBoxParamA' D$hinstance, IDD_STRING_VIEW, &NULL, StringsProc, 0
    End_If

EndP
____________________________________________________________________________________________

Proc NewStringId:

    call 'USER32.DialogBoxParamA' D$hinstance, IDD_STRING_VIEW, &NULL, StringsProc, 0

EndP
____________________________________________________________________________________________

; DeleteBitMap

Proc DeleteStringId:
    Local @PreviousCount
    Uses ecx

    mov eax D$StringsList
    mov ecx D$eax+CustomListArray.CountDis
    mov D@PreviousCount ecx

    mov D$WhatRsrcControlsCommand RSRC_DELETE_VALUE
    call StringsResources D$StringsList

    call ResourceReorder D$StringsList, D@PreviousCount, StartRsrcSort

EndP
____________________________________________________________________________________________

Proc ShowStringIds:

    mov D$WhatRsrcControlsCommand RSRC_SHOW_INFO
    call StringsResources D$StringsList

EndP
____________________________________________________________________________________________

Proc SaveStringIds:

    mov D$WhatRsrcControlsCommand RSRC_SAVE_VALUE
    call StringsResources D$StringsList

EndP
____________________________________________________________________________________________

; Same as CleanMenuEnd
; As i get no end problems with this damned Edit Controls when i need to know if there
; are some ending CR/LF or not at the end, i get the text, strip the CR/LF, reset the
; text:


[Sz_EmptyStringID: B$ "You didn´t inserted any String.
String resources starts always with a numbered index
preceeded by a '#' char followed by at least one space
before the actual string.

Strings works like this:

1 - Each index starts always with the '#' char followed by numbers (without any space in between).
2 - A space after the numbered index
3 - The text you want to use as a string. You can also put paragraph marks on the string (multiline)
      and RosAsm will automatically adjust the inputed data for you when you press the Ok button

Ex:

#124 This is my string
#240 Ok, i understood how it works.
#300 This is a multiline string
Followed by a paragraph
and another one :) 
#301 Hi, i´m continuing a new line :) ", 0]

[Sz_BadStringID: B$ "You inserted a bad String or a Incorrect String Id
at the beginning of your text. You typed:

%s (...)

String resources starts always with a numbered index
preceeded by a '#' char followed by at least one space
before the actual string.

Strings works like this:

1 - Each index starts always with the '#' char followed by numbers (without any space in between).
2 - A space after the numbered index
3 - The text you want to use as a string. You can also put paragraph marks on the string (multiline)
    and RosAsm will automatically adjust the inputed data for you when you press the Ok button

Ex:

#124 This is my string
#240 Ok, i understood how it works.
#300 This is a multiline string
Followed by a paragraph
and another one :) 
#301 Hi, i´m continuing a new line :) ", 0]

[Sz_BadStringError: B$ 0 #1024]

; Return TRUE on sucess, FALSE on error
Proc CleanStrings:
    Arguments @Adressee, @CtlId
    Local @StringsEditHandle, @LenOfStringsText, @MemFile, @TempoStringsTextPtr, @ReturnValue, @pErrString
    Uses ecx, edx, esi

    mov D@ReturnValue &TRUE

    call 'User32.GetDlgItem' D@Adressee, D@CtlId
    mov D@StringsEditHandle eax
    call 'User32.SendMessageA' D@StringsEditHandle, &WM_GETTEXTLENGTH, 0, 0
    On eax = 0, ExitP
    mov D@LenOfStringsText eax
    mov ecx eax | inc ecx

    mov D@MemFile 0 | lea eax D@MemFile
    call 'RosMem.VMemAlloc' eax, ecx
    mov D@TempoStringsTextPtr eax

    call 'User32.SendMessageA' D@StringsEditHandle, &WM_GETTEXT, D@LenOfStringsText, D@TempoStringsTextPtr
    mov ecx eax
    If eax = 0
        call 'USER32.MessageBoxA' D$hwnd, Sz_EmptyStringID, ErrorMessageTitle, &MB_ICONWARNING__&MB_SYSTEMMODAL
        call 'User32.SendMessageA' D@StringsEditHandle, &WM_SETTEXT, 0, 0
        call 'RosMem.VMemFree' D@TempoStringsTextPtr
        xor eax eax
        ExitP
    End_If

  ; Clean ending bad chars:
    mov esi D@TempoStringsTextPtr | add esi D@LenOfStringsText | mov B$esi+1 0
    Do
        dec esi
        If B$esi = CR
            mov B$esi 0
        Else_If B$esi = LF
            mov B$esi 0
        End_If
    Loop_Until B$esi <> 0

    ; Clean bad first chars too:
    mov esi D@TempoStringsTextPtr
    xor eax eax ; eax is saved as a error Flag
    .Do
         ; We are checking if the 1st lines does not starts with pararaphs, line feeds, carriage returns, spaces or tabs
        .If W$esi = CRLF
            add esi 2
        .Else_If_Or B$esi = CR, B$esi = LF, B$esi = ' ', B$esi = 09
            inc esi
        .Else_If B$esi = '#' ; Now that we found our 1stpossible String ID, let´ check to see if it is ok.
            mov ecx esi
            inc esi ; Bypass '#' and start seeing if the next bytes are all digits or it have ssomething weird in between.
            Do
                If_And B$esi >= '0', B$esi <= '9' ; check to see if we are dealing with numbered index
                    inc esi
                Else_If_And B$esi = ' ', B$esi-1 >= '0', B$esi-1 <= '9' ; Ok, previous chars are all digits followd by a space. This is a true index
                    mov eax &TRUE
                    jmp L1>
                Else
                    ; A weird char was found or we didn´t found any digits at the start of the line, error flag (in eax)
                    ; is already settled to false and we can now jmp over the loop and do the error message
                    jmp L1>
                End_If

            Loop_Until B$esi = 0
        .Else
            jmp L1>
        .End_If
    .Loop_Until B$esi = 0

L1:
    .If eax = &FALSE
        ; When we find an error we need to get the line where it happened and place it onto a messagebox
        mov ecx esi
        mov D@pErrString esi
        xor eax eax
        Do
            On eax = 20, jmp L1> ; Allow a maximum of 20 chars of the user inputed line that contains the error
            If_Or B$ecx = CR, B$ecx = LF
                jmp L1>
            End_If
            inc eax
            inc ecx
        Loop_Until B$ecx = 0
        L1:
        movzx edx B$ecx |  mov B$ecx 0
        C_call 'FastCRT.FormatStr' Sz_BadStringError, Sz_BadStringID, D@pErrString
        mov eax edx | mov B$ecx al ; restore modified byte
        call 'USER32.MessageBoxA' D$hwnd, Sz_BadStringError, ErrorMessageTitle, &MB_ICONWARNING__&MB_SYSTEMMODAL
        mov D@ReturnValue &FALSE
    .Else
        mov D@TempoStringsTextPtr ecx
    .End_If

    call 'User32.SendMessageA' D@StringsEditHandle, &WM_SETTEXT, 0, D@TempoStringsTextPtr
    call 'RosMem.VMemFree' D@TempoStringsTextPtr
    mov eax D@ReturnValue

EndP

________________________________________________________________________________________________________________________________________________

Proc StringsProc:
    Arguments @Adressee, @Message, @wParam, @lParam
    Local @TmpStringList, @hStringList

    pushad

    ...If D@Message = &WM_INITDIALOG

        lea eax D@hStringList
        call SetupStringsRichEdit D@Adressee, IDC_EDIT_STRINGS, eax
        call InitStringsList D@hStringList, D$StringsList

        If D$WhatRsrcControlsCommand = RSRC_DELETE_VALUE
            mov eax {B$ "Strings Delete", 0}
            call 'USER32.SetWindowTextA' D@Adressee, eax
            call 'User32.SetDlgItemTextA' D@Adressee, &IDOK, {B$ "Delete", 0}
            call 'USER32.SendMessageA' D@hStringList, &EM_SETREADONLY , &TRUE, 0

        Else_If D$WhatRsrcControlsCommand = RSRC_SAVE_VALUE
            mov eax {B$ "String Save to Disk", 0}
            call 'USER32.SetWindowTextA' D@Adressee, eax
            call 'User32.SetDlgItemTextA' D@Adressee, &IDOK, {B$ "Save", 0}
            call 'USER32.SendMessageA' D@hStringList, &EM_SETREADONLY , &TRUE, 0
        Else
            mov eax {B$ "String View", 0}
            call 'USER32.SetWindowTextA' D@Adressee, eax
            call 'User32.SetDlgItemTextA' D@Adressee, &IDOK, {B$ "Ok", 0}
            call 'USER32.SendMessageA' D@hStringList, &EM_SETREADONLY , &FALSE, 0
        End_If

        call 'USER32.SetClassLongA' D@Adressee &GCL_HICON D$wc.hIcon

    ...Else_If D@Message = &WM_COMMAND

        ..If D@wParam = &IDCANCEL

            call 'User32.EndDialog' D@Adressee, 0

        ..Else_If D@wParam = IDC_STRING_HELP

            call Help D$hwnd, CfgData.B_U_AsmName, StringsHelp, ContextHlpMessage

        ..Else_If D@wParam = &IDOK
            .If D$WhatRsrcControlsCommand = RSRC_DELETE_VALUE
                call 'USER32.MessageBoxA' D@Adressee, {B$ 'Delete this String Resource ?', 0}, {B$ 'Warning !', 0}, &MB_ICONQUESTION+&MB_YESNO+&MB_SYSTEMMODAL
                If eax = &IDYES
                    call fullReleaseOneResourceMemory StringsList, StringsListPtr
                    call 'User32.EndDialog' D@Adressee, 0
                End_If
            .Else_If D$WhatRsrcControlsCommand = RSRC_SAVE_VALUE
                call 'USER32.MessageBoxA' D@Adressee, {B$ 'Save this String Resource to disk ?', 0}, {B$ 'Warning !', 0}, &MB_ICONQUESTION+&MB_YESNO+&MB_SYSTEMMODAL
                If eax = &IDYES
                    call ExportStringResource D@Adressee, IDC_EDIT_STRINGS
                    call 'User32.EndDialog' D@Adressee, 0
                End_If
            .Else
                call ViewAndEditRsrcStrings D@Adressee, IDC_EDIT_STRINGS, StringsList, StringsListPtr
            .End_If

        ..End_If

    ...Else_If D@Message = &WM_CTLCOLOREDIT

        popad | xor eax eax | ExitP

    ...Else
        popad | mov eax &FALSE | ExitP
    ...End_If
    popad | mov eax &TRUE

EndP
________________________________________________________________________________________________________________________________________________

[Sz_SaveStringsFileFilters: B$ 'RosAsm String Format (*.txt)', 0 '*.txt', 0
                            B$ 'RosAsm RTF String Format (*.rtf)', 0 '*.rtf', 0
                            B$ 'Masm Resource Script (*.rc)', 0 '*.rc', 0, 0]

Proc ExportStringResource:
    Arguments @Adressee, @CtlId
    Local @hREdit, @StringSize, @FilterIndex
    Uses ecx, edx

    lea eax D@FilterIndex | mov D$eax 0
    call 'FastCRT.SaveAsFile' D@Adressee, OtherSaveFilter, {B$ "Choose a file to save", 0}, Sz_SaveStringsFileFilters, eax
    On eax = 0, ExitP

    call 'user32.GetDlgItem' D@Adressee, D@CtlId
    mov D@hREdit eax
    call 'User32.SendMessageA' eax, &WM_GETTEXTLENGTH, 0, 0
    mov D@StringSize eax

    .If D@FilterIndex = 1
        call RTFFileWrite D@hREdit, OtherSaveFilter, RTF_EXPORT_TYPE_TXT, EditStreamWrite
    .Else_If D@FilterIndex = 2
        call RTFFileWrite D@hREdit, OtherSaveFilter, RTF_EXPORT_TYPE_RTF, EditStreamWrite
    .Else;_If D@FilterIndex = 3
        call RsrcWriteMasmStringScript D@hREdit, OtherSaveFilter, D@StringSize
    .End_If

EndP
________________________________________________________________________________________________________________________________________________

; https://docs.microsoft.com/en-us/windows/win32/menurc/language-statement

[Sz_RsrcStringMasmHeaderStart: B$ "#include ", '"', "\masm32\include\resource.h", '"', "

STRINGTABLE MOVEABLE IMPURE LOADONCALL DISCARDABLE
LANGUAGE 0, 0
BEGIN
", 0]

[Sz_RsrcStringMasmHeaderEnd: B$ "END", 0]

Proc RsrcWriteMasmStringScript:
    Arguments @hEditCtrl, @lpszFileName, @StringSize
    Local @TmpMem, @TmpInputPtr, @TmpOutputPtr
    Uses ecx, edx, esi, edi

;    call 'User32.GetDlgItem' D@Adressee, D@CtlId | mov D@hEditCtrl eax
;    call 'User32.SendMessageA' D@hEditCtrl, &WM_GETTEXTLENGTH, 0, 0
    mov eax D@StringSize
    inc eax | mov D@StringSize eax

    mov D@TmpMem 0 | lea ecx D@TmpMem
    call 'RosMem.VMemAlloc' ecx, eax
    mov D@TmpInputPtr eax
    mov esi eax

    call 'USER32.SendMessageA' D@hEditCtrl, &EM_GETSELTEXT, 0, esi ; Get the text. Using EM_GETSELTEXT if the text is huge (bigger then 64k)
    add eax esi | On B$eax-1 = CR, mov B$eax-1 0

    ; now create the output buffer
    mov eax D@StringSize | shl eax 1
    mov D@TmpMem 0 | lea ecx D@TmpMem
    call 'RosMem.VMemAlloc' ecx, eax
    mov D@TmpOutputPtr eax
    mov edi eax

    C_call 'FastCRT.FormatStr' edi, {B$ "%s", 0}, Sz_RsrcStringMasmHeaderStart
    add edi eax

    ..Do
        ...If B$esi = '#'
            mov D$edi '    ' | add edi 4
            inc esi
            ; copy the id number
            Do | movsb | Loop_Until B$esi = ' '
            inc esi ; bypass space after the digits
            mov D$edi ',   ' | mov W$edi+4 ' "' | add edi 6
            .Do
                ..If_And B$esi = '#', B$esi-1 = CR
                    call IsRsrcStringId esi
                    .If eax = &TRUE
                        If W$edi-2 = '\n'
                            sub edi 2 | mov W$edi 0
                        End_If
                        mov B$edi '"' | inc edi | mov W$edi CRLF | add edi 2
                        jmp L1>>
                    .Else
                        movsb
                    .End_If
                ..Else_If_And B$esi = CR, B$esi+1 = '#'
                    mov eax esi | inc eax
                    ;inc esi
                    call IsRsrcStringId eax
                    .If eax = &TRUE
                        inc esi
                        If W$edi-2 = '\n'
                            sub edi 2 | mov W$edi 0
                        End_If
                        mov B$edi '"' | inc edi | mov W$edi CRLF | add edi 2
                        jmp L1>
                    .Else
                        mov W$edi '\n' | add edi 2
                        inc esi
                        movsb
                    .End_If

                ..Else_If B$esi = CR
                    mov W$edi '\n' | add edi 2
                    inc esi
                ..Else
                    movsb
                ..End_If

            .Loop_Until B$esi = 0
            L1:
        ...Else
            movsb
        ...End_If
    ..Loop_Until B$esi = 0
    mov B$edi '"' | inc edi
    mov W$edi CRLF | add edi 2

    C_call 'FastCRT.FormatStr' edi, {B$ "%s", 0}, Sz_RsrcStringMasmHeaderEnd
    add edi eax


    mov B$edi 0
    mov ecx edi | sub ecx D@TmpOutputPtr
    call 'FastCRT.FileCreate' D@lpszFileName, D@TmpOutputPtr, ecx

    call 'RosMem.VMemFree' D@TmpOutputPtr
    call 'RosMem.VMemFree' D@TmpInputPtr

EndP

Proc IsRsrcStringId:
    Arguments @Input
    Uses esi

    mov esi D@Input
    inc esi
    xor eax eax

    Do
        If_Or B$esi < '0', B$esi > '9'
            ExitP
        End_If
        inc esi
    Loop_Until B$esi = ' '

    mov eax &TRUE

EndP
________________________________________________________________________________________________________________________________________________

[RTF_EXPORT_TYPE_TXT 2]
[RTF_EXPORT_TYPE_RTF 1]
; https://stackoverflow.com/questions/15655953/how-to-get-text-with-rtf-format-from-rich-edit-win-api
Proc RTFFileWrite:
    Arguments @hEditCtrl, @lpszFileName, @ExportType, @pfnCallback
    Local @hFile, @BytesRead
    Structure @EDITSTREAM 12, @EDITSTREAM.dwCookieDis 0,  @EDITSTREAM.dwErrorDis 4,  @EDITSTREAM.pfnCallbackDis 8
    Uses ecx, edx

    call 'KERNEL32.CreateFileA' D@lpszFileName, &GENERIC_WRITE,
                                &FILE_SHARE_READ__&FILE_SHARE_WRITE, &NULL, &CREATE_ALWAYS,
                                &FILE_ATTRIBUTE_NORMAL, &NULL

    ..If eax = &INVALID_HANDLE_VALUE
        call 'USER32.MessageBoxA' 0, {B$ "Unable to save: System mangling destination file", 0}, {'Warning !!!', 0},
                                  &MB_OK__&MB_ICONWARNING__&MB_SYSTEMMODAL
    ..Else
        mov D@hFile eax | mov D@EDITSTREAM.dwCookieDis eax
        mov D@EDITSTREAM.dwErrorDis 0
        mov eax D@pfnCallback | mov D@EDITSTREAM.pfnCallbackDis eax

        If D@ExportType = 1
            call 'USER32.SendMessageA' D@hEditCtrl, &EM_STREAMOUT, &SF_RTF, D@EDITSTREAM
        Else
            call 'USER32.SendMessageA' D@hEditCtrl, &EM_STREAMOUT, &SF_TEXT, D@EDITSTREAM
        End_If
        call 'USER32.SendMessageA' D@hEditCtrl, &EM_SETMODIFY, &FALSE, 0
        call 'kernel32.CloseHandle' D@hFile
    ..End_If

EndP
________________________________________________________________________________________________________________________________________________

; guga http://www.vbforums.com/showthread.php?673751-richtextbox-background-color-question&p=4140555&viewfull=1
; http://www.codeguru.com/cpp/w-p/clipboard/article.php/c3001/RTF-streaming-and-the-clipboard.htm
; https://stackoverflow.com/questions/15655953/how-to-get-text-with-rtf-format-from-rich-edit-win-api

Proc EditStreamWrite:
    Arguments @hFile, @OutPut, @OutPutSize, @BytesRead
    Local @NumberOfBytesWritten
    Uses ecx, edx

    lea eax D@NumberOfBytesWritten
    call 'KERNEL32.WriteFile' D@hFile, D@OutPut, D@OutPutSize, eax, 0
    If eax = 0
        ; handle errors
        mov eax 1
    Else
        ; file completelly read
        mov eax D@BytesRead
        mov ecx D@NumberOfBytesWritten
        mov D$eax ecx
        xor eax eax
    End_If

EndP
________________________________________________________________________________________________________________________________________________

Proc ViewAndEditRsrcStrings:
    Arguments @Adressee, @CtlId, @pRsrcList, @pRsrcListPtr
    Local @TmpStringList

    call CleanStrings D@Adressee, D@CtlId
    ..If eax = &TRUE
        ; delete old loaded or created Stringslist
        call fullReleaseOneResourceMemory D@pRsrcList, D@pRsrcListPtr;StringsList, StringsListPtr
        call StoreStringsList D@Adressee, D@CtlId
        .If eax <> &FALSE
            mov D@TmpStringList eax
            mov ecx D$eax+TmpStringListArray.CountDis
            add eax TmpStringListArray.DataDis
            call 'FastCRT.qsort' eax, ecx, Size_Of_TmpString_Rsrc_Data, ReorderStringsList
            call IsRsrcStringDuplicated D@TmpStringList
            If eax <> &TRUE
                ; encode the strings list data and create the rsrc stringslist
                call Group16Strings D@TmpStringList, D@pRsrcList, D@pRsrcListPtr;StringsList, StringsListPtr
            End_If
            ;  release the temporary string list allocated at StoreStringsList
            call 'RosMem.VMemFree' D@TmpStringList
            ;call 'User32.DestroyWindow' D@Adressee
            call 'User32.EndDialog' D@Adressee, 0
        .End_If
    ..End_If

EndP
________________________________________________________________________________________________________________________________________________

; Check to see if the strings ID contains duplications
; If they do have dupplicated Ids, return true after warning the user
; If they don't have, return false and proceed to organize the strings to groups of 16 words

[Sz_DuplicatedStrId: B$ "You inserted a Duplicated String Id:

#%d %s (...)
#%d %s (...)

String resources are unique values and starts always with a numbered index
preceeded by a '#' char followed by at least one space
before the actual string.

Strings works like this:

1 - Each index starts always with the '#' char followed by numbers (without any space in between).
2 - A space after the numbered index
3 - The text you want to use as a string. You can also put paragraph marks on the string (multiline)
    and RosAsm will automatically adjust the inputed data for you when you press the Ok button

Ex:

#124 This is my string
#240 Ok, i understood how it works.
#300 This is a multiline string
Followed by a paragraph
and another one :) 
#301 Hi, i´m continuing a new line :) ", 0]

[Sz_StringTmpErr1: B$ 0 #20]
[Sz_StringTmpErr2: B$ 0 #20]

Proc IsRsrcStringDuplicated:
    Arguments @pTmpStringList
    Local @PrevPos, @IdError
    Uses esi, ecx, edi

    mov esi D@pTmpStringList
    mov ecx D$esi+TmpStringListArray.CountDis
    add esi TmpStringListArray.DataDis

    mov D@PrevPos esi
    mov eax D$esi+TmpString_Rsrc_Data.IdDis ; Save 1st Id in eax (eax will be used to store previous ids)
    add esi Size_Of_TmpString_Rsrc_Data ; Points to the next record
    dec ecx
    ...If ecx <> 0
        .Do
            .If D$esi+TmpString_Rsrc_Data.IdDis = eax

                mov D@IdError eax
                mov ecx D@PrevPos
                mov edi Sz_StringTmpErr2 | call 'RosMem.FastMemcpy' edi, D$ecx+TmpString_Rsrc_Data.PtrDis, 20 | mov B$edi+19 0
                Do
                    If_Or B$edi = CR, B$edi = LF
                        mov B$edi 0 | jmp L1>
                    End_If
                    inc edi
                Loop_Until B$edi = 0
                L1:

                mov edi Sz_StringTmpErr1 | call 'RosMem.FastMemcpy' edi, D$esi+TmpString_Rsrc_Data.PtrDis, 20 | mov B$edi+19 0
                Do
                    If_Or B$edi = CR, B$edi = LF
                        mov B$edi 0 | jmp L1>
                    End_If
                    inc edi
                Loop_Until B$edi = 0
                L1:

                C_call 'FastCRT.FormatStr' Sz_BadStringError, Sz_DuplicatedStrId, D@IdError, Sz_StringTmpErr1, D@IdError, Sz_StringTmpErr2
                call 'USER32.MessageBoxA' D$hwnd, Sz_BadStringError, ErrorMessageTitle, &MB_ICONWARNING__&MB_SYSTEMMODAL
                mov eax &TRUE
                ExitP
            .End_If
            mov D@PrevPos esi
            mov eax D$esi+TmpString_Rsrc_Data.IdDis ; Save previous Id record
            add esi Size_Of_TmpString_Rsrc_Data ; Points to the next Id record
            dec ecx
        .Loop_Until ecx = 0
        xor eax eax ;  No duplications found
    ...Else
        xor eax eax ; Only 1 record found. No duplications here.
    ...End_If

EndP

________________________________________________________________________________________________________________________________________________

; A string list was already created or loaded. Convert their Contents to String to be showed on the editbox
Proc InitStringsList:
    Arguments @hEditCtl, @pRsrcList
    Local @RsrcCount, @MemFile, @TmpAsciiString, @CurrentId
    Uses ecx, edx, esi, edi, ebx

    mov esi D@pRsrcList
    On esi = 0, ExitP
    mov eax D$esi+CustomListArray.CountDis
    mov D@RsrcCount eax
    On eax = 0, ExitP

    ; Count the total size of our sring
    mov ecx eax
    xor ebx ebx
    xor edx edx
    mov edi esi | add edi CustomListArray.DataDis
    Do
        add ebx D$edi+RosAsm_Rsrc_Data.SizeDis
        add edi Size_Of_RosAsm_Rsrc_Data
        dec ecx
    Loop_Until ecx = 0
    shl ebx 1

    ; https://stackoverflow.com/questions/60564533/how-to-read-string-table-resources-for-given-language-into-map
    ; decode the stringslist to be displayed
    mov D@MemFile 0 | lea eax D@MemFile
    call 'RosMem.VMemAlloc' eax, ebx
    mov D@TmpAsciiString eax
    mov edi eax
    add esi CustomListArray.DataDis
    .Do
        call GetRsrcString D$esi+RosAsm_Rsrc_Data.PtrDis, edi, D$esi+RosAsm_Rsrc_Data.IdDis
        mov edi eax
        add esi Size_Of_RosAsm_Rsrc_Data
        dec D@RsrcCount
    .Loop_Until D@RsrcCount = 0

    call 'User32.SendMessageA' D@hEditCtl, &WM_SETTEXT, 0, D@TmpAsciiString
    call 'RosMem.VMemFree' D@TmpAsciiString

EndP

_____________________________________________________________________________________________________
; http://www.csn.ul.ie/~caolan/publink/winresdump/winresdump/doc/resfmt.txt
; https://devblogs.microsoft.com/oldnewthing/20040130-00/?p=40813
; https://stackoverflow.com/questions/60564533/how-to-read-string-table-resources-for-given-language-into-map
; https://doxygen.reactos.org/df/d90/resources_8c_source.html#l00077
Proc GetRsrcString:
    Arguments @InputData, @Output, @SrcId ;, @Output, @DataLen
    Local @NameInt, @iCounter, @Src, @FileLen, @Id, @NewSize
    Uses esi, edi, ecx, edx

    mov eax D@SrcId | and eax 0FFFF | mov W@NameInt ax
    mov D@iCounter 0
    mov esi D@InputData
    mov edi D@Output
    xor eax eax

    .While eax < 16
        mov eax esi | movzx ecx W$eax | mov D@FileLen ecx
        add esi 2
        mov eax D@FileLen
        .If eax <> 0
            movzx eax W@NameInt | sub eax 1 | shl eax 4
            movzx ecx W@iCounter | add eax ecx | movzx eax ax | mov D@Id eax
            C_call 'FastCRT.FormatStr' edi, {'#%d ', 0}, eax
            add edi eax
            mov eax D@FileLen
            ;mov ecx esi | lea edx D$ecx+eax*2 | mov esi edx
            shl eax 1 | mov D@NewSize eax
            call 'ntdll.RtlUnicodeToMultiByteN' edi, D@FileLen, &NULL, esi, eax
            add esi D@NewSize
            add edi D@FileLen | mov W$edi CRLF | add edi 2
        .End_If
        inc D@iCounter
        mov eax D@iCounter
    .End_While

    mov eax edi

EndP
_____________________________________________________________________________________________________

[Sz_MaxStringsLimit: B$ "Sorry, you reached the maximum allowed limit of strings.

Windows allows a maximum of 65535 Strings on the resource section.

Consider removing some strings or put them on a external file to be loaded.
", 0]

; The temporary Structure is similar to StringList. So works similar to CustomListArray structure followed by a array of RosAsm_Rsrc structures

[TmpStringListArray.CountDis 0
 TmpStringListArray.DataDis 4]

[TmpString_Rsrc_Data.IdDis 0 ; Id of the resource corresponding to the text Id (Same as found in rc files and what is used in windows LoadString api for example)
                             ; Range = 0 to 65535
 TmpString_Rsrc_Data.PtrDis 4 ; Ptr in memory
 TmpString_Rsrc_Data.SizeDis 8 ; Size of the data
 TmpString_Rsrc_Data.RawIdGroupDis 12 ; The actual Id of the group where the string belongs to (NameId/Id of IMAGE_RESOURCE_DIRECTORY_ENTRY structure).
                                      ; The range is always from 1 to 4096
 TmpString_Rsrc_Data.RawPosDis 16] ; The Position of the string in the 16 words chunk. Range = 0 to 15

[Size_Of_TmpString_Rsrc_Data 20]

; If sucess, returns the address of the allocated TmpString structure array data. On Fail, returns False

; See Also RsrcCountStringGroup

Proc StoreStringsList:
    Arguments @Adressee, @CtlId
    Local @StringsListHandle, @NumberOfStrings, @LenOfStringsText, @TmpMem, @TmpMemPtr, @IndexToStringsLines,
          @OneStringBuffer, @LineSize, @IDValue, @LastStringPos, @PreviousItemPos, @IndexCount
    Uses ecx, edx, esi, edi


    ; 1st we release the original String list
    ;call ReleaseOneResourceMemory2 StringsList, StringsListPtr
    ; Calculate the total number of lines on the edit control to we know how many strings we have
    call 'User32.GetDlgItem' D@Adressee, D@CtlId | mov D@StringsListHandle eax
    call 'User32.SendMessageA' D@StringsListHandle, &EM_GETLINECOUNT, 0, 0
    mov D@NumberOfStrings eax

    ; The maximum allowed limit of strings are 65535
    If eax > MAXSTRINGS
        call 'USER32.MessageBoxA' D$hwnd, Sz_MaxStringsLimit, ErrorMessageTitle, &MB_SYSTEMMODAL
        xor eax eax | ExitP
    End_If

    ; Get the total length of the edit control
    call 'User32.SendMessageA' D@StringsListHandle, &WM_GETTEXTLENGTH, 0, 0
    inc eax | shl eax 1 | mov D@LenOfStringsText eax ; Doubling the size only to add alignment if needed or replace LineFeeds (LF) with full paragraphs (CRLF)

    ; calculate the total size of our structure plus the string buffer len
    mov eax D@NumberOfStrings | imul eax Size_Of_TmpString_Rsrc_Data | add eax TmpStringListArray.DataDis
    Align_On 4 eax | mov D@LastStringPos eax
    add eax D@LenOfStringsText
    mov ecx D@NumberOfStrings | shl ecx 3; for security
    add eax ecx

    mov D@TmpMem 0 | lea ecx D@TmpMem
    call 'RosMem.VMemAlloc' ecx, eax
    mov D@TmpMemPtr eax
    mov edi eax

    add D@LastStringPos eax

    ; create a buffer to hold the line. Maximum  allowed chars are 65535
    mov D@TmpMem 0 | lea ecx D@TmpMem
    call 'RosMem.VMemAlloc' ecx, 65535
    mov D@OneStringBuffer eax


    mov eax D@NumberOfStrings | mov D$edi+TmpStringListArray.CountDis eax
    add edi TmpStringListArray.DataDis

    mov D@PreviousItemPos edi

    mov D@IndexToStringsLines 0
    mov D@IndexCount 0
    .Do
        ; get the string at current line. It doesn´t matter if you insert empty (space) chars at the beggining of a line.
        ; It will always bypass it.
        mov esi D@OneStringBuffer, W$esi 65535 ; 00__1111__1111_1111 Max of 4095 strings of Id
        call 'User32.SendMessageA' D@StringsListHandle, &EM_GETLINE, D@IndexToStringsLines, esi
        mov D@LineSize eax
        mov B$esi+eax 0
        ..If B$esi = '#' ; Possible new line found
            lea eax D@IDValue
            call IsItStringNewLine esi, D@LineSize, eax
            .If eax <> 0
                ; An Id must be a number in betwen 0 and 65535
                If D@IDValue > 65535
                    call InvalidRsrcStringId eax, D@IDValue
                    call 'RosMem.VMemFree' D@OneStringBuffer
                    xor eax eax
                    ExitP
                End_If

                inc D@IndexCount
                mov ecx D@IDValue | mov D$edi+TmpString_Rsrc_Data.IdDis ecx
                mov ecx D@LastStringPos
                inc ecx ; make sure it will always starts after the end of previous string that may not end with 0
                Align_On 4 ecx
                mov D$edi+TmpString_Rsrc_Data.PtrDis ecx
                mov esi eax
                ; get the Raw Id and Position.
                ; Ex: 3627 (String Id) =   00__0000_1110__0010_1011 =  00__0000_1110__0010 (Raw id:  Need to add 1 to the result) 00_1011 (Raw Position)
                ; The position of the string inside each 16 block in rsrc is found in the 1st 4 bits (The lowest ones)
                mov edx D@IDValue | movzx eax dl | and eax 0F | mov D$edi+TmpString_Rsrc_Data.RawPosDis eax
                ; The Raw Id is found on the upper 12 bits (plus 1).
                shr edx 4 | inc edx | mov D$edi+TmpString_Rsrc_Data.RawIdGroupDis edx
            .Else
                mov edi D@PreviousItemPos
                mov ecx D@LastStringPos
            .End_If
        ..Else
            mov edi D@PreviousItemPos
            mov ecx D@LastStringPos
        ..End_If

        call 'FastCRT.StrCpyEx' ecx, esi
        add ecx eax
        mov D@LastStringPos ecx
        mov D@PreviousItemPos edi
        add edi Size_Of_TmpString_Rsrc_Data

        inc D@IndexToStringsLines
        dec D@NumberOfStrings
    .Loop_Until D@NumberOfStrings = 0

    mov edi D@TmpMemPtr
    mov eax D@IndexCount
    mov D$edi+TmpStringListArray.CountDis eax

    call 'RosMem.VMemFree' D@OneStringBuffer
    mov eax D@TmpMemPtr

EndP
________________________________________________________________________________________________________________________________________________


[Sz_InvalidStrId: B$ "You inserted a Invalid String Id.

String Ids are numbered from 0 to 65535.

The following inputed Id number is out of the allowed range:

#%d %s (...)

String resources are unique values and starts always with a numbered index
preceeded by a '#' char followed by at least one space
before the actual string.

Strings works like this:

1 - Each index starts always with the '#' char followed by numbers (without any space in between).
2 - A space after the numbered index
3 - The text you want to use as a string. You can also put paragraph marks on the string (multiline)
    and RosAsm will automatically adjust the inputed data for you when you press the Ok button

Ex:

#124 This is my string
#240 Ok, i understood how it works.
#300 This is a multiline string
Followed by a paragraph
and another one :) 
#301 Hi, i´m continuing a new line :) ", 0]

Proc InvalidRsrcStringId:
    Arguments @Input, @IDValue
    Structure @SzTmpStringErr 20, @SzTmpDataErr1Dis 0
    Uses ecx, edx, edi

    mov edi D@SzTmpStringErr | call 'RosMem.FastMemcpy' edi, D@Input, 20 | mov B$edi+19 0
    Do
        If_Or B$edi = CR, B$edi = LF
            mov B$edi 0 | jmp L1>
        End_If
        inc edi
    Loop_Until B$edi = 0
    L1:

    C_call 'FastCRT.FormatStr' Sz_BadStringError, Sz_InvalidStrId, D@IDValue, D@SzTmpStringErr
    call 'USER32.MessageBoxA' D$hwnd, Sz_BadStringError, ErrorMessageTitle, &MB_ICONWARNING__&MB_SYSTEMMODAL

EndP
________________________________________________________________________________________________________________________________________________

Proc IsItStringNewLine:
    Arguments @Input, @StringLenght, @OutputVal
    Local @StrStart
    Uses ecx, edi

    mov edi D@Input
    mov ecx D@StringLenght
    inc edi ; Bypass 1st '#'
    If_Or B$edi < '0' , B$edi > '9'; Not a true index
        xor eax eax
        ExitP
    End_If
    mov D@StrStart edi

    .Do
        .If_And B$edi >= '0' , B$edi <= '9'; Possible new line found
        .Else_if B$edi = ' ' ; found the space delimiter for index data
            mov B$edi 0
            jmp L1>
        .Else
            mov eax &FALSE ; This is not an true index
            ExitP
        .End_If
        inc edi
        dec ecx
    .Loop_Until ecx = 0
    xor eax eax | ExitP
L1:
    ; convert the ascii to dword
    call 'FastCRT.atodw' D@StrStart
    mov ecx D@OutputVal | mov D$ecx eax
    mov eax edi
    inc eax ; Bypass the null terminated byte we settled

EndP
________________________________________________________________________________________________________________________________________________

Proc ReorderStringsList:
    Arguments @PreviousElement, @NextElement
    Local @PreviousType, @NextType, @Return
    Uses ecx

    mov ecx D@NextElement | mov eax D$ecx+TmpString_Rsrc_Data.IdDis | mov D@NextType eax
    mov ecx D@PreviousElement | mov eax D$ecx+TmpString_Rsrc_Data.IdDis | mov D@PreviousType eax

    mov D@Return SORT_ORDER_EQUAL ; Assume 1st if they are equal
    mov eax D@PreviousType
;;
    ; When the previous or next Element are 0, we will place it at the bottom of the list
    ; Since there´s no memory location starting with 0-1, i set this as a flag, in order
    ; to it guaranteed it will be placed at the bottom.
    If eax = 0
        mov eax 0-1
    End_If
    If D@NextType = 0
        mov D@NextType 0-1
    End_if
;;
    .If eax < D@NextType ; If previous type is smaller then next type sort ascending
        mov D@Return SORT_ORDER_ASCENDING
    .Else_if eax > D@NextType ; If previous type is bigger then next type sort descending
        mov D@Return SORT_ORDER_DESCENDING
    .End_If
    mov eax D@Return

EndP

________________________________________________________________________________________________________________________________________________

; Resource tree IDs are not user defined IDs. They are ((User_ID shr 4) +1) and attached
; Resource Pointers point to groups of 16 Stings. Writes the ID high bits:

;[StoreStringID | push eax | shr eax 4 | inc eax | mov D$GroupStringsID eax | pop eax]

;[OneStringBuffer: D$ 0]
; See https://titanwolf.org/Network/Articles/Article?AID=557d9a19-e07c-4eff-95cd-73306336fbf2#gsc.tab=0
; https://sourceware.org/legacy-ml/binutils/2007-05/msg00314/windint.h
; https://titanwolf.org/Network/Articles/Article?AID=557d9a19-e07c-4eff-95cd-73306336fbf2#gsc.tab=0
; http://www.csn.ul.ie/~caolan/publink/winresdump/winresdump/doc/resfmt.txt
; https://source.surroindustries.com/Cycle0/Foster/-/blob/51ad9f48c7d7e90792293e2312263b07b68bad77/Fedora/x86_64/surro-iso/build/binutils-2.29/binutils/resbin.c
; https://sourceware.org/legacy-ml/binutils/
; https://www.gnu.org/software/software.html#getgnu
; https://sourceware.org/pub/binutils/releases/?C=M;O=D

Proc Group16Strings:
    Arguments @InputTmpList, @OutputList, @OutputListEnd
    Local @iCount, @UniqueGroupCount, @TotalStringSize, @TmpMem, @NewStringBuffer,
          @TmpListEnd, @GrpCount, @FinalBuffer, @FinalSizeStruct, @MaxStringLen,
          @EncodedBuffer
    Uses esi, edi, ecx, edx

    ; Clean ending wrid chars (CR, LF),convert multiline CR with muliline LF and set the size of each string
    lea ecx D@MaxStringLen
    lea eax D@TotalStringSize | mov D$eax 0
    call FixRsrcStringSize D@InputTmpList, eax, ecx
    mov D@UniqueGroupCount eax

    ; create the new buffer
    mov eax D@UniqueGroupCount | imul eax Size_Of_RosAsm_Rsrc_Data | add eax CustomListArray.DataDis | mov edx eax | mov D@FinalSizeStruct eax

    mov D@TmpMem 0 | lea ecx D@TmpMem
    call 'RosMem.VMemAlloc' ecx, eax
    mov D@NewStringBuffer eax
    mov edi D@OutputList | mov D$edi eax
    add edx eax | mov ecx D@OutputListEnd | mov D$ecx edx

    mov edi eax ; Points to the start of StringsList
    mov eax D@UniqueGroupCount | mov D$edi+CustomListArray.CountDis eax
    imul eax Size_Of_RosAsm_Rsrc_Data
    add edi CustomListArray.DataDis; start of array stringlist struct to be filled
    add eax edi ; Points to the start of the True String Data

    mov esi D@InputTmpList
    mov ecx D$esi+TmpStringListArray.CountDis | imul ecx Size_Of_TmpString_Rsrc_Data
    add esi TmpStringListArray.DataDis ; start of tmplist
    add ecx esi | mov D@TmpListEnd ecx; end of tmplist

    ; Now we can start parsing the data from the temp buffer to the StringsList structure

    ..Do

        call HowManyIsolatedgroups esi, D@TmpListEnd
        mov D@GrpCount eax
        call GetChunckSize esi, D@GrpCount
        mov D@EncodedBuffer eax
        mov ecx esi
        mov eax D@GrpCount | imul eax Size_Of_TmpString_Rsrc_Data | add esi eax
        call FillStringListFromTmpStringList ecx, edi, D@GrpCount, D@EncodedBuffer
        add edi Size_Of_RosAsm_Rsrc_Data

        dec D@UniqueGroupCount
    ..Loop_Until D@UniqueGroupCount = 0

EndP


Proc HowManyIsolatedgroups:
    Arguments @pInputTmpArrayStart, @TmpArrayEnd
    Local @GroupIdCounter
    Uses esi, ebx

    mov esi D@pInputTmpArrayStart
    mov eax 1 ; we have at least 1 item per group id
    add esi Size_Of_TmpString_Rsrc_Data
    .Do
        mov ebx D$esi+(TmpString_Rsrc_Data.RawIdGroupDis-Size_Of_TmpString_Rsrc_Data)
        If ebx = D$esi+TmpString_Rsrc_Data.RawIdGroupDis
            inc eax
        Else
            ExitP
        End_If

        add esi Size_Of_TmpString_Rsrc_Data
    .Loop_Until esi >= D@TmpArrayEnd

EndP

;;
    InputTmpList - The Start of the Temporary Sring list
    OutupStringLst - Output of the start of the stringslist structure
    pOuputStringData - Pointer to the actual string data on the stringslist structure
    ItemCount - the maximum itens ber chunk
;;

Proc FillStringListFromTmpStringList:
    Arguments @InputTmpList, @OutupStringLst, @MaxItemCount, @pEncodedBuffer
    Local @PTmpAnsiString, @BytestoWrite, @OriginalLenght, @iCount
    Uses esi, edi, ebx, ecx, edx

    mov esi D@InputTmpList
    mov edi D@OutupStringLst
    mov eax D$esi+TmpString_Rsrc_Data.RawIdGroupDis | mov D$edi+RosAsm_Rsrc_Data.IdDis eax
    mov ebx D@pEncodedBuffer ; Pointer to the actual data that will hold the data of each structure chunk
    mov D$edi+RosAsm_Rsrc_Data.PtrDis ebx

    mov D@iCount 0
    .Do
        lea eax D@PTmpAnsiString
        call GetTmpStringFromPos esi, eax, D@iCount, D@maxItemCount
        .If eax <> 0
            mov D@OriginalLenght eax
            mov W$ebx ax | add ebx 2

            lea eax D@BytestoWrite
            call 'ntdll.RtlMultiByteToUnicodeSize' eax, D@PTmpAnsiString, D@OriginalLenght
            call 'ntdll.RtlMultiByteToUnicodeN' ebx, D@BytestoWrite, &NULL, D@PTmpAnsiString, D@OriginalLenght
            add ebx D@BytestoWrite ; Null terminated word is excluded from the computation. Strigns here must not be aligned
        .Else
            mov W$ebx 0 | add ebx 2
        .End_If
        inc D@iCount
    .Loop_Until D@iCount >= 16

    ; and finally put it´s size
    mov eax ebx | sub eax D$edi+RosAsm_Rsrc_Data.PtrDis
    mov D$edi+RosAsm_Rsrc_Data.SizeDis eax
    mov eax ebx

EndP

; Retrieves the chunck size (Encoded size) and create the proper buffer to hold it

Proc GetChunckSize:
    Arguments @InputTmpList, @MaxItemCount
    Local @PTmpAnsiString, @BytestoWrite, @OriginalLenght, @iCount, @TmpMem
    Uses esi, ebx, ecx, edx

    mov esi D@InputTmpList
    xor ebx ebx
    mov D@iCount 0
    .Do
        lea eax D@PTmpAnsiString
        call GetTmpStringFromPos esi, eax, D@iCount, D@maxItemCount
        .If eax <> 0
            mov D@OriginalLenght eax
            add ebx 2
            lea eax D@BytestoWrite
            call 'ntdll.RtlMultiByteToUnicodeSize' eax, D@PTmpAnsiString, D@OriginalLenght
            add ebx D@BytestoWrite ; Null terminated word is excluded from the computation. Strigns here must not be aligned
        .Else
            add ebx 2
        .End_If
        inc D@iCount
    .Loop_Until D@iCount >= 16

    ; and finally put it´s size
    ;mov eax ebx

    mov D@TmpMem 0 | lea ecx D@TmpMem
    call 'RosMem.VMemAlloc' ecx, ebx


EndP

; On sucess return teh lenght of the Ansi String in the temporary String sructure and also copy the string to pOutBuffer
; On failure, return 0
Proc GetTmpStringFromPos:
    Arguments @InputStruct, @pOutBuffer, @PosToFind, @MaxCount
    Uses esi, edi, ecx, edx

    mov esi D@InputStruct
    mov edi D@pOutBuffer
    mov ecx D@MaxCount
    mov eax D@PosToFind
    Do
        mov edx D$esi+TmpString_Rsrc_Data.RawPosDis
        If eax = edx
            mov eax D$esi+TmpString_Rsrc_Data.PtrDis | mov D$edi eax
            mov eax D$esi+TmpString_Rsrc_Data.SizeDis
            ExitP
        End_If
        add esi Size_Of_TmpString_Rsrc_Data
        dec ecx
    Loop_Until ecx = 0

    xor eax eax

EndP

; Also return in eax the total amount of raw unique groups and also compute the total lenght of the unicode strings (in bytes)

Proc FixRsrcStringSize:
    Arguments @InputTmpList, @pTotalStringSize, @BiggerStrLenght
    Local @iCount, @GroupIdCounter, @Stringlenght, @MaxUniqueStringLen
    Uses esi, edi, ebx

    mov esi D@InputTmpList
    mov eax D$esi+TmpStringListArray.CountDis | mov D@iCount eax
    add esi TmpStringListArray.DataDis

    ; get 1st id of the 16 group array. This is the Id in string format, not the one that will be located in raw data
    mov D@GroupIdCounter 0
    mov D@Stringlenght 0
    mov D@MaxUniqueStringLen 0
    .Do
        mov edi D$esi+TmpString_Rsrc_Data.PtrDis
        mov ebx edi
        call 'FastCRT.StrLen' edi
        add edi eax
        .If_Or B$edi-1 = CR, B$edi-1 = LF
            Do
                dec edi
                If_Or B$edi = CR, B$edi = LF
                    dec eax
                    mov B$edi 0
                Else
                    jmp L1>
                End_If
            Loop_Until edi <= ebx
            L1:
        .End_If
        mov D$esi+TmpString_Rsrc_Data.SizeDis eax
        If eax > D@MaxUniqueStringLen ; store teh size of the bugger string
            mov D@MaxUniqueStringLen eax
        End_If
        add D@Stringlenght eax

        ; and also convert all CR with LF related to multiline, if existent
        Do
            If B$ebx = CR
                mov B$ebx LF
            End_If
            inc ebx
        Loop_Until B$ebx = 0

        add esi Size_Of_TmpString_Rsrc_Data

        ; count total amount of unique groups ids
        mov ebx D$esi+(TmpString_Rsrc_Data.RawIdGroupDis-Size_Of_TmpString_Rsrc_Data)
        If ebx <> D$esi+TmpString_Rsrc_Data.RawIdGroupDis
            inc D@GroupIdCounter
        End_If

        dec D@iCount
    .Loop_Until D@iCount = 0

    mov edi D@BiggerStrLenght | mov eax D@MaxUniqueStringLen | inc eax | Align_On 4 eax | shl eax 2 | mov D$edi eax
    ; we are dealing with Unicode, so double the size
    mov edi D@pTotalStringSize | mov eax D@Stringlenght | Align_On 4 eax
    shl eax 1 | mov D$edi eax
    mov eax D@GroupIdCounter ; and return the total amount of unique Id Groups

EndP

Proc RsrcCountStringGroup2:
    Arguments @InputTmpList
    Local @iCount, @RawId, @StringPos
    Uses esi, ecx

    ; 1st get the 1st string id in the temporary list
    mov esi D@InputTmpList
    mov eax D$esi+TmpStringListArray.CountDis | mov D@iCount eax
    add esi TmpStringListArray.DataDis

    .Do
        ; get 1st id of the 16 group array. This is the Id in string format, not the one that will be located in raw data
        mov ecx D$esi+TmpString_Rsrc_Data.IdDis
        ; or x = NameInt, y = Id, z = Counter(pos)
        ; x = 1 + (y-z)/16
        ; x = y/16 - z/16 + 1
        ; x = 1 + (y-z)/16. So, (y-z) must be a integer multiple of 16. K = (y-z)/16. 16*k = y-z, and y >= z
        ; divide Index by 16
        ;mov eax ecx
        movzx eax cl | and eax 0F;00__0000_0000__0000_1111;0FFFF;00__1111_1111__1111_0000;0FFFF
        ;xor eax (not 0-7);00__1111_1111__1111_1111__1111_1111__1111_0000
        ;movzx eax cl |
        mov D@StringPos eax
        shr ecx 4 | inc ecx | mov D@RawId ecx
;;
        mov eax ecx | shr eax 4 | shl eax 4
        If eax < ecx
            mov eax ecx ;  found correct id 120 00__0111_1000 00__0111  00_01000
                        ; 2000  00__0000_0111__1101_0000 00_0111__1101  00_0000
                        ; 2004  00__0000_0111__1101_0100 00__0000_0111__1101 00_0100
                        ; 1520  00__0000_0101__1111_0000 00__00 00_0101__1111
                        ; 3627  00__0000_1110__0010_1011  00__0000_1110__0010 00_1011
                        ; 58020 00__1110_0010__1010_0100  00__1110_0010__1010  00_0100
                        ; 65535 00__1111_1111__1111_1111  00__1111_1111__1111 00_1111
                        ; 65536 00__0000_0001__0000_0000__0000_0000  00__0000_0001__0000_0000__0000 00_0000
                        ; 00__0000_0000__0000_0000__0001 


                        ; 4000 = 00__0000_1111__1010_0000 + pos 1 = 00__0000_1111__1010_0000_0001 = 64001
                        ; 4001 = 00__0000_1111__1010_0001 + pos 1 = 00__0000_1111__1010_0001_0001 = 64017
                        ; 4000 = 00__0000_1111__1010_0000 + pos 8 = 00__0000_1111__1010_0000_1000 = 64008
                        ; 4001 = 00__0000_1111__1010_0001 + pos 8 = 00__0000_1111__1010_0001_1000 = 64024
        End_If
;;
        add esi Size_Of_TmpString_Rsrc_Data
        dec D@iCount
    .Loop_Until D@iCount = 0


EndP


























