TITLE WindowCommonClasses

;;
    List of all common windos classes names
    https://learn.microsoft.com/en-us/windows/win32/winmsg/about-window-classes
    https://learn.microsoft.com/en-us/windows/win32/controls/common-control-window-classes
    some of them found in user32.dll
;;

__________________________________________________________________________________________________________________________________________

;;
    1 - System Window Classes (Numeric IDs)
        These are predefined system classes identified by numeric IDs, used for core OS components like menus and dialogs.
;;
__________________________________________________________________________________________________________________________________________

[WC_MENUA: B$ "#32768", 0] ; ANSI menu window class.
[WC_MENUW: U$ "#32768", 0] ; Unicode menu window class.
[WC_DESKTOPA: B$ "#32769", 0] ; ANSI desktop window class.
[WC_DESKTOPW: U$ "#32769", 0] ; Unicode desktop window class.
[WC_DIALOGBOXA: B$ "#32770", 0] ; ANSI dialog box window class.
[WC_DIALOGBOXW: U$ "#32770", 0] ; Unicode dialog box window class.
[WC_TASK_SWITCHA: B$ "#32771", 0] ; ANSI task switch window class (Alt+Tab UI).
[WC_TASK_SWITCHW: U$ "#32771", 0] ; Unicode task switch window class.
[WC_ICON_TITLEA: B$ "#32772", 0] ; ANSI icon title window class (minimized window titles).
[WC_ICON_TITLEW: U$ "#32772", 0] ; Unicode icon title window class.
[WC_POPUPMENUA: B$ "#32773", 0] ; ANSI popup menu window class (context menus).
[WC_POPUPMENUW: U$ "#32773", 0] ; Unicode popup menu window class.
[WC_SIZEFRAMEA: B$ "#32774", 0] ; ANSI sizing frame window class (resize borders).
[WC_SIZEFRAMEW: U$ "#32774", 0] ; Unicode sizing frame window class.

__________________________________________________________________________________________________________________________________________

;;
    2 - Standard controls
        These are the basic controls available in all Windows versions for creating UI elements like buttons, edit boxes, and static text.
;;
__________________________________________________________________________________________________________________________________________

; Buttons
[WC_BUTTONLISTBOXA: B$ "ButtonListBox", 0] ; ANSI button list box (legacy, rarely used).
[WC_BUTTONLISTBOXW: U$ "ButtonListBox", 0] ; Unicode button list box.
[WC_BUTTON: B$ "Button", 0] ; Generic button control (push buttons, checkboxes, radio buttons).
[WC_BUTTONA: B$ "Button", 0] ; ANSI version of button control.
[WC_BUTTONW: U$ "Button", 0] ; Unicode version of button control.

; Comboboxes
[WC_COLORMAPA: B$ "ColorMap", 0] ; ANSI color map window (legacy, palette management).
[WC_COLORMAPW: U$ "ColorMap", 0] ; Unicode color map window.
[WC_COMBOBOX: B$ "ComboBox", 0] ; Generic combo box control (dropdown or simple).
[WC_COMBOBOXA: B$ "ComboBox", 0] ; ANSI combo box control.
[WC_COMBOBOXW: U$ "ComboBox", 0] ; Unicode combo box control.
[WC_COMBOBOXEXA: B$ "ComboBoxEx32", 0] ; ANSI extended combo box control(with images).
[WC_COMBOBOXEXW: U$ "ComboBoxEx32", 0] ; Unicode extended combo box control.
[WC_COMBOLISTBOXA: B$ "ComboLBox", 0] ; ANSI combo box list portion (internal).
[WC_COMBOLISTBOXW: U$ "ComboLBox", 0] ; Unicode combo box list portion.

; Edit controls
[WC_EDIT: B$ "Edit", 0] ; Generic edit control (single or multi-line text input).
[WC_EDITA: B$ "Edit", 0] ; ANSI edit control.
[WC_EDITW: U$ "Edit", 0] ; Unicode edit control.

