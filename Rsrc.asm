TITLE Rsrc

;;
____________________________________________________________________________________________
____________________________________________________________________________________________

       Resources with customized Types and Names and Languages support
       Version 2.0
____________________________________________________________________________________________
____________________________________________________________________________________________
 
 Author name: Diego Fraga
 
 Email: < diegfrag@yahoo.com > 
 Started: September 2004
____________________________________________________________________________________________

    ClearCustomList     ReadRosAsmResources     FillCustomListFromResourceTree      CopyStandarTypeResources
    FillResourceTypeList    LoadRsrcIDString    ReadResource        NewTemporaryFillRsrcList
    CallRsrcSort        RsrcSortByName      RsrcSortByLang      FillDefaultCustomResource
    FillDefaultResource NewBuildResourceTree    BuildRsrc
    GetResourcesSize    SetupRsrcFromCustomList
    AddResourcesSyze
    ResourceReorder     StartRsrcSort
    GetResourcesSize    AddResourcesSyze    AddResourcesSyze2
    
    ReleaseThisResourceMemory
    ReleaseOneResourceMemory2
    
    Unused:
    CallRsrcFullSort

    All the lists are created 1st at:
    
    SetupRsrcFromCustomList from CopyStandarTypeResources
    
    2nd we fill them with:
    FillDefaultResource2 at NewTemporaryFillRsrcList
    
    3rd we fix 
    AddResourcesSyze2 at GetResourcesSize
    
    4rd we release the allocated memory at:
    ReleaseOneResourceMemory2 from ReleaseResourceMemory

    5th we fix things like ReadWaveFile, ShowBitMapsIds to we open the resources
    
    Must fix LooseResources
    
    OtherIDProc
    BMIDDialogProc
    ChoiceDialogBoxProc
     EnableMenuItens 

;;

; CustomList > Type/Name/Lang/Pointer/Size


;;
    Used in:
        LooseResources              GetResourcesSize    CopyStandarTypeResources
        NewTemporaryFillRsrcList     EnableMenuItens       ReleaseResourceMemory
        ReadCursor                  DeleteCursor
        AskForResID
        LoadBitMap
        ReadWaveFile
;;

[CustomListArray: D$ 0] ; CustomList is a Pointer to a CustomListArray structure

