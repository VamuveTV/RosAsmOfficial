TITLE Hyperlinks
____________________________________________________________________________________________________________________________________

;;
    Enable hyperlinks in the Main EditControl of RosAsm

        SetupHyperLink

    See:
        CreateEditWindow

;;
____________________________________________________________________________________________________________________________________

Proc SetupHyperLink:
    Arguments @hCtrl
    Uses ecx, edx

    ; Habilitar notificações de links e eventos de mouse (somente para RichEdit)
    call 'USER32.SendMessageA' D@hCtrl, &EM_SETEVENTMASK, 0, &ENM_LINK__&ENM_MOUSEEVENTS
    call 'USER32.SendMessageA' D@hCtrl, &EM_AUTOURLDETECT, &TRUE, 0
    ;call 'USER32.SendMessageA' D@hCtrl, &EM_GETCHARFORMAT, &SCF_DEFAULT, 0

EndP

____________________________________________________________________________________________________________________________________

;;
typedef struct _enlink
{
 NMHDR nmhdr;
 UINT msg;
 WPARAM wParam;
 LPARAM lParam;
 CHARRANGE chrg;
} ENLINK;

[ENLINK:
 ENLINK.hwndFrom: D$ 0
 ENLINK.idFrom: D$ 0
 ENLINK.code: D$ 0
 ENLINK.msg: D$ 0
 ENLINK.wParam: D$ 0
 ENLINK.lParam: D$ 0
 ENLINK.cpMin: D$ 0
 ENLINK.cpMax: D$ 0]
;;

[ENLINK.hwndFromDis 0
 ENLINK.idFromDis 4
 ENLINK.codeDis 8
 ENLINK.msgDis 12
 ENLINK.wParamDis 16
 ENLINK.lParamDis 20
 ENLINK.cpMinDis 24
 ENLINK.cpMaxDis 28]

[Size_of_ENLINK 32]

Proc WM_Notify_OnHyperLink:
    Arguments @Adressee, @wParam, @lParam
    Uses ecx, edx, ebx
; call MainToolBar_OnNotify D@Adressee, D@wParam, D@lParam

    ;call KillCompletionList
    ; ebx > NMHDR // eax > hwndFrom.
    mov ebx D@lParam
    mov eax D$ebx+ENLINK.hwndFromDis
    mov ecx D$ebx+ENLINK.codeDis
    ;mov edx D@Adressee
    ..If D$ebx+ENLINK.codeDis = &EN_LINK
        mov eax eax
    ..End_if


EndP















