; List controls
[WC_LISTBOX: B$ "ListBox", 0] ; Generic list box control (single or multi-selection).
[WC_LISTBOXA: B$ "ListBox", 0] ; ANSI list box control.
[WC_LISTBOXW: U$ "ListBox", 0] ; Unicode list box control.

; Static Controls
[WC_STATIC: B$ "Static", 0] ; Generic static control (labels, images, rectangles).
[WC_STATICA: B$ "Static", 0] ; ANSI static control.
[WC_STATICW: U$ "Static", 0] ; Unicode static control.

; Scrollbar Controls
[WC_SCROLLBAR: B$ "ScrollBar", 0] ; Generic scroll bar control (horizontal or vertical).
[WC_SCROLLBARA: B$ "ScrollBar", 0] ; ANSI scroll bar control.
[WC_SCROLLBARW: U$ "ScrollBar", 0] ; Unicode scroll bar control.

__________________________________________________________________________________________________________________________________________

;;
    3 - Common Controls (Require InitCommonControlsEx)
        These controls, introduced in later Windows versions (e.g., Windows 95, NT), provide advanced UI elements like toolbars,
        list views, and progress bars. They require initialization via InitCommonControlsEx with appropriate ICC_* flags.        
;;
__________________________________________________________________________________________________________________________________________

[HOTKEY_CLASS: B$ "msctls_hotkey32", 0] ; Generic hotkey control (keyboard shortcuts).
[HOTKEY_CLASSA: B$ "msctls_hotkey32", 0] ; ANSI hotkey control.
[HOTKEY_CLASSW: U$ "msctls_hotkey32", 0] ; Unicode hotkey control.

[PROGRESS_CLASS: B$ "msctls_progress32", 0] ; Generic progress bar control.
[PROGRESS_CLASSA: B$ "msctls_progress32", 0] ; ANSI progress bar control.
[PROGRESS_CLASSW: U$ "msctls_progress32", 0] ; Unicode progress bar control.

[STATUSCLASSNAME: B$ "msctls_statusbar32", 0] ; Generic status bar control (multi-part status).
[STATUSCLASSNAMEA: B$ "msctls_statusbar32", 0] ; ANSI status bar control.
[STATUSCLASSNAMEW: U$ "msctls_statusbar32", 0] ; Unicode status bar control.

[TRACKBAR_CLASS: B$ "msctls_trackbar32", 0] ; Generic trackbar (slider) control.
[TRACKBAR_CLASSA: B$ "msctls_trackbar32", 0] ; ANSI trackbar control.
[TRACKBAR_CLASSW: U$ "msctls_trackbar32", 0] ; Unicode trackbar control.

[UPDOWN_CLASS: B$ "msctls_updown32", 0] ; Generic up-down (spin) control.
[UPDOWN_CLASSA: B$ "msctls_updown32", 0] ; ANSI up-down control.
[UPDOWN_CLASSW: U$ "msctls_updown32", 0] ; Unicode up-down control.

[REBARCLASSNAME: B$ "ReBarWindow32", 0]    ; Generic rebar control (container for bands).
[REBARCLASSNAMEA: B$ "ReBarWindow32", 0] ; ANSI rebar control (bands for toolbars, etc.).
[REBARCLASSNAMEW: U$ "ReBarWindow32", 0] ; Unicode rebar control.

[ANIMATE_CLASS: B$ "SysAnimate32", 0] ; Generic animation control (AVI playback).
[ANIMATE_CLASSA: B$ "SysAnimate32", 0] ; ANSI animation control (AVI playback).
[ANIMATE_CLASSW: U$ "SysAnimate32", 0] ; Unicode animation control.

[DATETIMEPICK_CLASS: B$ "SysDateTimePick32", 0] ; Generic date/time picker control.
[DATETIMEPICK_CLASSA: B$ "SysDateTimePick32", 0] ; ANSI date/time picker control.
[DATETIMEPICK_CLASSW: U$ "SysDateTimePick32", 0] ; Unicode date/time picker control.