; All other resources are pointers to RosAsm_Rsrc_Data structure
[AviList: ? #MAXAVI]            [AviListPtr: AviList]
[WaveList: D$ 0]          [WaveListPtr: D$ 0]

[CursorList: ? #MAXCURSOR]      [CursorListPtr: CursorList]
[GroupCursorList: ? #MAXCURSOR] [GroupCursorListPtr: GroupCursorList]

[BitMapList: D$ 0]              [BitMapListPtr: D$ 0] ;  This is actually the current pointer to the bitmaplist

[MenuList: ? #MAXMENU]          [MenuListPtr: MenuList]
[DialogList: ? #MAXDIALOG]      [DialogListPtr: DialogList]

[StringsList: D$ 0]    [StringsListPtr: D$ 0]

[RCdataList: ? #MAXRCDATA]      [RCdataListPtr: RCdataList]

[ManifestList: D$ 0]      [ManifestListPtr: D$ 0]

[IconList: D$ 0]          [IconListPtr: D$ 0]
[GroupIconList: D$ 0]     [GroupIconListPtr: D$ 0]


;;
    A CustomListArray structure holds information of a array of CustomList structures.
    
    It is formed with the 1st dword  representing the total amount of Custom resources used in the PE
    The next data is an array of CustomList whose amount is defined in CustomListArray.Count member

    [CustomListArray.
     CustomListArray.Count: D$ 0 ; How Many CustomList Structures we have
     CustomListArray.Data: D$ <CustomList> #xxxxx  ; The 1st array of CustomList structures. The total amount of elements on the array is defined in Count member
                            ........

    See also:
    Size_Of_RosAsm_Rsrc_Data
    

;;

[CustomListArray.CountDis 0
 CustomListArray.DataDis 4]

;;

    A CustomList structure defines all resources specially those that are not used directly in RosAsm such as &RT_ACCELERATOR, &RT_MESSAGETABLE  and all named Type resources

    Syntax:
        [CustomList:
         CustomList.Type: D$ 0
         CustomList.Name: D$ 0
         CustomList.Lang: D$ 0
         CustomList.Pointer: D$ 0
         CustomList.Size: D$ 0
         CustomList.pNameTypelenght: D$ 0
         CustomList.pNameRsrclenght: D$ 0
         CustomList.pNameRsrc: D$ 0]
        
    Displacement equates of the structure: 
        
        [CustomList.TypeDis 0
         CustomList.NameDis 4
         CustomList.LangDis 8
         CustomList.PointerDis 12
         CustomList.SizeDis 16
         CustomList.pNameTypelenghtDis 20
         CustomList.pNameTypeDis 24
         CustomList.pNameRsrclenghtDis 28
         CustomList.pNameRsrcDis 32]
         
         [Size_Of_CustomList 36]    


    Parameters:
    
        Type - The type of resource. Currently RosAsm support only the edition of the following windows resources:
                &RT_CURSOR, &RT_BITMAP, &RT_ICON, &RT_MENU, &RT_DIALOG, &RT_STRING, &RT_RCDATA, &RT_GROUP_CURSOR, &RT_GROUP_ICON, &RT_MANIFEST
                
                And also 2 customised ones related to Avi and Wave files named here as: RT_AVI (Value = 0-1) and RT_WAVE (Value = 0-2).
                
                For the named types (RT_AVI and RT_WAVE), this member includes the value containing the Bit31 settlled and also the string name and size which are
                filled by pNameTypelenght and pNameType members of this structure
                
                All other windows resources or custom user named resources (The ones whose bit31 is settled - See. BIT31 equate) are currently not supported)
                
                For better understanding, here is a list of all windows resources equates:
                
                Equate Name     Value   Description
                &RT_CURSOR          1   Hardware-dependent cursor resource.
                &RT_BITMAP          2   Bitmap resource.
                &RT_ICON            3   Hardware-dependent icon resource.
                &RT_MENU            4   Menu resource.
                &RT_DIALOG          5   Dialog box.
                &RT_STRING          6   String-table entry.
                &RT_FONTDIR         7   Font directory resource.
                &RT_FONT            8   Font resource.
                &RT_ACCELERATOR     9   Accelerator table.
                &RT_RCDATA          10  Application-defined resource (raw data).
                &RT_MESSAGETABLE    11  Message-table entry.
                &RT_GROUP_CURSOR    12  Hardware-independent cursor resource.
                &RT_GROUP_ICON      14  Hardware-independent icon resource.
                &RT_VERSION         16  Version resource.
                &RT_DLGINCLUDE      17  Allows a resource editing tool to associate a string with an .rc file.
                                        Typically, the string is the name of the header file that provides symbolic names.
                                        The resource compiler parses the string but otherwise ignores the value.
                                        For example,  1 DLGINCLUDE "MyFile.h"
                &RT_PLUGPLAY        19  Plug and Play resource.
                &RT_VXD             20  VXD.
                &RT_ANICURSOR       21  Animated cursor.
                &RT_ANIICON         22  Animated icon.
                &RT_HTML            23  HTML resource.
                &RT_MANIFEST        24  Side-by-Side Assembly Manifest.

                ; An below are the ones Specific resources for NE files
                &RT_NEWRESOURCE     8192    Used to create new resource types
                &RT_NEWBITMAP       8194    new bitmap for NE files (&RT_NEWRESOURCE+&RT_BITMAP)
                &RT_NEWMENU         8196    New menu for NE files (&RT_NEWRESOURCE+&RT_MENU)
                &RT_NEWDIALOG       8197    New dialog for NE files (&RT_NEWRESOURCE+&RT_DIALOG)
                &RT_ERROR           32767   Error equate for NE files.

        Name - ID value of the resources. If BIT31 is set this member represents a named resources whose string and size of string are settled in pNameRsrclenght and pNameRsrc members.

        Lang - A integer represening the language of the resource. To indicate the language ID of a resource, the Name field of the directory entry structure is used to indicate both the primary language and sublanguage ID for the resource.
               The Win32 SDK for Windows NT lists the default value resources. For the value 0x0409, 0x09 represents the primary language as LANG_ENGLISH, and 0x04 is defined as SUBLANG_ENGLISH_CAN for the sublanguage.
               The entire set of language IDs is defined in the file WINNT.H, included as part of the Win32 SDK for Windows NT or at: https://docs.microsoft.com/en-us/openspecs/windows_protocols/ms-lcid/70feba9f-294e-491e-b6eb-56532684c37f
               In order to make this field easier, RosAsm already have a defined set of equates containing both the Language and SubLanmguage Id (inside equates.equ file).
               Example: &LCID_ENGLISH_UNITED_STATES 0409
               
               You can use any of the following equates:

                &LCID_AFRIKAANS, &LCID_ALBANIAN, &LCID_ARABIC_ALGERIA, &LCID_ARABIC_BAHRAIN, &LCID_ARABIC_EGYPT, &LCID_ARABIC_IRAQ, &LCID_ARABIC_JORDAN, &LCID_ARABIC_KUWAIT, &LCID_ARABIC_LEBANON,
                &LCID_ARABIC_LIBYA, &LCID_ARABIC_MOROCCO, &LCID_ARABIC_OMAN, &LCID_ARABIC_QATAR, &LCID_ARABIC_SAUDI_ARABIA, &LCID_ARABIC_SYRIA, &LCID_ARABIC_TUNISIA, &LCID_ARABIC_UAE, &LCID_ARABIC_YEMEN, &LCID_BASQUE,
                &LCID_BELARUSIAN, &LCID_BULGARIAN, &LCID_CATALAN, &LCID_CHINESE_HONG_KONG, &LCID_CHINESE_PRC, &LCID_CHINESE_SINGAPORE, &LCID_CHINESE_TAIWAN, &LCID_CROATIAN, &LCID_CZECH, &LCID_DANISH,
                &LCID_DUTCH_BELGIAN, &LCID_DUTCH_STANDARD, &LCID_ENGLISH, &LCID_ENGLISH_AUSTRALIAN, &LCID_ENGLISH_BELIZE, &LCID_ENGLISH_BRITISH, &LCID_ENGLISH_CANADIAN, &LCID_ENGLISH_CARIBBEAN, &LCID_ENGLISH_IRELAND,
                &LCID_ENGLISH_JAMAICA, &LCID_ENGLISH_NEW_ZEALAND, &LCID_ENGLISH_SOUTH_AFRICA, &LCID_ENGLISH_TRINIDAD, &LCID_ENGLISH_UNITED_STATES, &LCID_ESTONIAN, &LCID_FAEROESE, &LCID_FARSI, &LCID_FINNISH, &LCID_FRENCH_BELGIAN,
                &LCID_FRENCH_CANADIAN, &LCID_FRENCH_LUXEMBOURG, &LCID_FRENCH_STANDARD, &LCID_FRENCH_SWISS, &LCID_GAELIC_IRISH, &LCID_GAELIC_SCOTS, &LCID_GERMAN_AUSTRIAN, &LCID_GERMAN_LIECHTENSTEIN, &LCID_GERMAN_LUXEMBOURG,
                &LCID_GERMAN_STANDARD, &LCID_GERMAN_SWISS, &LCID_GREEK, &LCID_HEBREW, &LCID_HINDI, &LCID_HUNGARIAN, &LCID_ICELANDIC, &LCID_INDONESIAN, &LCID_INSTALLED, &LCID_ITALIAN_STANDARD, &LCID_ITALIAN_SWISS,
                &LCID_JAPANESE, &LCID_KOREAN, &LCID_KOREAN_JOHAB, &LCID_LATVIAN, &LCID_LITHUANIAN, &LCID_MACEDONIAN, &LCID_MALAYSIAN, &LCID_MALTESE, &LCID_NORWEGIAN_BOKMAL, &LCID_NORWEGIAN_NYNORSK, &LCID_POLISH,
                &LCID_PORTUGUESE_BRAZILIAN, &LCID_PORTUGUESE_STANDARD, &LCID_RHAETO_ROMANIC, &LCID_ROMANIAN, &LCID_ROMANIAN_MOLDAVIA, &LCID_RUSSIAN, &LCID_RUSSIAN_MOLDAVIA, &LCID_SAMI_LAPPISH, &LCID_SERBIAN_CYRILLIC,
                &LCID_SERBIAN_LATIN, &LCID_SLOVAK, &LCID_SLOVENIAN, &LCID_SORBIAN, &LCID_SPANISH_ARGENTINA, &LCID_SPANISH_BOLIVIA, &LCID_SPANISH_CHILE, &LCID_SPANISH_COLOMBIA, &LCID_SPANISH_COSTA_RICA,
                &LCID_SPANISH_DOMINICAN_REPUBLIC, &LCID_SPANISH_ECUADOR, &LCID_SPANISH_EL_SALVADOR, &LCID_SPANISH_GUATEMALA, &LCID_SPANISH_HONDURAS, &LCID_SPANISH_MEXICAN, &LCID_SPANISH_NICARAGUA, &LCID_SPANISH_PANAMA,
                &LCID_SPANISH_PARAGUAY, &LCID_SPANISH_PERU, &LCID_SPANISH_PUERTO_RICO, &LCID_SPANISH_SPAIN_MODERN_SORT, &LCID_SPANISH_SPAIN_TRADITIONAL_SORT, &LCID_SPANISH_URUGUAY, &LCID_SPANISH_VENEZUELA,
                &LCID_SUTU, &LCID_SWEDISH, &LCID_SWEDISH_FINLAND, &LCID_THAI, &LCID_TSONGA, &LCID_TSWANA, &LCID_TURKISH, &LCID_UKRAINIAN, &LCID_URDU, &LCID_VENDA, &LCID_VIETNAMESE, &LCID_XHOSA, &LCID_YIDDISH, &LCID_ZULU         

                Alternativelly, you can create your own set of language values using the LANG_ENGLISH SUBLANG_ENGLISH_CAN equuates such as:
                
                Lang Equates:
                
                &LANG_AFRIKAANS, &LANG_ALBANIAN, &LANG_ALSATIAN, &LANG_AMHARIC, &LANG_ARABIC, &LANG_ARMENIAN, &LANG_ASSAMESE, &LANG_AZERI, &LANG_BAHASA, &LANG_BASHKIR, &LANG_BASQUE, &LANG_BELARUSIAN, &LANG_BENGALI,
                &LANG_BOSNIAN, &LANG_BOSNIAN_NEUTRAL, &LANG_BRETON, &LANG_BULGARIAN, &LANG_CATALAN, &LANG_CHINESE, &LANG_CHINESE_SIMPLIFIED, &LANG_CHINESE_TRADITIONAL, &LANG_CORSICAN, &LANG_CROATIAN, &LANG_CZECH,
                &LANG_DANISH, &LANG_DARI, &LANG_DIVEHI, &LANG_DUTCH, &LANG_ENGLISH, &LANG_ESTONIAN, &LANG_FAEROESE, &LANG_FARSI, &LANG_FILIPINO, &LANG_FINNISH, &LANG_FRENCH, &LANG_FRISIAN, &LANG_GALICIAN, &LANG_GEORGIAN,
                &LANG_GERMAN, &LANG_GREEK, &LANG_GREENLANDIC, &LANG_GUJARATI, &LANG_HAUSA, &LANG_HEBREW, &LANG_HINDI, &LANG_HUNGARIAN, &LANG_ICELANDIC, &LANG_IGBO, &LANG_INDONESIAN, &LANG_INUKTITUT, &LANG_INVARIANT,
                &LANG_IRISH, &LANG_ITALIAN, &LANG_JAPANESE, &LANG_KANNADA, &LANG_KASHMIRI, &LANG_KAZAK, &LANG_KHMER, &LANG_KICHE, &LANG_KINYARWANDA, &LANG_KONKANI, &LANG_KOREAN, &LANG_KYRGYZ, &LANG_LAO, &LANG_LATVIAN,
                &LANG_LITHUANIAN, &LANG_LOWER_SORBIAN, &LANG_LUXEMBOURGISH, &LANG_MACEDONIAN, &LANG_MALAY, &LANG_MALAYALAM, &LANG_MALTESE, &LANG_MANIPURI, &LANG_MAORI, &LANG_MAPUDUNGUN, &LANG_MARATHI, &LANG_MOHAWK,
                &LANG_MONGOLIAN, &LANG_NEPALI, &LANG_NEUTRAL, &LANG_NORWEGIAN, &LANG_OCCITAN, &LANG_ORIYA, &LANG_PASHTO, &LANG_PERSIAN, &LANG_POLISH, &LANG_PORTUGUESE, &LANG_PUNJABI, &LANG_QUECHUA, &LANG_RHAETO_ROMAN,
                &LANG_ROMANIAN, &LANG_ROMANSH, &LANG_RUSSIAN, &LANG_SAMI, &LANG_SANSKRIT, &LANG_SERBIAN, &LANG_SERBIAN_NEUTRAL, &LANG_SERBO_CROATIAN, &LANG_SINDHI, &LANG_SINHALESE, &LANG_SLOVAK, &LANG_SLOVENIAN, &LANG_SOTHO,
                &LANG_SPANISH, &LANG_SWAHILI, &LANG_SWEDISH, &LANG_SYRIAC, &LANG_SYSTEM_DEFAULT, &LANG_TAJIK, &LANG_TAMAZIGHT, &LANG_TAMIL, &LANG_TATAR, &LANG_TELUGU, &LANG_THAI, &LANG_TIBETAN, &LANG_TIGRIGNA, &LANG_TSWANA,
                &LANG_TURKISH, &LANG_TURKMEN, &LANG_UIGHUR, &LANG_UKRAINIAN, &LANG_UPPER_SORBIAN, &LANG_URDU, &LANG_USER_DEFAULT, &LANG_UZBEK, &LANG_VIETNAMESE, &LANG_WELSH, &LANG_WOLOF, &LANG_XHOSA, &LANG_YAKUT,
                &LANG_YI, &LANG_YORUBA, &LANG_ZULU
                
                SubLanguage equates:
                
                &SUBLANG_AFRIKAANS_SOUTH_AFRICA, &SUBLANG_ALBANIAN_ALBANIA, &SUBLANG_ALSATIAN_FRANCE, &SUBLANG_AMHARIC_ETHIOPIA, &SUBLANG_ARABIC_ALGERIA, &SUBLANG_ARABIC_BAHRAIN, &SUBLANG_ARABIC_EGYPT, &SUBLANG_ARABIC_IRAQ,
                &SUBLANG_ARABIC_JORDAN, &SUBLANG_ARABIC_KUWAIT, &SUBLANG_ARABIC_LEBANON, &SUBLANG_ARABIC_LIBYA, &SUBLANG_ARABIC_MOROCCO, &SUBLANG_ARABIC_OMAN, &SUBLANG_ARABIC_QATAR, &SUBLANG_ARABIC_SAUDI_ARABIA, &SUBLANG_ARABIC_SYRIA,
                &SUBLANG_ARABIC_TUNISIA, &SUBLANG_ARABIC_UAE, &SUBLANG_ARABIC_YEMEN, &SUBLANG_ARMENIAN_ARMENIA, &SUBLANG_ASSAMESE_INDIA, &SUBLANG_AZERI_CYRILLIC, &SUBLANG_AZERI_LATIN, &SUBLANG_BASHKIR_RUSSIA, &SUBLANG_BASQUE_BASQUE,
                &SUBLANG_BELARUSIAN_BELARUS, &SUBLANG_BENGALI_BANGLADESH, &SUBLANG_BENGALI_INDIA, &SUBLANG_BOSNIAN_BOSNIA_HERZEGOVINA_CYRILLIC, &SUBLANG_BOSNIAN_BOSNIA_HERZEGOVINA_LATIN, &SUBLANG_BRETON_FRANCE, &SUBLANG_BULGARIAN_BULGARIA,
                &SUBLANG_CATALAN_CATALAN, &SUBLANG_CHINESE_HONGKONG, &SUBLANG_CHINESE_MACAU, &SUBLANG_CHINESE_SIMPLIFIED, &SUBLANG_CHINESE_SINGAPORE, &SUBLANG_CHINESE_TRADITIONAL, &SUBLANG_CORSICAN_FRANCE,
                &SUBLANG_CROATIAN_BOSNIA_HERZEGOVINA_LATIN, &SUBLANG_CROATIAN_CROATIA, &SUBLANG_CUSTOM_DEFAULT, &SUBLANG_CUSTOM_UNSPECIFIED, &SUBLANG_CZECH_CZECH_REPUBLIC, &SUBLANG_DANISH_DENMARK, &SUBLANG_DARI_AFGHANISTAN,
                &SUBLANG_DEFAULT, &SUBLANG_DIVEHI_MALDIVES, &SUBLANG_DUTCH, &SUBLANG_DUTCH_BELGIAN, &SUBLANG_ENGLISH_AUS, &SUBLANG_ENGLISH_BELIZE, &SUBLANG_ENGLISH_CAN, &SUBLANG_ENGLISH_CARIBBEAN, &SUBLANG_ENGLISH_EIRE,
                &SUBLANG_ENGLISH_INDIA, &SUBLANG_ENGLISH_JAMAICA, &SUBLANG_ENGLISH_MALAYSIA, &SUBLANG_ENGLISH_NZ, &SUBLANG_ENGLISH_PHILIPPINES, &SUBLANG_ENGLISH_SINGAPORE, &SUBLANG_ENGLISH_SOUTH_AFRICA, &SUBLANG_ENGLISH_TRINIDAD,
                &SUBLANG_ENGLISH_UK, &SUBLANG_ENGLISH_US, &SUBLANG_ENGLISH_ZIMBABWE, &SUBLANG_ESTONIAN_ESTONIA, &SUBLANG_FAEROESE_FAROE_ISLANDS, &SUBLANG_FILIPINO_PHILIPPINES, &SUBLANG_FINNISH_FINLAND, &SUBLANG_FRENCH, &SUBLANG_FRENCH_BELGIAN,
                &SUBLANG_FRENCH_CANADIAN, &SUBLANG_FRENCH_LUXEMBOURG, &SUBLANG_FRENCH_MONACO, &SUBLANG_FRENCH_SWISS, &SUBLANG_FRISIAN_NETHERLANDS, &SUBLANG_GALICIAN_GALICIAN, &SUBLANG_GEORGIAN_GEORGIA, &SUBLANG_GERMAN,
                &SUBLANG_GERMAN_AUSTRIAN, &SUBLANG_GERMAN_LIECHTENSTEIN, &SUBLANG_GERMAN_LUXEMBOURG, &SUBLANG_GERMAN_SWISS, &SUBLANG_GREEK_GREECE, &SUBLANG_GREENLANDIC_GREENLAND, &SUBLANG_GUJARATI_INDIA, &SUBLANG_HAUSA_NIGERIA_LATIN,
                &SUBLANG_HEBREW_ISRAEL, &SUBLANG_HINDI_INDIA, &SUBLANG_HUNGARIAN_HUNGARY, &SUBLANG_ICELANDIC_ICELAND, &SUBLANG_IGBO_NIGERIA, &SUBLANG_INDONESIAN_INDONESIA, &SUBLANG_INUKTITUT_CANADA, &SUBLANG_INUKTITUT_CANADA_LATIN,
                &SUBLANG_IRISH_IRELAND, &SUBLANG_ITALIAN, &SUBLANG_ITALIAN_SWISS, &SUBLANG_JAPANESE_JAPAN, &SUBLANG_KANNADA_INDIA, &SUBLANG_KASHMIRI_INDIA, &SUBLANG_KASHMIRI_SASIA, &SUBLANG_KAZAK_KAZAKHSTAN, &SUBLANG_KHMER_CAMBODIA,
                &SUBLANG_KICHE_GUATEMALA, &SUBLANG_KINYARWANDA_RWANDA, &SUBLANG_KONKANI_INDIA, &SUBLANG_KOREAN, &SUBLANG_KYRGYZ_KYRGYZSTAN, &SUBLANG_LAO_LAO, &SUBLANG_LATVIAN_LATVIA, &SUBLANG_LITHUANIAN, &SUBLANG_LITHUANIAN_CLASSIC,
                &SUBLANG_LOWER_SORBIAN_GERMANY, &SUBLANG_LUXEMBOURGISH_LUXEMBOURG, &SUBLANG_MACEDONIAN_MACEDONIA, &SUBLANG_MALAY_BRUNEI_DARUSSALAM, &SUBLANG_MALAY_MALAYSIA, &SUBLANG_MALAYALAM_INDIA, &SUBLANG_MALTESE_MALTA,
                &SUBLANG_MAORI_NEW_ZEALAND, &SUBLANG_MAPUDUNGUN_CHILE, &SUBLANG_MARATHI_INDIA, &SUBLANG_MOHAWK_MOHAWK, &SUBLANG_MONGOLIAN_CYRILLIC_MONGOLIA, &SUBLANG_MONGOLIAN_PRC, &SUBLANG_NEPALI_INDIA, &SUBLANG_NEPALI_NEPAL,
                &SUBLANG_NEUTRAL, &SUBLANG_NORWEGIAN_BOKMAL, &SUBLANG_NORWEGIAN_NYNORSK, &SUBLANG_OCCITAN_FRANCE, &SUBLANG_ORIYA_INDIA, &SUBLANG_PASHTO_AFGHANISTAN, &SUBLANG_PERSIAN_IRAN, &SUBLANG_POLISH_POLAND, &SUBLANG_PORTUGUESE,
                &SUBLANG_PORTUGUESE_BRAZILIAN, &SUBLANG_PUNJABI_INDIA, &SUBLANG_QUECHUA_BOLIVIA, &SUBLANG_QUECHUA_ECUADOR, &SUBLANG_QUECHUA_PERU, &SUBLANG_ROMANIAN_ROMANIA, &SUBLANG_ROMANSH_SWITZERLAND, &SUBLANG_RUSSIAN_RUSSIA,
                &SUBLANG_SAMI_INARI_FINLAND, &SUBLANG_SAMI_LULE_NORWAY, &SUBLANG_SAMI_LULE_SWEDEN, &SUBLANG_SAMI_NORTHERN_FINLAND, &SUBLANG_SAMI_NORTHERN_NORWAY, &SUBLANG_SAMI_NORTHERN_SWEDEN, &SUBLANG_SAMI_SKOLT_FINLAND,
                &SUBLANG_SAMI_SOUTHERN_NORWAY, &SUBLANG_SAMI_SOUTHERN_SWEDEN, &SUBLANG_SANSKRIT_INDIA, &SUBLANG_SERBIAN_BOSNIA_HERZEGOVINA_CYRILLIC, &SUBLANG_SERBIAN_BOSNIA_HERZEGOVINA_LATIN, &SUBLANG_SERBIAN_CROATIA,
                &SUBLANG_SERBIAN_CYRILLIC, &SUBLANG_SERBIAN_LATIN, &SUBLANG_SERBO_CROATIAN_CYRILLIC, &SUBLANG_SERBO_CROATIAN_LATIN, &SUBLANG_SINDHI_AFGHANISTAN, &SUBLANG_SINDHI_INDIA, &SUBLANG_SINDHI_PAKISTAN, &SUBLANG_SINHALESE_SRI_LANKA,
                &SUBLANG_SLOVAK_SLOVAKIA, &SUBLANG_SLOVENIAN_SLOVENIA, &SUBLANG_SOTHO_NORTHERN_SOUTH_AFRICA, &SUBLANG_SPANISH, &SUBLANG_SPANISH_ARGENTINA, &SUBLANG_SPANISH_BOLIVIA, &SUBLANG_SPANISH_CHILE, &SUBLANG_SPANISH_COLOMBIA,
                &SUBLANG_SPANISH_COSTA_RICA, &SUBLANG_SPANISH_DOMINICAN_REPUBLIC, &SUBLANG_SPANISH_ECUADOR, &SUBLANG_SPANISH_EL_SALVADOR, &SUBLANG_SPANISH_GUATEMALA, &SUBLANG_SPANISH_HONDURAS, &SUBLANG_SPANISH_MEXICAN,
                &SUBLANG_SPANISH_MODERN, &SUBLANG_SPANISH_NICARAGUA, &SUBLANG_SPANISH_PANAMA, &SUBLANG_SPANISH_PARAGUAY, &SUBLANG_SPANISH_PERU, &SUBLANG_SPANISH_PUERTO_RICO, &SUBLANG_SPANISH_URUGUAY, &SUBLANG_SPANISH_US,
                &SUBLANG_SPANISH_VENEZUELA, &SUBLANG_SWAHILI_KENYA, &SUBLANG_SWEDISH, &SUBLANG_SWEDISH_FINLAND, &SUBLANG_SYRIAC_SYRIA, &SUBLANG_SYS_DEFAULT, &SUBLANG_TAJIK_TAJIKISTAN, &SUBLANG_TAMAZIGHT_ALGERIA_LATIN,
                &SUBLANG_TAMIL_INDIA, &SUBLANG_TATAR_RUSSIA, &SUBLANG_TELUGU_INDIA, &SUBLANG_THAI_THAILAND, &SUBLANG_TIBETAN_PRC, &SUBLANG_TIGRIGNA_ERITREA, &SUBLANG_TSWANA_SOUTH_AFRICA, &SUBLANG_TURKISH_TURKEY,
                &SUBLANG_TURKMEN_TURKMENISTAN, &SUBLANG_UI_CUSTOM_DEFAULT, &SUBLANG_UIGHUR_PRC, &SUBLANG_UKRAINIAN_UKRAINE, &SUBLANG_UPPER_SORBIAN_GERMANY, &SUBLANG_URDU_INDIA, &SUBLANG_URDU_PAKISTAN, &SUBLANG_UZBEK_CYRILLIC,
                &SUBLANG_UZBEK_LATIN, &SUBLANG_VIETNAMESE_VIETNAM, &SUBLANG_WELSH_UNITED_KINGDOM, &SUBLANG_WOLOF_SENEGAL, &SUBLANG_XHOSA_SOUTH_AFRICA, &SUBLANG_YAKUT_RUSSIA, &SUBLANG_YI_PRC, &SUBLANG_YORUBA_NIGERIA, &SUBLANG_ZULU_SOUTH_AFRICA, 

                You can also use paramacros or macros to create the set ot language+sublanguage, emulating the MAKELANGID C macro
                Ex:
                    [MAKELANGID | (#1 or (#2 shl 8))] ; where #1 = Language. #2 = Sublanguage
                    

                    mov eax {MAKELANGID &LANG_ENGLISH &SUBLANG_ENGLISH_CAN}
        
        Pointer - A pointer to the data contents of the resource
        
        Size - The size of the contents of the resource.
        
        pNameTypelenght -  lenght (in bytes) of the Named Type. If the type is not identified as string, this member is 0
        pNameType       - Pointer to a Ansi String representing the type name. The type of a windows resource is defined as a integer.
                          However, a customized resource type contains a string marked with BIT31 (08000_0000) in the Type member of this structure.
                          So, to get the actuall strings easier this member points directly to it while the Type member must be ignored.
        pNameRsrclenght -  lenght (in bytes) of the Named Rsrc. If the rsrc is not identified as string, this member is 0
        pNameRsrc       - Pointer to a Ansi String representing the name of the resource.
                          A resource data of a windows resource is defined as a integer. So, to get the actuall strings easier this member points directly to it.        
                
        References:
                http://winapi.freetechsecrets.com/win32/WIN32MAKELANGID.htm
                https://www.curlybrace.com/archive/PE%20File%20Structure.pdf
                https://docs.microsoft.com/en-us/openspecs/windows_protocols/ms-lcid/70feba9f-294e-491e-b6eb-56532684c37f
                https://docs.microsoft.com/en-us/windows/win32/api/winnt/nf-winnt-makelangid
                https://docs.microsoft.com/en-us/windows/win32/intl/language-identifier-constants-and-strings
                https://docs.microsoft.com/en-us/windows/win32/intl/locales-and-languages
                https://docs.microsoft.com/en-us/windows/win32/debug/pe-format
                http://www.csn.ul.ie/~caolan/pub/winresdump/winresdump/doc/pefile2.html
                https://github.com/Alexpux/mingw-w64/blob/master/mingw-w64-tools/widl/include/winnt.h
                https://docs.microsoft.com/en-us/previous-versions/ms809762(v=msdn.10)?redirectedfrom=MSDN
                https://www.instantiations.com/docs/92/pr/wwhelp/wwhimpl/common/html/wwhelp.htm#href=stpr608.html&single=true
                http://atpad.sourceforge.net/languages-ids.txt
                https://docs.microsoft.com/en-us/windows/win32/tablet/using-the-recognizers-collection

        See also: Size_Of_uRsrcList
;;

; See also: Size_Of_uRsrcList

[CustomList.TypeDis 0
 CustomList.NameDis 4
 CustomList.LangDis 8
 CustomList.PointerDis 12
 CustomList.SizeDis 16
 CustomList.pNameTypelenghtDis 20
 CustomList.pNameTypeDis 24
 CustomList.pNameRsrclenghtDis 28
 CustomList.pNameRsrcDis 32]

[Size_Of_CustomList 36]


Proc ClearCustomList:
    Arguments @InputList
    Uses edi
    ;call 'RosMem.ZeroMemory' D@InputList, (MAXRESOURCE*4)
    mov edi D@InputList
    If D$edi <> 0
        call 'RosMem.VMemFree' D$edi
        mov D$edi 0
    End_If
EndP

[RsrcLevel: D$ 0]
[RsrcType: D$ 0]

Proc ReadRosAsmResources:
    Local @RsrcCount, @ListSize, @MemFile, @pCustomListArrayStart
    Uses eax, ecx

    mov D$RsrcType 0
    mov D$RsrcLevel 1 ; always start with resource level 1 on the callback function below
    lea eax D@RsrcCount | mov D$eax 0
    call CountResourcesFromTree D$UserPEStartOfResources, eax
    If D$CustomListArray = 0
        mov eax D@RsrcCount | imul eax Size_Of_CustomList
        ;shl eax 1
        add eax 4 ; added by 4 to we add the CustomListArray.Count member
        Align_On 4 eax
        mov D@ListSize eax
        mov D@MemFile 0 | lea eax D@MemFile
        call 'RosMem.VMemAlloc' eax, D@ListSize
        mov D@pCustomListArrayStart eax
        mov D$CustomListArray eax
        mov ecx eax
        mov eax D@RsrcCount
        mov D$ecx+CustomListArray.CountDis eax
        add D@pCustomListArrayStart CustomListArray.DataDis ; pointer to the 1st array

        ;mov D$CustomList eax
    End_If
    ; custom List is a set of customized resources. Typically these are the ones whose types starts with Strings
    ;call ClearCustomList CustomList
    mov D$RsrcType 0
    mov D$RsrcLevel 1 ; always start with resource level 1 on the callback function below
    call FillCustomListFromResourceTree D$UserPEStartOfResources, D@pCustomListArrayStart
    call CopyStandarTypeResources D$CustomListArray
    If eax = 0 ; No more custom resources. We need to Clean it and release the allocated memory
        call ClearCustomList CustomListArray
    End_If
EndP

; see NewBuildResourceTree

[pImgResStringUTypeString: D$ 0]
[pImgResStringUNameTypeString: D$ 0]

Proc FillCustomListFromResourceTree: ; 'ResourcesStub' For infos.
    Argument @Pointer, @Output
    Local @Array, @Lang, @LangCount, @pImgResDirEntry, @pCustomListEntry, @Type, @NameId
    Uses esi, eax

    mov esi D@Pointer, eax 0, edi D@Output

    movzx eax W$esi+ImgResDir.NumberOfNamedEntriesDis | mov D@Array eax
    movzx eax W$esi+ImgResDir.NumberOfIdEntriesDis | add D@Array eax

    If D@Array = 0
        ExitP ; Something weird happened. Resource directory is completelly empty with no entries whatsoever
    End_If
    ; esi and ebx now points to the IMAGE_RESOURCE_DIRECTORY_ENTRY.
    add esi Size_Of_IMAGE_RESOURCE_DIRECTORY

    ; We need to see if we have a Unicode String Name or a ID
L0:
    lodsd ; load the name ID to eax ; ImgResDirEntry.Name1Dis;IMAGE_RESOURCE_DIRECTORY_ENTRY
    mov D$edi+CustomList.TypeDis eax
    .If D$RsrcType = 0
        mov D$RsrcType eax
        ; Setup a non existant level. This is because some resources contains the 1st type as string
        ; and we need to check later before the loop to reset it to level2 in order to we retrieve the named resources if any
        mov D$RsrcLevel 6
    .End_If

    add edi 4 ; CustomList.NameDis

    Test_If eax 08000_0000 ; If it is a named ID, load the resource strings
        If D$RsrcLevel = 2 ; Save the çointer to named resources from level2
            mov D$pImgResStringUNameTypeString 0
            call Get_IMAGE_RESOURCE_DIR_STRING_U eax, pImgResStringUNameTypeString, D$UserPEStartOfResources
        End_if
    Test_End

    ; Now, load the OffsetToData and save it´s value at eax
    lodsd

    .Test_If eax 08000_0000 ; If the high bit (0x80000000) is set this is a node
        ;inc D$RsrcLevel
        If D$RsrcLevel = 6
            mov D$RsrcLevel 2 ;  reset it to level2 to we grab the rsrc names if any
        End_If
        xor eax 08000_0000 | add eax D$UserPEStartOfResources
        call FillCustomListFromResourceTree eax, edi
        .If D@Array > 1
            ; let´s search from the rest of the array IMAGE_RESOURCE_DIRECTORY_ENTRY.
            ; point to the previous good datatype
            add edi 4
            dec D@Array
            If D$RsrcType <> 0
                move D$edi+CustomList.TypeDis D$RsrcType
                add edi 4
                mov D$RsrcLevel 2
            Else
                move D$RsrcType D$esi
                move D$edi+CustomList.TypeDis D$RsrcType
                mov D$RsrcLevel 1
            End_If
            jmp L0<<
        .Else_If D@Array = 1
            mov D$RsrcType 0
        .End_If

    .Test_Else ; If the high bit (0x80000000) if not set this is a leaf

        mov eax D@Array | mov D@LangCount eax
        ;If D@Array > 1 ; If we have more then 1 it means we have several resources from different language
        ;    mov eax eax
        ;End_If
        ; Points to the start of IMAGE_RESOURCE_DIRECTORY_ENTRY
        sub esi Size_Of_IMAGE_RESOURCE_DIRECTORY_ENTRY ; Start of ImgResDirEntry
         ; Point to the start of CustomList structure. We are at the 3d level (the leaf),
         ; therefore we must decrease edi by 12 (4*3), because we are at CustomList.PointerDis
        sub edi 12; | mov D@pCustomListEntry edi
        mov eax D$edi+CustomList.TypeDis | mov D@Type eax ; Save Type to be used if we have more then 1 language for the same resource
        mov eax D$edi+CustomList.NameDis | mov D@NameId eax ; Save NameId to be used if we have more then 1 language for the same resource

        Do
            ; If we have more then 1 language for the same Resources, fill the type and name accordling to the 1st one (because they are the same)
            mov eax D@Type | mov D$edi+CustomList.TypeDis eax
            mov eax D@NameId | mov D$edi+CustomList.NameDis eax

            call FillRsrcLeafData esi, edi, D$esi+ImgResDirEntry.OffsetToDataDis
            add esi Size_Of_IMAGE_RESOURCE_DIRECTORY_ENTRY
            add edi Size_Of_CustomList
            dec D@LangCount

        Loop_Until D@LangCount  = 0
        sub edi 4 ; bfore exiting, points to the ast member of te Custom Item structure CustomList.pNameRsrcDis
        mov D$RsrcLevel 1 ; always start with resource level 1 on the callback function below

    .Test_End

EndP

____________________________________________________________________________________________

; Fill in the actual resource data
Proc FillRsrcLeafData:
    Arguments @pImgResDirEntry, @pCustomListEntry, @LeafOffsetToData
    Local @Lang
    Uses esi, edi, eax, ecx

    ;mov esi D@Input
    ;mov edi D@Output
    ;mov eax D@DataOffset

    ; get language
    ;mov ecx esi | sub ecx Size_Of_IMAGE_RESOURCE_DIRECTORY_ENTRY
    mov esi D@pImgResDirEntry
    mov ecx D$esi+ImgResDirEntry.Name1Dis | mov D@Lang ecx
    mov edi D@pCustomListEntry
    mov eax D@LeafOffsetToData

    ; initialize the named type and rsrc as zero
    mov D$edi+CustomList.pNameTypelenghtDis 0
    mov D$edi+CustomList.pNameTypeDis 0
    mov D$edi+CustomList.pNameRsrclenghtDis 0
    mov D$edi+CustomList.pNameRsrcDis 0
    mov D$pImgResStringUTypeString 0
    ; Save the pointer to named Type of resources from level1
    Test_If D$edi+CustomList.TypeDis 08000_0000 ; If it is a named Type ID, load the resource strings
        mov D$pImgResStringUTypeString 0
        call Get_IMAGE_RESOURCE_DIR_STRING_U D$edi+CustomList.TypeDis, pImgResStringUTypeString, D$UserPEStartOfResources
    Test_End

    ; Get the size and address of the data
    add eax D$UserPEStartOfResources
    mov esi eax
    lodsd | sub eax D$ResourcesRVA | add eax D$UserPEStartOfResources
    mov ecx D$esi
    mov D$edi+CustomList.SizeDis ecx ; copy it to CustomList.SizeDis
        ;mov D$DummyVar_OldEdi edi
    call ReadResource eax, ecx, edi, D$pImgResStringUTypeString, D$pImgResStringUNameTypeString
        ;If edi <> D$DummyVar_OldEdi
         ;   mov edi D$DummyVar_OldEdi
        ;End_If
    mov D$edi+CustomList.PointerDis eax ; copy the read address to CustomList.PointerDis
    mov eax D@Lang | mov D$edi+CustomList.LangDis eax ; CustomList.LangDis
            ; Point to the last custom list member CustomList.pNameRsrcDis. Cannot point to the next structure,
            ; because it wil already do it in 'D@Array > 1 above'
    ;add edi CustomList.pNameRsrcDis
;    mov D$RsrcLevel 1 ; always start with resource level 1 on the callback function below
    mov D$pImgResStringUTypeString 0
    mov D$pImgResStringUNameTypeString 0


EndP
____________________________________________________________________________________________

; retrieve the pointer to the structure IMAGE_RESOURCE_DIR_STRING_U

Proc Get_IMAGE_RESOURCE_DIR_STRING_U:
    Arguments @pResRVA, @pOutImgResDirStrU, @pRsrc
    Uses esi, edi

    mov esi D@pResRVA
    mov edi D@pOutImgResDirStrU
    and esi 07ff_ffff | add esi D@pRsrc
    mov D$edi esi

EndP
____________________________________________________________________________________________

; get the total amount of resources of the PE from the rsrc section
; result in OutputCount

Proc CountResourcesFromTree:
    Argument @Pointer, @OutputCount
    Local @Array, @Lang
    Uses esi, ebx, eax

    mov esi D@Pointer, eax 0, edi D@OutputCount

    movzx eax W$esi+ImgResDir.NumberOfNamedEntriesDis | mov D@Array eax
    movzx eax W$esi+ImgResDir.NumberOfIdEntriesDis | add D@Array eax

    If D@Array = 0
        ExitP ; Something weird happened. Resource directory is completelly empty with no entries whatsoever
    End_If

    ; esi and ebx now points to the IMAGE_RESOURCE_DIRECTORY_ENTRY.
    add esi Size_Of_IMAGE_RESOURCE_DIRECTORY

    ; We need to see if we have a Unicode String Name or a ID
L0:
    lodsd ; load the name ID to eax ; ImgResDirEntry.Name1Dis;IMAGE_RESOURCE_DIRECTORY_ENTRY
    mov edx eax

    .If D$RsrcType = 0
        mov D$RsrcType edx
        ; Setup a non existant level. This is because some resources contains the 1st type as string
        ; and we need to check later before the loop to reset it to level2 in order to we retrieve the named resources if any
        mov D$RsrcLevel 6
    .End_If

    ; Now, load the OffsetToData and save it´s value at eax
    lodsd

    .Test_If eax 08000_0000 ; If the high bit (0x80000000) is set this is a node
        If D$RsrcLevel = 6
            mov D$RsrcLevel 2 ;  reset it to level2 to we grab the rsrc names if any
        End_If
        xor eax 08000_0000 | add eax D$UserPEStartOfResources
        call CountResourcesFromTree eax, edi
        .If D@Array > 1
            ; let´s search from the rest of the array IMAGE_RESOURCE_DIRECTORY_ENTRY.
            ; point to the previous good datatype
            dec D@Array
            If D$RsrcType <> 0
                mov D$RsrcLevel 2
            Else
                move D$RsrcType D$esi
                mov D$RsrcLevel 1
            End_If
            jmp L0<<
        .Else_If D@Array = 1
            mov D$RsrcType 0
        .End_If

    .Test_Else ; If the high bit (0x80000000) is not set this is a leaf

        ; we are in the leaf
        If D@Array > 1
            mov eax D@Array
            add D$edi eax
        Else
            inc D$edi ; increment counter
        End_If
        mov D$RsrcLevel 1 ; always start with resource level 1 on the callback function below
    .Test_End

EndP
____________________________________________________________________________________________

; Copy Standard Type resources from CustomList to each list (AviList, BitmapList,MenuList, etc)

; See readresource
;;
    InputList (in/out) - Pointer to a CustomList structure Array that will be used to fill the resources and also will be reordered (iif needed) after usage.
;;

Proc CopyStandarTypeResources:
    Arguments @InputStruct
    Local @ResID, @CustomRsrcCount, @CurRsrcCount, @pTypeString, @InputList, @iCount
    Uses esi, edi, edx, ecx

    mov esi D@InputStruct
    mov eax D$esi+CustomListArray.CountDis | mov D@iCount eax | mov D@CustomRsrcCount eax
    add esi CustomListArray.DataDis ; Point to the actual Start of Array
    mov D@InputList esi
    ;mov edi esi
    .Do
        mov eax D$esi+CustomList.TypeDis |  mov D@ResID eax
        .Test_If eax BIT31
            mov eax D$esi+CustomList.pNameTypeDis | mov D@pTypeString eax
            call strcmp {B$ 'AVI', 0}, eax
            ..If eax = 0
                If D$esi+CustomList.TypeDis <> RT_AVI ; we may have a resources without the normal rosasm avi type
                    mov D$esi+CustomList.TypeDis RT_AVI
                End_If
            ..Else ; check for wave files
                call strcmp {B$ 'WAVE', 0}, D@pTypeString
                .If eax = 0
                    If D$esi+CustomList.TypeDis <> RT_WAVE ; we may have a resources without the normal rosasm wave type
                        mov D$esi+CustomList.TypeDis RT_WAVE
                    End_If
                .End_If
            ..End_If
        .Test_End
        add esi Size_Of_CustomList
        dec D@iCount
    .Loop_Until D@iCount = 0

    ; see GetTotalresourcesFromType
;    call SetupRsrcFromCustomList D@InputList, AviList, AviListPtr, RT_AVI, MAXAVI
    call GetTypeCountFromCustomList D@InputList, RT_AVI
    If eax <> 0
        call FillResourceTypeList D@InputList, AviList, AviListPtr, RT_AVI, MAXAVI
    End_If

    call SetupRsrcFromCustomList D@InputList, WaveList, WaveListPtr, RT_WAVE, MAXWAVE
;    call GetTypeCountFromCustomList D@InputList, RT_WAVE
;    call FillResourceTypeList D@InputList, WaveList, WaveListPtr, RT_WAVE, MAXWAVE

    call GetTypeCountFromCustomList D@InputList, &RT_CURSOR
    call FillResourceTypeList D@InputList, CursorList, CursorListPtr, &RT_CURSOR, MAXCURSOR

    call GetTypeCountFromCustomList D@InputList, &RT_GROUP_CURSOR
    call FillResourceTypeList D@InputList, GroupCursorList, GroupCursorListPtr, &RT_GROUP_CURSOR, MAXCURSOR

    call SetupRsrcFromCustomList D@InputList, BitmapList, BitmapListPtr, &RT_BITMAP, MAXBITMAP
    ;call GetTypeCountFromCustomList D@InputList, &RT_BITMAP
    ;call FillResourceTypeList D@InputList, BitmapList, BitmapListPtr, &RT_BITMAP, MAXBITMAP

    call GetTypeCountFromCustomList D@InputList, &RT_MENU
    call FillResourceTypeList D@InputList, MenuList, MenuListPtr, &RT_MENU, MAXMENU

    call GetTypeCountFromCustomList D@InputList, &RT_DIALOG
    call FillResourceTypeList D@InputList, DialogList, DialogListPtr, &RT_DIALOG, MAXDIALOG

    ;call GetTypeCountFromCustomList D@InputList, &RT_STRING
    ;call FillResourceTypeList D@InputList, StringsList, StringsListPtr, &RT_STRING, MAXSTRINGS
    call SetupRsrcFromCustomList D@InputList, StringsList, StringsListPtr, &RT_STRING, MAXSTRINGS

    call GetTypeCountFromCustomList D@InputList, &RT_RCDATA
    call FillResourceTypeList D@InputList, RCdataList, RCdataListPtr, &RT_RCDATA, MAXRCDATA

    ;call GetTypeCountFromCustomList D@InputList, &RT_MANIFEST
    ;call FillResourceTypeList D@InputList, ManifestList, ManifestListPtr, &RT_MANIFEST, MAXMANIFEST
    call SetupRsrcFromCustomList D@InputList, ManifestList, ManifestListPtr, &RT_MANIFEST, MAXMANIFEST


;    call GetTypeCountFromCustomList D@InputList, &RT_ICON
;    call FillResourceTypeList D@InputList, IconList, IconListPtr, &RT_ICON, MAXICON

    call SetupRsrcFromCustomList D@InputList, IconList, IconListPtr, &RT_ICON, MAXICON
;;
    ; Erase the First Icon, Which is the Main One (elsewhere...)
    mov edi D$IconList | add edi CustomListArray.DataDis
    If D$edi+RosAsm_Rsrc_Data.IdDis = 1
        call 'RosMem.VMemFree' D$IconList+RosAsm_Rsrc_Data.PtrDis | mov D$IconList+RosAsm_Rsrc_Data.PtrDis 0
        ;VirtualFree D$IconList+45
        xor edx edx
        mov esi IconList | mov edi esi | add esi Size_Of_RosAsm_Rsrc_Data
        mov ecx MAXICON | dec ecx | imul ecx Size_Of_RosAsm_Rsrc_Data
        call 'RosMem.FastMemcpy' edi, esi, ecx
        On D$IconListPtr > IconList, sub D$IconListPtr Size_Of_RosAsm_Rsrc_Data
    End_If
;;
    ;call GetTypeCountFromCustomList D@InputList, &RT_GROUP_ICON
    ;call FillResourceTypeList D@InputList, GroupIconList, GroupIconListPtr, &RT_GROUP_ICON, MAXICON

    call SetupRsrcFromCustomList D@InputList, GroupIconList, GroupIconListPtr, &RT_GROUP_ICON, MAXICON

    ; Erase the First GroupIcon, Which is the Main One (elsewhere...)
    call DeleteIconGroupByID D$GroupIconList, D$IconList, 1
;;

    If D$GroupIconList+RosAsm_Rsrc_Data.IdDis = 1
        call 'RosMem.VMemFree' D$GroupIconList+RosAsm_Rsrc_Data.PtrDis | mov D$GroupIconList+RosAsm_Rsrc_Data.PtrDis 0
        xor edx edx
        mov esi GroupIconList | mov edi esi | add esi Size_Of_RosAsm_Rsrc_Data
        mov ecx MAXICON | dec ecx | imul ecx Size_Of_RosAsm_Rsrc_Data
        call 'RosMem.FastMemcpy' edi, esi, ecx
        On D$GroupIconListPtr > GroupIconList, sub D$GroupIconListPtr Size_Of_RosAsm_Rsrc_Data
    End_If
;;

    ; Remove "standard" resources from CustomList:

    mov esi D@InputList
    mov edi D@CustomRsrcCount
    mov D@CurRsrcCount edi ; make a copy of the total amount of resources to see if we wil need to sort it or not
    .While edi <> 0
        .If_And D$esi+CustomList.TypeDis >= &RT_CURSOR, D$esi+CustomList.TypeDis <= &RT_STRING
            call 'RosMem.FastZeroMem' esi, Size_Of_CustomList
            dec D@CurRsrcCount ; since we delete the resource, we need to decrease it from the total amont
        .Else_If_Or D$esi+CustomList.TypeDis = RT_AVI, D$esi+CustomList.TypeDis = RT_WAVE, D$esi+CustomList.TypeDis = &RT_RCDATA,
                    D$esi+CustomList.TypeDis = &RT_GROUP_CURSOR, D$esi+CustomList.TypeDis = &RT_GROUP_ICON, D$esi+CustomList.TypeDis = &RT_MANIFEST
            call 'RosMem.FastZeroMem' esi, Size_Of_CustomList
            dec D@CurRsrcCount ; since we delete the resource, we need to decrease it from the total amont
        ;.Else
         ;   call 'RosMem.FastZeroMem' esi, Size_Of_CustomList
          ;  dec D@CurRsrcCount ; since we delete the resource, we need to decrease it from the total amont
        .End_If
        add esi Size_Of_CustomList
        dec edi
    .End_While

    .If D@CurRsrcCount <> 0 ; We only sort it if we actually have some custom resource
        call 'FastCRT.qsort' D@InputList, D@CustomRsrcCount, Size_Of_CustomList, CallRsrcSort ; Size_Of_uRsrcList
        mov eax D@CustomRsrcCount
        If eax <> D@CurRsrcCount ; If the current amount of array is different then the total, it means we cleaned it
                                 ; and since we ordereed the CustomList, it also means that the 1st structures starts with 0.
                                 ; Therefore, we need to remove the 1st 0 structures completelly (unless we fix the callback of qsort later)

            ; Points to the start of non zero customlist structure
            sub eax D@CurRsrcCount | imul eax Size_Of_CustomList
            mov edi D@InputList | add edi eax

            ; count the total size of the current non zero structure (in bytes)
            mov eax D@CurRsrcCount | imul eax Size_Of_CustomList
            ; and copy it to the start of the customlist
            call 'RosMem.FastMemcpy' D@InputList, edi, eax
        End_If
    .End_If

    mov eax D@CurRsrcCount
    mov esi D@InputStruct;D@pCustomListArrayCnt
    mov D$esi+CustomListArray.CountDis eax

EndP
____________________________________________________________________________________________

Proc GetTypeCountFromCustomList:
    Arguments @InputList, @ResType
    Uses esi, edx

    xor eax eax
    mov esi D@InputList
    While D$esi <> 0
        mov edx D@ResType
        If D$esi+CustomList.TypeDis = edx
            inc eax
        End_If
        add esi Size_Of_CustomList
    End_While

EndP
____________________________________________________________________________________________

;;
    This function Create a List of resource type accordying to the ones found in CustomList
    The resources created are the ones to be used in edition, such as bitmap, avi, dialogs and so on.
;;

Proc SetupRsrcFromCustomList:
    Arguments @InputList, @OutputList, @OutputListPtr, @ResType, @MaxResource
    Local @MemFile, @ListSize, @TypeCount
    Uses ecx

    ; 1st we see how many resources we have from a given type
    call GetTypeCountFromCustomList D@InputList, D@ResType
    .If eax <> 0
        mov D@TypeCount eax
        ;mov eax D@RsrcCount |
        mov eax D@MaxResource ; comment out this later. For now we are seetting a limit for the resources but it´s not desired to we have limits and huuge memory being allocated unecessarily
        imul eax Size_Of_RosAsm_Rsrc_Data
        add eax 4 ; added by 4 to we add the CustomListArray.Count member
        Align_On 4 eax
        mov D@ListSize eax

        mov D@MemFile 0 | lea eax D@MemFile
        call 'RosMem.VMemAlloc' eax, D@ListSize
        mov ecx D@OutputList | mov D$ecx eax
        mov ecx D@TypeCount | mov D$eax+CustomListArray.CountDis ecx
        add eax CustomListArray.DataDis
        ;mov D@pCustomListArrayStart eax
        call FillResourceTypeList D@InputList, eax, D@OutputListPtr, D@ResType, D@MaxResource
    .End_If

EndP

____________________________________________________________________________________________

;;
    InputList - The Start of the Resource List structure  (Always begins at the same as CustomList.TypeDis. Need to review this later
    OutputList - Stores the Start of the resources Array of structures, such as StringsList, BitMapList etc (always starts after CustomListArray.DataDis)
    OutputListPtr - Stored the end of the resouces Array of structure, such as StringsList, BitMapList etc
;;

Proc FillResourceTypeList:
    Arguments @InputList, @OutputList, @OutputListPtr, @ResType, @MaxResource
    Uses esi, edi, edx, eax

    ; Clear the output list
    mov eax D@MaxResource | shl eax 2
    call 'RosMem.FastZeroMem' D@OutputList, eax

    mov esi D@InputList, edi D@OutputList
    While D$esi <> 0
        mov edx D@ResType
        If D$esi+CustomList.TypeDis = edx
            move D$edi+RosAsm_Rsrc_Data.IdDis D$esi+CustomList.NameDis ; copy Name only
            move D$edi+RosAsm_Rsrc_Data.PtrDis D$esi+CustomList.PointerDis ; copy Pointer only
            move D$edi+RosAsm_Rsrc_Data.SizeDis D$esi+CustomList.SizeDis ; copy size only
            add edi Size_Of_RosAsm_Rsrc_Data
        End_If
        add esi Size_Of_CustomList
    End_While

    mov edx D@OutputListPtr
    mov D$edx edi

EndP

____________________________________________________________________________________________

; In esi: source Unicode string entry ptr
; In edi: destination ptr
; In ebx: dest String size ptr (including null)

;;
    pResRVA (in) = Resources RVA of the string resource. We need to remove the BIT31 from it.
    pOutput (out) = Destination Pointer
    pOutputLenght (out) = Destination String size ptr (including null terminating)
    pRsrc (In)= Pointer to the User Pe Start of the resources in memory "UserPEStartOfResources"
;;


; see UnicodeStringCopy
Proc LoadRsrcIDString:
    Arguments @pResRVA, @pOutput, @pOutputLenght, @pRsrc
    Uses eax, ecx, esi, edi, ebx

    mov esi D@pResRVA
    mov edi D@pOutput
    mov ebx D@pOutputLenght

    and esi 07ff_ffff | add esi D@pRsrc
    mov eax 0
    lodsw
    mov ecx eax, D$ebx eax | inc D$ebx ; Include null termination
    While ecx <> 0
        lodsw | stosb
        dec ecx
    End_While
    mov eax &NULL | stosb


EndP

____________________________________________________________________________________________

[MissingResource: ?]
; ON eax it will return the Pointer to the Loaded Data
; see ReleaseOneResourceMemory
Proc ReadResource:
    Arguments @pRsrc, @RsrcSize, @pCustomList, @pNamedType, @pNamedRsrc
    Local @TmpMemBuff, @pMemBuff, @NamedTypeLenght, @StringLenght
    Uses edi, ecx, edx, esi
    ; In eax: ptr to resource to read
    ; In ecx: size of data
    ; Out eax: Pointer to loaded data
;inc D$DummyRoutine

;If D$DummyRoutine = 4
 ;   mov eax eax
;End_If
    mov B$MissingResource &FALSE

    mov eax D@pRsrc

    If_Or eax < D$UserPeStart, eax > D$UserPeEnd
        ;jmp DisFail
        call DisFail
        ExitP
    End_If

    mov D@NamedTypeLenght 0
    If D@pNamedType <> 0
        mov edi D@pNamedType
        movzx eax W$edi+ImgResDirStringU.Length1Dis ; Pointer to IMAGE_RESOURCE_DIR_STRING_U and get the size of the Unicode String
        mov D@NamedTypeLenght eax ; The lenght of the unicode string is the total amount of Words and not bytes
    End_If

    mov D@StringLenght 0
    If D@pNamedRsrc <> 0
        mov edi D@pNamedRsrc
        movzx eax W$edi+ImgResDirStringU.Length1Dis ; Pointer to IMAGE_RESOURCE_DIR_STRING_U and get the size of the Unicode String
        mov D@StringLenght eax ; The lenght of the unicode string is the total amount of Words and not bytes
    End_If

    ; Allocate space for data+id's strings
    mov ecx D@RsrcSize
    add ecx D@NamedTypeLenght | inc ecx
    add ecx D@StringLenght | inc ecx
    Align_On 4 ecx
    ;add ecx D@NameStringSize
    mov D@TmpMemBuff 0 | lea eax D@TmpMemBuff
    call 'RosMem.VMemAlloc' eax, ecx
    mov edi eax | mov D@pMemBuff eax
    ; Copy data
    call 'RosMem.FastMemcpy' eax, D@pRsrc, D@RsrcSize
    add edi D@RsrcSize

    If D@pNamedType <> 0
        mov ecx D@pCustomList
        mov eax D@NamedTypeLenght | mov D$ecx+CustomList.pNameTypelenghtDis eax
        mov D$ecx+CustomList.pNameTypeDis edi
        mov ecx D@pNamedType | add ecx 2
        ; convert Unicode string to Ansi
        call UnicodetoAnsiEx ecx, edi, D@NamedTypeLenght, &FALSE
        add edi eax | inc edi
    End_If

    If D@pNamedRsrc <> 0
        mov ecx D@pCustomList
        mov eax D@StringLenght | mov D$ecx+CustomList.pNameRsrclenghtDis eax
        mov D$ecx+CustomList.pNameRsrcDis edi
        mov ecx D@pNamedRsrc | add ecx 2
        ; convert Unicode string to Ansi
        ;call 'FastCRT.UnicodetoAnsiEx' ecx, edi, D@StringLenght, &FALSE
        call UnicodetoAnsiEx ecx, edi, D@StringLenght, &FALSE
        add edi eax; | inc edi
        ; Copy strings ; IMAGE_RESOURCE_DIR_STRING_U
        ;call 'RosMem.FastMemcpy' edi, D@pTypeString, D@StringLenght
        ;add edi D@StringLenght
        mov B$edi 0
    End_If

    mov eax D@pMemBuff

EndP

____________________________________________________________________________________________

;[DummyRoutine: D$ 0]

Proc UnicodetoAnsiEx:
    Arguments @pszUnicode, @pszAscii, @UnicodeLenght, @GetSize
    Local @pTempAnsi, @pAnsi, @ReturnedVal
    Uses ecx, edx

    xor eax eax
    On D@pszAscii = 0, ExitP
    On D@pszUnicode = 0, ExitP

    .If D@GetSize <> 0
        call 'KERNEL32.WideCharToMultiByte' &CP_ACP, 0, D@pszUnicode, D@UnicodeLenght, 0, 0, &NULL, &FALSE
        ExitP
    .End_If

    lea ecx D@pTempAnsi | mov D$ecx 0
    call 'RosMem.VMemAlloc' ecx, D@UnicodeLenght
    If eax = 0
        mov ecx D@pszAscii
        mov B$ecx 0 | ExitP
    End_If
    mov D@pAnsi eax

    call 'KERNEL32.WideCharToMultiByte' &CP_ACP, 0, D@pszUnicode, D@UnicodeLenght, D@pAnsi, D@UnicodeLenght, &NULL, &FALSE
    If eax = 0
        call 'RosMem.VMemFree' D@pAnsi
        mov D@ReturnedVal 0
    Else
        mov D@ReturnedVal eax
        call 'RosMem.FastMemcpy' D@pszAscii, D@pAnsi, eax
        call 'RosMem.VMemFree' D@pAnsi
    End_If

    mov eax D@ReturnedVal

EndP

____________________________________________________________________________________________

; All the resources lists are in format Name/Pointer/Size except:
; CustomList, wich is Type/Name/Lang/Pointer/Size
; Now, we will fill uRsrcList with format Type/Name/Lang/Pointer/Size
; and then will sort it.
; See also CopyStandarTypeResources

; During edition, all resources uses RsrcList structure. See: Size_Of_RsrcList
Proc NewTemporaryFillRsrcList:
    Arguments @pRsrcList
    Uses edi, edx, ebx, ecx

    mov edi D@pRsrcList | mov D$edi 0
    call FillDefaultCustomResource D$CustomListArray, edi, 0, 0
    call FillDefaultResource AviList, eax, RT_AVI, Language
    ;call FillDefaultResource WaveList, eax, RT_WAVE, Language
    call FillDefaultResource2 D$WaveList, eax, RT_WAVE, Language
    call FillDefaultResource CursorList, eax, &RT_CURSOR, Language
    call FillDefaultResource2 D$BitMapList, eax, &RT_BITMAP, Language
    mov edi eax

    ; Store default icon if user didn't edit any (or user defined if any):
    If D$NoMainIcon = &FALSE
        mov D$edi+uRsrcList.TypeDis &RT_ICON
        mov D$edi+uRsrcList.NameIdDis ID_Icon
        mov D$edi+uRsrcList.LanguageDis Language
        mov D$edi+uRsrcList.DataPointerDis Default_iIconHeader
        mov eax Default_IconEnd | sub eax Default_iIconHeader | mov D$edi+uRsrcList.SizeDis eax
        add edi Size_Of_uRsrcList
    End_If

    ;call FillDefaultResource IconList, edi, &RT_ICON, Language
    call FillDefaultResource2 D$IconList, edi, &RT_ICON, Language
    call FillDefaultResource MenuList, eax, &RT_MENU, Language
    call FillDefaultResource DialogList, eax, &RT_DIALOG, Language
    ;call FillDefaultResource StringsList, eax, &RT_STRING, Language
    call FillDefaultResource2 D$StringsList, eax, &RT_STRING, Language
    ;call FillDefaultResource RcDataList, eax, &RT_RCDATA, Language
    call FillDefaultResource2 D$RcDataList, eax, &RT_RCDATA, Language
    ;call FillDefaultResource ManifestList, eax, &RT_MANIFEST, Language
    call FillDefaultResource2 D$ManifestList, eax, &RT_MANIFEST, Language
    ;call FillDefaultResource GroupCursorList, eax, &RT_GROUP_CURSOR, Language
    call FillDefaultResource GroupCursorList, eax, &RT_GROUP_CURSOR, Language
    mov edi eax

    If D$NoMainIcon = &FALSE
        mov D$edi+uRsrcList.TypeDis &RT_GROUP_ICON
        mov D$edi+uRsrcList.NameIdDis ID_Group_Icon
        mov D$edi+uRsrcList.LanguageDis Language
        ;mov D$edi+uRsrcList.DataPointerDis uGroupIcon
        mov D$edi+uRsrcList.DataPointerDis Default_GroupIcon
        mov eax Default_uGroupIconEnd | sub eax Default_GroupIcon | mov D$edi+uRsrcList.SizeDis eax
        add edi Size_Of_uRsrcList
    End_If

    ;call FillDefaultResource GroupIconList, edi, &RT_GROUP_ICON, Language
    call FillDefaultResource2 D$GroupIconList, edi, &RT_GROUP_ICON, Language
    ; ready for backward read. So the starting point is at the last uRsrcList.SizeDis
    ;mov D@RsrcListEnd eax
    ;mov edi eax | sub edi 4 | mov D$uRsrcListPtr edi
    mov edi eax; | sub edi 4 | mov D$uRsrcListPtr edi

    ; Close this List, because, in case user would have deleted some Resources, there
    ; could be old Records here, from a previous [Compile]:
    ; So, in practise, clean the remaining last uRsrcList structure

    mov D$eax+uRsrcList.TypeDis 0
    mov D$eax+uRsrcList.NameIdDis 0
    mov D$eax+uRsrcList.LanguageDis 0
    mov D$eax+uRsrcList.DataPointerDis 0
    mov D$eax+uRsrcList.SizeDis 0

    ; Sort uRsrcList Table by Type, then by name and then by lang:
    ; calculate the amount of element on the array of uRsrcList structures
    xor edx edx
    ;sub eax uRsrcList | mov ecx Size_Of_uRsrcList | div ecx
    sub eax D@pRsrcList | mov ecx Size_Of_uRsrcList | div ecx
    ;call 'FastCRT.qsort' uRsrcList, eax, Size_Of_uRsrcList, CallRsrcSort
    ;call nrQsortAEx uRsrcList, eax, Size_Of_uRsrcList, CallRsrcFullSort

    ;call nrQsortAEx D@pRsrcList, eax, Size_Of_uRsrcList, CallRsrcSort
    call 'FastCRT.qsort' uRsrcList, eax, Size_Of_uRsrcList, CallRsrcSort

    ; return the end of the rsrclist
    mov eax edi;D@RsrcListEnd

EndP
____________________________________________________________________________________________

; Sort uRsrcList Table by Type, then by name and then by lang:
[SORT_ORDER_ASCENDING 0-1] ;  ascending order when they are arranged from the smallest to the largest number. E.g. 5, 9, 13, 17 and 21 are arranged in ascending order.
[SORT_ORDER_DESCENDING 1] ; descending order when they are arranged from the largest to the smallest number. E.g. 25, 21, 17, 13 and 9 are arranged in descending order.
[SORT_ORDER_EQUAL 0]

; See also: CallRsrcFullSort to rerorder everything, including the Types of resoruces
Proc CallRsrcSort:
    Arguments @PreviousElement, @NextElement
    Local @PreviousType, @NextType, @IsNextIdString, @IsPrevIdString,
          @Return
    Uses ecx, edx, ebx

    ; 1st sort it by type

    mov D@IsNextIdString &FALSE
    mov ecx D@NextElement
    mov eax D$ecx+uRsrcList.TypeDis | mov D@NextType eax
    .If_Or eax = RT_AVI, eax = RT_WAVE
    .Else
        Test_If eax BIT31
            mov D@IsNextIdString &TRUE
        Test_End
    .End_If

    ; get lang
    mov D@IsPrevIdString &FALSE
    mov edx D@PreviousElement
    mov eax D$edx+uRsrcList.TypeDis | mov D@PreviousType eax
    .If_Or eax = RT_AVI, eax = RT_WAVE
    .Else
        Test_If eax BIT31
            mov D@IsPrevIdString &TRUE
        Test_End
    .End_If

    ; 1st we check if both types are different
    mov eax D@PreviousType
    ;...If_Or D@PreviousType = 0, D@NextType = 0 ; If Type = 0, the structurte mut always be ordered at last
        ;mov D@Return SORT_ORDER_DESCENDING
    ...If_And D@IsPrevIdString = &FALSE, D@IsNextIdString = &TRUE  ; If previous ID Type is not a string and the next one is
        ; so we must sort ascending (Number id always comes 1st) folowed by named strings
        ;If D@PreviousType = 0
         ;   mov D@Return SORT_ORDER_DESCENDING
        ;Else
            mov D@Return SORT_ORDER_ASCENDING
        ;End_If
    ...Else_If_And D@IsPrevIdString = &TRUE, D@IsNextIdString = &FALSE  ; If previous ID Type is a string and the next one is not
        ; so we must sort descending (Number id always comes 2nd) folowed by named strings
        mov D@Return SORT_ORDER_DESCENDING

    ...Else
        ; And here we have only 2 possibilities.
        ; a) Both Types are strings
        ; b) Both types are IDs
        mov D@Return SORT_ORDER_EQUAL ; Assume 1st if they are equal
        ..If_And D@IsPrevIdString = &TRUE, D@IsNextIdString = &TRUE ; Both name are the same (They are string)
            ; compare again by name
            mov eax D$edx+uRsrcList.DataPointerDis | add eax D$edx+uRsrcList.SizeDis
            mov edx D$ecx+uRsrcList.DataPointerDis | add edx D$ecx+uRsrcList.SizeDis
            ;call strcmp D$edx+uRsrcList.NameIdDis, D$ecx+uRsrcList.NameIdDis
            call strcmp eax, edx
            If eax <> 0 ; If strings are equal we don´t need to check this, because what matters is the pordering of Type Id 1st
                mov D@Return eax
            Else
                ; both types are equal we must check for name id and internally check for language
                call RsrcSortByName D@PreviousElement, D@NextElement
                mov D@Return eax
            End_If
        ..Else_If_And D@IsPrevIdString = &FALSE, D@IsNextIdString = &FALSE ; Both name id are not strings

            mov eax D@PreviousType
            ;.If eax = 0 ; If previous type = 0 then we need to put this structure at the very bottom. So, we need to sort descending
             ;   mov D@Return SORT_ORDER_DESCENDING
            .If eax < D@NextType ; If previous type is smaller then next type sort ascending
                mov D@Return SORT_ORDER_ASCENDING
                ;If eax = 0
                 ;   mov D@Return SORT_ORDER_DESCENDING
                ;End_If
            .Else_if eax > D@NextType ; If previous type is bigger then next type sort descending
                mov D@Return SORT_ORDER_DESCENDING
                ;If eax = 0
                 ;   mov D@Return SORT_ORDER_ASCENDING
                ;End_If
            ;.Else_If_And eax = 0, D@NextType = 0
             ;   mov D@Return SORT_ORDER_DESCENDING
            .Else
                ; both types are equal we must check for name id and internally check for language
                ;mov D@Return SORT_ORDER_EQUAL ; need to check for names and then language
                call RsrcSortByName D@PreviousElement, D@NextElement
                mov D@Return eax
            .End_If
        ..End_If
    ...End_If

    ; No need to check for equality. When lang is equal on both we take the returned value in strcmp
    mov eax D@Return

EndP
____________________________________________________________________________________________

Proc RsrcSortByName:
    Arguments @PreviousElement, @NextElement
    Local @IsNextIdString, @IsPrevIdString, @NextType, @PreviousType, @Return
    Uses ecx, edx, ebx

    ; 1st sort it by name
    mov D@IsNextIdString &FALSE
    mov ecx D@NextElement
    mov eax D$ecx+uRsrcList.NameIdDis | mov D@NextType eax
    Test_If eax BIT31
        mov D@IsNextIdString &TRUE
    Test_End
;;
    .If_Or eax = RT_AVI, eax = RT_WAVE
    .Else
        Test_If eax BIT31
            mov D@IsNextIdString &TRUE
        Test_End
    .End_If
;;
    ; get lang
    ;mov eax D$ecx+uRsrcList.LanguageDis | mov D@NextLang eax

    mov D@IsPrevIdString &FALSE
    mov edx D@PreviousElement
    mov eax D$edx+uRsrcList.NameIdDis | mov D@PreviousType eax
    Test_If eax BIT31
        mov D@IsPrevIdString &TRUE
    Test_End
;;
    .If_Or eax = RT_AVI, eax = RT_WAVE
    .Else
        Test_If eax BIT31
            mov D@IsPrevIdString &TRUE
        Test_End
    .End_If
    ; get lang
    ;mov eax D$edx+uRsrcList.LanguageDis | mov D@PrevLang eax
;;

    ; 1st we check if both types are different
    mov eax D@PreviousType
    ...If_And D@IsPrevIdString = &FALSE, D@IsNextIdString = &TRUE  ; If previous ID Type is not a string and the next one is
        ; so we must sort ascending (Number id always comes 1st) folowed by named strings
        mov D@Return SORT_ORDER_ASCENDING
    ...Else_If_And D@IsPrevIdString = &TRUE, D@IsNextIdString = &FALSE  ; If previous ID Type is a string and the next one is not
        ; so we must sort descending (Number id always comes 2nd) folowed by named strings
        mov D@Return SORT_ORDER_DESCENDING

    ...Else
        ; And here we have only 2 possibilities.
        ; a) Both Types are strings
        ; b) Both types are IDs
        mov D@Return SORT_ORDER_EQUAL ; Assume 1st if they are equal
        ..If_And D@IsPrevIdString = &TRUE, D@IsNextIdString = &TRUE ; Both name are the same (They are string)
            ; compare again by name
            mov eax D$edx+uRsrcList.DataPointerDis | add eax D$edx+uRsrcList.SizeDis
            mov edx D$ecx+uRsrcList.DataPointerDis | add edx D$ecx+uRsrcList.SizeDis
            call strcmp eax, edx
            If eax <> 0 ; If strings are equal we don´t need to check this, because what matters is the pordering of Type Id 1st
                mov D@Return eax
            Else
                call RsrcSortByLang D@PreviousElement, D@NextElement
                mov D@Return eax
            End_If
        ..Else_If_And D@IsPrevIdString = &FALSE, D@IsNextIdString = &FALSE ; Both name id are not strings

            mov eax D@PreviousType
            .If eax < D@NextType ; If previous type is smaller then next type sort ascending
                mov D@Return SORT_ORDER_ASCENDING
            .Else_if eax > D@NextType ; If previous type is smaller then next type sort descending
                mov D@Return SORT_ORDER_DESCENDING
            .Else
                ; both types are equal
                ;mov D@Return SORT_ORDER_EQUAL ; need to check for names and then language
                call RsrcSortByLang D@PreviousElement, D@NextElement
                mov D@Return eax
            .End_If
;;
            mov eax D$edx+uRsrcList.NameIdDis ; 1st compare the previous nameid
            If eax > D$ecx+uRsrcList.NameIdDis ; previous NameId > next NameID
                mov D@Return SORT_ORDER_DESCENDING
            Else_If eax < D$ecx+uRsrcList.NameIdDis ; previous NameId < next NameID
                mov D@Return SORT_ORDER_ASCENDING
            Else
                mov D@Return SORT_ORDER_EQUAL
            End_If
;;
        ..Else
            mov eax eax
        ..End_If
    ...End_If

;;
        ; And finally sort by lang
        mov eax D@PrevLang
        If eax > D@NextLang ; previous lang > next lang
            mov D@Return SORT_ORDER_DESCENDING
        Else_if eax < D@NextLang ; previous lang < next lang
            mov D@Return SORT_ORDER_ASCENDING
        End_If
;;
        ; No need to check for equality. When lang is equal on both we take the returned value in strcmp
    mov eax D@Return
EndP

____________________________________________________________________________________________

Proc RsrcSortByLang:
    Arguments @PreviousElement, @NextElement
    Uses ecx

    mov eax D@NextElement
    mov eax D$eax+uRsrcList.LanguageDis ; Next Lang

    mov ecx D@PreviousElement
    mov ecx D$ecx+uRsrcList.LanguageDis ; prev lang

    If ecx < eax ; If previous type is smaller then next type sort ascending
        mov eax SORT_ORDER_ASCENDING
    Else_if ecx > eax ; If previous type is smaller then next type sort descending
        mov eax SORT_ORDER_DESCENDING
    Else
        ; both types are equal
        mov eax SORT_ORDER_EQUAL ; need to check for names and then language
    End_If

EndP

____________________________________________________________________________________________

Proc CallRsrcFullSort:
    Arguments @PreviousElement, @NextElement
    Local @PreviousType, @NextType, @IsSecondNumberIDType, @IsNextIdString, @IsPrevIdString,
          @PrevNameId, @NextNameId, @NextLang, @PrevLang, @Return
    Uses ecx, edx, ebx

    mov D@IsNextIdString &FALSE
    mov ecx D@NextElement
    mov eax D$ecx+uRsrcList.TypeDis | mov D@NextType eax
    .If_Or eax = RT_AVI, eax = RT_WAVE
    .Else
        Test_If eax BIT31
            mov D@IsNextIdString &TRUE
        Test_End
    .End_If
    ; get lang
    mov eax D$ecx+uRsrcList.LanguageDis | mov D@NextLang eax

    mov D@IsPrevIdString &FALSE
    mov edx D@PreviousElement
    mov eax D$edx+uRsrcList.TypeDis | mov D@PreviousType eax
    .If_Or eax = RT_AVI, eax = RT_WAVE
    .Else
        Test_If eax BIT31
            mov D@IsPrevIdString &TRUE
        Test_End
    .End_If
    ; get lang
    mov eax D$edx+uRsrcList.LanguageDis | mov D@PrevLang eax


    ; 1st we check if both types are different
    mov eax D@PreviousType
    ...If_And D@IsPrevIdString = &FALSE, D@IsNextIdString = &TRUE  ; If previous ID Type is not a string and the next one is
        ; so we must sort ascending (Number id always comes 1st) folowed by named strings
        mov D@Return SORT_ORDER_ASCENDING
    ...Else_If_And D@IsPrevIdString = &TRUE, D@IsNextIdString = &FALSE  ; If previous ID Type is a string and the next one is not
        ; so we must sort descending (Number id always comes 2nd) folowed by named strings
        mov D@Return SORT_ORDER_DESCENDING

    ...Else
        ; And here we have only 2 possibilities.
        ; a) Both Types are strings
        ; b) Both types are IDs

        mov D@Return SORT_ORDER_EQUAL ; Assume 1st if they are equal
        .If_And D@IsPrevIdString = &TRUE, D@IsNextIdString = &TRUE ; If both types are strings we compare them
            ; 1st compare both strings related to the type
            call strcmp D$edx+uRsrcList.TypeDis, D$ecx+uRsrcList.TypeDis
            If eax <> 0 ; We don´t need to check for equality, afterall we already did that setting the flag to SORT_ORDER_EQUAL. So, check only if one ie bigger then the other.
                mov D@Return eax
            End_If
        .Else
            ; 1st sort by type (Both are not strings). Both Types are ID numbers and not strings.
            If eax > D@NextType ; previous lang > next lang
                mov D@Return SORT_ORDER_DESCENDING
            Else_if eax < D@PreviousType ; previous lang < next lang
                mov D@Return SORT_ORDER_ASCENDING
            End_If
        .End_If


        ; 2nd select by name
        ; and again we need to see if the name is String or number
        mov D@IsPrevIdString &FALSE
        mov eax D$edx+uRsrcList.NameIdDis
        Test_If eax BIT31
            mov D@IsPrevIdString &TRUE
        Test_End

        mov D@IsNextIdString &FALSE
        mov eax D$ecx+uRsrcList.NameIdDis
        Test_If eax BIT31
            mov D@IsNextIdString &TRUE
        Test_End

        .If_And D@IsPrevIdString = &TRUE, D@IsNextIdString = &TRUE ; Both name are the same (They are string)
            ; compare again by name
            mov eax D$edx+uRsrcList.DataPointerDis | add eax D$edx+uRsrcList.SizeDis
            mov edx D$ecx+uRsrcList.DataPointerDis | add edx D$ecx+uRsrcList.SizeDis
            ;call strcmp D$edx+uRsrcList.NameIdDis, D$ecx+uRsrcList.NameIdDis
            call strcmp eax, edx
            If eax <> 0 ; If strings are equal we don´t need to check this, because what matters is the pordering of Type Id 1st
                mov D@Return eax
            End_If
        .Else_If_And D@IsPrevIdString = &FALSE, D@IsNextIdString = &FALSE ; Both name id are not strings
            mov eax D$edx+uRsrcList.NameIdDis ; 1st compare the previous nameid
            If eax > D$ecx+uRsrcList.NameIdDis ; previous NameId > next NameID
                mov D@Return SORT_ORDER_DESCENDING
            Else_If eax < D$ecx+uRsrcList.NameIdDis ; previous NameId < next NameID
                mov D@Return SORT_ORDER_ASCENDING
            End_If
        .End_If

        ; And finally sort by lang
        mov eax D@PrevLang
        If eax > D@NextLang ; previous lang > next lang
            mov D@Return SORT_ORDER_DESCENDING
        Else_if eax < D@NextLang ; previous lang < next lang
            mov D@Return SORT_ORDER_ASCENDING
        End_If
        ; No need to check for equality. When lang is equal on both we take the returned value in strcmp

    ...End_If

    mov eax D@Return

EndP
____________________________________________________________________________________________

Proc FillDefaultCustomResource:
    Arguments @Input, @Output, @ResourceType, @ResourceLanguage
    Local @CustomCount
    Uses esi, edi

    mov esi D@Input
    If esi = 0
        mov eax D@Output
        ExitP
    End_If

    mov eax D$esi+CustomListArray.CountDis
    If eax = 0
        mov eax D@Output
        ExitP
    End_If

    mov D@CustomCount eax
    add esi CustomListArray.DataDis
    mov edi D@Output
    .Do
    ;.If D$esi+uRsrcList.TypeDis <> 0

        .If D$esi+uRsrcList.TypeDis <> 0

            mov eax D$esi+CustomList.TypeDis | mov D$edi+uRsrcList.TypeDis eax
            mov eax D$esi+CustomList.NameDis | mov D$edi+uRsrcList.NameIdDis eax
            mov eax D$esi+CustomList.LangDis | mov D$edi+uRsrcList.LanguageDis eax
            mov eax D$esi+CustomList.PointerDis | mov D$edi+uRsrcList.DataPointerDis eax
            mov eax D$esi+CustomList.SizeDis | mov D$edi+uRsrcList.SizeDis eax

            add edi Size_Of_uRsrcList
            add esi Size_Of_CustomList

        .End_If

    ;.End_If
        dec D@CustomCount
    .Loop_Until D@CustomCount = 0

    mov eax edi

EndP
____________________________________________________________________________________________

; temporarily replace all FillDefaultResource with FillDefaultResource2 after all resources where done
Proc FillDefaultResource2:
    Arguments @Input, @Output, @ResourceType, @ResourceLanguage
    Local @CustomCount
    Uses esi, edi


    mov esi D@Input
    If esi = 0
        mov eax D@Output
        ExitP
    End_If

    mov eax D$esi+CustomListArray.CountDis
    If eax = 0
        mov eax D@Output
        ExitP
    End_If

    ;mov esi D@Input
    mov D@CustomCount eax
    add esi CustomListArray.DataDis

    mov edi D@Output
    .Do
    ;.If D$esi+uRsrcList.TypeDis <> 0

     ;   While D$esi+uRsrcList.TypeDis <> 0

            mov eax D@ResourceType | mov D$edi+uRsrcList.TypeDis eax
            mov eax D$esi+RsrcList.NameIdDis | mov D$edi+uRsrcList.NameIdDis eax
            mov eax D@ResourceLanguage | mov D$edi+uRsrcList.LanguageDis eax
            mov eax D$esi+RsrcList.DataPointerDis | mov D$edi+uRsrcList.DataPointerDis eax
            mov eax D$esi+RsrcList.SizeDis | mov D$edi+uRsrcList.SizeDis eax

            add edi Size_Of_uRsrcList
            add esi Size_Of_RsrcList

            dec D@CustomCount
      ;  End_While
    .Loop_Until D@CustomCount = 0
    ;.End_If

    mov eax edi

EndP
____________________________________________________________________________________________

Proc FillDefaultResource:
    Arguments @Input, @Output, @ResourceType, @ResourceLanguage
    Uses esi, edi

    mov esi D@Input
    mov edi D@Output
    .If D$esi+uRsrcList.TypeDis <> 0

        While D$esi+uRsrcList.TypeDis <> 0

            mov eax D@ResourceType | mov D$edi+uRsrcList.TypeDis eax
            mov eax D$esi+RsrcList.NameIdDis | mov D$edi+uRsrcList.NameIdDis eax
            mov eax D@ResourceLanguage | mov D$edi+uRsrcList.LanguageDis eax
            mov eax D$esi+RsrcList.DataPointerDis | mov D$edi+uRsrcList.DataPointerDis eax
            mov eax D$esi+RsrcList.SizeDis | mov D$edi+uRsrcList.SizeDis eax

            add edi Size_Of_uRsrcList
            add esi Size_Of_RsrcList
        End_While

    .End_If

    mov eax edi

EndP
____________________________________________________________________________________________


Proc ResourceReorder:
    Arguments @pRsrcList, @PreviousCount, @pFcnCallBack
    Uses ecx

    mov eax D@pRsrcList
    On eax = 0, ExitP ; Already deleted
    mov ecx D$eax+CustomListArray.CountDis
    If_And ecx <> 0, ecx <> D@PreviousCount
        add eax CustomListArray.DataDis
        call 'FastCRT.qsort' eax, D@PreviousCount, Size_Of_RosAsm_Rsrc_Data, D@pFcnCallBack
    End_If

EndP
____________________________________________________________________________________________

;;
    Temporary Reorder Resources. Later must be modified to handle Strings Id and Language
    To put 0 at the end
        When the previous value = 0 must always sort descending . previous < next
        When the next value = 0 must always sort ascending. previous > next

    Normal cases    
        previous < next = SORT_ORDER_ASCENDING
        previous > next = SORT_ORDER_DESCENDING
;;

Proc StartRsrcSort:
    Arguments @PreviousElement, @NextElement
    Local @Return, @NextRsrcID, @PreviousRsrcID
    Uses ecx

    mov ecx D@NextElement | mov eax D$ecx+RosAsm_Rsrc_Data.IdDis | mov D@NextRsrcID eax
    mov ecx D@PreviousElement | mov eax D$ecx+RosAsm_Rsrc_Data.IdDis | mov D@PreviousRsrcID eax
    mov D@Return SORT_ORDER_EQUAL ; Assume 1st if they are equal

    ; When the previous or next Element are 0, we will place it at the bottom of the list
    ; Since there´s no memory location starting with 0-1, i set this as a flag, in order
    ; to it guaranteed it will be placed at the bottom.

    If D@PreviousRsrcID = 0
        mov eax SORT_ORDER_DESCENDING
        ExitP
    Else_If D@NextRsrcID = 0
        mov eax SORT_ORDER_ASCENDING
        ExitP
    End_If

    ; 0 cases solved previously. Now let´s see the mother ordering

    .If eax < D@NextRsrcID ; If previous type is smaller then next type sort ascending
        mov D@Return SORT_ORDER_ASCENDING
    .Else_if eax > D@NextRsrcID ; If previous type is bigger then next type sort descending
        mov D@Return SORT_ORDER_DESCENDING
    .End_If

    mov eax D@Return

EndP
____________________________________________________________________________________________

Proc GetResourcesSize:


    xor eax eax
    call AddResourcesSyze CursorList
    call AddResourcesSyze GroupCursorList
    ;call AddResourcesSyze IconList
    call AddResourcesSyze2 D$IconList
    call AddResourcesSyze MenuList
    call AddResourcesSyze DialogList
    call AddResourcesSyze2 D$StringsList ; error here
    ;call AddResourcesSyze GroupIconList
    call AddResourcesSyze2 D$GroupIconList
    call AddResourcesSyze2 D$WaveList
    call AddResourcesSyze AviList
    call AddResourcesSyze RCdataList
    call AddResourcesSyze2 D$BitMapList
    call AddResourcesSyze2 D$ManifestList

EndP
____________________________________________________________________________________________

Proc AddResourcesSyze:
    Arguments @RsrcList
    Uses esi

    mov esi D@RsrcList
    While D$esi+RosAsm_Rsrc_Data.IdDis <> 0 ; RosAsm_Rsrc_Data.IdDis
        add eax D$esi+RosAsm_Rsrc_Data.SizeDis
        add esi Size_Of_RosAsm_Rsrc_Data
    End_While

EndP
____________________________________________________________________________________________

; replace AddResourcesSyze with AddResourcesSyze2 when all resourced where rewritten
Proc AddResourcesSyze2:
    Arguments @RsrcList
    Local @iCount
    Uses esi, ecx

    xor eax eax
    mov esi D@RsrcList
    .If esi <> 0
        mov ecx D$esi+CustomListArray.CountDis
        add esi CustomListArray.DataDis
        If ecx <> 0
    ;While D$esi+RosAsm_Rsrc_Data.IdDis <> 0 ; RosAsm_Rsrc_Data.IdDis
            Do
                add eax D$esi+RosAsm_Rsrc_Data.SizeDis
                add esi Size_Of_RosAsm_Rsrc_Data
                dec ecx
            Loop_Until ecx = 0
    ;End_While
        End_If
    .End_If
EndP
____________________________________________________________________________________________


;;
    Resources structures are formed as:

[IMAGE_RESOURCE_DIRECTORY:
 IMAGE_RESOURCE_DIRECTORY.Characteristics: D$ 0
 IMAGE_RESOURCE_DIRECTORY.TimeDateStamp: D$ 0
 IMAGE_RESOURCE_DIRECTORY.MajorVersion: W$ 0
 IMAGE_RESOURCE_DIRECTORY.MinorVersion: W$ 0
 IMAGE_RESOURCE_DIRECTORY.NumberOfNamedEntries: W$ 1
 IMAGE_RESOURCE_DIRECTORY.NumberOfIdEntries: W$ 2]

 ; 1st level
 IMAGE_RESOURCE_DIRECTORY_ENTRY

 ; 1st named entry
 IMAGE_RESOURCE_DIRECTORY_ENTRY.Name1: Id: D$ 0 ; Pointer to named entry; Contains BIT31
 IMAGE_RESOURCE_DIRECTORY_ENTRY.OffsetToData: D$ IMAGE_RESOURCE_DIRECTORY.Data1 ; Pointer to another IMAGE_RESOURCE_DIRECTORY on level2
 ; 1st Id entry
 IMAGE_RESOURCE_DIRECTORY_ENTRY.Data2.Name1: Id: D$ 0 ; Id Val
 IMAGE_RESOURCE_DIRECTORY_ENTRY.Data2.OffsetToData: D$ IMAGE_RESOURCE_DIRECTORY.Data2 ; Pointer to another IMAGE_RESOURCE_DIRECTORY on level2

 ; 2ndt Id entry
 IMAGE_RESOURCE_DIRECTORY_ENTRY.Data3.Name1: Id: D$ 0 ; Id Val
 IMAGE_RESOURCE_DIRECTORY_ENTRY.Data3.OffsetToData: D$ IMAGE_RESOURCE_DIRECTORY.Data3 ; Pointer to another IMAGE_RESOURCE_DIRECTORY on level2

; 2nd Level

; we have 3 IMAGE_RESOURCE_DIRECTORY_ENTRY structures originated from level1 (IMAGE_RESOURCE_DIRECTORY.NumberOfNamedEntries+IMAGE_RESOURCE_DIRECTORY.NumberOfIdEntries)

[IMAGE_RESOURCE_DIRECTORY.data1:
 IMAGE_RESOURCE_DIRECTORY.data1.Characteristics: D$ 0
 IMAGE_RESOURCE_DIRECTORY.data1.TimeDateStamp: D$ 0
 IMAGE_RESOURCE_DIRECTORY.data1.MajorVersion: W$ 0
 IMAGE_RESOURCE_DIRECTORY.data1.MinorVersion: W$ 0
 IMAGE_RESOURCE_DIRECTORY.data1.NumberOfNamedEntries: W$ 0
 IMAGE_RESOURCE_DIRECTORY.data1.NumberOfIdEntries: W$ 1]

 ; 1St ID Entry
 IMAGE_RESOURCE_DIRECTORY_ENTRY.Level2.Name1: Id: D$ 0
 IMAGE_RESOURCE_DIRECTORY_ENTRY.Level2.OffsetToData: D$ IMAGE_RESOURCE_DIRECTORY.Level3.Data1

[IMAGE_RESOURCE_DIRECTORY.data2:
 IMAGE_RESOURCE_DIRECTORY.data2.Characteristics: D$ 0
 IMAGE_RESOURCE_DIRECTORY.data2.TimeDateStamp: D$ 0
 IMAGE_RESOURCE_DIRECTORY.data2.MajorVersion: W$ 0
 IMAGE_RESOURCE_DIRECTORY.data2.MinorVersion: W$ 0
 IMAGE_RESOURCE_DIRECTORY.data2.NumberOfNamedEntries: W$ 0
 IMAGE_RESOURCE_DIRECTORY.data2.NumberOfIdEntries: W$ 1]

; 1St ID Entry
 IMAGE_RESOURCE_DIRECTORY_ENTRY.Level2.Name1: Id: D$ 0
 IMAGE_RESOURCE_DIRECTORY_ENTRY.Level2.OffsetToData: D$ IMAGE_RESOURCE_DIRECTORY.Level3.Data2

[IMAGE_RESOURCE_DIRECTORY.data3:
 IMAGE_RESOURCE_DIRECTORY.data3.Characteristics: D$ 0
 IMAGE_RESOURCE_DIRECTORY.data3.TimeDateStamp: D$ 0
 IMAGE_RESOURCE_DIRECTORY.data3.MajorVersion: W$ 0
 IMAGE_RESOURCE_DIRECTORY.data3.MinorVersion: W$ 0
 IMAGE_RESOURCE_DIRECTORY.data3.NumberOfNamedEntries: W$ 0
 IMAGE_RESOURCE_DIRECTORY.data3.NumberOfIdEntries: W$ 1]

; 1St ID Entry
 IMAGE_RESOURCE_DIRECTORY_ENTRY.Level2.Name1: Id: D$ 0
 IMAGE_RESOURCE_DIRECTORY_ENTRY.Level2.OffsetToData: D$ IMAGE_RESOURCE_DIRECTORY.Level3.Data3


; 3rd Level (LanguageID)

[IMAGE_RESOURCE_DIRECTORY.Level3.Data1:
 IMAGE_RESOURCE_DIRECTORY.Level3.Data1.Characteristics: D$ 0
 IMAGE_RESOURCE_DIRECTORY.Level3.Data1.TimeDateStamp: D$ 0
 IMAGE_RESOURCE_DIRECTORY.Level3.Data1.MajorVersion: W$ 0
 IMAGE_RESOURCE_DIRECTORY.Level3.Data1.MinorVersion: W$ 0
 IMAGE_RESOURCE_DIRECTORY.Level3.Data1.NumberOfNamedEntries: W$ 0
 IMAGE_RESOURCE_DIRECTORY.Level3.Data1.NumberOfIdEntries: W$ 1]

; 1St ID Entry
 IMAGE_RESOURCE_DIRECTORY_ENTRY.Level3.LanguageId: D$ 0 ; Language ID
 IMAGE_RESOURCE_DIRECTORY_ENTRY.Level3.OffsetToData: D$ IMAGE_RESOURCE_DATA_ENTRY.Leaf1 ; Pointer to leaf

[IMAGE_RESOURCE_DIRECTORY.Level3.Data2:
 IMAGE_RESOURCE_DIRECTORY.Level3.Data2.Characteristics: D$ 0
 IMAGE_RESOURCE_DIRECTORY.Level3.Data2.TimeDateStamp: D$ 0
 IMAGE_RESOURCE_DIRECTORY.Level3.Data2.MajorVersion: W$ 0
 IMAGE_RESOURCE_DIRECTORY.Level3.Data2.MinorVersion: W$ 0
 IMAGE_RESOURCE_DIRECTORY.Level3.Data2.NumberOfNamedEntries: W$ 0
 IMAGE_RESOURCE_DIRECTORY.Level3.Data2.NumberOfIdEntries: W$ 1]

; 1St ID Entry
 IMAGE_RESOURCE_DIRECTORY_ENTRY.Level3.LanguageId: D$ 0 ; Language ID
 IMAGE_RESOURCE_DIRECTORY_ENTRY.Level3.OffsetToData: D$ IMAGE_RESOURCE_DATA_ENTRY.Leaf2 ; Pointer to leaf

[IMAGE_RESOURCE_DIRECTORY.Level3.Data3:
 IMAGE_RESOURCE_DIRECTORY.Level3.Data3.Characteristics: D$ 0
 IMAGE_RESOURCE_DIRECTORY.Level3.Data3.TimeDateStamp: D$ 0
 IMAGE_RESOURCE_DIRECTORY.Level3.Data3.MajorVersion: W$ 0
 IMAGE_RESOURCE_DIRECTORY.Level3.Data3.MinorVersion: W$ 0
 IMAGE_RESOURCE_DIRECTORY.Level3.Data3.NumberOfNamedEntries: W$ 0
 IMAGE_RESOURCE_DIRECTORY.Level3.Data3.NumberOfIdEntries: W$ 1]

; 1St ID Entry
 IMAGE_RESOURCE_DIRECTORY_ENTRY.Level3.LanguageId: D$ 0 ; Language ID
 IMAGE_RESOURCE_DIRECTORY_ENTRY.Level3.OffsetToData: D$ IMAGE_RESOURCE_DATA_ENTRY.Leaf3 ; Pointer to leaf


; 4th Level (leaf)

[IMAGE_RESOURCE_DATA_ENTRY.Leaf1:
 IMAGE_RESOURCE_DATA_ENTRY.Leaf1.OffsetToData: D$ 0 ; Pointer to real data
 IMAGE_RESOURCE_DATA_ENTRY.Leaf1.Size1: D$ 0
 IMAGE_RESOURCE_DATA_ENTRY.Leaf1.CodePage: D$ 0
 IMAGE_RESOURCE_DATA_ENTRY.Leaf1.Reserved: D$ 0]

[IMAGE_RESOURCE_DATA_ENTRY.Leaf2:
 IMAGE_RESOURCE_DATA_ENTRY.Leaf2.OffsetToData: D$ 0 ; Pointer to real data
 IMAGE_RESOURCE_DATA_ENTRY.Leaf2.Size1: D$ 0
 IMAGE_RESOURCE_DATA_ENTRY.Leaf2.CodePage: D$ 0
 IMAGE_RESOURCE_DATA_ENTRY.Leaf2.Reserved: D$ 0]

[IMAGE_RESOURCE_DATA_ENTRY.Leaf3:
 IMAGE_RESOURCE_DATA_ENTRY.Leaf3.OffsetToData: D$ 0 ; Pointer to real data
 IMAGE_RESOURCE_DATA_ENTRY.Leaf3.Size1: D$ 0
 IMAGE_RESOURCE_DATA_ENTRY.Leaf3.CodePage: D$ 0
 IMAGE_RESOURCE_DATA_ENTRY.Leaf3.Reserved: D$ 0]

_____________

The total size of the structure so far is given by:

We take the total amount of RosAsm resources structure uRsrcList

and multiply by:

TotalRsrc*IMAGE_RESOURCE_DATA_ENTRY ; 4th level
  +
TotalRsrc*(IMAGE_RESOURCE_DIRECTORY + IMAGE_RESOURCE_DIRECTORY_ENTRY) ; 3rd level
  +
TotalRsrc*(IMAGE_RESOURCE_DIRECTORY + IMAGE_RESOURCE_DIRECTORY_ENTRY) ; 2nd level
  +
TotalRsrc*IMAGE_RESOURCE_DIRECTORY_ENTRY + IMAGE_RESOURCE_DIRECTORY_ENTRY ; 1st level

TotalRsrc = x
IMAGE_RESOURCE_DATA_ENTRY = y
IMAGE_RESOURCE_DIRECTORY = z
IMAGE_RESOURCE_DIRECTORY_ENTRY = k

x (3 k + y + 2 z) + k

TotalRsrc * (3*IMAGE_RESOURCE_DIRECTORY_ENTRY + IMAGE_RESOURCE_DATA_ENTRY + 2*IMAGE_RESOURCE_DIRECTORY) + IMAGE_RESOURCE_DIRECTORY_ENTRY

Size_Of_IMAGE_RESOURCE_DIRECTORY_ENTRY = 8
Size_Of_IMAGE_RESOURCE_DATA_ENTRY = 16
Size_Of_IMAGE_RESOURCE_DIRECTORY = 16

x*(3*8 + 16 + 2*16) + 8

72*x+8

Total Size of our Resources structure (without the data and strings) is: 72*TotalRsrc + 8


;;

; Resources Head Line Macro. In: #1: Entries by ID, #2: Entries by name
[RsrcHeadLine | add edi 2 | mov eax #1 | stosw | mov eax #2 | stosw
    sub edi 2 | mov eax 0 | stosd | stosd | stosd]

Proc NewBuildResourceTree:
    Arguments @pRsrcList, @TotalArray
    Local @iCounter, @UniqueRsrc, @MainHeaderSize, @UniquenamedRsrc, @UniqueTypeIdRsrc, @NextLevel2

    ; Initialisation of tree pointers:
    mov eax D$CodeListPtr

    mov D$RsrcHeadPtr eax
    mov D$RsrcTypePtr eax
    mov D$RsrcLangPtr eax
    mov D$RsrcPtrPtr eax
    mov D$RsrcSectionPtr eax
    mov D$RsrcSectionOrigine eax

    ; 1st we search for the tree size (evaluation begins at second record)

    mov esi D@pRsrcList
    mov ecx D@TotalArray ; how many resources in ecx
    mov D@UniqueRsrc 0 ; Unique resources. We mut have at least 1
    mov D@UniquenamedRsrc 0
    mov D@UniqueTypeIdRsrc 0

    mov eax D$esi+uRsrcList.TypeDis
    add esi Size_Of_uRsrcList
    Do
        .If eax <> D$esi+uRsrcList.TypeDis ; Count only unique types
            Test_If D$esi+uRsrcList.TypeDis BIT31
                inc D@UniquenamedRsrc
            Test_Else
                inc D@UniqueTypeIdRsrc
            Test_End
            inc D@UniqueRsrc
        .End_If
        mov eax D$esi+uRsrcList.TypeDis
        add esi Size_Of_uRsrcList
        dec ecx
    Loop_Until ecx = 0

    ; calculate size of the total amount of structures
    mov eax D@TotalArray
    imul eax 72 ; 3*Size_Of_IMAGE_RESOURCE_DIRECTORY_ENTRY + Size_Of_IMAGE_RESOURCE_DATA_ENTRY + 2*Size_Of_IMAGE_RESOURCE_DIRECTORY
    add eax Size_Of_IMAGE_RESOURCE_DIRECTORY_ENTRY
    mov D@MainHeaderSize eax

    ; Now we must calculate the size of the strings id

    ; Clear the header (may bee corrupt by previous use of same memory)
    mov edi D$CodeListPtr
    call 'RosMem.FastZeroMem' edi, eax

    ; now we fill all the structures from levels1 to 3 (before the actual data contents)
    mov eax D@UniqueRsrc | imul eax Size_Of_IMAGE_RESOURCE_DIRECTORY_ENTRY
    add eax Size_Of_IMAGE_RESOURCE_DIRECTORY | add eax edi | mov D@NextLevel2 eax

    ;fill 1st level
    call Fill_IMAGE_RESOURCE_DIRECTORY edi, D@UniqueTypeIdRsrc, D@UniquenamedRsrc
    add edi Size_Of_IMAGE_RESOURCE_DIRECTORY
    mov esi D@pRsrcList
    mov ecx D@UniqueRsrc
    .Do
        ; ImgResDirEntry.Name1Dis IMAGE_RESOURCE_DIRECTORY_ENTRY
        ;mov eax D$esi+uRsrcList.TypeDis | mov D$edi+ImgResDirEntry.Name1Dis eax
        ;call GetTotalresourcesFromType esi, D@UniqueRsrc, eax

        ; fill 1st array of IMAGE_RESOURCE_DIRECTORY_ENTRY
        mov eax D$esi+uRsrcList.TypeDis |  mov D$edi+ImgResDirEntry.Name1Dis eax
        mov eax D@NextLevel2 | sub eax D$CodeListPtr | add eax BIT31
        mov D$edi+ImgResDirEntry.OffsetToDataDis eax

        call FillRsrcLevel1 esi, D@NextLevel2, D$esi+uRsrcList.TypeDis, D@UniqueRsrc, D$CodeListPtr
        add edi Size_Of_IMAGE_RESOURCE_DIRECTORY_ENTRY
        dec ecx
    .Loop_Until ecx = 0

EndP
____________________________________________________________________________________________

Proc FillRsrcLevel1:
    Arguments @Input, @OutputLevel1, @TotalRsrc, @ResType, @ResourceDirStart
    Local @pNamedRsrc, @TypeRsrc, @iCount
    Uses esi, edi, ecx, ebx

    mov esi D@Input
    mov edi D@OutputLevel1
    ; ImgResDirEntry.Name1Dis IMAGE_RESOURCE_DIRECTORY_ENTRY
    ;mov eax D$esi+uRsrcList.TypeDis | mov D$edi+ImgResDirEntry.Name1Dis eax
    lea ecx D@pNamedRsrc
    lea ebx D@TypeRsrc
    call GetTotalresourcesFromType esi, D@TotalRsrc, D@ResType, ebx, ecx
    mov D@iCount eax

    call Fill_IMAGE_RESOURCE_DIRECTORY edi, D@TypeRsrc, D@pNamedRsrc
    add edi Size_Of_IMAGE_RESOURCE_DIRECTORY

    .Do
        mov eax D$esi+uRsrcList.NameIdDis
        Test_If eax BIT31
            mov D$edi+ImgResDirEntry.Name1Dis eax
        Test_Else
            mov D$edi+ImgResDirEntry.Name1Dis eax
        Test_End
        dec D@iCount
    .Loop_Until D@iCount = 0


EndP
____________________________________________________________________________________________


; see FillResourceTypeList . the resources were previosly ordered by NewTemporaryFillRsrcList
; On eax = return the total amount of resources Also returns totalamount of Type Resoures and Named Resources
Proc GetTotalresourcesFromType:
    Arguments @Input, @TotalRsrc, @ResType, @TypeRsrc, @pNamedRsrc
    Uses edi, edx, ecx, esi, ebx

    mov esi D@Input
    mov edx D@ResType
    mov ecx D@TotalRsrc
    mov edi D@pNamedRsrc | mov D$edi 0
    mov ebx D@TypeRsrc | mov D$ebx 0
    xor eax eax
    Do
        .If D$esi+uRsrcList.TypeDis = edx ; Is it from the same type ?
            Test_If D$esi+uRsrcList.NameIdDis BIT31
                inc D$edi
            Test_Else
                inc D$ebx
            Test_End
            inc eax
        .Else_if edx > D$esi+uRsrcList.TypeDis
            ; Since the resources were previously ordered we can exit if the type to be analysed
            ; is bigger then the one we are searching
            ExitP
        .End_If
        add esi Size_Of_uRsrcList
        dec ecx
    Loop_Until ecx = 0

EndP
____________________________________________________________________________________________

Proc Fill_IMAGE_RESOURCE_DIRECTORY_ENTRY:

EndP
____________________________________________________________________________________________


; see NewBuildResourceTree
Proc Fill_IMAGE_RESOURCE_DIRECTORY:
    Arguments @pOutput, @TypeCount, @NamedTypeCount
    Uses edi

    mov edi D@pOutput
    ; Size_Of_IMAGE_RESOURCE_DIRECTORY
    mov D$edi+ImgResDir.CharacteristicsDis 0
    mov D$edi+ImgResDir.TimeDateStampDis 0 ; Up to date we fill this member as zero. The next versions we will calculate and retrieve the proper value
    mov W$edi+ImgResDir.MajorVersionDis 0
    mov W$edi+ImgResDir.MinorVersionDis 0
    mov eax D@NamedTypeCount | mov W$edi+ImgResDir.NumberOfNamedEntriesDis ax
    mov eax D@TypeCount | mov W$edi+ImgResDir.NumberOfIdEntriesDis ax

EndP

____________________________________________________________________________________________


Proc BuildRsrc:
    Local @RsrcListEnd

    mov B$NoResources &FALSE
    mov D$NoMainIcon &FALSE

    .If D$SavingExtension = '.DLL'
        mov D$NoMainIcon &TRUE
    .Else_If D$SavingExtension = '.SYS'
        mov D$NoMainIcon &TRUE
    .Else_If W$SubSystem = 3             ; Console > no Main Icon
        mov D$NoMainIcon &TRUE
    .End_If


  ; THIS LINE SHOULD BE COMMENTED FOR TESTING WITH RsrcSTUB:
    call NewTemporaryFillRsrcList uRsrcList
    mov D@RsrcListEnd eax
    sub eax 4 | mov D$uRsrcListPtr eax ; ready for backward read. So the starting point is at the last uRsrcList.SizeDis

  ; THIS LINE SHOULD BE UNCOMMENTED FOR TESTING WITH RsrcSTUB:
  ;  mov esi RsrcStub, edi uRsrcList, ecx D$RsrcStubLen | rep movsd | sub edi 4 | mov D$uRsrcListPtr edi


    If D$uRsrcList = 0
        mov B$NoResources &TRUE
    Else
        xor edx edx | mov eax D@RsrcListEnd | sub eax uRsrcList | mov ecx Size_Of_uRsrcList | div ecx
        call NewBuildResourceTree uRsrcList, eax
    End_If

EndP


; TESTING STUB
; This will serve until we create a Resources menu item to add Custom Type Resources
[RsrcStub:
;  Type         Name        Lang    Pointer         Size
   BIT31+10     BIT31       02c0a   RsrcData1       4
   BIT31+10     BIT31       040c    RsrcData2       4
   BIT31+10     BIT31+1     02c0a   RsrcData3       4
   BIT31+11     1           0409    RsrcData4       4
   100          BIT31       0409    RsrcData5       4
   100          BIT31+1     0409    RsrcData6       4
   200          1           02c0a   RsrcData7       4
RsrcStubLen: 35]; Resources * 5

[RsrcData1:  D$01111_1111 B$'TypeB' 0 'NameB' 0
 RsrcData2:  D$02222_2222 B$'TypeB' 0 'NameB' 0
 RsrcData3:  D$03333_3333 B$'TypeB' 0 'NameA' 0
 RsrcData4:  D$04444_4444 B$'TypeA' 0
 RsrcData5:  D$05555_5555 B$'NameC' 0
 RsrcData6:  D$06666_6666 B$'Abcd' 0
 RsrcData7:  D$07777_7777]


;;
/*****************************************************************************\
*                                                                             *
* verrsrc.h -   Version Resource definitions                                  *
*                                                                             *
*               Include file declaring version resources in rc files          *
*                                                                             *
*               Copyright (c) Microsoft Corporation. All rights reserved.     *
*                                                                             *
\*****************************************************************************/
 
/* ----- Symbols ----- */
#define VS_FILE_INFO            RT_VERSION
#define &VS_VERSION_INFO         1
#define VS_USER_DEFINED         100
 
/* ----- VS_VERSION.dwFileFlags ----- */
#ifndef _MAC
#define VS_FFI_SIGNATURE        0xFEEF04BDL
#else
#define VS_FFI_SIGNATURE        0xBD04EFFEL
#endif
#define VS_FFI_STRUCVERSION     0x00010000L
#define VS_FFI_FILEFLAGSMASK    0x0000003FL
 
/* ----- VS_VERSION.dwFileFlags ----- */
#define VS_FF_DEBUG             0x00000001L
#define VS_FF_PRERELEASE        0x00000002L
#define VS_FF_PATCHED           0x00000004L
#define VS_FF_PRIVATEBUILD      0x00000008L
#define VS_FF_INFOINFERRED      0x00000010L
#define VS_FF_SPECIALBUILD      0x00000020L
 
/* ----- VS_VERSION.dwFileOS ----- */
#define VOS_UNKNOWN             0x00000000L
#define VOS_DOS                 0x00010000L
#define VOS_OS216               0x00020000L
#define VOS_OS232               0x00030000L
#define VOS_NT                  0x00040000L
#define VOS_WINCE               0x00050000L
 
#define VOS__BASE               0x00000000L
#define VOS__WINDOWS16          0x00000001L
#define VOS__PM16               0x00000002L
#define VOS__PM32               0x00000003L
#define VOS__WINDOWS32          0x00000004L
 
#define VOS_DOS_WINDOWS16       0x00010001L
#define VOS_DOS_WINDOWS32       0x00010004L
#define VOS_OS216_PM16          0x00020002L
#define VOS_OS232_PM32          0x00030003L
#define VOS_NT_WINDOWS32        0x00040004L
 
/* ----- VS_VERSION.dwFileType ----- */
#define VFT_UNKNOWN             0x00000000L
#define VFT_APP                 0x00000001L
#define VFT_DLL                 0x00000002L
#define VFT_DRV                 0x00000003L
#define VFT_FONT                0x00000004L
#define VFT_VXD                 0x00000005L
#define VFT_STATIC_LIB          0x00000007L
 
/* ----- VS_VERSION.dwFileSubtype for VFT_WINDOWS_DRV ----- */
#define VFT2_UNKNOWN            0x00000000L
#define VFT2_DRV_PRINTER        0x00000001L
#define VFT2_DRV_KEYBOARD       0x00000002L
#define VFT2_DRV_LANGUAGE       0x00000003L
#define VFT2_DRV_DISPLAY        0x00000004L
#define VFT2_DRV_MOUSE          0x00000005L
#define VFT2_DRV_NETWORK        0x00000006L
#define VFT2_DRV_SYSTEM         0x00000007L
#define VFT2_DRV_INSTALLABLE    0x00000008L
#define VFT2_DRV_SOUND          0x00000009L
#define VFT2_DRV_COMM           0x0000000AL
#define VFT2_DRV_INPUTMETHOD    0x0000000BL
#define VFT2_DRV_VERSIONED_PRINTER    0x0000000CL
 
/* ----- VS_VERSION.dwFileSubtype for VFT_WINDOWS_FONT ----- */
#define VFT2_FONT_RASTER        0x00000001L
#define VFT2_FONT_VECTOR        0x00000002L
#define VFT2_FONT_TRUETYPE      0x00000003L
 
/* ----- VerFindFile() flags ----- */
#define VFFF_ISSHAREDFILE       0x0001
 
#define VFF_CURNEDEST           0x0001
#define VFF_FILEINUSE           0x0002
#define VFF_BUFFTOOSMALL        0x0004
 
/* ----- VerInstallFile() flags ----- */
#define VIFF_FORCEINSTALL       0x0001
#define VIFF_DONTDELETEOLD      0x0002
 
#define VIF_TEMPFILE            0x00000001L
#define VIF_MISMATCH            0x00000002L
#define VIF_SRCOLD              0x00000004L
 
#define VIF_DIFFLANG            0x00000008L
#define VIF_DIFFCODEPG          0x00000010L
#define VIF_DIFFTYPE            0x00000020L
 
#define VIF_WRITEPROT           0x00000040L
#define VIF_FILEINUSE           0x00000080L
#define VIF_OUTOFSPACE          0x00000100L
#define VIF_ACCESSVIOLATION     0x00000200L
#define VIF_SHARINGVIOLATION    0x00000400L
#define VIF_CANNOTCREATE        0x00000800L
#define VIF_CANNOTDELETE        0x00001000L
#define VIF_CANNOTRENAME        0x00002000L
#define VIF_CANNOTDELETECUR     0x00004000L
#define VIF_OUTOFMEMORY         0x00008000L
 
#define VIF_CANNOTREADSRC       0x00010000L
#define VIF_CANNOTREADDST       0x00020000L
 
#define VIF_BUFFTOOSMALL        0x00040000L
#define VIF_CANNOTLOADLZ32      0x00080000L
#define VIF_CANNOTLOADCABINET   0x00100000L
 
#ifndef RC_INVOKED              /* RC doesn't need to see the rest of this */
 
#ifdef __cplusplus
extern "C" {
#endif
   
/*
    FILE_VER_GET_... flags are for use by
    GetFileVersionInfoSizeEx
    GetFileVersionInfoExW
*/
#define FILE_VER_GET_LOCALISED  0x01
#define FILE_VER_GET_NEUTRAL    0x02
#define FILE_VER_GET_PREFETCHED 0x04
 
/* ----- Types and structures ----- */
 
typedef struct tagVS_FIXEDFILEINFO
{
    DWORD   dwSignature;            /* e.g. 0xfeef04bd */
    DWORD   dwStrucVersion;         /* e.g. 0x00000042 = "0.42" */
    DWORD   dwFileVersionMS;        /* e.g. 0x00030075 = "3.75" */
    DWORD   dwFileVersionLS;        /* e.g. 0x00000031 = "0.31" */
    DWORD   dwProductVersionMS;     /* e.g. 0x00030010 = "3.10" */
    DWORD   dwProductVersionLS;     /* e.g. 0x00000031 = "0.31" */
    DWORD   dwFileFlagsMask;        /* = 0x3F for version "0.42" */
    DWORD   dwFileFlags;            /* e.g. VFF_DEBUG | VFF_PRERELEASE */
    DWORD   dwFileOS;               /* e.g. VOS_DOS_WINDOWS16 */
    DWORD   dwFileType;             /* e.g. VFT_DRIVER */
    DWORD   dwFileSubtype;          /* e.g. VFT2_DRV_KEYBOARD */
    DWORD   dwFileDateMS;           /* e.g. 0 */
    DWORD   dwFileDateLS;           /* e.g. 0 */
} VS_FIXEDFILEINFO;
 
#ifdef __cplusplus
}
#endif
 
#endif  /* !RC_INVOKED */
;;



























































