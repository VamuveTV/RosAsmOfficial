TITLE BackTblFunctions
________________________________________________________________________________________________________________________

;;
    Functions related to back table

    SetBackTableMemory
    ClearBackTable
    StorePosInBackTable

    See also:
        BackClick
        ForwardClick

;;

____________________________________________________________________________________________

;;
    BackTable is used for moving back and forward in text after tree view or right clicks
    moves. It is an 8 bytes rotary table; this is to say that we use only lower byte of
    BackTablePtr to ajust moves inside table, like this:

    > mov ebx D$BackTablePtr | add (or sub) BL 4
    As memory given by win is page aligned, if Bl = 0, "sub bl 4" points to end of table.

    A complete review was made in the backtable fucntion. Now, instead a simple array of dwords,
    we use a structure containing the current pointer to the backable pos, the total amount of backtables
    used, and the array of backtable positions to store. Ex:

[BackTable:
 BackTable.Total: D$ 0 ; total amount of arrays pointers
 BackTable.CurrentPtr: D$ 0 ; Pointer to the current Backtable being used
 BackTable.MovingBack: D$ 0 ; A flag representing the current state. TRUE if we are moving back, FALSE, otherwise
 BackTable.Data1: D$ 0 ; Pointer to a address stored in he backtable
 BackTable.Data2: D$ 0 ; Pointer to a address stored in he backtable
 BackTable.Data3: D$ 0 ; Pointer to a address stored in he backtable
 ...
 BackTable.Data256: D$ 0] ; Pointer to a address stored in the backtable

;;

[BackTable: ?  BackTablePtr: ?]

[Size_Of_BackTable 256]

Proc SetBackTableMemory:
    Arguments @pBackTbl

    call 'RosMem.VMemAlloc' BackTable, (4*Size_Of_BackTable)
    move D$BackTablePtr D$BackTable

EndP

____________________________________________________________________________________________

; See comment for rotary BackTable at "SetBackTableMemory"

Proc ClearBackTable:
    Arguments @pBackTbl
    Uses eax

    mov eax D$BackTable
    mov D$BackTablePtr eax
    call 'RosMem.FastZeroMem' eax, Size_Of_BackTable

EndP
____________________________________________________________________________________________

; we cannot preserve ebx, it is being reused in BackClick
Proc StorePosInBackTable:
    Arguments @UpperLine
    ;Uses ebx

    mov ebx D$BackTablePtr, eax D@UpperLine
    mov D$ebx eax

    add bl 4 | mov D$ebx 0
    mov D$BackTablePtr ebx
    mov B$MovingBack &FALSE

EndP

____________________________________________________________________________________________

;;
    This function updates the backtable, setting the flags to move forward or backward

    ForwardClick
;;


Proc UpdateBackTable:
    Arguments @MoveFlag

    ; get current backtbl pointer
    mov eax D$BackTablePtr
    If D@MoveFlag = &TRUE
        add eax 4
        mov D$eax 0
        mov D$BackTablePtr eax
        mov D$MovingBack &FALSE
    Else
        sub eax 4
        mov D$eax 0
        mov D$BackTablePtr eax
        mov D$MovingBack &TRUE
    End_If

EndP











































