[WC_HEADER: B$ "SysHeader32", 0]    ; Generic header control (column headers for lists).
[WC_HEADERA: B$ "SysHeader32", 0] ; ANSI header control (column headers).
[WC_HEADERW: U$ "SysHeader32", 0] ; Unicode header control.

[WC_IPADDRESS: B$ "SysIPAddress32", 0] ; Generic IP address input control.
[WC_IPADDRESSA: B$ "SysIPAddress32", 0] ; ANSI IP address input control.
[WC_IPADDRESSW: U$ "SysIPAddress32", 0] ; Unicode IP address input control.

[WC_LINK: U$ "SysLink", 0] ; Unicode SysLink control (hyperlinks, introduced in Windows XP). Require visualstyle (manifest)

[WC_LISTVIEW: B$ "SysListView32", 0]    ; Generic list view control (list, grid, icon views).
[WC_LISTVIEWA: B$ "SysListView32", 0] ; List view control (ANSI)
[WC_LISTVIEWW: U$ "SysListView32", 0] ; List view control (Unicode)

[MONTHCAL_CLASS: B$ "SysMonthCal32", 0] ; Generic month calendar control.
[MONTHCAL_CLASSA: B$ "SysMonthCal32", 0] ; ANSI month calendar control.
[MONTHCAL_CLASSW: U$ "SysMonthCal32", 0] ; Unicode month calendar control.

[WC_PAGESCROLLER: B$ "SysPager", 0] ; Generic pager control (scrollable container).
[WC_PAGESCROLLERA: B$ "SysPager", 0] ; ANSI pager control (scrollable container).
[WC_PAGESCROLLERW: U$ "SysPager", 0] ; Unicode pager control.

[WC_TABCONTROL: B$ "SysTabControl32", 0]    ; Generic tab control (tabbed pages).
[WC_TABCONTROLA: B$ "SysTabControl32", 0] ; Tab control (ANSI)
[WC_TABCONTROLW: U$ "SysTabControl32", 0] ; Tab control (Unicode)

[WC_TREEVIEW: B$ "SysTreeView32", 0]    ; Generic tree view control (hierarchical lists).
[WC_TREEVIEWA: B$ "SysTreeView32", 0] ; Tree view control (ANSI)
[WC_TREEVIEWW: U$ "SysTreeView32", 0] ; Tree view control (Unicode)

[TOOLBARCLASSNAME: B$ "ToolbarWindow32", 0] ; Generic toolbar control (buttons, separators).
[TOOLBARCLASSNAMEA: B$ "ToolbarWindow32", 0] ; ANSI toolbar control.
[TOOLBARCLASSNAMEW: U$ "ToolbarWindow32", 0] ; Unicode toolbar control.

[TOOLTIPS_CLASS: B$ "tooltips_class32", 0] ; Generic tooltip control (pop-up hints).
[TOOLTIPS_CLASSA: B$ "tooltips_class32", 0] ; ANSI tooltip control.
[TOOLTIPS_CLASSW: U$ "tooltips_class32", 0] ; Unicode tooltip control.
__________________________________________________________________________________________________________________________________________

;;
    4 - RichEdit Controls
        RichEdit controls provide advanced text editing with formatting. Different versions correspond to different DLLs
        (riched32.dll, riched20.dll, msftedit.dll).
;;
__________________________________________________________________________________________________________________________________________

[RICHEDIT_CLASS10A: B$ "RICHEDIT", 0] ; RichEdit 1.0 control (ANSI, legacy, riched32.dll).
[RICHEDIT_CLASSA: B$ "RichEdit20A", 0] ; RichEdit 2.0 control (ANSI, riched20.dll).
[RICHEDIT_CLASSW: U$ "RichEdit20W", 0] ; RichEdit 2.0 control (Unicode, riched20.dll).
[RICHEDIT30A: B$ "RichEdit30A", 0] ; RichEdit 3.0 control (ANSI, riched20.dll).
[RICHEDIT30W: U$ "RichEdit30W", 0] ; RichEdit 3.0 control (Unicode, riched20.dll).
[MSFTEDIT_CLASS: U$ "RICHEDIT50W", 0] ; RichEdit 5.0 control (Unicode, msftedit.dll, Windows XP+).
[RICHEDIT60W: U$ "RICHEDIT60W", 0] ; RichEdit 6.0 control (Unicode, msftedit.dll, Windows Vista+).
[RICHEDIT70W: U$ "RICHEDIT70W", 0] ; RichEdit 7.0 control (Unicode, msftedit.dll, Windows 8+).
[RICHEDIT80W: U$ "RICHEDIT80W", 0] ; RichEdit 8.0 control (Unicode, msftedit.dll, Windows 10+).
[CERICHEDIT_CLASSA: B$ "RichEditCEA", 0] ; ANSI RichEdit control for Windows CE (embedded).
[CERICHEDIT_CLASSW: U$ "RichEditCEW", 0] ; Unicode RichEdit control for Windows CE (embedded).
__________________________________________________________________________________________________________________________________________

;;
    5 - MDI (Multiple Document Interface) Support
        Classes for MDI applications, which manage multiple child windows within a parent.
;;
__________________________________________________________________________________________________________________________________________

[WC_MDICLIENT: B$ "MDIClient", 0] ; Generic MDI client window (container for MDI children).
[WC_MDICLIENTA: B$ "MDIClient", 0] ; ANSI MDI client window (container for MDI children).
[WC_MDICLIENTW: U$ "MDIClient", 0] ; Unicode MDI client window.
__________________________________________________________________________________________________________________________________________

;;
    6 - DDE (Dynamic Data Exchange) Classes
        Legacy classes for DDE, used for inter-process communication in older Windows applications.
;;
__________________________________________________________________________________________________________________________________________

[WC_DDEMLCLIENTA: B$ "DDEMLAnsiClient", 0] ; ANSI DDE client window.
[WC_DDEMLSERVERA: B$ "DDEMLAnsiServer", 0] ; ANSI DDE server window.
[WC_DDEMLEVENT: B$ "DDEMLEvent", 0] ; DDE event window (for DDE notifications).
[WC_DDEMLMOTHERA: B$ "DDEMLMom", 0] ; ANSI DDE mother window (DDE management).
[WC_DDEMLMOTHERW: U$ "DDEMLMom", 0] ; Unicode DDE mother window.
[WC_DDEMLCLIENTW: U$ "DDEMLUnicodeClient", 0] ; Unicode DDE client window.
[WC_DDEMLSERVERW: U$ "DDEMLUnicodeServer", 0] ; Unicode DDE server window.
__________________________________________________________________________________________________________________________________________

;;
    7 - Miscellaneous System Classes
        These are used for various system-level or specialized purposes, some of which are less commonly accessed.
;;
__________________________________________________________________________________________________________________________________________

[WC_DRAGLISTMSGSTRING: B$ "commctrl_DragListMsg", 0] ; Drag list message window (for drag-and-drop in list controls).
[WC_DWMWINDOWA: B$ "Dwm", 0] ; ANSI Desktop Window Manager window (Aero/Glass, Windows Vista+ effects).
[WC_DWMWINDOWW: U$ "Dwm", 0] ; Unicode Desktop Window Manager window.
[WC_GHOSTA: B$ "Ghost", 0] ; ANSI ghost window (for transparency or layering effects).
[WC_GHOSTW: U$ "Ghost", 0] ; Unicode ghost window.
[WC_IMEA: B$ "IME", 0] ; ANSI Input Method Editor window (for East Asian languages).
[WC_IMEW: U$ "IME", 0] ; Unicode Input Method Editor window.
[WC_MAGNIFIERA: B$ "Magnifier", 0] ; ANSI magnifier control (accessibility, screen magnification).
[WC_MAGNIFIERW: U$ "Magnifier", 0] ; Unicode magnifier control.
[WC_MESSAGEA: B$ "Message", 0] ; ANSI message-only window (for message handling without UI).
[WC_MESSAGEW: U$ "Message", 0] ; Unicode message-only window.
[WC_NATIVEFONTCTLA: B$ "NativeFontCtl", 0] ; ANSI native font control (font rendering).
[WC_NATIVEFONTCTLW: U$ "NativeFontCtl", 0] ; Unicode native font control.
[WC_SHADOWA: B$ "SysShadow", 0] ; ANSI shadow window (for drop shadows, introduced in Windows XP).
[WC_SHADOWW: U$ "SysShadow", 0] ; Unicode shadow window.
[WC_SPLITTERA: B$ "SysSplitter", 0] ; ANSI splitter window (for custom split panes, less common and undocumented).
[WC_SPLITTERW: U$ "SysSplitter", 0] ; Unicode splitter window.
__________________________________________________________________________________________________________________________________________

;;
    8 - Shell and Explorer-Related Classes
        These classes are used by Windows Explorer and shell components, often for UI elements in file dialogs or the taskbar.
;;
__________________________________________________________________________________________________________________________________________

[WC_SHELLDLLDEFVIEWA: B$ "SHELLDLL_DefView", 0] ; ANSI shell default view (file explorer list view).
[WC_SHELLDLLDEFVIEWW: U$ "SHELLDLL_DefView", 0] ; Unicode shell default view.
[WC_SHELLHOOKA: B$ "SHELLHOOK", 0] ; ANSI shell hook window (for shell notifications).
[WC_SHELLHOOKW: U$ "SHELLHOOK", 0] ; Unicode shell hook window.
[WC_SHELLVIEWA: B$ "SysListView32", 0] ; ANSI shell view (alias for list view in shell, same as SysListView32).
[WC_SHELLVIEWW: U$ "SysListView32", 0] ; Unicode shell view.
[WC_TASKBARA: B$ "Taskbar", 0] ; ANSI taskbar window (undocumented, internal to Explorer).
[WC_TASKBARW: U$ "Taskbar", 0] ; Unicode taskbar window.
[WC_TRAYCLOCKA: B$ "TrayClockWClass", 0] ; ANSI system tray clock window.
[WC_TRAYCLOCKW: U$ "TrayClockWClass", 0] ; Unicode system tray clock window.
[WC_TRAYNOTIFYA: B$ "TrayNotifyWnd", 0] ; ANSI system tray notification window.
[WC_TRAYNOTIFYW: U$ "TrayNotifyWnd", 0] ; Unicode system tray notification window.
__________________________________________________________________________________________________________________________________________

;;
    9 - Accessibility and UI Enhancement Classes
        Classes related to accessibility features or UI enhancements, often used by system utilities.
;;
__________________________________________________________________________________________________________________________________________

[WC_ACCESSIBILITYA: B$ "AccessWindow", 0] ; ANSI accessibility window (undocumented, used by accessibility tools).
[WC_ACCESSIBILITYW: U$ "AccessWindow", 0] ; Unicode accessibility window.
[WC_NARRATORA: B$ "Narrator", 0] ; ANSI Narrator window (screen reader, undocumented).
[WC_NARRATORW: U$ "Narrator", 0] ; Unicode Narrator window.
[WC_ONSCREENKEYBOARDA: B$ "OSKMainClass", 0] ; ANSI on-screen keyboard window (accessibility).
[WC_ONSCREENKEYBOARDW: U$ "OSKMainClass", 0] ; Unicode on-screen keyboard window.
__________________________________________________________________________________________________________________________________________

;;
    10 - Legacy and Obscure Classes
         These classes are from older Windows versions (e.g., Windows 3.x, 95) or are rarely used in modern applications.
;;
__________________________________________________________________________________________________________________________________________

[WC_CLIPBRDVIEWERA: B$ "CLIPBRDVIEWER", 0] ; ANSI clipboard viewer window (legacy, for clipboard monitoring).
[WC_CLIPBRDVIEWERW: U$ "CLIPBRDVIEWER", 0] ; Unicode clipboard viewer window.
[WC_DDESHAREA: B$ "DDEShare", 0] ; ANSI DDE share window (legacy, for DDE data sharing).
[WC_DDESHAREW: U$ "DDEShare", 0] ; Unicode DDE share window.
[WC_OLDREBARA: B$ "ReBarWindow", 0] ; ANSI rebar control (pre-32-bit, legacy, use ReBarWindow32).
[WC_OLDREBARW: U$ "ReBarWindow", 0] ; Unicode rebar control (legacy).
[WC_OLDHEADERA: B$ "SysHeader", 0] ; ANSI header control (pre-32-bit, legacy, use SysHeader32).
[WC_OLDHEADERW: U$ "SysHeader", 0] ; Unicode header control (legacy).
[WC_OLDLISTVIEWA: B$ "SysListView", 0] ; ANSI list view control (pre-32-bit, legacy, use SysListView32).
[WC_OLDLISTVIEWW: U$ "SysListView", 0] ; Unicode list view control (legacy).
[WC_OLDTABCONTROLA: B$ "SysTabControl", 0] ; ANSI tab control (pre-32-bit, legacy, use SysTabControl32).
[WC_OLDTABCONTROLW: U$ "SysTabControl", 0] ; Unicode tab control (legacy).
[WC_OLDTREEVIEWA: B$ "SysTreeView", 0] ; ANSI tree view control (pre-32-bit, legacy, use SysTreeView32).
[WC_OLDTREEVIEWW: U$ "SysTreeView", 0] ; Unicode tree view control (legacy).
[WC_OLDTOOLBARA: B$ "ToolbarWindow", 0] ; ANSI toolbar control (pre-32-bit, legacy, use ToolbarWindow32).
[WC_OLDTOOLBARW: U$ "ToolbarWindow", 0] ; Unicode toolbar control (legacy).
__________________________________________________________________________________________________________________________________________

;;
    11 - Undocumented and Internal Classes
         These classes are not officially documented but have been identified through reverse-engineering, debugging,
         or system analysis. Use with caution, as they may be unstable or version-specific.
;;
__________________________________________________________________________________________________________________________________________

[WC_CICEROUIA: B$ "CiceroUIWndFrame", 0] ; ANSI Cicero UI window (text services framework, input methods).
[WC_CICEROUIW: U$ "CiceroUIWndFrame", 0] ; Unicode Cicero UI window.
[WC_EDGEUIA: B$ "EdgeUiInputWnd", 0] ; ANSI Edge UI window (undocumented, Windows 8+ edge gestures).
[WC_EDGEUIW: U$ "EdgeUiInputWnd", 0] ; Unicode Edge UI window.
[WC_FLIP3DA: B$ "Flip3D", 0] ; ANSI Flip3D window (Windows Vista Aero feature).
[WC_FLIP3DW: U$ "Flip3D", 0] ; Unicode Flip3D window.
[WC_GESTUREA: B$ "GestureWnd", 0] ; ANSI gesture window (undocumented, gesture recognition).
[WC_GESTUREW: U$ "GestureWnd", 0] ; Unicode gesture window.
[WC_IMM32A: B$ "ImmWnd", 0] ; ANSI IMM32 window (undocumented, input method manager).
[WC_IMM32W: U$ "ImmWnd", 0] ; Unicode IMM32 window.
[WC_THUMBNAILA: B$ "Thumbnail", 0] ; ANSI thumbnail window (undocumented, used in taskbar previews).
[WC_THUMBNAILW: U$ "Thumbnail", 0] ; Unicode thumbnail window.
[WC_TOUCHINPUTA: B$ "TouchInputWnd", 0] ; ANSI touch input window (undocumented, touch UI support).
[WC_TOUCHINPUTW: U$ "TouchInputWnd", 0] ; Unicode touch input window.
[WC_UAHMENUA: B$ "UAHMenu", 0] ; ANSI UAH menu window (undocumented, modern menu rendering).
[WC_UAHMENUW: U$ "UAHMenu", 0] ; Unicode UAH menu window.
__________________________________________________________________________________________________________________________________________

;;
    12 - Application-Specific Classes
         Some applications (e.g., Internet Explorer, Visual Studio) register their own window classes.
         These are not part of the Windows API but are globally registered and may be encountered.
         Since they are not standard, Here's a list of a few notable examples, but this category is effectively infinite
         as any application can register custom classes.
;;
__________________________________________________________________________________________________________________________________________

[WC_HTMLCONTROLA: B$ "HTML_Internet", 0] ; ANSI HTML control window (used by MSHTML, legacy).
[WC_HTMLCONTROLW: U$ "HTML_Internet", 0] ; Unicode HTML control window.
[WC_IEFRAMEA: B$ "IEFrame", 0] ; ANSI Internet Explorer frame window (used by iexplore.exe).
[WC_IEFRAMEW: U$ "IEFrame", 0] ; Unicode Internet Explorer frame window.
[WC_MSGBOXA: B$ "MSGBOX", 0] ; ANSI message box window (used by some custom dialogs).
[WC_MSGBOXW: U$ "MSGBOX", 0] ; Unicode message box window.

;;
__________________________________________________________________________________________________________________________________________

    Notes and Caveats
__________________________________________________________________________________________________________________________________________

* Completeness: This list includes all known window classes from Microsoft's documentation, MSDN, Windows SDK headers
                (e.g., commctrl.h, richedit.h), and reverse-engineering sources up to Windows 11 (as of April 2025).
                However, undocumented or internal classes used by Microsoft (e.g., in dwm.exe, explorer.exe)
                may exist that are not publicly known.

* Undocumented Classes: Classes like UAHMenu, EdgeUiInputWnd, or Thumbnail are inferred from system behavior or debugging
                        tools (e.g., Spy++). They are not guaranteed to work across all Windows versions or configurations.

* Version-Specific Classes: Some classes (e.g., RICHEDIT80W, EdgeUiInputWnd) are specific to newer Windows versions (Windows 10/11).
                            Older classes (e.g., SysListView) are from Windows 95/NT and may not be supported in modern applications.

* ANSI vs. Unicode: Most modern applications should use Unicode (W) classes for better internationalization.
                    ANSI (A) classes are provided for backward compatibility but may behave inconsistently on Unicode systems.

* Common Controls Initialization: Classes like SysListView32, msctls_progress32, etc., require InitCommonControlsEx with the correct
                                  ICC_* flags (e.g., ICC_LISTVIEW_CLASSES, ICC_PROGRESS_CLASS). Failure to initialize them results
                                  in CreateWindowEx failing.

* RichEdit DLLs: RichEdit classes require loading the appropriate DLL (riched32.dll for 1.0, riched20.dll for 2.0/3.0, msftedit.dll for 5.0+).
                 Use LoadLibrary before creating the window.

* Custom Classes: Applications can register their own classes using RegisterClassEx. These are not included here, as they are
                  application-specific and not part of the Windows API.

* Obsolete Classes: Legacy classes (e.g., SysListView, DDEMLMom) are included for completeness but should be avoided in new code.
                    Use their modern equivalents (e.g., SysListView32).

* Testing: For undocumented classes, test thoroughly on your target Windows version, as they may not be stable or may be removed in future updates.

__________________________________________________________________________________________________________________________________________

Limitations
__________________________________________________________________________________________________________________________________________

* Undiscoverable Classes: Some internal classes used by Windows components (e.g., UWP apps, kernel-mode UI) are not exposed
                          to user-mode applications and cannot be used with CreateWindowEx.

* Dynamic Classes: Some classes are registered dynamically by system processes (e.g., explorer.exe, dwm.exe) and may vary
                   by system configuration or installed software.

* Future Classes: As Windows evolves, new classes may be introduced (e.g., for Windows 12 or future features).
                  This list is current as of April 2025.

__________________________________________________________________________________________________________________________________________

Recommendations
__________________________________________________________________________________________________________________________________________

*   If you're building a modern application, focus on standard controls (Button, Edit, etc.), common controls
    (SysListView32, msctls_progress32, etc.), and RichEdit classes (RICHEDIT50W or higher).

*   For legacy support, include older classes like RICHEDIT or SysListView, but test on older systems (e.g., Windows XP).

*   Use tools like Spy++ or WinSpy to inspect running applications and discover additional registered classes on your system.

;;






































































