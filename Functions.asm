TITLE Functions

[Win32ApiList: ?]

;;
  This List of Functions must be sorted in Alphabetic order. If one Item is
  wrong, all of the downward Item will be ignored, by the scanner.
  
  A simple way to sort a List of Lines, is to use "Ultra-Edit" / [File] / [Sort]
  (using current Option).

    WinApiFirstPass SearchInFunctionsFile
    OpenApiFunctionsFile
    ViewApiList         ApiChoice   InitApiList     ViewOneApiInfos


References:
    Interesting function: SearchEndOfLine


    https://learn.microsoft.com/en-us/windows/win32/api/ntquery/nf-ntquery-bindifilterfromstream
    https://learn.microsoft.com/en-us/windows/win32/gdi/brushes
    https://learn.microsoft.com/en-us/windows/win32/winprog/windows-data-types
    https://learn.microsoft.com/en-us/windows/win32/gdi/character-sets-used-by-fonts#windows-character-set

;;

______________________________________________________________________________________________________________________

[Win32FcnsCnt: D$ 6696]

[Win32FunctionsNew:
 D$ Sz_Win32ApiFcn___ValidateParameters
 D$ Sz_Win32ApiFcn___WSAFDIsSet
 D$ Sz_Win32ApiFcn__CPPValidateParameters
 D$ Sz_Win32ApiFcn__hread
 D$ Sz_Win32ApiFcn__hwrite
 D$ Sz_Win32ApiFcn__lclose
 D$ Sz_Win32ApiFcn__lcreat
 D$ Sz_Win32ApiFcn__llseek
 D$ Sz_Win32ApiFcn__lopen
 D$ Sz_Win32ApiFcn__lread
 D$ Sz_Win32ApiFcn__lwrite
 D$ Sz_Win32ApiFcn__TrackMouseEvent
 D$ Sz_Win32ApiFcn_AbortDoc
 D$ Sz_Win32ApiFcn_AbortPath
 D$ Sz_Win32ApiFcn_AbortPrinter
 D$ Sz_Win32ApiFcn_AbortRun
 D$ Sz_Win32ApiFcn_AbortSystemShutdownA
 D$ Sz_Win32ApiFcn_accept
 D$ Sz_Win32ApiFcn_AcceptEx
 D$ Sz_Win32ApiFcn_AccessCheck
 D$ Sz_Win32ApiFcn_AccessCheckAndAuditAlarmA
 D$ Sz_Win32ApiFcn_AccessCheckByType
 D$ Sz_Win32ApiFcn_AccessCheckByTypeAndAuditAlarmA
 D$ Sz_Win32ApiFcn_AccessCheckByTypeResultList
 D$ Sz_Win32ApiFcn_AccessCheckByTypeResultListAndAuditAlarmA
 D$ Sz_Win32ApiFcn_AccessibleChildren
 D$ Sz_Win32ApiFcn_AccessibleObjectFromEvent
 D$ Sz_Win32ApiFcn_AccessibleObjectFromPoint
 D$ Sz_Win32ApiFcn_AccessibleObjectFromWindow
 D$ Sz_Win32ApiFcn_AccessNtmsLibraryDoor
 D$ Sz_Win32ApiFcn_acmDriverAddA
 D$ Sz_Win32ApiFcn_acmDriverClose
 D$ Sz_Win32ApiFcn_acmDriverDetailsA
 D$ Sz_Win32ApiFcn_acmDriverEnum
 D$ Sz_Win32ApiFcn_acmDriverID
 D$ Sz_Win32ApiFcn_acmDriverMessage
 D$ Sz_Win32ApiFcn_acmDriverOpen
 D$ Sz_Win32ApiFcn_acmDriverPriority
 D$ Sz_Win32ApiFcn_acmDriverRemove
 D$ Sz_Win32ApiFcn_acmFilterChooseA
 D$ Sz_Win32ApiFcn_acmFilterDetailsA
 D$ Sz_Win32ApiFcn_acmFilterEnumA
 D$ Sz_Win32ApiFcn_acmFilterTagDetailsA
 D$ Sz_Win32ApiFcn_acmFilterTagEnumA
 D$ Sz_Win32ApiFcn_acmFormatChooseA
 D$ Sz_Win32ApiFcn_acmFormatDetailsA
 D$ Sz_Win32ApiFcn_acmFormatEnumA
 D$ Sz_Win32ApiFcn_acmFormatSuggest
 D$ Sz_Win32ApiFcn_acmFormatTagDetailsA
 D$ Sz_Win32ApiFcn_acmFormatTagEnumA
 D$ Sz_Win32ApiFcn_acmGetVersion
 D$ Sz_Win32ApiFcn_acmMessage32
 D$ Sz_Win32ApiFcn_acmMetrics
 D$ Sz_Win32ApiFcn_acmStreamClose
 D$ Sz_Win32ApiFcn_acmStreamConvert
 D$ Sz_Win32ApiFcn_acmStreamMessage
 D$ Sz_Win32ApiFcn_acmStreamOpen
 D$ Sz_Win32ApiFcn_acmStreamPrepareHeader
 D$ Sz_Win32ApiFcn_acmStreamReset
 D$ Sz_Win32ApiFcn_acmStreamSize
 D$ Sz_Win32ApiFcn_acmStreamUnprepareHeader
 D$ Sz_Win32ApiFcn_AcquireSCMLock
 D$ Sz_Win32ApiFcn_AcsLan
 D$ Sz_Win32ApiFcn_ActivateKeyboardLayout
 D$ Sz_Win32ApiFcn_add3
 D$ Sz_Win32ApiFcn_AddAccessAllowedAce
 D$ Sz_Win32ApiFcn_AddAccessAllowedAceEx
 D$ Sz_Win32ApiFcn_AddAccessAllowedObjectAce
 D$ Sz_Win32ApiFcn_AddAccessDeniedAce
 D$ Sz_Win32ApiFcn_AddAccessDeniedAceEx
 D$ Sz_Win32ApiFcn_AddAccessDeniedObjectAce
 D$ Sz_Win32ApiFcn_AddAce
 D$ Sz_Win32ApiFcn_AddAtomA
 D$ Sz_Win32ApiFcn_AddAuditAccessAce
 D$ Sz_Win32ApiFcn_AddAuditAccessAceEx
 D$ Sz_Win32ApiFcn_AddAuditAccessObjectAce
 D$ Sz_Win32ApiFcn_AddClusterResourceDependency
 D$ Sz_Win32ApiFcn_AddClusterResourceNode
 D$ Sz_Win32ApiFcn_AddConsoleAliasA
 D$ Sz_Win32ApiFcn_AddFontMemResourceEx
 D$ Sz_Win32ApiFcn_AddFontResourceA
 D$ Sz_Win32ApiFcn_AddFontResourceExA
 D$ Sz_Win32ApiFcn_AddFormA
 D$ Sz_Win32ApiFcn_AddInksetInterval
 D$ Sz_Win32ApiFcn_AddJobA
 D$ Sz_Win32ApiFcn_AddMIMEFileTypesPS
 D$ Sz_Win32ApiFcn_AddMiniIconToList
 D$ Sz_Win32ApiFcn_AddMonitorA
 D$ Sz_Win32ApiFcn_AddPenDataHRC
 D$ Sz_Win32ApiFcn_AddPenInputHRC
 D$ Sz_Win32ApiFcn_AddPerMachineConnectionA
 D$ Sz_Win32ApiFcn_AddPointsPenData
 D$ Sz_Win32ApiFcn_AddPortA
 D$ Sz_Win32ApiFcn_AddPortExA
 D$ Sz_Win32ApiFcn_AddPrinterA
 D$ Sz_Win32ApiFcn_AddPrinterConnectionA
 D$ Sz_Win32ApiFcn_AddPrinterConnectionUI
 D$ Sz_Win32ApiFcn_AddPrinterDriverA
 D$ Sz_Win32ApiFcn_AddPrinterDriverExA
 D$ Sz_Win32ApiFcn_AddPrintProcessorA
 D$ Sz_Win32ApiFcn_AddPrintProvidorA
 D$ Sz_Win32ApiFcn_AddTagToGroupOrderListEntry
 D$ Sz_Win32ApiFcn_AddWordsHWL
 D$ Sz_Win32ApiFcn_AdjustTokenGroups
 D$ Sz_Win32ApiFcn_AdjustTokenPrivileges
 D$ Sz_Win32ApiFcn_AdjustWindowRect
 D$ Sz_Win32ApiFcn_AdjustWindowRectEx
 D$ Sz_Win32ApiFcn_ADsBuildEnumerator
 D$ Sz_Win32ApiFcn_AdsBuildVarArrayInt
 D$ Sz_Win32ApiFcn_AdsBuildVarArrayStr
 D$ Sz_Win32ApiFcn_AdsEncodeBinaryData
 D$ Sz_Win32ApiFcn_ADsEnumerateNext
 D$ Sz_Win32ApiFcn_AdsFreeAdsValues
 D$ Sz_Win32ApiFcn_ADsFreeEnumerator
 D$ Sz_Win32ApiFcn_ADsGetLastError
 D$ Sz_Win32ApiFcn_ADsGetObject
 D$ Sz_Win32ApiFcn_ADsOpenObject
 D$ Sz_Win32ApiFcn_ADsSetLastError
 D$ Sz_Win32ApiFcn_AdsTypeToPropVariant
 D$ Sz_Win32ApiFcn_AdvancedDocumentPropertiesA
 D$ Sz_Win32ApiFcn_AdvancedSetupDialog
 D$ Sz_Win32ApiFcn_AllocADsMem
 D$ Sz_Win32ApiFcn_AllocADsStr
 D$ Sz_Win32ApiFcn_AllocateAndInitializeSid
 D$ Sz_Win32ApiFcn_AllocateLocallyUniqueId
 D$ Sz_Win32ApiFcn_AllocateMemory
 D$ Sz_Win32ApiFcn_AllocateNtmsMedia
 D$ Sz_Win32ApiFcn_AllocateZeroedMemory
 D$ Sz_Win32ApiFcn_AllocConsole
 D$ Sz_Win32ApiFcn_AlphaBlend
 D$ Sz_Win32ApiFcn_AMGetErrorTextA
 D$ Sz_Win32ApiFcn_AMGetWideString
 D$ Sz_Win32ApiFcn_AMovieDllRegisterServer
 D$ Sz_Win32ApiFcn_AMovieDllRegisterServer2
 D$ Sz_Win32ApiFcn_AMovieDllUnregisterServer
 D$ Sz_Win32ApiFcn_AMovieSetupRegisterFilter
 D$ Sz_Win32ApiFcn_AMovieSetupRegisterFilter2
 D$ Sz_Win32ApiFcn_AMovieSetupRegisterServer
 D$ Sz_Win32ApiFcn_AMovieSetupUnregisterServer
 D$ Sz_Win32ApiFcn_AmpFactorToDB
 D$ Sz_Win32ApiFcn_AngleArc
 D$ Sz_Win32ApiFcn_AnimatePalette
 D$ Sz_Win32ApiFcn_AnimateWindow
 D$ Sz_Win32ApiFcn_AnyPopup
 D$ Sz_Win32ApiFcn_AppCleanup
 D$ Sz_Win32ApiFcn_AppendMenuA
 D$ Sz_Win32ApiFcn_AppendStringToMultiSz
 D$ Sz_Win32ApiFcn_Arc
 D$ Sz_Win32ApiFcn_ArcTo
 D$ Sz_Win32ApiFcn_AreAllAccessesGranted
 D$ Sz_Win32ApiFcn_AreAnyAccessesGranted
 D$ Sz_Win32ApiFcn_AreFileApisANSI
 D$ Sz_Win32ApiFcn_Arith_Close
 D$ Sz_Win32ApiFcn_Arith_Decode_Bits
 D$ Sz_Win32ApiFcn_Arith_Init
 D$ Sz_Win32ApiFcn_ArrangeIconicWindows
 D$ Sz_Win32ApiFcn_AssertFail
 D$ Sz_Win32ApiFcn_AssignProcessToJobObject
 D$ Sz_Win32ApiFcn_AssociateColorProfileWithDeviceA
 D$ Sz_Win32ApiFcn_atoui
 D$ Sz_Win32ApiFcn_AttachThreadInput
 D$ Sz_Win32ApiFcn_aux32Message
 D$ Sz_Win32ApiFcn_auxCloseWindow
 D$ Sz_Win32ApiFcn_auxCreateFont
 D$ Sz_Win32ApiFcn_auxDIBImageLoadA
 D$ Sz_Win32ApiFcn_auxDrawStrA
 D$ Sz_Win32ApiFcn_auxExposeFunc
 D$ Sz_Win32ApiFcn_auxGetColorMapSize
 D$ Sz_Win32ApiFcn_auxGetDevCapsA
 D$ Sz_Win32ApiFcn_auxGetDisplayMode
 D$ Sz_Win32ApiFcn_auxGetDisplayModeID
 D$ Sz_Win32ApiFcn_auxGetDisplayModePolicy
 D$ Sz_Win32ApiFcn_auxGetHDC
 D$ Sz_Win32ApiFcn_auxGetHGLRC
 D$ Sz_Win32ApiFcn_auxGetHWND
 D$ Sz_Win32ApiFcn_auxGetMouseLoc
 D$ Sz_Win32ApiFcn_auxGetNumDevs
 D$ Sz_Win32ApiFcn_auxGetVolume
 D$ Sz_Win32ApiFcn_auxIdleFunc
 D$ Sz_Win32ApiFcn_auxInitDisplayMode
 D$ Sz_Win32ApiFcn_auxInitDisplayModeID
 D$ Sz_Win32ApiFcn_auxInitDisplayModePolicy
 D$ Sz_Win32ApiFcn_auxInitPosition
 D$ Sz_Win32ApiFcn_auxInitWindowA
 D$ Sz_Win32ApiFcn_auxKeyFunc
 D$ Sz_Win32ApiFcn_auxMainLoop
 D$ Sz_Win32ApiFcn_auxMouseFunc
 D$ Sz_Win32ApiFcn_auxOutMessage
 D$ Sz_Win32ApiFcn_auxQuit
 D$ Sz_Win32ApiFcn_auxReshapeFunc
 D$ Sz_Win32ApiFcn_auxRGBImageLoadA
 D$ Sz_Win32ApiFcn_auxSetFogRamp
 D$ Sz_Win32ApiFcn_auxSetGreyRamp
 D$ Sz_Win32ApiFcn_auxSetOneColor
 D$ Sz_Win32ApiFcn_auxSetRGBMap
 D$ Sz_Win32ApiFcn_auxSetVolume
 D$ Sz_Win32ApiFcn_auxSolidBox
 D$ Sz_Win32ApiFcn_auxSolidCone
 D$ Sz_Win32ApiFcn_auxSolidCube
 D$ Sz_Win32ApiFcn_auxSolidCylinder
 D$ Sz_Win32ApiFcn_auxSolidDodecahedron
 D$ Sz_Win32ApiFcn_auxSolidIcosahedron
 D$ Sz_Win32ApiFcn_auxSolidOctahedron
 D$ Sz_Win32ApiFcn_auxSolidSphere
 D$ Sz_Win32ApiFcn_auxSolidTeapot
 D$ Sz_Win32ApiFcn_auxSolidTetrahedron
 D$ Sz_Win32ApiFcn_auxSolidTorus
 D$ Sz_Win32ApiFcn_auxSwapBuffers
 D$ Sz_Win32ApiFcn_auxWireBox
 D$ Sz_Win32ApiFcn_auxWireCone
 D$ Sz_Win32ApiFcn_auxWireCube
 D$ Sz_Win32ApiFcn_auxWireCylinder
 D$ Sz_Win32ApiFcn_auxWireDodecahedron
 D$ Sz_Win32ApiFcn_auxWireIcosahedron
 D$ Sz_Win32ApiFcn_auxWireOctahedron
 D$ Sz_Win32ApiFcn_auxWireSphere
 D$ Sz_Win32ApiFcn_auxWireTeapot
 D$ Sz_Win32ApiFcn_auxWireTetrahedron
 D$ Sz_Win32ApiFcn_auxWireTorus
 D$ Sz_Win32ApiFcn_AVIBuildFilterA
 D$ Sz_Win32ApiFcn_AVIClearClipboard
 D$ Sz_Win32ApiFcn_AVIFileAddRef
 D$ Sz_Win32ApiFcn_AVIFileCreateStreamA
 D$ Sz_Win32ApiFcn_AVIFileEndRecord
 D$ Sz_Win32ApiFcn_AVIFileExit
 D$ Sz_Win32ApiFcn_AVIFileGetStream
 D$ Sz_Win32ApiFcn_AVIFileInfoA
 D$ Sz_Win32ApiFcn_AVIFileInit
 D$ Sz_Win32ApiFcn_AVIFileOpenA
 D$ Sz_Win32ApiFcn_AVIFileReadData
 D$ Sz_Win32ApiFcn_AVIFileRelease
 D$ Sz_Win32ApiFcn_AVIFileWriteData
 D$ Sz_Win32ApiFcn_AVIGetFromClipboard
 D$ Sz_Win32ApiFcn_AVIMakeCompressedStream
 D$ Sz_Win32ApiFcn_AVIMakeFileFromStreams
 D$ Sz_Win32ApiFcn_AVIMakeStreamFromClipboard
 D$ Sz_Win32ApiFcn_AVIPutFileOnClipboard
 D$ Sz_Win32ApiFcn_AVISaveOptions
 D$ Sz_Win32ApiFcn_AVISaveOptionsFree
 D$ Sz_Win32ApiFcn_AVISaveVA
 D$ Sz_Win32ApiFcn_AVIStreamAddRef
 D$ Sz_Win32ApiFcn_AVIStreamBeginStreaming
 D$ Sz_Win32ApiFcn_AVIStreamCreate
 D$ Sz_Win32ApiFcn_AVIStreamEndStreaming
 D$ Sz_Win32ApiFcn_AVIStreamFindSample
 D$ Sz_Win32ApiFcn_AVIStreamGetFrame
 D$ Sz_Win32ApiFcn_AVIStreamGetFrameClose
 D$ Sz_Win32ApiFcn_AVIStreamGetFrameOpen
 D$ Sz_Win32ApiFcn_AVIStreamInfoA
 D$ Sz_Win32ApiFcn_AVIStreamLength
 D$ Sz_Win32ApiFcn_AVIStreamOpenFromFileA
 D$ Sz_Win32ApiFcn_AVIStreamRead
 D$ Sz_Win32ApiFcn_AVIStreamReadData
 D$ Sz_Win32ApiFcn_AVIStreamReadFormat
 D$ Sz_Win32ApiFcn_AVIStreamRelease
 D$ Sz_Win32ApiFcn_AVIStreamSampleToTime
 D$ Sz_Win32ApiFcn_AVIStreamSetFormat
 D$ Sz_Win32ApiFcn_AVIStreamStart
 D$ Sz_Win32ApiFcn_AVIStreamTimeToSample
 D$ Sz_Win32ApiFcn_AVIStreamWrite
 D$ Sz_Win32ApiFcn_AVIStreamWriteData
 D$ Sz_Win32ApiFcn_BackupEventLogA
 D$ Sz_Win32ApiFcn_BackupRead
 D$ Sz_Win32ApiFcn_BackupSeek
 D$ Sz_Win32ApiFcn_BackupWrite
 D$ Sz_Win32ApiFcn_BaseAttachCompleteThunk
 D$ Sz_Win32ApiFcn_Beep
 D$ Sz_Win32ApiFcn_BeginDeferWindowPos
 D$ Sz_Win32ApiFcn_BeginPaint
 D$ Sz_Win32ApiFcn_BeginPath
 D$ Sz_Win32ApiFcn_BeginUpdateResourceA
 D$ Sz_Win32ApiFcn_bind
 D$ Sz_Win32ApiFcn_BindAsyncMoniker
 D$ Sz_Win32ApiFcn_BindIFilterFromStorage
 D$ Sz_Win32ApiFcn_BindIFilterFromStream
 D$ Sz_Win32ApiFcn_BindImage
 D$ Sz_Win32ApiFcn_BindImageEx
 D$ Sz_Win32ApiFcn_BindMoniker
 D$ Sz_Win32ApiFcn_BitBlt
 D$ Sz_Win32ApiFcn_BlockInput
 D$ Sz_Win32ApiFcn_BoundingRectFromPoints
 D$ Sz_Win32ApiFcn_BringWindowToTop
 D$ Sz_Win32ApiFcn_BroadcastSystemMessageA
 D$ Sz_Win32ApiFcn_BSTR_UserFree
 D$ Sz_Win32ApiFcn_BSTR_UserMarshal
 D$ Sz_Win32ApiFcn_BSTR_UserSize
 D$ Sz_Win32ApiFcn_BSTR_UserUnmarshal
 D$ Sz_Win32ApiFcn_BstrFromVector
 D$ Sz_Win32ApiFcn_BuildCommDCBA
 D$ Sz_Win32ApiFcn_BuildCommDCBAndTimeoutsA
 D$ Sz_Win32ApiFcn_BuildDisplayTable
 D$ Sz_Win32ApiFcn_BuildExplicitAccessWithNameA
 D$ Sz_Win32ApiFcn_BuildImpersonateExplicitAccessWithNameA
 D$ Sz_Win32ApiFcn_BuildImpersonateTrusteeA
 D$ Sz_Win32ApiFcn_BuildSecurityDescriptorA
 D$ Sz_Win32ApiFcn_BuildTrusteeWithNameA
 D$ Sz_Win32ApiFcn_BuildTrusteeWithSidA
 D$ Sz_Win32ApiFcn_Callback12
 D$ Sz_Win32ApiFcn_Callback16
 D$ Sz_Win32ApiFcn_Callback20
 D$ Sz_Win32ApiFcn_Callback24
 D$ Sz_Win32ApiFcn_Callback28
 D$ Sz_Win32ApiFcn_Callback32
 D$ Sz_Win32ApiFcn_Callback36
 D$ Sz_Win32ApiFcn_Callback4
 D$ Sz_Win32ApiFcn_Callback40
 D$ Sz_Win32ApiFcn_Callback44
 D$ Sz_Win32ApiFcn_Callback48
 D$ Sz_Win32ApiFcn_Callback52
 D$ Sz_Win32ApiFcn_Callback56
 D$ Sz_Win32ApiFcn_Callback60
 D$ Sz_Win32ApiFcn_Callback64
 D$ Sz_Win32ApiFcn_Callback8
 D$ Sz_Win32ApiFcn_CallMsgFilterA
 D$ Sz_Win32ApiFcn_CallNamedPipeA
 D$ Sz_Win32ApiFcn_CallNextHookEx
 D$ Sz_Win32ApiFcn_CallWindowProcA
 D$ Sz_Win32ApiFcn_CancelDC
 D$ Sz_Win32ApiFcn_CancelIo
 D$ Sz_Win32ApiFcn_CancelNtmsLibraryRequest
 D$ Sz_Win32ApiFcn_CancelNtmsOperatorRequest
 D$ Sz_Win32ApiFcn_CancelOverlappedAccess
 D$ Sz_Win32ApiFcn_CancelWaitableTimer
 D$ Sz_Win32ApiFcn_CanResourceBeDependent
 D$ Sz_Win32ApiFcn_capCreateCaptureWindowA
 D$ Sz_Win32ApiFcn_capGetDriverDescriptionA
 D$ Sz_Win32ApiFcn_CaptureAndConvertAnsiArg
 D$ Sz_Win32ApiFcn_CaptureStringArg
 D$ Sz_Win32ApiFcn_CascadeChildWindows
 D$ Sz_Win32ApiFcn_CascadeWindows
 D$ Sz_Win32ApiFcn_CbOfEncoded
 D$ Sz_Win32ApiFcn_CchOfEncoding
 D$ Sz_Win32ApiFcn_CElapsed
 D$ Sz_Win32ApiFcn_CenterDialog
 D$ Sz_Win32ApiFcn_CenterWindowRelativeToParent
 D$ Sz_Win32ApiFcn_CertAddCertificateContextToStore
 D$ Sz_Win32ApiFcn_CertAddCRLContextToStore
 D$ Sz_Win32ApiFcn_CertAddCTLContextToStore
 D$ Sz_Win32ApiFcn_CertAddEncodedCertificateToStore
 D$ Sz_Win32ApiFcn_CertAddEncodedCertificateToSystemStoreA
 D$ Sz_Win32ApiFcn_CertAddEncodedCRLToStore
 D$ Sz_Win32ApiFcn_CertAddEncodedCTLToStore
 D$ Sz_Win32ApiFcn_CertAddEnhancedKeyUsageIdentifier
 D$ Sz_Win32ApiFcn_CertAddSerializedElementToStore
 D$ Sz_Win32ApiFcn_CertAlgIdToOID
 D$ Sz_Win32ApiFcn_CertCloseStore
 D$ Sz_Win32ApiFcn_CertCompareCertificate
 D$ Sz_Win32ApiFcn_CertCompareCertificateName
 D$ Sz_Win32ApiFcn_CertCompareIntegerBlob
 D$ Sz_Win32ApiFcn_CertComparePublicKeyInfo
 D$ Sz_Win32ApiFcn_CertCreateCertificateContext
 D$ Sz_Win32ApiFcn_CertCreateCRLContext
 D$ Sz_Win32ApiFcn_CertCreateCTLContext
 D$ Sz_Win32ApiFcn_CertDeleteCertificateFromStore
 D$ Sz_Win32ApiFcn_CertDeleteCRLFromStore
 D$ Sz_Win32ApiFcn_CertDeleteCTLFromStore
 D$ Sz_Win32ApiFcn_CertDuplicateCertificateContext
 D$ Sz_Win32ApiFcn_CertDuplicateCRLContext
 D$ Sz_Win32ApiFcn_CertDuplicateCTLContext
 D$ Sz_Win32ApiFcn_CertDuplicateStore
 D$ Sz_Win32ApiFcn_CertEnumCertificateContextProperties
 D$ Sz_Win32ApiFcn_CertEnumCertificatesInStore
 D$ Sz_Win32ApiFcn_CertEnumCRLContextProperties
 D$ Sz_Win32ApiFcn_CertEnumCTLContextProperties
 D$ Sz_Win32ApiFcn_CertEnumCTLsInStore
 D$ Sz_Win32ApiFcn_CertFindAttribute
 D$ Sz_Win32ApiFcn_CertFindCertificateInStore
 D$ Sz_Win32ApiFcn_CertFindCTLInStore
 D$ Sz_Win32ApiFcn_CertFindExtension
 D$ Sz_Win32ApiFcn_CertFindRDNAttr
 D$ Sz_Win32ApiFcn_CertFindSubjectInCTL
 D$ Sz_Win32ApiFcn_CertFreeCertificateContext
 D$ Sz_Win32ApiFcn_CertFreeCRLContext
 D$ Sz_Win32ApiFcn_CertFreeCTLContext
 D$ Sz_Win32ApiFcn_CertGetCertificateContextProperty
 D$ Sz_Win32ApiFcn_CertGetCRLContextProperty
 D$ Sz_Win32ApiFcn_CertGetCRLFromStore
 D$ Sz_Win32ApiFcn_CertGetCTLContextProperty
 D$ Sz_Win32ApiFcn_CertGetEnhancedKeyUsage
 D$ Sz_Win32ApiFcn_CertGetIntendedKeyUsage
 D$ Sz_Win32ApiFcn_CertGetIssuerCertificateFromStore
 D$ Sz_Win32ApiFcn_CertGetSubjectCertificateFromStore
 D$ Sz_Win32ApiFcn_CertIsRDNAttrsInCertificateName
 D$ Sz_Win32ApiFcn_CertNameToStrA
 D$ Sz_Win32ApiFcn_CertOIDToAlgId
 D$ Sz_Win32ApiFcn_CertOpenStore
 D$ Sz_Win32ApiFcn_CertOpenSystemStoreA
 D$ Sz_Win32ApiFcn_CertRDNValueToStrA
 D$ Sz_Win32ApiFcn_CertRemoveEnhancedKeyUsageIdentifier
 D$ Sz_Win32ApiFcn_CertSaveStore
 D$ Sz_Win32ApiFcn_CertSerializeCertificateStoreElement
 D$ Sz_Win32ApiFcn_CertSerializeCRLStoreElement
 D$ Sz_Win32ApiFcn_CertSerializeCTLStoreElement
 D$ Sz_Win32ApiFcn_CertSetCertificateContextProperty
 D$ Sz_Win32ApiFcn_CertSetCRLContextProperty
 D$ Sz_Win32ApiFcn_CertSetCTLContextProperty
 D$ Sz_Win32ApiFcn_CertSetEnhancedKeyUsage
 D$ Sz_Win32ApiFcn_CertStrToNameA
 D$ Sz_Win32ApiFcn_CertVerifyCRLRevocation
 D$ Sz_Win32ApiFcn_CertVerifyCRLTimeValidity
 D$ Sz_Win32ApiFcn_CertVerifyCTLUsage
 D$ Sz_Win32ApiFcn_CertVerifyRevocation
 D$ Sz_Win32ApiFcn_CertVerifySubjectCertificateContext
 D$ Sz_Win32ApiFcn_CertVerifyTimeValidity
 D$ Sz_Win32ApiFcn_CertVerifyValidityNesting
 D$ Sz_Win32ApiFcn_ChangeClipboardChain
 D$ Sz_Win32ApiFcn_ChangeClusterResourceGroup
 D$ Sz_Win32ApiFcn_ChangeDisplaySettingsA
 D$ Sz_Win32ApiFcn_ChangeDisplaySettingsExA
 D$ Sz_Win32ApiFcn_ChangeIdleRoutine
 D$ Sz_Win32ApiFcn_ChangeMenuA
 D$ Sz_Win32ApiFcn_ChangeServiceConfig2A
 D$ Sz_Win32ApiFcn_ChangeServiceConfigA
 D$ Sz_Win32ApiFcn_ChangeSupervisorPassword
 D$ Sz_Win32ApiFcn_char_array_from_ndr
 D$ Sz_Win32ApiFcn_char_from_ndr
 D$ Sz_Win32ApiFcn_CharacterToSymbol
 D$ Sz_Win32ApiFcn_CharLowerA
 D$ Sz_Win32ApiFcn_CharLowerBuffA
 D$ Sz_Win32ApiFcn_CharNextA
 D$ Sz_Win32ApiFcn_CharNextExA
 D$ Sz_Win32ApiFcn_CharPrevA
 D$ Sz_Win32ApiFcn_CharPrevExA
 D$ Sz_Win32ApiFcn_CharToOemA
 D$ Sz_Win32ApiFcn_CharToOemBuffA
 D$ Sz_Win32ApiFcn_CharUpperA
 D$ Sz_Win32ApiFcn_CharUpperBuffA
 D$ Sz_Win32ApiFcn_CheckBitmapBits
 D$ Sz_Win32ApiFcn_CheckColors
 D$ Sz_Win32ApiFcn_CheckColorsInGamut
 D$ Sz_Win32ApiFcn_CheckDlgButton
 D$ Sz_Win32ApiFcn_CheckEscapesA
 D$ Sz_Win32ApiFcn_CheckMenuItem
 D$ Sz_Win32ApiFcn_CheckMenuRadioItem
 D$ Sz_Win32ApiFcn_CheckRadioButton
 D$ Sz_Win32ApiFcn_CheckSumMappedFile
 D$ Sz_Win32ApiFcn_ChildWindowFromPoint
 D$ Sz_Win32ApiFcn_ChildWindowFromPointEx
 D$ Sz_Win32ApiFcn_ChooseColorA
 D$ Sz_Win32ApiFcn_ChooseFontA
 D$ Sz_Win32ApiFcn_ChoosePixelFormat
 D$ Sz_Win32ApiFcn_Chord
 D$ Sz_Win32ApiFcn_ChrCmpIA
 D$ Sz_Win32ApiFcn_CIBuildQueryNode
 D$ Sz_Win32ApiFcn_CIBuildQueryTree
 D$ Sz_Win32ApiFcn_CICreateCommand
 D$ Sz_Win32ApiFcn_CIMakeICommand
 D$ Sz_Win32ApiFcn_CIRestrictionToFullTree
 D$ Sz_Win32ApiFcn_CITextToFullTree
 D$ Sz_Win32ApiFcn_CITextToSelectTree
 D$ Sz_Win32ApiFcn_CleanNtmsDrive
 D$ Sz_Win32ApiFcn_CleanUp
 D$ Sz_Win32ApiFcn_ClearCommBreak
 D$ Sz_Win32ApiFcn_ClearCommError
 D$ Sz_Win32ApiFcn_ClearCustData
 D$ Sz_Win32ApiFcn_ClearEventLogA
 D$ Sz_Win32ApiFcn_CLIENT_ALLOC
 D$ Sz_Win32ApiFcn_CLIENT_FREE
 D$ Sz_Win32ApiFcn_ClientToScreen
 D$ Sz_Win32ApiFcn_ClipCursor
 D$ Sz_Win32ApiFcn_CLIPFORMAT_UserFree
 D$ Sz_Win32ApiFcn_CLIPFORMAT_UserMarshal
 D$ Sz_Win32ApiFcn_CLIPFORMAT_UserSize
 D$ Sz_Win32ApiFcn_CLIPFORMAT_UserUnmarshal
 D$ Sz_Win32ApiFcn_CloseClipboard
 D$ Sz_Win32ApiFcn_CloseCluster
 D$ Sz_Win32ApiFcn_CloseClusterGroup
 D$ Sz_Win32ApiFcn_CloseClusterNetInterface
 D$ Sz_Win32ApiFcn_CloseClusterNetwork
 D$ Sz_Win32ApiFcn_CloseClusterNode
 D$ Sz_Win32ApiFcn_CloseClusterNotifyPort
 D$ Sz_Win32ApiFcn_CloseClusterResource
 D$ Sz_Win32ApiFcn_CloseColorProfile
 D$ Sz_Win32ApiFcn_CloseConsoleHandle
 D$ Sz_Win32ApiFcn_CloseDesktop
 D$ Sz_Win32ApiFcn_CloseDriver
 D$ Sz_Win32ApiFcn_CloseEnhMetaFile
 D$ Sz_Win32ApiFcn_CloseEventLog
 D$ Sz_Win32ApiFcn_CloseFigure
 D$ Sz_Win32ApiFcn_CloseHandle
 D$ Sz_Win32ApiFcn_CloseIMsgSession
 D$ Sz_Win32ApiFcn_CloseMetaFile
 D$ Sz_Win32ApiFcn_CloseNtmsNotification
 D$ Sz_Win32ApiFcn_CloseNtmsSession
 D$ Sz_Win32ApiFcn_ClosePrinter
 D$ Sz_Win32ApiFcn_CloseProfileUserMapping
 D$ Sz_Win32ApiFcn_CloseRaw
 D$ Sz_Win32ApiFcn_CloseServiceHandle
 D$ Sz_Win32ApiFcn_closesocket
 D$ Sz_Win32ApiFcn_CloseWindow
 D$ Sz_Win32ApiFcn_CloseWindowStation
 D$ Sz_Win32ApiFcn_CLSIDFromProgID
 D$ Sz_Win32ApiFcn_CLSIDFromString
 D$ Sz_Win32ApiFcn_ClusterCloseEnum
 D$ Sz_Win32ApiFcn_ClusterEnum
 D$ Sz_Win32ApiFcn_ClusterGroupCloseEnum
 D$ Sz_Win32ApiFcn_ClusterGroupControl
 D$ Sz_Win32ApiFcn_ClusterGroupEnum
 D$ Sz_Win32ApiFcn_ClusterGroupOpenEnum
 D$ Sz_Win32ApiFcn_ClusterNetInterfaceControl
 D$ Sz_Win32ApiFcn_ClusterNetworkCloseEnum
 D$ Sz_Win32ApiFcn_ClusterNetworkControl
 D$ Sz_Win32ApiFcn_ClusterNetworkEnum
 D$ Sz_Win32ApiFcn_ClusterNetworkOpenEnum
 D$ Sz_Win32ApiFcn_ClusterNodeCloseEnum
 D$ Sz_Win32ApiFcn_ClusterNodeControl
 D$ Sz_Win32ApiFcn_ClusterNodeEnum
 D$ Sz_Win32ApiFcn_ClusterNodeOpenEnum
 D$ Sz_Win32ApiFcn_ClusterOpenEnum
 D$ Sz_Win32ApiFcn_ClusterRegCloseKey
 D$ Sz_Win32ApiFcn_ClusterRegCreateKey
 D$ Sz_Win32ApiFcn_ClusterRegDeleteKey
 D$ Sz_Win32ApiFcn_ClusterRegDeleteValue
 D$ Sz_Win32ApiFcn_ClusterRegEnumKey
 D$ Sz_Win32ApiFcn_ClusterRegEnumValue
 D$ Sz_Win32ApiFcn_ClusterRegGetKeySecurity
 D$ Sz_Win32ApiFcn_ClusterRegOpenKey
 D$ Sz_Win32ApiFcn_ClusterRegQueryInfoKey
 D$ Sz_Win32ApiFcn_ClusterRegQueryValue
 D$ Sz_Win32ApiFcn_ClusterRegSetKeySecurity
 D$ Sz_Win32ApiFcn_ClusterRegSetValue
 D$ Sz_Win32ApiFcn_ClusterResourceCloseEnum
 D$ Sz_Win32ApiFcn_ClusterResourceControl
 D$ Sz_Win32ApiFcn_ClusterResourceEnum
 D$ Sz_Win32ApiFcn_ClusterResourceOpenEnum
 D$ Sz_Win32ApiFcn_ClusterResourceTypeControl
 D$ Sz_Win32ApiFcn_ClusterSplClose
 D$ Sz_Win32ApiFcn_ClusterSplIsAlive
 D$ Sz_Win32ApiFcn_ClusterSplOpen
 D$ Sz_Win32ApiFcn_ClusWorkerCheckTerminate
 D$ Sz_Win32ApiFcn_ClusWorkerCreate
 D$ Sz_Win32ApiFcn_ClusWorkerStart
 D$ Sz_Win32ApiFcn_ClusWorkerTerminate
 D$ Sz_Win32ApiFcn_CmdBatNotification
 D$ Sz_Win32ApiFcn_CoAddRefServerProcess
 D$ Sz_Win32ApiFcn_CoBuildVersion
 D$ Sz_Win32ApiFcn_CoCancelCall
 D$ Sz_Win32ApiFcn_CoCopyProxy
 D$ Sz_Win32ApiFcn_CoCreateFreeThreadedMarshaler
 D$ Sz_Win32ApiFcn_CoCreateGuid
 D$ Sz_Win32ApiFcn_CoCreateInstance
 D$ Sz_Win32ApiFcn_CoCreateInstanceEx
 D$ Sz_Win32ApiFcn_CoDisconnectObject
 D$ Sz_Win32ApiFcn_CoDosDateTimeToFileTime
 D$ Sz_Win32ApiFcn_CoFileTimeNow
 D$ Sz_Win32ApiFcn_CoFileTimeToDosDateTime
 D$ Sz_Win32ApiFcn_CoFreeAllLibraries
 D$ Sz_Win32ApiFcn_CoFreeLibrary
 D$ Sz_Win32ApiFcn_CoFreeUnusedLibraries
 D$ Sz_Win32ApiFcn_CoGetCallContext
 D$ Sz_Win32ApiFcn_CoGetCallerTID
 D$ Sz_Win32ApiFcn_CoGetCancelObject
 D$ Sz_Win32ApiFcn_CoGetClassAccess
 D$ Sz_Win32ApiFcn_CoGetClassInfo
 D$ Sz_Win32ApiFcn_CoGetClassObject
 D$ Sz_Win32ApiFcn_CoGetClassObjectFromURL
 D$ Sz_Win32ApiFcn_CoGetCurrentLogicalThreadId
 D$ Sz_Win32ApiFcn_CoGetCurrentProcess
 D$ Sz_Win32ApiFcn_CoGetInstanceFromFile
 D$ Sz_Win32ApiFcn_CoGetInstanceFromIStorage
 D$ Sz_Win32ApiFcn_CoGetInterfaceAndReleaseStream
 D$ Sz_Win32ApiFcn_CoGetMalloc
 D$ Sz_Win32ApiFcn_CoGetMarshalSizeMax
 D$ Sz_Win32ApiFcn_CoGetObject
 D$ Sz_Win32ApiFcn_CoGetPSClsid
 D$ Sz_Win32ApiFcn_CoGetPublishedAppInfo
 D$ Sz_Win32ApiFcn_CoGetStandardMarshal
 D$ Sz_Win32ApiFcn_CoGetState
 D$ Sz_Win32ApiFcn_CoGetStaticMarshal
 D$ Sz_Win32ApiFcn_CoGetStaticObjectPacket
 D$ Sz_Win32ApiFcn_CoGetStdMarshalEx
 D$ Sz_Win32ApiFcn_CoGetTIDFromIPID
 D$ Sz_Win32ApiFcn_CoGetTreatAsClass
 D$ Sz_Win32ApiFcn_CoImpersonateClient
 D$ Sz_Win32ApiFcn_CoInitialize
 D$ Sz_Win32ApiFcn_CoInitializeEx
 D$ Sz_Win32ApiFcn_CoInitializeSecurity
 D$ Sz_Win32ApiFcn_CoInstall
 D$ Sz_Win32ApiFcn_CoInternetCombineUrl
 D$ Sz_Win32ApiFcn_CoInternetCompareUrl
 D$ Sz_Win32ApiFcn_CoInternetCreateSecurityManager
 D$ Sz_Win32ApiFcn_CoInternetCreateZoneManager
 D$ Sz_Win32ApiFcn_CoInternetGetProtocolFlags
 D$ Sz_Win32ApiFcn_CoInternetGetSecurityUrl
 D$ Sz_Win32ApiFcn_CoInternetGetSession
 D$ Sz_Win32ApiFcn_CoInternetParseUrl
 D$ Sz_Win32ApiFcn_CoInternetQueryInfo
 D$ Sz_Win32ApiFcn_CoIsHandlerConnected
 D$ Sz_Win32ApiFcn_CoIsOle1Class
 D$ Sz_Win32ApiFcn_CoLoadLibrary
 D$ Sz_Win32ApiFcn_CoLockObjectExternal
 D$ Sz_Win32ApiFcn_ColorCorrectPalette
 D$ Sz_Win32ApiFcn_ColorMatchToTarget
 D$ Sz_Win32ApiFcn_CoMarshalHresult
 D$ Sz_Win32ApiFcn_CoMarshalInterface
 D$ Sz_Win32ApiFcn_CoMarshalInterThreadInterfaceInStream
 D$ Sz_Win32ApiFcn_CombineRgn
 D$ Sz_Win32ApiFcn_CombineTransform
 D$ Sz_Win32ApiFcn_CommConfigDialogA
 D$ Sz_Win32ApiFcn_CommDlgExtendedError
 D$ Sz_Win32ApiFcn_CommitUrlCacheEntryA
 D$ Sz_Win32ApiFcn_CompareFileTime
 D$ Sz_Win32ApiFcn_compareParams
 D$ Sz_Win32ApiFcn_CompareStringA
 D$ Sz_Win32ApiFcn_ComponentFromIndex
 D$ Sz_Win32ApiFcn_CompressPenData
 D$ Sz_Win32ApiFcn_ConcatenatePaths
 D$ Sz_Win32ApiFcn_ConfigHREC
 D$ Sz_Win32ApiFcn_ConfigurePortA
 D$ Sz_Win32ApiFcn_connect
 D$ Sz_Win32ApiFcn_ConnectNamedPipe
 D$ Sz_Win32ApiFcn_ConnectToPrinterDlg
 D$ Sz_Win32ApiFcn_ConsoleMenuControl
 D$ Sz_Win32ApiFcn_ContainsPalette
 D$ Sz_Win32ApiFcn_ContinueDebugEvent
 D$ Sz_Win32ApiFcn_ControlService
 D$ Sz_Win32ApiFcn_ConvertAccessToSecurityDescriptorA
 D$ Sz_Win32ApiFcn_ConvertAnsiDevModeToUnicodeDevmode
 D$ Sz_Win32ApiFcn_ConvertDefaultLocale
 D$ Sz_Win32ApiFcn_ConvertSecurityDescriptorToAccessA
 D$ Sz_Win32ApiFcn_ConvertSecurityDescriptorToAccessNamedA
 D$ Sz_Win32ApiFcn_ConvertThreadToFiber
 D$ Sz_Win32ApiFcn_ConvertToAutoInheritPrivateObjectSecurity
 D$ Sz_Win32ApiFcn_ConvertUnicodeDevModeToAnsiDevmode
 D$ Sz_Win32ApiFcn_copy3
 D$ Sz_Win32ApiFcn_CopyAcceleratorTableA
 D$ Sz_Win32ApiFcn_CopyBindInfo
 D$ Sz_Win32ApiFcn_CopyEnhMetaFileA
 D$ Sz_Win32ApiFcn_CopyFileA
 D$ Sz_Win32ApiFcn_CopyFileExA
 D$ Sz_Win32ApiFcn_CopyIcon
 D$ Sz_Win32ApiFcn_CopyImage
 D$ Sz_Win32ApiFcn_CopyLZFile
 D$ Sz_Win32ApiFcn_copymat3
 D$ Sz_Win32ApiFcn_CopyMetaFileA
 D$ Sz_Win32ApiFcn_CopyPdb
 D$ Sz_Win32ApiFcn_CopyRect
 D$ Sz_Win32ApiFcn_CopySid
 D$ Sz_Win32ApiFcn_CopyStgMedium
 D$ Sz_Win32ApiFcn_CoQueryAuthenticationServices
 D$ Sz_Win32ApiFcn_CoQueryClientBlanket
 D$ Sz_Win32ApiFcn_CoQueryProxyBlanket
 D$ Sz_Win32ApiFcn_CoQueryReleaseObject
 D$ Sz_Win32ApiFcn_CoRegisterChannelHook
 D$ Sz_Win32ApiFcn_CoRegisterClassObject
 D$ Sz_Win32ApiFcn_CoRegisterMallocSpy
 D$ Sz_Win32ApiFcn_CoRegisterMessageFilter
 D$ Sz_Win32ApiFcn_CoRegisterPSClsid
 D$ Sz_Win32ApiFcn_CoRegisterSurrogate
 D$ Sz_Win32ApiFcn_CoReleaseMarshalData
 D$ Sz_Win32ApiFcn_CoReleaseServerProcess
 D$ Sz_Win32ApiFcn_CoResumeClassObjects
 D$ Sz_Win32ApiFcn_CoRevertToSelf
 D$ Sz_Win32ApiFcn_CoRevokeClassObject
 D$ Sz_Win32ApiFcn_CoRevokeMallocSpy
 D$ Sz_Win32ApiFcn_CorrectWriting
 D$ Sz_Win32ApiFcn_CoSetCancelObject
 D$ Sz_Win32ApiFcn_CoSetProxyBlanket
 D$ Sz_Win32ApiFcn_CoSetState
 D$ Sz_Win32ApiFcn_CoSuspendClassObjects
 D$ Sz_Win32ApiFcn_CoSwitchCallContext
 D$ Sz_Win32ApiFcn_CoTaskMemAlloc
 D$ Sz_Win32ApiFcn_CoTaskMemFree
 D$ Sz_Win32ApiFcn_CoTaskMemRealloc
 D$ Sz_Win32ApiFcn_CoTestCancel
 D$ Sz_Win32ApiFcn_CoTreatAsClass
 D$ Sz_Win32ApiFcn_CoUninitialize
 D$ Sz_Win32ApiFcn_CoUnmarshalHresult
 D$ Sz_Win32ApiFcn_CoUnmarshalInterface
 D$ Sz_Win32ApiFcn_CountClipboardFormats
 D$ Sz_Win32ApiFcn_CreateAcceleratorTableA
 D$ Sz_Win32ApiFcn_CreateAntiMoniker
 D$ Sz_Win32ApiFcn_CreateAsyncBindCtx
 D$ Sz_Win32ApiFcn_CreateAsyncBindCtxEx
 D$ Sz_Win32ApiFcn_CreateAudioMediaType
 D$ Sz_Win32ApiFcn_CreateBindCtx
 D$ Sz_Win32ApiFcn_CreateBindProtocol
 D$ Sz_Win32ApiFcn_CreateBitmap
 D$ Sz_Win32ApiFcn_CreateBitmapIndirect
 D$ Sz_Win32ApiFcn_CreateBrushIndirect
 D$ Sz_Win32ApiFcn_CreateCaret
 D$ Sz_Win32ApiFcn_CreateCIPalette
 D$ Sz_Win32ApiFcn_CreateClassMoniker
 D$ Sz_Win32ApiFcn_CreateClusterGroup
 D$ Sz_Win32ApiFcn_CreateClusterNotifyPort
 D$ Sz_Win32ApiFcn_CreateClusterResource
 D$ Sz_Win32ApiFcn_CreateClusterResourceType
 D$ Sz_Win32ApiFcn_CreateColorSpaceA
 D$ Sz_Win32ApiFcn_CreateColorTransformA
 D$ Sz_Win32ApiFcn_CreateCompatibleBitmap
 D$ Sz_Win32ApiFcn_CreateCompatibleDC
 D$ Sz_Win32ApiFcn_CreateCompatibleHRC
 D$ Sz_Win32ApiFcn_CreateConsoleScreenBuffer
 D$ Sz_Win32ApiFcn_CreateCursor
 D$ Sz_Win32ApiFcn_CreateDataAdviseHolder
 D$ Sz_Win32ApiFcn_CreateDataCache
 D$ Sz_Win32ApiFcn_CreateDCA
 D$ Sz_Win32ApiFcn_CreateDesktopA
 D$ Sz_Win32ApiFcn_CreateDeviceLinkProfile
 D$ Sz_Win32ApiFcn_CreateDialogIndirectParamA
 D$ Sz_Win32ApiFcn_CreateDialogParamA
 D$ Sz_Win32ApiFcn_CreateDIBitmap
 D$ Sz_Win32ApiFcn_CreateDIBPatternBrush
 D$ Sz_Win32ApiFcn_CreateDIBPatternBrushPt
 D$ Sz_Win32ApiFcn_CreateDIBSection
 D$ Sz_Win32ApiFcn_CreateDirectoryA
 D$ Sz_Win32ApiFcn_CreateDirectoryExA
 D$ Sz_Win32ApiFcn_CreateDiscardableBitmap
 D$ Sz_Win32ApiFcn_CreateDispTypeInfo
 D$ Sz_Win32ApiFcn_CreateEditableStream
 D$ Sz_Win32ApiFcn_CreateEllipticRgn
 D$ Sz_Win32ApiFcn_CreateEllipticRgnIndirect
 D$ Sz_Win32ApiFcn_CreateEnhMetaFileA
 D$ Sz_Win32ApiFcn_CreateErrorInfo
 D$ Sz_Win32ApiFcn_CreateEventA
 D$ Sz_Win32ApiFcn_CreateFiber
 D$ Sz_Win32ApiFcn_CreateFileA
 D$ Sz_Win32ApiFcn_CreateFileMappingA
 D$ Sz_Win32ApiFcn_CreateFileMoniker
 D$ Sz_Win32ApiFcn_CreateFileU
 D$ Sz_Win32ApiFcn_CreateFontA
 D$ Sz_Win32ApiFcn_CreateFontIndirectA
 D$ Sz_Win32ApiFcn_CreateFontIndirectExA
 D$ Sz_Win32ApiFcn_CreateFormatEnumerator
 D$ Sz_Win32ApiFcn_CreateGenericComposite
 D$ Sz_Win32ApiFcn_CreateHalftonePalette
 D$ Sz_Win32ApiFcn_CreateHardLinkA
 D$ Sz_Win32ApiFcn_CreateHatchBrush
 D$ Sz_Win32ApiFcn_CreateHWL
 D$ Sz_Win32ApiFcn_CreateICA
 D$ Sz_Win32ApiFcn_CreateIcon
 D$ Sz_Win32ApiFcn_CreateIconFromResource
 D$ Sz_Win32ApiFcn_CreateIconFromResourceEx
 D$ Sz_Win32ApiFcn_CreateIconIndirect
 D$ Sz_Win32ApiFcn_CreateILockBytesOnHGlobal
 D$ Sz_Win32ApiFcn_CreateInkset
 D$ Sz_Win32ApiFcn_CreateInksetHRCRESULT
 D$ Sz_Win32ApiFcn_CreateIoCompletionPort
 D$ Sz_Win32ApiFcn_CreateIProp
 D$ Sz_Win32ApiFcn_CreateItemMoniker
 D$ Sz_Win32ApiFcn_CreateJobObjectA
 D$ Sz_Win32ApiFcn_CreateMailslotA
 D$ Sz_Win32ApiFcn_CreateMappedBitmap
 D$ Sz_Win32ApiFcn_CreateMDIWindowA
 D$ Sz_Win32ApiFcn_CreateMemoryAllocator
 D$ Sz_Win32ApiFcn_CreateMenu
 D$ Sz_Win32ApiFcn_CreateMetaFileA
 D$ Sz_Win32ApiFcn_CreateMultiProfileTransform
 D$ Sz_Win32ApiFcn_CreateMutexA
 D$ Sz_Win32ApiFcn_CreateNamedPipeA
 D$ Sz_Win32ApiFcn_CreateNtmsMediaPoolA
 D$ Sz_Win32ApiFcn_CreateOleAdviseHolder
 D$ Sz_Win32ApiFcn_CreatePalette
 D$ Sz_Win32ApiFcn_CreatePatternBrush
 D$ Sz_Win32ApiFcn_CreatePen
 D$ Sz_Win32ApiFcn_CreatePenDataEx
 D$ Sz_Win32ApiFcn_CreatePenDataHRC
 D$ Sz_Win32ApiFcn_CreatePenDataRegion
 D$ Sz_Win32ApiFcn_CreatePenIndirect
 D$ Sz_Win32ApiFcn_CreatePipe
 D$ Sz_Win32ApiFcn_CreatePointerMoniker
 D$ Sz_Win32ApiFcn_CreatePolygonRgn
 D$ Sz_Win32ApiFcn_CreatePolyPolygonRgn
 D$ Sz_Win32ApiFcn_CreatePopupMenu
 D$ Sz_Win32ApiFcn_CreatePosPassThru
 D$ Sz_Win32ApiFcn_CreatePrinterIC
 D$ Sz_Win32ApiFcn_CreatePrivateObjectSecurity
 D$ Sz_Win32ApiFcn_CreatePrivateObjectSecurityEx
 D$ Sz_Win32ApiFcn_CreateProcessA
 D$ Sz_Win32ApiFcn_CreateProcessAsUserA
 D$ Sz_Win32ApiFcn_CreateProfileFromLogColorSpaceA
 D$ Sz_Win32ApiFcn_CreatePropertySheetPageA
 D$ Sz_Win32ApiFcn_CreateRectRgn
 D$ Sz_Win32ApiFcn_CreateRectRgnIndirect
 D$ Sz_Win32ApiFcn_CreateRemoteThread
 D$ Sz_Win32ApiFcn_CreateRestrictedToken
 D$ Sz_Win32ApiFcn_CreateRGBPalette
 D$ Sz_Win32ApiFcn_CreateRoundRectRgn
 D$ Sz_Win32ApiFcn_CreateScalableFontResourceA
 D$ Sz_Win32ApiFcn_CreateSemaphoreA
 D$ Sz_Win32ApiFcn_CreateServiceA
 D$ Sz_Win32ApiFcn_CreateSocketPort
 D$ Sz_Win32ApiFcn_CreateSolidBrush
 D$ Sz_Win32ApiFcn_CreateStatusWindowA
 D$ Sz_Win32ApiFcn_CreateStdAccessibleObject
 D$ Sz_Win32ApiFcn_CreateStdDispatch
 D$ Sz_Win32ApiFcn_CreateStdProgressIndicator
 D$ Sz_Win32ApiFcn_CreateStreamOnHGlobal
 D$ Sz_Win32ApiFcn_CreateTable
 D$ Sz_Win32ApiFcn_CreateTapePartition
 D$ Sz_Win32ApiFcn_CreateTestList
 D$ Sz_Win32ApiFcn_CreateThread
 D$ Sz_Win32ApiFcn_CreateToolbar
 D$ Sz_Win32ApiFcn_CreateToolbarEx
 D$ Sz_Win32ApiFcn_CreateToolhelp32Snapshot
 D$ Sz_Win32ApiFcn_CreateTypeLib
 D$ Sz_Win32ApiFcn_CreateTypeLib2
 D$ Sz_Win32ApiFcn_CreateUpDownControl
 D$ Sz_Win32ApiFcn_CreateUrlCacheContainerA
 D$ Sz_Win32ApiFcn_CreateUrlCacheEntryA
 D$ Sz_Win32ApiFcn_CreateUrlCacheGroup
 D$ Sz_Win32ApiFcn_CreateURLMoniker
 D$ Sz_Win32ApiFcn_CreateVirtualBuffer
 D$ Sz_Win32ApiFcn_CreateWaitableTimerA
 D$ Sz_Win32ApiFcn_CreateWindowExA
 D$ Sz_Win32ApiFcn_CreateWindowStationA
 D$ Sz_Win32ApiFcn_crossprod
 D$ Sz_Win32ApiFcn_CryptAcquireContextA
 D$ Sz_Win32ApiFcn_CryptAcquireContextU
 D$ Sz_Win32ApiFcn_CryptContextAddRef
 D$ Sz_Win32ApiFcn_CryptCreateHash
 D$ Sz_Win32ApiFcn_CryptDecodeMessage
 D$ Sz_Win32ApiFcn_CryptDecodeObject
 D$ Sz_Win32ApiFcn_CryptDecrypt
 D$ Sz_Win32ApiFcn_CryptDecryptAndVerifyMessageSignature
 D$ Sz_Win32ApiFcn_CryptDecryptMessage
 D$ Sz_Win32ApiFcn_CryptDeriveKey
 D$ Sz_Win32ApiFcn_CryptDestroyHash
 D$ Sz_Win32ApiFcn_CryptDestroyKey
 D$ Sz_Win32ApiFcn_CryptDuplicateHash
 D$ Sz_Win32ApiFcn_CryptDuplicateKey
 D$ Sz_Win32ApiFcn_CryptEncodeObject
 D$ Sz_Win32ApiFcn_CryptEncrypt
 D$ Sz_Win32ApiFcn_CryptEncryptMessage
 D$ Sz_Win32ApiFcn_CryptEnumOIDFunction
 D$ Sz_Win32ApiFcn_CryptEnumProvidersA
 D$ Sz_Win32ApiFcn_CryptEnumProviderTypesA
 D$ Sz_Win32ApiFcn_CryptExportKey
 D$ Sz_Win32ApiFcn_CryptExportPublicKeyInfo
 D$ Sz_Win32ApiFcn_CryptExportPublicKeyInfoEx
 D$ Sz_Win32ApiFcn_CryptFormatObject
 D$ Sz_Win32ApiFcn_CryptFreeOIDFunctionAddress
 D$ Sz_Win32ApiFcn_CryptGenKey
 D$ Sz_Win32ApiFcn_CryptGenRandom
 D$ Sz_Win32ApiFcn_CryptGetDefaultOIDDllList
 D$ Sz_Win32ApiFcn_CryptGetDefaultOIDFunctionAddress
 D$ Sz_Win32ApiFcn_CryptGetDefaultProviderA
 D$ Sz_Win32ApiFcn_CryptGetHashParam
 D$ Sz_Win32ApiFcn_CryptGetKeyParam
 D$ Sz_Win32ApiFcn_CryptGetMessageCertificates
 D$ Sz_Win32ApiFcn_CryptGetMessageSignerCount
 D$ Sz_Win32ApiFcn_CryptGetOIDFunctionAddress
 D$ Sz_Win32ApiFcn_CryptGetOIDFunctionValue
 D$ Sz_Win32ApiFcn_CryptGetProvParam
 D$ Sz_Win32ApiFcn_CryptGetUserKey
 D$ Sz_Win32ApiFcn_CryptHashCertificate
 D$ Sz_Win32ApiFcn_CryptHashData
 D$ Sz_Win32ApiFcn_CryptHashMessage
 D$ Sz_Win32ApiFcn_CryptHashPublicKeyInfo
 D$ Sz_Win32ApiFcn_CryptHashSessionKey
 D$ Sz_Win32ApiFcn_CryptHashToBeSigned
 D$ Sz_Win32ApiFcn_CryptImportKey
 D$ Sz_Win32ApiFcn_CryptImportPublicKeyInfo
 D$ Sz_Win32ApiFcn_CryptImportPublicKeyInfoEx
 D$ Sz_Win32ApiFcn_CryptInitOIDFunctionSet
 D$ Sz_Win32ApiFcn_CryptInstallOIDFunctionAddress
 D$ Sz_Win32ApiFcn_CryptLoadSip
 D$ Sz_Win32ApiFcn_CryptMsgCalculateEncodedLength
 D$ Sz_Win32ApiFcn_CryptMsgClose
 D$ Sz_Win32ApiFcn_CryptMsgControl
 D$ Sz_Win32ApiFcn_CryptMsgCountersign
 D$ Sz_Win32ApiFcn_CryptMsgCountersignEncoded
 D$ Sz_Win32ApiFcn_CryptMsgEncodeAndSignCTL
 D$ Sz_Win32ApiFcn_CryptMsgGetAndVerifySigner
 D$ Sz_Win32ApiFcn_CryptMsgGetParam
 D$ Sz_Win32ApiFcn_CryptMsgOpenToDecode
 D$ Sz_Win32ApiFcn_CryptMsgOpenToEncode
 D$ Sz_Win32ApiFcn_CryptMsgSignCTL
 D$ Sz_Win32ApiFcn_CryptMsgUpdate
 D$ Sz_Win32ApiFcn_CryptMsgVerifyCountersignatureEncoded
 D$ Sz_Win32ApiFcn_CryptRegisterDefaultOIDFunction
 D$ Sz_Win32ApiFcn_CryptRegisterOIDFunction
 D$ Sz_Win32ApiFcn_CryptReleaseContext
 D$ Sz_Win32ApiFcn_CryptSetHashParam
 D$ Sz_Win32ApiFcn_CryptSetKeyParam
 D$ Sz_Win32ApiFcn_CryptSetOIDFunctionValue
 D$ Sz_Win32ApiFcn_CryptSetProviderA
 D$ Sz_Win32ApiFcn_CryptSetProviderExA
 D$ Sz_Win32ApiFcn_CryptSetProviderU
 D$ Sz_Win32ApiFcn_CryptSetProvParam
 D$ Sz_Win32ApiFcn_CryptSignAndEncodeCertificate
 D$ Sz_Win32ApiFcn_CryptSignAndEncryptMessage
 D$ Sz_Win32ApiFcn_CryptSignCertificate
 D$ Sz_Win32ApiFcn_CryptSignHashA
 D$ Sz_Win32ApiFcn_CryptSignHashU
 D$ Sz_Win32ApiFcn_CryptSignMessage
 D$ Sz_Win32ApiFcn_CryptSignMessageWithKey
 D$ Sz_Win32ApiFcn_CryptSIPRetrieveSubjectGuid
 D$ Sz_Win32ApiFcn_CryptUnregisterDefaultOIDFunction
 D$ Sz_Win32ApiFcn_CryptUnregisterOIDFunction
 D$ Sz_Win32ApiFcn_CryptVerifyCertificateSignature
 D$ Sz_Win32ApiFcn_CryptVerifyDetachedMessageHash
 D$ Sz_Win32ApiFcn_CryptVerifyDetachedMessageSignature
 D$ Sz_Win32ApiFcn_CryptVerifyMessageHash
 D$ Sz_Win32ApiFcn_CryptVerifyMessageSignature
 D$ Sz_Win32ApiFcn_CryptVerifyMessageSignatureWithKey
 D$ Sz_Win32ApiFcn_CryptVerifySignatureA
 D$ Sz_Win32ApiFcn_CryptVerifySignatureU
 D$ Sz_Win32ApiFcn_CStdStubBuffer_AddRef
 D$ Sz_Win32ApiFcn_CStdStubBuffer_Connect
 D$ Sz_Win32ApiFcn_CStdStubBuffer_CountRefs
 D$ Sz_Win32ApiFcn_CStdStubBuffer_DebugServerQueryInterface
 D$ Sz_Win32ApiFcn_CStdStubBuffer_DebugServerRelease
 D$ Sz_Win32ApiFcn_CStdStubBuffer_Disconnect
 D$ Sz_Win32ApiFcn_CStdStubBuffer_Invoke
 D$ Sz_Win32ApiFcn_CStdStubBuffer_IsIIDSupported
 D$ Sz_Win32ApiFcn_CStdStubBuffer_QueryInterface
 D$ Sz_Win32ApiFcn_CSUMCompute
 D$ Sz_Win32ApiFcn_CursorLibTransact
 D$ Sz_Win32ApiFcn_D3DRMColorGetAlpha
 D$ Sz_Win32ApiFcn_D3DRMColorGetBlue
 D$ Sz_Win32ApiFcn_D3DRMColorGetGreen
 D$ Sz_Win32ApiFcn_D3DRMColorGetRed
 D$ Sz_Win32ApiFcn_D3DRMCreateColorRGBA
 D$ Sz_Win32ApiFcn_D3DRMMatrixFromQuaternion
 D$ Sz_Win32ApiFcn_D3DRMQuaternionFromRotation
 D$ Sz_Win32ApiFcn_D3DRMQuaternionMultiply
 D$ Sz_Win32ApiFcn_D3DRMQuaternionSlerp
 D$ Sz_Win32ApiFcn_D3DRMVectorAdd
 D$ Sz_Win32ApiFcn_D3DRMVectorCrossProduct
 D$ Sz_Win32ApiFcn_D3DRMVectorDotProduct
 D$ Sz_Win32ApiFcn_D3DRMVectorModulus
 D$ Sz_Win32ApiFcn_D3DRMVectorNormalize
 D$ Sz_Win32ApiFcn_D3DRMVectorRandom
 D$ Sz_Win32ApiFcn_D3DRMVectorReflect
 D$ Sz_Win32ApiFcn_D3DRMVectorRotate
 D$ Sz_Win32ApiFcn_D3DRMVectorScale
 D$ Sz_Win32ApiFcn_D3DRMVectorSubtract
 D$ Sz_Win32ApiFcn_data_from_ndr
 D$ Sz_Win32ApiFcn_data_into_ndr
 D$ Sz_Win32ApiFcn_data_size_ndr
 D$ Sz_Win32ApiFcn_DBToAmpFactor
 D$ Sz_Win32ApiFcn_DceErrorInqTextA
 D$ Sz_Win32ApiFcn_DComp_Close
 D$ Sz_Win32ApiFcn_DComp_DecompressBlock
 D$ Sz_Win32ApiFcn_DComp_Init
 D$ Sz_Win32ApiFcn_DComp_Reset
 D$ Sz_Win32ApiFcn_DComp_Ring_Close
 D$ Sz_Win32ApiFcn_DComp_Ring_Init
 D$ Sz_Win32ApiFcn_DComp_Ring_Load
 D$ Sz_Win32ApiFcn_DComp_Ring_Reset
 D$ Sz_Win32ApiFcn_DdeAbandonTransaction
 D$ Sz_Win32ApiFcn_DdeAccessData
 D$ Sz_Win32ApiFcn_DdeAddData
 D$ Sz_Win32ApiFcn_DdeClientTransaction
 D$ Sz_Win32ApiFcn_DdeCmpStringHandles
 D$ Sz_Win32ApiFcn_DdeConnect
 D$ Sz_Win32ApiFcn_DdeConnectList
 D$ Sz_Win32ApiFcn_DdeCreateDataHandle
 D$ Sz_Win32ApiFcn_DdeCreateStringHandleA
 D$ Sz_Win32ApiFcn_DdeDisconnect
 D$ Sz_Win32ApiFcn_DdeDisconnectList
 D$ Sz_Win32ApiFcn_DdeEnableCallback
 D$ Sz_Win32ApiFcn_DdeFreeDataHandle
 D$ Sz_Win32ApiFcn_DdeFreeStringHandle
 D$ Sz_Win32ApiFcn_DdeGetData
 D$ Sz_Win32ApiFcn_DdeGetLastError
 D$ Sz_Win32ApiFcn_DdeGetQualityOfService
 D$ Sz_Win32ApiFcn_DdeImpersonateClient
 D$ Sz_Win32ApiFcn_DdeInitializeA
 D$ Sz_Win32ApiFcn_DdeKeepStringHandle
 D$ Sz_Win32ApiFcn_DdeNameService
 D$ Sz_Win32ApiFcn_DdePostAdvise
 D$ Sz_Win32ApiFcn_DdeQueryConvInfo
 D$ Sz_Win32ApiFcn_DdeQueryNextServer
 D$ Sz_Win32ApiFcn_DdeQueryStringA
 D$ Sz_Win32ApiFcn_DdeReconnect
 D$ Sz_Win32ApiFcn_DdeSetQualityOfService
 D$ Sz_Win32ApiFcn_DdeSetUserHandle
 D$ Sz_Win32ApiFcn_DdeUnaccessData
 D$ Sz_Win32ApiFcn_DdeUninitialize
 D$ Sz_Win32ApiFcn_DDHAL32_VidMemAlloc
 D$ Sz_Win32ApiFcn_DDHAL32_VidMemFree
 D$ Sz_Win32ApiFcn_DDInternalLock
 D$ Sz_Win32ApiFcn_DDInternalUnlock
 D$ Sz_Win32ApiFcn_DDMGetPhonebookInfo
 D$ Sz_Win32ApiFcn_DeallocateNtmsMedia
 D$ Sz_Win32ApiFcn_DebugActiveProcess
 D$ Sz_Win32ApiFcn_DebugBreak
 D$ Sz_Win32ApiFcn_DecommissionNtmsMedia
 D$ Sz_Win32ApiFcn_DecryptFileA
 D$ Sz_Win32ApiFcn_DefaultHandleExpose
 D$ Sz_Win32ApiFcn_DefaultHandleReshape
 D$ Sz_Win32ApiFcn_DefDlgProcA
 D$ Sz_Win32ApiFcn_DefDriverProc
 D$ Sz_Win32ApiFcn_DeferWindowPos
 D$ Sz_Win32ApiFcn_DefFrameProcA
 D$ Sz_Win32ApiFcn_DefineDosDeviceA
 D$ Sz_Win32ApiFcn_DefMDIChildProcA
 D$ Sz_Win32ApiFcn_DefScreenSaverProc
 D$ Sz_Win32ApiFcn_DefWindowProcA
 D$ Sz_Win32ApiFcn_DeinitMapiUtil
 D$ Sz_Win32ApiFcn_DelayedMove
 D$ Sz_Win32ApiFcn_DelayPaletteRealization
 D$ Sz_Win32ApiFcn_DeleteAce
 D$ Sz_Win32ApiFcn_DeleteAtom
 D$ Sz_Win32ApiFcn_DeleteClusterGroup
 D$ Sz_Win32ApiFcn_DeleteClusterResource
 D$ Sz_Win32ApiFcn_DeleteClusterResourceType
 D$ Sz_Win32ApiFcn_DeleteColorSpace
 D$ Sz_Win32ApiFcn_DeleteColorTransform
 D$ Sz_Win32ApiFcn_DeleteCriticalSection
 D$ Sz_Win32ApiFcn_DeleteDC
 D$ Sz_Win32ApiFcn_DeleteEnhMetaFile
 D$ Sz_Win32ApiFcn_DeleteFiber
 D$ Sz_Win32ApiFcn_DeleteFileA
 D$ Sz_Win32ApiFcn_DeleteFormA
 D$ Sz_Win32ApiFcn_DeleteIE3Cache
 D$ Sz_Win32ApiFcn_DeleteMenu
 D$ Sz_Win32ApiFcn_DeleteMetaFile
 D$ Sz_Win32ApiFcn_DeleteMonitorA
 D$ Sz_Win32ApiFcn_DeleteNtmsLibrary
 D$ Sz_Win32ApiFcn_DeleteNtmsMedia
 D$ Sz_Win32ApiFcn_DeleteNtmsMediaPool
 D$ Sz_Win32ApiFcn_DeleteObject
 D$ Sz_Win32ApiFcn_DeletePerMachineConnectionA
 D$ Sz_Win32ApiFcn_DeletePortA
 D$ Sz_Win32ApiFcn_DeletePrinter
 D$ Sz_Win32ApiFcn_DeletePrinterConnectionA
 D$ Sz_Win32ApiFcn_DeletePrinterDataA
 D$ Sz_Win32ApiFcn_DeletePrinterDataExA
 D$ Sz_Win32ApiFcn_DeletePrinterDriverA
 D$ Sz_Win32ApiFcn_DeletePrinterDriverExA
 D$ Sz_Win32ApiFcn_DeletePrinterIC
 D$ Sz_Win32ApiFcn_DeletePrinterKeyA
 D$ Sz_Win32ApiFcn_DeletePrintProcessorA
 D$ Sz_Win32ApiFcn_DeletePrintProvidorA
 D$ Sz_Win32ApiFcn_DeleteService
 D$ Sz_Win32ApiFcn_DeleteSocketPort
 D$ Sz_Win32ApiFcn_DeleteUrlCacheContainerA
 D$ Sz_Win32ApiFcn_DeleteUrlCacheEntry
 D$ Sz_Win32ApiFcn_DeleteUrlCacheGroup
 D$ Sz_Win32ApiFcn_DelimStringToMultiSz
 D$ Sz_Win32ApiFcn_DeregisterEventSource
 D$ Sz_Win32ApiFcn_DeregisterIdleRoutine
 D$ Sz_Win32ApiFcn_DescribePixelFormat
 D$ Sz_Win32ApiFcn_DestroyAcceleratorTable
 D$ Sz_Win32ApiFcn_DestroyCaret
 D$ Sz_Win32ApiFcn_DestroyCursor
 D$ Sz_Win32ApiFcn_DestroyHRC
 D$ Sz_Win32ApiFcn_DestroyHRCRESULT
 D$ Sz_Win32ApiFcn_DestroyHWL
 D$ Sz_Win32ApiFcn_DestroyIcon
 D$ Sz_Win32ApiFcn_DestroyInkset
 D$ Sz_Win32ApiFcn_DestroyMenu
 D$ Sz_Win32ApiFcn_DestroyPenData
 D$ Sz_Win32ApiFcn_DestroyPrivateObjectSecurity
 D$ Sz_Win32ApiFcn_DestroyPropertySheetPage
 D$ Sz_Win32ApiFcn_DestroyTextFileReadBuffer
 D$ Sz_Win32ApiFcn_DestroyThisWindow
 D$ Sz_Win32ApiFcn_DestroyWindow
 D$ Sz_Win32ApiFcn_DEVICECAPABILITIES
 D$ Sz_Win32ApiFcn_DeviceCapabilitiesA
 D$ Sz_Win32ApiFcn_DeviceCapabilitiesExA
 D$ Sz_Win32ApiFcn_DeviceIoControl
 D$ Sz_Win32ApiFcn_DeviceMode
 D$ Sz_Win32ApiFcn_DevicePropertySheets
 D$ Sz_Win32ApiFcn_DevQueryPrint
 D$ Sz_Win32ApiFcn_DevQueryPrintEx
 D$ Sz_Win32ApiFcn_DialogBoxIndirectParamA
 D$ Sz_Win32ApiFcn_DialogBoxParamA
 D$ Sz_Win32ApiFcn_DibNumColors
 D$ Sz_Win32ApiFcn_diff3
 D$ Sz_Win32ApiFcn_Direct3DRMCreate
 D$ Sz_Win32ApiFcn_DirectDrawCreate
 D$ Sz_Win32ApiFcn_DirectDrawCreateClipper
 D$ Sz_Win32ApiFcn_DirectDrawCreateFromDevice
 D$ Sz_Win32ApiFcn_DirectDrawCreateFromDeviceEx
 D$ Sz_Win32ApiFcn_DirectDrawEnumerateA
 D$ Sz_Win32ApiFcn_DirectInputCreateA
 D$ Sz_Win32ApiFcn_DirectPlayCreate
 D$ Sz_Win32ApiFcn_DirectPlayEnumerateA
 D$ Sz_Win32ApiFcn_DirectPlayLobbyCreateA
 D$ Sz_Win32ApiFcn_DirectSoundCaptureCreate
 D$ Sz_Win32ApiFcn_DirectSoundCaptureEnumerateA
 D$ Sz_Win32ApiFcn_DirectSoundCreate
 D$ Sz_Win32ApiFcn_DirectSoundEnumerateA
 D$ Sz_Win32ApiFcn_DirectXDeviceDriverSetupA
 D$ Sz_Win32ApiFcn_DirectXLoadString
 D$ Sz_Win32ApiFcn_DirectXRegisterApplicationA
 D$ Sz_Win32ApiFcn_DirectXSetupA
 D$ Sz_Win32ApiFcn_DirectXSetupCallback
 D$ Sz_Win32ApiFcn_DirectXSetupGetVersion
 D$ Sz_Win32ApiFcn_DirectXSetupIsJapan
 D$ Sz_Win32ApiFcn_DirectXSetupIsJapanNec
 D$ Sz_Win32ApiFcn_DirectXSetupSetCallback
 D$ Sz_Win32ApiFcn_DirectXUnRegisterApplication
 D$ Sz_Win32ApiFcn_DisableNtmsObject
 D$ Sz_Win32ApiFcn_DisableThreadLibraryCalls
 D$ Sz_Win32ApiFcn_DisassociateColorProfileFromDeviceA
 D$ Sz_Win32ApiFcn_DisconnectNamedPipe
 D$ Sz_Win32ApiFcn_DismountNtmsDrive
 D$ Sz_Win32ApiFcn_DismountNtmsMedia
 D$ Sz_Win32ApiFcn_DispatchMessageA
 D$ Sz_Win32ApiFcn_DispCallFunc
 D$ Sz_Win32ApiFcn_DispGetIDsOfNames
 D$ Sz_Win32ApiFcn_DispGetParam
 D$ Sz_Win32ApiFcn_DispInvoke
 D$ Sz_Win32ApiFcn_dist3
 D$ Sz_Win32ApiFcn_DlcCallDriver
 D$ Sz_Win32ApiFcn_DlgDirListA
 D$ Sz_Win32ApiFcn_DlgDirListComboBoxA
 D$ Sz_Win32ApiFcn_DlgDirSelectComboBoxExA
 D$ Sz_Win32ApiFcn_DlgDirSelectExA
 D$ Sz_Win32ApiFcn_DllCanUnloadNow
 D$ Sz_Win32ApiFcn_DllDebugObjectRPCHook
 D$ Sz_Win32ApiFcn_DllEntryPoint
 D$ Sz_Win32ApiFcn_DllGetClassObject
 D$ Sz_Win32ApiFcn_DLLInit
 D$ Sz_Win32ApiFcn_DllInitialize
 D$ Sz_Win32ApiFcn_dn_expand
 D$ Sz_Win32ApiFcn_doCabinetInfoNotify
 D$ Sz_Win32ApiFcn_DoChangePw
 D$ Sz_Win32ApiFcn_DoConfigBox
 D$ Sz_Win32ApiFcn_DocumentEvent
 D$ Sz_Win32ApiFcn_DocumentPropertiesA
 D$ Sz_Win32ApiFcn_DocumentPropertySheets
 D$ Sz_Win32ApiFcn_dodecahedron
 D$ Sz_Win32ApiFcn_DoDefaultPenInput
 D$ Sz_Win32ApiFcn_DoDragDrop
 D$ Sz_Win32ApiFcn_DoEnvironmentSubstA
 D$ Sz_Win32ApiFcn_DoesUserHavePrivilege
 D$ Sz_Win32ApiFcn_DoInstallActionWithParams
 D$ Sz_Win32ApiFcn_DoPasswordCheck
 D$ Sz_Win32ApiFcn_DoSaverPreview
 D$ Sz_Win32ApiFcn_DoScreenSave
 D$ Sz_Win32ApiFcn_DosDateTimeToFileTime
 D$ Sz_Win32ApiFcn_DosDateTimeToVariantTime
 D$ Sz_Win32ApiFcn_dot3
 D$ Sz_Win32ApiFcn_double_array_from_ndr
 D$ Sz_Win32ApiFcn_double_from_ndr
 D$ Sz_Win32ApiFcn_doughnut
 D$ Sz_Win32ApiFcn_DPtoLP
 D$ Sz_Win32ApiFcn_DPtoTP
 D$ Sz_Win32ApiFcn_DragAcceptFiles
 D$ Sz_Win32ApiFcn_DragDetect
 D$ Sz_Win32ApiFcn_DragFinish
 D$ Sz_Win32ApiFcn_DragObject
 D$ Sz_Win32ApiFcn_DragQueryFileA
 D$ Sz_Win32ApiFcn_DragQueryPoint
 D$ Sz_Win32ApiFcn_DrawAnimatedRects
 D$ Sz_Win32ApiFcn_DrawBitmap
 D$ Sz_Win32ApiFcn_drawbox
 D$ Sz_Win32ApiFcn_DrawCaption
 D$ Sz_Win32ApiFcn_DrawDibBegin
 D$ Sz_Win32ApiFcn_DrawDibChangePalette
 D$ Sz_Win32ApiFcn_DrawDibClose
 D$ Sz_Win32ApiFcn_DrawDibDraw
 D$ Sz_Win32ApiFcn_DrawDibEnd
 D$ Sz_Win32ApiFcn_DrawDibGetBuffer
 D$ Sz_Win32ApiFcn_DrawDibGetPalette
 D$ Sz_Win32ApiFcn_DrawDibOpen
 D$ Sz_Win32ApiFcn_DrawDibProfileDisplay
 D$ Sz_Win32ApiFcn_DrawDibRealize
 D$ Sz_Win32ApiFcn_DrawDibSetPalette
 D$ Sz_Win32ApiFcn_DrawDibStart
 D$ Sz_Win32ApiFcn_DrawDibStop
 D$ Sz_Win32ApiFcn_DrawDibTime
 D$ Sz_Win32ApiFcn_DrawEdge
 D$ Sz_Win32ApiFcn_DrawEscape
 D$ Sz_Win32ApiFcn_DrawFocusRect
 D$ Sz_Win32ApiFcn_DrawFrame
 D$ Sz_Win32ApiFcn_DrawFrameControl
 D$ Sz_Win32ApiFcn_DrawIcon
 D$ Sz_Win32ApiFcn_DrawIconEx
 D$ Sz_Win32ApiFcn_DrawInsert
 D$ Sz_Win32ApiFcn_DrawMenuBar
 D$ Sz_Win32ApiFcn_DrawPenDataEx
 D$ Sz_Win32ApiFcn_DrawStateA
 D$ Sz_Win32ApiFcn_DrawStatusTextA
 D$ Sz_Win32ApiFcn_DrawTextA
 D$ Sz_Win32ApiFcn_DrawTextExA
 D$ Sz_Win32ApiFcn_drawtriangle
 D$ Sz_Win32ApiFcn_DriverCallback
 D$ Sz_Win32ApiFcn_DrvGetModuleHandle
 D$ Sz_Win32ApiFcn_DsGetDcClose
 D$ Sz_Win32ApiFcn_DsGetDcNameA
 D$ Sz_Win32ApiFcn_DsGetDcNext
 D$ Sz_Win32ApiFcn_DsGetDcOpen
 D$ Sz_Win32ApiFcn_DsGetSiteNameA
 D$ Sz_Win32ApiFcn_DSoundHelp
 D$ Sz_Win32ApiFcn_DsValidateSubnetNameA
 D$ Sz_Win32ApiFcn_DummyEntry
 D$ Sz_Win32ApiFcn_DuplicateConsoleHandle
 D$ Sz_Win32ApiFcn_DuplicateHandle
 D$ Sz_Win32ApiFcn_DuplicateIcon
 D$ Sz_Win32ApiFcn_DuplicatePenData
 D$ Sz_Win32ApiFcn_DuplicateString
 D$ Sz_Win32ApiFcn_DuplicateToken
 D$ Sz_Win32ApiFcn_DuplicateTokenEx
 D$ Sz_Win32ApiFcn_dwLBSubclass
 D$ Sz_Win32ApiFcn_dwOKSubclass
 D$ Sz_Win32ApiFcn_EditStreamClone
 D$ Sz_Win32ApiFcn_EditStreamCopy
 D$ Sz_Win32ApiFcn_EditStreamCut
 D$ Sz_Win32ApiFcn_EditStreamPaste
 D$ Sz_Win32ApiFcn_EditStreamSetInfoA
 D$ Sz_Win32ApiFcn_EditStreamSetNameA
 D$ Sz_Win32ApiFcn_EditWndProc
 D$ Sz_Win32ApiFcn_EjectNtmsCleaner
 D$ Sz_Win32ApiFcn_EjectNtmsMedia
 D$ Sz_Win32ApiFcn_ElfBackupEventLogFileA
 D$ Sz_Win32ApiFcn_ElfChangeNotify
 D$ Sz_Win32ApiFcn_ElfClearEventLogFileA
 D$ Sz_Win32ApiFcn_ElfCloseEventLog
 D$ Sz_Win32ApiFcn_ElfDeregisterEventSource
 D$ Sz_Win32ApiFcn_ElfNumberOfRecords
 D$ Sz_Win32ApiFcn_ElfOldestRecord
 D$ Sz_Win32ApiFcn_ElfOpenBackupEventLogA
 D$ Sz_Win32ApiFcn_ElfOpenEventLogA
 D$ Sz_Win32ApiFcn_ElfReadEventLogA
 D$ Sz_Win32ApiFcn_ElfRegisterEventSourceA
 D$ Sz_Win32ApiFcn_ElfReportEventA
 D$ Sz_Win32ApiFcn_EliminateSubKey
 D$ Sz_Win32ApiFcn_Ellipse
 D$ Sz_Win32ApiFcn_EmptyClipboard
 D$ Sz_Win32ApiFcn_EnableEUDC
 D$ Sz_Win32ApiFcn_EnableGestureSetHRC
 D$ Sz_Win32ApiFcn_EnableHookObject
 D$ Sz_Win32ApiFcn_EnableIdleRoutine
 D$ Sz_Win32ApiFcn_EnableMenuItem
 D$ Sz_Win32ApiFcn_EnableNtmsObject
 D$ Sz_Win32ApiFcn_EnablePrivilege
 D$ Sz_Win32ApiFcn_EnableScrollBar
 D$ Sz_Win32ApiFcn_EnableSystemDictionaryHRC
 D$ Sz_Win32ApiFcn_EnableWindow
 D$ Sz_Win32ApiFcn_EncodeID
 D$ Sz_Win32ApiFcn_EncryptFileA
 D$ Sz_Win32ApiFcn_EndDeferWindowPos
 D$ Sz_Win32ApiFcn_EndDialog
 D$ Sz_Win32ApiFcn_EndDoc
 D$ Sz_Win32ApiFcn_EndDocPrinter
 D$ Sz_Win32ApiFcn_EndMenu
 D$ Sz_Win32ApiFcn_EndPage
 D$ Sz_Win32ApiFcn_EndPagePrinter
 D$ Sz_Win32ApiFcn_EndPaint
 D$ Sz_Win32ApiFcn_EndPath
 D$ Sz_Win32ApiFcn_EndPenInputHRC
 D$ Sz_Win32ApiFcn_EndUpdateResourceA
 D$ Sz_Win32ApiFcn_EnterCriticalSection
 D$ Sz_Win32ApiFcn_enum_from_ndr
 D$ Sz_Win32ApiFcn_EnumCalendarInfoA
 D$ Sz_Win32ApiFcn_EnumCalendarInfoExA
 D$ Sz_Win32ApiFcn_EnumChildWindows
 D$ Sz_Win32ApiFcn_EnumClipboardFormats
 D$ Sz_Win32ApiFcn_EnumColorProfilesA
 D$ Sz_Win32ApiFcn_EnumDateFormatsA
 D$ Sz_Win32ApiFcn_EnumDateFormatsExA
 D$ Sz_Win32ApiFcn_EnumDependentServicesA
 D$ Sz_Win32ApiFcn_EnumDesktopsA
 D$ Sz_Win32ApiFcn_EnumDesktopWindows
 D$ Sz_Win32ApiFcn_EnumDisplayMonitors
 D$ Sz_Win32ApiFcn_EnumDisplaySettingsA
 D$ Sz_Win32ApiFcn_EnumDisplaySettingsExA
 D$ Sz_Win32ApiFcn_EnumEnhMetaFile
 D$ Sz_Win32ApiFcn_EnumerateLoadedModules
 D$ Sz_Win32ApiFcn_EnumerateMonitors
 D$ Sz_Win32ApiFcn_EnumerateNtmsObject
 D$ Sz_Win32ApiFcn_EnumFontFamiliesA
 D$ Sz_Win32ApiFcn_EnumFontFamiliesExA
 D$ Sz_Win32ApiFcn_EnumFontsA
 D$ Sz_Win32ApiFcn_EnumFormsA
 D$ Sz_Win32ApiFcn_EnumICMProfilesA
 D$ Sz_Win32ApiFcn_EnumJobsA
 D$ Sz_Win32ApiFcn_EnumMetaFile
 D$ Sz_Win32ApiFcn_EnumMonitorsA
 D$ Sz_Win32ApiFcn_EnumObjects
 D$ Sz_Win32ApiFcn_EnumPerMachineConnectionsA
 D$ Sz_Win32ApiFcn_EnumPortsA
 D$ Sz_Win32ApiFcn_EnumPrinterDataA
 D$ Sz_Win32ApiFcn_EnumPrinterDataExA
 D$ Sz_Win32ApiFcn_EnumPrinterDriversA
 D$ Sz_Win32ApiFcn_EnumPrinterKeyA
 D$ Sz_Win32ApiFcn_EnumPrinterPropertySheets
 D$ Sz_Win32ApiFcn_EnumPrintersA
 D$ Sz_Win32ApiFcn_EnumPrintProcessorDatatypesA
 D$ Sz_Win32ApiFcn_EnumPrintProcessorsA
 D$ Sz_Win32ApiFcn_EnumPropsA
 D$ Sz_Win32ApiFcn_EnumPropsExA
 D$ Sz_Win32ApiFcn_EnumProtocolsA
 D$ Sz_Win32ApiFcn_EnumResourceLanguagesA
 D$ Sz_Win32ApiFcn_EnumResourceNamesA
 D$ Sz_Win32ApiFcn_EnumResourceTypesA
 D$ Sz_Win32ApiFcn_EnumServicesStatusA
 D$ Sz_Win32ApiFcn_EnumSystemCodePagesA
 D$ Sz_Win32ApiFcn_EnumSystemLocalesA
 D$ Sz_Win32ApiFcn_EnumThreadWindows
 D$ Sz_Win32ApiFcn_EnumTimeFormatsA
 D$ Sz_Win32ApiFcn_EnumWindows
 D$ Sz_Win32ApiFcn_EnumWindowStationsA
 D$ Sz_Win32ApiFcn_EqualPrefixSid
 D$ Sz_Win32ApiFcn_EqualRect
 D$ Sz_Win32ApiFcn_EqualRgn
 D$ Sz_Win32ApiFcn_EqualSid
 D$ Sz_Win32ApiFcn_EraseTape
 D$ Sz_Win32ApiFcn_ErfSetCodes
 D$ Sz_Win32ApiFcn_error
 D$ Sz_Win32ApiFcn_Escape
 D$ Sz_Win32ApiFcn_EscapeCommFunction
 D$ Sz_Win32ApiFcn_EvictClusterNode
 D$ Sz_Win32ApiFcn_ExcludeClipRect
 D$ Sz_Win32ApiFcn_ExcludeUpdateRgn
 D$ Sz_Win32ApiFcn_ExitProcess
 D$ Sz_Win32ApiFcn_ExitThread
 D$ Sz_Win32ApiFcn_ExitVDM
 D$ Sz_Win32ApiFcn_ExitWindowsEx
 D$ Sz_Win32ApiFcn_ExpandEnvironmentStringsA
 D$ Sz_Win32ApiFcn_ExportNtmsDatabase
 D$ Sz_Win32ApiFcn_ExpungeConsoleCommandHistoryA
 D$ Sz_Win32ApiFcn_ExtCreatePen
 D$ Sz_Win32ApiFcn_ExtCreateRegion
 D$ Sz_Win32ApiFcn_ExtDeviceMode
 D$ Sz_Win32ApiFcn_ExtendVirtualBuffer
 D$ Sz_Win32ApiFcn_ExtensionPropSheetPageProc
 D$ Sz_Win32ApiFcn_ExtEscape
 D$ Sz_Win32ApiFcn_ExtFloodFill
 D$ Sz_Win32ApiFcn_Extract
 D$ Sz_Win32ApiFcn_ExtractAssociatedIconA
 D$ Sz_Win32ApiFcn_ExtractAssociatedIconExA
 D$ Sz_Win32ApiFcn_ExtractIconA
 D$ Sz_Win32ApiFcn_ExtractIconExA
 D$ Sz_Win32ApiFcn_ExtractIconResInfoA
 D$ Sz_Win32ApiFcn_ExtractPenDataPoints
 D$ Sz_Win32ApiFcn_ExtractPenDataStrokes
 D$ Sz_Win32ApiFcn_ExtSelectClipRgn
 D$ Sz_Win32ApiFcn_ExtTextOutA
 D$ Sz_Win32ApiFcn_FAbortCheck
 D$ Sz_Win32ApiFcn_FailClusterResource
 D$ Sz_Win32ApiFcn_FatalAppExitA
 D$ Sz_Win32ApiFcn_FatalExit
 D$ Sz_Win32ApiFcn_FBadColumnSet
 D$ Sz_Win32ApiFcn_FBadEntryList
 D$ Sz_Win32ApiFcn_FBadProp
 D$ Sz_Win32ApiFcn_FBadPropTag
 D$ Sz_Win32ApiFcn_FBadRestriction
 D$ Sz_Win32ApiFcn_FBadRglpNameID
 D$ Sz_Win32ApiFcn_FBadRglpszA
 D$ Sz_Win32ApiFcn_FBadRow
 D$ Sz_Win32ApiFcn_FBadRowSet
 D$ Sz_Win32ApiFcn_FBadSortOrderSet
 D$ Sz_Win32ApiFcn_FBinFromHex
 D$ Sz_Win32ApiFcn_FDecodeID
 D$ Sz_Win32ApiFcn_FDIGetDataBlock
 D$ Sz_Win32ApiFcn_FDIGetFile
 D$ Sz_Win32ApiFcn_FDIReadCFDATAEntry
 D$ Sz_Win32ApiFcn_FDIReadCFFILEEntry
 D$ Sz_Win32ApiFcn_FDIReadPSZ
 D$ Sz_Win32ApiFcn_FEqualNames
 D$ Sz_Win32ApiFcn_FileExists
 D$ Sz_Win32ApiFcn_FileTimeToDosDateTime
 D$ Sz_Win32ApiFcn_FileTimeToLocalFileTime
 D$ Sz_Win32ApiFcn_FileTimeToSystemTime
 D$ Sz_Win32ApiFcn_FillConsoleOutputAttribute
 D$ Sz_Win32ApiFcn_FillConsoleOutputCharacterA
 D$ Sz_Win32ApiFcn_FillPath
 D$ Sz_Win32ApiFcn_FillRect
 D$ Sz_Win32ApiFcn_FillRgbPaletteEntries
 D$ Sz_Win32ApiFcn_FillRgn
 D$ Sz_Win32ApiFcn_FindAtomA
 D$ Sz_Win32ApiFcn_FindBestPixelFormat
 D$ Sz_Win32ApiFcn_FindClose
 D$ Sz_Win32ApiFcn_FindCloseChangeNotification
 D$ Sz_Win32ApiFcn_FindClosePrinterChangeNotification
 D$ Sz_Win32ApiFcn_FindCloseUrlCache
 D$ Sz_Win32ApiFcn_FindDebugInfoFile
 D$ Sz_Win32ApiFcn_FindExactPixelFormat
 D$ Sz_Win32ApiFcn_FindExecutableA
 D$ Sz_Win32ApiFcn_FindExecutableImage
 D$ Sz_Win32ApiFcn_FindExeDlgProc
 D$ Sz_Win32ApiFcn_FindFileDir
 D$ Sz_Win32ApiFcn_FindFirstChangeNotificationA
 D$ Sz_Win32ApiFcn_FindFirstFileA
 D$ Sz_Win32ApiFcn_FindFirstFileExA
 D$ Sz_Win32ApiFcn_FindFirstFreeAce
 D$ Sz_Win32ApiFcn_FindFirstPrinterChangeNotification
 D$ Sz_Win32ApiFcn_FindFirstUrlCacheContainerA
 D$ Sz_Win32ApiFcn_FindFirstUrlCacheEntryA
 D$ Sz_Win32ApiFcn_FindFirstUrlCacheEntryExA
 D$ Sz_Win32ApiFcn_findList
 D$ Sz_Win32ApiFcn_FindMediaType
 D$ Sz_Win32ApiFcn_FindMediaTypeClass
 D$ Sz_Win32ApiFcn_FindMimeFromData
 D$ Sz_Win32ApiFcn_FindNextChangeNotification
 D$ Sz_Win32ApiFcn_FindNextFileA
 D$ Sz_Win32ApiFcn_FindNextPrinterChangeNotification
 D$ Sz_Win32ApiFcn_FindNextUrlCacheContainerA
 D$ Sz_Win32ApiFcn_FindNextUrlCacheEntryA
 D$ Sz_Win32ApiFcn_FindNextUrlCacheEntryExA
 D$ Sz_Win32ApiFcn_FindPixelFormat
 D$ Sz_Win32ApiFcn_FindResourceA
 D$ Sz_Win32ApiFcn_FindResourceExA
 D$ Sz_Win32ApiFcn_FindTextA
 D$ Sz_Win32ApiFcn_FindWindowA
 D$ Sz_Win32ApiFcn_FindWindowExA
 D$ Sz_Win32ApiFcn_FixBrushOrgEx
 D$ Sz_Win32ApiFcn_FlashWindow
 D$ Sz_Win32ApiFcn_FlatSB_EnableScrollBar
 D$ Sz_Win32ApiFcn_FlatSB_GetScrollInfo
 D$ Sz_Win32ApiFcn_FlatSB_GetScrollPos
 D$ Sz_Win32ApiFcn_FlatSB_GetScrollProp
 D$ Sz_Win32ApiFcn_FlatSB_GetScrollRange
 D$ Sz_Win32ApiFcn_FlatSB_SetScrollInfo
 D$ Sz_Win32ApiFcn_FlatSB_SetScrollPos
 D$ Sz_Win32ApiFcn_FlatSB_SetScrollProp
 D$ Sz_Win32ApiFcn_FlatSB_SetScrollRange
 D$ Sz_Win32ApiFcn_FlatSB_ShowScrollBar
 D$ Sz_Win32ApiFcn_FlattenPath
 D$ Sz_Win32ApiFcn_float_array_from_ndr
 D$ Sz_Win32ApiFcn_float_from_ndr
 D$ Sz_Win32ApiFcn_FloodFill
 D$ Sz_Win32ApiFcn_FlushConsoleInputBuffer
 D$ Sz_Win32ApiFcn_FlushFileBuffers
 D$ Sz_Win32ApiFcn_FlushInstructionCache
 D$ Sz_Win32ApiFcn_FlushPalette
 D$ Sz_Win32ApiFcn_FlushViewOfFile
 D$ Sz_Win32ApiFcn_FmtIdToPropStgName
 D$ Sz_Win32ApiFcn_FoldStringA
 D$ Sz_Win32ApiFcn_ForceRedraw
 D$ Sz_Win32ApiFcn_FormatCharDlgProc
 D$ Sz_Win32ApiFcn_FormatMessageA
 D$ Sz_Win32ApiFcn_FORWARD_FUNCTION
 D$ Sz_Win32ApiFcn_FPropCompareProp
 D$ Sz_Win32ApiFcn_FPropContainsProp
 D$ Sz_Win32ApiFcn_FPropExists
 D$ Sz_Win32ApiFcn_FrameRect
 D$ Sz_Win32ApiFcn_FrameRgn
 D$ Sz_Win32ApiFcn_FreeADsMem
 D$ Sz_Win32ApiFcn_FreeADsStr
 D$ Sz_Win32ApiFcn_FreeBSTR
 D$ Sz_Win32ApiFcn_FreeConsole
 D$ Sz_Win32ApiFcn_FreeDDElParam
 D$ Sz_Win32ApiFcn_FreeEnvironmentStringsA
 D$ Sz_Win32ApiFcn_FreeIconList
 D$ Sz_Win32ApiFcn_FreeLibrary
 D$ Sz_Win32ApiFcn_FreeLibraryAndExitThread
 D$ Sz_Win32ApiFcn_FreeMemory
 D$ Sz_Win32ApiFcn_FreePadrlist
 D$ Sz_Win32ApiFcn_FreePrinterNotifyInfo
 D$ Sz_Win32ApiFcn_FreePropVariantArray
 D$ Sz_Win32ApiFcn_FreeProws
 D$ Sz_Win32ApiFcn_FreeResource
 D$ Sz_Win32ApiFcn_FreeSid
 D$ Sz_Win32ApiFcn_FreeStringArray
 D$ Sz_Win32ApiFcn_FreeUrlCacheSpaceA
 D$ Sz_Win32ApiFcn_FreeVirtualBuffer
 D$ Sz_Win32ApiFcn_FtAdcFt
 D$ Sz_Win32ApiFcn_FtAddFt
 D$ Sz_Win32ApiFcn_FtDivFtBogus
 D$ Sz_Win32ApiFcn_FtgRegisterIdleRoutine
 D$ Sz_Win32ApiFcn_FtMulDw
 D$ Sz_Win32ApiFcn_FtMulDwDw
 D$ Sz_Win32ApiFcn_FtNegFt
 D$ Sz_Win32ApiFcn_FtpCreateDirectoryA
 D$ Sz_Win32ApiFcn_FtpDeleteFileA
 D$ Sz_Win32ApiFcn_FtpFindFirstFileA
 D$ Sz_Win32ApiFcn_FtpGetCurrentDirectoryA
 D$ Sz_Win32ApiFcn_FtpGetFileA
 D$ Sz_Win32ApiFcn_FtpOpenFileA
 D$ Sz_Win32ApiFcn_FtpPutFileA
 D$ Sz_Win32ApiFcn_FtpRemoveDirectoryA
 D$ Sz_Win32ApiFcn_FtpRenameFileA
 D$ Sz_Win32ApiFcn_FtpSetCurrentDirectoryA
 D$ Sz_Win32ApiFcn_FtSubFt
 D$ Sz_Win32ApiFcn_FwBindFwInterfaceToAdapter
 D$ Sz_Win32ApiFcn_FwConnectionRequestFailed
 D$ Sz_Win32ApiFcn_FwCreateInterface
 D$ Sz_Win32ApiFcn_FwDeleteInterface
 D$ Sz_Win32ApiFcn_FwDisableFwInterface
 D$ Sz_Win32ApiFcn_FwEnableFwInterface
 D$ Sz_Win32ApiFcn_FwGetInterface
 D$ Sz_Win32ApiFcn_FwGetNotificationResult
 D$ Sz_Win32ApiFcn_FwGetStaticNetbiosNames
 D$ Sz_Win32ApiFcn_FwNotifyConnectionRequest
 D$ Sz_Win32ApiFcn_FwSetInterface
 D$ Sz_Win32ApiFcn_FwSetStaticNetbiosNames
 D$ Sz_Win32ApiFcn_FwStart
 D$ Sz_Win32ApiFcn_FwStop
 D$ Sz_Win32ApiFcn_FwUnbindFwInterfaceFromAdapter
 D$ Sz_Win32ApiFcn_FwUpdateRouteTable
 D$ Sz_Win32ApiFcn_GdiComment
 D$ Sz_Win32ApiFcn_GdiDeleteSpoolFileHandle
 D$ Sz_Win32ApiFcn_GdiEndDocEMF
 D$ Sz_Win32ApiFcn_GdiEndPageEMF
 D$ Sz_Win32ApiFcn_GdiFlush
 D$ Sz_Win32ApiFcn_GdiGetBatchLimit
 D$ Sz_Win32ApiFcn_GdiGetDC
 D$ Sz_Win32ApiFcn_GdiGetDevmodeForPage
 D$ Sz_Win32ApiFcn_GdiGetPageCount
 D$ Sz_Win32ApiFcn_GdiGetPageHandle
 D$ Sz_Win32ApiFcn_GdiGetSpoolFileHandle
 D$ Sz_Win32ApiFcn_GdiPlayDCScript
 D$ Sz_Win32ApiFcn_GdiPlayEMF
 D$ Sz_Win32ApiFcn_GdiPlayJournal
 D$ Sz_Win32ApiFcn_GdiPlayPageEMF
 D$ Sz_Win32ApiFcn_GdiPlayPrivatePageEMF
 D$ Sz_Win32ApiFcn_GdiPlayScript
 D$ Sz_Win32ApiFcn_gdiPlaySpoolStream
 D$ Sz_Win32ApiFcn_GdiResetDCEMF
 D$ Sz_Win32ApiFcn_GdiSetBatchLimit
 D$ Sz_Win32ApiFcn_GdiStartDocEMF
 D$ Sz_Win32ApiFcn_GdiStartPageEMF
 D$ Sz_Win32ApiFcn_GenerateConsoleCtrlEvent
 D$ Sz_Win32ApiFcn_GenerateCopyFilePaths
 D$ Sz_Win32ApiFcn_GetAcceptExSockaddrs
 D$ Sz_Win32ApiFcn_GetAccessPermissionsForObjectA
 D$ Sz_Win32ApiFcn_GetAce
 D$ Sz_Win32ApiFcn_GetAclInformation
 D$ Sz_Win32ApiFcn_GetACP
 D$ Sz_Win32ApiFcn_GetActiveObject
 D$ Sz_Win32ApiFcn_GetActiveWindow
 D$ Sz_Win32ApiFcn_GetAddressByNameA
 D$ Sz_Win32ApiFcn_GetAlphabetHRC
 D$ Sz_Win32ApiFcn_GetAlphabetPriorityHRC
 D$ Sz_Win32ApiFcn_GetAlternateWordsHRCRESULT
 D$ Sz_Win32ApiFcn_GetAltMonthNames
 D$ Sz_Win32ApiFcn_GetAltTabInfoA
 D$ Sz_Win32ApiFcn_GetAncestor
 D$ Sz_Win32ApiFcn_GetArcDirection
 D$ Sz_Win32ApiFcn_GetAspectRatioFilterEx
 D$ Sz_Win32ApiFcn_GetAsyncKeyState
 D$ Sz_Win32ApiFcn_GetAtomNameA
 D$ Sz_Win32ApiFcn_GetAttribIMsgOnIStg
 D$ Sz_Win32ApiFcn_GetAuditedPermissionsFromAclA
 D$ Sz_Win32ApiFcn_GetAutoTests
 D$ Sz_Win32ApiFcn_GetBinaryTypeA
 D$ Sz_Win32ApiFcn_GetBitCount
 D$ Sz_Win32ApiFcn_GetBitmapBits
 D$ Sz_Win32ApiFcn_GetBitmapDimensionEx
 D$ Sz_Win32ApiFcn_GetBitmapFormatSize
 D$ Sz_Win32ApiFcn_GetBitmapPalette
 D$ Sz_Win32ApiFcn_GetBitmapSize
 D$ Sz_Win32ApiFcn_GetBitmapSubtype
 D$ Sz_Win32ApiFcn_GetBkColor
 D$ Sz_Win32ApiFcn_GetBkMode
 D$ Sz_Win32ApiFcn_GetBoundsRect
 D$ Sz_Win32ApiFcn_GetBoxMappingHRCRESULT
 D$ Sz_Win32ApiFcn_GetBoxResultsHRC
 D$ Sz_Win32ApiFcn_GetBrushOrgEx
 D$ Sz_Win32ApiFcn_GetCapture
 D$ Sz_Win32ApiFcn_GetCaretBlinkTime
 D$ Sz_Win32ApiFcn_GetCaretPos
 D$ Sz_Win32ApiFcn_GetCharABCWidthsA
 D$ Sz_Win32ApiFcn_GetCharABCWidthsFloatA
 D$ Sz_Win32ApiFcn_GetCharABCWidthsI
 D$ Sz_Win32ApiFcn_GetCharacterPlacementA
 D$ Sz_Win32ApiFcn_GetCharWidth32A
 D$ Sz_Win32ApiFcn_GetCharWidthA
 D$ Sz_Win32ApiFcn_GetCharWidthFloatA
 D$ Sz_Win32ApiFcn_GetCharWidthI
 D$ Sz_Win32ApiFcn_GetClassFile
 D$ Sz_Win32ApiFcn_GetClassFileOrMime
 D$ Sz_Win32ApiFcn_GetClassInfoA
 D$ Sz_Win32ApiFcn_GetClassInfoExA
 D$ Sz_Win32ApiFcn_GetClassLongA
 D$ Sz_Win32ApiFcn_GetClassNameA
 D$ Sz_Win32ApiFcn_GetClassURL
 D$ Sz_Win32ApiFcn_GetClassWord
 D$ Sz_Win32ApiFcn_GetClientRect
 D$ Sz_Win32ApiFcn_GetClipboardData
 D$ Sz_Win32ApiFcn_GetClipboardFormatNameA
 D$ Sz_Win32ApiFcn_GetClipboardOwner
 D$ Sz_Win32ApiFcn_GetClipboardSequenceNumber
 D$ Sz_Win32ApiFcn_GetClipboardViewer
 D$ Sz_Win32ApiFcn_GetClipBox
 D$ Sz_Win32ApiFcn_GetClipCursor
 D$ Sz_Win32ApiFcn_GetClipRgn
 D$ Sz_Win32ApiFcn_GetClusterGroupKey
 D$ Sz_Win32ApiFcn_GetClusterGroupState
 D$ Sz_Win32ApiFcn_GetClusterInformation
 D$ Sz_Win32ApiFcn_GetClusterKey
 D$ Sz_Win32ApiFcn_GetClusterNetInterface
 D$ Sz_Win32ApiFcn_GetClusterNetInterfaceKey
 D$ Sz_Win32ApiFcn_GetClusterNetInterfaceState
 D$ Sz_Win32ApiFcn_GetClusterNetworkId
 D$ Sz_Win32ApiFcn_GetClusterNetworkKey
 D$ Sz_Win32ApiFcn_GetClusterNetworkState
 D$ Sz_Win32ApiFcn_GetClusterNodeId
 D$ Sz_Win32ApiFcn_GetClusterNodeKey
 D$ Sz_Win32ApiFcn_GetClusterNodeState
 D$ Sz_Win32ApiFcn_GetClusterNotify
 D$ Sz_Win32ApiFcn_GetClusterQuorumResource
 D$ Sz_Win32ApiFcn_GetClusterResourceKey
 D$ Sz_Win32ApiFcn_GetClusterResourceNetworkName
 D$ Sz_Win32ApiFcn_GetClusterResourceState
 D$ Sz_Win32ApiFcn_GetClusterResourceTypeKey
 D$ Sz_Win32ApiFcn_GetCMMInfo
 D$ Sz_Win32ApiFcn_GetColorAdjustment
 D$ Sz_Win32ApiFcn_GetColorDirectoryA
 D$ Sz_Win32ApiFcn_GetColorProfileElement
 D$ Sz_Win32ApiFcn_GetColorProfileElementTag
 D$ Sz_Win32ApiFcn_GetColorProfileFromHandle
 D$ Sz_Win32ApiFcn_GetColorProfileHeader
 D$ Sz_Win32ApiFcn_GetColorSpace
 D$ Sz_Win32ApiFcn_GetComboBoxInfo
 D$ Sz_Win32ApiFcn_GetCommandLineA
 D$ Sz_Win32ApiFcn_GetCommConfig
 D$ Sz_Win32ApiFcn_GetCommMask
 D$ Sz_Win32ApiFcn_GetCommModemStatus
 D$ Sz_Win32ApiFcn_GetCommProperties
 D$ Sz_Win32ApiFcn_GetCommState
 D$ Sz_Win32ApiFcn_GetCommTimeouts
 D$ Sz_Win32ApiFcn_GetCompressedFileSizeA
 D$ Sz_Win32ApiFcn_GetComputerNameA
 D$ Sz_Win32ApiFcn_GetConsoleAliasA
 D$ Sz_Win32ApiFcn_GetConsoleAliasesA
 D$ Sz_Win32ApiFcn_GetConsoleAliasesLengthA
 D$ Sz_Win32ApiFcn_GetConsoleAliasExesA
 D$ Sz_Win32ApiFcn_GetConsoleAliasExesLengthA
 D$ Sz_Win32ApiFcn_GetConsoleCommandHistoryA
 D$ Sz_Win32ApiFcn_GetConsoleCommandHistoryLengthA
 D$ Sz_Win32ApiFcn_GetConsoleCP
 D$ Sz_Win32ApiFcn_GetConsoleCursorInfo
 D$ Sz_Win32ApiFcn_GetConsoleDisplayMode
 D$ Sz_Win32ApiFcn_GetConsoleFontInfo
 D$ Sz_Win32ApiFcn_GetConsoleFontSize
 D$ Sz_Win32ApiFcn_GetConsoleHardwareState
 D$ Sz_Win32ApiFcn_GetConsoleInputExeNameA
 D$ Sz_Win32ApiFcn_GetConsoleInputWaitHandle
 D$ Sz_Win32ApiFcn_GetConsoleKeyboardLayoutNameA
 D$ Sz_Win32ApiFcn_GetConsoleMode
 D$ Sz_Win32ApiFcn_GetConsoleOutputCP
 D$ Sz_Win32ApiFcn_GetConsoleScreenBufferInfo
 D$ Sz_Win32ApiFcn_GetConsoleTitleA
 D$ Sz_Win32ApiFcn_GetConsoleWindow
 D$ Sz_Win32ApiFcn_GetConvertStg
 D$ Sz_Win32ApiFcn_GetCount
 D$ Sz_Win32ApiFcn_GetCountColorProfileElements
 D$ Sz_Win32ApiFcn_GetCPInfo
 D$ Sz_Win32ApiFcn_GetCPInfoExA
 D$ Sz_Win32ApiFcn_GetCurrencyFormatA
 D$ Sz_Win32ApiFcn_GetCurrentConsoleFont
 D$ Sz_Win32ApiFcn_GetCurrentDirectoryA
 D$ Sz_Win32ApiFcn_GetCurrentHwProfileA
 D$ Sz_Win32ApiFcn_GetCurrentObject
 D$ Sz_Win32ApiFcn_GetCurrentPositionEx
 D$ Sz_Win32ApiFcn_GetCurrentProcess
 D$ Sz_Win32ApiFcn_GetCurrentProcessId
 D$ Sz_Win32ApiFcn_GetCurrentThread
 D$ Sz_Win32ApiFcn_GetCurrentThreadId
 D$ Sz_Win32ApiFcn_GetCursor
 D$ Sz_Win32ApiFcn_GetCursorInfo
 D$ Sz_Win32ApiFcn_GetCursorPos
 D$ Sz_Win32ApiFcn_GetDateFormatA
 D$ Sz_Win32ApiFcn_GetDC
 D$ Sz_Win32ApiFcn_GetDCBrushColor
 D$ Sz_Win32ApiFcn_GetDCEx
 D$ Sz_Win32ApiFcn_GetDCOrgEx
 D$ Sz_Win32ApiFcn_GetDCPenColor
 D$ Sz_Win32ApiFcn_GetDefaultCommConfigA
 D$ Sz_Win32ApiFcn_GetDefaultPrinterA
 D$ Sz_Win32ApiFcn_GetDesktopWindow
 D$ Sz_Win32ApiFcn_GetDeviceCaps
 D$ Sz_Win32ApiFcn_GetDeviceGammaRamp
 D$ Sz_Win32ApiFcn_GetDevicePowerState
 D$ Sz_Win32ApiFcn_GetDialogBaseUnits
 D$ Sz_Win32ApiFcn_GetDIBColorTable
 D$ Sz_Win32ApiFcn_GetDIBits
 D$ Sz_Win32ApiFcn_GetDiskFreeSpaceA
 D$ Sz_Win32ApiFcn_GetDiskFreeSpaceExA
 D$ Sz_Win32ApiFcn_GetDlgCtrlID
 D$ Sz_Win32ApiFcn_GetDlgItem
 D$ Sz_Win32ApiFcn_GetDlgItemInt
 D$ Sz_Win32ApiFcn_GetDlgItemTextA
 D$ Sz_Win32ApiFcn_GetDocumentBitStg
 D$ Sz_Win32ApiFcn_GetDoubleClickTime
 D$ Sz_Win32ApiFcn_GetDriverModuleHandle
 D$ Sz_Win32ApiFcn_GetDriveTypeA
 D$ Sz_Win32ApiFcn_GetEffectiveClientRect
 D$ Sz_Win32ApiFcn_GetEffectiveRightsFromAclA
 D$ Sz_Win32ApiFcn_GetElapsedTime
 D$ Sz_Win32ApiFcn_GetEnhMetaFileA
 D$ Sz_Win32ApiFcn_GetEnhMetaFileBits
 D$ Sz_Win32ApiFcn_GetEnhMetaFileDescriptionA
 D$ Sz_Win32ApiFcn_GetEnhMetaFileHeader
 D$ Sz_Win32ApiFcn_GetEnhMetaFilePaletteEntries
 D$ Sz_Win32ApiFcn_GetEnhMetaFilePixelFormat
 D$ Sz_Win32ApiFcn_GetEnvironmentStringsA
 D$ Sz_Win32ApiFcn_GetEnvironmentVariableA
 D$ Sz_Win32ApiFcn_GetErrorInfo
 D$ Sz_Win32ApiFcn_GetExitCodeProcess
 D$ Sz_Win32ApiFcn_GetExitCodeThread
 D$ Sz_Win32ApiFcn_GetExpandedNameA
 D$ Sz_Win32ApiFcn_GetExplicitEntriesFromAclA
 D$ Sz_Win32ApiFcn_GetFileAttributesA
 D$ Sz_Win32ApiFcn_GetFileAttributesExA
 D$ Sz_Win32ApiFcn_GetFileInformationByHandle
 D$ Sz_Win32ApiFcn_GetFileSecurityA
 D$ Sz_Win32ApiFcn_GetFileSize
 D$ Sz_Win32ApiFcn_GetFileTime
 D$ Sz_Win32ApiFcn_GetFileTitleA
 D$ Sz_Win32ApiFcn_GetFileType
 D$ Sz_Win32ApiFcn_GetFileVersionInfoA
 D$ Sz_Win32ApiFcn_GetFileVersionInfoSizeA
 D$ Sz_Win32ApiFcn_GetFilters
 D$ Sz_Win32ApiFcn_GetFocus
 D$ Sz_Win32ApiFcn_GetFontAssocStatus
 D$ Sz_Win32ApiFcn_GetFontData
 D$ Sz_Win32ApiFcn_GetFontLanguageInfo
 D$ Sz_Win32ApiFcn_GetFontUnicodeRanges
 D$ Sz_Win32ApiFcn_GetForegroundWindow
 D$ Sz_Win32ApiFcn_GetFormA
 D$ Sz_Win32ApiFcn_GetFullPathNameA
 D$ Sz_Win32ApiFcn_GetGlyphIndicesA
 D$ Sz_Win32ApiFcn_GetGlyphOutlineA
 D$ Sz_Win32ApiFcn_GetGraphicsMode
 D$ Sz_Win32ApiFcn_GetGuideHRC
 D$ Sz_Win32ApiFcn_GetGuiResources
 D$ Sz_Win32ApiFcn_GetGUIThreadInfo
 D$ Sz_Win32ApiFcn_GetHandleInformation
 D$ Sz_Win32ApiFcn_GetHGlobalFromILockBytes
 D$ Sz_Win32ApiFcn_GetHGlobalFromStream
 D$ Sz_Win32ApiFcn_GetHookInterface
 D$ Sz_Win32ApiFcn_gethostbyaddr
 D$ Sz_Win32ApiFcn_gethostbyname
 D$ Sz_Win32ApiFcn_gethostname
 D$ Sz_Win32ApiFcn_GetHotspotsHRCRESULT
 D$ Sz_Win32ApiFcn_GetHRECFromHRC
 D$ Sz_Win32ApiFcn_GetICMProfileA
 D$ Sz_Win32ApiFcn_GetIconInfo
 D$ Sz_Win32ApiFcn_GetImageConfigInformation
 D$ Sz_Win32ApiFcn_GetImageUnusedHeaderBytes
 D$ Sz_Win32ApiFcn_GetIniNameUsage
 D$ Sz_Win32ApiFcn_GetInksetInterval
 D$ Sz_Win32ApiFcn_GetInksetIntervalCount
 D$ Sz_Win32ApiFcn_GetInputDesktop
 D$ Sz_Win32ApiFcn_GetInputState
 D$ Sz_Win32ApiFcn_GetInterface
 D$ Sz_Win32ApiFcn_GetInternationalHRC
 D$ Sz_Win32ApiFcn_GetJobA
 D$ Sz_Win32ApiFcn_GetKBCodePage
 D$ Sz_Win32ApiFcn_GetKernelObjectSecurity
 D$ Sz_Win32ApiFcn_GetKerningPairsA
 D$ Sz_Win32ApiFcn_GetKeyboardLayout
 D$ Sz_Win32ApiFcn_GetKeyboardLayoutList
 D$ Sz_Win32ApiFcn_GetKeyboardLayoutNameA
 D$ Sz_Win32ApiFcn_GetKeyboardState
 D$ Sz_Win32ApiFcn_GetKeyboardType
 D$ Sz_Win32ApiFcn_GetKeyNameTextA
 D$ Sz_Win32ApiFcn_GetKeyState
 D$ Sz_Win32ApiFcn_GetLargestConsoleWindowSize
 D$ Sz_Win32ApiFcn_GetLastActivePopup
 D$ Sz_Win32ApiFcn_GetLastError
 D$ Sz_Win32ApiFcn_GetLastInputInfo
 D$ Sz_Win32ApiFcn_GetLengthSid
 D$ Sz_Win32ApiFcn_GetListBoxInfo
 D$ Sz_Win32ApiFcn_GetLocaleInfoA
 D$ Sz_Win32ApiFcn_GetLocalTime
 D$ Sz_Win32ApiFcn_GetLogColorSpaceA
 D$ Sz_Win32ApiFcn_GetLogFile
 D$ Sz_Win32ApiFcn_GetLogicalDrives
 D$ Sz_Win32ApiFcn_GetLogicalDriveStringsA
 D$ Sz_Win32ApiFcn_GetLongPathNameA
 D$ Sz_Win32ApiFcn_GetMailslotInfo
 D$ Sz_Win32ApiFcn_GetMapMode
 D$ Sz_Win32ApiFcn_GetMaxResultsHRC
 D$ Sz_Win32ApiFcn_GetMenu
 D$ Sz_Win32ApiFcn_GetMenuBarInfo
 D$ Sz_Win32ApiFcn_GetMenuCheckMarkDimensions
 D$ Sz_Win32ApiFcn_GetMenuContextHelpId
 D$ Sz_Win32ApiFcn_GetMenuDefaultItem
 D$ Sz_Win32ApiFcn_GetMenuInfo
 D$ Sz_Win32ApiFcn_GetMenuItemCount
 D$ Sz_Win32ApiFcn_GetMenuItemID
 D$ Sz_Win32ApiFcn_GetMenuItemInfoA
 D$ Sz_Win32ApiFcn_GetMenuItemRect
 D$ Sz_Win32ApiFcn_GetMenuPosFromID
 D$ Sz_Win32ApiFcn_GetMenuState
 D$ Sz_Win32ApiFcn_GetMenuStringA
 D$ Sz_Win32ApiFcn_GetMessageA
 D$ Sz_Win32ApiFcn_GetMessageExtraInfo
 D$ Sz_Win32ApiFcn_GetMessagePos
 D$ Sz_Win32ApiFcn_GetMessageTime
 D$ Sz_Win32ApiFcn_GetMetaFileA
 D$ Sz_Win32ApiFcn_GetMetaFileBitsEx
 D$ Sz_Win32ApiFcn_GetMetaRgn
 D$ Sz_Win32ApiFcn_GetMiterLimit
 D$ Sz_Win32ApiFcn_GetModuleFileNameA
 D$ Sz_Win32ApiFcn_GetModuleHandleA
 D$ Sz_Win32ApiFcn_GetMonitorInfoA
 D$ Sz_Win32ApiFcn_GetMouseMovePoints
 D$ Sz_Win32ApiFcn_getmsg
 D$ Sz_Win32ApiFcn_GetMultipleTrusteeA
 D$ Sz_Win32ApiFcn_GetMultipleTrusteeOperationA
 D$ Sz_Win32ApiFcn_GetNameByTypeA
 D$ Sz_Win32ApiFcn_GetNamedPipeHandleStateA
 D$ Sz_Win32ApiFcn_GetNamedPipeInfo
 D$ Sz_Win32ApiFcn_GetNamedSecurityInfoA
 D$ Sz_Win32ApiFcn_GetNamedSecurityInfoExA
 D$ Sz_Win32ApiFcn_GetNearestColor
 D$ Sz_Win32ApiFcn_GetNearestPaletteIndex
 D$ Sz_Win32ApiFcn_getnetbyname
 D$ Sz_Win32ApiFcn_GetNewInfName
 D$ Sz_Win32ApiFcn_GetNextDlgGroupItem
 D$ Sz_Win32ApiFcn_GetNextDlgTabItem
 D$ Sz_Win32ApiFcn_GetNextVDMCommand
 D$ Sz_Win32ApiFcn_GetNtmsMediaPoolNameA
 D$ Sz_Win32ApiFcn_GetNtmsObjectAttributeA
 D$ Sz_Win32ApiFcn_GetNtmsObjectInformationA
 D$ Sz_Win32ApiFcn_GetNtmsObjectSecurity
 D$ Sz_Win32ApiFcn_GetNumberFormatA
 D$ Sz_Win32ApiFcn_GetNumberOfConsoleFonts
 D$ Sz_Win32ApiFcn_GetNumberOfConsoleInputEvents
 D$ Sz_Win32ApiFcn_GetNumberOfConsoleMouseButtons
 D$ Sz_Win32ApiFcn_GetNumberOfEventLogRecords
 D$ Sz_Win32ApiFcn_GetObjectA
 D$ Sz_Win32ApiFcn_GetObjectType
 D$ Sz_Win32ApiFcn_GetOEMCP
 D$ Sz_Win32ApiFcn_GetOldestEventLogRecord
 D$ Sz_Win32ApiFcn_GetOpenCardNameA
 D$ Sz_Win32ApiFcn_GetOpenClipboardWindow
 D$ Sz_Win32ApiFcn_GetOpenFileNameA
 D$ Sz_Win32ApiFcn_GetOpenFileNamePreviewA
 D$ Sz_Win32ApiFcn_GetOutlineTextMetricsA
 D$ Sz_Win32ApiFcn_GetOverlappedAccessResults
 D$ Sz_Win32ApiFcn_GetOverlappedResult
 D$ Sz_Win32ApiFcn_GetPaletteEntries
 D$ Sz_Win32ApiFcn_GetParent
 D$ Sz_Win32ApiFcn_GetPath
 D$ Sz_Win32ApiFcn_getpeername
 D$ Sz_Win32ApiFcn_GetPenAppFlags
 D$ Sz_Win32ApiFcn_GetPenAsyncState
 D$ Sz_Win32ApiFcn_GetPenDataAttributes
 D$ Sz_Win32ApiFcn_GetPenDataInfo
 D$ Sz_Win32ApiFcn_GetPenInput
 D$ Sz_Win32ApiFcn_GetPenMiscInfo
 D$ Sz_Win32ApiFcn_GetPixel
 D$ Sz_Win32ApiFcn_GetPixelFormat
 D$ Sz_Win32ApiFcn_GetPointsFromPenData
 D$ Sz_Win32ApiFcn_GetPolyFillMode
 D$ Sz_Win32ApiFcn_GetPrinterA
 D$ Sz_Win32ApiFcn_GetPrinterDataA
 D$ Sz_Win32ApiFcn_GetPrinterDataExA
 D$ Sz_Win32ApiFcn_GetPrinterDriverA
 D$ Sz_Win32ApiFcn_GetPrinterDriverDirectoryA
 D$ Sz_Win32ApiFcn_GetPrinterHTMLViewA
 D$ Sz_Win32ApiFcn_GetPrinterWebInformation
 D$ Sz_Win32ApiFcn_GetPrintProcessorDirectoryA
 D$ Sz_Win32ApiFcn_GetPriorityClass
 D$ Sz_Win32ApiFcn_GetPriorityClipboardFormat
 D$ Sz_Win32ApiFcn_GetPrivateObjectSecurity
 D$ Sz_Win32ApiFcn_GetPrivateProfileIntA
 D$ Sz_Win32ApiFcn_GetPrivateProfileSectionA
 D$ Sz_Win32ApiFcn_GetPrivateProfileSectionNamesA
 D$ Sz_Win32ApiFcn_GetPrivateProfileStringA
 D$ Sz_Win32ApiFcn_GetPrivateProfileStructA
 D$ Sz_Win32ApiFcn_GetProcAddress
 D$ Sz_Win32ApiFcn_GetProcessAffinityMask
 D$ Sz_Win32ApiFcn_GetProcessHeap
 D$ Sz_Win32ApiFcn_GetProcessHeaps
 D$ Sz_Win32ApiFcn_GetProcessPriorityBoost
 D$ Sz_Win32ApiFcn_GetProcessShutdownParameters
 D$ Sz_Win32ApiFcn_GetProcessTimes
 D$ Sz_Win32ApiFcn_GetProcessVersion
 D$ Sz_Win32ApiFcn_GetProcessWindowStation
 D$ Sz_Win32ApiFcn_GetProcessWorkingSetSize
 D$ Sz_Win32ApiFcn_GetProfileIntA
 D$ Sz_Win32ApiFcn_GetProfileSectionA
 D$ Sz_Win32ApiFcn_GetProfileStringA
 D$ Sz_Win32ApiFcn_GetPropA
 D$ Sz_Win32ApiFcn_getprotobyname
 D$ Sz_Win32ApiFcn_getprotobynumber
 D$ Sz_Win32ApiFcn_GetPS2ColorRenderingDictionary
 D$ Sz_Win32ApiFcn_GetPS2ColorRenderingIntent
 D$ Sz_Win32ApiFcn_GetPS2ColorSpaceArray
 D$ Sz_Win32ApiFcn_GetQueuedCompletionStatus
 D$ Sz_Win32ApiFcn_GetQueueStatus
 D$ Sz_Win32ApiFcn_GetRandomRgn
 D$ Sz_Win32ApiFcn_GetRasDialOutProtocols
 D$ Sz_Win32ApiFcn_GetRasterizerCaps
 D$ Sz_Win32ApiFcn_GetRCString
 D$ Sz_Win32ApiFcn_GetRecordInfoFromGuids
 D$ Sz_Win32ApiFcn_GetRecordInfoFromTypeInfo
 D$ Sz_Win32ApiFcn_GetRegionData
 D$ Sz_Win32ApiFcn_GetRegistrySysColors
 D$ Sz_Win32ApiFcn_GetRelAbs
 D$ Sz_Win32ApiFcn_GetResultsHRC
 D$ Sz_Win32ApiFcn_GetRgnBox
 D$ Sz_Win32ApiFcn_GetRoleTextA
 D$ Sz_Win32ApiFcn_GetROP2
 D$ Sz_Win32ApiFcn_GetRunningObjectTable
 D$ Sz_Win32ApiFcn_GetSaveFileNameA
 D$ Sz_Win32ApiFcn_GetSaveFileNamePreviewA
 D$ Sz_Win32ApiFcn_GetScrollBarInfo
 D$ Sz_Win32ApiFcn_GetScrollInfo
 D$ Sz_Win32ApiFcn_GetScrollPos
 D$ Sz_Win32ApiFcn_GetScrollRange
 D$ Sz_Win32ApiFcn_GetSecurityDescriptorControl
 D$ Sz_Win32ApiFcn_GetSecurityDescriptorDacl
 D$ Sz_Win32ApiFcn_GetSecurityDescriptorGroup
 D$ Sz_Win32ApiFcn_GetSecurityDescriptorLength
 D$ Sz_Win32ApiFcn_GetSecurityDescriptorOwner
 D$ Sz_Win32ApiFcn_GetSecurityDescriptorSacl
 D$ Sz_Win32ApiFcn_GetSecurityInfo
 D$ Sz_Win32ApiFcn_GetSecurityInfoExA
 D$ Sz_Win32ApiFcn_getservbyname
 D$ Sz_Win32ApiFcn_getservbyport
 D$ Sz_Win32ApiFcn_GetServiceA
 D$ Sz_Win32ApiFcn_GetServiceDisplayNameA
 D$ Sz_Win32ApiFcn_GetServiceKeyNameA
 D$ Sz_Win32ApiFcn_GetSetFileTimestamp
 D$ Sz_Win32ApiFcn_GetSetLastRunInfo
 D$ Sz_Win32ApiFcn_GetShellWindow
 D$ Sz_Win32ApiFcn_GetShortPathNameA
 D$ Sz_Win32ApiFcn_GetSidIdentifierAuthority
 D$ Sz_Win32ApiFcn_GetSidLengthRequired
 D$ Sz_Win32ApiFcn_GetSidSubAuthority
 D$ Sz_Win32ApiFcn_GetSidSubAuthorityCount
 D$ Sz_Win32ApiFcn_getsockname
 D$ Sz_Win32ApiFcn_getsockopt
 D$ Sz_Win32ApiFcn_GetSoftwareUpdateInfo
 D$ Sz_Win32ApiFcn_GetStandardColorSpaceProfileA
 D$ Sz_Win32ApiFcn_GetStartupInfoA
 D$ Sz_Win32ApiFcn_GetStateTextA
 D$ Sz_Win32ApiFcn_GetStdHandle
 D$ Sz_Win32ApiFcn_GetStockObject
 D$ Sz_Win32ApiFcn_GetStretchBltMode
 D$ Sz_Win32ApiFcn_GetStringTypeA
 D$ Sz_Win32ApiFcn_GetStringTypeExA
 D$ Sz_Win32ApiFcn_GetStrokeAttributes
 D$ Sz_Win32ApiFcn_GetStrokeTableAttributes
 D$ Sz_Win32ApiFcn_GetSubMenu
 D$ Sz_Win32ApiFcn_GetSubtypeName
 D$ Sz_Win32ApiFcn_GetSurfaceFromDC
 D$ Sz_Win32ApiFcn_GetSymbolCountHRCRESULT
 D$ Sz_Win32ApiFcn_GetSymbolsHRCRESULT
 D$ Sz_Win32ApiFcn_GetSysColor
 D$ Sz_Win32ApiFcn_GetSysColorBrush
 D$ Sz_Win32ApiFcn_GetSystemDefaultLangID
 D$ Sz_Win32ApiFcn_GetSystemDefaultLCID
 D$ Sz_Win32ApiFcn_GetSystemDirectoryA
 D$ Sz_Win32ApiFcn_GetSystemInfo
 D$ Sz_Win32ApiFcn_GetSystemMenu
 D$ Sz_Win32ApiFcn_GetSystemMetrics
 D$ Sz_Win32ApiFcn_GetSystemPaletteEntries
 D$ Sz_Win32ApiFcn_GetSystemPaletteUse
 D$ Sz_Win32ApiFcn_GetSystemPowerStatus
 D$ Sz_Win32ApiFcn_GetSystemTime
 D$ Sz_Win32ApiFcn_GetSystemTimeAdjustment
 D$ Sz_Win32ApiFcn_GetSystemTimeAsFileTime
 D$ Sz_Win32ApiFcn_GetTabbedTextExtentA
 D$ Sz_Win32ApiFcn_GetTapeParameters
 D$ Sz_Win32ApiFcn_GetTapePosition
 D$ Sz_Win32ApiFcn_GetTapeStatus
 D$ Sz_Win32ApiFcn_GetTempFileNameA
 D$ Sz_Win32ApiFcn_GetTempPathA
 D$ Sz_Win32ApiFcn_GetTestCases
 D$ Sz_Win32ApiFcn_GetTestGroups
 D$ Sz_Win32ApiFcn_GetTextAlign
 D$ Sz_Win32ApiFcn_GetTextCharacterExtra
 D$ Sz_Win32ApiFcn_GetTextCharset
 D$ Sz_Win32ApiFcn_GetTextCharsetInfo
 D$ Sz_Win32ApiFcn_GetTextColor
 D$ Sz_Win32ApiFcn_GetTextExtentExPointA
 D$ Sz_Win32ApiFcn_GetTextExtentExPointI
 D$ Sz_Win32ApiFcn_GetTextExtentPoint32A
 D$ Sz_Win32ApiFcn_GetTextExtentPointA
 D$ Sz_Win32ApiFcn_GetTextExtentPointI
 D$ Sz_Win32ApiFcn_GetTextFaceA
 D$ Sz_Win32ApiFcn_GetTextMetricsA
 D$ Sz_Win32ApiFcn_GetTheFunctionPtr
 D$ Sz_Win32ApiFcn_GetThreadContext
 D$ Sz_Win32ApiFcn_GetThreadDesktop
 D$ Sz_Win32ApiFcn_GetThreadLocale
 D$ Sz_Win32ApiFcn_GetThreadPriority
 D$ Sz_Win32ApiFcn_GetThreadPriorityBoost
 D$ Sz_Win32ApiFcn_GetThreadSelectorEntry
 D$ Sz_Win32ApiFcn_GetThreadTimes
 D$ Sz_Win32ApiFcn_GetTickCount
 D$ Sz_Win32ApiFcn_GetTimeFormatA
 D$ Sz_Win32ApiFcn_GetTimestampForLoadedLibrary
 D$ Sz_Win32ApiFcn_GetTimeZoneInformation
 D$ Sz_Win32ApiFcn_GetTitleBarInfo
 D$ Sz_Win32ApiFcn_GetTnefStreamCodepage
 D$ Sz_Win32ApiFcn_GetTokenInformation
 D$ Sz_Win32ApiFcn_GetTopWindow
 D$ Sz_Win32ApiFcn_GetTrueColorType
 D$ Sz_Win32ApiFcn_GetTrusteeNameA
 D$ Sz_Win32ApiFcn_GetTrusteeTypeA
 D$ Sz_Win32ApiFcn_GetTypeByNameA
 D$ Sz_Win32ApiFcn_GetUpdateRect
 D$ Sz_Win32ApiFcn_GetUpdateRgn
 D$ Sz_Win32ApiFcn_GetUrlCacheConfigInfoA
 D$ Sz_Win32ApiFcn_GetUrlCacheEntryInfoA
 D$ Sz_Win32ApiFcn_GetUrlCacheEntryInfoExA
 D$ Sz_Win32ApiFcn_GetUrlCacheHeaderData
 D$ Sz_Win32ApiFcn_GetUserDefaultLangID
 D$ Sz_Win32ApiFcn_GetUserDefaultLCID
 D$ Sz_Win32ApiFcn_GetUserNameA
 D$ Sz_Win32ApiFcn_GetUserObjectInformationA
 D$ Sz_Win32ApiFcn_GetUserObjectSecurity
 D$ Sz_Win32ApiFcn_GetVDMCurrentDirectories
 D$ Sz_Win32ApiFcn_GetVersion
 D$ Sz_Win32ApiFcn_GetVersionExA
 D$ Sz_Win32ApiFcn_GetVersionInfoFromImage
 D$ Sz_Win32ApiFcn_GetVersionPenWin
 D$ Sz_Win32ApiFcn_GetViewportExtEx
 D$ Sz_Win32ApiFcn_GetViewportOrgEx
 D$ Sz_Win32ApiFcn_GetVolumeInformationA
 D$ Sz_Win32ApiFcn_GetWindow
 D$ Sz_Win32ApiFcn_GetWindowContextHelpId
 D$ Sz_Win32ApiFcn_GetWindowDC
 D$ Sz_Win32ApiFcn_GetWindowExtEx
 D$ Sz_Win32ApiFcn_GetWindowInfo
 D$ Sz_Win32ApiFcn_GetWindowLongA
 D$ Sz_Win32ApiFcn_GetWindowModuleFileNameA
 D$ Sz_Win32ApiFcn_GetWindowOrgEx
 D$ Sz_Win32ApiFcn_GetWindowPlacement
 D$ Sz_Win32ApiFcn_GetWindowRect
 D$ Sz_Win32ApiFcn_GetWindowRgn
 D$ Sz_Win32ApiFcn_GetWindowsDirectoryA
 D$ Sz_Win32ApiFcn_GetWindowTextA
 D$ Sz_Win32ApiFcn_GetWindowTextLengthA
 D$ Sz_Win32ApiFcn_GetWindowThreadProcessId
 D$ Sz_Win32ApiFcn_GetWindowWord
 D$ Sz_Win32ApiFcn_GetWinMetaFileBits
 D$ Sz_Win32ApiFcn_GetWordlistCoercionHRC
 D$ Sz_Win32ApiFcn_GetWordlistHRC
 D$ Sz_Win32ApiFcn_GetWorldTransform
 D$ Sz_Win32ApiFcn_glAccum
 D$ Sz_Win32ApiFcn_glAlphaFunc
 D$ Sz_Win32ApiFcn_glAreTexturesResident
 D$ Sz_Win32ApiFcn_glArrayElement
 D$ Sz_Win32ApiFcn_glBegin
 D$ Sz_Win32ApiFcn_glBindTexture
 D$ Sz_Win32ApiFcn_glBitmap
 D$ Sz_Win32ApiFcn_glBlendFunc
 D$ Sz_Win32ApiFcn_glCallList
 D$ Sz_Win32ApiFcn_glCallLists
 D$ Sz_Win32ApiFcn_glClear
 D$ Sz_Win32ApiFcn_glClearAccum
 D$ Sz_Win32ApiFcn_glClearColor
 D$ Sz_Win32ApiFcn_glClearDepth
 D$ Sz_Win32ApiFcn_glClearIndex
 D$ Sz_Win32ApiFcn_glClearStencil
 D$ Sz_Win32ApiFcn_glClipPlane
 D$ Sz_Win32ApiFcn_glColor3b
 D$ Sz_Win32ApiFcn_glColor3bv
 D$ Sz_Win32ApiFcn_glColor3d
 D$ Sz_Win32ApiFcn_glColor3dv
 D$ Sz_Win32ApiFcn_glColor3f
 D$ Sz_Win32ApiFcn_glColor3fv
 D$ Sz_Win32ApiFcn_glColor3i
 D$ Sz_Win32ApiFcn_glColor3iv
 D$ Sz_Win32ApiFcn_glColor3s
 D$ Sz_Win32ApiFcn_glColor3sv
 D$ Sz_Win32ApiFcn_glColor3ub
 D$ Sz_Win32ApiFcn_glColor3ubv
 D$ Sz_Win32ApiFcn_glColor3ui
 D$ Sz_Win32ApiFcn_glColor3uiv
 D$ Sz_Win32ApiFcn_glColor3us
 D$ Sz_Win32ApiFcn_glColor3usv
 D$ Sz_Win32ApiFcn_glColor4b
 D$ Sz_Win32ApiFcn_glColor4bv
 D$ Sz_Win32ApiFcn_glColor4d
 D$ Sz_Win32ApiFcn_glColor4dv
 D$ Sz_Win32ApiFcn_glColor4f
 D$ Sz_Win32ApiFcn_glColor4fv
 D$ Sz_Win32ApiFcn_glColor4i
 D$ Sz_Win32ApiFcn_glColor4iv
 D$ Sz_Win32ApiFcn_glColor4s
 D$ Sz_Win32ApiFcn_glColor4sv
 D$ Sz_Win32ApiFcn_glColor4ub
 D$ Sz_Win32ApiFcn_glColor4ubv
 D$ Sz_Win32ApiFcn_glColor4ui
 D$ Sz_Win32ApiFcn_glColor4uiv
 D$ Sz_Win32ApiFcn_glColor4us
 D$ Sz_Win32ApiFcn_glColor4usv
 D$ Sz_Win32ApiFcn_glColorMask
 D$ Sz_Win32ApiFcn_glColorMaterial
 D$ Sz_Win32ApiFcn_glColorPointer
 D$ Sz_Win32ApiFcn_glCopyPixels
 D$ Sz_Win32ApiFcn_glCopyTexImage1D
 D$ Sz_Win32ApiFcn_glCopyTexImage2D
 D$ Sz_Win32ApiFcn_glCopyTexSubImage1D
 D$ Sz_Win32ApiFcn_glCopyTexSubImage2D
 D$ Sz_Win32ApiFcn_glCullFace
 D$ Sz_Win32ApiFcn_glDebugEntry
 D$ Sz_Win32ApiFcn_glDeleteLists
 D$ Sz_Win32ApiFcn_glDeleteTextures
 D$ Sz_Win32ApiFcn_glDepthFunc
 D$ Sz_Win32ApiFcn_glDepthMask
 D$ Sz_Win32ApiFcn_glDepthRange
 D$ Sz_Win32ApiFcn_glDisable
 D$ Sz_Win32ApiFcn_glDisableClientState
 D$ Sz_Win32ApiFcn_glDrawArrays
 D$ Sz_Win32ApiFcn_glDrawBuffer
 D$ Sz_Win32ApiFcn_glDrawElements
 D$ Sz_Win32ApiFcn_glDrawPixels
 D$ Sz_Win32ApiFcn_glEdgeFlag
 D$ Sz_Win32ApiFcn_glEdgeFlagPointer
 D$ Sz_Win32ApiFcn_glEdgeFlagv
 D$ Sz_Win32ApiFcn_glEnable
 D$ Sz_Win32ApiFcn_glEnableClientState
 D$ Sz_Win32ApiFcn_glEnd
 D$ Sz_Win32ApiFcn_glEndList
 D$ Sz_Win32ApiFcn_glEvalCoord1d
 D$ Sz_Win32ApiFcn_glEvalCoord1dv
 D$ Sz_Win32ApiFcn_glEvalCoord1f
 D$ Sz_Win32ApiFcn_glEvalCoord1fv
 D$ Sz_Win32ApiFcn_glEvalCoord2d
 D$ Sz_Win32ApiFcn_glEvalCoord2dv
 D$ Sz_Win32ApiFcn_glEvalCoord2f
 D$ Sz_Win32ApiFcn_glEvalCoord2fv
 D$ Sz_Win32ApiFcn_glEvalMesh1
 D$ Sz_Win32ApiFcn_glEvalMesh2
 D$ Sz_Win32ApiFcn_glEvalPoint1
 D$ Sz_Win32ApiFcn_glEvalPoint2
 D$ Sz_Win32ApiFcn_glFeedbackBuffer
 D$ Sz_Win32ApiFcn_glFinish
 D$ Sz_Win32ApiFcn_glFlush
 D$ Sz_Win32ApiFcn_glFogf
 D$ Sz_Win32ApiFcn_glFogfv
 D$ Sz_Win32ApiFcn_glFogi
 D$ Sz_Win32ApiFcn_glFogiv
 D$ Sz_Win32ApiFcn_glFrontFace
 D$ Sz_Win32ApiFcn_glFrustum
 D$ Sz_Win32ApiFcn_glGenLists
 D$ Sz_Win32ApiFcn_glGenTextures
 D$ Sz_Win32ApiFcn_glGetBooleanv
 D$ Sz_Win32ApiFcn_glGetClipPlane
 D$ Sz_Win32ApiFcn_glGetDoublev
 D$ Sz_Win32ApiFcn_glGetError
 D$ Sz_Win32ApiFcn_glGetFloatv
 D$ Sz_Win32ApiFcn_glGetIntegerv
 D$ Sz_Win32ApiFcn_glGetLightfv
 D$ Sz_Win32ApiFcn_glGetLightiv
 D$ Sz_Win32ApiFcn_glGetMapdv
 D$ Sz_Win32ApiFcn_glGetMapfv
 D$ Sz_Win32ApiFcn_glGetMapiv
 D$ Sz_Win32ApiFcn_glGetMaterialfv
 D$ Sz_Win32ApiFcn_glGetMaterialiv
 D$ Sz_Win32ApiFcn_glGetPixelMapfv
 D$ Sz_Win32ApiFcn_glGetPixelMapuiv
 D$ Sz_Win32ApiFcn_glGetPixelMapusv
 D$ Sz_Win32ApiFcn_glGetPointerv
 D$ Sz_Win32ApiFcn_glGetPolygonStipple
 D$ Sz_Win32ApiFcn_glGetString
 D$ Sz_Win32ApiFcn_glGetTexEnvfv
 D$ Sz_Win32ApiFcn_glGetTexEnviv
 D$ Sz_Win32ApiFcn_glGetTexGendv
 D$ Sz_Win32ApiFcn_glGetTexGenfv
 D$ Sz_Win32ApiFcn_glGetTexGeniv
 D$ Sz_Win32ApiFcn_glGetTexImage
 D$ Sz_Win32ApiFcn_glGetTexLevelParameterfv
 D$ Sz_Win32ApiFcn_glGetTexLevelParameteriv
 D$ Sz_Win32ApiFcn_glGetTexParameterfv
 D$ Sz_Win32ApiFcn_glGetTexParameteriv
 D$ Sz_Win32ApiFcn_glHint
 D$ Sz_Win32ApiFcn_glIndexd
 D$ Sz_Win32ApiFcn_glIndexdv
 D$ Sz_Win32ApiFcn_glIndexf
 D$ Sz_Win32ApiFcn_glIndexfv
 D$ Sz_Win32ApiFcn_glIndexi
 D$ Sz_Win32ApiFcn_glIndexiv
 D$ Sz_Win32ApiFcn_glIndexMask
 D$ Sz_Win32ApiFcn_glIndexPointer
 D$ Sz_Win32ApiFcn_glIndexs
 D$ Sz_Win32ApiFcn_glIndexsv
 D$ Sz_Win32ApiFcn_glIndexub
 D$ Sz_Win32ApiFcn_glIndexubv
 D$ Sz_Win32ApiFcn_glInitNames
 D$ Sz_Win32ApiFcn_glInterleavedArrays
 D$ Sz_Win32ApiFcn_glIsEnabled
 D$ Sz_Win32ApiFcn_glIsList
 D$ Sz_Win32ApiFcn_glIsTexture
 D$ Sz_Win32ApiFcn_glLightf
 D$ Sz_Win32ApiFcn_glLightfv
 D$ Sz_Win32ApiFcn_glLighti
 D$ Sz_Win32ApiFcn_glLightiv
 D$ Sz_Win32ApiFcn_glLightModelf
 D$ Sz_Win32ApiFcn_glLightModelfv
 D$ Sz_Win32ApiFcn_glLightModeli
 D$ Sz_Win32ApiFcn_glLightModeliv
 D$ Sz_Win32ApiFcn_glLineStipple
 D$ Sz_Win32ApiFcn_glLineWidth
 D$ Sz_Win32ApiFcn_glListBase
 D$ Sz_Win32ApiFcn_glLoadIdentity
 D$ Sz_Win32ApiFcn_glLoadMatrixd
 D$ Sz_Win32ApiFcn_glLoadMatrixf
 D$ Sz_Win32ApiFcn_glLoadName
 D$ Sz_Win32ApiFcn_glLogicOp
 D$ Sz_Win32ApiFcn_glMap1d
 D$ Sz_Win32ApiFcn_glMap1f
 D$ Sz_Win32ApiFcn_glMap2d
 D$ Sz_Win32ApiFcn_glMap2f
 D$ Sz_Win32ApiFcn_glMapGrid1d
 D$ Sz_Win32ApiFcn_glMapGrid1f
 D$ Sz_Win32ApiFcn_glMapGrid2d
 D$ Sz_Win32ApiFcn_glMapGrid2f
 D$ Sz_Win32ApiFcn_glMaterialf
 D$ Sz_Win32ApiFcn_glMaterialfv
 D$ Sz_Win32ApiFcn_glMateriali
 D$ Sz_Win32ApiFcn_glMaterialiv
 D$ Sz_Win32ApiFcn_glMatrixMode
 D$ Sz_Win32ApiFcn_GlmfBeginGlsBlock
 D$ Sz_Win32ApiFcn_GlmfCloseMetaFile
 D$ Sz_Win32ApiFcn_GlmfEndGlsBlock
 D$ Sz_Win32ApiFcn_GlmfEndPlayback
 D$ Sz_Win32ApiFcn_GlmfInitPlayback
 D$ Sz_Win32ApiFcn_GlmfPlayGlsRecord
 D$ Sz_Win32ApiFcn_glMultMatrixd
 D$ Sz_Win32ApiFcn_glMultMatrixf
 D$ Sz_Win32ApiFcn_glNewList
 D$ Sz_Win32ApiFcn_glNormal3b
 D$ Sz_Win32ApiFcn_glNormal3bv
 D$ Sz_Win32ApiFcn_glNormal3d
 D$ Sz_Win32ApiFcn_glNormal3dv
 D$ Sz_Win32ApiFcn_glNormal3f
 D$ Sz_Win32ApiFcn_glNormal3fv
 D$ Sz_Win32ApiFcn_glNormal3i
 D$ Sz_Win32ApiFcn_glNormal3iv
 D$ Sz_Win32ApiFcn_glNormal3s
 D$ Sz_Win32ApiFcn_glNormal3sv
 D$ Sz_Win32ApiFcn_glNormalPointer
 D$ Sz_Win32ApiFcn_GlobalAddAtomA
 D$ Sz_Win32ApiFcn_GlobalAlloc
 D$ Sz_Win32ApiFcn_GlobalCompact
 D$ Sz_Win32ApiFcn_GlobalDeleteAtom
 D$ Sz_Win32ApiFcn_GlobalFindAtomA
 D$ Sz_Win32ApiFcn_GlobalFix
 D$ Sz_Win32ApiFcn_GlobalFlags
 D$ Sz_Win32ApiFcn_GlobalFree
 D$ Sz_Win32ApiFcn_GlobalGetAtomNameA
 D$ Sz_Win32ApiFcn_GlobalHandle
 D$ Sz_Win32ApiFcn_GlobalLock
 D$ Sz_Win32ApiFcn_GlobalMemoryStatus
 D$ Sz_Win32ApiFcn_GlobalMemoryStatusVlm
 D$ Sz_Win32ApiFcn_GlobalMutexClear
 D$ Sz_Win32ApiFcn_GlobalMutexRequest
 D$ Sz_Win32ApiFcn_GlobalReAlloc
 D$ Sz_Win32ApiFcn_GlobalSize
 D$ Sz_Win32ApiFcn_GlobalUnfix
 D$ Sz_Win32ApiFcn_GlobalUnlock
 D$ Sz_Win32ApiFcn_GlobalUnWire
 D$ Sz_Win32ApiFcn_GlobalWire
 D$ Sz_Win32ApiFcn_glOrtho
 D$ Sz_Win32ApiFcn_glPassThrough
 D$ Sz_Win32ApiFcn_glPixelMapfv
 D$ Sz_Win32ApiFcn_glPixelMapuiv
 D$ Sz_Win32ApiFcn_glPixelMapusv
 D$ Sz_Win32ApiFcn_glPixelStoref
 D$ Sz_Win32ApiFcn_glPixelStorei
 D$ Sz_Win32ApiFcn_glPixelTransferf
 D$ Sz_Win32ApiFcn_glPixelTransferi
 D$ Sz_Win32ApiFcn_glPixelZoom
 D$ Sz_Win32ApiFcn_glPointSize
 D$ Sz_Win32ApiFcn_glPolygonMode
 D$ Sz_Win32ApiFcn_glPolygonOffset
 D$ Sz_Win32ApiFcn_glPolygonStipple
 D$ Sz_Win32ApiFcn_glPopAttrib
 D$ Sz_Win32ApiFcn_glPopClientAttrib
 D$ Sz_Win32ApiFcn_glPopMatrix
 D$ Sz_Win32ApiFcn_glPopName
 D$ Sz_Win32ApiFcn_glPrioritizeTextures
 D$ Sz_Win32ApiFcn_glPushAttrib
 D$ Sz_Win32ApiFcn_glPushClientAttrib
 D$ Sz_Win32ApiFcn_glPushMatrix
 D$ Sz_Win32ApiFcn_glPushName
 D$ Sz_Win32ApiFcn_glRasterPos2d
 D$ Sz_Win32ApiFcn_glRasterPos2dv
 D$ Sz_Win32ApiFcn_glRasterPos2f
 D$ Sz_Win32ApiFcn_glRasterPos2fv
 D$ Sz_Win32ApiFcn_glRasterPos2i
 D$ Sz_Win32ApiFcn_glRasterPos2iv
 D$ Sz_Win32ApiFcn_glRasterPos2s
 D$ Sz_Win32ApiFcn_glRasterPos2sv
 D$ Sz_Win32ApiFcn_glRasterPos3d
 D$ Sz_Win32ApiFcn_glRasterPos3dv
 D$ Sz_Win32ApiFcn_glRasterPos3f
 D$ Sz_Win32ApiFcn_glRasterPos3fv
 D$ Sz_Win32ApiFcn_glRasterPos3i
 D$ Sz_Win32ApiFcn_glRasterPos3iv
 D$ Sz_Win32ApiFcn_glRasterPos3s
 D$ Sz_Win32ApiFcn_glRasterPos3sv
 D$ Sz_Win32ApiFcn_glRasterPos4d
 D$ Sz_Win32ApiFcn_glRasterPos4dv
 D$ Sz_Win32ApiFcn_glRasterPos4f
 D$ Sz_Win32ApiFcn_glRasterPos4fv
 D$ Sz_Win32ApiFcn_glRasterPos4i
 D$ Sz_Win32ApiFcn_glRasterPos4iv
 D$ Sz_Win32ApiFcn_glRasterPos4s
 D$ Sz_Win32ApiFcn_glRasterPos4sv
 D$ Sz_Win32ApiFcn_glReadBuffer
 D$ Sz_Win32ApiFcn_glReadPixels
 D$ Sz_Win32ApiFcn_glRectd
 D$ Sz_Win32ApiFcn_glRectdv
 D$ Sz_Win32ApiFcn_glRectf
 D$ Sz_Win32ApiFcn_glRectfv
 D$ Sz_Win32ApiFcn_glRecti
 D$ Sz_Win32ApiFcn_glRectiv
 D$ Sz_Win32ApiFcn_glRects
 D$ Sz_Win32ApiFcn_glRectsv
 D$ Sz_Win32ApiFcn_glRenderMode
 D$ Sz_Win32ApiFcn_glRotated
 D$ Sz_Win32ApiFcn_glRotatef
 D$ Sz_Win32ApiFcn_glScaled
 D$ Sz_Win32ApiFcn_glScalef
 D$ Sz_Win32ApiFcn_glScissor
 D$ Sz_Win32ApiFcn_glSelectBuffer
 D$ Sz_Win32ApiFcn_glShadeModel
 D$ Sz_Win32ApiFcn_glStencilFunc
 D$ Sz_Win32ApiFcn_glStencilMask
 D$ Sz_Win32ApiFcn_glStencilOp
 D$ Sz_Win32ApiFcn_glTexCoord1d
 D$ Sz_Win32ApiFcn_glTexCoord1dv
 D$ Sz_Win32ApiFcn_glTexCoord1f
 D$ Sz_Win32ApiFcn_glTexCoord1fv
 D$ Sz_Win32ApiFcn_glTexCoord1i
 D$ Sz_Win32ApiFcn_glTexCoord1iv
 D$ Sz_Win32ApiFcn_glTexCoord1s
 D$ Sz_Win32ApiFcn_glTexCoord1sv
 D$ Sz_Win32ApiFcn_glTexCoord2d
 D$ Sz_Win32ApiFcn_glTexCoord2dv
 D$ Sz_Win32ApiFcn_glTexCoord2f
 D$ Sz_Win32ApiFcn_glTexCoord2fv
 D$ Sz_Win32ApiFcn_glTexCoord2i
 D$ Sz_Win32ApiFcn_glTexCoord2iv
 D$ Sz_Win32ApiFcn_glTexCoord2s
 D$ Sz_Win32ApiFcn_glTexCoord2sv
 D$ Sz_Win32ApiFcn_glTexCoord3d
 D$ Sz_Win32ApiFcn_glTexCoord3dv
 D$ Sz_Win32ApiFcn_glTexCoord3f
 D$ Sz_Win32ApiFcn_glTexCoord3fv
 D$ Sz_Win32ApiFcn_glTexCoord3i
 D$ Sz_Win32ApiFcn_glTexCoord3iv
 D$ Sz_Win32ApiFcn_glTexCoord3s
 D$ Sz_Win32ApiFcn_glTexCoord3sv
 D$ Sz_Win32ApiFcn_glTexCoord4d
 D$ Sz_Win32ApiFcn_glTexCoord4dv
 D$ Sz_Win32ApiFcn_glTexCoord4f
 D$ Sz_Win32ApiFcn_glTexCoord4fv
 D$ Sz_Win32ApiFcn_glTexCoord4i
 D$ Sz_Win32ApiFcn_glTexCoord4iv
 D$ Sz_Win32ApiFcn_glTexCoord4s
 D$ Sz_Win32ApiFcn_glTexCoord4sv
 D$ Sz_Win32ApiFcn_glTexCoordPointer
 D$ Sz_Win32ApiFcn_glTexEnvf
 D$ Sz_Win32ApiFcn_glTexEnvfv
 D$ Sz_Win32ApiFcn_glTexEnvi
 D$ Sz_Win32ApiFcn_glTexEnviv
 D$ Sz_Win32ApiFcn_glTexGend
 D$ Sz_Win32ApiFcn_glTexGendv
 D$ Sz_Win32ApiFcn_glTexGenf
 D$ Sz_Win32ApiFcn_glTexGenfv
 D$ Sz_Win32ApiFcn_glTexGeni
 D$ Sz_Win32ApiFcn_glTexGeniv
 D$ Sz_Win32ApiFcn_glTexImage1D
 D$ Sz_Win32ApiFcn_glTexImage2D
 D$ Sz_Win32ApiFcn_glTexParameterf
 D$ Sz_Win32ApiFcn_glTexParameterfv
 D$ Sz_Win32ApiFcn_glTexParameteri
 D$ Sz_Win32ApiFcn_glTexParameteriv
 D$ Sz_Win32ApiFcn_glTexSubImage1D
 D$ Sz_Win32ApiFcn_glTexSubImage2D
 D$ Sz_Win32ApiFcn_glTranslated
 D$ Sz_Win32ApiFcn_glTranslatef
 D$ Sz_Win32ApiFcn_gluBeginCurve
 D$ Sz_Win32ApiFcn_gluBeginPolygon
 D$ Sz_Win32ApiFcn_gluBeginSurface
 D$ Sz_Win32ApiFcn_gluBeginTrim
 D$ Sz_Win32ApiFcn_gluBuild1DMipmaps
 D$ Sz_Win32ApiFcn_gluBuild2DMipmaps
 D$ Sz_Win32ApiFcn_gluCylinder
 D$ Sz_Win32ApiFcn_gluDeleteNurbsRenderer
 D$ Sz_Win32ApiFcn_gluDeleteQuadric
 D$ Sz_Win32ApiFcn_gluDeleteTess
 D$ Sz_Win32ApiFcn_gluDisk
 D$ Sz_Win32ApiFcn_gluEndCurve
 D$ Sz_Win32ApiFcn_gluEndPolygon
 D$ Sz_Win32ApiFcn_gluEndSurface
 D$ Sz_Win32ApiFcn_gluEndTrim
 D$ Sz_Win32ApiFcn_gluErrorString
 D$ Sz_Win32ApiFcn_gluErrorUnicodeStringEXT
 D$ Sz_Win32ApiFcn_gluGetNurbsProperty
 D$ Sz_Win32ApiFcn_gluGetString
 D$ Sz_Win32ApiFcn_gluGetTessProperty
 D$ Sz_Win32ApiFcn_gluLoadSamplingMatrices
 D$ Sz_Win32ApiFcn_gluLookAt
 D$ Sz_Win32ApiFcn_gluNewNurbsRenderer
 D$ Sz_Win32ApiFcn_gluNewQuadric
 D$ Sz_Win32ApiFcn_gluNewTess
 D$ Sz_Win32ApiFcn_gluNextContour
 D$ Sz_Win32ApiFcn_gluNurbsCallback
 D$ Sz_Win32ApiFcn_gluNurbsCurve
 D$ Sz_Win32ApiFcn_gluNurbsProperty
 D$ Sz_Win32ApiFcn_gluNurbsSurface
 D$ Sz_Win32ApiFcn_gluOrtho2D
 D$ Sz_Win32ApiFcn_gluPartialDisk
 D$ Sz_Win32ApiFcn_gluPerspective
 D$ Sz_Win32ApiFcn_gluPickMatrix
 D$ Sz_Win32ApiFcn_gluProject
 D$ Sz_Win32ApiFcn_gluPwlCurve
 D$ Sz_Win32ApiFcn_gluQuadricCallback
 D$ Sz_Win32ApiFcn_gluQuadricDrawStyle
 D$ Sz_Win32ApiFcn_gluQuadricNormals
 D$ Sz_Win32ApiFcn_gluQuadricOrientation
 D$ Sz_Win32ApiFcn_gluQuadricTexture
 D$ Sz_Win32ApiFcn_gluScaleImage
 D$ Sz_Win32ApiFcn_gluSphere
 D$ Sz_Win32ApiFcn_gluTessBeginContour
 D$ Sz_Win32ApiFcn_gluTessBeginPolygon
 D$ Sz_Win32ApiFcn_gluTessCallback
 D$ Sz_Win32ApiFcn_gluTessEndContour
 D$ Sz_Win32ApiFcn_gluTessEndPolygon
 D$ Sz_Win32ApiFcn_gluTessNormal
 D$ Sz_Win32ApiFcn_gluTessProperty
 D$ Sz_Win32ApiFcn_gluTessVertex
 D$ Sz_Win32ApiFcn_gluUnProject
 D$ Sz_Win32ApiFcn_glVertex2d
 D$ Sz_Win32ApiFcn_glVertex2dv
 D$ Sz_Win32ApiFcn_glVertex2f
 D$ Sz_Win32ApiFcn_glVertex2fv
 D$ Sz_Win32ApiFcn_glVertex2i
 D$ Sz_Win32ApiFcn_glVertex2iv
 D$ Sz_Win32ApiFcn_glVertex2s
 D$ Sz_Win32ApiFcn_glVertex2sv
 D$ Sz_Win32ApiFcn_glVertex3d
 D$ Sz_Win32ApiFcn_glVertex3dv
 D$ Sz_Win32ApiFcn_glVertex3f
 D$ Sz_Win32ApiFcn_glVertex3fv
 D$ Sz_Win32ApiFcn_glVertex3i
 D$ Sz_Win32ApiFcn_glVertex3iv
 D$ Sz_Win32ApiFcn_glVertex3s
 D$ Sz_Win32ApiFcn_glVertex3sv
 D$ Sz_Win32ApiFcn_glVertex4d
 D$ Sz_Win32ApiFcn_glVertex4dv
 D$ Sz_Win32ApiFcn_glVertex4f
 D$ Sz_Win32ApiFcn_glVertex4fv
 D$ Sz_Win32ApiFcn_glVertex4i
 D$ Sz_Win32ApiFcn_glVertex4iv
 D$ Sz_Win32ApiFcn_glVertex4s
 D$ Sz_Win32ApiFcn_glVertex4sv
 D$ Sz_Win32ApiFcn_glVertexPointer
 D$ Sz_Win32ApiFcn_glViewport
 D$ Sz_Win32ApiFcn_GopherCreateLocatorA
 D$ Sz_Win32ApiFcn_GopherFindFirstFileA
 D$ Sz_Win32ApiFcn_GopherGetAttributeA
 D$ Sz_Win32ApiFcn_GopherGetLocatorTypeA
 D$ Sz_Win32ApiFcn_GopherOpenFileA
 D$ Sz_Win32ApiFcn_GrabStaticEntries
 D$ Sz_Win32ApiFcn_GradientFill
 D$ Sz_Win32ApiFcn_GrayStringA
 D$ Sz_Win32ApiFcn_HACCEL_UserFree
 D$ Sz_Win32ApiFcn_HACCEL_UserMarshal
 D$ Sz_Win32ApiFcn_HACCEL_UserSize
 D$ Sz_Win32ApiFcn_HACCEL_UserUnmarshal
 D$ Sz_Win32ApiFcn_HashData
 D$ Sz_Win32ApiFcn_HBITMAP_UserFree
 D$ Sz_Win32ApiFcn_HBITMAP_UserMarshal
 D$ Sz_Win32ApiFcn_HBITMAP_UserSize
 D$ Sz_Win32ApiFcn_HBITMAP_UserUnmarshal
 D$ Sz_Win32ApiFcn_HBRUSH_UserFree
 D$ Sz_Win32ApiFcn_HBRUSH_UserMarshal
 D$ Sz_Win32ApiFcn_HBRUSH_UserSize
 D$ Sz_Win32ApiFcn_HBRUSH_UserUnmarshal
 D$ Sz_Win32ApiFcn_Heap32First
 D$ Sz_Win32ApiFcn_Heap32ListFirst
 D$ Sz_Win32ApiFcn_Heap32ListNext
 D$ Sz_Win32ApiFcn_Heap32Next
 D$ Sz_Win32ApiFcn_HeapAlloc
 D$ Sz_Win32ApiFcn_HeapCompact
 D$ Sz_Win32ApiFcn_HeapCreate
 D$ Sz_Win32ApiFcn_HeapDestroy
 D$ Sz_Win32ApiFcn_HeapExtend
 D$ Sz_Win32ApiFcn_HeapFree
 D$ Sz_Win32ApiFcn_HeapLock
 D$ Sz_Win32ApiFcn_HeapReAlloc
 D$ Sz_Win32ApiFcn_HeapSize
 D$ Sz_Win32ApiFcn_HeapSummary
 D$ Sz_Win32ApiFcn_HeapUnlock
 D$ Sz_Win32ApiFcn_HeapUsage
 D$ Sz_Win32ApiFcn_HeapValidate
 D$ Sz_Win32ApiFcn_HeapVidMemAllocAligned
 D$ Sz_Win32ApiFcn_HeapWalk
 D$ Sz_Win32ApiFcn_HENHMETAFILE_UserFree
 D$ Sz_Win32ApiFcn_HENHMETAFILE_UserMarshal
 D$ Sz_Win32ApiFcn_HENHMETAFILE_UserSize
 D$ Sz_Win32ApiFcn_HENHMETAFILE_UserUnmarshal
 D$ Sz_Win32ApiFcn_HexFromBin
 D$ Sz_Win32ApiFcn_HGLOBAL_UserFree
 D$ Sz_Win32ApiFcn_HGLOBAL_UserMarshal
 D$ Sz_Win32ApiFcn_HGLOBAL_UserSize
 D$ Sz_Win32ApiFcn_HGLOBAL_UserUnmarshal
 D$ Sz_Win32ApiFcn_HideCaret
 D$ Sz_Win32ApiFcn_HiliteMenuItem
 D$ Sz_Win32ApiFcn_HitTestPenData
 D$ Sz_Win32ApiFcn_HkOleRegisterObject
 D$ Sz_Win32ApiFcn_HlinkClone
 D$ Sz_Win32ApiFcn_HlinkCreateBrowseContext
 D$ Sz_Win32ApiFcn_HlinkCreateExtensionServices
 D$ Sz_Win32ApiFcn_HlinkCreateFromData
 D$ Sz_Win32ApiFcn_HlinkCreateFromMoniker
 D$ Sz_Win32ApiFcn_HlinkCreateFromString
 D$ Sz_Win32ApiFcn_HlinkCreateShortcut
 D$ Sz_Win32ApiFcn_HlinkCreateShortcutFromMoniker
 D$ Sz_Win32ApiFcn_HlinkCreateShortcutFromString
 D$ Sz_Win32ApiFcn_HlinkGetSpecialReference
 D$ Sz_Win32ApiFcn_HlinkGetValueFromParams
 D$ Sz_Win32ApiFcn_HlinkGoBack
 D$ Sz_Win32ApiFcn_HlinkGoForward
 D$ Sz_Win32ApiFcn_HlinkIsShortcut
 D$ Sz_Win32ApiFcn_HlinkNavigate
 D$ Sz_Win32ApiFcn_HlinkNavigateMoniker
 D$ Sz_Win32ApiFcn_HlinkNavigateString
 D$ Sz_Win32ApiFcn_HlinkNavigateToStringReference
 D$ Sz_Win32ApiFcn_HlinkOnNavigate
 D$ Sz_Win32ApiFcn_HlinkOnRenameDocument
 D$ Sz_Win32ApiFcn_HlinkParseDisplayName
 D$ Sz_Win32ApiFcn_HlinkPreprocessMoniker
 D$ Sz_Win32ApiFcn_HlinkQueryCreateFromData
 D$ Sz_Win32ApiFcn_HlinkResolveMonikerForData
 D$ Sz_Win32ApiFcn_HlinkResolveShortcut
 D$ Sz_Win32ApiFcn_HlinkResolveShortcutToMoniker
 D$ Sz_Win32ApiFcn_HlinkResolveShortcutToString
 D$ Sz_Win32ApiFcn_HlinkResolveStringForData
 D$ Sz_Win32ApiFcn_HlinkSetSpecialReference
 D$ Sz_Win32ApiFcn_HlinkSimpleNavigateToMoniker
 D$ Sz_Win32ApiFcn_HlinkSimpleNavigateToString
 D$ Sz_Win32ApiFcn_HlinkTranslateURL
 D$ Sz_Win32ApiFcn_HlinkUpdateStackItem
 D$ Sz_Win32ApiFcn_HMENU_UserFree
 D$ Sz_Win32ApiFcn_HMENU_UserMarshal
 D$ Sz_Win32ApiFcn_HMENU_UserSize
 D$ Sz_Win32ApiFcn_HMENU_UserUnmarshal
 D$ Sz_Win32ApiFcn_HMETAFILE_UserFree
 D$ Sz_Win32ApiFcn_HMETAFILE_UserMarshal
 D$ Sz_Win32ApiFcn_HMETAFILE_UserSize
 D$ Sz_Win32ApiFcn_HMETAFILE_UserUnmarshal
 D$ Sz_Win32ApiFcn_HMETAFILEPICT_UserFree
 D$ Sz_Win32ApiFcn_HMETAFILEPICT_UserMarshal
 D$ Sz_Win32ApiFcn_HMETAFILEPICT_UserSize
 D$ Sz_Win32ApiFcn_HMETAFILEPICT_UserUnmarshal
 D$ Sz_Win32ApiFcn_HogMachine
 D$ Sz_Win32ApiFcn_HPALETTE_UserFree
 D$ Sz_Win32ApiFcn_HPALETTE_UserMarshal
 D$ Sz_Win32ApiFcn_HPALETTE_UserSize
 D$ Sz_Win32ApiFcn_HPALETTE_UserUnmarshal
 D$ Sz_Win32ApiFcn_HrAddColumns
 D$ Sz_Win32ApiFcn_HrAddColumnsEx
 D$ Sz_Win32ApiFcn_HrAllocAdviseSink
 D$ Sz_Win32ApiFcn_HrComposeEID
 D$ Sz_Win32ApiFcn_HrComposeMsgID
 D$ Sz_Win32ApiFcn_HrDecomposeEID
 D$ Sz_Win32ApiFcn_HrDecomposeMsgID
 D$ Sz_Win32ApiFcn_HrDispatchNotifications
 D$ Sz_Win32ApiFcn_HrEntryIDFromSz
 D$ Sz_Win32ApiFcn_HrGetOneProp
 D$ Sz_Win32ApiFcn_HrIStorageFromStream
 D$ Sz_Win32ApiFcn_HrQueryAllRows
 D$ Sz_Win32ApiFcn_HrSetOneProp
 D$ Sz_Win32ApiFcn_HrSzFromEntryID
 D$ Sz_Win32ApiFcn_HrThisThreadAdviseSink
 D$ Sz_Win32ApiFcn_HrValidateIPMSubtree
 D$ Sz_Win32ApiFcn_HrValidateParameters
 D$ Sz_Win32ApiFcn_htonl
 D$ Sz_Win32ApiFcn_htons
 D$ Sz_Win32ApiFcn_HttpAddRequestHeadersA
 D$ Sz_Win32ApiFcn_HttpEndRequestA
 D$ Sz_Win32ApiFcn_HttpOpenRequestA
 D$ Sz_Win32ApiFcn_HttpQueryInfoA
 D$ Sz_Win32ApiFcn_HttpSendRequestA
 D$ Sz_Win32ApiFcn_HttpSendRequestExA
 D$ Sz_Win32ApiFcn_HuftBuild
 D$ Sz_Win32ApiFcn_HWND_UserFree
 D$ Sz_Win32ApiFcn_HWND_UserMarshal
 D$ Sz_Win32ApiFcn_HWND_UserSize
 D$ Sz_Win32ApiFcn_HWND_UserUnmarshal
 D$ Sz_Win32ApiFcn_I_BrowserDebugCall
 D$ Sz_Win32ApiFcn_I_BrowserDebugTrace
 D$ Sz_Win32ApiFcn_I_BrowserQueryEmulatedDomains
 D$ Sz_Win32ApiFcn_I_BrowserQueryOtherDomains
 D$ Sz_Win32ApiFcn_I_BrowserQueryStatistics
 D$ Sz_Win32ApiFcn_I_BrowserResetNetlogonState
 D$ Sz_Win32ApiFcn_I_BrowserResetStatistics
 D$ Sz_Win32ApiFcn_I_BrowserServerEnum
 D$ Sz_Win32ApiFcn_I_BrowserSetNetlogonState
 D$ Sz_Win32ApiFcn_I_CryptAllocTls
 D$ Sz_Win32ApiFcn_I_CryptDetachTls
 D$ Sz_Win32ApiFcn_I_CryptGetOssGlobal
 D$ Sz_Win32ApiFcn_I_CryptGetTls
 D$ Sz_Win32ApiFcn_I_CryptInstallOssGlobal
 D$ Sz_Win32ApiFcn_I_CryptSetTls
 D$ Sz_Win32ApiFcn_I_GetDefaultEntrySyntax
 D$ Sz_Win32ApiFcn_I_MprSaveConn
 D$ Sz_Win32ApiFcn_I_NetAccountDeltas
 D$ Sz_Win32ApiFcn_I_NetAccountSync
 D$ Sz_Win32ApiFcn_I_NetDatabaseDeltas
 D$ Sz_Win32ApiFcn_I_NetDatabaseRedo
 D$ Sz_Win32ApiFcn_I_NetDatabaseSync
 D$ Sz_Win32ApiFcn_I_NetDatabaseSync2
 D$ Sz_Win32ApiFcn_I_NetDfsCreateExitPoint
 D$ Sz_Win32ApiFcn_I_NetDfsCreateLocalPartition
 D$ Sz_Win32ApiFcn_I_NetDfsDeleteExitPoint
 D$ Sz_Win32ApiFcn_I_NetDfsDeleteLocalPartition
 D$ Sz_Win32ApiFcn_I_NetDfsFixLocalVolume
 D$ Sz_Win32ApiFcn_I_NetDfsGetFtServers
 D$ Sz_Win32ApiFcn_I_NetDfsGetVersion
 D$ Sz_Win32ApiFcn_I_NetDfsIsThisADomainName
 D$ Sz_Win32ApiFcn_I_NetDfsModifyPrefix
 D$ Sz_Win32ApiFcn_I_NetDfsSetLocalVolumeState
 D$ Sz_Win32ApiFcn_I_NetDfsSetServerInfo
 D$ Sz_Win32ApiFcn_I_NetGetDCList
 D$ Sz_Win32ApiFcn_I_NetListCanonicalize
 D$ Sz_Win32ApiFcn_I_NetListTraverse
 D$ Sz_Win32ApiFcn_I_NetlogonComputeClientDigest
 D$ Sz_Win32ApiFcn_I_NetlogonComputeServerDigest
 D$ Sz_Win32ApiFcn_I_NetLogonControl
 D$ Sz_Win32ApiFcn_I_NetLogonControl2
 D$ Sz_Win32ApiFcn_I_NetLogonGetDomainInfo
 D$ Sz_Win32ApiFcn_I_NetlogonGetTrustRid
 D$ Sz_Win32ApiFcn_I_NetLogonSamLogoff
 D$ Sz_Win32ApiFcn_I_NetLogonSamLogon
 D$ Sz_Win32ApiFcn_I_NetLogonUasLogoff
 D$ Sz_Win32ApiFcn_I_NetLogonUasLogon
 D$ Sz_Win32ApiFcn_I_NetNameCanonicalize
 D$ Sz_Win32ApiFcn_I_NetNameCompare
 D$ Sz_Win32ApiFcn_I_NetNameValidate
 D$ Sz_Win32ApiFcn_I_NetPathCanonicalize
 D$ Sz_Win32ApiFcn_I_NetPathCompare
 D$ Sz_Win32ApiFcn_I_NetPathType
 D$ Sz_Win32ApiFcn_I_NetServerAuthenticate
 D$ Sz_Win32ApiFcn_I_NetServerAuthenticate2
 D$ Sz_Win32ApiFcn_I_NetServerAuthenticate3
 D$ Sz_Win32ApiFcn_I_NetServerPasswordSet
 D$ Sz_Win32ApiFcn_I_NetServerPasswordSet2
 D$ Sz_Win32ApiFcn_I_NetServerReqChallenge
 D$ Sz_Win32ApiFcn_I_NetServerSetServiceBits
 D$ Sz_Win32ApiFcn_I_NetServerSetServiceBitsEx
 D$ Sz_Win32ApiFcn_I_RpcAbortAsyncCall
 D$ Sz_Win32ApiFcn_I_RpcAllocate
 D$ Sz_Win32ApiFcn_I_RpcAsyncAbortCall
 D$ Sz_Win32ApiFcn_I_RpcAsyncSendReceive
 D$ Sz_Win32ApiFcn_I_RpcAsyncSetHandle
 D$ Sz_Win32ApiFcn_I_RpcBindingCopy
 D$ Sz_Win32ApiFcn_I_RpcBindingInqDynamicEndpointA
 D$ Sz_Win32ApiFcn_I_RpcBindingInqTransportType
 D$ Sz_Win32ApiFcn_I_RpcBindingIsClientLocal
 D$ Sz_Win32ApiFcn_I_RpcBindingSetAsync
 D$ Sz_Win32ApiFcn_I_RpcClearMutex
 D$ Sz_Win32ApiFcn_I_RpcConnectionInqSockBuffSize
 D$ Sz_Win32ApiFcn_I_RpcConnectionSetSockBuffSize
 D$ Sz_Win32ApiFcn_I_RpcDeleteMutex
 D$ Sz_Win32ApiFcn_I_RpcFree
 D$ Sz_Win32ApiFcn_I_RpcFreeBuffer
 D$ Sz_Win32ApiFcn_I_RpcFreePipeBuffer
 D$ Sz_Win32ApiFcn_I_RpcGetAssociationContext
 D$ Sz_Win32ApiFcn_I_RpcGetBuffer
 D$ Sz_Win32ApiFcn_I_RpcGetCurrentCallHandle
 D$ Sz_Win32ApiFcn_I_RpcGetServerContextList
 D$ Sz_Win32ApiFcn_I_RpcGetThreadWindowHandle
 D$ Sz_Win32ApiFcn_I_RpcIfInqTransferSyntaxes
 D$ Sz_Win32ApiFcn_I_RpcMapWin32Status
 D$ Sz_Win32ApiFcn_I_RpcMonitorAssociation
 D$ Sz_Win32ApiFcn_I_RpcNsBindingSetEntryNameA
 D$ Sz_Win32ApiFcn_I_RpcNsGetBuffer
 D$ Sz_Win32ApiFcn_I_RpcNsRaiseException
 D$ Sz_Win32ApiFcn_I_RpcNsSendReceive
 D$ Sz_Win32ApiFcn_I_RpcParseSecurity
 D$ Sz_Win32ApiFcn_I_RpcPauseExecution
 D$ Sz_Win32ApiFcn_I_RpcReallocPipeBuffer
 D$ Sz_Win32ApiFcn_I_RpcReBindBuffer
 D$ Sz_Win32ApiFcn_I_RpcReceive
 D$ Sz_Win32ApiFcn_I_RpcRequestMutex
 D$ Sz_Win32ApiFcn_I_RpcSend
 D$ Sz_Win32ApiFcn_I_RpcSendReceive
 D$ Sz_Win32ApiFcn_I_RpcServerAllocateIpPort
 D$ Sz_Win32ApiFcn_I_RpcServerInqTransportType
 D$ Sz_Win32ApiFcn_I_RpcServerRegisterForwardFunction
 D$ Sz_Win32ApiFcn_I_RpcServerStartListening
 D$ Sz_Win32ApiFcn_I_RpcServerStopListening
 D$ Sz_Win32ApiFcn_I_RpcSetAsyncHandle
 D$ Sz_Win32ApiFcn_I_RpcSetServerContextList
 D$ Sz_Win32ApiFcn_I_RpcSetWMsgEndpoint
 D$ Sz_Win32ApiFcn_I_RpcSsDontSerializeContext
 D$ Sz_Win32ApiFcn_I_RpcStopMonitorAssociation
 D$ Sz_Win32ApiFcn_I_RpcTransConnectionAllocatePacket
 D$ Sz_Win32ApiFcn_I_RpcTransConnectionFreePacket
 D$ Sz_Win32ApiFcn_I_RpcTransConnectionReallocPacket
 D$ Sz_Win32ApiFcn_I_RpcTransDatagramAllocate
 D$ Sz_Win32ApiFcn_I_RpcTransDatagramAllocate2
 D$ Sz_Win32ApiFcn_I_RpcTransDatagramFree
 D$ Sz_Win32ApiFcn_I_RpcTransGetReadEvent
 D$ Sz_Win32ApiFcn_I_RpcTransGetWriteEvent
 D$ Sz_Win32ApiFcn_I_RpcTransIoCancelled
 D$ Sz_Win32ApiFcn_I_RpcTransPingServer
 D$ Sz_Win32ApiFcn_I_RpcTransProtectThread
 D$ Sz_Win32ApiFcn_I_RpcTransServerAllocatePacket
 D$ Sz_Win32ApiFcn_I_RpcTransServerFreePacket
 D$ Sz_Win32ApiFcn_I_RpcTransServerNewConnection
 D$ Sz_Win32ApiFcn_I_RpcTransServerReallocPacket
 D$ Sz_Win32ApiFcn_I_RpcTransUnprotectThread
 D$ Sz_Win32ApiFcn_I_RpcWindowProc
 D$ Sz_Win32ApiFcn_I_ScSetServiceBitsA
 D$ Sz_Win32ApiFcn_I_UuidCreate
 D$ Sz_Win32ApiFcn_ICClose
 D$ Sz_Win32ApiFcn_ICCompressorChoose
 D$ Sz_Win32ApiFcn_ICCompressorFree
 D$ Sz_Win32ApiFcn_ICGetDisplayFormat
 D$ Sz_Win32ApiFcn_ICGetInfo
 D$ Sz_Win32ApiFcn_ICImageCompress
 D$ Sz_Win32ApiFcn_ICImageDecompress
 D$ Sz_Win32ApiFcn_ICInfo
 D$ Sz_Win32ApiFcn_ICInstall
 D$ Sz_Win32ApiFcn_ICLocate
 D$ Sz_Win32ApiFcn_ICMThunk32
 D$ Sz_Win32ApiFcn_ICOpen
 D$ Sz_Win32ApiFcn_ICOpenFunction
 D$ Sz_Win32ApiFcn_icosahedron
 D$ Sz_Win32ApiFcn_ICRemove
 D$ Sz_Win32ApiFcn_ICSendMessage
 D$ Sz_Win32ApiFcn_ICSeqCompressFrame
 D$ Sz_Win32ApiFcn_ICSeqCompressFrameEnd
 D$ Sz_Win32ApiFcn_ICSeqCompressFrameStart
 D$ Sz_Win32ApiFcn_identifymat3
 D$ Sz_Win32ApiFcn_IF_CALLBACK_FN
 D$ Sz_Win32ApiFcn_IIDFromString
 D$ Sz_Win32ApiFcn_ImageAddCertificate
 D$ Sz_Win32ApiFcn_ImageDirectoryEntryToData
 D$ Sz_Win32ApiFcn_ImageEnumerateCertificates
 D$ Sz_Win32ApiFcn_ImageGetCertificateData
 D$ Sz_Win32ApiFcn_ImageGetCertificateHeader
 D$ Sz_Win32ApiFcn_ImageGetDigestStream
 D$ Sz_Win32ApiFcn_ImagehlpApiVersion
 D$ Sz_Win32ApiFcn_ImagehlpApiVersionEx
 D$ Sz_Win32ApiFcn_ImageList_Add
 D$ Sz_Win32ApiFcn_ImageList_AddIcon
 D$ Sz_Win32ApiFcn_ImageList_AddMasked
 D$ Sz_Win32ApiFcn_ImageList_BeginDrag
 D$ Sz_Win32ApiFcn_ImageList_Copy
 D$ Sz_Win32ApiFcn_ImageList_Create
 D$ Sz_Win32ApiFcn_ImageList_Destroy
 D$ Sz_Win32ApiFcn_ImageList_DragEnter
 D$ Sz_Win32ApiFcn_ImageList_DragLeave
 D$ Sz_Win32ApiFcn_ImageList_DragMove
 D$ Sz_Win32ApiFcn_ImageList_DragShowNolock
 D$ Sz_Win32ApiFcn_ImageList_Draw
 D$ Sz_Win32ApiFcn_ImageList_DrawEx
 D$ Sz_Win32ApiFcn_ImageList_DrawIndirect
 D$ Sz_Win32ApiFcn_ImageList_Duplicate
 D$ Sz_Win32ApiFcn_ImageList_EndDrag
 D$ Sz_Win32ApiFcn_ImageList_GetBkColor
 D$ Sz_Win32ApiFcn_ImageList_GetDragImage
 D$ Sz_Win32ApiFcn_ImageList_GetIcon
 D$ Sz_Win32ApiFcn_ImageList_GetIconSize
 D$ Sz_Win32ApiFcn_ImageList_GetImageCount
 D$ Sz_Win32ApiFcn_ImageList_GetImageInfo
 D$ Sz_Win32ApiFcn_ImageList_GetImageRect
 D$ Sz_Win32ApiFcn_ImageList_LoadImageA
 D$ Sz_Win32ApiFcn_ImageList_Merge
 D$ Sz_Win32ApiFcn_ImageList_Read
 D$ Sz_Win32ApiFcn_ImageList_Remove
 D$ Sz_Win32ApiFcn_ImageList_Replace
 D$ Sz_Win32ApiFcn_ImageList_ReplaceIcon
 D$ Sz_Win32ApiFcn_ImageList_SetBkColor
 D$ Sz_Win32ApiFcn_ImageList_SetDragCursorImage
 D$ Sz_Win32ApiFcn_ImageList_SetFilter
 D$ Sz_Win32ApiFcn_ImageList_SetIconSize
 D$ Sz_Win32ApiFcn_ImageList_SetImageCount
 D$ Sz_Win32ApiFcn_ImageList_SetOverlayImage
 D$ Sz_Win32ApiFcn_ImageList_Write
 D$ Sz_Win32ApiFcn_ImageLoad
 D$ Sz_Win32ApiFcn_ImageNtHeader
 D$ Sz_Win32ApiFcn_ImageRemoveCertificate
 D$ Sz_Win32ApiFcn_ImageRvaToSection
 D$ Sz_Win32ApiFcn_ImageRvaToVa
 D$ Sz_Win32ApiFcn_ImageUnload
 D$ Sz_Win32ApiFcn_ImmAssociateContext
 D$ Sz_Win32ApiFcn_ImmAssociateContextEx
 D$ Sz_Win32ApiFcn_ImmConfigureIMEA
 D$ Sz_Win32ApiFcn_ImmCreateContext
 D$ Sz_Win32ApiFcn_ImmCreateIMCC
 D$ Sz_Win32ApiFcn_ImmCreateSoftKeyboard
 D$ Sz_Win32ApiFcn_ImmDestroyContext
 D$ Sz_Win32ApiFcn_ImmDestroyIMCC
 D$ Sz_Win32ApiFcn_ImmDestroySoftKeyboard
 D$ Sz_Win32ApiFcn_ImmDisableIME
 D$ Sz_Win32ApiFcn_ImmEnumRegisterWordA
 D$ Sz_Win32ApiFcn_ImmEscapeA
 D$ Sz_Win32ApiFcn_ImmGenerateMessage
 D$ Sz_Win32ApiFcn_ImmGetCandidateListA
 D$ Sz_Win32ApiFcn_ImmGetCandidateListCountA
 D$ Sz_Win32ApiFcn_ImmGetCandidateWindow
 D$ Sz_Win32ApiFcn_ImmGetCompositionFontA
 D$ Sz_Win32ApiFcn_ImmGetCompositionStringA
 D$ Sz_Win32ApiFcn_ImmGetCompositionWindow
 D$ Sz_Win32ApiFcn_ImmGetContext
 D$ Sz_Win32ApiFcn_ImmGetConversionListA
 D$ Sz_Win32ApiFcn_ImmGetConversionStatus
 D$ Sz_Win32ApiFcn_ImmGetDefaultIMEWnd
 D$ Sz_Win32ApiFcn_ImmGetDescriptionA
 D$ Sz_Win32ApiFcn_ImmGetGuideLineA
 D$ Sz_Win32ApiFcn_ImmGetHotKey
 D$ Sz_Win32ApiFcn_ImmGetIMCCLockCount
 D$ Sz_Win32ApiFcn_ImmGetIMCCSize
 D$ Sz_Win32ApiFcn_ImmGetIMCLockCount
 D$ Sz_Win32ApiFcn_ImmGetIMEFileNameA
 D$ Sz_Win32ApiFcn_ImmGetImeMenuItemsA
 D$ Sz_Win32ApiFcn_ImmGetOpenStatus
 D$ Sz_Win32ApiFcn_ImmGetProperty
 D$ Sz_Win32ApiFcn_ImmGetRegisterWordStyleA
 D$ Sz_Win32ApiFcn_ImmGetStatusWindowPos
 D$ Sz_Win32ApiFcn_ImmGetVirtualKey
 D$ Sz_Win32ApiFcn_ImmInstallIMEA
 D$ Sz_Win32ApiFcn_ImmIsIME
 D$ Sz_Win32ApiFcn_ImmIsUIMessageA
 D$ Sz_Win32ApiFcn_ImmLockIMC
 D$ Sz_Win32ApiFcn_ImmLockIMCC
 D$ Sz_Win32ApiFcn_ImmNotifyIME
 D$ Sz_Win32ApiFcn_ImmRegisterWordA
 D$ Sz_Win32ApiFcn_ImmReleaseContext
 D$ Sz_Win32ApiFcn_ImmRequestMessageA
 D$ Sz_Win32ApiFcn_ImmReSizeIMCC
 D$ Sz_Win32ApiFcn_ImmSetCandidateWindow
 D$ Sz_Win32ApiFcn_ImmSetCompositionFontA
 D$ Sz_Win32ApiFcn_ImmSetCompositionStringA
 D$ Sz_Win32ApiFcn_ImmSetCompositionWindow
 D$ Sz_Win32ApiFcn_ImmSetConversionStatus
 D$ Sz_Win32ApiFcn_ImmSetHotKey
 D$ Sz_Win32ApiFcn_ImmSetOpenStatus
 D$ Sz_Win32ApiFcn_ImmSetStatusWindowPos
 D$ Sz_Win32ApiFcn_ImmShowSoftKeyboard
 D$ Sz_Win32ApiFcn_ImmSimulateHotKey
 D$ Sz_Win32ApiFcn_ImmUnlockIMC
 D$ Sz_Win32ApiFcn_ImmUnlockIMCC
 D$ Sz_Win32ApiFcn_ImmUnregisterWordA
 D$ Sz_Win32ApiFcn_ImpersonateDdeClientWindow
 D$ Sz_Win32ApiFcn_ImpersonateLoggedOnUser
 D$ Sz_Win32ApiFcn_ImpersonateNamedPipeClient
 D$ Sz_Win32ApiFcn_ImpersonateSelf
 D$ Sz_Win32ApiFcn_IMPGetIMEA
 D$ Sz_Win32ApiFcn_ImportNtmsDatabase
 D$ Sz_Win32ApiFcn_IMPQueryIMEA
 D$ Sz_Win32ApiFcn_IMPSetIMEA
 D$ Sz_Win32ApiFcn_IncrementUrlCacheHeaderData
 D$ Sz_Win32ApiFcn_inet_addr
 D$ Sz_Win32ApiFcn_inet_network
 D$ Sz_Win32ApiFcn_inet_ntoa
 D$ Sz_Win32ApiFcn_InetIsOffline
 D$ Sz_Win32ApiFcn_InfIsFromOemLocation
 D$ Sz_Win32ApiFcn_InflateBlock
 D$ Sz_Win32ApiFcn_InflateCodes
 D$ Sz_Win32ApiFcn_InflateDynamic
 D$ Sz_Win32ApiFcn_InflateFixed
 D$ Sz_Win32ApiFcn_InflateRect
 D$ Sz_Win32ApiFcn_InflateStored
 D$ Sz_Win32ApiFcn_InitAtomTable
 D$ Sz_Win32ApiFcn_InitCommonControls
 D$ Sz_Win32ApiFcn_InitCommonControlsEx
 D$ Sz_Win32ApiFcn_initdodec
 D$ Sz_Win32ApiFcn_InitFixed
 D$ Sz_Win32ApiFcn_InitFolder
 D$ Sz_Win32ApiFcn_InitializeAcl
 D$ Sz_Win32ApiFcn_InitializeCriticalSection
 D$ Sz_Win32ApiFcn_InitializeCriticalSectionAndSpinCount
 D$ Sz_Win32ApiFcn_InitializeDll
 D$ Sz_Win32ApiFcn_InitializeFlatSB
 D$ Sz_Win32ApiFcn_InitializePrintMonitor
 D$ Sz_Win32ApiFcn_InitializePrintProvidor
 D$ Sz_Win32ApiFcn_InitializeSecurityDescriptor
 D$ Sz_Win32ApiFcn_InitializeSid
 D$ Sz_Win32ApiFcn_InitiateSystemShutdownA
 D$ Sz_Win32ApiFcn_InitRealScreenSave
 D$ Sz_Win32ApiFcn_InjectNtmsCleaner
 D$ Sz_Win32ApiFcn_InjectNtmsMedia
 D$ Sz_Win32ApiFcn_InSendMessage
 D$ Sz_Win32ApiFcn_InSendMessageEx
 D$ Sz_Win32ApiFcn_InsertMenuA
 D$ Sz_Win32ApiFcn_InsertMenuItemA
 D$ Sz_Win32ApiFcn_InsertPenData
 D$ Sz_Win32ApiFcn_InsertPenDataPoints
 D$ Sz_Win32ApiFcn_InsertPenDataStroke
 D$ Sz_Win32ApiFcn_InstallColorProfileA
 D$ Sz_Win32ApiFcn_InstallFilterHook
 D$ Sz_Win32ApiFcn_InstallHinfSectionA
 D$ Sz_Win32ApiFcn_InstallRecognizer
 D$ Sz_Win32ApiFcn_InstallStop
 D$ Sz_Win32ApiFcn_InterlockedCompareExchange
 D$ Sz_Win32ApiFcn_InterlockedDecrement
 D$ Sz_Win32ApiFcn_InterlockedExchange
 D$ Sz_Win32ApiFcn_InterlockedExchangeAdd
 D$ Sz_Win32ApiFcn_InterlockedIncrement
 D$ Sz_Win32ApiFcn_Internal_Literal
 D$ Sz_Win32ApiFcn_Internal_Match
 D$ Sz_Win32ApiFcn_InternalExtractIconListA
 D$ Sz_Win32ApiFcn_InternetAttemptConnect
 D$ Sz_Win32ApiFcn_InternetAutodial
 D$ Sz_Win32ApiFcn_InternetAutodialCallback
 D$ Sz_Win32ApiFcn_InternetAutodialHangup
 D$ Sz_Win32ApiFcn_InternetCanonicalizeUrlA
 D$ Sz_Win32ApiFcn_InternetCheckConnectionA
 D$ Sz_Win32ApiFcn_InternetCloseHandle
 D$ Sz_Win32ApiFcn_InternetCombineUrlA
 D$ Sz_Win32ApiFcn_InternetConfirmZoneCrossing
 D$ Sz_Win32ApiFcn_InternetConnectA
 D$ Sz_Win32ApiFcn_InternetCrackUrlA
 D$ Sz_Win32ApiFcn_InternetCreateUrlA
 D$ Sz_Win32ApiFcn_InternetDebugGetLocalTime
 D$ Sz_Win32ApiFcn_InternetDial
 D$ Sz_Win32ApiFcn_InternetErrorDlg
 D$ Sz_Win32ApiFcn_InternetFindNextFileA
 D$ Sz_Win32ApiFcn_InternetGetCertByURL
 D$ Sz_Win32ApiFcn_InternetGetConnectedState
 D$ Sz_Win32ApiFcn_InternetGetCookieA
 D$ Sz_Win32ApiFcn_InternetGetLastResponseInfoA
 D$ Sz_Win32ApiFcn_InternetGoOnline
 D$ Sz_Win32ApiFcn_InternetHangUp
 D$ Sz_Win32ApiFcn_InternetLockRequestFile
 D$ Sz_Win32ApiFcn_InternetOpenA
 D$ Sz_Win32ApiFcn_InternetOpenUrlA
 D$ Sz_Win32ApiFcn_InternetQueryDataAvailable
 D$ Sz_Win32ApiFcn_InternetQueryOptionA
 D$ Sz_Win32ApiFcn_InternetReadFile
 D$ Sz_Win32ApiFcn_InternetReadFileExA
 D$ Sz_Win32ApiFcn_InternetSetCookieA
 D$ Sz_Win32ApiFcn_InternetSetDialState
 D$ Sz_Win32ApiFcn_InternetSetFilePointer
 D$ Sz_Win32ApiFcn_InternetSetOptionA
 D$ Sz_Win32ApiFcn_InternetSetOptionExA
 D$ Sz_Win32ApiFcn_InternetSetStatusCallback
 D$ Sz_Win32ApiFcn_InternetShowSecurityInfoByURL
 D$ Sz_Win32ApiFcn_InternetTimeFromSystemTime
 D$ Sz_Win32ApiFcn_InternetTimeToSystemTime
 D$ Sz_Win32ApiFcn_InternetUnlockRequestFile
 D$ Sz_Win32ApiFcn_InternetWriteFile
 D$ Sz_Win32ApiFcn_InternetWriteFileExA
 D$ Sz_Win32ApiFcn_IntersectClipRect
 D$ Sz_Win32ApiFcn_IntersectRect
 D$ Sz_Win32ApiFcn_IntlStrEqWorkerA
 D$ Sz_Win32ApiFcn_IntroDialogProc
 D$ Sz_Win32ApiFcn_InvalidateConsoleDIBits
 D$ Sz_Win32ApiFcn_InvalidateRect
 D$ Sz_Win32ApiFcn_InvalidateRgn
 D$ Sz_Win32ApiFcn_InventoryNtmsLibrary
 D$ Sz_Win32ApiFcn_InvertRect
 D$ Sz_Win32ApiFcn_InvertRgn
 D$ Sz_Win32ApiFcn_ioctlsocket
 D$ Sz_Win32ApiFcn_IpxAdjustIoCompletionParams
 D$ Sz_Win32ApiFcn_IpxCreateAdapterConfigurationPort
 D$ Sz_Win32ApiFcn_IpxDeleteAdapterConfigurationPort
 D$ Sz_Win32ApiFcn_IpxGetOverlappedResult
 D$ Sz_Win32ApiFcn_IpxGetQueuedAdapterConfigurationStatus
 D$ Sz_Win32ApiFcn_IpxGetQueuedCompletionStatus
 D$ Sz_Win32ApiFcn_IpxPostQueuedCompletionStatus
 D$ Sz_Win32ApiFcn_IpxRecvPacket
 D$ Sz_Win32ApiFcn_IpxSendPacket
 D$ Sz_Win32ApiFcn_IpxWanCreateAdapterConfigurationPort
 D$ Sz_Win32ApiFcn_IpxWanQueryInactivityTimer
 D$ Sz_Win32ApiFcn_IpxWanSetAdapterConfiguration
 D$ Sz_Win32ApiFcn_IsAccelerator
 D$ Sz_Win32ApiFcn_IsAsyncMoniker
 D$ Sz_Win32ApiFcn_IsBadBoundedStringPtr
 D$ Sz_Win32ApiFcn_IsBadCodePtr
 D$ Sz_Win32ApiFcn_IsBadHugeReadPtr
 D$ Sz_Win32ApiFcn_IsBadHugeWritePtr
 D$ Sz_Win32ApiFcn_IsBadReadPtr
 D$ Sz_Win32ApiFcn_IsBadStringPtrA
 D$ Sz_Win32ApiFcn_IsBadWritePtr
 D$ Sz_Win32ApiFcn_IsCharAlphaA
 D$ Sz_Win32ApiFcn_IsCharAlphaNumericA
 D$ Sz_Win32ApiFcn_IsCharLowerA
 D$ Sz_Win32ApiFcn_IsCharUpperA
 D$ Sz_Win32ApiFcn_IsChicago
 D$ Sz_Win32ApiFcn_IsChild
 D$ Sz_Win32ApiFcn_IsClipboardFormatAvailable
 D$ Sz_Win32ApiFcn_IsColorProfileTagPresent
 D$ Sz_Win32ApiFcn_IsColorProfileValid
 D$ Sz_Win32ApiFcn_IsDBCSLeadByte
 D$ Sz_Win32ApiFcn_IsDBCSLeadByteEx
 D$ Sz_Win32ApiFcn_IsDebuggerPresent
 D$ Sz_Win32ApiFcn_IsDialogMessageA
 D$ Sz_Win32ApiFcn_IsDlgButtonChecked
 D$ Sz_Win32ApiFcn_IsEqualGUID
 D$ Sz_Win32ApiFcn_IsHostInProxyBypassList
 D$ Sz_Win32ApiFcn_IsIconic
 D$ Sz_Win32ApiFcn_IsLoggingEnabledA
 D$ Sz_Win32ApiFcn_IsMenu
 D$ Sz_Win32ApiFcn_IsPenEvent
 D$ Sz_Win32ApiFcn_IsPixelFormatValid
 D$ Sz_Win32ApiFcn_IsProcessorFeaturePresent
 D$ Sz_Win32ApiFcn_IsRectEmpty
 D$ Sz_Win32ApiFcn_IsTextUnicode
 D$ Sz_Win32ApiFcn_IsTokenRestricted
 D$ Sz_Win32ApiFcn_IsUserAdmin
 D$ Sz_Win32ApiFcn_IsValidAcl
 D$ Sz_Win32ApiFcn_IsValidCodePage
 D$ Sz_Win32ApiFcn_IsValidIid
 D$ Sz_Win32ApiFcn_IsValidInterface
 D$ Sz_Win32ApiFcn_IsValidLocale
 D$ Sz_Win32ApiFcn_IsValidPtrIn
 D$ Sz_Win32ApiFcn_IsValidPtrOut
 D$ Sz_Win32ApiFcn_IsValidSecurityDescriptor
 D$ Sz_Win32ApiFcn_IsValidSid
 D$ Sz_Win32ApiFcn_IsValidURL
 D$ Sz_Win32ApiFcn_IsWindow
 D$ Sz_Win32ApiFcn_IsWindowEnabled
 D$ Sz_Win32ApiFcn_IsWindowUnicode
 D$ Sz_Win32ApiFcn_IsWindowVisible
 D$ Sz_Win32ApiFcn_IsZoomed
 D$ Sz_Win32ApiFcn_IUnknown_AddRef_Proxy
 D$ Sz_Win32ApiFcn_IUnknown_QueryInterface_Proxy
 D$ Sz_Win32ApiFcn_IUnknown_Release_Proxy
 D$ Sz_Win32ApiFcn_joy32Message
 D$ Sz_Win32ApiFcn_joyConfigChanged
 D$ Sz_Win32ApiFcn_joyGetDevCapsA
 D$ Sz_Win32ApiFcn_joyGetNumDevs
 D$ Sz_Win32ApiFcn_joyGetPos
 D$ Sz_Win32ApiFcn_joyGetPosEx
 D$ Sz_Win32ApiFcn_joyGetThreshold
 D$ Sz_Win32ApiFcn_joyReleaseCapture
 D$ Sz_Win32ApiFcn_joySetCapture
 D$ Sz_Win32ApiFcn_joySetThreshold
 D$ Sz_Win32ApiFcn_K32Thk1632Epilog
 D$ Sz_Win32ApiFcn_K32Thk1632Prolog
 D$ Sz_Win32ApiFcn_keybd_event
 D$ Sz_Win32ApiFcn_KeyDown
 D$ Sz_Win32ApiFcn_KillSystemTimer
 D$ Sz_Win32ApiFcn_KillTimer
 D$ Sz_Win32ApiFcn_LateAllocateSurfaceMem
 D$ Sz_Win32ApiFcn_LaunchWizard
 D$ Sz_Win32ApiFcn_LBItemFromPt
 D$ Sz_Win32ApiFcn_LCMapStringA
 D$ Sz_Win32ApiFcn_LdapDllInit
 D$ Sz_Win32ApiFcn_LeaveCriticalSection
 D$ Sz_Win32ApiFcn_length3
 D$ Sz_Win32ApiFcn_LHashValOfNameSysA
 D$ Sz_Win32ApiFcn_LibMain
 D$ Sz_Win32ApiFcn_lineAccept
 D$ Sz_Win32ApiFcn_lineAddProviderA
 D$ Sz_Win32ApiFcn_lineAddToConference
 D$ Sz_Win32ApiFcn_lineAgentSpecific
 D$ Sz_Win32ApiFcn_lineAnswer
 D$ Sz_Win32ApiFcn_lineBlindTransferA
 D$ Sz_Win32ApiFcn_lineClose
 D$ Sz_Win32ApiFcn_lineCompleteCall
 D$ Sz_Win32ApiFcn_lineCompleteTransfer
 D$ Sz_Win32ApiFcn_lineConfigDialogA
 D$ Sz_Win32ApiFcn_lineConfigDialogEditA
 D$ Sz_Win32ApiFcn_lineConfigProvider
 D$ Sz_Win32ApiFcn_LineDDA
 D$ Sz_Win32ApiFcn_lineDeallocateCall
 D$ Sz_Win32ApiFcn_lineDevSpecific
 D$ Sz_Win32ApiFcn_lineDevSpecificFeature
 D$ Sz_Win32ApiFcn_lineDialA
 D$ Sz_Win32ApiFcn_lineDrop
 D$ Sz_Win32ApiFcn_lineForwardA
 D$ Sz_Win32ApiFcn_lineGatherDigitsA
 D$ Sz_Win32ApiFcn_lineGenerateDigitsA
 D$ Sz_Win32ApiFcn_lineGenerateTone
 D$ Sz_Win32ApiFcn_lineGetAddressCapsA
 D$ Sz_Win32ApiFcn_lineGetAddressIDA
 D$ Sz_Win32ApiFcn_lineGetAddressStatusA
 D$ Sz_Win32ApiFcn_lineGetAgentActivityListA
 D$ Sz_Win32ApiFcn_lineGetAgentCapsA
 D$ Sz_Win32ApiFcn_lineGetAgentGroupListA
 D$ Sz_Win32ApiFcn_lineGetAgentStatusA
 D$ Sz_Win32ApiFcn_lineGetAppPriorityA
 D$ Sz_Win32ApiFcn_lineGetCallInfoA
 D$ Sz_Win32ApiFcn_lineGetCallStatus
 D$ Sz_Win32ApiFcn_lineGetConfRelatedCalls
 D$ Sz_Win32ApiFcn_lineGetCountryA
 D$ Sz_Win32ApiFcn_lineGetDevCapsA
 D$ Sz_Win32ApiFcn_lineGetDevConfigA
 D$ Sz_Win32ApiFcn_lineGetIconA
 D$ Sz_Win32ApiFcn_lineGetIDA
 D$ Sz_Win32ApiFcn_lineGetLineDevStatusA
 D$ Sz_Win32ApiFcn_lineGetMessage
 D$ Sz_Win32ApiFcn_lineGetNewCalls
 D$ Sz_Win32ApiFcn_lineGetNumRings
 D$ Sz_Win32ApiFcn_lineGetProviderListA
 D$ Sz_Win32ApiFcn_lineGetRequestA
 D$ Sz_Win32ApiFcn_lineGetStatusMessages
 D$ Sz_Win32ApiFcn_lineGetTranslateCapsA
 D$ Sz_Win32ApiFcn_lineHandoffA
 D$ Sz_Win32ApiFcn_lineHold
 D$ Sz_Win32ApiFcn_lineInitialize
 D$ Sz_Win32ApiFcn_lineInitializeExA
 D$ Sz_Win32ApiFcn_lineMakeCallA
 D$ Sz_Win32ApiFcn_lineMonitorDigits
 D$ Sz_Win32ApiFcn_lineMonitorMedia
 D$ Sz_Win32ApiFcn_lineMonitorTones
 D$ Sz_Win32ApiFcn_lineNegotiateAPIVersion
 D$ Sz_Win32ApiFcn_lineNegotiateExtVersion
 D$ Sz_Win32ApiFcn_lineOpenA
 D$ Sz_Win32ApiFcn_lineParkA
 D$ Sz_Win32ApiFcn_linePickupA
 D$ Sz_Win32ApiFcn_linePrepareAddToConferenceA
 D$ Sz_Win32ApiFcn_lineProxyMessage
 D$ Sz_Win32ApiFcn_lineProxyResponse
 D$ Sz_Win32ApiFcn_lineRedirectA
 D$ Sz_Win32ApiFcn_lineRegisterRequestRecipient
 D$ Sz_Win32ApiFcn_lineReleaseUserUserInfo
 D$ Sz_Win32ApiFcn_lineRemoveFromConference
 D$ Sz_Win32ApiFcn_lineRemoveProvider
 D$ Sz_Win32ApiFcn_lineSecureCall
 D$ Sz_Win32ApiFcn_lineSendUserUserInfo
 D$ Sz_Win32ApiFcn_lineSetAgentActivity
 D$ Sz_Win32ApiFcn_lineSetAgentGroup
 D$ Sz_Win32ApiFcn_lineSetAgentState
 D$ Sz_Win32ApiFcn_lineSetAppPriorityA
 D$ Sz_Win32ApiFcn_lineSetAppSpecific
 D$ Sz_Win32ApiFcn_lineSetCallData
 D$ Sz_Win32ApiFcn_lineSetCallParams
 D$ Sz_Win32ApiFcn_lineSetCallPrivilege
 D$ Sz_Win32ApiFcn_lineSetCallQualityOfService
 D$ Sz_Win32ApiFcn_lineSetCallTreatment
 D$ Sz_Win32ApiFcn_lineSetCurrentLocation
 D$ Sz_Win32ApiFcn_lineSetDevConfigA
 D$ Sz_Win32ApiFcn_lineSetLineDevStatus
 D$ Sz_Win32ApiFcn_lineSetMediaControl
 D$ Sz_Win32ApiFcn_lineSetMediaMode
 D$ Sz_Win32ApiFcn_lineSetNumRings
 D$ Sz_Win32ApiFcn_lineSetStatusMessages
 D$ Sz_Win32ApiFcn_lineSetTerminal
 D$ Sz_Win32ApiFcn_lineSetTollListA
 D$ Sz_Win32ApiFcn_lineSetupConferenceA
 D$ Sz_Win32ApiFcn_lineSetupTransferA
 D$ Sz_Win32ApiFcn_lineShutdown
 D$ Sz_Win32ApiFcn_lineSwapHold
 D$ Sz_Win32ApiFcn_LineTo
 D$ Sz_Win32ApiFcn_lineTranslateAddressA
 D$ Sz_Win32ApiFcn_lineTranslateDialogA
 D$ Sz_Win32ApiFcn_lineUncompleteCall
 D$ Sz_Win32ApiFcn_lineUnhold
 D$ Sz_Win32ApiFcn_lineUnparkA
 D$ Sz_Win32ApiFcn_listen
 D$ Sz_Win32ApiFcn_LoadAcceleratorsA
 D$ Sz_Win32ApiFcn_LoadAlterBitmap
 D$ Sz_Win32ApiFcn_LoadBitmapA
 D$ Sz_Win32ApiFcn_LoadCursorA
 D$ Sz_Win32ApiFcn_LoadCursorFromFileA
 D$ Sz_Win32ApiFcn_LoadIconA
 D$ Sz_Win32ApiFcn_LoadIFilter
 D$ Sz_Win32ApiFcn_LoadImageA
 D$ Sz_Win32ApiFcn_LoadKeyboardLayoutA
 D$ Sz_Win32ApiFcn_LoadLibraryA
 D$ Sz_Win32ApiFcn_LoadLibraryExA
 D$ Sz_Win32ApiFcn_LoadMenuA
 D$ Sz_Win32ApiFcn_LoadMenuIndirectA
 D$ Sz_Win32ApiFcn_LoadModule
 D$ Sz_Win32ApiFcn_LoadPerfCounterTextStringsA
 D$ Sz_Win32ApiFcn_LoadPrinterDriver
 D$ Sz_Win32ApiFcn_LoadPwdDLL
 D$ Sz_Win32ApiFcn_LoadRegTypeLib
 D$ Sz_Win32ApiFcn_LoadResource
 D$ Sz_Win32ApiFcn_LoadStringA
 D$ Sz_Win32ApiFcn_LoadTypeLib
 D$ Sz_Win32ApiFcn_LoadTypeLibEx
 D$ Sz_Win32ApiFcn_LoadUrlCacheContent
 D$ Sz_Win32ApiFcn_LocalAlloc
 D$ Sz_Win32ApiFcn_LocalCompact
 D$ Sz_Win32ApiFcn_LocalFileTimeToFileTime
 D$ Sz_Win32ApiFcn_LocalFlags
 D$ Sz_Win32ApiFcn_LocalFree
 D$ Sz_Win32ApiFcn_LocalHandle
 D$ Sz_Win32ApiFcn_LocalLock
 D$ Sz_Win32ApiFcn_LocalReAlloc
 D$ Sz_Win32ApiFcn_LocalShrink
 D$ Sz_Win32ApiFcn_LocalSize
 D$ Sz_Win32ApiFcn_LocalUnlock
 D$ Sz_Win32ApiFcn_LocateCatalogsA
 D$ Sz_Win32ApiFcn_LockFile
 D$ Sz_Win32ApiFcn_LockFileEx
 D$ Sz_Win32ApiFcn_LockResource
 D$ Sz_Win32ApiFcn_LockServiceDatabase
 D$ Sz_Win32ApiFcn_LockWindowUpdate
 D$ Sz_Win32ApiFcn_LockWorkStation
 D$ Sz_Win32ApiFcn_LogErrorA
 D$ Sz_Win32ApiFcn_LogEventA
 D$ Sz_Win32ApiFcn_LoginCabinet
 D$ Sz_Win32ApiFcn_LogonUserA
 D$ Sz_Win32ApiFcn_long_array_from_ndr
 D$ Sz_Win32ApiFcn_long_from_ndr
 D$ Sz_Win32ApiFcn_long_from_ndr_temp
 D$ Sz_Win32ApiFcn_LookupAccountNameA
 D$ Sz_Win32ApiFcn_LookupAccountSidA
 D$ Sz_Win32ApiFcn_LookupIconIdFromDirectory
 D$ Sz_Win32ApiFcn_LookupIconIdFromDirectoryEx
 D$ Sz_Win32ApiFcn_LookupPrivilegeDisplayNameA
 D$ Sz_Win32ApiFcn_LookupPrivilegeNameA
 D$ Sz_Win32ApiFcn_LookupPrivilegeValueA
 D$ Sz_Win32ApiFcn_LookupSecurityDescriptorPartsA
 D$ Sz_Win32ApiFcn_LookUpStringInTable
 D$ Sz_Win32ApiFcn_LPropCompareProp
 D$ Sz_Win32ApiFcn_LPSAFEARRAY_Marshal
 D$ Sz_Win32ApiFcn_LPSAFEARRAY_Size
 D$ Sz_Win32ApiFcn_LPSAFEARRAY_Unmarshal
 D$ Sz_Win32ApiFcn_LPSAFEARRAY_UserFree
 D$ Sz_Win32ApiFcn_LPSAFEARRAY_UserMarshal
 D$ Sz_Win32ApiFcn_LPSAFEARRAY_UserSize
 D$ Sz_Win32ApiFcn_LPSAFEARRAY_UserUnmarshal
 D$ Sz_Win32ApiFcn_LPtoDP
 D$ Sz_Win32ApiFcn_LpValFindProp
 D$ Sz_Win32ApiFcn_LresultFromObject
 D$ Sz_Win32ApiFcn_LsaAddAccountRights
 D$ Sz_Win32ApiFcn_LsaAddPrivilegesToAccount
 D$ Sz_Win32ApiFcn_LsaClearAuditLog
 D$ Sz_Win32ApiFcn_LsaClose
 D$ Sz_Win32ApiFcn_LsaCreateAccount
 D$ Sz_Win32ApiFcn_LsaCreateSecret
 D$ Sz_Win32ApiFcn_LsaCreateTrustedDomain
 D$ Sz_Win32ApiFcn_LsaCreateTrustedDomainEx
 D$ Sz_Win32ApiFcn_LsaDelete
 D$ Sz_Win32ApiFcn_LsaDeleteTrustedDomain
 D$ Sz_Win32ApiFcn_LsaEnumerateAccountRights
 D$ Sz_Win32ApiFcn_LsaEnumerateAccounts
 D$ Sz_Win32ApiFcn_LsaEnumerateAccountsWithUserRight
 D$ Sz_Win32ApiFcn_LsaEnumeratePrivileges
 D$ Sz_Win32ApiFcn_LsaEnumeratePrivilegesOfAccount
 D$ Sz_Win32ApiFcn_LsaEnumerateTrustedDomains
 D$ Sz_Win32ApiFcn_LsaEnumerateTrustedDomainsEx
 D$ Sz_Win32ApiFcn_LsaFreeMemory
 D$ Sz_Win32ApiFcn_LsaGetQuotasForAccount
 D$ Sz_Win32ApiFcn_LsaGetSystemAccessAccount
 D$ Sz_Win32ApiFcn_LsaGetUserName
 D$ Sz_Win32ApiFcn_LsaICLookupNames
 D$ Sz_Win32ApiFcn_LsaICLookupSids
 D$ Sz_Win32ApiFcn_LsaIGetTrustedDomainAuthInfoBlobs
 D$ Sz_Win32ApiFcn_LsaISetTrustedDomainAuthInfoBlobs
 D$ Sz_Win32ApiFcn_LsaLookupNames
 D$ Sz_Win32ApiFcn_LsaLookupPrivilegeDisplayName
 D$ Sz_Win32ApiFcn_LsaLookupPrivilegeName
 D$ Sz_Win32ApiFcn_LsaLookupPrivilegeValue
 D$ Sz_Win32ApiFcn_LsaLookupSids
 D$ Sz_Win32ApiFcn_LsaNtStatusToWinError
 D$ Sz_Win32ApiFcn_LsaOpenAccount
 D$ Sz_Win32ApiFcn_LsaOpenPolicy
 D$ Sz_Win32ApiFcn_LsaOpenSecret
 D$ Sz_Win32ApiFcn_LsaOpenTrustedDomain
 D$ Sz_Win32ApiFcn_LsaQueryDomainInformationPolicy
 D$ Sz_Win32ApiFcn_LsaQueryInformationPolicy
 D$ Sz_Win32ApiFcn_LsaQueryInfoTrustedDomain
 D$ Sz_Win32ApiFcn_LsaQueryLocalInformationPolicy
 D$ Sz_Win32ApiFcn_LsaQuerySecret
 D$ Sz_Win32ApiFcn_LsaQuerySecurityObject
 D$ Sz_Win32ApiFcn_LsaQueryTrustedDomainInfo
 D$ Sz_Win32ApiFcn_LsaQueryTrustedDomainInfoByName
 D$ Sz_Win32ApiFcn_LsaRemoveAccountRights
 D$ Sz_Win32ApiFcn_LsaRemovePrivilegesFromAccount
 D$ Sz_Win32ApiFcn_LsaRetrievePrivateData
 D$ Sz_Win32ApiFcn_LsaSetDomainInformationPolicy
 D$ Sz_Win32ApiFcn_LsaSetInformationPolicy
 D$ Sz_Win32ApiFcn_LsaSetInformationTrustedDomain
 D$ Sz_Win32ApiFcn_LsaSetLocalInformationPolicy
 D$ Sz_Win32ApiFcn_LsaSetQuotasForAccount
 D$ Sz_Win32ApiFcn_LsaSetSecret
 D$ Sz_Win32ApiFcn_LsaSetSecurityObject
 D$ Sz_Win32ApiFcn_LsaSetSystemAccessAccount
 D$ Sz_Win32ApiFcn_LsaSetTrustedDomainInfoByName
 D$ Sz_Win32ApiFcn_LsaSetTrustedDomainInformation
 D$ Sz_Win32ApiFcn_LsaStorePrivateData
 D$ Sz_Win32ApiFcn_LSEnumProviders
 D$ Sz_Win32ApiFcn_LSFreeHandle
 D$ Sz_Win32ApiFcn_LSGetMessage
 D$ Sz_Win32ApiFcn_LSInstall
 D$ Sz_Win32ApiFcn_LSLicenseUnitsGet
 D$ Sz_Win32ApiFcn_LSLicenseUnitsSet
 D$ Sz_Win32ApiFcn_LSQuery
 D$ Sz_Win32ApiFcn_LSRelease
 D$ Sz_Win32ApiFcn_LSRequest
 D$ Sz_Win32ApiFcn_lstrcatA
 D$ Sz_Win32ApiFcn_lstrcmpA
 D$ Sz_Win32ApiFcn_lstrcmpiA
 D$ Sz_Win32ApiFcn_lstrcpyA
 D$ Sz_Win32ApiFcn_lstrcpynA
 D$ Sz_Win32ApiFcn_lstrlenA
 D$ Sz_Win32ApiFcn_LSUpdate
 D$ Sz_Win32ApiFcn_LZClose
 D$ Sz_Win32ApiFcn_LZCopy
 D$ Sz_Win32ApiFcn_LZDone
 D$ Sz_Win32ApiFcn_LZInit
 D$ Sz_Win32ApiFcn_LZOpenFileA
 D$ Sz_Win32ApiFcn_LZRead
 D$ Sz_Win32ApiFcn_LZSeek
 D$ Sz_Win32ApiFcn_LZStart
 D$ Sz_Win32ApiFcn_m_popmatrix
 D$ Sz_Win32ApiFcn_m_pushmatrix
 D$ Sz_Win32ApiFcn_m_scale
 D$ Sz_Win32ApiFcn_m_translate
 D$ Sz_Win32ApiFcn_m_xformpt
 D$ Sz_Win32ApiFcn_m_xformptonly
 D$ Sz_Win32ApiFcn_MakeAbsoluteSD
 D$ Sz_Win32ApiFcn_MakeDragList
 D$ Sz_Win32ApiFcn_makeModelPtr
 D$ Sz_Win32ApiFcn_MakeSelfRelativeSD
 D$ Sz_Win32ApiFcn_MakeSureDirectoryPathExists
 D$ Sz_Win32ApiFcn_ManageGroups
 D$ Sz_Win32ApiFcn_ManageSources
 D$ Sz_Win32ApiFcn_ManageTests
 D$ Sz_Win32ApiFcn_MapAndLoad
 D$ Sz_Win32ApiFcn_MapDebugInformation
 D$ Sz_Win32ApiFcn_MapDialogRect
 D$ Sz_Win32ApiFcn_MapFileAndCheckSumA
 D$ Sz_Win32ApiFcn_MapGenericMask
 D$ Sz_Win32ApiFcn_MAPIAdminProfiles
 D$ Sz_Win32ApiFcn_MAPIAllocateBuffer
 D$ Sz_Win32ApiFcn_MAPIAllocateMore
 D$ Sz_Win32ApiFcn_MAPIDeinitIdle
 D$ Sz_Win32ApiFcn_MAPIFreeBuffer
 D$ Sz_Win32ApiFcn_MAPIGetDefaultMalloc
 D$ Sz_Win32ApiFcn_MAPIInitialize
 D$ Sz_Win32ApiFcn_MAPIInitIdle
 D$ Sz_Win32ApiFcn_MAPILogonEx
 D$ Sz_Win32ApiFcn_MAPIOpenFormMgr
 D$ Sz_Win32ApiFcn_MAPIOpenLocalFormContainer
 D$ Sz_Win32ApiFcn_MAPIUninitialize
 D$ Sz_Win32ApiFcn_MapLS
 D$ Sz_Win32ApiFcn_MapSL
 D$ Sz_Win32ApiFcn_MapSLFix
 D$ Sz_Win32ApiFcn_MapStorageSCode
 D$ Sz_Win32ApiFcn_MapViewOfFile
 D$ Sz_Win32ApiFcn_MapViewOfFileEx
 D$ Sz_Win32ApiFcn_MapViewOfFileVlm
 D$ Sz_Win32ApiFcn_MapVirtualKeyA
 D$ Sz_Win32ApiFcn_MapVirtualKeyExA
 D$ Sz_Win32ApiFcn_MapWindowPoints
 D$ Sz_Win32ApiFcn_MarkImageAsRunFromSwap
 D$ Sz_Win32ApiFcn_MaskBlt
 D$ Sz_Win32ApiFcn_mci32Message
 D$ Sz_Win32ApiFcn_mciDriverNotify
 D$ Sz_Win32ApiFcn_mciDriverYield
 D$ Sz_Win32ApiFcn_mciExecute
 D$ Sz_Win32ApiFcn_mciFreeCommandResource
 D$ Sz_Win32ApiFcn_mciGetCreatorTask
 D$ Sz_Win32ApiFcn_mciGetDeviceIDA
 D$ Sz_Win32ApiFcn_mciGetDeviceIDFromElementIDA
 D$ Sz_Win32ApiFcn_mciGetDriverData
 D$ Sz_Win32ApiFcn_mciGetErrorStringA
 D$ Sz_Win32ApiFcn_mciGetYieldProc
 D$ Sz_Win32ApiFcn_mciLoadCommandResource
 D$ Sz_Win32ApiFcn_mciSendCommandA
 D$ Sz_Win32ApiFcn_mciSendStringA
 D$ Sz_Win32ApiFcn_mciSetDriverData
 D$ Sz_Win32ApiFcn_mciSetYieldProc
 D$ Sz_Win32ApiFcn_MDICreateDecompressionGlobal
 D$ Sz_Win32ApiFcn_MDIDecompressGlobal
 D$ Sz_Win32ApiFcn_MDIDestroyDecompressionGlobal
 D$ Sz_Win32ApiFcn_MDIResetDecompressionGlobal
 D$ Sz_Win32ApiFcn_memmoveInternal
 D$ Sz_Win32ApiFcn_MemoryInitialize
 D$ Sz_Win32ApiFcn_MenuHelp
 D$ Sz_Win32ApiFcn_MenuItemFromPoint
 D$ Sz_Win32ApiFcn_MesBufferHandleReset
 D$ Sz_Win32ApiFcn_MesDecodeBufferHandleCreate
 D$ Sz_Win32ApiFcn_MesDecodeIncrementalHandleCreate
 D$ Sz_Win32ApiFcn_MesEncodeDynBufferHandleCreate
 D$ Sz_Win32ApiFcn_MesEncodeFixedBufferHandleCreate
 D$ Sz_Win32ApiFcn_MesEncodeIncrementalHandleCreate
 D$ Sz_Win32ApiFcn_MesHandleFree
 D$ Sz_Win32ApiFcn_MesIncrementalHandleReset
 D$ Sz_Win32ApiFcn_MesInqProcEncodingId
 D$ Sz_Win32ApiFcn_MessageBeep
 D$ Sz_Win32ApiFcn_MessageBoxA
 D$ Sz_Win32ApiFcn_MessageBoxExA
 D$ Sz_Win32ApiFcn_MessageBoxIndirectA
 D$ Sz_Win32ApiFcn_MetricScalePenData
 D$ Sz_Win32ApiFcn_mid32Message
 D$ Sz_Win32ApiFcn_midiConnect
 D$ Sz_Win32ApiFcn_midiDisconnect
 D$ Sz_Win32ApiFcn_midiInAddBuffer
 D$ Sz_Win32ApiFcn_midiInClose
 D$ Sz_Win32ApiFcn_midiInGetDevCapsA
 D$ Sz_Win32ApiFcn_midiInGetErrorTextA
 D$ Sz_Win32ApiFcn_midiInGetID
 D$ Sz_Win32ApiFcn_midiInGetNumDevs
 D$ Sz_Win32ApiFcn_midiInMessage
 D$ Sz_Win32ApiFcn_midiInOpen
 D$ Sz_Win32ApiFcn_midiInPrepareHeader
 D$ Sz_Win32ApiFcn_midiInReset
 D$ Sz_Win32ApiFcn_midiInStart
 D$ Sz_Win32ApiFcn_midiInStop
 D$ Sz_Win32ApiFcn_midiInUnprepareHeader
 D$ Sz_Win32ApiFcn_midiOutCacheDrumPatches
 D$ Sz_Win32ApiFcn_midiOutCachePatches
 D$ Sz_Win32ApiFcn_midiOutClose
 D$ Sz_Win32ApiFcn_midiOutGetDevCapsA
 D$ Sz_Win32ApiFcn_midiOutGetErrorTextA
 D$ Sz_Win32ApiFcn_midiOutGetID
 D$ Sz_Win32ApiFcn_midiOutGetNumDevs
 D$ Sz_Win32ApiFcn_midiOutGetVolume
 D$ Sz_Win32ApiFcn_midiOutLongMsg
 D$ Sz_Win32ApiFcn_midiOutMessage
 D$ Sz_Win32ApiFcn_midiOutOpen
 D$ Sz_Win32ApiFcn_midiOutPrepareHeader
 D$ Sz_Win32ApiFcn_midiOutReset
 D$ Sz_Win32ApiFcn_midiOutSetVolume
 D$ Sz_Win32ApiFcn_midiOutShortMsg
 D$ Sz_Win32ApiFcn_midiOutUnprepareHeader
 D$ Sz_Win32ApiFcn_midiStreamClose
 D$ Sz_Win32ApiFcn_midiStreamOpen
 D$ Sz_Win32ApiFcn_midiStreamOut
 D$ Sz_Win32ApiFcn_midiStreamPause
 D$ Sz_Win32ApiFcn_midiStreamPosition
 D$ Sz_Win32ApiFcn_midiStreamProperty
 D$ Sz_Win32ApiFcn_midiStreamRestart
 D$ Sz_Win32ApiFcn_midiStreamStop
 D$ Sz_Win32ApiFcn_midl_allocate
 D$ Sz_Win32ApiFcn_MIDL_user_allocate
 D$ Sz_Win32ApiFcn_MIDL_wchar_strcpy
 D$ Sz_Win32ApiFcn_MIDL_wchar_strlen
 D$ Sz_Win32ApiFcn_MigrateAllDrivers
 D$ Sz_Win32ApiFcn_MigrateMidiUser
 D$ Sz_Win32ApiFcn_MigrateSoundEvents
 D$ Sz_Win32ApiFcn_MigrateWinsockConfiguration
 D$ Sz_Win32ApiFcn_MIMEAssociationDialogA
 D$ Sz_Win32ApiFcn_mixerClose
 D$ Sz_Win32ApiFcn_mixerGetControlDetailsA
 D$ Sz_Win32ApiFcn_mixerGetDevCapsA
 D$ Sz_Win32ApiFcn_mixerGetID
 D$ Sz_Win32ApiFcn_mixerGetLineControlsA
 D$ Sz_Win32ApiFcn_mixerGetLineInfoA
 D$ Sz_Win32ApiFcn_mixerGetNumDevs
 D$ Sz_Win32ApiFcn_mixerMessage
 D$ Sz_Win32ApiFcn_mixerOpen
 D$ Sz_Win32ApiFcn_mixerSetControlDetails
 D$ Sz_Win32ApiFcn_MkParseDisplayName
 D$ Sz_Win32ApiFcn_MkParseDisplayNameEx
 D$ Sz_Win32ApiFcn_MMCFreeNotifyHandle
 D$ Sz_Win32ApiFcn_MMCIsMTNodeValid
 D$ Sz_Win32ApiFcn_MMCPropertyChangeNotify
 D$ Sz_Win32ApiFcn_MMCPropPageCallback
 D$ Sz_Win32ApiFcn_mmDrvInstall
 D$ Sz_Win32ApiFcn_mmGetCurrentTask
 D$ Sz_Win32ApiFcn_mmioAdvance
 D$ Sz_Win32ApiFcn_mmioAscend
 D$ Sz_Win32ApiFcn_mmioClose
 D$ Sz_Win32ApiFcn_mmioCreateChunk
 D$ Sz_Win32ApiFcn_mmioDescend
 D$ Sz_Win32ApiFcn_mmioFlush
 D$ Sz_Win32ApiFcn_mmioGetInfo
 D$ Sz_Win32ApiFcn_mmioInstallIOProcA
 D$ Sz_Win32ApiFcn_mmioOpenA
 D$ Sz_Win32ApiFcn_mmioRead
 D$ Sz_Win32ApiFcn_mmioRenameA
 D$ Sz_Win32ApiFcn_mmioSeek
 D$ Sz_Win32ApiFcn_mmioSendMessage
 D$ Sz_Win32ApiFcn_mmioSetBuffer
 D$ Sz_Win32ApiFcn_mmioSetInfo
 D$ Sz_Win32ApiFcn_mmioStringToFOURCCA
 D$ Sz_Win32ApiFcn_mmioWrite
 D$ Sz_Win32ApiFcn_mmsystemGetVersion
 D$ Sz_Win32ApiFcn_mmTaskBlock
 D$ Sz_Win32ApiFcn_mmTaskCreate
 D$ Sz_Win32ApiFcn_mmTaskSignal
 D$ Sz_Win32ApiFcn_mmTaskYield
 D$ Sz_Win32ApiFcn_MNLS_MultiByteToWideChar
 D$ Sz_Win32ApiFcn_MNLS_WideCharToMultiByte
 D$ Sz_Win32ApiFcn_mod32Message
 D$ Sz_Win32ApiFcn_ModifyMenuA
 D$ Sz_Win32ApiFcn_ModifyWorldTransform
 D$ Sz_Win32ApiFcn_Module32First
 D$ Sz_Win32ApiFcn_Module32Next
 D$ Sz_Win32ApiFcn_MonikerCommonPrefixWith
 D$ Sz_Win32ApiFcn_MonikerRelativePathTo
 D$ Sz_Win32ApiFcn_MonitorFromPoint
 D$ Sz_Win32ApiFcn_MonitorFromRect
 D$ Sz_Win32ApiFcn_MonitorFromWindow
 D$ Sz_Win32ApiFcn_MountNtmsMedia
 D$ Sz_Win32ApiFcn_mouse_event
 D$ Sz_Win32ApiFcn_MouseDown
 D$ Sz_Win32ApiFcn_MouseLoc
 D$ Sz_Win32ApiFcn_MouseUp
 D$ Sz_Win32ApiFcn_MoveClusterGroup
 D$ Sz_Win32ApiFcn_MoveFileA
 D$ Sz_Win32ApiFcn_MoveFileExA
 D$ Sz_Win32ApiFcn_MoveFileWithProgressA
 D$ Sz_Win32ApiFcn_MoveToEx
 D$ Sz_Win32ApiFcn_MoveToNtmsMediaPool
 D$ Sz_Win32ApiFcn_MoveWindow
 D$ Sz_Win32ApiFcn_MprAdminBufferFree
 D$ Sz_Win32ApiFcn_MprAdminConnectionClearStats
 D$ Sz_Win32ApiFcn_MprAdminConnectionEnum
 D$ Sz_Win32ApiFcn_MprAdminConnectionGetInfo
 D$ Sz_Win32ApiFcn_MprAdminGetErrorString
 D$ Sz_Win32ApiFcn_MprAdminGetPDCServer
 D$ Sz_Win32ApiFcn_MprAdminInterfaceConnect
 D$ Sz_Win32ApiFcn_MprAdminInterfaceCreate
 D$ Sz_Win32ApiFcn_MprAdminInterfaceDelete
 D$ Sz_Win32ApiFcn_MprAdminInterfaceDisconnect
 D$ Sz_Win32ApiFcn_MprAdminInterfaceEnum
 D$ Sz_Win32ApiFcn_MprAdminInterfaceGetCredentials
 D$ Sz_Win32ApiFcn_MprAdminInterfaceGetHandle
 D$ Sz_Win32ApiFcn_MprAdminInterfaceGetInfo
 D$ Sz_Win32ApiFcn_MprAdminInterfaceQueryUpdateResult
 D$ Sz_Win32ApiFcn_MprAdminInterfaceSetCredentials
 D$ Sz_Win32ApiFcn_MprAdminInterfaceSetInfo
 D$ Sz_Win32ApiFcn_MprAdminInterfaceTransportAdd
 D$ Sz_Win32ApiFcn_MprAdminInterfaceTransportGetInfo
 D$ Sz_Win32ApiFcn_MprAdminInterfaceTransportRemove
 D$ Sz_Win32ApiFcn_MprAdminInterfaceTransportSetInfo
 D$ Sz_Win32ApiFcn_MprAdminInterfaceUpdatePhonebookInfo
 D$ Sz_Win32ApiFcn_MprAdminInterfaceUpdateRoutes
 D$ Sz_Win32ApiFcn_MprAdminIsServiceRunning
 D$ Sz_Win32ApiFcn_MprAdminMIBBufferFree
 D$ Sz_Win32ApiFcn_MprAdminMIBEntryCreate
 D$ Sz_Win32ApiFcn_MprAdminMIBEntryDelete
 D$ Sz_Win32ApiFcn_MprAdminMIBEntryGet
 D$ Sz_Win32ApiFcn_MprAdminMIBEntryGetFirst
 D$ Sz_Win32ApiFcn_MprAdminMIBEntryGetNext
 D$ Sz_Win32ApiFcn_MprAdminMIBEntrySet
 D$ Sz_Win32ApiFcn_MprAdminMIBServerConnect
 D$ Sz_Win32ApiFcn_MprAdminMIBServerDisconnect
 D$ Sz_Win32ApiFcn_MprAdminPortClearStats
 D$ Sz_Win32ApiFcn_MprAdminPortDisconnect
 D$ Sz_Win32ApiFcn_MprAdminPortEnum
 D$ Sz_Win32ApiFcn_MprAdminPortGetInfo
 D$ Sz_Win32ApiFcn_MprAdminPortReset
 D$ Sz_Win32ApiFcn_MprAdminServerConnect
 D$ Sz_Win32ApiFcn_MprAdminServerDisconnect
 D$ Sz_Win32ApiFcn_MprAdminServerGetInfo
 D$ Sz_Win32ApiFcn_MprAdminTransportGetInfo
 D$ Sz_Win32ApiFcn_MprAdminTransportSetInfo
 D$ Sz_Win32ApiFcn_MprAdminUserGetInfo
 D$ Sz_Win32ApiFcn_MprAdminUserSetInfo
 D$ Sz_Win32ApiFcn_MprConfigBufferFree
 D$ Sz_Win32ApiFcn_MprConfigInterfaceCreate
 D$ Sz_Win32ApiFcn_MprConfigInterfaceDelete
 D$ Sz_Win32ApiFcn_MprConfigInterfaceEnum
 D$ Sz_Win32ApiFcn_MprConfigInterfaceGetHandle
 D$ Sz_Win32ApiFcn_MprConfigInterfaceGetInfo
 D$ Sz_Win32ApiFcn_MprConfigInterfaceSetInfo
 D$ Sz_Win32ApiFcn_MprConfigInterfaceTransportAdd
 D$ Sz_Win32ApiFcn_MprConfigInterfaceTransportEnum
 D$ Sz_Win32ApiFcn_MprConfigInterfaceTransportGetHandle
 D$ Sz_Win32ApiFcn_MprConfigInterfaceTransportGetInfo
 D$ Sz_Win32ApiFcn_MprConfigInterfaceTransportRemove
 D$ Sz_Win32ApiFcn_MprConfigInterfaceTransportSetInfo
 D$ Sz_Win32ApiFcn_MprConfigServerBackup
 D$ Sz_Win32ApiFcn_MprConfigServerConnect
 D$ Sz_Win32ApiFcn_MprConfigServerDisconnect
 D$ Sz_Win32ApiFcn_MprConfigServerGetInfo
 D$ Sz_Win32ApiFcn_MprConfigServerRestore
 D$ Sz_Win32ApiFcn_MprConfigTransportCreate
 D$ Sz_Win32ApiFcn_MprConfigTransportDelete
 D$ Sz_Win32ApiFcn_MprConfigTransportEnum
 D$ Sz_Win32ApiFcn_MprConfigTransportGetHandle
 D$ Sz_Win32ApiFcn_MprConfigTransportGetInfo
 D$ Sz_Win32ApiFcn_MprConfigTransportSetInfo
 D$ Sz_Win32ApiFcn_MprInfoBlockAdd
 D$ Sz_Win32ApiFcn_MprInfoBlockFind
 D$ Sz_Win32ApiFcn_MprInfoBlockRemove
 D$ Sz_Win32ApiFcn_MprInfoBlockSet
 D$ Sz_Win32ApiFcn_MprInfoCreate
 D$ Sz_Win32ApiFcn_MprInfoDelete
 D$ Sz_Win32ApiFcn_MprInfoDuplicate
 D$ Sz_Win32ApiFcn_MprInfoRemoveAll
 D$ Sz_Win32ApiFcn_MprSetupProtocolEnum
 D$ Sz_Win32ApiFcn_MprSetupProtocolFree
 D$ Sz_Win32ApiFcn_MQBeginTransaction
 D$ Sz_Win32ApiFcn_MQCloseCursor
 D$ Sz_Win32ApiFcn_MQCloseQueue
 D$ Sz_Win32ApiFcn_MQCreateCursor
 D$ Sz_Win32ApiFcn_MQCreateInternalCert
 D$ Sz_Win32ApiFcn_MQCreateQueue
 D$ Sz_Win32ApiFcn_MQDeleteInternalCert
 D$ Sz_Win32ApiFcn_MQDeleteQueue
 D$ Sz_Win32ApiFcn_MQFreeMemory
 D$ Sz_Win32ApiFcn_MQFreeSecurityContext
 D$ Sz_Win32ApiFcn_MQGetInternalCert
 D$ Sz_Win32ApiFcn_MQGetInternalCertificate
 D$ Sz_Win32ApiFcn_MQGetMachineProperties
 D$ Sz_Win32ApiFcn_MQGetQueueProperties
 D$ Sz_Win32ApiFcn_MQGetQueueSecurity
 D$ Sz_Win32ApiFcn_MQGetSecurityContext
 D$ Sz_Win32ApiFcn_MQGetUserCerts
 D$ Sz_Win32ApiFcn_MQHandleToFormatName
 D$ Sz_Win32ApiFcn_MQInstanceToFormatName
 D$ Sz_Win32ApiFcn_MQLocateBegin
 D$ Sz_Win32ApiFcn_MQLocateEnd
 D$ Sz_Win32ApiFcn_MQLocateNext
 D$ Sz_Win32ApiFcn_MQOpenQueue
 D$ Sz_Win32ApiFcn_MQPathNameToFormatName
 D$ Sz_Win32ApiFcn_MQPurgeQueue
 D$ Sz_Win32ApiFcn_MQReceiveMessage
 D$ Sz_Win32ApiFcn_MQRegisterUserCert
 D$ Sz_Win32ApiFcn_MQRemoveUserCert
 D$ Sz_Win32ApiFcn_MQSendMessage
 D$ Sz_Win32ApiFcn_MQSetQueueProperties
 D$ Sz_Win32ApiFcn_MQSetQueueSecurity
 D$ Sz_Win32ApiFcn_MsgWaitForMultipleObjects
 D$ Sz_Win32ApiFcn_MsgWaitForMultipleObjectsEx
 D$ Sz_Win32ApiFcn_Msr_Control
 D$ Sz_Win32ApiFcn_Msr_Dump
 D$ Sz_Win32ApiFcn_Msr_DumpStats
 D$ Sz_Win32ApiFcn_Msr_Init
 D$ Sz_Win32ApiFcn_Msr_Integer
 D$ Sz_Win32ApiFcn_Msr_Note
 D$ Sz_Win32ApiFcn_Msr_Register
 D$ Sz_Win32ApiFcn_Msr_Reset
 D$ Sz_Win32ApiFcn_Msr_Start
 D$ Sz_Win32ApiFcn_Msr_Stop
 D$ Sz_Win32ApiFcn_Msr_Terminate
 D$ Sz_Win32ApiFcn_MTSCreateActivity
 D$ Sz_Win32ApiFcn_MulDiv
 D$ Sz_Win32ApiFcn_MultiByteToUnicode
 D$ Sz_Win32ApiFcn_MultiByteToWideChar
 D$ Sz_Win32ApiFcn_MultinetGetConnectionPerformanceA
 D$ Sz_Win32ApiFcn_MultinetGetErrorTextA
 D$ Sz_Win32ApiFcn_MultiSzFromSearchControl
 D$ Sz_Win32ApiFcn_mxd32Message
 D$ Sz_Win32ApiFcn_MyFree
 D$ Sz_Win32ApiFcn_MyGetFileTitle
 D$ Sz_Win32ApiFcn_MyMalloc
 D$ Sz_Win32ApiFcn_MyRealloc
 D$ Sz_Win32ApiFcn_NDdeGetErrorStringA
 D$ Sz_Win32ApiFcn_NDdeGetShareSecurityA
 D$ Sz_Win32ApiFcn_NDdeGetTrustedShareA
 D$ Sz_Win32ApiFcn_NDdeIsValidAppTopicListA
 D$ Sz_Win32ApiFcn_NDdeIsValidShareNameA
 D$ Sz_Win32ApiFcn_NDdeSetShareSecurityA
 D$ Sz_Win32ApiFcn_NDdeSetTrustedShareA
 D$ Sz_Win32ApiFcn_NDdeShareAddA
 D$ Sz_Win32ApiFcn_NDdeShareDelA
 D$ Sz_Win32ApiFcn_NDdeShareEnumA
 D$ Sz_Win32ApiFcn_NDdeShareGetInfoA
 D$ Sz_Win32ApiFcn_NDdeShareSetInfoA
 D$ Sz_Win32ApiFcn_NDdeSpecialCommandA
 D$ Sz_Win32ApiFcn_NDdeTrustedShareEnumA
 D$ Sz_Win32ApiFcn_NdrAllocate
 D$ Sz_Win32ApiFcn_NdrAsyncServerCall
 D$ Sz_Win32ApiFcn_NdrAsyncStubCall
 D$ Sz_Win32ApiFcn_NdrByteCountPointerBufferSize
 D$ Sz_Win32ApiFcn_NdrByteCountPointerFree
 D$ Sz_Win32ApiFcn_NdrByteCountPointerMarshall
 D$ Sz_Win32ApiFcn_NdrByteCountPointerUnmarshall
 D$ Sz_Win32ApiFcn_NDRCContextBinding
 D$ Sz_Win32ApiFcn_NDRCContextMarshall
 D$ Sz_Win32ApiFcn_NDRCContextUnmarshall
 D$ Sz_Win32ApiFcn_NdrClearOutParameters
 D$ Sz_Win32ApiFcn_NdrClientContextMarshall
 D$ Sz_Win32ApiFcn_NdrClientContextUnmarshall
 D$ Sz_Win32ApiFcn_NdrClientInitialize
 D$ Sz_Win32ApiFcn_NdrClientInitializeNew
 D$ Sz_Win32ApiFcn_NdrComplexArrayBufferSize
 D$ Sz_Win32ApiFcn_NdrComplexArrayFree
 D$ Sz_Win32ApiFcn_NdrComplexArrayMarshall
 D$ Sz_Win32ApiFcn_NdrComplexArrayMemorySize
 D$ Sz_Win32ApiFcn_NdrComplexArrayUnmarshall
 D$ Sz_Win32ApiFcn_NdrComplexStructBufferSize
 D$ Sz_Win32ApiFcn_NdrComplexStructFree
 D$ Sz_Win32ApiFcn_NdrComplexStructMarshall
 D$ Sz_Win32ApiFcn_NdrComplexStructMemorySize
 D$ Sz_Win32ApiFcn_NdrComplexStructUnmarshall
 D$ Sz_Win32ApiFcn_NdrConformantArrayBufferSize
 D$ Sz_Win32ApiFcn_NdrConformantArrayFree
 D$ Sz_Win32ApiFcn_NdrConformantArrayMarshall
 D$ Sz_Win32ApiFcn_NdrConformantArrayMemorySize
 D$ Sz_Win32ApiFcn_NdrConformantArrayUnmarshall
 D$ Sz_Win32ApiFcn_NdrConformantStringBufferSize
 D$ Sz_Win32ApiFcn_NdrConformantStringMarshall
 D$ Sz_Win32ApiFcn_NdrConformantStringMemorySize
 D$ Sz_Win32ApiFcn_NdrConformantStringUnmarshall
 D$ Sz_Win32ApiFcn_NdrConformantStructBufferSize
 D$ Sz_Win32ApiFcn_NdrConformantStructFree
 D$ Sz_Win32ApiFcn_NdrConformantStructMarshall
 D$ Sz_Win32ApiFcn_NdrConformantStructMemorySize
 D$ Sz_Win32ApiFcn_NdrConformantStructUnmarshall
 D$ Sz_Win32ApiFcn_NdrConformantVaryingArrayBufferSize
 D$ Sz_Win32ApiFcn_NdrConformantVaryingArrayFree
 D$ Sz_Win32ApiFcn_NdrConformantVaryingArrayMarshall
 D$ Sz_Win32ApiFcn_NdrConformantVaryingArrayMemorySize
 D$ Sz_Win32ApiFcn_NdrConformantVaryingArrayUnmarshall
 D$ Sz_Win32ApiFcn_NdrConformantVaryingStructBufferSize
 D$ Sz_Win32ApiFcn_NdrConformantVaryingStructFree
 D$ Sz_Win32ApiFcn_NdrConformantVaryingStructMarshall
 D$ Sz_Win32ApiFcn_NdrConformantVaryingStructMemorySize
 D$ Sz_Win32ApiFcn_NdrConformantVaryingStructUnmarshall
 D$ Sz_Win32ApiFcn_NdrContextHandleSize
 D$ Sz_Win32ApiFcn_NdrConvert
 D$ Sz_Win32ApiFcn_NdrConvert2
 D$ Sz_Win32ApiFcn_NDRcopy
 D$ Sz_Win32ApiFcn_NdrCStdStubBuffer_Release
 D$ Sz_Win32ApiFcn_NdrCStdStubBuffer2_Release
 D$ Sz_Win32ApiFcn_NdrDllCanUnloadNow
 D$ Sz_Win32ApiFcn_NdrDllGetClassObject
 D$ Sz_Win32ApiFcn_NdrDllRegisterProxy
 D$ Sz_Win32ApiFcn_NdrDllUnregisterProxy
 D$ Sz_Win32ApiFcn_NdrEncapsulatedUnionBufferSize
 D$ Sz_Win32ApiFcn_NdrEncapsulatedUnionFree
 D$ Sz_Win32ApiFcn_NdrEncapsulatedUnionMarshall
 D$ Sz_Win32ApiFcn_NdrEncapsulatedUnionMemorySize
 D$ Sz_Win32ApiFcn_NdrEncapsulatedUnionUnmarshall
 D$ Sz_Win32ApiFcn_NdrFixedArrayBufferSize
 D$ Sz_Win32ApiFcn_NdrFixedArrayFree
 D$ Sz_Win32ApiFcn_NdrFixedArrayMarshall
 D$ Sz_Win32ApiFcn_NdrFixedArrayMemorySize
 D$ Sz_Win32ApiFcn_NdrFixedArrayUnmarshall
 D$ Sz_Win32ApiFcn_NdrFreeBuffer
 D$ Sz_Win32ApiFcn_NdrFullPointerFree
 D$ Sz_Win32ApiFcn_NdrFullPointerInsertRefId
 D$ Sz_Win32ApiFcn_NdrFullPointerQueryPointer
 D$ Sz_Win32ApiFcn_NdrFullPointerQueryRefId
 D$ Sz_Win32ApiFcn_NdrFullPointerXlatFree
 D$ Sz_Win32ApiFcn_NdrFullPointerXlatInit
 D$ Sz_Win32ApiFcn_NdrGetBuffer
 D$ Sz_Win32ApiFcn_NdrGetDcomProtocolVersion
 D$ Sz_Win32ApiFcn_NdrGetPartialBuffer
 D$ Sz_Win32ApiFcn_NdrGetPipeBuffer
 D$ Sz_Win32ApiFcn_NdrHardStructBufferSize
 D$ Sz_Win32ApiFcn_NdrHardStructFree
 D$ Sz_Win32ApiFcn_NdrHardStructMarshall
 D$ Sz_Win32ApiFcn_NdrHardStructMemorySize
 D$ Sz_Win32ApiFcn_NdrHardStructUnmarshall
 D$ Sz_Win32ApiFcn_NdrInterfacePointerBufferSize
 D$ Sz_Win32ApiFcn_NdrInterfacePointerFree
 D$ Sz_Win32ApiFcn_NdrInterfacePointerMarshall
 D$ Sz_Win32ApiFcn_NdrInterfacePointerMemorySize
 D$ Sz_Win32ApiFcn_NdrInterfacePointerUnmarshall
 D$ Sz_Win32ApiFcn_NdrIsAppDoneWithPipes
 D$ Sz_Win32ApiFcn_NdrMapCommAndFaultStatus
 D$ Sz_Win32ApiFcn_NdrMarkNextActivePipe
 D$ Sz_Win32ApiFcn_NdrMesSimpleTypeAlignSize
 D$ Sz_Win32ApiFcn_NdrMesSimpleTypeDecode
 D$ Sz_Win32ApiFcn_NdrMesSimpleTypeEncode
 D$ Sz_Win32ApiFcn_NdrMesTypeAlignSize
 D$ Sz_Win32ApiFcn_NdrMesTypeDecode
 D$ Sz_Win32ApiFcn_NdrMesTypeEncode
 D$ Sz_Win32ApiFcn_NdrNonConformantStringBufferSize
 D$ Sz_Win32ApiFcn_NdrNonConformantStringMarshall
 D$ Sz_Win32ApiFcn_NdrNonConformantStringMemorySize
 D$ Sz_Win32ApiFcn_NdrNonConformantStringUnmarshall
 D$ Sz_Win32ApiFcn_NdrNonEncapsulatedUnionBufferSize
 D$ Sz_Win32ApiFcn_NdrNonEncapsulatedUnionFree
 D$ Sz_Win32ApiFcn_NdrNonEncapsulatedUnionMarshall
 D$ Sz_Win32ApiFcn_NdrNonEncapsulatedUnionMemorySize
 D$ Sz_Win32ApiFcn_NdrNonEncapsulatedUnionUnmarshall
 D$ Sz_Win32ApiFcn_NdrNsGetBuffer
 D$ Sz_Win32ApiFcn_NdrNsSendReceive
 D$ Sz_Win32ApiFcn_NdrOleAllocate
 D$ Sz_Win32ApiFcn_NdrOleFree
 D$ Sz_Win32ApiFcn_NdrPipePull
 D$ Sz_Win32ApiFcn_NdrPipePush
 D$ Sz_Win32ApiFcn_NdrPipesDone
 D$ Sz_Win32ApiFcn_NdrPipeSendReceive
 D$ Sz_Win32ApiFcn_NdrPipesInitialize
 D$ Sz_Win32ApiFcn_NdrPointerBufferSize
 D$ Sz_Win32ApiFcn_NdrPointerFree
 D$ Sz_Win32ApiFcn_NdrPointerMarshall
 D$ Sz_Win32ApiFcn_NdrPointerMemorySize
 D$ Sz_Win32ApiFcn_NdrPointerUnmarshall
 D$ Sz_Win32ApiFcn_NdrProxyErrorHandler
 D$ Sz_Win32ApiFcn_NdrProxyFreeBuffer
 D$ Sz_Win32ApiFcn_NdrProxyGetBuffer
 D$ Sz_Win32ApiFcn_NdrProxyInitialize
 D$ Sz_Win32ApiFcn_NdrProxySendReceive
 D$ Sz_Win32ApiFcn_NdrpSetRpcSsDefaults
 D$ Sz_Win32ApiFcn_NdrRpcSmClientAllocate
 D$ Sz_Win32ApiFcn_NdrRpcSmClientFree
 D$ Sz_Win32ApiFcn_NdrRpcSmSetClientToOsf
 D$ Sz_Win32ApiFcn_NdrRpcSsDefaultAllocate
 D$ Sz_Win32ApiFcn_NdrRpcSsDefaultFree
 D$ Sz_Win32ApiFcn_NdrRpcSsDisableAllocate
 D$ Sz_Win32ApiFcn_NdrRpcSsEnableAllocate
 D$ Sz_Win32ApiFcn_NDRSContextMarshall
 D$ Sz_Win32ApiFcn_NDRSContextMarshallEx
 D$ Sz_Win32ApiFcn_NDRSContextUnmarshall
 D$ Sz_Win32ApiFcn_NDRSContextUnmarshallEx
 D$ Sz_Win32ApiFcn_NdrSendReceive
 D$ Sz_Win32ApiFcn_NdrServerCall
 D$ Sz_Win32ApiFcn_NdrServerCall2
 D$ Sz_Win32ApiFcn_NdrServerContextMarshall
 D$ Sz_Win32ApiFcn_NdrServerContextUnmarshall
 D$ Sz_Win32ApiFcn_NdrServerInitialize
 D$ Sz_Win32ApiFcn_NdrServerInitializeMarshall
 D$ Sz_Win32ApiFcn_NdrServerInitializeNew
 D$ Sz_Win32ApiFcn_NdrServerInitializePartial
 D$ Sz_Win32ApiFcn_NdrServerInitializeUnmarshall
 D$ Sz_Win32ApiFcn_NdrServerMarshall
 D$ Sz_Win32ApiFcn_NdrServerUnmarshall
 D$ Sz_Win32ApiFcn_NdrSimpleStructBufferSize
 D$ Sz_Win32ApiFcn_NdrSimpleStructFree
 D$ Sz_Win32ApiFcn_NdrSimpleStructMarshall
 D$ Sz_Win32ApiFcn_NdrSimpleStructMemorySize
 D$ Sz_Win32ApiFcn_NdrSimpleStructUnmarshall
 D$ Sz_Win32ApiFcn_NdrSimpleTypeMarshall
 D$ Sz_Win32ApiFcn_NdrSimpleTypeUnmarshall
 D$ Sz_Win32ApiFcn_NdrStubCall
 D$ Sz_Win32ApiFcn_NdrStubCall2
 D$ Sz_Win32ApiFcn_NdrStubForwardingFunction
 D$ Sz_Win32ApiFcn_NdrStubGetBuffer
 D$ Sz_Win32ApiFcn_NdrStubInitialize
 D$ Sz_Win32ApiFcn_NdrStubInitializeMarshall
 D$ Sz_Win32ApiFcn_NdrUserMarshalBufferSize
 D$ Sz_Win32ApiFcn_NdrUserMarshalFree
 D$ Sz_Win32ApiFcn_NdrUserMarshalMarshall
 D$ Sz_Win32ApiFcn_NdrUserMarshalMemorySize
 D$ Sz_Win32ApiFcn_NdrUserMarshalSimpleTypeConvert
 D$ Sz_Win32ApiFcn_NdrUserMarshalUnmarshall
 D$ Sz_Win32ApiFcn_NdrVaryingArrayBufferSize
 D$ Sz_Win32ApiFcn_NdrVaryingArrayFree
 D$ Sz_Win32ApiFcn_NdrVaryingArrayMarshall
 D$ Sz_Win32ApiFcn_NdrVaryingArrayMemorySize
 D$ Sz_Win32ApiFcn_NdrVaryingArrayUnmarshall
 D$ Sz_Win32ApiFcn_NdrXmitOrRepAsBufferSize
 D$ Sz_Win32ApiFcn_NdrXmitOrRepAsFree
 D$ Sz_Win32ApiFcn_NdrXmitOrRepAsMarshall
 D$ Sz_Win32ApiFcn_NdrXmitOrRepAsMemorySize
 D$ Sz_Win32ApiFcn_NdrXmitOrRepAsUnmarshall
 D$ Sz_Win32ApiFcn_NetAccessAdd
 D$ Sz_Win32ApiFcn_NetAccessCheck
 D$ Sz_Win32ApiFcn_NetAccessDel
 D$ Sz_Win32ApiFcn_NetAccessEnum
 D$ Sz_Win32ApiFcn_NetAccessGetInfo
 D$ Sz_Win32ApiFcn_NetAccessGetUserPerms
 D$ Sz_Win32ApiFcn_NetAccessSetInfo
 D$ Sz_Win32ApiFcn_NetAlertRaise
 D$ Sz_Win32ApiFcn_NetAlertRaiseEx
 D$ Sz_Win32ApiFcn_NetApiBufferAllocate
 D$ Sz_Win32ApiFcn_NetApiBufferFree
 D$ Sz_Win32ApiFcn_NetApiBufferReallocate
 D$ Sz_Win32ApiFcn_NetApiBufferSize
 D$ Sz_Win32ApiFcn_NetapipBufferAllocate
 D$ Sz_Win32ApiFcn_NetAuditClear
 D$ Sz_Win32ApiFcn_NetAuditRead
 D$ Sz_Win32ApiFcn_NetAuditWrite
 D$ Sz_Win32ApiFcn_Netbios
 D$ Sz_Win32ApiFcn_NetBrowserStatisticsGet
 D$ Sz_Win32ApiFcn_NetConfigGet
 D$ Sz_Win32ApiFcn_NetConfigGetAll
 D$ Sz_Win32ApiFcn_NetConfigSet
 D$ Sz_Win32ApiFcn_NetConnectionEnum
 D$ Sz_Win32ApiFcn_NetDfsAdd
 D$ Sz_Win32ApiFcn_NetDfsEnum
 D$ Sz_Win32ApiFcn_NetDfsGetInfo
 D$ Sz_Win32ApiFcn_NetDfsManagerGetConfigInfo
 D$ Sz_Win32ApiFcn_NetDfsMove
 D$ Sz_Win32ApiFcn_NetDfsRemove
 D$ Sz_Win32ApiFcn_NetDfsRename
 D$ Sz_Win32ApiFcn_NetDfsSetInfo
 D$ Sz_Win32ApiFcn_NetEnumerateTrustedDomains
 D$ Sz_Win32ApiFcn_NetErrorLogClear
 D$ Sz_Win32ApiFcn_NetErrorLogRead
 D$ Sz_Win32ApiFcn_NetErrorLogWrite
 D$ Sz_Win32ApiFcn_NetFileClose
 D$ Sz_Win32ApiFcn_NetFileClose2
 D$ Sz_Win32ApiFcn_NetFileEnum
 D$ Sz_Win32ApiFcn_NetFileGetInfo
 D$ Sz_Win32ApiFcn_NetGetAnyDCName
 D$ Sz_Win32ApiFcn_NetGetDCName
 D$ Sz_Win32ApiFcn_NetGetDisplayInformationIndex
 D$ Sz_Win32ApiFcn_NetGroupAdd
 D$ Sz_Win32ApiFcn_NetGroupAddUser
 D$ Sz_Win32ApiFcn_NetGroupDel
 D$ Sz_Win32ApiFcn_NetGroupDelUser
 D$ Sz_Win32ApiFcn_NetGroupEnum
 D$ Sz_Win32ApiFcn_NetGroupGetInfo
 D$ Sz_Win32ApiFcn_NetGroupGetUsers
 D$ Sz_Win32ApiFcn_NetGroupSetInfo
 D$ Sz_Win32ApiFcn_NetGroupSetUsers
 D$ Sz_Win32ApiFcn_NetLocalGroupAdd
 D$ Sz_Win32ApiFcn_NetLocalGroupAddMember
 D$ Sz_Win32ApiFcn_NetLocalGroupAddMembers
 D$ Sz_Win32ApiFcn_NetLocalGroupDel
 D$ Sz_Win32ApiFcn_NetLocalGroupDelMember
 D$ Sz_Win32ApiFcn_NetLocalGroupDelMembers
 D$ Sz_Win32ApiFcn_NetLocalGroupEnum
 D$ Sz_Win32ApiFcn_NetLocalGroupGetInfo
 D$ Sz_Win32ApiFcn_NetLocalGroupGetMembers
 D$ Sz_Win32ApiFcn_NetLocalGroupSetInfo
 D$ Sz_Win32ApiFcn_NetLocalGroupSetMembers
 D$ Sz_Win32ApiFcn_NetLogonSetServiceBits
 D$ Sz_Win32ApiFcn_NetMessageBufferSend
 D$ Sz_Win32ApiFcn_NetMessageNameAdd
 D$ Sz_Win32ApiFcn_NetMessageNameDel
 D$ Sz_Win32ApiFcn_NetMessageNameEnum
 D$ Sz_Win32ApiFcn_NetMessageNameGetInfo
 D$ Sz_Win32ApiFcn_NetpAccessCheck
 D$ Sz_Win32ApiFcn_NetpAccessCheckAndAudit
 D$ Sz_Win32ApiFcn_NetpAllocConfigName
 D$ Sz_Win32ApiFcn_NetpAllocStrFromStr
 D$ Sz_Win32ApiFcn_NetpAllocStrFromWStr
 D$ Sz_Win32ApiFcn_NetpAllocTStrFromString
 D$ Sz_Win32ApiFcn_NetpAllocWStrFromStr
 D$ Sz_Win32ApiFcn_NetpAllocWStrFromWStr
 D$ Sz_Win32ApiFcn_NetpApiStatusToNtStatus
 D$ Sz_Win32ApiFcn_NetpAssertFailed
 D$ Sz_Win32ApiFcn_NetpCloseConfigData
 D$ Sz_Win32ApiFcn_NetpCopyStringToBuffer
 D$ Sz_Win32ApiFcn_NetpCreateSecurityObject
 D$ Sz_Win32ApiFcn_NetpDbgDisplayServerInfo
 D$ Sz_Win32ApiFcn_NetpDeleteSecurityObject
 D$ Sz_Win32ApiFcn_NetpGetComputerName
 D$ Sz_Win32ApiFcn_NetpGetConfigBool
 D$ Sz_Win32ApiFcn_NetpGetConfigDword
 D$ Sz_Win32ApiFcn_NetpGetConfigTStrArray
 D$ Sz_Win32ApiFcn_NetpGetConfigValue
 D$ Sz_Win32ApiFcn_NetpGetDomainName
 D$ Sz_Win32ApiFcn_NetpGetFileSecurity
 D$ Sz_Win32ApiFcn_NetpGetPrivilege
 D$ Sz_Win32ApiFcn_NetpHexDump
 D$ Sz_Win32ApiFcn_NetpInitOemString
 D$ Sz_Win32ApiFcn_NetpIsRemote
 D$ Sz_Win32ApiFcn_NetpIsUncComputerNameValid
 D$ Sz_Win32ApiFcn_NetpLocalTimeZoneOffset
 D$ Sz_Win32ApiFcn_NetpLogonPutUnicodeString
 D$ Sz_Win32ApiFcn_NetpNetBiosAddName
 D$ Sz_Win32ApiFcn_NetpNetBiosCall
 D$ Sz_Win32ApiFcn_NetpNetBiosDelName
 D$ Sz_Win32ApiFcn_NetpNetBiosGetAdapterNumbers
 D$ Sz_Win32ApiFcn_NetpNetBiosHangup
 D$ Sz_Win32ApiFcn_NetpNetBiosReceive
 D$ Sz_Win32ApiFcn_NetpNetBiosReset
 D$ Sz_Win32ApiFcn_NetpNetBiosSend
 D$ Sz_Win32ApiFcn_NetpNetBiosStatusToApiStatus
 D$ Sz_Win32ApiFcn_NetpNtStatusToApiStatus
 D$ Sz_Win32ApiFcn_NetpOpenConfigData
 D$ Sz_Win32ApiFcn_NetpPackString
 D$ Sz_Win32ApiFcn_NetpReleasePrivilege
 D$ Sz_Win32ApiFcn_NetpSetConfigBool
 D$ Sz_Win32ApiFcn_NetpSetConfigDword
 D$ Sz_Win32ApiFcn_NetpSetConfigTStrArray
 D$ Sz_Win32ApiFcn_NetpSetFileSecurity
 D$ Sz_Win32ApiFcn_NetpSmbCheck
 D$ Sz_Win32ApiFcn_NetpStringToNetBiosName
 D$ Sz_Win32ApiFcn_NetpTStrArrayEntryCount
 D$ Sz_Win32ApiFcn_NetpwNameCanonicalize
 D$ Sz_Win32ApiFcn_NetpwNameCompare
 D$ Sz_Win32ApiFcn_NetpwNameValidate
 D$ Sz_Win32ApiFcn_NetpwPathCanonicalize
 D$ Sz_Win32ApiFcn_NetpwPathCompare
 D$ Sz_Win32ApiFcn_NetpwPathType
 D$ Sz_Win32ApiFcn_NetQueryDisplayInformation
 D$ Sz_Win32ApiFcn_NetRemoteComputerSupports
 D$ Sz_Win32ApiFcn_NetRemoteTOD
 D$ Sz_Win32ApiFcn_NetReplExportDirAdd
 D$ Sz_Win32ApiFcn_NetReplExportDirDel
 D$ Sz_Win32ApiFcn_NetReplExportDirEnum
 D$ Sz_Win32ApiFcn_NetReplExportDirGetInfo
 D$ Sz_Win32ApiFcn_NetReplExportDirLock
 D$ Sz_Win32ApiFcn_NetReplExportDirSetInfo
 D$ Sz_Win32ApiFcn_NetReplExportDirUnlock
 D$ Sz_Win32ApiFcn_NetReplGetInfo
 D$ Sz_Win32ApiFcn_NetReplImportDirAdd
 D$ Sz_Win32ApiFcn_NetReplImportDirDel
 D$ Sz_Win32ApiFcn_NetReplImportDirEnum
 D$ Sz_Win32ApiFcn_NetReplImportDirGetInfo
 D$ Sz_Win32ApiFcn_NetReplImportDirLock
 D$ Sz_Win32ApiFcn_NetReplImportDirUnlock
 D$ Sz_Win32ApiFcn_NetReplSetInfo
 D$ Sz_Win32ApiFcn_NetScheduleJobAdd
 D$ Sz_Win32ApiFcn_NetScheduleJobDel
 D$ Sz_Win32ApiFcn_NetScheduleJobEnum
 D$ Sz_Win32ApiFcn_NetScheduleJobGetInfo
 D$ Sz_Win32ApiFcn_NetSecurityGetInfo
 D$ Sz_Win32ApiFcn_NetServerComputerNameAdd
 D$ Sz_Win32ApiFcn_NetServerComputerNameDel
 D$ Sz_Win32ApiFcn_NetServerDiskEnum
 D$ Sz_Win32ApiFcn_NetServerEnum
 D$ Sz_Win32ApiFcn_NetServerEnumEx
 D$ Sz_Win32ApiFcn_NetServerGetInfo
 D$ Sz_Win32ApiFcn_NetServerSetInfo
 D$ Sz_Win32ApiFcn_NetServerTransportAdd
 D$ Sz_Win32ApiFcn_NetServerTransportAddEx
 D$ Sz_Win32ApiFcn_NetServerTransportDel
 D$ Sz_Win32ApiFcn_NetServerTransportEnum
 D$ Sz_Win32ApiFcn_NetServiceControl
 D$ Sz_Win32ApiFcn_NetServiceEnum
 D$ Sz_Win32ApiFcn_NetServiceGetInfo
 D$ Sz_Win32ApiFcn_NetServiceInstall
 D$ Sz_Win32ApiFcn_NetSessionDel
 D$ Sz_Win32ApiFcn_NetSessionEnum
 D$ Sz_Win32ApiFcn_NetSessionGetInfo
 D$ Sz_Win32ApiFcn_NetShareAdd
 D$ Sz_Win32ApiFcn_NetShareCheck
 D$ Sz_Win32ApiFcn_NetShareDel
 D$ Sz_Win32ApiFcn_NetShareDelSticky
 D$ Sz_Win32ApiFcn_NetShareEnum
 D$ Sz_Win32ApiFcn_NetShareEnumSticky
 D$ Sz_Win32ApiFcn_NetShareGetInfo
 D$ Sz_Win32ApiFcn_NetShareSetInfo
 D$ Sz_Win32ApiFcn_NetStatisticsGet
 D$ Sz_Win32ApiFcn_NetUseAdd
 D$ Sz_Win32ApiFcn_NetUseDel
 D$ Sz_Win32ApiFcn_NetUseEnum
 D$ Sz_Win32ApiFcn_NetUseGetInfo
 D$ Sz_Win32ApiFcn_NetUserAdd
 D$ Sz_Win32ApiFcn_NetUserChangePassword
 D$ Sz_Win32ApiFcn_NetUserDel
 D$ Sz_Win32ApiFcn_NetUserEnum
 D$ Sz_Win32ApiFcn_NetUserGetGroups
 D$ Sz_Win32ApiFcn_NetUserGetInfo
 D$ Sz_Win32ApiFcn_NetUserGetLocalGroups
 D$ Sz_Win32ApiFcn_NetUserModalsGet
 D$ Sz_Win32ApiFcn_NetUserModalsSet
 D$ Sz_Win32ApiFcn_NetUserSetGroups
 D$ Sz_Win32ApiFcn_NetUserSetInfo
 D$ Sz_Win32ApiFcn_NetWkstaGetInfo
 D$ Sz_Win32ApiFcn_NetWkstaSetInfo
 D$ Sz_Win32ApiFcn_NetWkstaTransportAdd
 D$ Sz_Win32ApiFcn_NetWkstaTransportDel
 D$ Sz_Win32ApiFcn_NetWkstaTransportEnum
 D$ Sz_Win32ApiFcn_NetWkstaUserEnum
 D$ Sz_Win32ApiFcn_NetWkstaUserGetInfo
 D$ Sz_Win32ApiFcn_NetWkstaUserSetInfo
 D$ Sz_Win32ApiFcn_NFM_Decompress
 D$ Sz_Win32ApiFcn_NFM_Prepare
 D$ Sz_Win32ApiFcn_NFMDestroyContext
 D$ Sz_Win32ApiFcn_NFMInitializeContext
 D$ Sz_Win32ApiFcn_NlBindingAddServerToCache
 D$ Sz_Win32ApiFcn_NlBindingRemoveServerFromCache
 D$ Sz_Win32ApiFcn_normalize
 D$ Sz_Win32ApiFcn_NotfDeliverNotification
 D$ Sz_Win32ApiFcn_NotifyBootConfigStatus
 D$ Sz_Win32ApiFcn_NotifyCallbackData
 D$ Sz_Win32ApiFcn_NotifyChangeEventLog
 D$ Sz_Win32ApiFcn_NotifyWinEvent
 D$ Sz_Win32ApiFcn_NPLoadNameSpaces
 D$ Sz_Win32ApiFcn_NtAcsLan
 D$ Sz_Win32ApiFcn_ntohl
 D$ Sz_Win32ApiFcn_ntohs
 D$ Sz_Win32ApiFcn_OaBuildVersion
 D$ Sz_Win32ApiFcn_OACreateTypeLib2
 D$ Sz_Win32ApiFcn_OBJECT_INQ_FN
 D$ Sz_Win32ApiFcn_ObjectCloseAuditAlarmA
 D$ Sz_Win32ApiFcn_ObjectDeleteAuditAlarmA
 D$ Sz_Win32ApiFcn_ObjectFromLresult
 D$ Sz_Win32ApiFcn_ObjectOpenAuditAlarmA
 D$ Sz_Win32ApiFcn_ObjectPrivilegeAuditAlarmA
 D$ Sz_Win32ApiFcn_ObtainUserAgentString
 D$ Sz_Win32ApiFcn_octahedron
 D$ Sz_Win32ApiFcn_OemKeyScan
 D$ Sz_Win32ApiFcn_OemToCharA
 D$ Sz_Win32ApiFcn_OemToCharBuffA
 D$ Sz_Win32ApiFcn_OfflineClusterGroup
 D$ Sz_Win32ApiFcn_OfflineClusterResource
 D$ Sz_Win32ApiFcn_OffsetClipRgn
 D$ Sz_Win32ApiFcn_OffsetPenData
 D$ Sz_Win32ApiFcn_OffsetRect
 D$ Sz_Win32ApiFcn_OffsetRgn
 D$ Sz_Win32ApiFcn_OffsetViewportOrgEx
 D$ Sz_Win32ApiFcn_OffsetWindowOrgEx
 D$ Sz_Win32ApiFcn_OleBuildVersion
 D$ Sz_Win32ApiFcn_OleConvertIStorageToOLESTREAM
 D$ Sz_Win32ApiFcn_OleConvertIStorageToOLESTREAMEx
 D$ Sz_Win32ApiFcn_OleConvertOLESTREAMToIStorage
 D$ Sz_Win32ApiFcn_OleConvertOLESTREAMToIStorageEx
 D$ Sz_Win32ApiFcn_OleCreate
 D$ Sz_Win32ApiFcn_OleCreateDefaultHandler
 D$ Sz_Win32ApiFcn_OleCreateEmbeddingHelper
 D$ Sz_Win32ApiFcn_OleCreateEx
 D$ Sz_Win32ApiFcn_OleCreateFontIndirect
 D$ Sz_Win32ApiFcn_OleCreateFromData
 D$ Sz_Win32ApiFcn_OleCreateFromDataEx
 D$ Sz_Win32ApiFcn_OleCreateFromFile
 D$ Sz_Win32ApiFcn_OleCreateFromFileEx
 D$ Sz_Win32ApiFcn_OleCreateLink
 D$ Sz_Win32ApiFcn_OleCreateLinkEx
 D$ Sz_Win32ApiFcn_OleCreateLinkFromData
 D$ Sz_Win32ApiFcn_OleCreateLinkFromDataEx
 D$ Sz_Win32ApiFcn_OleCreateLinkToFile
 D$ Sz_Win32ApiFcn_OleCreateLinkToFileEx
 D$ Sz_Win32ApiFcn_OleCreateMenuDescriptor
 D$ Sz_Win32ApiFcn_OleCreatePictureIndirect
 D$ Sz_Win32ApiFcn_OleCreatePropertyFrame
 D$ Sz_Win32ApiFcn_OleCreatePropertyFrameIndirect
 D$ Sz_Win32ApiFcn_OleCreateStaticFromData
 D$ Sz_Win32ApiFcn_OleDestroyMenuDescriptor
 D$ Sz_Win32ApiFcn_OleDoAutoConvert
 D$ Sz_Win32ApiFcn_OleDraw
 D$ Sz_Win32ApiFcn_OleDuplicateData
 D$ Sz_Win32ApiFcn_OleFlushClipboard
 D$ Sz_Win32ApiFcn_OleGetAutoConvert
 D$ Sz_Win32ApiFcn_OleGetClipboard
 D$ Sz_Win32ApiFcn_OleGetIconOfClass
 D$ Sz_Win32ApiFcn_OleGetIconOfFile
 D$ Sz_Win32ApiFcn_OleIconToCursor
 D$ Sz_Win32ApiFcn_OleInitialize
 D$ Sz_Win32ApiFcn_OleIsCurrentClipboard
 D$ Sz_Win32ApiFcn_OleIsRunning
 D$ Sz_Win32ApiFcn_OleLoad
 D$ Sz_Win32ApiFcn_OleLoadFromStream
 D$ Sz_Win32ApiFcn_OleLoadPicture
 D$ Sz_Win32ApiFcn_OleLoadPictureEx
 D$ Sz_Win32ApiFcn_OleLoadPictureFile
 D$ Sz_Win32ApiFcn_OleLoadPictureFileEx
 D$ Sz_Win32ApiFcn_OleLoadPicturePath
 D$ Sz_Win32ApiFcn_OleLockRunning
 D$ Sz_Win32ApiFcn_OleMetafilePictFromIconAndLabel
 D$ Sz_Win32ApiFcn_OleNoteObjectVisible
 D$ Sz_Win32ApiFcn_OleQueryCreateFromData
 D$ Sz_Win32ApiFcn_OleQueryLinkFromData
 D$ Sz_Win32ApiFcn_OleRegEnumFormatEtc
 D$ Sz_Win32ApiFcn_OleRegEnumVerbs
 D$ Sz_Win32ApiFcn_OleRegGetMiscStatus
 D$ Sz_Win32ApiFcn_OleRegGetUserType
 D$ Sz_Win32ApiFcn_OleRun
 D$ Sz_Win32ApiFcn_OleSave
 D$ Sz_Win32ApiFcn_OleSavePictureFile
 D$ Sz_Win32ApiFcn_OleSaveToStream
 D$ Sz_Win32ApiFcn_OleSaveToStreamEx
 D$ Sz_Win32ApiFcn_OleSetAutoConvert
 D$ Sz_Win32ApiFcn_OleSetClipboard
 D$ Sz_Win32ApiFcn_OleSetContainedObject
 D$ Sz_Win32ApiFcn_OleSetMenuDescriptor
 D$ Sz_Win32ApiFcn_OleTranslateAccelerator
 D$ Sz_Win32ApiFcn_OleTranslateColor
 D$ Sz_Win32ApiFcn_OleUIAddVerbMenu
 D$ Sz_Win32ApiFcn_OleUIAddVerbMenuA
 D$ Sz_Win32ApiFcn_OleUIBusy
 D$ Sz_Win32ApiFcn_OleUIBusyA
 D$ Sz_Win32ApiFcn_OleUICanConvertOrActivateAs
 D$ Sz_Win32ApiFcn_OleUIChangeIcon
 D$ Sz_Win32ApiFcn_OleUIChangeIconA
 D$ Sz_Win32ApiFcn_OleUIChangeSourceA
 D$ Sz_Win32ApiFcn_OleUIConvert
 D$ Sz_Win32ApiFcn_OleUIConvertA
 D$ Sz_Win32ApiFcn_OleUIEditLinks
 D$ Sz_Win32ApiFcn_OleUIEditLinksA
 D$ Sz_Win32ApiFcn_OleUIInsertObject
 D$ Sz_Win32ApiFcn_OleUIInsertObjectA
 D$ Sz_Win32ApiFcn_OleUIObjectPropertiesA
 D$ Sz_Win32ApiFcn_OleUIPasteSpecial
 D$ Sz_Win32ApiFcn_OleUIPasteSpecialA
 D$ Sz_Win32ApiFcn_OleUIUpdateLinks
 D$ Sz_Win32ApiFcn_OleUIUpdateLinksA
 D$ Sz_Win32ApiFcn_OleUninitialize
 D$ Sz_Win32ApiFcn_OnlineClusterGroup
 D$ Sz_Win32ApiFcn_OnlineClusterResource
 D$ Sz_Win32ApiFcn_OpenAndMapFileForRead
 D$ Sz_Win32ApiFcn_OpenBackupEventLogA
 D$ Sz_Win32ApiFcn_OpenClipboard
 D$ Sz_Win32ApiFcn_OpenCluster
 D$ Sz_Win32ApiFcn_OpenClusterGroup
 D$ Sz_Win32ApiFcn_OpenClusterNetInterface
 D$ Sz_Win32ApiFcn_OpenClusterNetwork
 D$ Sz_Win32ApiFcn_OpenClusterNode
 D$ Sz_Win32ApiFcn_OpenClusterResource
 D$ Sz_Win32ApiFcn_OpenColorProfileA
 D$ Sz_Win32ApiFcn_OpenDesktopA
 D$ Sz_Win32ApiFcn_OpenDriver
 D$ Sz_Win32ApiFcn_OpenEventA
 D$ Sz_Win32ApiFcn_OpenEventLogA
 D$ Sz_Win32ApiFcn_OpenFile
 D$ Sz_Win32ApiFcn_OpenFileMappingA
 D$ Sz_Win32ApiFcn_OpenIcon
 D$ Sz_Win32ApiFcn_OpenIMsgOnIStg
 D$ Sz_Win32ApiFcn_OpenIMsgSession
 D$ Sz_Win32ApiFcn_OpenInputDesktop
 D$ Sz_Win32ApiFcn_OpenJobObjectA
 D$ Sz_Win32ApiFcn_OpenMutexA
 D$ Sz_Win32ApiFcn_OpenNtmsNotification
 D$ Sz_Win32ApiFcn_OpenNtmsSessionA
 D$ Sz_Win32ApiFcn_OpenOrCreateStream
 D$ Sz_Win32ApiFcn_OpenPrinterA
 D$ Sz_Win32ApiFcn_OpenProcess
 D$ Sz_Win32ApiFcn_OpenProcessToken
 D$ Sz_Win32ApiFcn_OpenProfileUserMapping
 D$ Sz_Win32ApiFcn_OpenRawA
 D$ Sz_Win32ApiFcn_OpenSCManagerA
 D$ Sz_Win32ApiFcn_OpenSemaphoreA
 D$ Sz_Win32ApiFcn_OpenServiceA
 D$ Sz_Win32ApiFcn_OpenStream
 D$ Sz_Win32ApiFcn_OpenStreamOnFile
 D$ Sz_Win32ApiFcn_OpenThreadToken
 D$ Sz_Win32ApiFcn_OpenTnefStream
 D$ Sz_Win32ApiFcn_OpenTnefStreamEx
 D$ Sz_Win32ApiFcn_OpenWaitableTimerA
 D$ Sz_Win32ApiFcn_OpenWindowStationA
 D$ Sz_Win32ApiFcn_OssX509SpcIndirectDataContentDecode
 D$ Sz_Win32ApiFcn_OssX509SpcIndirectDataContentEncode
 D$ Sz_Win32ApiFcn_OutOfMemory
 D$ Sz_Win32ApiFcn_OutputDebugStringA
 D$ Sz_Win32ApiFcn_PackDDElParam
 D$ Sz_Win32ApiFcn_PageSetupDlgA
 D$ Sz_Win32ApiFcn_PaintDesktop
 D$ Sz_Win32ApiFcn_PaintRgn
 D$ Sz_Win32ApiFcn_ParseX509EncodedCertificateForListBoxEntry
 D$ Sz_Win32ApiFcn_PatBlt
 D$ Sz_Win32ApiFcn_PathAddBackslashA
 D$ Sz_Win32ApiFcn_PathAddExtensionA
 D$ Sz_Win32ApiFcn_PathAppendA
 D$ Sz_Win32ApiFcn_PathBuildRootA
 D$ Sz_Win32ApiFcn_PathCanonicalizeA
 D$ Sz_Win32ApiFcn_PathCombineA
 D$ Sz_Win32ApiFcn_PathCommonPrefixA
 D$ Sz_Win32ApiFcn_PathCompactPathA
 D$ Sz_Win32ApiFcn_PathCompactPathExA
 D$ Sz_Win32ApiFcn_PathCreateFromUrlA
 D$ Sz_Win32ApiFcn_PathFileExistsA
 D$ Sz_Win32ApiFcn_PathFindExtensionA
 D$ Sz_Win32ApiFcn_PathFindFileNameA
 D$ Sz_Win32ApiFcn_PathFindNextComponentA
 D$ Sz_Win32ApiFcn_PathFindOnPathA
 D$ Sz_Win32ApiFcn_PathGetArgsA
 D$ Sz_Win32ApiFcn_PathGetCharTypeA
 D$ Sz_Win32ApiFcn_PathGetDriveNumberA
 D$ Sz_Win32ApiFcn_PathIsContentTypeA
 D$ Sz_Win32ApiFcn_PathIsDirectoryA
 D$ Sz_Win32ApiFcn_PathIsFileSpecA
 D$ Sz_Win32ApiFcn_PathIsPrefixA
 D$ Sz_Win32ApiFcn_PathIsRelativeA
 D$ Sz_Win32ApiFcn_PathIsRootA
 D$ Sz_Win32ApiFcn_PathIsSameRootA
 D$ Sz_Win32ApiFcn_PathIsSystemFolderA
 D$ Sz_Win32ApiFcn_PathIsUNCA
 D$ Sz_Win32ApiFcn_PathIsUNCServerA
 D$ Sz_Win32ApiFcn_PathIsUNCServerShareA
 D$ Sz_Win32ApiFcn_PathIsURLA
 D$ Sz_Win32ApiFcn_PathMakePrettyA
 D$ Sz_Win32ApiFcn_PathMakeSystemFolderA
 D$ Sz_Win32ApiFcn_PathMatchSpecA
 D$ Sz_Win32ApiFcn_PathParseIconLocationA
 D$ Sz_Win32ApiFcn_PathQuoteSpacesA
 D$ Sz_Win32ApiFcn_PathRelativePathToA
 D$ Sz_Win32ApiFcn_PathRemoveArgsA
 D$ Sz_Win32ApiFcn_PathRemoveBackslashA
 D$ Sz_Win32ApiFcn_PathRemoveBlanksA
 D$ Sz_Win32ApiFcn_PathRemoveExtensionA
 D$ Sz_Win32ApiFcn_PathRemoveFileSpecA
 D$ Sz_Win32ApiFcn_PathRenameExtensionA
 D$ Sz_Win32ApiFcn_PathSearchAndQualifyA
 D$ Sz_Win32ApiFcn_PathSetDlgItemPathA
 D$ Sz_Win32ApiFcn_PathSkipRootA
 D$ Sz_Win32ApiFcn_PathStripPathA
 D$ Sz_Win32ApiFcn_PathStripToRootA
 D$ Sz_Win32ApiFcn_PathToRegion
 D$ Sz_Win32ApiFcn_PathUnmakeSystemFolderA
 D$ Sz_Win32ApiFcn_PathUnquoteSpacesA
 D$ Sz_Win32ApiFcn_PauseClusterNode
 D$ Sz_Win32ApiFcn_PdhAddCounterA
 D$ Sz_Win32ApiFcn_PdhBrowseCountersA
 D$ Sz_Win32ApiFcn_PdhCalculateCounterFromRawValue
 D$ Sz_Win32ApiFcn_PdhCloseLog
 D$ Sz_Win32ApiFcn_PdhCloseQuery
 D$ Sz_Win32ApiFcn_PdhCollectQueryData
 D$ Sz_Win32ApiFcn_PdhCollectQueryDataEx
 D$ Sz_Win32ApiFcn_PdhComputeCounterStatistics
 D$ Sz_Win32ApiFcn_PdhConnectMachineA
 D$ Sz_Win32ApiFcn_PdhDecodeWmiPathA
 D$ Sz_Win32ApiFcn_PdhEncodeWmiPathA
 D$ Sz_Win32ApiFcn_PdhEnumMachinesA
 D$ Sz_Win32ApiFcn_PdhEnumObjectItemsA
 D$ Sz_Win32ApiFcn_PdhEnumObjectsA
 D$ Sz_Win32ApiFcn_PdhExpandCounterPathA
 D$ Sz_Win32ApiFcn_PdhFormatFromRawValue
 D$ Sz_Win32ApiFcn_PdhGetCounterInfoA
 D$ Sz_Win32ApiFcn_PdhGetCounterTimeBase
 D$ Sz_Win32ApiFcn_PdhGetDataSourceTimeRangeA
 D$ Sz_Win32ApiFcn_PdhGetDefaultPerfCounterA
 D$ Sz_Win32ApiFcn_PdhGetDefaultPerfObjectA
 D$ Sz_Win32ApiFcn_PdhGetDllVersion
 D$ Sz_Win32ApiFcn_PdhGetFormattedCounterArrayA
 D$ Sz_Win32ApiFcn_PdhGetFormattedCounterValue
 D$ Sz_Win32ApiFcn_PdhGetLogFileSize
 D$ Sz_Win32ApiFcn_PdhGetRawCounterArrayA
 D$ Sz_Win32ApiFcn_PdhGetRawCounterValue
 D$ Sz_Win32ApiFcn_PdhIsRealTimeQuery
 D$ Sz_Win32ApiFcn_PdhLogServiceCommandA
 D$ Sz_Win32ApiFcn_PdhLogServiceControlA
 D$ Sz_Win32ApiFcn_PdhLookupPerfIndexByNameA
 D$ Sz_Win32ApiFcn_PdhLookupPerfNameByIndexA
 D$ Sz_Win32ApiFcn_PdhMakeCounterPathA
 D$ Sz_Win32ApiFcn_PdhOpenLogA
 D$ Sz_Win32ApiFcn_PdhOpenQueryA
 D$ Sz_Win32ApiFcn_PdhParseCounterPathA
 D$ Sz_Win32ApiFcn_PdhParseInstanceNameA
 D$ Sz_Win32ApiFcn_PdhReadRawLogRecord
 D$ Sz_Win32ApiFcn_PdhRemoveCounter
 D$ Sz_Win32ApiFcn_PdhSelectDataSourceA
 D$ Sz_Win32ApiFcn_PdhSetCounterScaleFactor
 D$ Sz_Win32ApiFcn_PdhSetQueryTimeRange
 D$ Sz_Win32ApiFcn_PdhUpdateLogA
 D$ Sz_Win32ApiFcn_PdhValidatePathA
 D$ Sz_Win32ApiFcn_PdhVbAddCounter
 D$ Sz_Win32ApiFcn_PdhVbCreateCounterPathList
 D$ Sz_Win32ApiFcn_PdhVbGetCounterPathElements
 D$ Sz_Win32ApiFcn_PdhVbGetCounterPathFromList
 D$ Sz_Win32ApiFcn_PdhVbGetDoubleCounterValue
 D$ Sz_Win32ApiFcn_PdhVbGetOneCounterPath
 D$ Sz_Win32ApiFcn_PdhVbIsGoodStatus
 D$ Sz_Win32ApiFcn_PdhVbOpenQuery
 D$ Sz_Win32ApiFcn_PeekConsoleInputA
 D$ Sz_Win32ApiFcn_PeekMessageA
 D$ Sz_Win32ApiFcn_PeekNamedPipe
 D$ Sz_Win32ApiFcn_PeekPenInput
 D$ Sz_Win32ApiFcn_PenDataFromBuffer
 D$ Sz_Win32ApiFcn_PenDataToBuffer
 D$ Sz_Win32ApiFcn_pentagon
 D$ Sz_Win32ApiFcn_perpnorm
 D$ Sz_Win32ApiFcn_phoneClose
 D$ Sz_Win32ApiFcn_phoneConfigDialogA
 D$ Sz_Win32ApiFcn_phoneDevSpecific
 D$ Sz_Win32ApiFcn_phoneGetButtonInfoA
 D$ Sz_Win32ApiFcn_phoneGetData
 D$ Sz_Win32ApiFcn_phoneGetDevCapsA
 D$ Sz_Win32ApiFcn_phoneGetDisplay
 D$ Sz_Win32ApiFcn_phoneGetGain
 D$ Sz_Win32ApiFcn_phoneGetHookSwitch
 D$ Sz_Win32ApiFcn_phoneGetIconA
 D$ Sz_Win32ApiFcn_phoneGetIDA
 D$ Sz_Win32ApiFcn_phoneGetLamp
 D$ Sz_Win32ApiFcn_phoneGetMessage
 D$ Sz_Win32ApiFcn_phoneGetRing
 D$ Sz_Win32ApiFcn_phoneGetStatusA
 D$ Sz_Win32ApiFcn_phoneGetStatusMessages
 D$ Sz_Win32ApiFcn_phoneGetVolume
 D$ Sz_Win32ApiFcn_phoneInitialize
 D$ Sz_Win32ApiFcn_phoneInitializeExA
 D$ Sz_Win32ApiFcn_phoneNegotiateAPIVersion
 D$ Sz_Win32ApiFcn_phoneNegotiateExtVersion
 D$ Sz_Win32ApiFcn_phoneOpen
 D$ Sz_Win32ApiFcn_phoneSetButtonInfoA
 D$ Sz_Win32ApiFcn_phoneSetData
 D$ Sz_Win32ApiFcn_phoneSetDisplay
 D$ Sz_Win32ApiFcn_phoneSetGain
 D$ Sz_Win32ApiFcn_phoneSetHookSwitch
 D$ Sz_Win32ApiFcn_phoneSetLamp
 D$ Sz_Win32ApiFcn_phoneSetRing
 D$ Sz_Win32ApiFcn_phoneSetStatusMessages
 D$ Sz_Win32ApiFcn_phoneSetVolume
 D$ Sz_Win32ApiFcn_phoneShutdown
 D$ Sz_Win32ApiFcn_Pie
 D$ Sz_Win32ApiFcn_PixelFormatDescriptorFromDc
 D$ Sz_Win32ApiFcn_PlayEnhMetaFile
 D$ Sz_Win32ApiFcn_PlayEnhMetaFileRecord
 D$ Sz_Win32ApiFcn_PlayGdiScriptOnPrinterIC
 D$ Sz_Win32ApiFcn_PlayMetaFile
 D$ Sz_Win32ApiFcn_PlayMetaFileRecord
 D$ Sz_Win32ApiFcn_PlaySoundA
 D$ Sz_Win32ApiFcn_PlgBlt
 D$ Sz_Win32ApiFcn_poll
 D$ Sz_Win32ApiFcn_PolyBezier
 D$ Sz_Win32ApiFcn_PolyBezierTo
 D$ Sz_Win32ApiFcn_PolyDraw
 D$ Sz_Win32ApiFcn_Polygon
 D$ Sz_Win32ApiFcn_Polyline
 D$ Sz_Win32ApiFcn_PolylineTo
 D$ Sz_Win32ApiFcn_PolyPatBlt
 D$ Sz_Win32ApiFcn_PolyPolygon
 D$ Sz_Win32ApiFcn_PolyPolyline
 D$ Sz_Win32ApiFcn_PolyTextOutA
 D$ Sz_Win32ApiFcn_PostComponentError
 D$ Sz_Win32ApiFcn_PostMessageA
 D$ Sz_Win32ApiFcn_PostODBCComponentError
 D$ Sz_Win32ApiFcn_PostODBCError
 D$ Sz_Win32ApiFcn_PostQueuedCompletionStatus
 D$ Sz_Win32ApiFcn_PostQuitMessage
 D$ Sz_Win32ApiFcn_PostThreadMessageA
 D$ Sz_Win32ApiFcn_PpropFindProp
 D$ Sz_Win32ApiFcn_PrepareTape
 D$ Sz_Win32ApiFcn_PrintDlgA
 D$ Sz_Win32ApiFcn_PrinterMessageBoxA
 D$ Sz_Win32ApiFcn_PrinterProperties
 D$ Sz_Win32ApiFcn_PrivilegeCheck
 D$ Sz_Win32ApiFcn_PrivilegedServiceAuditAlarmA
 D$ Sz_Win32ApiFcn_Process32First
 D$ Sz_Win32ApiFcn_Process32Next
 D$ Sz_Win32ApiFcn_ProcessHRC
 D$ Sz_Win32ApiFcn_ProgIDFromCLSID
 D$ Sz_Win32ApiFcn_PropCopyMore
 D$ Sz_Win32ApiFcn_PropertySheetA
 D$ Sz_Win32ApiFcn_PropStgNameToFmtId
 D$ Sz_Win32ApiFcn_PropSysAllocString
 D$ Sz_Win32ApiFcn_PropSysFreeString
 D$ Sz_Win32ApiFcn_PropVariantClear
 D$ Sz_Win32ApiFcn_PropVariantCopy
 D$ Sz_Win32ApiFcn_PropVariantToAdsType
 D$ Sz_Win32ApiFcn_pSetupDiGetDeviceInfoContext
 D$ Sz_Win32ApiFcn_pSetupDirectoryIdToPath
 D$ Sz_Win32ApiFcn_pSetupDiSetDeviceInfoContext
 D$ Sz_Win32ApiFcn_pSetupGetField
 D$ Sz_Win32ApiFcn_pSetupGetOsLoaderDriveAndPath
 D$ Sz_Win32ApiFcn_pSetupGetVersionDatum
 D$ Sz_Win32ApiFcn_pSetupGuidFromString
 D$ Sz_Win32ApiFcn_pSetupIsGuidNull
 D$ Sz_Win32ApiFcn_pSetupMakeSurePathExists
 D$ Sz_Win32ApiFcn_pSetupSetSystemSourcePath
 D$ Sz_Win32ApiFcn_pSetupStringFromGuid
 D$ Sz_Win32ApiFcn_PtInRect
 D$ Sz_Win32ApiFcn_PtInRegion
 D$ Sz_Win32ApiFcn_PtVisible
 D$ Sz_Win32ApiFcn_PulseEvent
 D$ Sz_Win32ApiFcn_PurgeComm
 D$ Sz_Win32ApiFcn_putmsg
 D$ Sz_Win32ApiFcn_QueryDosDeviceA
 D$ Sz_Win32ApiFcn_QueryInformationJobObject
 D$ Sz_Win32ApiFcn_QueryMultiSzValueToArray
 D$ Sz_Win32ApiFcn_QueryPathOfRegTypeLib
 D$ Sz_Win32ApiFcn_QueryPerformanceCounter
 D$ Sz_Win32ApiFcn_QueryPerformanceFrequency
 D$ Sz_Win32ApiFcn_QueryRecoveryAgentsA
 D$ Sz_Win32ApiFcn_QueryRegistryValue
 D$ Sz_Win32ApiFcn_QueryRemoteFonts
 D$ Sz_Win32ApiFcn_QueryServiceConfig2A
 D$ Sz_Win32ApiFcn_QueryServiceConfigA
 D$ Sz_Win32ApiFcn_QueryServiceLockStatusA
 D$ Sz_Win32ApiFcn_QueryServiceObjectSecurity
 D$ Sz_Win32ApiFcn_QueryServiceStatus
 D$ Sz_Win32ApiFcn_QuerySpoolMode
 D$ Sz_Win32ApiFcn_QueryWin31IniFilesMappedToRegistry
 D$ Sz_Win32ApiFcn_QueryWindows31FilesMigration
 D$ Sz_Win32ApiFcn_QueueUserAPC
 D$ Sz_Win32ApiFcn_QueueWorkItem
 D$ Sz_Win32ApiFcn_RaiseException
 D$ Sz_Win32ApiFcn_RasAdminCompressPhoneNumber
 D$ Sz_Win32ApiFcn_RasAdminDLLInit
 D$ Sz_Win32ApiFcn_RasAdminFreeBuffer
 D$ Sz_Win32ApiFcn_RasAdminGetErrorString
 D$ Sz_Win32ApiFcn_RasAdminGetUserAccountServer
 D$ Sz_Win32ApiFcn_RasAdminGetUserParms
 D$ Sz_Win32ApiFcn_RasAdminPortClearStatistics
 D$ Sz_Win32ApiFcn_RasAdminPortDisconnect
 D$ Sz_Win32ApiFcn_RasAdminPortEnum
 D$ Sz_Win32ApiFcn_RasAdminPortGetInfo
 D$ Sz_Win32ApiFcn_RasAdminServerGetInfo
 D$ Sz_Win32ApiFcn_RasAdminSetUserParms
 D$ Sz_Win32ApiFcn_RasAdminUserGetInfo
 D$ Sz_Win32ApiFcn_RasAdminUserSetInfo
 D$ Sz_Win32ApiFcn_RasAutodialAddressToNetwork
 D$ Sz_Win32ApiFcn_RasAutodialDisableDlgA
 D$ Sz_Win32ApiFcn_RasAutodialEntryToNetwork
 D$ Sz_Win32ApiFcn_RasAutodialQueryDlgA
 D$ Sz_Win32ApiFcn_RasConnectionNotificationA
 D$ Sz_Win32ApiFcn_RasCreatePhonebookEntryA
 D$ Sz_Win32ApiFcn_RasDeleteEntryA
 D$ Sz_Win32ApiFcn_RasDialA
 D$ Sz_Win32ApiFcn_RasDialDlgA
 D$ Sz_Win32ApiFcn_RasDialWow
 D$ Sz_Win32ApiFcn_RasEditPhonebookEntryA
 D$ Sz_Win32ApiFcn_RasEntryDlgA
 D$ Sz_Win32ApiFcn_RasEnumAutodialAddressesA
 D$ Sz_Win32ApiFcn_RasEnumConnectionsA
 D$ Sz_Win32ApiFcn_RasEnumConnectionsWow
 D$ Sz_Win32ApiFcn_RasEnumDevicesA
 D$ Sz_Win32ApiFcn_RasEnumEntriesA
 D$ Sz_Win32ApiFcn_RasEnumEntriesWow
 D$ Sz_Win32ApiFcn_RasGetAutodialAddressA
 D$ Sz_Win32ApiFcn_RasGetAutodialEnableA
 D$ Sz_Win32ApiFcn_RasGetAutodialParamA
 D$ Sz_Win32ApiFcn_RasGetConnectResponse
 D$ Sz_Win32ApiFcn_RasGetConnectStatusA
 D$ Sz_Win32ApiFcn_RasGetConnectStatusWow
 D$ Sz_Win32ApiFcn_RasGetCountryInfoA
 D$ Sz_Win32ApiFcn_RasGetCredentialsA
 D$ Sz_Win32ApiFcn_RasGetEntryDialParamsA
 D$ Sz_Win32ApiFcn_RasGetEntryPropertiesA
 D$ Sz_Win32ApiFcn_RasGetErrorStringA
 D$ Sz_Win32ApiFcn_RasGetErrorStringWow
 D$ Sz_Win32ApiFcn_RasGetHport
 D$ Sz_Win32ApiFcn_RasGetProjectionInfoA
 D$ Sz_Win32ApiFcn_RasGetSubEntryHandleA
 D$ Sz_Win32ApiFcn_RasGetSubEntryPropertiesA
 D$ Sz_Win32ApiFcn_RasHangUpA
 D$ Sz_Win32ApiFcn_RasHangUpWow
 D$ Sz_Win32ApiFcn_RasIsRouterConnection
 D$ Sz_Win32ApiFcn_RasMonitorDlgA
 D$ Sz_Win32ApiFcn_RasPhonebookDlgA
 D$ Sz_Win32ApiFcn_RasRenameEntryA
 D$ Sz_Win32ApiFcn_RasSetAutodialAddressA
 D$ Sz_Win32ApiFcn_RasSetAutodialEnableA
 D$ Sz_Win32ApiFcn_RasSetAutodialParamA
 D$ Sz_Win32ApiFcn_RasSetCredentialsA
 D$ Sz_Win32ApiFcn_RasSetEntryDialParamsA
 D$ Sz_Win32ApiFcn_RasSetEntryPropertiesA
 D$ Sz_Win32ApiFcn_RasSetOldPassword
 D$ Sz_Win32ApiFcn_RasSetSubEntryPropertiesA
 D$ Sz_Win32ApiFcn_RasValidateEntryNameA
 D$ Sz_Win32ApiFcn_RatingAccessDeniedDialog
 D$ Sz_Win32ApiFcn_RatingAccessDeniedDialog2
 D$ Sz_Win32ApiFcn_RatingAddPropertyPages
 D$ Sz_Win32ApiFcn_RatingCheckUserAccess
 D$ Sz_Win32ApiFcn_RatingEnable
 D$ Sz_Win32ApiFcn_RatingEnabledQuery
 D$ Sz_Win32ApiFcn_RatingFreeDetails
 D$ Sz_Win32ApiFcn_RatingInit
 D$ Sz_Win32ApiFcn_RatingObtainCancel
 D$ Sz_Win32ApiFcn_RatingObtainQuery
 D$ Sz_Win32ApiFcn_RatingSetupUI
 D$ Sz_Win32ApiFcn_RawImageClose
 D$ Sz_Win32ApiFcn_RawImageGetData
 D$ Sz_Win32ApiFcn_RawImageGetRow
 D$ Sz_Win32ApiFcn_rcmd
 D$ Sz_Win32ApiFcn_ReadAsciiOrUnicodeTextFile
 D$ Sz_Win32ApiFcn_ReadClassStg
 D$ Sz_Win32ApiFcn_ReadClassStm
 D$ Sz_Win32ApiFcn_ReadConsoleA
 D$ Sz_Win32ApiFcn_ReadConsoleInputA
 D$ Sz_Win32ApiFcn_ReadConsoleInputExA
 D$ Sz_Win32ApiFcn_ReadConsoleOutputA
 D$ Sz_Win32ApiFcn_ReadConsoleOutputAttribute
 D$ Sz_Win32ApiFcn_ReadConsoleOutputCharacterA
 D$ Sz_Win32ApiFcn_ReadEventLogA
 D$ Sz_Win32ApiFcn_ReadFile
 D$ Sz_Win32ApiFcn_ReadFileEx
 D$ Sz_Win32ApiFcn_ReadFileScatter
 D$ Sz_Win32ApiFcn_ReadFileVlm
 D$ Sz_Win32ApiFcn_ReadFmtUserTypeStg
 D$ Sz_Win32ApiFcn_ReadHWL
 D$ Sz_Win32ApiFcn_ReadInt
 D$ Sz_Win32ApiFcn_ReadOleStg
 D$ Sz_Win32ApiFcn_ReadPrinter
 D$ Sz_Win32ApiFcn_ReadProcessMemory
 D$ Sz_Win32ApiFcn_ReadProcessMemoryVlm
 D$ Sz_Win32ApiFcn_ReadRaw
 D$ Sz_Win32ApiFcn_ReadStringStream
 D$ Sz_Win32ApiFcn_ReadUrlCacheEntryStream
 D$ Sz_Win32ApiFcn_RealChildWindowFromPoint
 D$ Sz_Win32ApiFcn_RealGetWindowClassA
 D$ Sz_Win32ApiFcn_RealizePalette
 D$ Sz_Win32ApiFcn_RealizePaletteNow
 D$ Sz_Win32ApiFcn_ReallocADsMem
 D$ Sz_Win32ApiFcn_ReallocADsStr
 D$ Sz_Win32ApiFcn_RealScreenSaverProc
 D$ Sz_Win32ApiFcn_RealShellExecuteA
 D$ Sz_Win32ApiFcn_RealShellExecuteExA
 D$ Sz_Win32ApiFcn_ReBaseImage
 D$ Sz_Win32ApiFcn_recorditem
 D$ Sz_Win32ApiFcn_Rectangle
 D$ Sz_Win32ApiFcn_RectInRegion
 D$ Sz_Win32ApiFcn_RectVisible
 D$ Sz_Win32ApiFcn_recv
 D$ Sz_Win32ApiFcn_recvfrom
 D$ Sz_Win32ApiFcn_RedisplayPenData
 D$ Sz_Win32ApiFcn_RedrawWindow
 D$ Sz_Win32ApiFcn_RefreshInstalledTestList
 D$ Sz_Win32ApiFcn_RegCloseKey
 D$ Sz_Win32ApiFcn_RegConnectRegistryA
 D$ Sz_Win32ApiFcn_RegCreateKeyA
 D$ Sz_Win32ApiFcn_RegCreateKeyExA
 D$ Sz_Win32ApiFcn_RegCreateKeyExU
 D$ Sz_Win32ApiFcn_RegDeleteKeyA
 D$ Sz_Win32ApiFcn_RegDeleteValueA
 D$ Sz_Win32ApiFcn_RegDeleteValueU
 D$ Sz_Win32ApiFcn_RegenerateUserEnvironment
 D$ Sz_Win32ApiFcn_RegEnumKeyA
 D$ Sz_Win32ApiFcn_RegEnumKeyExA
 D$ Sz_Win32ApiFcn_RegEnumValueA
 D$ Sz_Win32ApiFcn_RegEnumValueU
 D$ Sz_Win32ApiFcn_RegFlushKey
 D$ Sz_Win32ApiFcn_RegGetKeySecurity
 D$ Sz_Win32ApiFcn_RegisterActiveObject
 D$ Sz_Win32ApiFcn_RegisterAllServers
 D$ Sz_Win32ApiFcn_RegisterBindStatusCallback
 D$ Sz_Win32ApiFcn_RegisterClassA
 D$ Sz_Win32ApiFcn_RegisterClassExA
 D$ Sz_Win32ApiFcn_RegisterClipboardFormatA
 D$ Sz_Win32ApiFcn_RegisterClusterNotify
 D$ Sz_Win32ApiFcn_RegisterCMMA
 D$ Sz_Win32ApiFcn_RegisterConsoleVDM
 D$ Sz_Win32ApiFcn_RegisterDeviceNotificationA
 D$ Sz_Win32ApiFcn_RegisterDialogClasses
 D$ Sz_Win32ApiFcn_RegisterDragDrop
 D$ Sz_Win32ApiFcn_RegisterEventSourceA
 D$ Sz_Win32ApiFcn_RegisterFormatEnumerator
 D$ Sz_Win32ApiFcn_RegisterHotKey
 D$ Sz_Win32ApiFcn_RegisterMediaTypeClass
 D$ Sz_Win32ApiFcn_RegisterMediaTypes
 D$ Sz_Win32ApiFcn_RegisterServiceCtrlHandlerA
 D$ Sz_Win32ApiFcn_RegisterTypeLib
 D$ Sz_Win32ApiFcn_RegisterWaitForInputIdle
 D$ Sz_Win32ApiFcn_RegisterWindowMessageA
 D$ Sz_Win32ApiFcn_RegisterWowBaseHandlers
 D$ Sz_Win32ApiFcn_RegisterWowExec
 D$ Sz_Win32ApiFcn_RegistryDelnode
 D$ Sz_Win32ApiFcn_RegLoadKeyA
 D$ Sz_Win32ApiFcn_RegNotifyChangeKeyValue
 D$ Sz_Win32ApiFcn_RegOpenKeyA
 D$ Sz_Win32ApiFcn_RegOpenKeyExA
 D$ Sz_Win32ApiFcn_RegOverridePredefKey
 D$ Sz_Win32ApiFcn_RegQueryInfoKeyA
 D$ Sz_Win32ApiFcn_RegQueryInfoKeyU
 D$ Sz_Win32ApiFcn_RegQueryMultipleValuesA
 D$ Sz_Win32ApiFcn_RegQueryValueA
 D$ Sz_Win32ApiFcn_RegQueryValueExA
 D$ Sz_Win32ApiFcn_RegQueryValueExU
 D$ Sz_Win32ApiFcn_RegReplaceKeyA
 D$ Sz_Win32ApiFcn_RegRestoreKeyA
 D$ Sz_Win32ApiFcn_RegSaveKeyA
 D$ Sz_Win32ApiFcn_RegSetKeySecurity
 D$ Sz_Win32ApiFcn_RegSetValueA
 D$ Sz_Win32ApiFcn_RegSetValueExA
 D$ Sz_Win32ApiFcn_RegSetValueExU
 D$ Sz_Win32ApiFcn_RegUnLoadKeyA
 D$ Sz_Win32ApiFcn_ReleaseBindInfo
 D$ Sz_Win32ApiFcn_ReleaseCapture
 D$ Sz_Win32ApiFcn_ReleaseDC
 D$ Sz_Win32ApiFcn_ReleaseMutex
 D$ Sz_Win32ApiFcn_ReleaseNtmsCleanerSlot
 D$ Sz_Win32ApiFcn_ReleaseSemaphore
 D$ Sz_Win32ApiFcn_ReleaseStaticEntries
 D$ Sz_Win32ApiFcn_ReleaseStgMedium
 D$ Sz_Win32ApiFcn_Remove_Symbol
 D$ Sz_Win32ApiFcn_RemoveClusterResourceDependency
 D$ Sz_Win32ApiFcn_RemoveClusterResourceNode
 D$ Sz_Win32ApiFcn_RemoveDirectoryA
 D$ Sz_Win32ApiFcn_RemoveFontMemResourceEx
 D$ Sz_Win32ApiFcn_RemoveFontResourceA
 D$ Sz_Win32ApiFcn_RemoveFontResourceExA
 D$ Sz_Win32ApiFcn_RemoveMenu
 D$ Sz_Win32ApiFcn_RemovePenDataStrokes
 D$ Sz_Win32ApiFcn_RemovePrivateCvSymbolic
 D$ Sz_Win32ApiFcn_RemovePrivateCvSymbolicEx
 D$ Sz_Win32ApiFcn_RemovePropA
 D$ Sz_Win32ApiFcn_RemoveRelocations
 D$ Sz_Win32ApiFcn_ReplaceTextA
 D$ Sz_Win32ApiFcn_ReplyMessage
 D$ Sz_Win32ApiFcn_ReportEventA
 D$ Sz_Win32ApiFcn_RequestWakeupLatency
 D$ Sz_Win32ApiFcn_ReserveNtmsCleanerSlot
 D$ Sz_Win32ApiFcn_ResetDCA
 D$ Sz_Win32ApiFcn_ResetEvent
 D$ Sz_Win32ApiFcn_ResetForRunList
 D$ Sz_Win32ApiFcn_ResetPrinterA
 D$ Sz_Win32ApiFcn_ResizePalette
 D$ Sz_Win32ApiFcn_ResizePenData
 D$ Sz_Win32ApiFcn_RestoreConnectionA0
 D$ Sz_Win32ApiFcn_RestoreDC
 D$ Sz_Win32ApiFcn_ResumeClusterNode
 D$ Sz_Win32ApiFcn_ResumeThread
 D$ Sz_Win32ApiFcn_ResUtilAddUnknownProperties
 D$ Sz_Win32ApiFcn_ResUtilDoIoctl
 D$ Sz_Win32ApiFcn_ResUtilDupParameterBlock
 D$ Sz_Win32ApiFcn_ResUtilDupString
 D$ Sz_Win32ApiFcn_ResUtilEnumPrivateProperties
 D$ Sz_Win32ApiFcn_ResUtilEnumProperties
 D$ Sz_Win32ApiFcn_ResUtilEnumResources
 D$ Sz_Win32ApiFcn_ResUtilFindDwordProperty
 D$ Sz_Win32ApiFcn_ResUtilFindSzProperty
 D$ Sz_Win32ApiFcn_ResUtilFreeParameterBlock
 D$ Sz_Win32ApiFcn_ResUtilGetAllProperties
 D$ Sz_Win32ApiFcn_ResUtilGetBinaryProperty
 D$ Sz_Win32ApiFcn_ResUtilGetBinaryValue
 D$ Sz_Win32ApiFcn_ResUtilGetDwordProperty
 D$ Sz_Win32ApiFcn_ResUtilGetDwordValue
 D$ Sz_Win32ApiFcn_ResUtilGetEnvironmentWithNetName
 D$ Sz_Win32ApiFcn_ResUtilGetMultiSzProperty
 D$ Sz_Win32ApiFcn_ResUtilGetPrivateProperties
 D$ Sz_Win32ApiFcn_ResUtilGetProperties
 D$ Sz_Win32ApiFcn_ResUtilGetPropertiesToParameterBlock
 D$ Sz_Win32ApiFcn_ResUtilGetProperty
 D$ Sz_Win32ApiFcn_ResUtilGetPropertySize
 D$ Sz_Win32ApiFcn_ResUtilGetResourceDependency
 D$ Sz_Win32ApiFcn_ResUtilGetResourceNameDependency
 D$ Sz_Win32ApiFcn_ResUtilGetSzProperty
 D$ Sz_Win32ApiFcn_ResUtilGetSzValue
 D$ Sz_Win32ApiFcn_ResUtilIsPathValid
 D$ Sz_Win32ApiFcn_ResUtilOpenDriver
 D$ Sz_Win32ApiFcn_ResUtilPropertyListFromParameterBlock
 D$ Sz_Win32ApiFcn_ResUtilResourcesEqual
 D$ Sz_Win32ApiFcn_ResUtilResourceTypesEqual
 D$ Sz_Win32ApiFcn_ResUtilSetBinaryValue
 D$ Sz_Win32ApiFcn_ResUtilSetDwordValue
 D$ Sz_Win32ApiFcn_ResUtilSetExpandSzValue
 D$ Sz_Win32ApiFcn_ResUtilSetMultiSzValue
 D$ Sz_Win32ApiFcn_ResUtilSetPrivatePropertyList
 D$ Sz_Win32ApiFcn_ResUtilSetPropertyParameterBlock
 D$ Sz_Win32ApiFcn_ResUtilSetPropertyTable
 D$ Sz_Win32ApiFcn_ResUtilSetSzValue
 D$ Sz_Win32ApiFcn_ResUtilStartResourceService
 D$ Sz_Win32ApiFcn_ResUtilStopResourceService
 D$ Sz_Win32ApiFcn_ResUtilStopService
 D$ Sz_Win32ApiFcn_ResUtilVerifyPrivatePropertyList
 D$ Sz_Win32ApiFcn_ResUtilVerifyPropertyTable
 D$ Sz_Win32ApiFcn_ResUtilVerifyResourceService
 D$ Sz_Win32ApiFcn_ResUtilVerifyService
 D$ Sz_Win32ApiFcn_RetreiveFileSecurity
 D$ Sz_Win32ApiFcn_RetrieveServiceConfig
 D$ Sz_Win32ApiFcn_RetrieveUrlCacheEntryFileA
 D$ Sz_Win32ApiFcn_RetrieveUrlCacheEntryStreamA
 D$ Sz_Win32ApiFcn_ReuseDDElParam
 D$ Sz_Win32ApiFcn_RevertToSelf
 D$ Sz_Win32ApiFcn_RevokeActiveObject
 D$ Sz_Win32ApiFcn_RevokeBindStatusCallback
 D$ Sz_Win32ApiFcn_RevokeDragDrop
 D$ Sz_Win32ApiFcn_RevokeFormatEnumerator
 D$ Sz_Win32ApiFcn_rexec
 D$ Sz_Win32ApiFcn_Ring_Literal
 D$ Sz_Win32ApiFcn_Ring_Match
 D$ Sz_Win32ApiFcn_RoundRect
 D$ Sz_Win32ApiFcn_RouterAssert
 D$ Sz_Win32ApiFcn_RouterEntryDlgA
 D$ Sz_Win32ApiFcn_RouterGetErrorStringA
 D$ Sz_Win32ApiFcn_RouterLogDeregisterA
 D$ Sz_Win32ApiFcn_RouterLogEventA
 D$ Sz_Win32ApiFcn_RouterLogEventDataA
 D$ Sz_Win32ApiFcn_RouterLogEventStringA
 D$ Sz_Win32ApiFcn_RouterLogRegisterA
 D$ Sz_Win32ApiFcn_ROUTINE
 D$ Sz_Win32ApiFcn_RpcAbortAsyncCall
 D$ Sz_Win32ApiFcn_RpcAsyncAbortCall
 D$ Sz_Win32ApiFcn_RpcAsyncCancelCall
 D$ Sz_Win32ApiFcn_RpcAsyncCompleteCall
 D$ Sz_Win32ApiFcn_RpcAsyncGetCallStatus
 D$ Sz_Win32ApiFcn_RpcAsyncInitializeHandle
 D$ Sz_Win32ApiFcn_RpcAsyncRegisterInfo
 D$ Sz_Win32ApiFcn_RpcBindingCopy
 D$ Sz_Win32ApiFcn_RpcBindingFree
 D$ Sz_Win32ApiFcn_RpcBindingFromStringBindingA
 D$ Sz_Win32ApiFcn_RpcBindingInqAuthClientA
 D$ Sz_Win32ApiFcn_RpcBindingInqAuthInfoA
 D$ Sz_Win32ApiFcn_RpcBindingInqAuthInfoExA
 D$ Sz_Win32ApiFcn_RpcBindingInqObject
 D$ Sz_Win32ApiFcn_RpcBindingInqOption
 D$ Sz_Win32ApiFcn_RpcBindingReset
 D$ Sz_Win32ApiFcn_RpcBindingServerFromClient
 D$ Sz_Win32ApiFcn_RpcBindingSetAuthInfoA
 D$ Sz_Win32ApiFcn_RpcBindingSetAuthInfoExA
 D$ Sz_Win32ApiFcn_RpcBindingSetObject
 D$ Sz_Win32ApiFcn_RpcBindingSetOption
 D$ Sz_Win32ApiFcn_RpcBindingToStringBindingA
 D$ Sz_Win32ApiFcn_RpcBindingVectorFree
 D$ Sz_Win32ApiFcn_RpcCancelAsyncCall
 D$ Sz_Win32ApiFcn_RpcCancelThread
 D$ Sz_Win32ApiFcn_RpcCompleteAsyncCall
 D$ Sz_Win32ApiFcn_RpcEpRegisterA
 D$ Sz_Win32ApiFcn_RpcEpRegisterNoReplaceA
 D$ Sz_Win32ApiFcn_RpcEpResolveBinding
 D$ Sz_Win32ApiFcn_RpcEpUnregister
 D$ Sz_Win32ApiFcn_RpcGetAsyncCallStatus
 D$ Sz_Win32ApiFcn_RpcIfIdVectorFree
 D$ Sz_Win32ApiFcn_RpcIfInqId
 D$ Sz_Win32ApiFcn_RpcImpersonateClient
 D$ Sz_Win32ApiFcn_RpcInitializeAsyncHandle
 D$ Sz_Win32ApiFcn_RpcMgmtBindingInqParameter
 D$ Sz_Win32ApiFcn_RpcMgmtBindingSetParameter
 D$ Sz_Win32ApiFcn_RpcMgmtEnableIdleCleanup
 D$ Sz_Win32ApiFcn_RpcMgmtEpEltInqBegin
 D$ Sz_Win32ApiFcn_RpcMgmtEpEltInqDone
 D$ Sz_Win32ApiFcn_RpcMgmtEpEltInqNextA
 D$ Sz_Win32ApiFcn_RpcMgmtEpUnregister
 D$ Sz_Win32ApiFcn_RpcMgmtInqComTimeout
 D$ Sz_Win32ApiFcn_RpcMgmtInqDefaultProtectLevel
 D$ Sz_Win32ApiFcn_RpcMgmtInqIfIds
 D$ Sz_Win32ApiFcn_RpcMgmtInqParameter
 D$ Sz_Win32ApiFcn_RpcMgmtInqServerPrincNameA
 D$ Sz_Win32ApiFcn_RpcMgmtInqStats
 D$ Sz_Win32ApiFcn_RpcMgmtIsServerListening
 D$ Sz_Win32ApiFcn_RpcMgmtSetAuthorizationFn
 D$ Sz_Win32ApiFcn_RpcMgmtSetCancelTimeout
 D$ Sz_Win32ApiFcn_RpcMgmtSetComTimeout
 D$ Sz_Win32ApiFcn_RpcMgmtSetParameter
 D$ Sz_Win32ApiFcn_RpcMgmtSetServerStackSize
 D$ Sz_Win32ApiFcn_RpcMgmtStatsVectorFree
 D$ Sz_Win32ApiFcn_RpcMgmtStopServerListening
 D$ Sz_Win32ApiFcn_RpcMgmtWaitServerListen
 D$ Sz_Win32ApiFcn_RpcNetworkInqProtseqsA
 D$ Sz_Win32ApiFcn_RpcNetworkIsProtseqValidA
 D$ Sz_Win32ApiFcn_RpcNsBindingExportA
 D$ Sz_Win32ApiFcn_RpcNsBindingImportBeginA
 D$ Sz_Win32ApiFcn_RpcNsBindingImportDone
 D$ Sz_Win32ApiFcn_RpcNsBindingImportNext
 D$ Sz_Win32ApiFcn_RpcNsBindingInqEntryNameA
 D$ Sz_Win32ApiFcn_RpcNsBindingLookupBeginA
 D$ Sz_Win32ApiFcn_RpcNsBindingLookupDone
 D$ Sz_Win32ApiFcn_RpcNsBindingLookupNext
 D$ Sz_Win32ApiFcn_RpcNsBindingSelect
 D$ Sz_Win32ApiFcn_RpcNsBindingUnexportA
 D$ Sz_Win32ApiFcn_RpcNsEntryExpandNameA
 D$ Sz_Win32ApiFcn_RpcNsEntryObjectInqBeginA
 D$ Sz_Win32ApiFcn_RpcNsEntryObjectInqDone
 D$ Sz_Win32ApiFcn_RpcNsEntryObjectInqNext
 D$ Sz_Win32ApiFcn_RpcNsGroupDeleteA
 D$ Sz_Win32ApiFcn_RpcNsGroupMbrAddA
 D$ Sz_Win32ApiFcn_RpcNsGroupMbrInqBeginA
 D$ Sz_Win32ApiFcn_RpcNsGroupMbrInqDone
 D$ Sz_Win32ApiFcn_RpcNsGroupMbrInqNextA
 D$ Sz_Win32ApiFcn_RpcNsGroupMbrRemoveA
 D$ Sz_Win32ApiFcn_RpcNsMgmtBindingUnexportA
 D$ Sz_Win32ApiFcn_RpcNsMgmtEntryCreateA
 D$ Sz_Win32ApiFcn_RpcNsMgmtEntryDeleteA
 D$ Sz_Win32ApiFcn_RpcNsMgmtEntryInqIfIdsA
 D$ Sz_Win32ApiFcn_RpcNsMgmtHandleSetExpAge
 D$ Sz_Win32ApiFcn_RpcNsMgmtInqExpAge
 D$ Sz_Win32ApiFcn_RpcNsMgmtSetExpAge
 D$ Sz_Win32ApiFcn_RpcNsProfileDeleteA
 D$ Sz_Win32ApiFcn_RpcNsProfileEltAddA
 D$ Sz_Win32ApiFcn_RpcNsProfileEltInqBeginA
 D$ Sz_Win32ApiFcn_RpcNsProfileEltInqDone
 D$ Sz_Win32ApiFcn_RpcNsProfileEltInqNextA
 D$ Sz_Win32ApiFcn_RpcNsProfileEltRemoveA
 D$ Sz_Win32ApiFcn_RpcObjectInqType
 D$ Sz_Win32ApiFcn_RpcObjectSetInqFn
 D$ Sz_Win32ApiFcn_RpcObjectSetType
 D$ Sz_Win32ApiFcn_RpcProtseqVectorFreeA
 D$ Sz_Win32ApiFcn_RpcRaiseException
 D$ Sz_Win32ApiFcn_RpcRegisterAsyncInfo
 D$ Sz_Win32ApiFcn_RpcRevertToSelf
 D$ Sz_Win32ApiFcn_RpcRevertToSelfEx
 D$ Sz_Win32ApiFcn_RpcServerInqBindings
 D$ Sz_Win32ApiFcn_RpcServerInqDefaultPrincNameA
 D$ Sz_Win32ApiFcn_RpcServerInqIf
 D$ Sz_Win32ApiFcn_RpcServerListen
 D$ Sz_Win32ApiFcn_RpcServerRegisterAuthInfoA
 D$ Sz_Win32ApiFcn_RpcServerRegisterIf
 D$ Sz_Win32ApiFcn_RpcServerRegisterIfEx
 D$ Sz_Win32ApiFcn_RpcServerTestCancel
 D$ Sz_Win32ApiFcn_RpcServerUnregisterIf
 D$ Sz_Win32ApiFcn_RpcServerUseAllProtseqs
 D$ Sz_Win32ApiFcn_RpcServerUseAllProtseqsEx
 D$ Sz_Win32ApiFcn_RpcServerUseAllProtseqsIf
 D$ Sz_Win32ApiFcn_RpcServerUseAllProtseqsIfEx
 D$ Sz_Win32ApiFcn_RpcServerUseProtseqA
 D$ Sz_Win32ApiFcn_RpcServerUseProtseqEpA
 D$ Sz_Win32ApiFcn_RpcServerUseProtseqEpExA
 D$ Sz_Win32ApiFcn_RpcServerUseProtseqExA
 D$ Sz_Win32ApiFcn_RpcServerUseProtseqIfA
 D$ Sz_Win32ApiFcn_RpcServerUseProtseqIfExA
 D$ Sz_Win32ApiFcn_RpcSmAllocate
 D$ Sz_Win32ApiFcn_RpcSmClientFree
 D$ Sz_Win32ApiFcn_RpcSmDestroyClientContext
 D$ Sz_Win32ApiFcn_RpcSmDisableAllocate
 D$ Sz_Win32ApiFcn_RpcSmEnableAllocate
 D$ Sz_Win32ApiFcn_RpcSmFree
 D$ Sz_Win32ApiFcn_RpcSmGetThreadHandle
 D$ Sz_Win32ApiFcn_RpcSmSetClientAllocFree
 D$ Sz_Win32ApiFcn_RpcSmSetThreadHandle
 D$ Sz_Win32ApiFcn_RpcSmSwapClientAllocFree
 D$ Sz_Win32ApiFcn_RpcSsAllocate
 D$ Sz_Win32ApiFcn_RpcSsDestroyClientContext
 D$ Sz_Win32ApiFcn_RpcSsDisableAllocate
 D$ Sz_Win32ApiFcn_RpcSsDontSerializeContext
 D$ Sz_Win32ApiFcn_RpcSsEnableAllocate
 D$ Sz_Win32ApiFcn_RpcSsFree
 D$ Sz_Win32ApiFcn_RpcSsGetThreadHandle
 D$ Sz_Win32ApiFcn_RpcSsSetClientAllocFree
 D$ Sz_Win32ApiFcn_RpcSsSetThreadHandle
 D$ Sz_Win32ApiFcn_RpcSsSwapClientAllocFree
 D$ Sz_Win32ApiFcn_RpcStringBindingComposeA
 D$ Sz_Win32ApiFcn_RpcStringBindingParseA
 D$ Sz_Win32ApiFcn_RpcStringFreeA
 D$ Sz_Win32ApiFcn_RpcTestCancel
 D$ Sz_Win32ApiFcn_rresvport
 D$ Sz_Win32ApiFcn_RTFSync
 D$ Sz_Win32ApiFcn_Rtl_Free
 D$ Sz_Win32ApiFcn_Rtl_Malloc
 D$ Sz_Win32ApiFcn_RtlFillMemory
 D$ Sz_Win32ApiFcn_RtlMoveMemory
 D$ Sz_Win32ApiFcn_RtlUnwind
 D$ Sz_Win32ApiFcn_RtlZeroMemory
 D$ Sz_Win32ApiFcn_RtmAddRoute
 D$ Sz_Win32ApiFcn_RtmBlockConvertRoutesToStatic
 D$ Sz_Win32ApiFcn_RtmBlockDeleteRoutes
 D$ Sz_Win32ApiFcn_RtmBlockSetRouteEnable
 D$ Sz_Win32ApiFcn_RtmCloseEnumerationHandle
 D$ Sz_Win32ApiFcn_RtmCreateEnumerationHandle
 D$ Sz_Win32ApiFcn_RtmCreateRouteTable
 D$ Sz_Win32ApiFcn_RtmDeleteRoute
 D$ Sz_Win32ApiFcn_RtmDeleteRouteTable
 D$ Sz_Win32ApiFcn_RtmDequeueRouteChangeMessage
 D$ Sz_Win32ApiFcn_RtmDeregisterClient
 D$ Sz_Win32ApiFcn_RtmEnumerateGetNextRoute
 D$ Sz_Win32ApiFcn_RtmGetFirstRoute
 D$ Sz_Win32ApiFcn_RtmGetNetworkCount
 D$ Sz_Win32ApiFcn_RtmGetNextRoute
 D$ Sz_Win32ApiFcn_RtmGetRouteAge
 D$ Sz_Win32ApiFcn_RtmIsRoute
 D$ Sz_Win32ApiFcn_RtmRegisterClient
 D$ Sz_Win32ApiFcn_RunAutoTest
 D$ Sz_Win32ApiFcn_RunOnceUrlCache
 D$ Sz_Win32ApiFcn_RxNetAccessAdd
 D$ Sz_Win32ApiFcn_RxNetAccessDel
 D$ Sz_Win32ApiFcn_RxNetAccessEnum
 D$ Sz_Win32ApiFcn_RxNetAccessGetInfo
 D$ Sz_Win32ApiFcn_RxNetAccessGetUserPerms
 D$ Sz_Win32ApiFcn_RxNetAccessSetInfo
 D$ Sz_Win32ApiFcn_RxNetServerEnum
 D$ Sz_Win32ApiFcn_RxNetUserPasswordSet
 D$ Sz_Win32ApiFcn_s_ioctl
 D$ Sz_Win32ApiFcn_s_open
 D$ Sz_Win32ApiFcn_s_perror
 D$ Sz_Win32ApiFcn_SafeArrayAccessData
 D$ Sz_Win32ApiFcn_SafeArrayAllocData
 D$ Sz_Win32ApiFcn_SafeArrayAllocDescriptor
 D$ Sz_Win32ApiFcn_SafeArrayAllocDescriptorEx
 D$ Sz_Win32ApiFcn_SafeArrayCopy
 D$ Sz_Win32ApiFcn_SafeArrayCopyData
 D$ Sz_Win32ApiFcn_SafeArrayCreate
 D$ Sz_Win32ApiFcn_SafeArrayCreateEx
 D$ Sz_Win32ApiFcn_SafeArrayCreateVector
 D$ Sz_Win32ApiFcn_SafeArrayCreateVectorEx
 D$ Sz_Win32ApiFcn_SafeArrayDestroy
 D$ Sz_Win32ApiFcn_SafeArrayDestroyData
 D$ Sz_Win32ApiFcn_SafeArrayDestroyDescriptor
 D$ Sz_Win32ApiFcn_SafeArrayGetDim
 D$ Sz_Win32ApiFcn_SafeArrayGetElement
 D$ Sz_Win32ApiFcn_SafeArrayGetElemsize
 D$ Sz_Win32ApiFcn_SafeArrayGetIID
 D$ Sz_Win32ApiFcn_SafeArrayGetLBound
 D$ Sz_Win32ApiFcn_SafeArrayGetRecordInfo
 D$ Sz_Win32ApiFcn_SafeArrayGetUBound
 D$ Sz_Win32ApiFcn_SafeArrayGetVartype
 D$ Sz_Win32ApiFcn_SafeArrayLock
 D$ Sz_Win32ApiFcn_SafeArrayPtrOfIndex
 D$ Sz_Win32ApiFcn_SafeArrayPutElement
 D$ Sz_Win32ApiFcn_SafeArrayRedim
 D$ Sz_Win32ApiFcn_SafeArraySetIID
 D$ Sz_Win32ApiFcn_SafeArraySetRecordInfo
 D$ Sz_Win32ApiFcn_SafeArrayUnaccessData
 D$ Sz_Win32ApiFcn_SafeArrayUnlock
 D$ Sz_Win32ApiFcn_samepoint
 D$ Sz_Win32ApiFcn_SatisfyNtmsOperatorRequest
 D$ Sz_Win32ApiFcn_SaveDC
 D$ Sz_Win32ApiFcn_scalarmult
 D$ Sz_Win32ApiFcn_ScaleViewportExtEx
 D$ Sz_Win32ApiFcn_ScaleWindowExtEx
 D$ Sz_Win32ApiFcn_SCardAddReaderToGroupA
 D$ Sz_Win32ApiFcn_SCardBeginTransaction
 D$ Sz_Win32ApiFcn_SCardCancel
 D$ Sz_Win32ApiFcn_SCardConnectA
 D$ Sz_Win32ApiFcn_SCardControl
 D$ Sz_Win32ApiFcn_SCardDisconnect
 D$ Sz_Win32ApiFcn_SCardDlgExtendedError
 D$ Sz_Win32ApiFcn_SCardEndTransaction
 D$ Sz_Win32ApiFcn_SCardEstablishContext
 D$ Sz_Win32ApiFcn_SCardForgetCardTypeA
 D$ Sz_Win32ApiFcn_SCardForgetReaderA
 D$ Sz_Win32ApiFcn_SCardForgetReaderGroupA
 D$ Sz_Win32ApiFcn_SCardFreeMemory
 D$ Sz_Win32ApiFcn_SCardGetAttrib
 D$ Sz_Win32ApiFcn_SCardGetProviderIdA
 D$ Sz_Win32ApiFcn_SCardGetStatusChangeA
 D$ Sz_Win32ApiFcn_SCardIntroduceCardTypeA
 D$ Sz_Win32ApiFcn_SCardIntroduceReaderA
 D$ Sz_Win32ApiFcn_SCardIntroduceReaderGroupA
 D$ Sz_Win32ApiFcn_SCardListCardsA
 D$ Sz_Win32ApiFcn_SCardListInterfacesA
 D$ Sz_Win32ApiFcn_SCardListReaderGroupsA
 D$ Sz_Win32ApiFcn_SCardListReadersA
 D$ Sz_Win32ApiFcn_SCardLocateCardsA
 D$ Sz_Win32ApiFcn_SCardReconnect
 D$ Sz_Win32ApiFcn_SCardReleaseContext
 D$ Sz_Win32ApiFcn_SCardRemoveReaderFromGroupA
 D$ Sz_Win32ApiFcn_SCardSetAttrib
 D$ Sz_Win32ApiFcn_SCardState
 D$ Sz_Win32ApiFcn_SCardStatusA
 D$ Sz_Win32ApiFcn_SCardTransmit
 D$ Sz_Win32ApiFcn_ScBinFromHexBounded
 D$ Sz_Win32ApiFcn_ScCopyNotifications
 D$ Sz_Win32ApiFcn_ScCopyProps
 D$ Sz_Win32ApiFcn_ScCountNotifications
 D$ Sz_Win32ApiFcn_ScCountProps
 D$ Sz_Win32ApiFcn_ScCreateConversationIndex
 D$ Sz_Win32ApiFcn_ScDupPropset
 D$ Sz_Win32ApiFcn_ScGenerateMuid
 D$ Sz_Win32ApiFcn_ScheduleJob
 D$ Sz_Win32ApiFcn_ScInitMapiUtil
 D$ Sz_Win32ApiFcn_ScLocalPathFromUNC
 D$ Sz_Win32ApiFcn_ScreenSaverChangePassword
 D$ Sz_Win32ApiFcn_ScreenSaverConfigureDialog
 D$ Sz_Win32ApiFcn_ScreenSaverProc
 D$ Sz_Win32ApiFcn_ScreenToClient
 D$ Sz_Win32ApiFcn_ScRelocNotifications
 D$ Sz_Win32ApiFcn_ScRelocProps
 D$ Sz_Win32ApiFcn_ScrollChildren
 D$ Sz_Win32ApiFcn_ScrollConsoleScreenBufferA
 D$ Sz_Win32ApiFcn_ScrollDC
 D$ Sz_Win32ApiFcn_ScrollWindow
 D$ Sz_Win32ApiFcn_ScrollWindowEx
 D$ Sz_Win32ApiFcn_ScUNCFromLocalPath
 D$ Sz_Win32ApiFcn_SearchForInfFile
 D$ Sz_Win32ApiFcn_SearchPathA
 D$ Sz_Win32ApiFcn_SearchStatusCode
 D$ Sz_Win32ApiFcn_SearchTreeForFile
 D$ Sz_Win32ApiFcn_SeekFolder
 D$ Sz_Win32ApiFcn_SeekPrinter
 D$ Sz_Win32ApiFcn_select
 D$ Sz_Win32ApiFcn_SelectBrushLocal
 D$ Sz_Win32ApiFcn_SelectClipPath
 D$ Sz_Win32ApiFcn_SelectClipRgn
 D$ Sz_Win32ApiFcn_SelectCMM
 D$ Sz_Win32ApiFcn_SelectFontLocal
 D$ Sz_Win32ApiFcn_SelectObject
 D$ Sz_Win32ApiFcn_SelectPalette
 D$ Sz_Win32ApiFcn_send
 D$ Sz_Win32ApiFcn_SendDlgItemMessageA
 D$ Sz_Win32ApiFcn_SendDriverMessage
 D$ Sz_Win32ApiFcn_SendIMEMessageExA
 D$ Sz_Win32ApiFcn_SendInput
 D$ Sz_Win32ApiFcn_SendMessageA
 D$ Sz_Win32ApiFcn_SendMessageCallbackA
 D$ Sz_Win32ApiFcn_SendMessageTimeoutA
 D$ Sz_Win32ApiFcn_SendNotifyMessageA
 D$ Sz_Win32ApiFcn_sendto
 D$ Sz_Win32ApiFcn_serverTrapThread
 D$ Sz_Win32ApiFcn_ServiceHandler
 D$ Sz_Win32ApiFcn_ServiceMain
 D$ Sz_Win32ApiFcn_SetAbortProc
 D$ Sz_Win32ApiFcn_SetAclInformation
 D$ Sz_Win32ApiFcn_SetActiveWindow
 D$ Sz_Win32ApiFcn_SetAllocFailCount
 D$ Sz_Win32ApiFcn_SetAlphabetHRC
 D$ Sz_Win32ApiFcn_SetAlphabetPriorityHRC
 D$ Sz_Win32ApiFcn_SetArcDirection
 D$ Sz_Win32ApiFcn_SetArrayToMultiSzValue
 D$ Sz_Win32ApiFcn_SetAttribIMsgOnIStg
 D$ Sz_Win32ApiFcn_SetBitmapBits
 D$ Sz_Win32ApiFcn_SetBitmapDimensionEx
 D$ Sz_Win32ApiFcn_SetBkColor
 D$ Sz_Win32ApiFcn_SetBkMode
 D$ Sz_Win32ApiFcn_SetBoundsRect
 D$ Sz_Win32ApiFcn_SetBoxAlphabetHRC
 D$ Sz_Win32ApiFcn_SetBrushOrgEx
 D$ Sz_Win32ApiFcn_SetCapture
 D$ Sz_Win32ApiFcn_SetCaretBlinkTime
 D$ Sz_Win32ApiFcn_SetCaretPos
 D$ Sz_Win32ApiFcn_SetClassLongA
 D$ Sz_Win32ApiFcn_SetClassWord
 D$ Sz_Win32ApiFcn_SetClipboardData
 D$ Sz_Win32ApiFcn_SetClipboardViewer
 D$ Sz_Win32ApiFcn_SetClusterGroupName
 D$ Sz_Win32ApiFcn_SetClusterGroupNodeList
 D$ Sz_Win32ApiFcn_SetClusterName
 D$ Sz_Win32ApiFcn_SetClusterNetworkName
 D$ Sz_Win32ApiFcn_SetClusterNetworkPriorityOrder
 D$ Sz_Win32ApiFcn_SetClusterQuorumResource
 D$ Sz_Win32ApiFcn_SetClusterResourceName
 D$ Sz_Win32ApiFcn_SetColorAdjustment
 D$ Sz_Win32ApiFcn_SetColorProfileElement
 D$ Sz_Win32ApiFcn_SetColorProfileElementReference
 D$ Sz_Win32ApiFcn_SetColorProfileElementSize
 D$ Sz_Win32ApiFcn_SetColorProfileHeader
 D$ Sz_Win32ApiFcn_SetColorSpace
 D$ Sz_Win32ApiFcn_SetCommBreak
 D$ Sz_Win32ApiFcn_SetCommConfig
 D$ Sz_Win32ApiFcn_SetCommMask
 D$ Sz_Win32ApiFcn_SetCommState
 D$ Sz_Win32ApiFcn_SetCommTimeouts
 D$ Sz_Win32ApiFcn_SetComputerNameA
 D$ Sz_Win32ApiFcn_SetConsoleActiveScreenBuffer
 D$ Sz_Win32ApiFcn_SetConsoleCommandHistoryMode
 D$ Sz_Win32ApiFcn_SetConsoleCP
 D$ Sz_Win32ApiFcn_SetConsoleCtrlHandler
 D$ Sz_Win32ApiFcn_SetConsoleCursor
 D$ Sz_Win32ApiFcn_SetConsoleCursorInfo
 D$ Sz_Win32ApiFcn_SetConsoleCursorPosition
 D$ Sz_Win32ApiFcn_SetConsoleDisplayMode
 D$ Sz_Win32ApiFcn_SetConsoleFont
 D$ Sz_Win32ApiFcn_SetConsoleHardwareState
 D$ Sz_Win32ApiFcn_SetConsoleIcon
 D$ Sz_Win32ApiFcn_SetConsoleInputExeNameA
 D$ Sz_Win32ApiFcn_SetConsoleKeyShortcuts
 D$ Sz_Win32ApiFcn_SetConsoleMaximumWindowSize
 D$ Sz_Win32ApiFcn_SetConsoleMenuClose
 D$ Sz_Win32ApiFcn_SetConsoleMode
 D$ Sz_Win32ApiFcn_SetConsoleNumberOfCommandsA
 D$ Sz_Win32ApiFcn_SetConsoleOutputCP
 D$ Sz_Win32ApiFcn_SetConsolePalette
 D$ Sz_Win32ApiFcn_SetConsoleScreenBufferSize
 D$ Sz_Win32ApiFcn_SetConsoleTextAttribute
 D$ Sz_Win32ApiFcn_SetConsoleTitleA
 D$ Sz_Win32ApiFcn_SetConsoleWindowInfo
 D$ Sz_Win32ApiFcn_SetConvertStg
 D$ Sz_Win32ApiFcn_SetCriticalSectionSpinCount
 D$ Sz_Win32ApiFcn_SetCurrentDirectoryA
 D$ Sz_Win32ApiFcn_SetCursor
 D$ Sz_Win32ApiFcn_SetCursorPos
 D$ Sz_Win32ApiFcn_SetDCBrushColor
 D$ Sz_Win32ApiFcn_SetDCPenColor
 D$ Sz_Win32ApiFcn_SetDebugErrorLevel
 D$ Sz_Win32ApiFcn_SetDecompressionType
 D$ Sz_Win32ApiFcn_SetDefaultCommConfigA
 D$ Sz_Win32ApiFcn_SetDefaultPrinterA
 D$ Sz_Win32ApiFcn_SetDeskWallpaper
 D$ Sz_Win32ApiFcn_SetDeviceGammaRamp
 D$ Sz_Win32ApiFcn_SetDIBColorTable
 D$ Sz_Win32ApiFcn_SetDIBits
 D$ Sz_Win32ApiFcn_SetDIBitsToDevice
 D$ Sz_Win32ApiFcn_SetDlgItemInt
 D$ Sz_Win32ApiFcn_SetDlgItemTextA
 D$ Sz_Win32ApiFcn_SetDocumentBitStg
 D$ Sz_Win32ApiFcn_SetDoubleClickTime
 D$ Sz_Win32ApiFcn_SetEndOfFile
 D$ Sz_Win32ApiFcn_SetEnhMetaFileBits
 D$ Sz_Win32ApiFcn_SetEntriesInAccessListA
 D$ Sz_Win32ApiFcn_SetEntriesInAclA
 D$ Sz_Win32ApiFcn_SetEntriesInAuditListA
 D$ Sz_Win32ApiFcn_SetEnvironmentVariableA
 D$ Sz_Win32ApiFcn_seterrorfunc
 D$ Sz_Win32ApiFcn_SetErrorInfo
 D$ Sz_Win32ApiFcn_SetErrorMode
 D$ Sz_Win32ApiFcn_SetEvent
 D$ Sz_Win32ApiFcn_SetFileApisToANSI
 D$ Sz_Win32ApiFcn_SetFileApisToOEM
 D$ Sz_Win32ApiFcn_SetFileAttributesA
 D$ Sz_Win32ApiFcn_SetFilePointer
 D$ Sz_Win32ApiFcn_SetFileSecurityA
 D$ Sz_Win32ApiFcn_SetFileTime
 D$ Sz_Win32ApiFcn_SetFilters
 D$ Sz_Win32ApiFcn_SetFocus
 D$ Sz_Win32ApiFcn_SetFontEnumeration
 D$ Sz_Win32ApiFcn_SetForegroundWindow
 D$ Sz_Win32ApiFcn_SetFormA
 D$ Sz_Win32ApiFcn_SetGraphicsMode
 D$ Sz_Win32ApiFcn_SetGuideHRC
 D$ Sz_Win32ApiFcn_SetHandleCount
 D$ Sz_Win32ApiFcn_SetHandleInformation
 D$ Sz_Win32ApiFcn_sethostname
 D$ Sz_Win32ApiFcn_SetICMMode
 D$ Sz_Win32ApiFcn_SetICMProfileA
 D$ Sz_Win32ApiFcn_SetImageConfigInformation
 D$ Sz_Win32ApiFcn_SetInformationJobObject
 D$ Sz_Win32ApiFcn_SetInternationalHRC
 D$ Sz_Win32ApiFcn_SetIoCompletionProc
 D$ Sz_Win32ApiFcn_SetJobA
 D$ Sz_Win32ApiFcn_SetKernelObjectSecurity
 D$ Sz_Win32ApiFcn_SetKeyboardState
 D$ Sz_Win32ApiFcn_SetLastConsoleEventActive
 D$ Sz_Win32ApiFcn_SetLastError
 D$ Sz_Win32ApiFcn_SetLastErrorEx
 D$ Sz_Win32ApiFcn_SetLocaleInfoA
 D$ Sz_Win32ApiFcn_SetLocalTime
 D$ Sz_Win32ApiFcn_SetMagicColors
 D$ Sz_Win32ApiFcn_SetMailslotInfo
 D$ Sz_Win32ApiFcn_SetMapMode
 D$ Sz_Win32ApiFcn_SetMapperFlags
 D$ Sz_Win32ApiFcn_SetMaxResultsHRC
 D$ Sz_Win32ApiFcn_SetMenu
 D$ Sz_Win32ApiFcn_SetMenuContextHelpId
 D$ Sz_Win32ApiFcn_SetMenuDefaultItem
 D$ Sz_Win32ApiFcn_SetMenuInfo
 D$ Sz_Win32ApiFcn_SetMenuItemBitmaps
 D$ Sz_Win32ApiFcn_SetMenuItemInfoA
 D$ Sz_Win32ApiFcn_SetMessageExtraInfo
 D$ Sz_Win32ApiFcn_SetMessageQueue
 D$ Sz_Win32ApiFcn_SetMetaFileBitsEx
 D$ Sz_Win32ApiFcn_SetMetaRgn
 D$ Sz_Win32ApiFcn_SetMiterLimit
 D$ Sz_Win32ApiFcn_SetNamedPipeHandleState
 D$ Sz_Win32ApiFcn_SetNamedSecurityInfoA
 D$ Sz_Win32ApiFcn_SetNamedSecurityInfoExA
 D$ Sz_Win32ApiFcn_SetNtmsMediaComplete
 D$ Sz_Win32ApiFcn_SetNtmsObjectAttributeA
 D$ Sz_Win32ApiFcn_SetNtmsObjectInformationA
 D$ Sz_Win32ApiFcn_SetNtmsObjectSecurity
 D$ Sz_Win32ApiFcn_SetPaletteEntries
 D$ Sz_Win32ApiFcn_SetParent
 D$ Sz_Win32ApiFcn_SetPenAppFlags
 D$ Sz_Win32ApiFcn_SetPenMiscInfo
 D$ Sz_Win32ApiFcn_SetPixel
 D$ Sz_Win32ApiFcn_SetPixelFormat
 D$ Sz_Win32ApiFcn_SetPixelV
 D$ Sz_Win32ApiFcn_SetPolyFillMode
 D$ Sz_Win32ApiFcn_SetPortA
 D$ Sz_Win32ApiFcn_SetPrinterA
 D$ Sz_Win32ApiFcn_SetPrinterDataA
 D$ Sz_Win32ApiFcn_SetPrinterDataExA
 D$ Sz_Win32ApiFcn_SetPrinterHTMLViewA
 D$ Sz_Win32ApiFcn_SetPriorityClass
 D$ Sz_Win32ApiFcn_SetPrivateObjectSecurity
 D$ Sz_Win32ApiFcn_SetPrivateObjectSecurityEx
 D$ Sz_Win32ApiFcn_SetProcessAffinityMask
 D$ Sz_Win32ApiFcn_SetProcessPriorityBoost
 D$ Sz_Win32ApiFcn_SetProcessShutdownParameters
 D$ Sz_Win32ApiFcn_SetProcessWindowStation
 D$ Sz_Win32ApiFcn_SetProcessWorkingSetSize
 D$ Sz_Win32ApiFcn_SetPropA
 D$ Sz_Win32ApiFcn_SetRect
 D$ Sz_Win32ApiFcn_SetRectEmpty
 D$ Sz_Win32ApiFcn_SetRectRgn
 D$ Sz_Win32ApiFcn_SetRelAbs
 D$ Sz_Win32ApiFcn_SetResultsHookHREC
 D$ Sz_Win32ApiFcn_SetROP2
 D$ Sz_Win32ApiFcn_SetScrollInfo
 D$ Sz_Win32ApiFcn_SetScrollPos
 D$ Sz_Win32ApiFcn_SetScrollRange
 D$ Sz_Win32ApiFcn_SetSecurityDescriptorControl
 D$ Sz_Win32ApiFcn_SetSecurityDescriptorDacl
 D$ Sz_Win32ApiFcn_SetSecurityDescriptorGroup
 D$ Sz_Win32ApiFcn_SetSecurityDescriptorOwner
 D$ Sz_Win32ApiFcn_SetSecurityDescriptorSacl
 D$ Sz_Win32ApiFcn_SetSecurityInfo
 D$ Sz_Win32ApiFcn_SetSecurityInfoExA
 D$ Sz_Win32ApiFcn_SetServiceA
 D$ Sz_Win32ApiFcn_SetServiceBits
 D$ Sz_Win32ApiFcn_SetServiceObjectSecurity
 D$ Sz_Win32ApiFcn_SetServiceStatus
 D$ Sz_Win32ApiFcn_SetShellWindow
 D$ Sz_Win32ApiFcn_setsockopt
 D$ Sz_Win32ApiFcn_SetSoftwareUpdateAdvertisementState
 D$ Sz_Win32ApiFcn_SetStandardColorSpaceProfileA
 D$ Sz_Win32ApiFcn_SetStdHandle
 D$ Sz_Win32ApiFcn_SetStretchBltMode
 D$ Sz_Win32ApiFcn_SetStrokeAttributes
 D$ Sz_Win32ApiFcn_SetStrokeTableAttributes
 D$ Sz_Win32ApiFcn_SetSysColors
 D$ Sz_Win32ApiFcn_SetSystemCursor
 D$ Sz_Win32ApiFcn_SetSystemMenu
 D$ Sz_Win32ApiFcn_SetSystemPaletteUse
 D$ Sz_Win32ApiFcn_SetSystemPowerState
 D$ Sz_Win32ApiFcn_SetSystemTime
 D$ Sz_Win32ApiFcn_SetSystemTimeAdjustment
 D$ Sz_Win32ApiFcn_SetSystemTimer
 D$ Sz_Win32ApiFcn_SetTapeParameters
 D$ Sz_Win32ApiFcn_SetTapePosition
 D$ Sz_Win32ApiFcn_SetTextAlign
 D$ Sz_Win32ApiFcn_SetTextCharacterExtra
 D$ Sz_Win32ApiFcn_SetTextColor
 D$ Sz_Win32ApiFcn_SetTextJustification
 D$ Sz_Win32ApiFcn_SetThreadAffinityMask
 D$ Sz_Win32ApiFcn_SetThreadContext
 D$ Sz_Win32ApiFcn_SetThreadDesktop
 D$ Sz_Win32ApiFcn_SetThreadExecutionState
 D$ Sz_Win32ApiFcn_SetThreadIdealProcessor
 D$ Sz_Win32ApiFcn_SetThreadLocale
 D$ Sz_Win32ApiFcn_SetThreadPriority
 D$ Sz_Win32ApiFcn_SetThreadPriorityBoost
 D$ Sz_Win32ApiFcn_SetThreadToken
 D$ Sz_Win32ApiFcn_SetTimer
 D$ Sz_Win32ApiFcn_SetTimeZoneInformation
 D$ Sz_Win32ApiFcn_SetTokenInformation
 D$ Sz_Win32ApiFcn_SetUnhandledExceptionFilter
 D$ Sz_Win32ApiFcn_SetupAddInstallSectionToDiskSpaceListA
 D$ Sz_Win32ApiFcn_SetupAddSectionToDiskSpaceListA
 D$ Sz_Win32ApiFcn_SetupAddToDiskSpaceListA
 D$ Sz_Win32ApiFcn_SetupAddToSourceListA
 D$ Sz_Win32ApiFcn_SetupAdjustDiskSpaceListA
 D$ Sz_Win32ApiFcn_SetupCancelTemporarySourceList
 D$ Sz_Win32ApiFcn_SetupCloseFileQueue
 D$ Sz_Win32ApiFcn_SetupCloseInfFile
 D$ Sz_Win32ApiFcn_SetupCloseLog
 D$ Sz_Win32ApiFcn_SetupColorMatchingA
 D$ Sz_Win32ApiFcn_SetupComm
 D$ Sz_Win32ApiFcn_SetupCommitFileQueueA
 D$ Sz_Win32ApiFcn_SetupCopyErrorA
 D$ Sz_Win32ApiFcn_SetupCopyOEMInfA
 D$ Sz_Win32ApiFcn_SetupCreateDiskSpaceListA
 D$ Sz_Win32ApiFcn_SetupDecompressOrCopyFileA
 D$ Sz_Win32ApiFcn_SetupDefaultQueueCallbackA
 D$ Sz_Win32ApiFcn_SetupDeleteErrorA
 D$ Sz_Win32ApiFcn_SetupDestroyDiskSpaceList
 D$ Sz_Win32ApiFcn_SetupDiAskForOEMDisk
 D$ Sz_Win32ApiFcn_SetupDiBuildClassInfoList
 D$ Sz_Win32ApiFcn_SetupDiBuildClassInfoListExA
 D$ Sz_Win32ApiFcn_SetupDiBuildDriverInfoList
 D$ Sz_Win32ApiFcn_SetupDiCallClassInstaller
 D$ Sz_Win32ApiFcn_SetupDiCancelDriverInfoSearch
 D$ Sz_Win32ApiFcn_SetupDiChangeState
 D$ Sz_Win32ApiFcn_SetupDiClassGuidsFromNameA
 D$ Sz_Win32ApiFcn_SetupDiClassGuidsFromNameExA
 D$ Sz_Win32ApiFcn_SetupDiClassNameFromGuidA
 D$ Sz_Win32ApiFcn_SetupDiClassNameFromGuidExA
 D$ Sz_Win32ApiFcn_SetupDiCreateDeviceInfoA
 D$ Sz_Win32ApiFcn_SetupDiCreateDeviceInfoList
 D$ Sz_Win32ApiFcn_SetupDiCreateDeviceInfoListExA
 D$ Sz_Win32ApiFcn_SetupDiCreateDeviceInterfaceA
 D$ Sz_Win32ApiFcn_SetupDiCreateDeviceInterfaceRegKeyA
 D$ Sz_Win32ApiFcn_SetupDiCreateDevRegKeyA
 D$ Sz_Win32ApiFcn_SetupDiDeleteDeviceInfo
 D$ Sz_Win32ApiFcn_SetupDiDeleteDeviceInterfaceData
 D$ Sz_Win32ApiFcn_SetupDiDeleteDeviceInterfaceRegKey
 D$ Sz_Win32ApiFcn_SetupDiDeleteDevRegKey
 D$ Sz_Win32ApiFcn_SetupDiDestroyClassImageList
 D$ Sz_Win32ApiFcn_SetupDiDestroyDeviceInfoList
 D$ Sz_Win32ApiFcn_SetupDiDestroyDriverInfoList
 D$ Sz_Win32ApiFcn_SetupDiDrawMiniIcon
 D$ Sz_Win32ApiFcn_SetupDiEnumDeviceInfo
 D$ Sz_Win32ApiFcn_SetupDiEnumDeviceInterfaces
 D$ Sz_Win32ApiFcn_SetupDiEnumDriverInfoA
 D$ Sz_Win32ApiFcn_SetupDiGetActualSectionToInstallA
 D$ Sz_Win32ApiFcn_SetupDiGetClassBitmapIndex
 D$ Sz_Win32ApiFcn_SetupDiGetClassDescriptionA
 D$ Sz_Win32ApiFcn_SetupDiGetClassDescriptionExA
 D$ Sz_Win32ApiFcn_SetupDiGetClassDevPropertySheetsA
 D$ Sz_Win32ApiFcn_SetupDiGetClassDevsA
 D$ Sz_Win32ApiFcn_SetupDiGetClassDevsExA
 D$ Sz_Win32ApiFcn_SetupDiGetClassImageIndex
 D$ Sz_Win32ApiFcn_SetupDiGetClassImageList
 D$ Sz_Win32ApiFcn_SetupDiGetClassImageListExA
 D$ Sz_Win32ApiFcn_SetupDiGetClassInstallParamsA
 D$ Sz_Win32ApiFcn_SetupDiGetDeviceInfoListClass
 D$ Sz_Win32ApiFcn_SetupDiGetDeviceInfoListDetailA
 D$ Sz_Win32ApiFcn_SetupDiGetDeviceInstallParamsA
 D$ Sz_Win32ApiFcn_SetupDiGetDeviceInstanceIdA
 D$ Sz_Win32ApiFcn_SetupDiGetDeviceInterfaceAlias
 D$ Sz_Win32ApiFcn_SetupDiGetDeviceInterfaceDetailA
 D$ Sz_Win32ApiFcn_SetupDiGetDeviceRegistryPropertyA
 D$ Sz_Win32ApiFcn_SetupDiGetDriverInfoDetailA
 D$ Sz_Win32ApiFcn_SetupDiGetDriverInstallParamsA
 D$ Sz_Win32ApiFcn_SetupDiGetHwProfileFriendlyNameA
 D$ Sz_Win32ApiFcn_SetupDiGetHwProfileFriendlyNameExA
 D$ Sz_Win32ApiFcn_SetupDiGetHwProfileList
 D$ Sz_Win32ApiFcn_SetupDiGetHwProfileListExA
 D$ Sz_Win32ApiFcn_SetupDiGetINFClassA
 D$ Sz_Win32ApiFcn_SetupDiGetSelectedDevice
 D$ Sz_Win32ApiFcn_SetupDiGetSelectedDriverA
 D$ Sz_Win32ApiFcn_SetupDiGetWizardPage
 D$ Sz_Win32ApiFcn_SetupDiInstallClassA
 D$ Sz_Win32ApiFcn_SetupDiInstallClassExA
 D$ Sz_Win32ApiFcn_SetupDiInstallDevice
 D$ Sz_Win32ApiFcn_SetupDiInstallDeviceInterfaces
 D$ Sz_Win32ApiFcn_SetupDiInstallDriverFiles
 D$ Sz_Win32ApiFcn_SetupDiLoadClassIcon
 D$ Sz_Win32ApiFcn_SetupDiMoveDuplicateDevice
 D$ Sz_Win32ApiFcn_SetupDiOpenClassRegKey
 D$ Sz_Win32ApiFcn_SetupDiOpenClassRegKeyExA
 D$ Sz_Win32ApiFcn_SetupDiOpenDeviceInfoA
 D$ Sz_Win32ApiFcn_SetupDiOpenDeviceInterfaceA
 D$ Sz_Win32ApiFcn_SetupDiOpenDeviceInterfaceRegKey
 D$ Sz_Win32ApiFcn_SetupDiOpenDevRegKey
 D$ Sz_Win32ApiFcn_SetupDiRegisterCoDeviceInstallers
 D$ Sz_Win32ApiFcn_SetupDiRegisterDeviceInfo
 D$ Sz_Win32ApiFcn_SetupDiRemoveDevice
 D$ Sz_Win32ApiFcn_SetupDiRemoveDeviceInterface
 D$ Sz_Win32ApiFcn_SetupDiSelectBestCompatDrv
 D$ Sz_Win32ApiFcn_SetupDiSelectDevice
 D$ Sz_Win32ApiFcn_SetupDiSelectOEMDrv
 D$ Sz_Win32ApiFcn_SetupDiSetClassInstallParamsA
 D$ Sz_Win32ApiFcn_SetupDiSetDeviceInstallParamsA
 D$ Sz_Win32ApiFcn_SetupDiSetDeviceRegistryPropertyA
 D$ Sz_Win32ApiFcn_SetupDiSetDriverInstallParamsA
 D$ Sz_Win32ApiFcn_SetupDiSetSelectedDevice
 D$ Sz_Win32ApiFcn_SetupDiSetSelectedDriverA
 D$ Sz_Win32ApiFcn_SetupDiUnremoveDevice
 D$ Sz_Win32ApiFcn_SetupDuplicateDiskSpaceListA
 D$ Sz_Win32ApiFcn_SetupFileInfo
 D$ Sz_Win32ApiFcn_SetupFindFirstLineA
 D$ Sz_Win32ApiFcn_SetupFindNextLine
 D$ Sz_Win32ApiFcn_SetupFindNextMatchLineA
 D$ Sz_Win32ApiFcn_SetupFreeSourceListA
 D$ Sz_Win32ApiFcn_SetupGetBinaryField
 D$ Sz_Win32ApiFcn_SetupGetFieldCount
 D$ Sz_Win32ApiFcn_SetupGetFileCompressionInfoA
 D$ Sz_Win32ApiFcn_SetupGetInfFileListA
 D$ Sz_Win32ApiFcn_SetupGetInfInformationA
 D$ Sz_Win32ApiFcn_SetupGetInfSections
 D$ Sz_Win32ApiFcn_SetupGetIntField
 D$ Sz_Win32ApiFcn_SetupGetLineByIndexA
 D$ Sz_Win32ApiFcn_SetupGetLineCountA
 D$ Sz_Win32ApiFcn_SetupGetLineTextA
 D$ Sz_Win32ApiFcn_SetupGetMultiSzFieldA
 D$ Sz_Win32ApiFcn_SetupGetSourceFileLocationA
 D$ Sz_Win32ApiFcn_SetupGetSourceFileSizeA
 D$ Sz_Win32ApiFcn_SetupGetSourceInfoA
 D$ Sz_Win32ApiFcn_SetupGetStringFieldA
 D$ Sz_Win32ApiFcn_SetupGetTargetPathA
 D$ Sz_Win32ApiFcn_SetupInitDefaultQueueCallback
 D$ Sz_Win32ApiFcn_SetupInitDefaultQueueCallbackEx
 D$ Sz_Win32ApiFcn_SetupInitializeFileLogA
 D$ Sz_Win32ApiFcn_SetupInstallFileA
 D$ Sz_Win32ApiFcn_SetupInstallFileExA
 D$ Sz_Win32ApiFcn_SetupInstallFilesFromInfSectionA
 D$ Sz_Win32ApiFcn_SetupInstallFromInfSectionA
 D$ Sz_Win32ApiFcn_SetupInstallServicesFromInfSectionA
 D$ Sz_Win32ApiFcn_SetupInstallServicesFromInfSectionExA
 D$ Sz_Win32ApiFcn_SetupIterateCabinetA
 D$ Sz_Win32ApiFcn_SetupLogErrorA
 D$ Sz_Win32ApiFcn_SetupLogFileA
 D$ Sz_Win32ApiFcn_SetupOpenAppendInfFileA
 D$ Sz_Win32ApiFcn_SetupOpenFileQueue
 D$ Sz_Win32ApiFcn_SetupOpenInfFileA
 D$ Sz_Win32ApiFcn_SetupOpenLog
 D$ Sz_Win32ApiFcn_SetupOpenMasterInf
 D$ Sz_Win32ApiFcn_SetupPromptForDiskA
 D$ Sz_Win32ApiFcn_SetupPromptReboot
 D$ Sz_Win32ApiFcn_SetupQueryDrivesInDiskSpaceListA
 D$ Sz_Win32ApiFcn_SetupQueryFileLogA
 D$ Sz_Win32ApiFcn_SetupQueryInfFileInformationA
 D$ Sz_Win32ApiFcn_SetupQueryInfVersionInformationA
 D$ Sz_Win32ApiFcn_SetupQuerySourceListA
 D$ Sz_Win32ApiFcn_SetupQuerySpaceRequiredOnDriveA
 D$ Sz_Win32ApiFcn_SetupQueueCopyA
 D$ Sz_Win32ApiFcn_SetupQueueCopySectionA
 D$ Sz_Win32ApiFcn_SetupQueueDefaultCopyA
 D$ Sz_Win32ApiFcn_SetupQueueDeleteA
 D$ Sz_Win32ApiFcn_SetupQueueDeleteSectionA
 D$ Sz_Win32ApiFcn_SetupQueueRenameA
 D$ Sz_Win32ApiFcn_SetupQueueRenameSectionA
 D$ Sz_Win32ApiFcn_SetupRemoveFileLogEntryA
 D$ Sz_Win32ApiFcn_SetupRemoveFromDiskSpaceListA
 D$ Sz_Win32ApiFcn_SetupRemoveFromSourceListA
 D$ Sz_Win32ApiFcn_SetupRemoveInstallSectionFromDiskSpaceListA
 D$ Sz_Win32ApiFcn_SetupRemoveSectionFromDiskSpaceListA
 D$ Sz_Win32ApiFcn_SetupRenameErrorA
 D$ Sz_Win32ApiFcn_SetupScanFileQueueA
 D$ Sz_Win32ApiFcn_SetupSetDirectoryIdA
 D$ Sz_Win32ApiFcn_SetupSetDirectoryIdExA
 D$ Sz_Win32ApiFcn_SetupSetPlatformPathOverrideA
 D$ Sz_Win32ApiFcn_SetupSetSourceListA
 D$ Sz_Win32ApiFcn_SetupTermDefaultQueueCallback
 D$ Sz_Win32ApiFcn_SetupTerminateFileLog
 D$ Sz_Win32ApiFcn_SetUrlCacheConfigInfoA
 D$ Sz_Win32ApiFcn_SetUrlCacheEntryGroup
 D$ Sz_Win32ApiFcn_SetUrlCacheEntryInfoA
 D$ Sz_Win32ApiFcn_SetUrlCacheHeaderData
 D$ Sz_Win32ApiFcn_SetUserObjectInformationA
 D$ Sz_Win32ApiFcn_SetUserObjectSecurity
 D$ Sz_Win32ApiFcn_SetVDMCurrentDirectories
 D$ Sz_Win32ApiFcn_SetViewportExtEx
 D$ Sz_Win32ApiFcn_SetViewportOrgEx
 D$ Sz_Win32ApiFcn_SetVolumeLabelA
 D$ Sz_Win32ApiFcn_SetWaitableTimer
 D$ Sz_Win32ApiFcn_SetWindowContextHelpId
 D$ Sz_Win32ApiFcn_SetWindowExtEx
 D$ Sz_Win32ApiFcn_SetWindowLongA
 D$ Sz_Win32ApiFcn_SetWindowOrgEx
 D$ Sz_Win32ApiFcn_SetWindowPlacement
 D$ Sz_Win32ApiFcn_SetWindowPos
 D$ Sz_Win32ApiFcn_SetWindowRgn
 D$ Sz_Win32ApiFcn_SetWindowsHookA
 D$ Sz_Win32ApiFcn_SetWindowsHookExA
 D$ Sz_Win32ApiFcn_SetWindowTextA
 D$ Sz_Win32ApiFcn_SetWindowWord
 D$ Sz_Win32ApiFcn_SetWinEventHook
 D$ Sz_Win32ApiFcn_SetWinMetaFileBits
 D$ Sz_Win32ApiFcn_SetWordlistCoercionHRC
 D$ Sz_Win32ApiFcn_SetWordlistHRC
 D$ Sz_Win32ApiFcn_SetWorldTransform
 D$ Sz_Win32ApiFcn_SHAddToRecentDocs
 D$ Sz_Win32ApiFcn_SHAppBarMessage
 D$ Sz_Win32ApiFcn_SHBrowseForFolderA
 D$ Sz_Win32ApiFcn_SHChangeNotify
 D$ Sz_Win32ApiFcn_SHCreateShellPalette
 D$ Sz_Win32ApiFcn_SHDeleteEmptyKeyA
 D$ Sz_Win32ApiFcn_SHDeleteKeyA
 D$ Sz_Win32ApiFcn_SHDeleteOrphanKeyA
 D$ Sz_Win32ApiFcn_SHDeleteValueA
 D$ Sz_Win32ApiFcn_SheChangeDirA
 D$ Sz_Win32ApiFcn_SheChangeDirExA
 D$ Sz_Win32ApiFcn_SheFullPathA
 D$ Sz_Win32ApiFcn_SheGetCurDrive
 D$ Sz_Win32ApiFcn_SheGetDirA
 D$ Sz_Win32ApiFcn_Shell_NotifyIconA
 D$ Sz_Win32ApiFcn_ShellAboutA
 D$ Sz_Win32ApiFcn_ShellExecuteA
 D$ Sz_Win32ApiFcn_ShellExecuteExA
 D$ Sz_Win32ApiFcn_ShellHookProc
 D$ Sz_Win32ApiFcn_SHEmptyRecycleBinA
 D$ Sz_Win32ApiFcn_SHEnumKeyExA
 D$ Sz_Win32ApiFcn_SHEnumValueA
 D$ Sz_Win32ApiFcn_SheRemoveQuotesA
 D$ Sz_Win32ApiFcn_SheSetCurDrive
 D$ Sz_Win32ApiFcn_SheShortenPathA
 D$ Sz_Win32ApiFcn_SHFileOperationA
 D$ Sz_Win32ApiFcn_SHFormatDrive
 D$ Sz_Win32ApiFcn_SHFreeNameMappings
 D$ Sz_Win32ApiFcn_SHGetDataFromIDListA
 D$ Sz_Win32ApiFcn_SHGetDesktopFolder
 D$ Sz_Win32ApiFcn_SHGetDiskFreeSpaceA
 D$ Sz_Win32ApiFcn_SHGetFileInfoA
 D$ Sz_Win32ApiFcn_SHGetInstanceExplorer
 D$ Sz_Win32ApiFcn_SHGetInverseCMAP
 D$ Sz_Win32ApiFcn_SHGetMalloc
 D$ Sz_Win32ApiFcn_SHGetNewLinkInfo
 D$ Sz_Win32ApiFcn_SHGetPathFromIDListA
 D$ Sz_Win32ApiFcn_SHGetSettings
 D$ Sz_Win32ApiFcn_SHGetSpecialFolderLocation
 D$ Sz_Win32ApiFcn_SHGetSpecialFolderPathA
 D$ Sz_Win32ApiFcn_SHGetValueA
 D$ Sz_Win32ApiFcn_SHInvokePrinterCommandA
 D$ Sz_Win32ApiFcn_SHIsLowMemoryMachine
 D$ Sz_Win32ApiFcn_SHLoadInProc
 D$ Sz_Win32ApiFcn_SHOpenRegStreamA
 D$ Sz_Win32ApiFcn_short_array_from_ndr
 D$ Sz_Win32ApiFcn_short_from_ndr
 D$ Sz_Win32ApiFcn_short_from_ndr_temp
 D$ Sz_Win32ApiFcn_ShouldDeviceBeExcluded
 D$ Sz_Win32ApiFcn_ShowCaret
 D$ Sz_Win32ApiFcn_ShowClientAuthCerts
 D$ Sz_Win32ApiFcn_ShowConsoleCursor
 D$ Sz_Win32ApiFcn_ShowCursor
 D$ Sz_Win32ApiFcn_ShowHideMenuCtl
 D$ Sz_Win32ApiFcn_ShowOwnedPopups
 D$ Sz_Win32ApiFcn_ShowScrollBar
 D$ Sz_Win32ApiFcn_ShowSecurityInfo
 D$ Sz_Win32ApiFcn_ShowWindow
 D$ Sz_Win32ApiFcn_ShowWindowAsync
 D$ Sz_Win32ApiFcn_ShowX509EncodedCertificate
 D$ Sz_Win32ApiFcn_SHQueryInfoKeyA
 D$ Sz_Win32ApiFcn_SHQueryRecycleBinA
 D$ Sz_Win32ApiFcn_SHQueryValueExA
 D$ Sz_Win32ApiFcn_SHRegCloseUSKey
 D$ Sz_Win32ApiFcn_SHRegCreateUSKeyA
 D$ Sz_Win32ApiFcn_SHRegDeleteEmptyUSKeyA
 D$ Sz_Win32ApiFcn_SHRegDeleteUSValueA
 D$ Sz_Win32ApiFcn_SHRegEnumUSKeyA
 D$ Sz_Win32ApiFcn_SHRegEnumUSValueA
 D$ Sz_Win32ApiFcn_SHRegGetBoolUSValueA
 D$ Sz_Win32ApiFcn_SHRegGetUSValueA
 D$ Sz_Win32ApiFcn_SHRegOpenUSKeyA
 D$ Sz_Win32ApiFcn_SHRegQueryInfoUSKeyA
 D$ Sz_Win32ApiFcn_SHRegQueryUSValueA
 D$ Sz_Win32ApiFcn_SHRegSetUSValueA
 D$ Sz_Win32ApiFcn_SHRegWriteUSValueA
 D$ Sz_Win32ApiFcn_SHSetValueA
 D$ Sz_Win32ApiFcn_SHUpdateRecycleBinIcon
 D$ Sz_Win32ApiFcn_shutdown
 D$ Sz_Win32ApiFcn_SignalObjectAndWait
 D$ Sz_Win32ApiFcn_SizeofResource
 D$ Sz_Win32ApiFcn_Sleep
 D$ Sz_Win32ApiFcn_SleepEx
 D$ Sz_Win32ApiFcn_SNB_UserFree
 D$ Sz_Win32ApiFcn_SNB_UserMarshal
 D$ Sz_Win32ApiFcn_SNB_UserSize
 D$ Sz_Win32ApiFcn_SNB_UserUnmarshal
 D$ Sz_Win32ApiFcn_sndPlaySoundA
 D$ Sz_Win32ApiFcn_SnmpCleanup
 D$ Sz_Win32ApiFcn_SnmpClose
 D$ Sz_Win32ApiFcn_SnmpContextToStr
 D$ Sz_Win32ApiFcn_SnmpCountVbl
 D$ Sz_Win32ApiFcn_SnmpCreatePdu
 D$ Sz_Win32ApiFcn_SnmpCreateSession
 D$ Sz_Win32ApiFcn_SnmpCreateVbl
 D$ Sz_Win32ApiFcn_SnmpDecodeMsg
 D$ Sz_Win32ApiFcn_SnmpDeleteVb
 D$ Sz_Win32ApiFcn_SnmpDuplicatePdu
 D$ Sz_Win32ApiFcn_SnmpDuplicateVbl
 D$ Sz_Win32ApiFcn_SnmpEncodeMsg
 D$ Sz_Win32ApiFcn_SnmpEntityToStr
 D$ Sz_Win32ApiFcn_SnmpFreeContext
 D$ Sz_Win32ApiFcn_SnmpFreeDescriptor
 D$ Sz_Win32ApiFcn_SnmpFreeEntity
 D$ Sz_Win32ApiFcn_SnmpFreePdu
 D$ Sz_Win32ApiFcn_SnmpFreeVbl
 D$ Sz_Win32ApiFcn_SnmpGetLastError
 D$ Sz_Win32ApiFcn_SnmpGetPduData
 D$ Sz_Win32ApiFcn_SnmpGetRetransmitMode
 D$ Sz_Win32ApiFcn_SnmpGetRetry
 D$ Sz_Win32ApiFcn_SnmpGetTimeout
 D$ Sz_Win32ApiFcn_SnmpGetTranslateMode
 D$ Sz_Win32ApiFcn_SnmpGetVb
 D$ Sz_Win32ApiFcn_SnmpListen
 D$ Sz_Win32ApiFcn_SnmpMgrClose
 D$ Sz_Win32ApiFcn_SnmpMgrGetTrap
 D$ Sz_Win32ApiFcn_SnmpMgrGetTrapEx
 D$ Sz_Win32ApiFcn_SnmpMgrMIB2Disk
 D$ Sz_Win32ApiFcn_SnmpMgrOidToStr
 D$ Sz_Win32ApiFcn_SnmpMgrOpen
 D$ Sz_Win32ApiFcn_SnmpMgrRequest
 D$ Sz_Win32ApiFcn_SnmpMgrStrToOid
 D$ Sz_Win32ApiFcn_SnmpMgrTrapListen
 D$ Sz_Win32ApiFcn_SnmpOidCompare
 D$ Sz_Win32ApiFcn_SnmpOidCopy
 D$ Sz_Win32ApiFcn_SnmpOidToStr
 D$ Sz_Win32ApiFcn_SnmpOpen
 D$ Sz_Win32ApiFcn_SnmpRecvMsg
 D$ Sz_Win32ApiFcn_SnmpRegister
 D$ Sz_Win32ApiFcn_SnmpSendMsg
 D$ Sz_Win32ApiFcn_SnmpSetPduData
 D$ Sz_Win32ApiFcn_SnmpSetPort
 D$ Sz_Win32ApiFcn_SnmpSetRetransmitMode
 D$ Sz_Win32ApiFcn_SnmpSetRetry
 D$ Sz_Win32ApiFcn_SnmpSetTimeout
 D$ Sz_Win32ApiFcn_SnmpSetTranslateMode
 D$ Sz_Win32ApiFcn_SnmpSetVb
 D$ Sz_Win32ApiFcn_SnmpStartup
 D$ Sz_Win32ApiFcn_SnmpStrToContext
 D$ Sz_Win32ApiFcn_SnmpStrToEntity
 D$ Sz_Win32ApiFcn_SnmpStrToOid
 D$ Sz_Win32ApiFcn_SnmpSvcAddrIsIpx
 D$ Sz_Win32ApiFcn_SnmpSvcAddrToSocket
 D$ Sz_Win32ApiFcn_SnmpSvcGetEnterpriseOID
 D$ Sz_Win32ApiFcn_SnmpSvcGetUptime
 D$ Sz_Win32ApiFcn_SnmpSvcInitUptime
 D$ Sz_Win32ApiFcn_SnmpSvcSetLogLevel
 D$ Sz_Win32ApiFcn_SnmpSvcSetLogType
 D$ Sz_Win32ApiFcn_SnmpUtilAsnAnyCpy
 D$ Sz_Win32ApiFcn_SnmpUtilAsnAnyFree
 D$ Sz_Win32ApiFcn_SnmpUtilIdsToA
 D$ Sz_Win32ApiFcn_SnmpUtilMemAlloc
 D$ Sz_Win32ApiFcn_SnmpUtilMemFree
 D$ Sz_Win32ApiFcn_SnmpUtilMemReAlloc
 D$ Sz_Win32ApiFcn_SnmpUtilOctetsCmp
 D$ Sz_Win32ApiFcn_SnmpUtilOctetsCpy
 D$ Sz_Win32ApiFcn_SnmpUtilOctetsFree
 D$ Sz_Win32ApiFcn_SnmpUtilOctetsNCmp
 D$ Sz_Win32ApiFcn_SnmpUtilOidAppend
 D$ Sz_Win32ApiFcn_SnmpUtilOidCmp
 D$ Sz_Win32ApiFcn_SnmpUtilOidCpy
 D$ Sz_Win32ApiFcn_SnmpUtilOidFree
 D$ Sz_Win32ApiFcn_SnmpUtilOidNCmp
 D$ Sz_Win32ApiFcn_SnmpUtilOidToA
 D$ Sz_Win32ApiFcn_SnmpUtilPrintAsnAny
 D$ Sz_Win32ApiFcn_SnmpUtilPrintOid
 D$ Sz_Win32ApiFcn_SnmpUtilVarBindCpy
 D$ Sz_Win32ApiFcn_SnmpUtilVarBindFree
 D$ Sz_Win32ApiFcn_SnmpUtilVarBindListCpy
 D$ Sz_Win32ApiFcn_SnmpUtilVarBindListFree
 D$ Sz_Win32ApiFcn_socket
 D$ Sz_Win32ApiFcn_solidTeapot
 D$ Sz_Win32ApiFcn_SplitSymbols
 D$ Sz_Win32ApiFcn_SpoolerCopyFileEvent
 D$ Sz_Win32ApiFcn_SpoolerInit
 D$ Sz_Win32ApiFcn_SpoolerPrinterEvent
 D$ Sz_Win32ApiFcn_SQLAllocConnect
 D$ Sz_Win32ApiFcn_SQLAllocEnv
 D$ Sz_Win32ApiFcn_SQLAllocHandle
 D$ Sz_Win32ApiFcn_SQLAllocHandleStd
 D$ Sz_Win32ApiFcn_SQLAllocStmt
 D$ Sz_Win32ApiFcn_SQLBindCol
 D$ Sz_Win32ApiFcn_SQLBindParam
 D$ Sz_Win32ApiFcn_SQLBindParameter
 D$ Sz_Win32ApiFcn_SQLBrowseConnectA
 D$ Sz_Win32ApiFcn_SQLBulkOperations
 D$ Sz_Win32ApiFcn_SQLCancel
 D$ Sz_Win32ApiFcn_SQLCloseCursor
 D$ Sz_Win32ApiFcn_SQLColAttributeA
 D$ Sz_Win32ApiFcn_SQLColAttributesA
 D$ Sz_Win32ApiFcn_SQLColumnPrivilegesA
 D$ Sz_Win32ApiFcn_SQLColumnsA
 D$ Sz_Win32ApiFcn_SQLConfigDataSource
 D$ Sz_Win32ApiFcn_SQLConfigDriver
 D$ Sz_Win32ApiFcn_SQLConnectA
 D$ Sz_Win32ApiFcn_SQLCopyDesc
 D$ Sz_Win32ApiFcn_SQLCreateDataSource
 D$ Sz_Win32ApiFcn_SQLDataSourcesA
 D$ Sz_Win32ApiFcn_SQLDescribeColA
 D$ Sz_Win32ApiFcn_SQLDescribeParam
 D$ Sz_Win32ApiFcn_SQLDisconnect
 D$ Sz_Win32ApiFcn_SQLDriverConnectA
 D$ Sz_Win32ApiFcn_SQLDriversA
 D$ Sz_Win32ApiFcn_SQLEndTran
 D$ Sz_Win32ApiFcn_SQLErrorA
 D$ Sz_Win32ApiFcn_SQLExecDirectA
 D$ Sz_Win32ApiFcn_SQLExecute
 D$ Sz_Win32ApiFcn_SQLExtendedFetch
 D$ Sz_Win32ApiFcn_SQLFetch
 D$ Sz_Win32ApiFcn_SQLFetchScroll
 D$ Sz_Win32ApiFcn_SQLForeignKeysA
 D$ Sz_Win32ApiFcn_SQLFreeConnect
 D$ Sz_Win32ApiFcn_SQLFreeEnv
 D$ Sz_Win32ApiFcn_SQLFreeHandle
 D$ Sz_Win32ApiFcn_SQLFreeStmt
 D$ Sz_Win32ApiFcn_SQLGetAvailableDrivers
 D$ Sz_Win32ApiFcn_SQLGetConfigMode
 D$ Sz_Win32ApiFcn_SQLGetConnectAttrA
 D$ Sz_Win32ApiFcn_SQLGetConnectOptionA
 D$ Sz_Win32ApiFcn_SQLGetCursorNameA
 D$ Sz_Win32ApiFcn_SQLGetData
 D$ Sz_Win32ApiFcn_SQLGetDescFieldA
 D$ Sz_Win32ApiFcn_SQLGetDescRecA
 D$ Sz_Win32ApiFcn_SQLGetDiagFieldA
 D$ Sz_Win32ApiFcn_SQLGetDiagRecA
 D$ Sz_Win32ApiFcn_SQLGetEnvAttr
 D$ Sz_Win32ApiFcn_SQLGetFunctions
 D$ Sz_Win32ApiFcn_SQLGetInfoA
 D$ Sz_Win32ApiFcn_SQLGetInstalledDrivers
 D$ Sz_Win32ApiFcn_SQLGetPrivateProfileString
 D$ Sz_Win32ApiFcn_SQLGetStmtAttrA
 D$ Sz_Win32ApiFcn_SQLGetStmtOption
 D$ Sz_Win32ApiFcn_SQLGetTranslator
 D$ Sz_Win32ApiFcn_SQLGetTypeInfoA
 D$ Sz_Win32ApiFcn_SQLInstallDriver
 D$ Sz_Win32ApiFcn_SQLInstallDriverEx
 D$ Sz_Win32ApiFcn_SQLInstallDriverManager
 D$ Sz_Win32ApiFcn_SQLInstallerError
 D$ Sz_Win32ApiFcn_SQLInstallODBC
 D$ Sz_Win32ApiFcn_SQLInstallTranslator
 D$ Sz_Win32ApiFcn_SQLInstallTranslatorEx
 D$ Sz_Win32ApiFcn_sqlite3_aggregate_context
 D$ Sz_Win32ApiFcn_sqlite3_aggregate_count
 D$ Sz_Win32ApiFcn_sqlite3_bind_blob
 D$ Sz_Win32ApiFcn_sqlite3_bind_double
 D$ Sz_Win32ApiFcn_sqlite3_bind_int
 D$ Sz_Win32ApiFcn_sqlite3_bind_int64
 D$ Sz_Win32ApiFcn_sqlite3_bind_null
 D$ Sz_Win32ApiFcn_sqlite3_bind_text
 D$ Sz_Win32ApiFcn_sqlite3_bind_text16
 D$ Sz_Win32ApiFcn_sqlite3_busy_handler
 D$ Sz_Win32ApiFcn_sqlite3_busy_timeout
 D$ Sz_Win32ApiFcn_sqlite3_close
 D$ Sz_Win32ApiFcn_sqlite3_column_blob
 D$ Sz_Win32ApiFcn_sqlite3_column_bytes
 D$ Sz_Win32ApiFcn_sqlite3_column_bytes16
 D$ Sz_Win32ApiFcn_sqlite3_column_count
 D$ Sz_Win32ApiFcn_sqlite3_column_decltype
 D$ Sz_Win32ApiFcn_sqlite3_column_decltype16
 D$ Sz_Win32ApiFcn_sqlite3_column_double
 D$ Sz_Win32ApiFcn_sqlite3_column_int
 D$ Sz_Win32ApiFcn_sqlite3_column_int64
 D$ Sz_Win32ApiFcn_sqlite3_column_name
 D$ Sz_Win32ApiFcn_sqlite3_column_name16
 D$ Sz_Win32ApiFcn_sqlite3_column_text
 D$ Sz_Win32ApiFcn_sqlite3_column_text16
 D$ Sz_Win32ApiFcn_sqlite3_column_type
 D$ Sz_Win32ApiFcn_sqlite3_complete
 D$ Sz_Win32ApiFcn_sqlite3_complete16
 D$ Sz_Win32ApiFcn_sqlite3_create_function
 D$ Sz_Win32ApiFcn_sqlite3_create_function16
 D$ Sz_Win32ApiFcn_sqlite3_errcode
 D$ Sz_Win32ApiFcn_sqlite3_errmsg
 D$ Sz_Win32ApiFcn_sqlite3_errmsg16
 D$ Sz_Win32ApiFcn_sqlite3_finalize
 D$ Sz_Win32ApiFcn_sqlite3_free
 D$ Sz_Win32ApiFcn_sqlite3_interrupt
 D$ Sz_Win32ApiFcn_sqlite3_last_insert_rowid
 D$ Sz_Win32ApiFcn_sqlite3_mprintf
 D$ Sz_Win32ApiFcn_sqlite3_open
 D$ Sz_Win32ApiFcn_sqlite3_open16
 D$ Sz_Win32ApiFcn_sqlite3_prepare
 D$ Sz_Win32ApiFcn_sqlite3_prepare16
 D$ Sz_Win32ApiFcn_sqlite3_reset
 D$ Sz_Win32ApiFcn_sqlite3_result_blob
 D$ Sz_Win32ApiFcn_sqlite3_result_double
 D$ Sz_Win32ApiFcn_sqlite3_result_error
 D$ Sz_Win32ApiFcn_sqlite3_result_error16
 D$ Sz_Win32ApiFcn_sqlite3_result_int
 D$ Sz_Win32ApiFcn_sqlite3_result_int64
 D$ Sz_Win32ApiFcn_sqlite3_result_null
 D$ Sz_Win32ApiFcn_sqlite3_result_text
 D$ Sz_Win32ApiFcn_sqlite3_result_text16
 D$ Sz_Win32ApiFcn_sqlite3_result_value
 D$ Sz_Win32ApiFcn_sqlite3_set_authorizer
 D$ Sz_Win32ApiFcn_sqlite3_step
 D$ Sz_Win32ApiFcn_sqlite3_user_data
 D$ Sz_Win32ApiFcn_sqlite3_value_blob
 D$ Sz_Win32ApiFcn_sqlite3_value_bytes
 D$ Sz_Win32ApiFcn_sqlite3_value_bytes16
 D$ Sz_Win32ApiFcn_sqlite3_value_double
 D$ Sz_Win32ApiFcn_sqlite3_value_int
 D$ Sz_Win32ApiFcn_sqlite3_value_int64
 D$ Sz_Win32ApiFcn_sqlite3_value_text
 D$ Sz_Win32ApiFcn_sqlite3_value_text16
 D$ Sz_Win32ApiFcn_sqlite3_value_type
 D$ Sz_Win32ApiFcn_sqlite3_vmprintf
 D$ Sz_Win32ApiFcn_SQLManageDataSources
 D$ Sz_Win32ApiFcn_SQLMoreResults
 D$ Sz_Win32ApiFcn_SQLNativeSqlA
 D$ Sz_Win32ApiFcn_SQLNumParams
 D$ Sz_Win32ApiFcn_SQLNumResultCols
 D$ Sz_Win32ApiFcn_SQLParamData
 D$ Sz_Win32ApiFcn_SQLParamOptions
 D$ Sz_Win32ApiFcn_SQLPostInstallerError
 D$ Sz_Win32ApiFcn_SQLPrepareA
 D$ Sz_Win32ApiFcn_SQLPrimaryKeysA
 D$ Sz_Win32ApiFcn_SQLProcedureColumnsA
 D$ Sz_Win32ApiFcn_SQLProceduresA
 D$ Sz_Win32ApiFcn_SQLPutData
 D$ Sz_Win32ApiFcn_SQLReadFileDSN
 D$ Sz_Win32ApiFcn_SQLRemoveDefaultDataSource
 D$ Sz_Win32ApiFcn_SQLRemoveDriver
 D$ Sz_Win32ApiFcn_SQLRemoveDriverManager
 D$ Sz_Win32ApiFcn_SQLRemoveDSNFromIni
 D$ Sz_Win32ApiFcn_SQLRemoveTranslator
 D$ Sz_Win32ApiFcn_SQLRowCount
 D$ Sz_Win32ApiFcn_SQLSetConfigMode
 D$ Sz_Win32ApiFcn_SQLSetConnectAttrA
 D$ Sz_Win32ApiFcn_SQLSetConnectOptionA
 D$ Sz_Win32ApiFcn_SQLSetCursorNameA
 D$ Sz_Win32ApiFcn_SQLSetDescFieldA
 D$ Sz_Win32ApiFcn_SQLSetDescRec
 D$ Sz_Win32ApiFcn_SQLSetEnvAttr
 D$ Sz_Win32ApiFcn_SQLSetParam
 D$ Sz_Win32ApiFcn_SQLSetPos
 D$ Sz_Win32ApiFcn_SQLSetScrollOptions
 D$ Sz_Win32ApiFcn_SQLSetStmtAttrA
 D$ Sz_Win32ApiFcn_SQLSetStmtOption
 D$ Sz_Win32ApiFcn_SQLSpecialColumnsA
 D$ Sz_Win32ApiFcn_SQLStatisticsA
 D$ Sz_Win32ApiFcn_SQLTablePrivilegesA
 D$ Sz_Win32ApiFcn_SQLTablesA
 D$ Sz_Win32ApiFcn_SQLTransact
 D$ Sz_Win32ApiFcn_SQLValidDSN
 D$ Sz_Win32ApiFcn_SQLWriteDSNToIni
 D$ Sz_Win32ApiFcn_SQLWriteFileDSN
 D$ Sz_Win32ApiFcn_SQLWritePrivateProfileString
 D$ Sz_Win32ApiFcn_StackWalk
 D$ Sz_Win32ApiFcn_StampFileSecurity
 D$ Sz_Win32ApiFcn_StartDocA
 D$ Sz_Win32ApiFcn_StartDocDlgA
 D$ Sz_Win32ApiFcn_StartDocPrinterA
 D$ Sz_Win32ApiFcn_StartInking
 D$ Sz_Win32ApiFcn_StartPage
 D$ Sz_Win32ApiFcn_StartPagePrinter
 D$ Sz_Win32ApiFcn_StartPenInput
 D$ Sz_Win32ApiFcn_StartServiceA
 D$ Sz_Win32ApiFcn_StartServiceCtrlDispatcherA
 D$ Sz_Win32ApiFcn_StgCreateDocfile
 D$ Sz_Win32ApiFcn_StgCreateDocfileOnILockBytes
 D$ Sz_Win32ApiFcn_StgCreatePropSetStg
 D$ Sz_Win32ApiFcn_StgCreatePropStg
 D$ Sz_Win32ApiFcn_StgCreateStorageEx
 D$ Sz_Win32ApiFcn_StgGetIFillLockBytesOnFile
 D$ Sz_Win32ApiFcn_StgGetIFillLockBytesOnILockBytes
 D$ Sz_Win32ApiFcn_StgIsStorageFile
 D$ Sz_Win32ApiFcn_StgIsStorageILockBytes
 D$ Sz_Win32ApiFcn_STGMEDIUM_UserFree
 D$ Sz_Win32ApiFcn_STGMEDIUM_UserMarshal
 D$ Sz_Win32ApiFcn_STGMEDIUM_UserSize
 D$ Sz_Win32ApiFcn_STGMEDIUM_UserUnmarshal
 D$ Sz_Win32ApiFcn_StgOpenAsyncDocfileOnIFillLockBytes
 D$ Sz_Win32ApiFcn_StgOpenLayoutDocfile
 D$ Sz_Win32ApiFcn_StgOpenPropStg
 D$ Sz_Win32ApiFcn_StgOpenStorage
 D$ Sz_Win32ApiFcn_StgOpenStorageEx
 D$ Sz_Win32ApiFcn_StgOpenStorageOnILockBytes
 D$ Sz_Win32ApiFcn_StgSetTimes
 D$ Sz_Win32ApiFcn_StopInking
 D$ Sz_Win32ApiFcn_StopPenInput
 D$ Sz_Win32ApiFcn_StrChrA
 D$ Sz_Win32ApiFcn_StrChrIA
 D$ Sz_Win32ApiFcn_StrCmpNA
 D$ Sz_Win32ApiFcn_StrCmpNIA
 D$ Sz_Win32ApiFcn_StrCpyNA
 D$ Sz_Win32ApiFcn_StrCSpnA
 D$ Sz_Win32ApiFcn_StrCSpnIA
 D$ Sz_Win32ApiFcn_StrDupA
 D$ Sz_Win32ApiFcn_StretchBlt
 D$ Sz_Win32ApiFcn_StretchDIB
 D$ Sz_Win32ApiFcn_StretchDIBits
 D$ Sz_Win32ApiFcn_StrFormatByteSizeA
 D$ Sz_Win32ApiFcn_StrFromTimeIntervalA
 D$ Sz_Win32ApiFcn_StringFromCLSID
 D$ Sz_Win32ApiFcn_StringFromGUID2
 D$ Sz_Win32ApiFcn_StringFromIID
 D$ Sz_Win32ApiFcn_StringTableAddString
 D$ Sz_Win32ApiFcn_StringTableAddStringEx
 D$ Sz_Win32ApiFcn_StringTableDestroy
 D$ Sz_Win32ApiFcn_StringTableDuplicate
 D$ Sz_Win32ApiFcn_StringTableEnum
 D$ Sz_Win32ApiFcn_StringTableGetExtraData
 D$ Sz_Win32ApiFcn_StringTableInitialize
 D$ Sz_Win32ApiFcn_StringTableInitializeEx
 D$ Sz_Win32ApiFcn_StringTableLookUpString
 D$ Sz_Win32ApiFcn_StringTableLookUpStringEx
 D$ Sz_Win32ApiFcn_StringTableSetExtraData
 D$ Sz_Win32ApiFcn_StringTableStringFromId
 D$ Sz_Win32ApiFcn_StringTableTrim
 D$ Sz_Win32ApiFcn_StrIsIntlEqualA
 D$ Sz_Win32ApiFcn_StrNCatA
 D$ Sz_Win32ApiFcn_StrNCmpA
 D$ Sz_Win32ApiFcn_StrNCmpIA
 D$ Sz_Win32ApiFcn_StrNCpyA
 D$ Sz_Win32ApiFcn_StrokeAndFillPath
 D$ Sz_Win32ApiFcn_StrokePath
 D$ Sz_Win32ApiFcn_StrPBrkA
 D$ Sz_Win32ApiFcn_StrRChrA
 D$ Sz_Win32ApiFcn_StrRChrIA
 D$ Sz_Win32ApiFcn_StrRStrA
 D$ Sz_Win32ApiFcn_StrRStrIA
 D$ Sz_Win32ApiFcn_StrSpnA
 D$ Sz_Win32ApiFcn_StrStrA
 D$ Sz_Win32ApiFcn_StrStrIA
 D$ Sz_Win32ApiFcn_StrToIntA
 D$ Sz_Win32ApiFcn_StrToIntExA
 D$ Sz_Win32ApiFcn_StrTrimA
 D$ Sz_Win32ApiFcn_subdivide
 D$ Sz_Win32ApiFcn_SubmitNtmsOperatorRequestA
 D$ Sz_Win32ApiFcn_SubtractRect
 D$ Sz_Win32ApiFcn_SuspendThread
 D$ Sz_Win32ApiFcn_SwapBuffers
 D$ Sz_Win32ApiFcn_SwapMouseButton
 D$ Sz_Win32ApiFcn_SwapNtmsMedia
 D$ Sz_Win32ApiFcn_SwapPlong
 D$ Sz_Win32ApiFcn_SwapPword
 D$ Sz_Win32ApiFcn_SwitchDesktop
 D$ Sz_Win32ApiFcn_SwitchToFiber
 D$ Sz_Win32ApiFcn_SwitchToNewCab
 D$ Sz_Win32ApiFcn_SwitchToThread
 D$ Sz_Win32ApiFcn_SymbolToCharacter
 D$ Sz_Win32ApiFcn_SymCleanup
 D$ Sz_Win32ApiFcn_SymEnumerateModules
 D$ Sz_Win32ApiFcn_SymEnumerateSymbols
 D$ Sz_Win32ApiFcn_SymFunctionTableAccess
 D$ Sz_Win32ApiFcn_SymGetLineFromAddr
 D$ Sz_Win32ApiFcn_SymGetLineFromName
 D$ Sz_Win32ApiFcn_SymGetLineNext
 D$ Sz_Win32ApiFcn_SymGetLinePrev
 D$ Sz_Win32ApiFcn_SymGetModuleBase
 D$ Sz_Win32ApiFcn_SymGetModuleInfo
 D$ Sz_Win32ApiFcn_SymGetOptions
 D$ Sz_Win32ApiFcn_SymGetSearchPath
 D$ Sz_Win32ApiFcn_SymGetSymFromAddr
 D$ Sz_Win32ApiFcn_SymGetSymFromName
 D$ Sz_Win32ApiFcn_SymGetSymNext
 D$ Sz_Win32ApiFcn_SymGetSymPrev
 D$ Sz_Win32ApiFcn_SymInitialize
 D$ Sz_Win32ApiFcn_SymLoadModule
 D$ Sz_Win32ApiFcn_SymMatchFileName
 D$ Sz_Win32ApiFcn_SymRegisterCallback
 D$ Sz_Win32ApiFcn_SymSetOptions
 D$ Sz_Win32ApiFcn_SymSetSearchPath
 D$ Sz_Win32ApiFcn_SymUnDName
 D$ Sz_Win32ApiFcn_SymUnloadModule
 D$ Sz_Win32ApiFcn_SynchronizeWindows31FilesAndWindowsNTRegistry
 D$ Sz_Win32ApiFcn_SysAllocString
 D$ Sz_Win32ApiFcn_SysAllocStringByteLen
 D$ Sz_Win32ApiFcn_SysAllocStringLen
 D$ Sz_Win32ApiFcn_SysFreeString
 D$ Sz_Win32ApiFcn_SysReAllocString
 D$ Sz_Win32ApiFcn_SysReAllocStringLen
 D$ Sz_Win32ApiFcn_SysStringByteLen
 D$ Sz_Win32ApiFcn_SysStringLen
 D$ Sz_Win32ApiFcn_SystemFunction001
 D$ Sz_Win32ApiFcn_SystemFunction002
 D$ Sz_Win32ApiFcn_SystemFunction003
 D$ Sz_Win32ApiFcn_SystemFunction004
 D$ Sz_Win32ApiFcn_SystemFunction005
 D$ Sz_Win32ApiFcn_SystemFunction006
 D$ Sz_Win32ApiFcn_SystemFunction007
 D$ Sz_Win32ApiFcn_SystemFunction008
 D$ Sz_Win32ApiFcn_SystemFunction009
 D$ Sz_Win32ApiFcn_SystemFunction010
 D$ Sz_Win32ApiFcn_SystemFunction011
 D$ Sz_Win32ApiFcn_SystemFunction012
 D$ Sz_Win32ApiFcn_SystemFunction013
 D$ Sz_Win32ApiFcn_SystemFunction014
 D$ Sz_Win32ApiFcn_SystemFunction015
 D$ Sz_Win32ApiFcn_SystemFunction016
 D$ Sz_Win32ApiFcn_SystemFunction017
 D$ Sz_Win32ApiFcn_SystemFunction018
 D$ Sz_Win32ApiFcn_SystemFunction019
 D$ Sz_Win32ApiFcn_SystemFunction020
 D$ Sz_Win32ApiFcn_SystemFunction021
 D$ Sz_Win32ApiFcn_SystemFunction022
 D$ Sz_Win32ApiFcn_SystemFunction023
 D$ Sz_Win32ApiFcn_SystemFunction024
 D$ Sz_Win32ApiFcn_SystemFunction025
 D$ Sz_Win32ApiFcn_SystemFunction026
 D$ Sz_Win32ApiFcn_SystemFunction027
 D$ Sz_Win32ApiFcn_SystemFunction028
 D$ Sz_Win32ApiFcn_SystemFunction029
 D$ Sz_Win32ApiFcn_SystemFunction030
 D$ Sz_Win32ApiFcn_SystemFunction031
 D$ Sz_Win32ApiFcn_SystemFunction032
 D$ Sz_Win32ApiFcn_SystemFunction033
 D$ Sz_Win32ApiFcn_SystemParametersInfoA
 D$ Sz_Win32ApiFcn_SystemTimeToFileTime
 D$ Sz_Win32ApiFcn_SystemTimeToTzSpecificLocalTime
 D$ Sz_Win32ApiFcn_SystemTimeToVariantTime
 D$ Sz_Win32ApiFcn_SzFindCh
 D$ Sz_Win32ApiFcn_SzFindLastCh
 D$ Sz_Win32ApiFcn_SzFindSz
 D$ Sz_Win32ApiFcn_TabbedTextOutA
 D$ Sz_Win32ApiFcn_TakeOwnershipOfFile
 D$ Sz_Win32ApiFcn_tapiGetLocationInfoA
 D$ Sz_Win32ApiFcn_tapiPlaySound
 D$ Sz_Win32ApiFcn_tapiRequestDrop
 D$ Sz_Win32ApiFcn_tapiRequestMakeCallA
 D$ Sz_Win32ApiFcn_tapiRequestMediaCallA
 D$ Sz_Win32ApiFcn_TargetPoints
 D$ Sz_Win32ApiFcn_TerminateJobObject
 D$ Sz_Win32ApiFcn_TerminateProcess
 D$ Sz_Win32ApiFcn_TerminateThread
 D$ Sz_Win32ApiFcn_TestProc
 D$ Sz_Win32ApiFcn_tetrahedron
 D$ Sz_Win32ApiFcn_TextOutA
 D$ Sz_Win32ApiFcn_Thread32First
 D$ Sz_Win32ApiFcn_Thread32Next
 D$ Sz_Win32ApiFcn_ThunkConnect32
 D$ Sz_Win32ApiFcn_tid32Message
 D$ Sz_Win32ApiFcn_TileChildWindows
 D$ Sz_Win32ApiFcn_TileWindows
 D$ Sz_Win32ApiFcn_timeBeginPeriod
 D$ Sz_Win32ApiFcn_timeEndPeriod
 D$ Sz_Win32ApiFcn_timeGetDevCaps
 D$ Sz_Win32ApiFcn_timeGetSystemTime
 D$ Sz_Win32ApiFcn_timeGetTime
 D$ Sz_Win32ApiFcn_timeKillEvent
 D$ Sz_Win32ApiFcn_timeSetEvent
 D$ Sz_Win32ApiFcn_tkCloseWindow
 D$ Sz_Win32ApiFcn_tkCreateBitmapFont
 D$ Sz_Win32ApiFcn_tkCreateFilledFont
 D$ Sz_Win32ApiFcn_tkCreateOutlineFont
 D$ Sz_Win32ApiFcn_tkCreateStrokeFont
 D$ Sz_Win32ApiFcn_tkDIBImageLoad
 D$ Sz_Win32ApiFcn_tkDisplayFunc
 D$ Sz_Win32ApiFcn_tkDrawStr
 D$ Sz_Win32ApiFcn_tkErrorPopups
 D$ Sz_Win32ApiFcn_tkExec
 D$ Sz_Win32ApiFcn_tkExposeFunc
 D$ Sz_Win32ApiFcn_tkGetColorMapSize
 D$ Sz_Win32ApiFcn_tkGetDisplayMode
 D$ Sz_Win32ApiFcn_tkGetDisplayModeID
 D$ Sz_Win32ApiFcn_tkGetDisplayModePolicy
 D$ Sz_Win32ApiFcn_tkGetHDC
 D$ Sz_Win32ApiFcn_tkGetHRC
 D$ Sz_Win32ApiFcn_tkGetHWND
 D$ Sz_Win32ApiFcn_tkGetMouseLoc
 D$ Sz_Win32ApiFcn_tkIdleFunc
 D$ Sz_Win32ApiFcn_tkInitDisplayMode
 D$ Sz_Win32ApiFcn_tkInitDisplayModeID
 D$ Sz_Win32ApiFcn_tkInitDisplayModePolicy
 D$ Sz_Win32ApiFcn_tkInitPosition
 D$ Sz_Win32ApiFcn_tkInitWindow
 D$ Sz_Win32ApiFcn_tkKeyDownFunc
 D$ Sz_Win32ApiFcn_tkMouseDownFunc
 D$ Sz_Win32ApiFcn_tkMouseMoveFunc
 D$ Sz_Win32ApiFcn_tkMouseUpFunc
 D$ Sz_Win32ApiFcn_tkQuit
 D$ Sz_Win32ApiFcn_tkReshapeFunc
 D$ Sz_Win32ApiFcn_tkRGBImageLoad
 D$ Sz_Win32ApiFcn_tkSetFogRamp
 D$ Sz_Win32ApiFcn_tkSetGreyRamp
 D$ Sz_Win32ApiFcn_tkSetOneColor
 D$ Sz_Win32ApiFcn_tkSetRGBMap
 D$ Sz_Win32ApiFcn_tkSwapBuffers
 D$ Sz_Win32ApiFcn_tkWndProc
 D$ Sz_Win32ApiFcn_TlsAlloc
 D$ Sz_Win32ApiFcn_TlsFree
 D$ Sz_Win32ApiFcn_TlsGetValue
 D$ Sz_Win32ApiFcn_TlsSetValue
 D$ Sz_Win32ApiFcn_ToAscii
 D$ Sz_Win32ApiFcn_ToAsciiEx
 D$ Sz_Win32ApiFcn_Toolhelp32ReadProcessMemory
 D$ Sz_Win32ApiFcn_TouchFileTimes
 D$ Sz_Win32ApiFcn_ToUnicode
 D$ Sz_Win32ApiFcn_ToUnicodeEx
 D$ Sz_Win32ApiFcn_TowerConstruct
 D$ Sz_Win32ApiFcn_TowerExplode
 D$ Sz_Win32ApiFcn_TPtoDP
 D$ Sz_Win32ApiFcn_TraceDeregisterA
 D$ Sz_Win32ApiFcn_TraceDeregisterExA
 D$ Sz_Win32ApiFcn_TraceDumpExA
 D$ Sz_Win32ApiFcn_TraceGetConsoleA
 D$ Sz_Win32ApiFcn_TracePutsExA
 D$ Sz_Win32ApiFcn_TraceRegisterExA
 D$ Sz_Win32ApiFcn_TraceVprintfExA
 D$ Sz_Win32ApiFcn_TrackMouseEvent2
 D$ Sz_Win32ApiFcn_TrackPopupMenu
 D$ Sz_Win32ApiFcn_TrackPopupMenuEx
 D$ Sz_Win32ApiFcn_TrainHREC
 D$ Sz_Win32ApiFcn_TransactNamedPipe
 D$ Sz_Win32ApiFcn_TranslateAcceleratorA
 D$ Sz_Win32ApiFcn_TranslateBitmapBits
 D$ Sz_Win32ApiFcn_TranslateCharsetInfo
 D$ Sz_Win32ApiFcn_TranslateColors
 D$ Sz_Win32ApiFcn_TranslateMDISysAccel
 D$ Sz_Win32ApiFcn_TranslateMessage
 D$ Sz_Win32ApiFcn_TranslateURLA
 D$ Sz_Win32ApiFcn_TransmitCommChar
 D$ Sz_Win32ApiFcn_TransmitFile
 D$ Sz_Win32ApiFcn_TransparentBlt
 D$ Sz_Win32ApiFcn_tree_into_ndr
 D$ Sz_Win32ApiFcn_tree_peek_ndr
 D$ Sz_Win32ApiFcn_tree_size_ndr
 D$ Sz_Win32ApiFcn_TrimPenData
 D$ Sz_Win32ApiFcn_TrimVirtualBuffer
 D$ Sz_Win32ApiFcn_TrusteeAccessToObjectA
 D$ Sz_Win32ApiFcn_TryEnterCriticalSection
 D$ Sz_Win32ApiFcn_UFromSz
 D$ Sz_Win32ApiFcn_UlAddRef
 D$ Sz_Win32ApiFcn_UlFromSzHex
 D$ Sz_Win32ApiFcn_UlPropSize
 D$ Sz_Win32ApiFcn_UlRelease
 D$ Sz_Win32ApiFcn_UnDecorateSymbolName
 D$ Sz_Win32ApiFcn_UnhandledExceptionFilter
 D$ Sz_Win32ApiFcn_UnhookResultsHookHREC
 D$ Sz_Win32ApiFcn_UnhookWindowsHook
 D$ Sz_Win32ApiFcn_UnhookWindowsHookEx
 D$ Sz_Win32ApiFcn_UnhookWinEvent
 D$ Sz_Win32ApiFcn_UnicodeToMultiByte
 D$ Sz_Win32ApiFcn_UninitializeFlatSB
 D$ Sz_Win32ApiFcn_UninstallColorProfileA
 D$ Sz_Win32ApiFcn_UninstallRecognizer
 D$ Sz_Win32ApiFcn_UnionRect
 D$ Sz_Win32ApiFcn_UNKOBJ_COFree
 D$ Sz_Win32ApiFcn_UNKOBJ_Free
 D$ Sz_Win32ApiFcn_UNKOBJ_FreeRows
 D$ Sz_Win32ApiFcn_UNKOBJ_ScAllocate
 D$ Sz_Win32ApiFcn_UNKOBJ_ScAllocateMore
 D$ Sz_Win32ApiFcn_UNKOBJ_ScCOAllocate
 D$ Sz_Win32ApiFcn_UNKOBJ_ScCOReallocate
 D$ Sz_Win32ApiFcn_UNKOBJ_ScSzFromIdsAlloc
 D$ Sz_Win32ApiFcn_UnloadKeyboardLayout
 D$ Sz_Win32ApiFcn_UnloadPerfCounterTextStringsA
 D$ Sz_Win32ApiFcn_UnloadPwdDLL
 D$ Sz_Win32ApiFcn_UnlockFile
 D$ Sz_Win32ApiFcn_UnlockFileEx
 D$ Sz_Win32ApiFcn_UnlockServiceDatabase
 D$ Sz_Win32ApiFcn_UnlockUrlCacheEntryFile
 D$ Sz_Win32ApiFcn_UnlockUrlCacheEntryStream
 D$ Sz_Win32ApiFcn_UnmapAndCloseFile
 D$ Sz_Win32ApiFcn_UnMapAndLoad
 D$ Sz_Win32ApiFcn_UnmapDebugInformation
 D$ Sz_Win32ApiFcn_UnMapLS
 D$ Sz_Win32ApiFcn_UnMapSLFixArray
 D$ Sz_Win32ApiFcn_UnmapViewOfFile
 D$ Sz_Win32ApiFcn_UnmapViewOfFileVlm
 D$ Sz_Win32ApiFcn_UnpackDDElParam
 D$ Sz_Win32ApiFcn_UnrealizeObject
 D$ Sz_Win32ApiFcn_UnregisterClassA
 D$ Sz_Win32ApiFcn_UnregisterCMMA
 D$ Sz_Win32ApiFcn_UnregisterDeviceNotification
 D$ Sz_Win32ApiFcn_UnregisterHotKey
 D$ Sz_Win32ApiFcn_UnRegisterTypeLib
 D$ Sz_Win32ApiFcn_UpdateClassStoreSettings
 D$ Sz_Win32ApiFcn_UpdateColors
 D$ Sz_Win32ApiFcn_UpdateDCOMSettings
 D$ Sz_Win32ApiFcn_UpdateDebugInfoFile
 D$ Sz_Win32ApiFcn_UpdateDebugInfoFileEx
 D$ Sz_Win32ApiFcn_UpdateICMRegKeyA
 D$ Sz_Win32ApiFcn_UpdateNtmsOmidInfo
 D$ Sz_Win32ApiFcn_UpdateResourceA
 D$ Sz_Win32ApiFcn_UpdateStaticMapping
 D$ Sz_Win32ApiFcn_UpdateUrlCacheContentPath
 D$ Sz_Win32ApiFcn_UpdateWindow
 D$ Sz_Win32ApiFcn_UrlApplySchemeA
 D$ Sz_Win32ApiFcn_URLAssociationDialogA
 D$ Sz_Win32ApiFcn_UrlCanonicalizeA
 D$ Sz_Win32ApiFcn_UrlCombineA
 D$ Sz_Win32ApiFcn_UrlCompareA
 D$ Sz_Win32ApiFcn_UrlCreateFromPathA
 D$ Sz_Win32ApiFcn_URLDownloadA
 D$ Sz_Win32ApiFcn_URLDownloadToCacheFileA
 D$ Sz_Win32ApiFcn_URLDownloadToFileA
 D$ Sz_Win32ApiFcn_UrlEscapeA
 D$ Sz_Win32ApiFcn_UrlGetLocationA
 D$ Sz_Win32ApiFcn_UrlGetPartA
 D$ Sz_Win32ApiFcn_UrlHashA
 D$ Sz_Win32ApiFcn_UrlIsA
 D$ Sz_Win32ApiFcn_UrlIsNoHistoryA
 D$ Sz_Win32ApiFcn_UrlIsOpaqueA
 D$ Sz_Win32ApiFcn_UrlMkBuildVersion
 D$ Sz_Win32ApiFcn_UrlMkGetSessionOption
 D$ Sz_Win32ApiFcn_UrlMkSetSessionOption
 D$ Sz_Win32ApiFcn_URLOpenBlockingStreamA
 D$ Sz_Win32ApiFcn_URLOpenPullStreamA
 D$ Sz_Win32ApiFcn_URLOpenStreamA
 D$ Sz_Win32ApiFcn_UrlUnescapeA
 D$ Sz_Win32ApiFcn_UserBSTR_free_inst
 D$ Sz_Win32ApiFcn_UserBSTR_free_local
 D$ Sz_Win32ApiFcn_UserBSTR_from_local
 D$ Sz_Win32ApiFcn_UserBSTR_to_local
 D$ Sz_Win32ApiFcn_UserEXCEPINFO_free_inst
 D$ Sz_Win32ApiFcn_UserEXCEPINFO_free_local
 D$ Sz_Win32ApiFcn_UserEXCEPINFO_from_local
 D$ Sz_Win32ApiFcn_UserEXCEPINFO_to_local
 D$ Sz_Win32ApiFcn_UserHandleGrantAccess
 D$ Sz_Win32ApiFcn_UserHWND_free_inst
 D$ Sz_Win32ApiFcn_UserHWND_free_local
 D$ Sz_Win32ApiFcn_UserHWND_from_local
 D$ Sz_Win32ApiFcn_UserHWND_to_local
 D$ Sz_Win32ApiFcn_UserMSG_free_inst
 D$ Sz_Win32ApiFcn_UserMSG_free_local
 D$ Sz_Win32ApiFcn_UserMSG_from_local
 D$ Sz_Win32ApiFcn_UserMSG_to_local
 D$ Sz_Win32ApiFcn_UserVARIANT_free_inst
 D$ Sz_Win32ApiFcn_UserVARIANT_free_local
 D$ Sz_Win32ApiFcn_UserVARIANT_from_local
 D$ Sz_Win32ApiFcn_UserVARIANT_to_local
 D$ Sz_Win32ApiFcn_UtConvertDvtd16toDvtd32
 D$ Sz_Win32ApiFcn_UtConvertDvtd32toDvtd16
 D$ Sz_Win32ApiFcn_UtGetDvtd16Info
 D$ Sz_Win32ApiFcn_UtGetDvtd32Info
 D$ Sz_Win32ApiFcn_UuidCompare
 D$ Sz_Win32ApiFcn_UuidCreate
 D$ Sz_Win32ApiFcn_UuidCreateNil
 D$ Sz_Win32ApiFcn_UuidEqual
 D$ Sz_Win32ApiFcn_UuidFromStringA
 D$ Sz_Win32ApiFcn_UuidHash
 D$ Sz_Win32ApiFcn_UuidIsNil
 D$ Sz_Win32ApiFcn_UuidToStringA
 D$ Sz_Win32ApiFcn_ValidateErrorQueue
 D$ Sz_Win32ApiFcn_ValidateRect
 D$ Sz_Win32ApiFcn_ValidateRgn
 D$ Sz_Win32ApiFcn_VarAbs
 D$ Sz_Win32ApiFcn_VarAdd
 D$ Sz_Win32ApiFcn_VarAnd
 D$ Sz_Win32ApiFcn_VarBoolFromCy
 D$ Sz_Win32ApiFcn_VarBoolFromDate
 D$ Sz_Win32ApiFcn_VarBoolFromDec
 D$ Sz_Win32ApiFcn_VarBoolFromDisp
 D$ Sz_Win32ApiFcn_VarBoolFromI1
 D$ Sz_Win32ApiFcn_VarBoolFromI2
 D$ Sz_Win32ApiFcn_VarBoolFromI4
 D$ Sz_Win32ApiFcn_VarBoolFromR4
 D$ Sz_Win32ApiFcn_VarBoolFromR8
 D$ Sz_Win32ApiFcn_VarBoolFromStr
 D$ Sz_Win32ApiFcn_VarBoolFromUI1
 D$ Sz_Win32ApiFcn_VarBoolFromUI2
 D$ Sz_Win32ApiFcn_VarBoolFromUI4
 D$ Sz_Win32ApiFcn_VarBstrCat
 D$ Sz_Win32ApiFcn_VarBstrCmp
 D$ Sz_Win32ApiFcn_VarBstrFromBool
 D$ Sz_Win32ApiFcn_VarBstrFromCy
 D$ Sz_Win32ApiFcn_VarBstrFromDate
 D$ Sz_Win32ApiFcn_VarBstrFromDec
 D$ Sz_Win32ApiFcn_VarBstrFromDisp
 D$ Sz_Win32ApiFcn_VarBstrFromI1
 D$ Sz_Win32ApiFcn_VarBstrFromI2
 D$ Sz_Win32ApiFcn_VarBstrFromI4
 D$ Sz_Win32ApiFcn_VarBstrFromR4
 D$ Sz_Win32ApiFcn_VarBstrFromR8
 D$ Sz_Win32ApiFcn_VarBstrFromUI1
 D$ Sz_Win32ApiFcn_VarBstrFromUI2
 D$ Sz_Win32ApiFcn_VarBstrFromUI4
 D$ Sz_Win32ApiFcn_VarCat
 D$ Sz_Win32ApiFcn_VarCmp
 D$ Sz_Win32ApiFcn_VarCyAbs
 D$ Sz_Win32ApiFcn_VarCyAdd
 D$ Sz_Win32ApiFcn_VarCyCmp
 D$ Sz_Win32ApiFcn_VarCyCmpR8
 D$ Sz_Win32ApiFcn_VarCyFix
 D$ Sz_Win32ApiFcn_VarCyFromBool
 D$ Sz_Win32ApiFcn_VarCyFromDate
 D$ Sz_Win32ApiFcn_VarCyFromDec
 D$ Sz_Win32ApiFcn_VarCyFromDisp
 D$ Sz_Win32ApiFcn_VarCyFromI1
 D$ Sz_Win32ApiFcn_VarCyFromI2
 D$ Sz_Win32ApiFcn_VarCyFromI4
 D$ Sz_Win32ApiFcn_VarCyFromR4
 D$ Sz_Win32ApiFcn_VarCyFromR8
 D$ Sz_Win32ApiFcn_VarCyFromStr
 D$ Sz_Win32ApiFcn_VarCyFromUI1
 D$ Sz_Win32ApiFcn_VarCyFromUI2
 D$ Sz_Win32ApiFcn_VarCyFromUI4
 D$ Sz_Win32ApiFcn_VarCyInt
 D$ Sz_Win32ApiFcn_VarCyMul
 D$ Sz_Win32ApiFcn_VarCyMulI4
 D$ Sz_Win32ApiFcn_VarCyNeg
 D$ Sz_Win32ApiFcn_VarCyRound
 D$ Sz_Win32ApiFcn_VarCySub
 D$ Sz_Win32ApiFcn_VarDateFromBool
 D$ Sz_Win32ApiFcn_VarDateFromCy
 D$ Sz_Win32ApiFcn_VarDateFromDec
 D$ Sz_Win32ApiFcn_VarDateFromDisp
 D$ Sz_Win32ApiFcn_VarDateFromI1
 D$ Sz_Win32ApiFcn_VarDateFromI2
 D$ Sz_Win32ApiFcn_VarDateFromI4
 D$ Sz_Win32ApiFcn_VarDateFromR4
 D$ Sz_Win32ApiFcn_VarDateFromR8
 D$ Sz_Win32ApiFcn_VarDateFromStr
 D$ Sz_Win32ApiFcn_VarDateFromUdate
 D$ Sz_Win32ApiFcn_VarDateFromUI1
 D$ Sz_Win32ApiFcn_VarDateFromUI2
 D$ Sz_Win32ApiFcn_VarDateFromUI4
 D$ Sz_Win32ApiFcn_VarDecAbs
 D$ Sz_Win32ApiFcn_VarDecAdd
 D$ Sz_Win32ApiFcn_VarDecCmp
 D$ Sz_Win32ApiFcn_VarDecCmpR8
 D$ Sz_Win32ApiFcn_VarDecDiv
 D$ Sz_Win32ApiFcn_VarDecFix
 D$ Sz_Win32ApiFcn_VarDecFromBool
 D$ Sz_Win32ApiFcn_VarDecFromCy
 D$ Sz_Win32ApiFcn_VarDecFromDate
 D$ Sz_Win32ApiFcn_VarDecFromDisp
 D$ Sz_Win32ApiFcn_VarDecFromI1
 D$ Sz_Win32ApiFcn_VarDecFromI2
 D$ Sz_Win32ApiFcn_VarDecFromI4
 D$ Sz_Win32ApiFcn_VarDecFromR4
 D$ Sz_Win32ApiFcn_VarDecFromR8
 D$ Sz_Win32ApiFcn_VarDecFromStr
 D$ Sz_Win32ApiFcn_VarDecFromUI1
 D$ Sz_Win32ApiFcn_VarDecFromUI2
 D$ Sz_Win32ApiFcn_VarDecFromUI4
 D$ Sz_Win32ApiFcn_VarDecInt
 D$ Sz_Win32ApiFcn_VarDecMul
 D$ Sz_Win32ApiFcn_VarDecNeg
 D$ Sz_Win32ApiFcn_VarDecRound
 D$ Sz_Win32ApiFcn_VarDecSub
 D$ Sz_Win32ApiFcn_VarDiv
 D$ Sz_Win32ApiFcn_VarEqv
 D$ Sz_Win32ApiFcn_VarFix
 D$ Sz_Win32ApiFcn_VarFormat
 D$ Sz_Win32ApiFcn_VarFormatCurrency
 D$ Sz_Win32ApiFcn_VarFormatDateTime
 D$ Sz_Win32ApiFcn_VarFormatFromTokens
 D$ Sz_Win32ApiFcn_VarFormatNumber
 D$ Sz_Win32ApiFcn_VarFormatPercent
 D$ Sz_Win32ApiFcn_VarI1FromBool
 D$ Sz_Win32ApiFcn_VarI1FromCy
 D$ Sz_Win32ApiFcn_VarI1FromDate
 D$ Sz_Win32ApiFcn_VarI1FromDec
 D$ Sz_Win32ApiFcn_VarI1FromDisp
 D$ Sz_Win32ApiFcn_VarI1FromI2
 D$ Sz_Win32ApiFcn_VarI1FromI4
 D$ Sz_Win32ApiFcn_VarI1FromR4
 D$ Sz_Win32ApiFcn_VarI1FromR8
 D$ Sz_Win32ApiFcn_VarI1FromStr
 D$ Sz_Win32ApiFcn_VarI1FromUI1
 D$ Sz_Win32ApiFcn_VarI1FromUI2
 D$ Sz_Win32ApiFcn_VarI1FromUI4
 D$ Sz_Win32ApiFcn_VarI2FromBool
 D$ Sz_Win32ApiFcn_VarI2FromCy
 D$ Sz_Win32ApiFcn_VarI2FromDate
 D$ Sz_Win32ApiFcn_VarI2FromDec
 D$ Sz_Win32ApiFcn_VarI2FromDisp
 D$ Sz_Win32ApiFcn_VarI2FromI1
 D$ Sz_Win32ApiFcn_VarI2FromI4
 D$ Sz_Win32ApiFcn_VarI2FromR4
 D$ Sz_Win32ApiFcn_VarI2FromR8
 D$ Sz_Win32ApiFcn_VarI2FromStr
 D$ Sz_Win32ApiFcn_VarI2FromUI1
 D$ Sz_Win32ApiFcn_VarI2FromUI2
 D$ Sz_Win32ApiFcn_VarI2FromUI4
 D$ Sz_Win32ApiFcn_VarI4FromBool
 D$ Sz_Win32ApiFcn_VarI4FromCy
 D$ Sz_Win32ApiFcn_VarI4FromDate
 D$ Sz_Win32ApiFcn_VarI4FromDec
 D$ Sz_Win32ApiFcn_VarI4FromDisp
 D$ Sz_Win32ApiFcn_VarI4FromI1
 D$ Sz_Win32ApiFcn_VarI4FromI2
 D$ Sz_Win32ApiFcn_VarI4FromR4
 D$ Sz_Win32ApiFcn_VarI4FromR8
 D$ Sz_Win32ApiFcn_VarI4FromStr
 D$ Sz_Win32ApiFcn_VarI4FromUI1
 D$ Sz_Win32ApiFcn_VarI4FromUI2
 D$ Sz_Win32ApiFcn_VarI4FromUI4
 D$ Sz_Win32ApiFcn_VARIANT_UserFree
 D$ Sz_Win32ApiFcn_VARIANT_UserMarshal
 D$ Sz_Win32ApiFcn_VARIANT_UserSize
 D$ Sz_Win32ApiFcn_VARIANT_UserUnmarshal
 D$ Sz_Win32ApiFcn_VariantChangeType
 D$ Sz_Win32ApiFcn_VariantChangeTypeEx
 D$ Sz_Win32ApiFcn_VariantClear
 D$ Sz_Win32ApiFcn_VariantCopy
 D$ Sz_Win32ApiFcn_VariantCopyInd
 D$ Sz_Win32ApiFcn_VariantInit
 D$ Sz_Win32ApiFcn_VariantTimeToDosDateTime
 D$ Sz_Win32ApiFcn_VariantTimeToSystemTime
 D$ Sz_Win32ApiFcn_VarIdiv
 D$ Sz_Win32ApiFcn_VarImp
 D$ Sz_Win32ApiFcn_VarInt
 D$ Sz_Win32ApiFcn_VarMod
 D$ Sz_Win32ApiFcn_VarMonthName
 D$ Sz_Win32ApiFcn_VarMul
 D$ Sz_Win32ApiFcn_VarNeg
 D$ Sz_Win32ApiFcn_VarNot
 D$ Sz_Win32ApiFcn_VarNumFromParseNum
 D$ Sz_Win32ApiFcn_VarOr
 D$ Sz_Win32ApiFcn_VarParseNumFromStr
 D$ Sz_Win32ApiFcn_VarPow
 D$ Sz_Win32ApiFcn_VarR4CmpR8
 D$ Sz_Win32ApiFcn_VarR4FromBool
 D$ Sz_Win32ApiFcn_VarR4FromCy
 D$ Sz_Win32ApiFcn_VarR4FromDate
 D$ Sz_Win32ApiFcn_VarR4FromDec
 D$ Sz_Win32ApiFcn_VarR4FromDisp
 D$ Sz_Win32ApiFcn_VarR4FromI1
 D$ Sz_Win32ApiFcn_VarR4FromI2
 D$ Sz_Win32ApiFcn_VarR4FromI4
 D$ Sz_Win32ApiFcn_VarR4FromR8
 D$ Sz_Win32ApiFcn_VarR4FromStr
 D$ Sz_Win32ApiFcn_VarR4FromUI1
 D$ Sz_Win32ApiFcn_VarR4FromUI2
 D$ Sz_Win32ApiFcn_VarR4FromUI4
 D$ Sz_Win32ApiFcn_VarR8FromBool
 D$ Sz_Win32ApiFcn_VarR8FromCy
 D$ Sz_Win32ApiFcn_VarR8FromDate
 D$ Sz_Win32ApiFcn_VarR8FromDec
 D$ Sz_Win32ApiFcn_VarR8FromDisp
 D$ Sz_Win32ApiFcn_VarR8FromI1
 D$ Sz_Win32ApiFcn_VarR8FromI2
 D$ Sz_Win32ApiFcn_VarR8FromI4
 D$ Sz_Win32ApiFcn_VarR8FromR4
 D$ Sz_Win32ApiFcn_VarR8FromStr
 D$ Sz_Win32ApiFcn_VarR8FromUI1
 D$ Sz_Win32ApiFcn_VarR8FromUI2
 D$ Sz_Win32ApiFcn_VarR8FromUI4
 D$ Sz_Win32ApiFcn_VarR8Pow
 D$ Sz_Win32ApiFcn_VarR8Round
 D$ Sz_Win32ApiFcn_VarRound
 D$ Sz_Win32ApiFcn_VarSub
 D$ Sz_Win32ApiFcn_VarTokenizeFormatString
 D$ Sz_Win32ApiFcn_VarUdateFromDate
 D$ Sz_Win32ApiFcn_VarUI1FromBool
 D$ Sz_Win32ApiFcn_VarUI1FromCy
 D$ Sz_Win32ApiFcn_VarUI1FromDate
 D$ Sz_Win32ApiFcn_VarUI1FromDec
 D$ Sz_Win32ApiFcn_VarUI1FromDisp
 D$ Sz_Win32ApiFcn_VarUI1FromI1
 D$ Sz_Win32ApiFcn_VarUI1FromI2
 D$ Sz_Win32ApiFcn_VarUI1FromI4
 D$ Sz_Win32ApiFcn_VarUI1FromR4
 D$ Sz_Win32ApiFcn_VarUI1FromR8
 D$ Sz_Win32ApiFcn_VarUI1FromStr
 D$ Sz_Win32ApiFcn_VarUI1FromUI2
 D$ Sz_Win32ApiFcn_VarUI1FromUI4
 D$ Sz_Win32ApiFcn_VarUI2FromBool
 D$ Sz_Win32ApiFcn_VarUI2FromCy
 D$ Sz_Win32ApiFcn_VarUI2FromDate
 D$ Sz_Win32ApiFcn_VarUI2FromDec
 D$ Sz_Win32ApiFcn_VarUI2FromDisp
 D$ Sz_Win32ApiFcn_VarUI2FromI1
 D$ Sz_Win32ApiFcn_VarUI2FromI2
 D$ Sz_Win32ApiFcn_VarUI2FromI4
 D$ Sz_Win32ApiFcn_VarUI2FromR4
 D$ Sz_Win32ApiFcn_VarUI2FromR8
 D$ Sz_Win32ApiFcn_VarUI2FromStr
 D$ Sz_Win32ApiFcn_VarUI2FromUI1
 D$ Sz_Win32ApiFcn_VarUI2FromUI4
 D$ Sz_Win32ApiFcn_VarUI4FromBool
 D$ Sz_Win32ApiFcn_VarUI4FromCy
 D$ Sz_Win32ApiFcn_VarUI4FromDate
 D$ Sz_Win32ApiFcn_VarUI4FromDec
 D$ Sz_Win32ApiFcn_VarUI4FromDisp
 D$ Sz_Win32ApiFcn_VarUI4FromI1
 D$ Sz_Win32ApiFcn_VarUI4FromI2
 D$ Sz_Win32ApiFcn_VarUI4FromI4
 D$ Sz_Win32ApiFcn_VarUI4FromR4
 D$ Sz_Win32ApiFcn_VarUI4FromR8
 D$ Sz_Win32ApiFcn_VarUI4FromStr
 D$ Sz_Win32ApiFcn_VarUI4FromUI1
 D$ Sz_Win32ApiFcn_VarUI4FromUI2
 D$ Sz_Win32ApiFcn_VarWeekdayName
 D$ Sz_Win32ApiFcn_VarXor
 D$ Sz_Win32ApiFcn_VDMBreakThread
 D$ Sz_Win32ApiFcn_VDMConsoleOperation
 D$ Sz_Win32ApiFcn_VDMEnumTaskWOWEx
 D$ Sz_Win32ApiFcn_VDMGetAddrExpression
 D$ Sz_Win32ApiFcn_VDMGetContext
 D$ Sz_Win32ApiFcn_VDMGetDbgFlags
 D$ Sz_Win32ApiFcn_VDMGetModuleSelector
 D$ Sz_Win32ApiFcn_VDMGetPointer
 D$ Sz_Win32ApiFcn_VDMGetSegmentInfo
 D$ Sz_Win32ApiFcn_VDMGetSegtablePointer
 D$ Sz_Win32ApiFcn_VDMGetSelectorModule
 D$ Sz_Win32ApiFcn_VDMGetSymbol
 D$ Sz_Win32ApiFcn_VDMGetThreadContext
 D$ Sz_Win32ApiFcn_VDMGetThreadSelectorEntry
 D$ Sz_Win32ApiFcn_VDMGlobalFirst
 D$ Sz_Win32ApiFcn_VDMGlobalNext
 D$ Sz_Win32ApiFcn_VDMIsModuleLoaded
 D$ Sz_Win32ApiFcn_VDMModuleFirst
 D$ Sz_Win32ApiFcn_VDMModuleNext
 D$ Sz_Win32ApiFcn_VDMOperationStarted
 D$ Sz_Win32ApiFcn_VDMProcessException
 D$ Sz_Win32ApiFcn_VDMSetContext
 D$ Sz_Win32ApiFcn_VDMSetDbgFlags
 D$ Sz_Win32ApiFcn_VDMSetThreadContext
 D$ Sz_Win32ApiFcn_VectorFromBstr
 D$ Sz_Win32ApiFcn_VerFindFileA
 D$ Sz_Win32ApiFcn_VerifyConsoleIoHandle
 D$ Sz_Win32ApiFcn_VerifySupervisorPassword
 D$ Sz_Win32ApiFcn_VerifyTestCaseCount
 D$ Sz_Win32ApiFcn_VerInstallFileA
 D$ Sz_Win32ApiFcn_VerLanguageNameA
 D$ Sz_Win32ApiFcn_VerQueryValueA
 D$ Sz_Win32ApiFcn_VerQueryValueIndexA
 D$ Sz_Win32ApiFcn_VFreeErrors
 D$ Sz_Win32ApiFcn_VideoForWindowsVersion
 D$ Sz_Win32ApiFcn_videoThunk32
 D$ Sz_Win32ApiFcn_VidMemAlloc
 D$ Sz_Win32ApiFcn_VidMemAmountFree
 D$ Sz_Win32ApiFcn_VidMemFini
 D$ Sz_Win32ApiFcn_VidMemFree
 D$ Sz_Win32ApiFcn_VidMemInit
 D$ Sz_Win32ApiFcn_VidMemLargestFree
 D$ Sz_Win32ApiFcn_VirtualAlloc
 D$ Sz_Win32ApiFcn_VirtualAllocEx
 D$ Sz_Win32ApiFcn_VirtualAllocVlm
 D$ Sz_Win32ApiFcn_VirtualBufferExceptionHandler
 D$ Sz_Win32ApiFcn_VirtualFree
 D$ Sz_Win32ApiFcn_VirtualFreeEx
 D$ Sz_Win32ApiFcn_VirtualFreeVlm
 D$ Sz_Win32ApiFcn_VirtualLock
 D$ Sz_Win32ApiFcn_VirtualProtect
 D$ Sz_Win32ApiFcn_VirtualProtectEx
 D$ Sz_Win32ApiFcn_VirtualProtectVlm
 D$ Sz_Win32ApiFcn_VirtualQuery
 D$ Sz_Win32ApiFcn_VirtualQueryEx
 D$ Sz_Win32ApiFcn_VirtualQueryVlm
 D$ Sz_Win32ApiFcn_VirtualUnlock
 D$ Sz_Win32ApiFcn_VkKeyScanA
 D$ Sz_Win32ApiFcn_VkKeyScanExA
 D$ Sz_Win32ApiFcn_VRetrieveDriverErrorsRowCol
 D$ Sz_Win32ApiFcn_WaitCommEvent
 D$ Sz_Win32ApiFcn_WaitForDebugEvent
 D$ Sz_Win32ApiFcn_WaitForInputIdle
 D$ Sz_Win32ApiFcn_WaitForMultipleObjects
 D$ Sz_Win32ApiFcn_WaitForMultipleObjectsEx
 D$ Sz_Win32ApiFcn_WaitForNtmsNotification
 D$ Sz_Win32ApiFcn_WaitForNtmsOperatorRequest
 D$ Sz_Win32ApiFcn_WaitForPrinterChange
 D$ Sz_Win32ApiFcn_WaitForSingleObject
 D$ Sz_Win32ApiFcn_WaitForSingleObjectEx
 D$ Sz_Win32ApiFcn_WaitMessage
 D$ Sz_Win32ApiFcn_WaitNamedPipeA
 D$ Sz_Win32ApiFcn_WantArrows
 D$ Sz_Win32ApiFcn_waveInAddBuffer
 D$ Sz_Win32ApiFcn_waveInClose
 D$ Sz_Win32ApiFcn_waveInGetDevCapsA
 D$ Sz_Win32ApiFcn_waveInGetErrorTextA
 D$ Sz_Win32ApiFcn_waveInGetID
 D$ Sz_Win32ApiFcn_waveInGetNumDevs
 D$ Sz_Win32ApiFcn_waveInGetPosition
 D$ Sz_Win32ApiFcn_waveInMessage
 D$ Sz_Win32ApiFcn_waveInOpen
 D$ Sz_Win32ApiFcn_waveInPrepareHeader
 D$ Sz_Win32ApiFcn_waveInReset
 D$ Sz_Win32ApiFcn_waveInStart
 D$ Sz_Win32ApiFcn_waveInStop
 D$ Sz_Win32ApiFcn_waveInUnprepareHeader
 D$ Sz_Win32ApiFcn_waveOutBreakLoop
 D$ Sz_Win32ApiFcn_waveOutClose
 D$ Sz_Win32ApiFcn_waveOutGetDevCapsA
 D$ Sz_Win32ApiFcn_waveOutGetErrorTextA
 D$ Sz_Win32ApiFcn_waveOutGetID
 D$ Sz_Win32ApiFcn_waveOutGetNumDevs
 D$ Sz_Win32ApiFcn_waveOutGetPitch
 D$ Sz_Win32ApiFcn_waveOutGetPlaybackRate
 D$ Sz_Win32ApiFcn_waveOutGetPosition
 D$ Sz_Win32ApiFcn_waveOutGetVolume
 D$ Sz_Win32ApiFcn_waveOutMessage
 D$ Sz_Win32ApiFcn_waveOutOpen
 D$ Sz_Win32ApiFcn_waveOutPause
 D$ Sz_Win32ApiFcn_waveOutPrepareHeader
 D$ Sz_Win32ApiFcn_waveOutReset
 D$ Sz_Win32ApiFcn_waveOutRestart
 D$ Sz_Win32ApiFcn_waveOutSetPitch
 D$ Sz_Win32ApiFcn_waveOutSetPlaybackRate
 D$ Sz_Win32ApiFcn_waveOutSetVolume
 D$ Sz_Win32ApiFcn_waveOutUnprepareHeader
 D$ Sz_Win32ApiFcn_waveOutWrite
 D$ Sz_Win32ApiFcn_WEP
 D$ Sz_Win32ApiFcn_wglChoosePixelFormat
 D$ Sz_Win32ApiFcn_wglCopyContext
 D$ Sz_Win32ApiFcn_wglCreateContext
 D$ Sz_Win32ApiFcn_wglCreateLayerContext
 D$ Sz_Win32ApiFcn_wglDeleteContext
 D$ Sz_Win32ApiFcn_wglDescribeLayerPlane
 D$ Sz_Win32ApiFcn_wglDescribePixelFormat
 D$ Sz_Win32ApiFcn_wglGetCurrentContext
 D$ Sz_Win32ApiFcn_wglGetCurrentDC
 D$ Sz_Win32ApiFcn_wglGetDefaultProcAddress
 D$ Sz_Win32ApiFcn_wglGetLayerPaletteEntries
 D$ Sz_Win32ApiFcn_wglGetPixelFormat
 D$ Sz_Win32ApiFcn_wglGetProcAddress
 D$ Sz_Win32ApiFcn_wglMakeCurrent
 D$ Sz_Win32ApiFcn_wglRealizeLayerPalette
 D$ Sz_Win32ApiFcn_wglSetLayerPaletteEntries
 D$ Sz_Win32ApiFcn_wglSetPixelFormat
 D$ Sz_Win32ApiFcn_wglShareLists
 D$ Sz_Win32ApiFcn_wglSwapBuffers
 D$ Sz_Win32ApiFcn_wglSwapLayerBuffers
 D$ Sz_Win32ApiFcn_wglSwapMultipleBuffers
 D$ Sz_Win32ApiFcn_wglUseFontBitmapsA
 D$ Sz_Win32ApiFcn_wglUseFontOutlinesA
 D$ Sz_Win32ApiFcn_wid32Message
 D$ Sz_Win32ApiFcn_WideCharToMultiByte
 D$ Sz_Win32ApiFcn_WidenPath
 D$ Sz_Win32ApiFcn_WindowFromAccessibleObject
 D$ Sz_Win32ApiFcn_WindowFromDC
 D$ Sz_Win32ApiFcn_WindowFromPoint
 D$ Sz_Win32ApiFcn_WinExec
 D$ Sz_Win32ApiFcn_WinHelpA
 D$ Sz_Win32ApiFcn_WinLoadTrustProvider
 D$ Sz_Win32ApiFcn_WinMain
 D$ Sz_Win32ApiFcn_WinMainN
 D$ Sz_Win32ApiFcn_winmmSetDebugLevel
 D$ Sz_Win32ApiFcn_WINNLSEnableIME
 D$ Sz_Win32ApiFcn_WINNLSGetEnableStatus
 D$ Sz_Win32ApiFcn_WINNLSGetIMEHotkey
 D$ Sz_Win32ApiFcn_WinSubmitCertificate
 D$ Sz_Win32ApiFcn_WinTrustProviderClientInitialize
 D$ Sz_Win32ApiFcn_WinVerifyTrust
 D$ Sz_Win32ApiFcn_wireTeapot
 D$ Sz_Win32ApiFcn_WNetAddConnection2A
 D$ Sz_Win32ApiFcn_WNetAddConnection3A
 D$ Sz_Win32ApiFcn_WNetAddConnectionA
 D$ Sz_Win32ApiFcn_WNetCancelConnection2A
 D$ Sz_Win32ApiFcn_WNetCancelConnectionA
 D$ Sz_Win32ApiFcn_WNetClearConnections
 D$ Sz_Win32ApiFcn_WNetCloseEnum
 D$ Sz_Win32ApiFcn_WNetConnectionDialog
 D$ Sz_Win32ApiFcn_WNetConnectionDialog1A
 D$ Sz_Win32ApiFcn_WNetConnectionDialog2
 D$ Sz_Win32ApiFcn_WNetDirectoryNotifyA
 D$ Sz_Win32ApiFcn_WNetDisconnectDialog
 D$ Sz_Win32ApiFcn_WNetDisconnectDialog1A
 D$ Sz_Win32ApiFcn_WNetDisconnectDialog2
 D$ Sz_Win32ApiFcn_WNetEnumResourceA
 D$ Sz_Win32ApiFcn_WNetFMXEditPerm
 D$ Sz_Win32ApiFcn_WNetFMXGetPermCaps
 D$ Sz_Win32ApiFcn_WNetFMXGetPermHelp
 D$ Sz_Win32ApiFcn_WNetFormatNetworkNameA
 D$ Sz_Win32ApiFcn_WNetGetConnection2A
 D$ Sz_Win32ApiFcn_WNetGetConnection3A
 D$ Sz_Win32ApiFcn_WNetGetConnectionA
 D$ Sz_Win32ApiFcn_WNetGetDirectoryTypeA
 D$ Sz_Win32ApiFcn_WNetGetLastErrorA
 D$ Sz_Win32ApiFcn_WNetGetNetworkInformationA
 D$ Sz_Win32ApiFcn_WNetGetPropertyTextA
 D$ Sz_Win32ApiFcn_WNetGetProviderNameA
 D$ Sz_Win32ApiFcn_WNetGetProviderTypeA
 D$ Sz_Win32ApiFcn_WNetGetResourceInformationA
 D$ Sz_Win32ApiFcn_WNetGetResourceParentA
 D$ Sz_Win32ApiFcn_WNetGetSearchDialog
 D$ Sz_Win32ApiFcn_WNetGetUniversalNameA
 D$ Sz_Win32ApiFcn_WNetGetUserA
 D$ Sz_Win32ApiFcn_WNetLogonNotify
 D$ Sz_Win32ApiFcn_WNetOpenEnumA
 D$ Sz_Win32ApiFcn_WNetPasswordChangeNotify
 D$ Sz_Win32ApiFcn_WNetPropertyDialogA
 D$ Sz_Win32ApiFcn_WNetSetConnectionA
 D$ Sz_Win32ApiFcn_WNetSetLastErrorA
 D$ Sz_Win32ApiFcn_WNetSupportGlobalEnum
 D$ Sz_Win32ApiFcn_WNetUseConnectionA
 D$ Sz_Win32ApiFcn_wod32Message
 D$ Sz_Win32ApiFcn_WOW32DriverCallback
 D$ Sz_Win32ApiFcn_WOW32ResolveMultiMediaHandle
 D$ Sz_Win32ApiFcn_WOWAppExit
 D$ Sz_Win32ApiFcn_WOWCallback16
 D$ Sz_Win32ApiFcn_WOWCallback16Ex
 D$ Sz_Win32ApiFcn_WOWDirectedYield16
 D$ Sz_Win32ApiFcn_WOWGetDescriptor
 D$ Sz_Win32ApiFcn_WOWGetVDMPointer
 D$ Sz_Win32ApiFcn_WOWGetVDMPointerFix
 D$ Sz_Win32ApiFcn_WOWGetVDMPointerUnfix
 D$ Sz_Win32ApiFcn_WOWGlobalAlloc16
 D$ Sz_Win32ApiFcn_WOWGlobalAllocLock16
 D$ Sz_Win32ApiFcn_WOWGlobalFree16
 D$ Sz_Win32ApiFcn_WOWGlobalLock16
 D$ Sz_Win32ApiFcn_WOWGlobalLockSize16
 D$ Sz_Win32ApiFcn_WOWGlobalUnlock16
 D$ Sz_Win32ApiFcn_WOWGlobalUnlockFree16
 D$ Sz_Win32ApiFcn_WOWHandle16
 D$ Sz_Win32ApiFcn_WOWHandle32
 D$ Sz_Win32ApiFcn_WOWShellExecute
 D$ Sz_Win32ApiFcn_WOWYield16
 D$ Sz_Win32ApiFcn_WpBindToSiteA
 D$ Sz_Win32ApiFcn_WpCreateSiteA
 D$ Sz_Win32ApiFcn_WpDeleteSiteA
 D$ Sz_Win32ApiFcn_WpDoesSiteExistA
 D$ Sz_Win32ApiFcn_WpEnumProvidersA
 D$ Sz_Win32ApiFcn_WpGetErrorStringA
 D$ Sz_Win32ApiFcn_WpListSitesA
 D$ Sz_Win32ApiFcn_WpPostA
 D$ Sz_Win32ApiFcn_WPUCompleteOverlappedRequest
 D$ Sz_Win32ApiFcn_WrapCompressedRTFStream
 D$ Sz_Win32ApiFcn_WrapProgress
 D$ Sz_Win32ApiFcn_WrapStoreEntryID
 D$ Sz_Win32ApiFcn_WriteBSTR
 D$ Sz_Win32ApiFcn_WriteClassStg
 D$ Sz_Win32ApiFcn_WriteClassStm
 D$ Sz_Win32ApiFcn_WriteConsoleA
 D$ Sz_Win32ApiFcn_WriteConsoleInputA
 D$ Sz_Win32ApiFcn_WriteConsoleInputVDMA
 D$ Sz_Win32ApiFcn_WriteConsoleOutputA
 D$ Sz_Win32ApiFcn_WriteConsoleOutputAttribute
 D$ Sz_Win32ApiFcn_WriteConsoleOutputCharacterA
 D$ Sz_Win32ApiFcn_WriteFile
 D$ Sz_Win32ApiFcn_WriteFileEx
 D$ Sz_Win32ApiFcn_WriteFileGather
 D$ Sz_Win32ApiFcn_WriteFileVlm
 D$ Sz_Win32ApiFcn_WriteFmtUserTypeStg
 D$ Sz_Win32ApiFcn_WriteHitLogging
 D$ Sz_Win32ApiFcn_WriteHWL
 D$ Sz_Win32ApiFcn_WriteInt
 D$ Sz_Win32ApiFcn_WriteOleStg
 D$ Sz_Win32ApiFcn_WritePrinter
 D$ Sz_Win32ApiFcn_WritePrivateProfileSectionA
 D$ Sz_Win32ApiFcn_WritePrivateProfileStringA
 D$ Sz_Win32ApiFcn_WritePrivateProfileStructA
 D$ Sz_Win32ApiFcn_WriteProcessMemory
 D$ Sz_Win32ApiFcn_WriteProcessMemoryVlm
 D$ Sz_Win32ApiFcn_WriteProfileSectionA
 D$ Sz_Win32ApiFcn_WriteProfileStringA
 D$ Sz_Win32ApiFcn_WriteRaw
 D$ Sz_Win32ApiFcn_WriteStringStream
 D$ Sz_Win32ApiFcn_WriteTapemark
 D$ Sz_Win32ApiFcn_WSAAccept
 D$ Sz_Win32ApiFcn_WSAAddressToStringA
 D$ Sz_Win32ApiFcn_WSAAsyncGetHostByAddr
 D$ Sz_Win32ApiFcn_WSAAsyncGetHostByName
 D$ Sz_Win32ApiFcn_WSAAsyncGetProtoByName
 D$ Sz_Win32ApiFcn_WSAAsyncGetProtoByNumber
 D$ Sz_Win32ApiFcn_WSAAsyncGetServByName
 D$ Sz_Win32ApiFcn_WSAAsyncGetServByPort
 D$ Sz_Win32ApiFcn_WSAAsyncSelect
 D$ Sz_Win32ApiFcn_WSACancelAsyncRequest
 D$ Sz_Win32ApiFcn_WSACancelBlockingCall
 D$ Sz_Win32ApiFcn_WSACleanup
 D$ Sz_Win32ApiFcn_WSACloseEvent
 D$ Sz_Win32ApiFcn_WSAConnect
 D$ Sz_Win32ApiFcn_WSACreateEvent
 D$ Sz_Win32ApiFcn_WSADuplicateSocketA
 D$ Sz_Win32ApiFcn_WSAEnumNameSpaceProvidersA
 D$ Sz_Win32ApiFcn_WSAEnumNetworkEvents
 D$ Sz_Win32ApiFcn_WSAEnumProtocolsA
 D$ Sz_Win32ApiFcn_WSAEventSelect
 D$ Sz_Win32ApiFcn_WSAGetLastError
 D$ Sz_Win32ApiFcn_WSAGetOverlappedResult
 D$ Sz_Win32ApiFcn_WSAGetQOSByName
 D$ Sz_Win32ApiFcn_WSAGetServiceClassInfoA
 D$ Sz_Win32ApiFcn_WSAGetServiceClassNameByClassIdA
 D$ Sz_Win32ApiFcn_WSAHtonl
 D$ Sz_Win32ApiFcn_WSAHtons
 D$ Sz_Win32ApiFcn_WSAInstallServiceClassA
 D$ Sz_Win32ApiFcn_WSAIoctl
 D$ Sz_Win32ApiFcn_WSAIsBlocking
 D$ Sz_Win32ApiFcn_WSAJoinLeaf
 D$ Sz_Win32ApiFcn_WSALookupServiceBeginA
 D$ Sz_Win32ApiFcn_WSALookupServiceEnd
 D$ Sz_Win32ApiFcn_WSALookupServiceNextA
 D$ Sz_Win32ApiFcn_WSANtohl
 D$ Sz_Win32ApiFcn_WSANtohs
 D$ Sz_Win32ApiFcn_WSAProviderConfigChange
 D$ Sz_Win32ApiFcn_WSARecv
 D$ Sz_Win32ApiFcn_WSARecvDisconnect
 D$ Sz_Win32ApiFcn_WSARecvEx
 D$ Sz_Win32ApiFcn_WSARecvFrom
 D$ Sz_Win32ApiFcn_WSARemoveServiceClass
 D$ Sz_Win32ApiFcn_WSAResetEvent
 D$ Sz_Win32ApiFcn_WSASend
 D$ Sz_Win32ApiFcn_WSASendDisconnect
 D$ Sz_Win32ApiFcn_WSASendTo
 D$ Sz_Win32ApiFcn_WSASetBlockingHook
 D$ Sz_Win32ApiFcn_WSASetEvent
 D$ Sz_Win32ApiFcn_WSASetLastError
 D$ Sz_Win32ApiFcn_WSASetServiceA
 D$ Sz_Win32ApiFcn_WSASocketA
 D$ Sz_Win32ApiFcn_WSAStartup
 D$ Sz_Win32ApiFcn_WSAStringToAddressA
 D$ Sz_Win32ApiFcn_WSAUnhookBlockingHook
 D$ Sz_Win32ApiFcn_WSAWaitForMultipleEvents
 D$ Sz_Win32ApiFcn_WSCDeinstallProvider
 D$ Sz_Win32ApiFcn_WSCEnableNSProvider
 D$ Sz_Win32ApiFcn_WSCEnumProtocols
 D$ Sz_Win32ApiFcn_WSCGetProviderPath
 D$ Sz_Win32ApiFcn_WSCInstallNameSpace
 D$ Sz_Win32ApiFcn_WSCInstallProvider
 D$ Sz_Win32ApiFcn_WSCUnInstallNameSpace
 D$ Sz_Win32ApiFcn_WSCWriteProviderOrder
 D$ Sz_Win32ApiFcn_wvsprintfA
 D$ Sz_Win32ApiFcn_xformvec3
 D$ Sz_Win32ApiFcn_XRegThunkEntry]


[Sz_Win32ApiFcn__CPPValidateParameters: B$ "__CPPValidateParameters", 0]
[Sz_Win32ApiFcn___ValidateParameters: B$ "__ValidateParameters", 0]
[Sz_Win32ApiFcn___WSAFDIsSet: B$ "__WSAFDIsSet", 0]
[Sz_Win32ApiFcn__hread: B$ "_hread", 0]
[Sz_Win32ApiFcn__hwrite: B$ "_hwrite", 0]
[Sz_Win32ApiFcn__lclose: B$ "_lclose", 0]
[Sz_Win32ApiFcn__lcreat: B$ "_lcreat", 0]
[Sz_Win32ApiFcn__llseek: B$ "_llseek", 0]
[Sz_Win32ApiFcn__lopen: B$ "_lopen", 0]
[Sz_Win32ApiFcn__lread: B$ "_lread", 0]
[Sz_Win32ApiFcn__lwrite: B$ "_lwrite", 0]
[Sz_Win32ApiFcn__TrackMouseEvent: B$ "_TrackMouseEvent", 0]
[Sz_Win32ApiFcn_AbortDoc: B$ "AbortDoc", 0]
[Sz_Win32ApiFcn_AbortPath: B$ "AbortPath", 0]
[Sz_Win32ApiFcn_AbortPrinter: B$ "AbortPrinter", 0]
[Sz_Win32ApiFcn_AbortRun: B$ "AbortRun", 0]
[Sz_Win32ApiFcn_AbortSystemShutdownA: B$ "AbortSystemShutdownA", 0]
[Sz_Win32ApiFcn_accept: B$ "accept", 0]
[Sz_Win32ApiFcn_AcceptEx: B$ "AcceptEx", 0]
[Sz_Win32ApiFcn_AccessCheck: B$ "AccessCheck", 0]
[Sz_Win32ApiFcn_AccessCheckAndAuditAlarmA: B$ "AccessCheckAndAuditAlarmA", 0]
[Sz_Win32ApiFcn_AccessCheckByType: B$ "AccessCheckByType", 0]
[Sz_Win32ApiFcn_AccessCheckByTypeAndAuditAlarmA: B$ "AccessCheckByTypeAndAuditAlarmA", 0]
[Sz_Win32ApiFcn_AccessCheckByTypeResultList: B$ "AccessCheckByTypeResultList", 0]
[Sz_Win32ApiFcn_AccessCheckByTypeResultListAndAuditAlarmA: B$ "AccessCheckByTypeResultListAndAuditAlarmA", 0]
[Sz_Win32ApiFcn_AccessibleChildren: B$ "AccessibleChildren", 0]
[Sz_Win32ApiFcn_AccessibleObjectFromEvent: B$ "AccessibleObjectFromEvent", 0]
[Sz_Win32ApiFcn_AccessibleObjectFromPoint: B$ "AccessibleObjectFromPoint", 0]
[Sz_Win32ApiFcn_AccessibleObjectFromWindow: B$ "AccessibleObjectFromWindow", 0]
[Sz_Win32ApiFcn_AccessNtmsLibraryDoor: B$ "AccessNtmsLibraryDoor", 0]
[Sz_Win32ApiFcn_acmDriverAddA: B$ "acmDriverAddA", 0]
[Sz_Win32ApiFcn_acmDriverClose: B$ "acmDriverClose", 0]
[Sz_Win32ApiFcn_acmDriverDetailsA: B$ "acmDriverDetailsA", 0]
[Sz_Win32ApiFcn_acmDriverEnum: B$ "acmDriverEnum", 0]
[Sz_Win32ApiFcn_acmDriverID: B$ "acmDriverID", 0]
[Sz_Win32ApiFcn_acmDriverMessage: B$ "acmDriverMessage", 0]
[Sz_Win32ApiFcn_acmDriverOpen: B$ "acmDriverOpen", 0]
[Sz_Win32ApiFcn_acmDriverPriority: B$ "acmDriverPriority", 0]
[Sz_Win32ApiFcn_acmDriverRemove: B$ "acmDriverRemove", 0]
[Sz_Win32ApiFcn_acmFilterChooseA: B$ "acmFilterChooseA", 0]
[Sz_Win32ApiFcn_acmFilterDetailsA: B$ "acmFilterDetailsA", 0]
[Sz_Win32ApiFcn_acmFilterEnumA: B$ "acmFilterEnumA", 0]
[Sz_Win32ApiFcn_acmFilterTagDetailsA: B$ "acmFilterTagDetailsA", 0]
[Sz_Win32ApiFcn_acmFilterTagEnumA: B$ "acmFilterTagEnumA", 0]
[Sz_Win32ApiFcn_acmFormatChooseA: B$ "acmFormatChooseA", 0]
[Sz_Win32ApiFcn_acmFormatDetailsA: B$ "acmFormatDetailsA", 0]
[Sz_Win32ApiFcn_acmFormatEnumA: B$ "acmFormatEnumA", 0]
[Sz_Win32ApiFcn_acmFormatSuggest: B$ "acmFormatSuggest", 0]
[Sz_Win32ApiFcn_acmFormatTagDetailsA: B$ "acmFormatTagDetailsA", 0]
[Sz_Win32ApiFcn_acmFormatTagEnumA: B$ "acmFormatTagEnumA", 0]
[Sz_Win32ApiFcn_acmGetVersion: B$ "acmGetVersion", 0]
[Sz_Win32ApiFcn_acmMessage32: B$ "acmMessage32", 0]
[Sz_Win32ApiFcn_acmMetrics: B$ "acmMetrics", 0]
[Sz_Win32ApiFcn_acmStreamClose: B$ "acmStreamClose", 0]
[Sz_Win32ApiFcn_acmStreamConvert: B$ "acmStreamConvert", 0]
[Sz_Win32ApiFcn_acmStreamMessage: B$ "acmStreamMessage", 0]
[Sz_Win32ApiFcn_acmStreamOpen: B$ "acmStreamOpen", 0]
[Sz_Win32ApiFcn_acmStreamPrepareHeader: B$ "acmStreamPrepareHeader", 0]
[Sz_Win32ApiFcn_acmStreamReset: B$ "acmStreamReset", 0]
[Sz_Win32ApiFcn_acmStreamSize: B$ "acmStreamSize", 0]
[Sz_Win32ApiFcn_acmStreamUnprepareHeader: B$ "acmStreamUnprepareHeader", 0]
[Sz_Win32ApiFcn_AcquireSCMLock: B$ "AcquireSCMLock", 0]
[Sz_Win32ApiFcn_AcsLan: B$ "AcsLan", 0]
[Sz_Win32ApiFcn_ActivateKeyboardLayout: B$ "ActivateKeyboardLayout", 0]
[Sz_Win32ApiFcn_add3: B$ "add3", 0]
[Sz_Win32ApiFcn_AddAccessAllowedAce: B$ "AddAccessAllowedAce", 0]
[Sz_Win32ApiFcn_AddAccessAllowedAceEx: B$ "AddAccessAllowedAceEx", 0]
[Sz_Win32ApiFcn_AddAccessAllowedObjectAce: B$ "AddAccessAllowedObjectAce", 0]
[Sz_Win32ApiFcn_AddAccessDeniedAce: B$ "AddAccessDeniedAce", 0]
[Sz_Win32ApiFcn_AddAccessDeniedAceEx: B$ "AddAccessDeniedAceEx", 0]
[Sz_Win32ApiFcn_AddAccessDeniedObjectAce: B$ "AddAccessDeniedObjectAce", 0]
[Sz_Win32ApiFcn_AddAce: B$ "AddAce", 0]
[Sz_Win32ApiFcn_AddAtomA: B$ "AddAtomA", 0]
[Sz_Win32ApiFcn_AddAuditAccessAce: B$ "AddAuditAccessAce", 0]
[Sz_Win32ApiFcn_AddAuditAccessAceEx: B$ "AddAuditAccessAceEx", 0]
[Sz_Win32ApiFcn_AddAuditAccessObjectAce: B$ "AddAuditAccessObjectAce", 0]
[Sz_Win32ApiFcn_AddClusterResourceDependency: B$ "AddClusterResourceDependency", 0]
[Sz_Win32ApiFcn_AddClusterResourceNode: B$ "AddClusterResourceNode", 0]
[Sz_Win32ApiFcn_AddConsoleAliasA: B$ "AddConsoleAliasA", 0]
[Sz_Win32ApiFcn_AddFontMemResourceEx: B$ "AddFontMemResourceEx", 0]
[Sz_Win32ApiFcn_AddFontResourceA: B$ "AddFontResourceA", 0]
[Sz_Win32ApiFcn_AddFontResourceExA: B$ "AddFontResourceExA", 0]
[Sz_Win32ApiFcn_AddFormA: B$ "AddFormA", 0]
[Sz_Win32ApiFcn_AddInksetInterval: B$ "AddInksetInterval", 0]
[Sz_Win32ApiFcn_AddJobA: B$ "AddJobA", 0]
[Sz_Win32ApiFcn_AddMIMEFileTypesPS: B$ "AddMIMEFileTypesPS", 0]
[Sz_Win32ApiFcn_AddMiniIconToList: B$ "AddMiniIconToList", 0]
[Sz_Win32ApiFcn_AddMonitorA: B$ "AddMonitorA", 0]
[Sz_Win32ApiFcn_AddPenDataHRC: B$ "AddPenDataHRC", 0]
[Sz_Win32ApiFcn_AddPenInputHRC: B$ "AddPenInputHRC", 0]
[Sz_Win32ApiFcn_AddPerMachineConnectionA: B$ "AddPerMachineConnectionA", 0]
[Sz_Win32ApiFcn_AddPointsPenData: B$ "AddPointsPenData", 0]
[Sz_Win32ApiFcn_AddPortA: B$ "AddPortA", 0]
[Sz_Win32ApiFcn_AddPortExA: B$ "AddPortExA", 0]
[Sz_Win32ApiFcn_AddPrinterA: B$ "AddPrinterA", 0]
[Sz_Win32ApiFcn_AddPrinterConnectionA: B$ "AddPrinterConnectionA", 0]
[Sz_Win32ApiFcn_AddPrinterConnectionUI: B$ "AddPrinterConnectionUI", 0]
[Sz_Win32ApiFcn_AddPrinterDriverA: B$ "AddPrinterDriverA", 0]
[Sz_Win32ApiFcn_AddPrinterDriverExA: B$ "AddPrinterDriverExA", 0]
[Sz_Win32ApiFcn_AddPrintProcessorA: B$ "AddPrintProcessorA", 0]
[Sz_Win32ApiFcn_AddPrintProvidorA: B$ "AddPrintProvidorA", 0]
[Sz_Win32ApiFcn_AddTagToGroupOrderListEntry: B$ "AddTagToGroupOrderListEntry", 0]
[Sz_Win32ApiFcn_AddWordsHWL: B$ "AddWordsHWL", 0]
[Sz_Win32ApiFcn_AdjustTokenGroups: B$ "AdjustTokenGroups", 0]
[Sz_Win32ApiFcn_AdjustTokenPrivileges: B$ "AdjustTokenPrivileges", 0]
[Sz_Win32ApiFcn_AdjustWindowRect: B$ "AdjustWindowRect", 0]
[Sz_Win32ApiFcn_AdjustWindowRectEx: B$ "AdjustWindowRectEx", 0]
[Sz_Win32ApiFcn_ADsBuildEnumerator: B$ "ADsBuildEnumerator", 0]
[Sz_Win32ApiFcn_AdsBuildVarArrayInt: B$ "AdsBuildVarArrayInt", 0]
[Sz_Win32ApiFcn_AdsBuildVarArrayStr: B$ "AdsBuildVarArrayStr", 0]
[Sz_Win32ApiFcn_AdsEncodeBinaryData: B$ "AdsEncodeBinaryData", 0]
[Sz_Win32ApiFcn_ADsEnumerateNext: B$ "ADsEnumerateNext", 0]
[Sz_Win32ApiFcn_AdsFreeAdsValues: B$ "AdsFreeAdsValues", 0]
[Sz_Win32ApiFcn_ADsFreeEnumerator: B$ "ADsFreeEnumerator", 0]
[Sz_Win32ApiFcn_ADsGetLastError: B$ "ADsGetLastError", 0]
[Sz_Win32ApiFcn_ADsGetObject: B$ "ADsGetObject", 0]
[Sz_Win32ApiFcn_ADsOpenObject: B$ "ADsOpenObject", 0]
[Sz_Win32ApiFcn_ADsSetLastError: B$ "ADsSetLastError", 0]
[Sz_Win32ApiFcn_AdsTypeToPropVariant: B$ "AdsTypeToPropVariant", 0]
[Sz_Win32ApiFcn_AdvancedDocumentPropertiesA: B$ "AdvancedDocumentPropertiesA", 0]
[Sz_Win32ApiFcn_AdvancedSetupDialog: B$ "AdvancedSetupDialog", 0]
[Sz_Win32ApiFcn_AllocADsMem: B$ "AllocADsMem", 0]
[Sz_Win32ApiFcn_AllocADsStr: B$ "AllocADsStr", 0]
[Sz_Win32ApiFcn_AllocateAndInitializeSid: B$ "AllocateAndInitializeSid", 0]
[Sz_Win32ApiFcn_AllocateLocallyUniqueId: B$ "AllocateLocallyUniqueId", 0]
[Sz_Win32ApiFcn_AllocateMemory: B$ "AllocateMemory", 0]
[Sz_Win32ApiFcn_AllocateNtmsMedia: B$ "AllocateNtmsMedia", 0]
[Sz_Win32ApiFcn_AllocateZeroedMemory: B$ "AllocateZeroedMemory", 0]
[Sz_Win32ApiFcn_AllocConsole: B$ "AllocConsole", 0]
[Sz_Win32ApiFcn_AlphaBlend: B$ "AlphaBlend", 0]
[Sz_Win32ApiFcn_AMGetErrorTextA: B$ "AMGetErrorTextA", 0]
[Sz_Win32ApiFcn_AMGetWideString: B$ "AMGetWideString", 0]
[Sz_Win32ApiFcn_AMovieDllRegisterServer: B$ "AMovieDllRegisterServer", 0]
[Sz_Win32ApiFcn_AMovieDllRegisterServer2: B$ "AMovieDllRegisterServer2", 0]
[Sz_Win32ApiFcn_AMovieDllUnregisterServer: B$ "AMovieDllUnregisterServer", 0]
[Sz_Win32ApiFcn_AMovieSetupRegisterFilter: B$ "AMovieSetupRegisterFilter", 0]
[Sz_Win32ApiFcn_AMovieSetupRegisterFilter2: B$ "AMovieSetupRegisterFilter2", 0]
[Sz_Win32ApiFcn_AMovieSetupRegisterServer: B$ "AMovieSetupRegisterServer", 0]
[Sz_Win32ApiFcn_AMovieSetupUnregisterServer: B$ "AMovieSetupUnregisterServer", 0]
[Sz_Win32ApiFcn_AmpFactorToDB: B$ "AmpFactorToDB", 0]
[Sz_Win32ApiFcn_AngleArc: B$ "AngleArc", 0]
[Sz_Win32ApiFcn_AnimatePalette: B$ "AnimatePalette", 0]
[Sz_Win32ApiFcn_AnimateWindow: B$ "AnimateWindow", 0]
[Sz_Win32ApiFcn_AnyPopup: B$ "AnyPopup", 0]
[Sz_Win32ApiFcn_AppCleanup: B$ "AppCleanup", 0]
[Sz_Win32ApiFcn_AppendMenuA: B$ "AppendMenuA", 0]
[Sz_Win32ApiFcn_AppendStringToMultiSz: B$ "AppendStringToMultiSz", 0]
[Sz_Win32ApiFcn_Arc: B$ "Arc", 0]
[Sz_Win32ApiFcn_ArcTo: B$ "ArcTo", 0]
[Sz_Win32ApiFcn_AreAllAccessesGranted: B$ "AreAllAccessesGranted", 0]
[Sz_Win32ApiFcn_AreAnyAccessesGranted: B$ "AreAnyAccessesGranted", 0]
[Sz_Win32ApiFcn_AreFileApisANSI: B$ "AreFileApisANSI", 0]
[Sz_Win32ApiFcn_Arith_Close: B$ "Arith_Close", 0]
[Sz_Win32ApiFcn_Arith_Decode_Bits: B$ "Arith_Decode_Bits", 0]
[Sz_Win32ApiFcn_Arith_Init: B$ "Arith_Init", 0]
[Sz_Win32ApiFcn_ArrangeIconicWindows: B$ "ArrangeIconicWindows", 0]
[Sz_Win32ApiFcn_AssertFail: B$ "AssertFail", 0]
[Sz_Win32ApiFcn_AssignProcessToJobObject: B$ "AssignProcessToJobObject", 0]
[Sz_Win32ApiFcn_AssociateColorProfileWithDeviceA: B$ "AssociateColorProfileWithDeviceA", 0]
[Sz_Win32ApiFcn_atoui: B$ "atoui", 0]
[Sz_Win32ApiFcn_AttachThreadInput: B$ "AttachThreadInput", 0]
[Sz_Win32ApiFcn_aux32Message: B$ "aux32Message", 0]
[Sz_Win32ApiFcn_auxCloseWindow: B$ "auxCloseWindow", 0]
[Sz_Win32ApiFcn_auxCreateFont: B$ "auxCreateFont", 0]
[Sz_Win32ApiFcn_auxDIBImageLoadA: B$ "auxDIBImageLoadA", 0]
[Sz_Win32ApiFcn_auxDrawStrA: B$ "auxDrawStrA", 0]
[Sz_Win32ApiFcn_auxExposeFunc: B$ "auxExposeFunc", 0]
[Sz_Win32ApiFcn_auxGetColorMapSize: B$ "auxGetColorMapSize", 0]
[Sz_Win32ApiFcn_auxGetDevCapsA: B$ "auxGetDevCapsA", 0]
[Sz_Win32ApiFcn_auxGetDisplayMode: B$ "auxGetDisplayMode", 0]
[Sz_Win32ApiFcn_auxGetDisplayModeID: B$ "auxGetDisplayModeID", 0]
[Sz_Win32ApiFcn_auxGetDisplayModePolicy: B$ "auxGetDisplayModePolicy", 0]
[Sz_Win32ApiFcn_auxGetHDC: B$ "auxGetHDC", 0]
[Sz_Win32ApiFcn_auxGetHGLRC: B$ "auxGetHGLRC", 0]
[Sz_Win32ApiFcn_auxGetHWND: B$ "auxGetHWND", 0]
[Sz_Win32ApiFcn_auxGetMouseLoc: B$ "auxGetMouseLoc", 0]
[Sz_Win32ApiFcn_auxGetNumDevs: B$ "auxGetNumDevs", 0]
[Sz_Win32ApiFcn_auxGetVolume: B$ "auxGetVolume", 0]
[Sz_Win32ApiFcn_auxIdleFunc: B$ "auxIdleFunc", 0]
[Sz_Win32ApiFcn_auxInitDisplayMode: B$ "auxInitDisplayMode", 0]
[Sz_Win32ApiFcn_auxInitDisplayModeID: B$ "auxInitDisplayModeID", 0]
[Sz_Win32ApiFcn_auxInitDisplayModePolicy: B$ "auxInitDisplayModePolicy", 0]
[Sz_Win32ApiFcn_auxInitPosition: B$ "auxInitPosition", 0]
[Sz_Win32ApiFcn_auxInitWindowA: B$ "auxInitWindowA", 0]
[Sz_Win32ApiFcn_auxKeyFunc: B$ "auxKeyFunc", 0]
[Sz_Win32ApiFcn_auxMainLoop: B$ "auxMainLoop", 0]
[Sz_Win32ApiFcn_auxMouseFunc: B$ "auxMouseFunc", 0]
[Sz_Win32ApiFcn_auxOutMessage: B$ "auxOutMessage", 0]
[Sz_Win32ApiFcn_auxQuit: B$ "auxQuit", 0]
[Sz_Win32ApiFcn_auxReshapeFunc: B$ "auxReshapeFunc", 0]
[Sz_Win32ApiFcn_auxRGBImageLoadA: B$ "auxRGBImageLoadA", 0]
[Sz_Win32ApiFcn_auxSetFogRamp: B$ "auxSetFogRamp", 0]
[Sz_Win32ApiFcn_auxSetGreyRamp: B$ "auxSetGreyRamp", 0]
[Sz_Win32ApiFcn_auxSetOneColor: B$ "auxSetOneColor", 0]
[Sz_Win32ApiFcn_auxSetRGBMap: B$ "auxSetRGBMap", 0]
[Sz_Win32ApiFcn_auxSetVolume: B$ "auxSetVolume", 0]
[Sz_Win32ApiFcn_auxSolidBox: B$ "auxSolidBox", 0]
[Sz_Win32ApiFcn_auxSolidCone: B$ "auxSolidCone", 0]
[Sz_Win32ApiFcn_auxSolidCube: B$ "auxSolidCube", 0]
[Sz_Win32ApiFcn_auxSolidCylinder: B$ "auxSolidCylinder", 0]
[Sz_Win32ApiFcn_auxSolidDodecahedron: B$ "auxSolidDodecahedron", 0]
[Sz_Win32ApiFcn_auxSolidIcosahedron: B$ "auxSolidIcosahedron", 0]
[Sz_Win32ApiFcn_auxSolidOctahedron: B$ "auxSolidOctahedron", 0]
[Sz_Win32ApiFcn_auxSolidSphere: B$ "auxSolidSphere", 0]
[Sz_Win32ApiFcn_auxSolidTeapot: B$ "auxSolidTeapot", 0]
[Sz_Win32ApiFcn_auxSolidTetrahedron: B$ "auxSolidTetrahedron", 0]
[Sz_Win32ApiFcn_auxSolidTorus: B$ "auxSolidTorus", 0]
[Sz_Win32ApiFcn_auxSwapBuffers: B$ "auxSwapBuffers", 0]
[Sz_Win32ApiFcn_auxWireBox: B$ "auxWireBox", 0]
[Sz_Win32ApiFcn_auxWireCone: B$ "auxWireCone", 0]
[Sz_Win32ApiFcn_auxWireCube: B$ "auxWireCube", 0]
[Sz_Win32ApiFcn_auxWireCylinder: B$ "auxWireCylinder", 0]
[Sz_Win32ApiFcn_auxWireDodecahedron: B$ "auxWireDodecahedron", 0]
[Sz_Win32ApiFcn_auxWireIcosahedron: B$ "auxWireIcosahedron", 0]
[Sz_Win32ApiFcn_auxWireOctahedron: B$ "auxWireOctahedron", 0]
[Sz_Win32ApiFcn_auxWireSphere: B$ "auxWireSphere", 0]
[Sz_Win32ApiFcn_auxWireTeapot: B$ "auxWireTeapot", 0]
[Sz_Win32ApiFcn_auxWireTetrahedron: B$ "auxWireTetrahedron", 0]
[Sz_Win32ApiFcn_auxWireTorus: B$ "auxWireTorus", 0]
[Sz_Win32ApiFcn_AVIBuildFilterA: B$ "AVIBuildFilterA", 0]
[Sz_Win32ApiFcn_AVIClearClipboard: B$ "AVIClearClipboard", 0]
[Sz_Win32ApiFcn_AVIFileAddRef: B$ "AVIFileAddRef", 0]
[Sz_Win32ApiFcn_AVIFileCreateStreamA: B$ "AVIFileCreateStreamA", 0]
[Sz_Win32ApiFcn_AVIFileEndRecord: B$ "AVIFileEndRecord", 0]
[Sz_Win32ApiFcn_AVIFileExit: B$ "AVIFileExit", 0]
[Sz_Win32ApiFcn_AVIFileGetStream: B$ "AVIFileGetStream", 0]
[Sz_Win32ApiFcn_AVIFileInfoA: B$ "AVIFileInfoA", 0]
[Sz_Win32ApiFcn_AVIFileInit: B$ "AVIFileInit", 0]
[Sz_Win32ApiFcn_AVIFileOpenA: B$ "AVIFileOpenA", 0]
[Sz_Win32ApiFcn_AVIFileReadData: B$ "AVIFileReadData", 0]
[Sz_Win32ApiFcn_AVIFileRelease: B$ "AVIFileRelease", 0]
[Sz_Win32ApiFcn_AVIFileWriteData: B$ "AVIFileWriteData", 0]
[Sz_Win32ApiFcn_AVIGetFromClipboard: B$ "AVIGetFromClipboard", 0]
[Sz_Win32ApiFcn_AVIMakeCompressedStream: B$ "AVIMakeCompressedStream", 0]
[Sz_Win32ApiFcn_AVIMakeFileFromStreams: B$ "AVIMakeFileFromStreams", 0]
[Sz_Win32ApiFcn_AVIMakeStreamFromClipboard: B$ "AVIMakeStreamFromClipboard", 0]
[Sz_Win32ApiFcn_AVIPutFileOnClipboard: B$ "AVIPutFileOnClipboard", 0]
[Sz_Win32ApiFcn_AVISaveOptions: B$ "AVISaveOptions", 0]
[Sz_Win32ApiFcn_AVISaveOptionsFree: B$ "AVISaveOptionsFree", 0]
[Sz_Win32ApiFcn_AVISaveVA: B$ "AVISaveVA", 0]
[Sz_Win32ApiFcn_AVIStreamAddRef: B$ "AVIStreamAddRef", 0]
[Sz_Win32ApiFcn_AVIStreamBeginStreaming: B$ "AVIStreamBeginStreaming", 0]
[Sz_Win32ApiFcn_AVIStreamCreate: B$ "AVIStreamCreate", 0]
[Sz_Win32ApiFcn_AVIStreamEndStreaming: B$ "AVIStreamEndStreaming", 0]
[Sz_Win32ApiFcn_AVIStreamFindSample: B$ "AVIStreamFindSample", 0]
[Sz_Win32ApiFcn_AVIStreamGetFrame: B$ "AVIStreamGetFrame", 0]
[Sz_Win32ApiFcn_AVIStreamGetFrameClose: B$ "AVIStreamGetFrameClose", 0]
[Sz_Win32ApiFcn_AVIStreamGetFrameOpen: B$ "AVIStreamGetFrameOpen", 0]
[Sz_Win32ApiFcn_AVIStreamInfoA: B$ "AVIStreamInfoA", 0]
[Sz_Win32ApiFcn_AVIStreamLength: B$ "AVIStreamLength", 0]
[Sz_Win32ApiFcn_AVIStreamOpenFromFileA: B$ "AVIStreamOpenFromFileA", 0]
[Sz_Win32ApiFcn_AVIStreamRead: B$ "AVIStreamRead", 0]
[Sz_Win32ApiFcn_AVIStreamReadData: B$ "AVIStreamReadData", 0]
[Sz_Win32ApiFcn_AVIStreamReadFormat: B$ "AVIStreamReadFormat", 0]
[Sz_Win32ApiFcn_AVIStreamRelease: B$ "AVIStreamRelease", 0]
[Sz_Win32ApiFcn_AVIStreamSampleToTime: B$ "AVIStreamSampleToTime", 0]
[Sz_Win32ApiFcn_AVIStreamSetFormat: B$ "AVIStreamSetFormat", 0]
[Sz_Win32ApiFcn_AVIStreamStart: B$ "AVIStreamStart", 0]
[Sz_Win32ApiFcn_AVIStreamTimeToSample: B$ "AVIStreamTimeToSample", 0]
[Sz_Win32ApiFcn_AVIStreamWrite: B$ "AVIStreamWrite", 0]
[Sz_Win32ApiFcn_AVIStreamWriteData: B$ "AVIStreamWriteData", 0]
[Sz_Win32ApiFcn_BackupEventLogA: B$ "BackupEventLogA", 0]
[Sz_Win32ApiFcn_BackupRead: B$ "BackupRead", 0]
[Sz_Win32ApiFcn_BackupSeek: B$ "BackupSeek", 0]
[Sz_Win32ApiFcn_BackupWrite: B$ "BackupWrite", 0]
[Sz_Win32ApiFcn_BaseAttachCompleteThunk: B$ "BaseAttachCompleteThunk", 0]
[Sz_Win32ApiFcn_Beep: B$ "Beep", 0]
[Sz_Win32ApiFcn_BeginDeferWindowPos: B$ "BeginDeferWindowPos", 0]
[Sz_Win32ApiFcn_BeginPaint: B$ "BeginPaint", 0]
[Sz_Win32ApiFcn_BeginPath: B$ "BeginPath", 0]
[Sz_Win32ApiFcn_BeginUpdateResourceA: B$ "BeginUpdateResourceA", 0]
[Sz_Win32ApiFcn_bind: B$ "bind", 0]
[Sz_Win32ApiFcn_BindAsyncMoniker: B$ "BindAsyncMoniker", 0]
[Sz_Win32ApiFcn_BindIFilterFromStorage: B$ "BindIFilterFromStorage", 0]
[Sz_Win32ApiFcn_BindIFilterFromStream: B$ "BindIFilterFromStream", 0]
[Sz_Win32ApiFcn_BindImage: B$ "BindImage", 0]
[Sz_Win32ApiFcn_BindImageEx: B$ "BindImageEx", 0]
[Sz_Win32ApiFcn_BindMoniker: B$ "BindMoniker", 0]
[Sz_Win32ApiFcn_BitBlt: B$ "BitBlt", 0]
[Sz_Win32ApiFcn_BlockInput: B$ "BlockInput", 0]
[Sz_Win32ApiFcn_BoundingRectFromPoints: B$ "BoundingRectFromPoints", 0]
[Sz_Win32ApiFcn_BringWindowToTop: B$ "BringWindowToTop", 0]
[Sz_Win32ApiFcn_BroadcastSystemMessageA: B$ "BroadcastSystemMessageA", 0]
[Sz_Win32ApiFcn_BSTR_UserFree: B$ "BSTR_UserFree", 0]
[Sz_Win32ApiFcn_BSTR_UserMarshal: B$ "BSTR_UserMarshal", 0]
[Sz_Win32ApiFcn_BSTR_UserSize: B$ "BSTR_UserSize", 0]
[Sz_Win32ApiFcn_BSTR_UserUnmarshal: B$ "BSTR_UserUnmarshal", 0]
[Sz_Win32ApiFcn_BstrFromVector: B$ "BstrFromVector", 0]
[Sz_Win32ApiFcn_BuildCommDCBA: B$ "BuildCommDCBA", 0]
[Sz_Win32ApiFcn_BuildCommDCBAndTimeoutsA: B$ "BuildCommDCBAndTimeoutsA", 0]
[Sz_Win32ApiFcn_BuildDisplayTable: B$ "BuildDisplayTable", 0]
[Sz_Win32ApiFcn_BuildExplicitAccessWithNameA: B$ "BuildExplicitAccessWithNameA", 0]
[Sz_Win32ApiFcn_BuildImpersonateExplicitAccessWithNameA: B$ "BuildImpersonateExplicitAccessWithNameA", 0]
[Sz_Win32ApiFcn_BuildImpersonateTrusteeA: B$ "BuildImpersonateTrusteeA", 0]
[Sz_Win32ApiFcn_BuildSecurityDescriptorA: B$ "BuildSecurityDescriptorA", 0]
[Sz_Win32ApiFcn_BuildTrusteeWithNameA: B$ "BuildTrusteeWithNameA", 0]
[Sz_Win32ApiFcn_BuildTrusteeWithSidA: B$ "BuildTrusteeWithSidA", 0]
[Sz_Win32ApiFcn_Callback12: B$ "Callback12", 0]
[Sz_Win32ApiFcn_Callback16: B$ "Callback16", 0]
[Sz_Win32ApiFcn_Callback20: B$ "Callback20", 0]
[Sz_Win32ApiFcn_Callback24: B$ "Callback24", 0]
[Sz_Win32ApiFcn_Callback28: B$ "Callback28", 0]
[Sz_Win32ApiFcn_Callback32: B$ "Callback32", 0]
[Sz_Win32ApiFcn_Callback36: B$ "Callback36", 0]
[Sz_Win32ApiFcn_Callback4: B$ "Callback4", 0]
[Sz_Win32ApiFcn_Callback40: B$ "Callback40", 0]
[Sz_Win32ApiFcn_Callback44: B$ "Callback44", 0]
[Sz_Win32ApiFcn_Callback48: B$ "Callback48", 0]
[Sz_Win32ApiFcn_Callback52: B$ "Callback52", 0]
[Sz_Win32ApiFcn_Callback56: B$ "Callback56", 0]
[Sz_Win32ApiFcn_Callback60: B$ "Callback60", 0]
[Sz_Win32ApiFcn_Callback64: B$ "Callback64", 0]
[Sz_Win32ApiFcn_Callback8: B$ "Callback8", 0]
[Sz_Win32ApiFcn_CallMsgFilterA: B$ "CallMsgFilterA", 0]
[Sz_Win32ApiFcn_CallNamedPipeA: B$ "CallNamedPipeA", 0]
[Sz_Win32ApiFcn_CallNextHookEx: B$ "CallNextHookEx", 0]
[Sz_Win32ApiFcn_CallWindowProcA: B$ "CallWindowProcA", 0]
[Sz_Win32ApiFcn_CancelDC: B$ "CancelDC", 0]
[Sz_Win32ApiFcn_CancelIo: B$ "CancelIo", 0]
[Sz_Win32ApiFcn_CancelNtmsLibraryRequest: B$ "CancelNtmsLibraryRequest", 0]
[Sz_Win32ApiFcn_CancelNtmsOperatorRequest: B$ "CancelNtmsOperatorRequest", 0]
[Sz_Win32ApiFcn_CancelOverlappedAccess: B$ "CancelOverlappedAccess", 0]
[Sz_Win32ApiFcn_CancelWaitableTimer: B$ "CancelWaitableTimer", 0]
[Sz_Win32ApiFcn_CanResourceBeDependent: B$ "CanResourceBeDependent", 0]
[Sz_Win32ApiFcn_capCreateCaptureWindowA: B$ "capCreateCaptureWindowA", 0]
[Sz_Win32ApiFcn_capGetDriverDescriptionA: B$ "capGetDriverDescriptionA", 0]
[Sz_Win32ApiFcn_CaptureAndConvertAnsiArg: B$ "CaptureAndConvertAnsiArg", 0]
[Sz_Win32ApiFcn_CaptureStringArg: B$ "CaptureStringArg", 0]
[Sz_Win32ApiFcn_CascadeChildWindows: B$ "CascadeChildWindows", 0]
[Sz_Win32ApiFcn_CascadeWindows: B$ "CascadeWindows", 0]
[Sz_Win32ApiFcn_CbOfEncoded: B$ "CbOfEncoded", 0]
[Sz_Win32ApiFcn_CchOfEncoding: B$ "CchOfEncoding", 0]
[Sz_Win32ApiFcn_CElapsed: B$ "CElapsed", 0]
[Sz_Win32ApiFcn_CenterDialog: B$ "CenterDialog", 0]
[Sz_Win32ApiFcn_CenterWindowRelativeToParent: B$ "CenterWindowRelativeToParent", 0]
[Sz_Win32ApiFcn_CertAddCertificateContextToStore: B$ "CertAddCertificateContextToStore", 0]
[Sz_Win32ApiFcn_CertAddCRLContextToStore: B$ "CertAddCRLContextToStore", 0]
[Sz_Win32ApiFcn_CertAddCTLContextToStore: B$ "CertAddCTLContextToStore", 0]
[Sz_Win32ApiFcn_CertAddEncodedCertificateToStore: B$ "CertAddEncodedCertificateToStore", 0]
[Sz_Win32ApiFcn_CertAddEncodedCertificateToSystemStoreA: B$ "CertAddEncodedCertificateToSystemStoreA", 0]
[Sz_Win32ApiFcn_CertAddEncodedCRLToStore: B$ "CertAddEncodedCRLToStore", 0]
[Sz_Win32ApiFcn_CertAddEncodedCTLToStore: B$ "CertAddEncodedCTLToStore", 0]
[Sz_Win32ApiFcn_CertAddEnhancedKeyUsageIdentifier: B$ "CertAddEnhancedKeyUsageIdentifier", 0]
[Sz_Win32ApiFcn_CertAddSerializedElementToStore: B$ "CertAddSerializedElementToStore", 0]
[Sz_Win32ApiFcn_CertAlgIdToOID: B$ "CertAlgIdToOID", 0]
[Sz_Win32ApiFcn_CertCloseStore: B$ "CertCloseStore", 0]
[Sz_Win32ApiFcn_CertCompareCertificate: B$ "CertCompareCertificate", 0]
[Sz_Win32ApiFcn_CertCompareCertificateName: B$ "CertCompareCertificateName", 0]
[Sz_Win32ApiFcn_CertCompareIntegerBlob: B$ "CertCompareIntegerBlob", 0]
[Sz_Win32ApiFcn_CertComparePublicKeyInfo: B$ "CertComparePublicKeyInfo", 0]
[Sz_Win32ApiFcn_CertCreateCertificateContext: B$ "CertCreateCertificateContext", 0]
[Sz_Win32ApiFcn_CertCreateCRLContext: B$ "CertCreateCRLContext", 0]
[Sz_Win32ApiFcn_CertCreateCTLContext: B$ "CertCreateCTLContext", 0]
[Sz_Win32ApiFcn_CertDeleteCertificateFromStore: B$ "CertDeleteCertificateFromStore", 0]
[Sz_Win32ApiFcn_CertDeleteCRLFromStore: B$ "CertDeleteCRLFromStore", 0]
[Sz_Win32ApiFcn_CertDeleteCTLFromStore: B$ "CertDeleteCTLFromStore", 0]
[Sz_Win32ApiFcn_CertDuplicateCertificateContext: B$ "CertDuplicateCertificateContext", 0]
[Sz_Win32ApiFcn_CertDuplicateCRLContext: B$ "CertDuplicateCRLContext", 0]
[Sz_Win32ApiFcn_CertDuplicateCTLContext: B$ "CertDuplicateCTLContext", 0]
[Sz_Win32ApiFcn_CertDuplicateStore: B$ "CertDuplicateStore", 0]
[Sz_Win32ApiFcn_CertEnumCertificateContextProperties: B$ "CertEnumCertificateContextProperties", 0]
[Sz_Win32ApiFcn_CertEnumCertificatesInStore: B$ "CertEnumCertificatesInStore", 0]
[Sz_Win32ApiFcn_CertEnumCRLContextProperties: B$ "CertEnumCRLContextProperties", 0]
[Sz_Win32ApiFcn_CertEnumCTLContextProperties: B$ "CertEnumCTLContextProperties", 0]
[Sz_Win32ApiFcn_CertEnumCTLsInStore: B$ "CertEnumCTLsInStore", 0]
[Sz_Win32ApiFcn_CertFindAttribute: B$ "CertFindAttribute", 0]
[Sz_Win32ApiFcn_CertFindCertificateInStore: B$ "CertFindCertificateInStore", 0]
[Sz_Win32ApiFcn_CertFindCTLInStore: B$ "CertFindCTLInStore", 0]
[Sz_Win32ApiFcn_CertFindExtension: B$ "CertFindExtension", 0]
[Sz_Win32ApiFcn_CertFindRDNAttr: B$ "CertFindRDNAttr", 0]
[Sz_Win32ApiFcn_CertFindSubjectInCTL: B$ "CertFindSubjectInCTL", 0]
[Sz_Win32ApiFcn_CertFreeCertificateContext: B$ "CertFreeCertificateContext", 0]
[Sz_Win32ApiFcn_CertFreeCRLContext: B$ "CertFreeCRLContext", 0]
[Sz_Win32ApiFcn_CertFreeCTLContext: B$ "CertFreeCTLContext", 0]
[Sz_Win32ApiFcn_CertGetCertificateContextProperty: B$ "CertGetCertificateContextProperty", 0]
[Sz_Win32ApiFcn_CertGetCRLContextProperty: B$ "CertGetCRLContextProperty", 0]
[Sz_Win32ApiFcn_CertGetCRLFromStore: B$ "CertGetCRLFromStore", 0]
[Sz_Win32ApiFcn_CertGetCTLContextProperty: B$ "CertGetCTLContextProperty", 0]
[Sz_Win32ApiFcn_CertGetEnhancedKeyUsage: B$ "CertGetEnhancedKeyUsage", 0]
[Sz_Win32ApiFcn_CertGetIntendedKeyUsage: B$ "CertGetIntendedKeyUsage", 0]
[Sz_Win32ApiFcn_CertGetIssuerCertificateFromStore: B$ "CertGetIssuerCertificateFromStore", 0]
[Sz_Win32ApiFcn_CertGetSubjectCertificateFromStore: B$ "CertGetSubjectCertificateFromStore", 0]
[Sz_Win32ApiFcn_CertIsRDNAttrsInCertificateName: B$ "CertIsRDNAttrsInCertificateName", 0]
[Sz_Win32ApiFcn_CertNameToStrA: B$ "CertNameToStrA", 0]
[Sz_Win32ApiFcn_CertOIDToAlgId: B$ "CertOIDToAlgId", 0]
[Sz_Win32ApiFcn_CertOpenStore: B$ "CertOpenStore", 0]
[Sz_Win32ApiFcn_CertOpenSystemStoreA: B$ "CertOpenSystemStoreA", 0]
[Sz_Win32ApiFcn_CertRDNValueToStrA: B$ "CertRDNValueToStrA", 0]
[Sz_Win32ApiFcn_CertRemoveEnhancedKeyUsageIdentifier: B$ "CertRemoveEnhancedKeyUsageIdentifier", 0]
[Sz_Win32ApiFcn_CertSaveStore: B$ "CertSaveStore", 0]
[Sz_Win32ApiFcn_CertSerializeCertificateStoreElement: B$ "CertSerializeCertificateStoreElement", 0]
[Sz_Win32ApiFcn_CertSerializeCRLStoreElement: B$ "CertSerializeCRLStoreElement", 0]
[Sz_Win32ApiFcn_CertSerializeCTLStoreElement: B$ "CertSerializeCTLStoreElement", 0]
[Sz_Win32ApiFcn_CertSetCertificateContextProperty: B$ "CertSetCertificateContextProperty", 0]
[Sz_Win32ApiFcn_CertSetCRLContextProperty: B$ "CertSetCRLContextProperty", 0]
[Sz_Win32ApiFcn_CertSetCTLContextProperty: B$ "CertSetCTLContextProperty", 0]
[Sz_Win32ApiFcn_CertSetEnhancedKeyUsage: B$ "CertSetEnhancedKeyUsage", 0]
[Sz_Win32ApiFcn_CertStrToNameA: B$ "CertStrToNameA", 0]
[Sz_Win32ApiFcn_CertVerifyCRLRevocation: B$ "CertVerifyCRLRevocation", 0]
[Sz_Win32ApiFcn_CertVerifyCRLTimeValidity: B$ "CertVerifyCRLTimeValidity", 0]
[Sz_Win32ApiFcn_CertVerifyCTLUsage: B$ "CertVerifyCTLUsage", 0]
[Sz_Win32ApiFcn_CertVerifyRevocation: B$ "CertVerifyRevocation", 0]
[Sz_Win32ApiFcn_CertVerifySubjectCertificateContext: B$ "CertVerifySubjectCertificateContext", 0]
[Sz_Win32ApiFcn_CertVerifyTimeValidity: B$ "CertVerifyTimeValidity", 0]
[Sz_Win32ApiFcn_CertVerifyValidityNesting: B$ "CertVerifyValidityNesting", 0]
[Sz_Win32ApiFcn_ChangeClipboardChain: B$ "ChangeClipboardChain", 0]
[Sz_Win32ApiFcn_ChangeClusterResourceGroup: B$ "ChangeClusterResourceGroup", 0]
[Sz_Win32ApiFcn_ChangeDisplaySettingsA: B$ "ChangeDisplaySettingsA", 0]
[Sz_Win32ApiFcn_ChangeDisplaySettingsExA: B$ "ChangeDisplaySettingsExA", 0]
[Sz_Win32ApiFcn_ChangeIdleRoutine: B$ "ChangeIdleRoutine", 0]
[Sz_Win32ApiFcn_ChangeMenuA: B$ "ChangeMenuA", 0]
[Sz_Win32ApiFcn_ChangeServiceConfig2A: B$ "ChangeServiceConfig2A", 0]
[Sz_Win32ApiFcn_ChangeServiceConfigA: B$ "ChangeServiceConfigA", 0]
[Sz_Win32ApiFcn_ChangeSupervisorPassword: B$ "ChangeSupervisorPassword", 0]
[Sz_Win32ApiFcn_char_array_from_ndr: B$ "char_array_from_ndr", 0]
[Sz_Win32ApiFcn_char_from_ndr: B$ "char_from_ndr", 0]
[Sz_Win32ApiFcn_CharacterToSymbol: B$ "CharacterToSymbol", 0]
[Sz_Win32ApiFcn_CharLowerA: B$ "CharLowerA", 0]
[Sz_Win32ApiFcn_CharLowerBuffA: B$ "CharLowerBuffA", 0]
[Sz_Win32ApiFcn_CharNextA: B$ "CharNextA", 0]
[Sz_Win32ApiFcn_CharNextExA: B$ "CharNextExA", 0]
[Sz_Win32ApiFcn_CharPrevA: B$ "CharPrevA", 0]
[Sz_Win32ApiFcn_CharPrevExA: B$ "CharPrevExA", 0]
[Sz_Win32ApiFcn_CharToOemA: B$ "CharToOemA", 0]
[Sz_Win32ApiFcn_CharToOemBuffA: B$ "CharToOemBuffA", 0]
[Sz_Win32ApiFcn_CharUpperA: B$ "CharUpperA", 0]
[Sz_Win32ApiFcn_CharUpperBuffA: B$ "CharUpperBuffA", 0]
[Sz_Win32ApiFcn_CheckBitmapBits: B$ "CheckBitmapBits", 0]
[Sz_Win32ApiFcn_CheckColors: B$ "CheckColors", 0]
[Sz_Win32ApiFcn_CheckColorsInGamut: B$ "CheckColorsInGamut", 0]
[Sz_Win32ApiFcn_CheckDlgButton: B$ "CheckDlgButton", 0]
[Sz_Win32ApiFcn_CheckEscapesA: B$ "CheckEscapesA", 0]
[Sz_Win32ApiFcn_CheckMenuItem: B$ "CheckMenuItem", 0]
[Sz_Win32ApiFcn_CheckMenuRadioItem: B$ "CheckMenuRadioItem", 0]
[Sz_Win32ApiFcn_CheckRadioButton: B$ "CheckRadioButton", 0]
[Sz_Win32ApiFcn_CheckSumMappedFile: B$ "CheckSumMappedFile", 0]
[Sz_Win32ApiFcn_ChildWindowFromPoint: B$ "ChildWindowFromPoint", 0]
[Sz_Win32ApiFcn_ChildWindowFromPointEx: B$ "ChildWindowFromPointEx", 0]
[Sz_Win32ApiFcn_ChooseColorA: B$ "ChooseColorA", 0]
[Sz_Win32ApiFcn_ChooseFontA: B$ "ChooseFontA", 0]
[Sz_Win32ApiFcn_ChoosePixelFormat: B$ "ChoosePixelFormat", 0]
[Sz_Win32ApiFcn_Chord: B$ "Chord", 0]
[Sz_Win32ApiFcn_ChrCmpIA: B$ "ChrCmpIA", 0]
[Sz_Win32ApiFcn_CIBuildQueryNode: B$ "CIBuildQueryNode", 0]
[Sz_Win32ApiFcn_CIBuildQueryTree: B$ "CIBuildQueryTree", 0]
[Sz_Win32ApiFcn_CICreateCommand: B$ "CICreateCommand", 0]
[Sz_Win32ApiFcn_CIMakeICommand: B$ "CIMakeICommand", 0]
[Sz_Win32ApiFcn_CIRestrictionToFullTree: B$ "CIRestrictionToFullTree", 0]
[Sz_Win32ApiFcn_CITextToFullTree: B$ "CITextToFullTree", 0]
[Sz_Win32ApiFcn_CITextToSelectTree: B$ "CITextToSelectTree", 0]
[Sz_Win32ApiFcn_CleanNtmsDrive: B$ "CleanNtmsDrive", 0]
[Sz_Win32ApiFcn_CleanUp: B$ "CleanUp", 0]
[Sz_Win32ApiFcn_ClearCommBreak: B$ "ClearCommBreak", 0]
[Sz_Win32ApiFcn_ClearCommError: B$ "ClearCommError", 0]
[Sz_Win32ApiFcn_ClearCustData: B$ "ClearCustData", 0]
[Sz_Win32ApiFcn_ClearEventLogA: B$ "ClearEventLogA", 0]
[Sz_Win32ApiFcn_CLIENT_ALLOC: B$ "CLIENT_ALLOC", 0]
[Sz_Win32ApiFcn_CLIENT_FREE: B$ "CLIENT_FREE", 0]
[Sz_Win32ApiFcn_ClientToScreen: B$ "ClientToScreen", 0]
[Sz_Win32ApiFcn_ClipCursor: B$ "ClipCursor", 0]
[Sz_Win32ApiFcn_CLIPFORMAT_UserFree: B$ "CLIPFORMAT_UserFree", 0]
[Sz_Win32ApiFcn_CLIPFORMAT_UserMarshal: B$ "CLIPFORMAT_UserMarshal", 0]
[Sz_Win32ApiFcn_CLIPFORMAT_UserSize: B$ "CLIPFORMAT_UserSize", 0]
[Sz_Win32ApiFcn_CLIPFORMAT_UserUnmarshal: B$ "CLIPFORMAT_UserUnmarshal", 0]
[Sz_Win32ApiFcn_CloseClipboard: B$ "CloseClipboard", 0]
[Sz_Win32ApiFcn_CloseCluster: B$ "CloseCluster", 0]
[Sz_Win32ApiFcn_CloseClusterGroup: B$ "CloseClusterGroup", 0]
[Sz_Win32ApiFcn_CloseClusterNetInterface: B$ "CloseClusterNetInterface", 0]
[Sz_Win32ApiFcn_CloseClusterNetwork: B$ "CloseClusterNetwork", 0]
[Sz_Win32ApiFcn_CloseClusterNode: B$ "CloseClusterNode", 0]
[Sz_Win32ApiFcn_CloseClusterNotifyPort: B$ "CloseClusterNotifyPort", 0]
[Sz_Win32ApiFcn_CloseClusterResource: B$ "CloseClusterResource", 0]
[Sz_Win32ApiFcn_CloseColorProfile: B$ "CloseColorProfile", 0]
[Sz_Win32ApiFcn_CloseConsoleHandle: B$ "CloseConsoleHandle", 0]
[Sz_Win32ApiFcn_CloseDesktop: B$ "CloseDesktop", 0]
[Sz_Win32ApiFcn_CloseDriver: B$ "CloseDriver", 0]
[Sz_Win32ApiFcn_CloseEnhMetaFile: B$ "CloseEnhMetaFile", 0]
[Sz_Win32ApiFcn_CloseEventLog: B$ "CloseEventLog", 0]
[Sz_Win32ApiFcn_CloseFigure: B$ "CloseFigure", 0]
[Sz_Win32ApiFcn_CloseHandle: B$ "CloseHandle", 0]
[Sz_Win32ApiFcn_CloseIMsgSession: B$ "CloseIMsgSession", 0]
[Sz_Win32ApiFcn_CloseMetaFile: B$ "CloseMetaFile", 0]
[Sz_Win32ApiFcn_CloseNtmsNotification: B$ "CloseNtmsNotification", 0]
[Sz_Win32ApiFcn_CloseNtmsSession: B$ "CloseNtmsSession", 0]
[Sz_Win32ApiFcn_ClosePrinter: B$ "ClosePrinter", 0]
[Sz_Win32ApiFcn_CloseProfileUserMapping: B$ "CloseProfileUserMapping", 0]
[Sz_Win32ApiFcn_CloseRaw: B$ "CloseRaw", 0]
[Sz_Win32ApiFcn_CloseServiceHandle: B$ "CloseServiceHandle", 0]
[Sz_Win32ApiFcn_closesocket: B$ "closesocket", 0]
[Sz_Win32ApiFcn_CloseWindow: B$ "CloseWindow", 0]
[Sz_Win32ApiFcn_CloseWindowStation: B$ "CloseWindowStation", 0]
[Sz_Win32ApiFcn_CLSIDFromProgID: B$ "CLSIDFromProgID", 0]
[Sz_Win32ApiFcn_CLSIDFromString: B$ "CLSIDFromString", 0]
[Sz_Win32ApiFcn_ClusterCloseEnum: B$ "ClusterCloseEnum", 0]
[Sz_Win32ApiFcn_ClusterEnum: B$ "ClusterEnum", 0]
[Sz_Win32ApiFcn_ClusterGroupCloseEnum: B$ "ClusterGroupCloseEnum", 0]
[Sz_Win32ApiFcn_ClusterGroupControl: B$ "ClusterGroupControl", 0]
[Sz_Win32ApiFcn_ClusterGroupEnum: B$ "ClusterGroupEnum", 0]
[Sz_Win32ApiFcn_ClusterGroupOpenEnum: B$ "ClusterGroupOpenEnum", 0]
[Sz_Win32ApiFcn_ClusterNetInterfaceControl: B$ "ClusterNetInterfaceControl", 0]
[Sz_Win32ApiFcn_ClusterNetworkCloseEnum: B$ "ClusterNetworkCloseEnum", 0]
[Sz_Win32ApiFcn_ClusterNetworkControl: B$ "ClusterNetworkControl", 0]
[Sz_Win32ApiFcn_ClusterNetworkEnum: B$ "ClusterNetworkEnum", 0]
[Sz_Win32ApiFcn_ClusterNetworkOpenEnum: B$ "ClusterNetworkOpenEnum", 0]
[Sz_Win32ApiFcn_ClusterNodeCloseEnum: B$ "ClusterNodeCloseEnum", 0]
[Sz_Win32ApiFcn_ClusterNodeControl: B$ "ClusterNodeControl", 0]
[Sz_Win32ApiFcn_ClusterNodeEnum: B$ "ClusterNodeEnum", 0]
[Sz_Win32ApiFcn_ClusterNodeOpenEnum: B$ "ClusterNodeOpenEnum", 0]
[Sz_Win32ApiFcn_ClusterOpenEnum: B$ "ClusterOpenEnum", 0]
[Sz_Win32ApiFcn_ClusterRegCloseKey: B$ "ClusterRegCloseKey", 0]
[Sz_Win32ApiFcn_ClusterRegCreateKey: B$ "ClusterRegCreateKey", 0]
[Sz_Win32ApiFcn_ClusterRegDeleteKey: B$ "ClusterRegDeleteKey", 0]
[Sz_Win32ApiFcn_ClusterRegDeleteValue: B$ "ClusterRegDeleteValue", 0]
[Sz_Win32ApiFcn_ClusterRegEnumKey: B$ "ClusterRegEnumKey", 0]
[Sz_Win32ApiFcn_ClusterRegEnumValue: B$ "ClusterRegEnumValue", 0]
[Sz_Win32ApiFcn_ClusterRegGetKeySecurity: B$ "ClusterRegGetKeySecurity", 0]
[Sz_Win32ApiFcn_ClusterRegOpenKey: B$ "ClusterRegOpenKey", 0]
[Sz_Win32ApiFcn_ClusterRegQueryInfoKey: B$ "ClusterRegQueryInfoKey", 0]
[Sz_Win32ApiFcn_ClusterRegQueryValue: B$ "ClusterRegQueryValue", 0]
[Sz_Win32ApiFcn_ClusterRegSetKeySecurity: B$ "ClusterRegSetKeySecurity", 0]
[Sz_Win32ApiFcn_ClusterRegSetValue: B$ "ClusterRegSetValue", 0]
[Sz_Win32ApiFcn_ClusterResourceCloseEnum: B$ "ClusterResourceCloseEnum", 0]
[Sz_Win32ApiFcn_ClusterResourceControl: B$ "ClusterResourceControl", 0]
[Sz_Win32ApiFcn_ClusterResourceEnum: B$ "ClusterResourceEnum", 0]
[Sz_Win32ApiFcn_ClusterResourceOpenEnum: B$ "ClusterResourceOpenEnum", 0]
[Sz_Win32ApiFcn_ClusterResourceTypeControl: B$ "ClusterResourceTypeControl", 0]
[Sz_Win32ApiFcn_ClusterSplClose: B$ "ClusterSplClose", 0]
[Sz_Win32ApiFcn_ClusterSplIsAlive: B$ "ClusterSplIsAlive", 0]
[Sz_Win32ApiFcn_ClusterSplOpen: B$ "ClusterSplOpen", 0]
[Sz_Win32ApiFcn_ClusWorkerCheckTerminate: B$ "ClusWorkerCheckTerminate", 0]
[Sz_Win32ApiFcn_ClusWorkerCreate: B$ "ClusWorkerCreate", 0]
[Sz_Win32ApiFcn_ClusWorkerStart: B$ "ClusWorkerStart", 0]
[Sz_Win32ApiFcn_ClusWorkerTerminate: B$ "ClusWorkerTerminate", 0]
[Sz_Win32ApiFcn_CmdBatNotification: B$ "CmdBatNotification", 0]
[Sz_Win32ApiFcn_CoAddRefServerProcess: B$ "CoAddRefServerProcess", 0]
[Sz_Win32ApiFcn_CoBuildVersion: B$ "CoBuildVersion", 0]
[Sz_Win32ApiFcn_CoCancelCall: B$ "CoCancelCall", 0]
[Sz_Win32ApiFcn_CoCopyProxy: B$ "CoCopyProxy", 0]
[Sz_Win32ApiFcn_CoCreateFreeThreadedMarshaler: B$ "CoCreateFreeThreadedMarshaler", 0]
[Sz_Win32ApiFcn_CoCreateGuid: B$ "CoCreateGuid", 0]
[Sz_Win32ApiFcn_CoCreateInstance: B$ "CoCreateInstance", 0]
[Sz_Win32ApiFcn_CoCreateInstanceEx: B$ "CoCreateInstanceEx", 0]
[Sz_Win32ApiFcn_CoDisconnectObject: B$ "CoDisconnectObject", 0]
[Sz_Win32ApiFcn_CoDosDateTimeToFileTime: B$ "CoDosDateTimeToFileTime", 0]
[Sz_Win32ApiFcn_CoFileTimeNow: B$ "CoFileTimeNow", 0]
[Sz_Win32ApiFcn_CoFileTimeToDosDateTime: B$ "CoFileTimeToDosDateTime", 0]
[Sz_Win32ApiFcn_CoFreeAllLibraries: B$ "CoFreeAllLibraries", 0]
[Sz_Win32ApiFcn_CoFreeLibrary: B$ "CoFreeLibrary", 0]
[Sz_Win32ApiFcn_CoFreeUnusedLibraries: B$ "CoFreeUnusedLibraries", 0]
[Sz_Win32ApiFcn_CoGetCallContext: B$ "CoGetCallContext", 0]
[Sz_Win32ApiFcn_CoGetCallerTID: B$ "CoGetCallerTID", 0]
[Sz_Win32ApiFcn_CoGetCancelObject: B$ "CoGetCancelObject", 0]
[Sz_Win32ApiFcn_CoGetClassAccess: B$ "CoGetClassAccess", 0]
[Sz_Win32ApiFcn_CoGetClassInfo: B$ "CoGetClassInfo", 0]
[Sz_Win32ApiFcn_CoGetClassObject: B$ "CoGetClassObject", 0]
[Sz_Win32ApiFcn_CoGetClassObjectFromURL: B$ "CoGetClassObjectFromURL", 0]
[Sz_Win32ApiFcn_CoGetCurrentLogicalThreadId: B$ "CoGetCurrentLogicalThreadId", 0]
[Sz_Win32ApiFcn_CoGetCurrentProcess: B$ "CoGetCurrentProcess", 0]
[Sz_Win32ApiFcn_CoGetInstanceFromFile: B$ "CoGetInstanceFromFile", 0]
[Sz_Win32ApiFcn_CoGetInstanceFromIStorage: B$ "CoGetInstanceFromIStorage", 0]
[Sz_Win32ApiFcn_CoGetInterfaceAndReleaseStream: B$ "CoGetInterfaceAndReleaseStream", 0]
[Sz_Win32ApiFcn_CoGetMalloc: B$ "CoGetMalloc", 0]
[Sz_Win32ApiFcn_CoGetMarshalSizeMax: B$ "CoGetMarshalSizeMax", 0]
[Sz_Win32ApiFcn_CoGetObject: B$ "CoGetObject", 0]
[Sz_Win32ApiFcn_CoGetPSClsid: B$ "CoGetPSClsid", 0]
[Sz_Win32ApiFcn_CoGetPublishedAppInfo: B$ "CoGetPublishedAppInfo", 0]
[Sz_Win32ApiFcn_CoGetStandardMarshal: B$ "CoGetStandardMarshal", 0]
[Sz_Win32ApiFcn_CoGetState: B$ "CoGetState", 0]
[Sz_Win32ApiFcn_CoGetStaticMarshal: B$ "CoGetStaticMarshal", 0]
[Sz_Win32ApiFcn_CoGetStaticObjectPacket: B$ "CoGetStaticObjectPacket", 0]
[Sz_Win32ApiFcn_CoGetStdMarshalEx: B$ "CoGetStdMarshalEx", 0]
[Sz_Win32ApiFcn_CoGetTIDFromIPID: B$ "CoGetTIDFromIPID", 0]
[Sz_Win32ApiFcn_CoGetTreatAsClass: B$ "CoGetTreatAsClass", 0]
[Sz_Win32ApiFcn_CoImpersonateClient: B$ "CoImpersonateClient", 0]
[Sz_Win32ApiFcn_CoInitialize: B$ "CoInitialize", 0]
[Sz_Win32ApiFcn_CoInitializeEx: B$ "CoInitializeEx", 0]
[Sz_Win32ApiFcn_CoInitializeSecurity: B$ "CoInitializeSecurity", 0]
[Sz_Win32ApiFcn_CoInstall: B$ "CoInstall", 0]
[Sz_Win32ApiFcn_CoInternetCombineUrl: B$ "CoInternetCombineUrl", 0]
[Sz_Win32ApiFcn_CoInternetCompareUrl: B$ "CoInternetCompareUrl", 0]
[Sz_Win32ApiFcn_CoInternetCreateSecurityManager: B$ "CoInternetCreateSecurityManager", 0]
[Sz_Win32ApiFcn_CoInternetCreateZoneManager: B$ "CoInternetCreateZoneManager", 0]
[Sz_Win32ApiFcn_CoInternetGetProtocolFlags: B$ "CoInternetGetProtocolFlags", 0]
[Sz_Win32ApiFcn_CoInternetGetSecurityUrl: B$ "CoInternetGetSecurityUrl", 0]
[Sz_Win32ApiFcn_CoInternetGetSession: B$ "CoInternetGetSession", 0]
[Sz_Win32ApiFcn_CoInternetParseUrl: B$ "CoInternetParseUrl", 0]
[Sz_Win32ApiFcn_CoInternetQueryInfo: B$ "CoInternetQueryInfo", 0]
[Sz_Win32ApiFcn_CoIsHandlerConnected: B$ "CoIsHandlerConnected", 0]
[Sz_Win32ApiFcn_CoIsOle1Class: B$ "CoIsOle1Class", 0]
[Sz_Win32ApiFcn_CoLoadLibrary: B$ "CoLoadLibrary", 0]
[Sz_Win32ApiFcn_CoLockObjectExternal: B$ "CoLockObjectExternal", 0]
[Sz_Win32ApiFcn_ColorCorrectPalette: B$ "ColorCorrectPalette", 0]
[Sz_Win32ApiFcn_ColorMatchToTarget: B$ "ColorMatchToTarget", 0]
[Sz_Win32ApiFcn_CoMarshalHresult: B$ "CoMarshalHresult", 0]
[Sz_Win32ApiFcn_CoMarshalInterface: B$ "CoMarshalInterface", 0]
[Sz_Win32ApiFcn_CoMarshalInterThreadInterfaceInStream: B$ "CoMarshalInterThreadInterfaceInStream", 0]
[Sz_Win32ApiFcn_CombineRgn: B$ "CombineRgn", 0]
[Sz_Win32ApiFcn_CombineTransform: B$ "CombineTransform", 0]
[Sz_Win32ApiFcn_CommConfigDialogA: B$ "CommConfigDialogA", 0]
[Sz_Win32ApiFcn_CommDlgExtendedError: B$ "CommDlgExtendedError", 0]
[Sz_Win32ApiFcn_CommitUrlCacheEntryA: B$ "CommitUrlCacheEntryA", 0]
[Sz_Win32ApiFcn_CompareFileTime: B$ "CompareFileTime", 0]
[Sz_Win32ApiFcn_compareParams: B$ "compareParams", 0]
[Sz_Win32ApiFcn_CompareStringA: B$ "CompareStringA", 0]
[Sz_Win32ApiFcn_ComponentFromIndex: B$ "ComponentFromIndex", 0]
[Sz_Win32ApiFcn_CompressPenData: B$ "CompressPenData", 0]
[Sz_Win32ApiFcn_ConcatenatePaths: B$ "ConcatenatePaths", 0]
[Sz_Win32ApiFcn_ConfigHREC: B$ "ConfigHREC", 0]
[Sz_Win32ApiFcn_ConfigurePortA: B$ "ConfigurePortA", 0]
[Sz_Win32ApiFcn_connect: B$ "connect", 0]
[Sz_Win32ApiFcn_ConnectNamedPipe: B$ "ConnectNamedPipe", 0]
[Sz_Win32ApiFcn_ConnectToPrinterDlg: B$ "ConnectToPrinterDlg", 0]
[Sz_Win32ApiFcn_ConsoleMenuControl: B$ "ConsoleMenuControl", 0]
[Sz_Win32ApiFcn_ContainsPalette: B$ "ContainsPalette", 0]
[Sz_Win32ApiFcn_ContinueDebugEvent: B$ "ContinueDebugEvent", 0]
[Sz_Win32ApiFcn_ControlService: B$ "ControlService", 0]
[Sz_Win32ApiFcn_ConvertAccessToSecurityDescriptorA: B$ "ConvertAccessToSecurityDescriptorA", 0]
[Sz_Win32ApiFcn_ConvertAnsiDevModeToUnicodeDevmode: B$ "ConvertAnsiDevModeToUnicodeDevmode", 0]
[Sz_Win32ApiFcn_ConvertDefaultLocale: B$ "ConvertDefaultLocale", 0]
[Sz_Win32ApiFcn_ConvertSecurityDescriptorToAccessA: B$ "ConvertSecurityDescriptorToAccessA", 0]
[Sz_Win32ApiFcn_ConvertSecurityDescriptorToAccessNamedA: B$ "ConvertSecurityDescriptorToAccessNamedA", 0]
[Sz_Win32ApiFcn_ConvertThreadToFiber: B$ "ConvertThreadToFiber", 0]
[Sz_Win32ApiFcn_ConvertToAutoInheritPrivateObjectSecurity: B$ "ConvertToAutoInheritPrivateObjectSecurity", 0]
[Sz_Win32ApiFcn_ConvertUnicodeDevModeToAnsiDevmode: B$ "ConvertUnicodeDevModeToAnsiDevmode", 0]
[Sz_Win32ApiFcn_copy3: B$ "copy3", 0]
[Sz_Win32ApiFcn_CopyAcceleratorTableA: B$ "CopyAcceleratorTableA", 0]
[Sz_Win32ApiFcn_CopyBindInfo: B$ "CopyBindInfo", 0]
[Sz_Win32ApiFcn_CopyEnhMetaFileA: B$ "CopyEnhMetaFileA", 0]
[Sz_Win32ApiFcn_CopyFileA: B$ "CopyFileA", 0]
[Sz_Win32ApiFcn_CopyFileExA: B$ "CopyFileExA", 0]
[Sz_Win32ApiFcn_CopyIcon: B$ "CopyIcon", 0]
[Sz_Win32ApiFcn_CopyImage: B$ "CopyImage", 0]
[Sz_Win32ApiFcn_CopyLZFile: B$ "CopyLZFile", 0]
[Sz_Win32ApiFcn_copymat3: B$ "copymat3", 0]
[Sz_Win32ApiFcn_CopyMetaFileA: B$ "CopyMetaFileA", 0]
[Sz_Win32ApiFcn_CopyPdb: B$ "CopyPdb", 0]
[Sz_Win32ApiFcn_CopyRect: B$ "CopyRect", 0]
[Sz_Win32ApiFcn_CopySid: B$ "CopySid", 0]
[Sz_Win32ApiFcn_CopyStgMedium: B$ "CopyStgMedium", 0]
[Sz_Win32ApiFcn_CoQueryAuthenticationServices: B$ "CoQueryAuthenticationServices", 0]
[Sz_Win32ApiFcn_CoQueryClientBlanket: B$ "CoQueryClientBlanket", 0]
[Sz_Win32ApiFcn_CoQueryProxyBlanket: B$ "CoQueryProxyBlanket", 0]
[Sz_Win32ApiFcn_CoQueryReleaseObject: B$ "CoQueryReleaseObject", 0]
[Sz_Win32ApiFcn_CoRegisterChannelHook: B$ "CoRegisterChannelHook", 0]
[Sz_Win32ApiFcn_CoRegisterClassObject: B$ "CoRegisterClassObject", 0]
[Sz_Win32ApiFcn_CoRegisterMallocSpy: B$ "CoRegisterMallocSpy", 0]
[Sz_Win32ApiFcn_CoRegisterMessageFilter: B$ "CoRegisterMessageFilter", 0]
[Sz_Win32ApiFcn_CoRegisterPSClsid: B$ "CoRegisterPSClsid", 0]
[Sz_Win32ApiFcn_CoRegisterSurrogate: B$ "CoRegisterSurrogate", 0]
[Sz_Win32ApiFcn_CoReleaseMarshalData: B$ "CoReleaseMarshalData", 0]
[Sz_Win32ApiFcn_CoReleaseServerProcess: B$ "CoReleaseServerProcess", 0]
[Sz_Win32ApiFcn_CoResumeClassObjects: B$ "CoResumeClassObjects", 0]
[Sz_Win32ApiFcn_CoRevertToSelf: B$ "CoRevertToSelf", 0]
[Sz_Win32ApiFcn_CoRevokeClassObject: B$ "CoRevokeClassObject", 0]
[Sz_Win32ApiFcn_CoRevokeMallocSpy: B$ "CoRevokeMallocSpy", 0]
[Sz_Win32ApiFcn_CorrectWriting: B$ "CorrectWriting", 0]
[Sz_Win32ApiFcn_CoSetCancelObject: B$ "CoSetCancelObject", 0]
[Sz_Win32ApiFcn_CoSetProxyBlanket: B$ "CoSetProxyBlanket", 0]
[Sz_Win32ApiFcn_CoSetState: B$ "CoSetState", 0]
[Sz_Win32ApiFcn_CoSuspendClassObjects: B$ "CoSuspendClassObjects", 0]
[Sz_Win32ApiFcn_CoSwitchCallContext: B$ "CoSwitchCallContext", 0]
[Sz_Win32ApiFcn_CoTaskMemAlloc: B$ "CoTaskMemAlloc", 0]
[Sz_Win32ApiFcn_CoTaskMemFree: B$ "CoTaskMemFree", 0]
[Sz_Win32ApiFcn_CoTaskMemRealloc: B$ "CoTaskMemRealloc", 0]
[Sz_Win32ApiFcn_CoTestCancel: B$ "CoTestCancel", 0]
[Sz_Win32ApiFcn_CoTreatAsClass: B$ "CoTreatAsClass", 0]
[Sz_Win32ApiFcn_CoUninitialize: B$ "CoUninitialize", 0]
[Sz_Win32ApiFcn_CoUnmarshalHresult: B$ "CoUnmarshalHresult", 0]
[Sz_Win32ApiFcn_CoUnmarshalInterface: B$ "CoUnmarshalInterface", 0]
[Sz_Win32ApiFcn_CountClipboardFormats: B$ "CountClipboardFormats", 0]
[Sz_Win32ApiFcn_CreateAcceleratorTableA: B$ "CreateAcceleratorTableA", 0]
[Sz_Win32ApiFcn_CreateAntiMoniker: B$ "CreateAntiMoniker", 0]
[Sz_Win32ApiFcn_CreateAsyncBindCtx: B$ "CreateAsyncBindCtx", 0]
[Sz_Win32ApiFcn_CreateAsyncBindCtxEx: B$ "CreateAsyncBindCtxEx", 0]
[Sz_Win32ApiFcn_CreateAudioMediaType: B$ "CreateAudioMediaType", 0]
[Sz_Win32ApiFcn_CreateBindCtx: B$ "CreateBindCtx", 0]
[Sz_Win32ApiFcn_CreateBindProtocol: B$ "CreateBindProtocol", 0]
[Sz_Win32ApiFcn_CreateBitmap: B$ "CreateBitmap", 0]
[Sz_Win32ApiFcn_CreateBitmapIndirect: B$ "CreateBitmapIndirect", 0]
[Sz_Win32ApiFcn_CreateBrushIndirect: B$ "CreateBrushIndirect", 0]
[Sz_Win32ApiFcn_CreateCaret: B$ "CreateCaret", 0]
[Sz_Win32ApiFcn_CreateCIPalette: B$ "CreateCIPalette", 0]
[Sz_Win32ApiFcn_CreateClassMoniker: B$ "CreateClassMoniker", 0]
[Sz_Win32ApiFcn_CreateClusterGroup: B$ "CreateClusterGroup", 0]
[Sz_Win32ApiFcn_CreateClusterNotifyPort: B$ "CreateClusterNotifyPort", 0]
[Sz_Win32ApiFcn_CreateClusterResource: B$ "CreateClusterResource", 0]
[Sz_Win32ApiFcn_CreateClusterResourceType: B$ "CreateClusterResourceType", 0]
[Sz_Win32ApiFcn_CreateColorSpaceA: B$ "CreateColorSpaceA", 0]
[Sz_Win32ApiFcn_CreateColorTransformA: B$ "CreateColorTransformA", 0]
[Sz_Win32ApiFcn_CreateCompatibleBitmap: B$ "CreateCompatibleBitmap", 0]
[Sz_Win32ApiFcn_CreateCompatibleDC: B$ "CreateCompatibleDC", 0]
[Sz_Win32ApiFcn_CreateCompatibleHRC: B$ "CreateCompatibleHRC", 0]
[Sz_Win32ApiFcn_CreateConsoleScreenBuffer: B$ "CreateConsoleScreenBuffer", 0]
[Sz_Win32ApiFcn_CreateCursor: B$ "CreateCursor", 0]
[Sz_Win32ApiFcn_CreateDataAdviseHolder: B$ "CreateDataAdviseHolder", 0]
[Sz_Win32ApiFcn_CreateDataCache: B$ "CreateDataCache", 0]
[Sz_Win32ApiFcn_CreateDCA: B$ "CreateDCA", 0]
[Sz_Win32ApiFcn_CreateDesktopA: B$ "CreateDesktopA", 0]
[Sz_Win32ApiFcn_CreateDeviceLinkProfile: B$ "CreateDeviceLinkProfile", 0]
[Sz_Win32ApiFcn_CreateDialogIndirectParamA: B$ "CreateDialogIndirectParamA", 0]
[Sz_Win32ApiFcn_CreateDialogParamA: B$ "CreateDialogParamA", 0]
[Sz_Win32ApiFcn_CreateDIBitmap: B$ "CreateDIBitmap", 0]
[Sz_Win32ApiFcn_CreateDIBPatternBrush: B$ "CreateDIBPatternBrush", 0]
[Sz_Win32ApiFcn_CreateDIBPatternBrushPt: B$ "CreateDIBPatternBrushPt", 0]
[Sz_Win32ApiFcn_CreateDIBSection: B$ "CreateDIBSection", 0]
[Sz_Win32ApiFcn_CreateDirectoryA: B$ "CreateDirectoryA", 0]
[Sz_Win32ApiFcn_CreateDirectoryExA: B$ "CreateDirectoryExA", 0]
[Sz_Win32ApiFcn_CreateDiscardableBitmap: B$ "CreateDiscardableBitmap", 0]
[Sz_Win32ApiFcn_CreateDispTypeInfo: B$ "CreateDispTypeInfo", 0]
[Sz_Win32ApiFcn_CreateEditableStream: B$ "CreateEditableStream", 0]
[Sz_Win32ApiFcn_CreateEllipticRgn: B$ "CreateEllipticRgn", 0]
[Sz_Win32ApiFcn_CreateEllipticRgnIndirect: B$ "CreateEllipticRgnIndirect", 0]
[Sz_Win32ApiFcn_CreateEnhMetaFileA: B$ "CreateEnhMetaFileA", 0]
[Sz_Win32ApiFcn_CreateErrorInfo: B$ "CreateErrorInfo", 0]
[Sz_Win32ApiFcn_CreateEventA: B$ "CreateEventA", 0]
[Sz_Win32ApiFcn_CreateFiber: B$ "CreateFiber", 0]
[Sz_Win32ApiFcn_CreateFileA: B$ "CreateFileA", 0]
[Sz_Win32ApiFcn_CreateFileMappingA: B$ "CreateFileMappingA", 0]
[Sz_Win32ApiFcn_CreateFileMoniker: B$ "CreateFileMoniker", 0]
[Sz_Win32ApiFcn_CreateFileU: B$ "CreateFileU", 0]
[Sz_Win32ApiFcn_CreateFontA: B$ "CreateFontA", 0]
[Sz_Win32ApiFcn_CreateFontIndirectA: B$ "CreateFontIndirectA", 0]
[Sz_Win32ApiFcn_CreateFontIndirectExA: B$ "CreateFontIndirectExA", 0]
[Sz_Win32ApiFcn_CreateFormatEnumerator: B$ "CreateFormatEnumerator", 0]
[Sz_Win32ApiFcn_CreateGenericComposite: B$ "CreateGenericComposite", 0]
[Sz_Win32ApiFcn_CreateHalftonePalette: B$ "CreateHalftonePalette", 0]
[Sz_Win32ApiFcn_CreateHardLinkA: B$ "CreateHardLinkA", 0]
[Sz_Win32ApiFcn_CreateHatchBrush: B$ "CreateHatchBrush", 0]
[Sz_Win32ApiFcn_CreateHWL: B$ "CreateHWL", 0]
[Sz_Win32ApiFcn_CreateICA: B$ "CreateICA", 0]
[Sz_Win32ApiFcn_CreateIcon: B$ "CreateIcon", 0]
[Sz_Win32ApiFcn_CreateIconFromResource: B$ "CreateIconFromResource", 0]
[Sz_Win32ApiFcn_CreateIconFromResourceEx: B$ "CreateIconFromResourceEx", 0]
[Sz_Win32ApiFcn_CreateIconIndirect: B$ "CreateIconIndirect", 0]
[Sz_Win32ApiFcn_CreateILockBytesOnHGlobal: B$ "CreateILockBytesOnHGlobal", 0]
[Sz_Win32ApiFcn_CreateInkset: B$ "CreateInkset", 0]
[Sz_Win32ApiFcn_CreateInksetHRCRESULT: B$ "CreateInksetHRCRESULT", 0]
[Sz_Win32ApiFcn_CreateIoCompletionPort: B$ "CreateIoCompletionPort", 0]
[Sz_Win32ApiFcn_CreateIProp: B$ "CreateIProp", 0]
[Sz_Win32ApiFcn_CreateItemMoniker: B$ "CreateItemMoniker", 0]
[Sz_Win32ApiFcn_CreateJobObjectA: B$ "CreateJobObjectA", 0]
[Sz_Win32ApiFcn_CreateMailslotA: B$ "CreateMailslotA", 0]
[Sz_Win32ApiFcn_CreateMappedBitmap: B$ "CreateMappedBitmap", 0]
[Sz_Win32ApiFcn_CreateMDIWindowA: B$ "CreateMDIWindowA", 0]
[Sz_Win32ApiFcn_CreateMemoryAllocator: B$ "CreateMemoryAllocator", 0]
[Sz_Win32ApiFcn_CreateMenu: B$ "CreateMenu", 0]
[Sz_Win32ApiFcn_CreateMetaFileA: B$ "CreateMetaFileA", 0]
[Sz_Win32ApiFcn_CreateMultiProfileTransform: B$ "CreateMultiProfileTransform", 0]
[Sz_Win32ApiFcn_CreateMutexA: B$ "CreateMutexA", 0]
[Sz_Win32ApiFcn_CreateNamedPipeA: B$ "CreateNamedPipeA", 0]
[Sz_Win32ApiFcn_CreateNtmsMediaPoolA: B$ "CreateNtmsMediaPoolA", 0]
[Sz_Win32ApiFcn_CreateOleAdviseHolder: B$ "CreateOleAdviseHolder", 0]
[Sz_Win32ApiFcn_CreatePalette: B$ "CreatePalette", 0]
[Sz_Win32ApiFcn_CreatePatternBrush: B$ "CreatePatternBrush", 0]
[Sz_Win32ApiFcn_CreatePen: B$ "CreatePen", 0]
[Sz_Win32ApiFcn_CreatePenDataEx: B$ "CreatePenDataEx", 0]
[Sz_Win32ApiFcn_CreatePenDataHRC: B$ "CreatePenDataHRC", 0]
[Sz_Win32ApiFcn_CreatePenDataRegion: B$ "CreatePenDataRegion", 0]
[Sz_Win32ApiFcn_CreatePenIndirect: B$ "CreatePenIndirect", 0]
[Sz_Win32ApiFcn_CreatePipe: B$ "CreatePipe", 0]
[Sz_Win32ApiFcn_CreatePointerMoniker: B$ "CreatePointerMoniker", 0]
[Sz_Win32ApiFcn_CreatePolygonRgn: B$ "CreatePolygonRgn", 0]
[Sz_Win32ApiFcn_CreatePolyPolygonRgn: B$ "CreatePolyPolygonRgn", 0]
[Sz_Win32ApiFcn_CreatePopupMenu: B$ "CreatePopupMenu", 0]
[Sz_Win32ApiFcn_CreatePosPassThru: B$ "CreatePosPassThru", 0]
[Sz_Win32ApiFcn_CreatePrinterIC: B$ "CreatePrinterIC", 0]
[Sz_Win32ApiFcn_CreatePrivateObjectSecurity: B$ "CreatePrivateObjectSecurity", 0]
[Sz_Win32ApiFcn_CreatePrivateObjectSecurityEx: B$ "CreatePrivateObjectSecurityEx", 0]
[Sz_Win32ApiFcn_CreateProcessA: B$ "CreateProcessA", 0]
[Sz_Win32ApiFcn_CreateProcessAsUserA: B$ "CreateProcessAsUserA", 0]
[Sz_Win32ApiFcn_CreateProfileFromLogColorSpaceA: B$ "CreateProfileFromLogColorSpaceA", 0]
[Sz_Win32ApiFcn_CreatePropertySheetPageA: B$ "CreatePropertySheetPageA", 0]
[Sz_Win32ApiFcn_CreateRectRgn: B$ "CreateRectRgn", 0]
[Sz_Win32ApiFcn_CreateRectRgnIndirect: B$ "CreateRectRgnIndirect", 0]
[Sz_Win32ApiFcn_CreateRemoteThread: B$ "CreateRemoteThread", 0]
[Sz_Win32ApiFcn_CreateRestrictedToken: B$ "CreateRestrictedToken", 0]
[Sz_Win32ApiFcn_CreateRGBPalette: B$ "CreateRGBPalette", 0]
[Sz_Win32ApiFcn_CreateRoundRectRgn: B$ "CreateRoundRectRgn", 0]
[Sz_Win32ApiFcn_CreateScalableFontResourceA: B$ "CreateScalableFontResourceA", 0]
[Sz_Win32ApiFcn_CreateSemaphoreA: B$ "CreateSemaphoreA", 0]
[Sz_Win32ApiFcn_CreateServiceA: B$ "CreateServiceA", 0]
[Sz_Win32ApiFcn_CreateSocketPort: B$ "CreateSocketPort", 0]
[Sz_Win32ApiFcn_CreateSolidBrush: B$ "CreateSolidBrush", 0]
[Sz_Win32ApiFcn_CreateStatusWindowA: B$ "CreateStatusWindowA", 0]
[Sz_Win32ApiFcn_CreateStdAccessibleObject: B$ "CreateStdAccessibleObject", 0]
[Sz_Win32ApiFcn_CreateStdDispatch: B$ "CreateStdDispatch", 0]
[Sz_Win32ApiFcn_CreateStdProgressIndicator: B$ "CreateStdProgressIndicator", 0]
[Sz_Win32ApiFcn_CreateStreamOnHGlobal: B$ "CreateStreamOnHGlobal", 0]
[Sz_Win32ApiFcn_CreateTable: B$ "CreateTable", 0]
[Sz_Win32ApiFcn_CreateTapePartition: B$ "CreateTapePartition", 0]
[Sz_Win32ApiFcn_CreateTestList: B$ "CreateTestList", 0]
[Sz_Win32ApiFcn_CreateThread: B$ "CreateThread", 0]
[Sz_Win32ApiFcn_CreateToolbar: B$ "CreateToolbar", 0]
[Sz_Win32ApiFcn_CreateToolbarEx: B$ "CreateToolbarEx", 0]
[Sz_Win32ApiFcn_CreateToolhelp32Snapshot: B$ "CreateToolhelp32Snapshot", 0]
[Sz_Win32ApiFcn_CreateTypeLib: B$ "CreateTypeLib", 0]
[Sz_Win32ApiFcn_CreateTypeLib2: B$ "CreateTypeLib2", 0]
[Sz_Win32ApiFcn_CreateUpDownControl: B$ "CreateUpDownControl", 0]
[Sz_Win32ApiFcn_CreateUrlCacheContainerA: B$ "CreateUrlCacheContainerA", 0]
[Sz_Win32ApiFcn_CreateUrlCacheEntryA: B$ "CreateUrlCacheEntryA", 0]
[Sz_Win32ApiFcn_CreateUrlCacheGroup: B$ "CreateUrlCacheGroup", 0]
[Sz_Win32ApiFcn_CreateURLMoniker: B$ "CreateURLMoniker", 0]
[Sz_Win32ApiFcn_CreateVirtualBuffer: B$ "CreateVirtualBuffer", 0]
[Sz_Win32ApiFcn_CreateWaitableTimerA: B$ "CreateWaitableTimerA", 0]
[Sz_Win32ApiFcn_CreateWindowExA: B$ "CreateWindowExA", 0]
[Sz_Win32ApiFcn_CreateWindowStationA: B$ "CreateWindowStationA", 0]
[Sz_Win32ApiFcn_crossprod: B$ "crossprod", 0]
[Sz_Win32ApiFcn_CryptAcquireContextA: B$ "CryptAcquireContextA", 0]
[Sz_Win32ApiFcn_CryptAcquireContextU: B$ "CryptAcquireContextU", 0]
[Sz_Win32ApiFcn_CryptContextAddRef: B$ "CryptContextAddRef", 0]
[Sz_Win32ApiFcn_CryptCreateHash: B$ "CryptCreateHash", 0]
[Sz_Win32ApiFcn_CryptDecodeMessage: B$ "CryptDecodeMessage", 0]
[Sz_Win32ApiFcn_CryptDecodeObject: B$ "CryptDecodeObject", 0]
[Sz_Win32ApiFcn_CryptDecrypt: B$ "CryptDecrypt", 0]
[Sz_Win32ApiFcn_CryptDecryptAndVerifyMessageSignature: B$ "CryptDecryptAndVerifyMessageSignature", 0]
[Sz_Win32ApiFcn_CryptDecryptMessage: B$ "CryptDecryptMessage", 0]
[Sz_Win32ApiFcn_CryptDeriveKey: B$ "CryptDeriveKey", 0]
[Sz_Win32ApiFcn_CryptDestroyHash: B$ "CryptDestroyHash", 0]
[Sz_Win32ApiFcn_CryptDestroyKey: B$ "CryptDestroyKey", 0]
[Sz_Win32ApiFcn_CryptDuplicateHash: B$ "CryptDuplicateHash", 0]
[Sz_Win32ApiFcn_CryptDuplicateKey: B$ "CryptDuplicateKey", 0]
[Sz_Win32ApiFcn_CryptEncodeObject: B$ "CryptEncodeObject", 0]
[Sz_Win32ApiFcn_CryptEncrypt: B$ "CryptEncrypt", 0]
[Sz_Win32ApiFcn_CryptEncryptMessage: B$ "CryptEncryptMessage", 0]
[Sz_Win32ApiFcn_CryptEnumOIDFunction: B$ "CryptEnumOIDFunction", 0]
[Sz_Win32ApiFcn_CryptEnumProvidersA: B$ "CryptEnumProvidersA", 0]
[Sz_Win32ApiFcn_CryptEnumProviderTypesA: B$ "CryptEnumProviderTypesA", 0]
[Sz_Win32ApiFcn_CryptExportKey: B$ "CryptExportKey", 0]
[Sz_Win32ApiFcn_CryptExportPublicKeyInfo: B$ "CryptExportPublicKeyInfo", 0]
[Sz_Win32ApiFcn_CryptExportPublicKeyInfoEx: B$ "CryptExportPublicKeyInfoEx", 0]
[Sz_Win32ApiFcn_CryptFormatObject: B$ "CryptFormatObject", 0]
[Sz_Win32ApiFcn_CryptFreeOIDFunctionAddress: B$ "CryptFreeOIDFunctionAddress", 0]
[Sz_Win32ApiFcn_CryptGenKey: B$ "CryptGenKey", 0]
[Sz_Win32ApiFcn_CryptGenRandom: B$ "CryptGenRandom", 0]
[Sz_Win32ApiFcn_CryptGetDefaultOIDDllList: B$ "CryptGetDefaultOIDDllList", 0]
[Sz_Win32ApiFcn_CryptGetDefaultOIDFunctionAddress: B$ "CryptGetDefaultOIDFunctionAddress", 0]
[Sz_Win32ApiFcn_CryptGetDefaultProviderA: B$ "CryptGetDefaultProviderA", 0]
[Sz_Win32ApiFcn_CryptGetHashParam: B$ "CryptGetHashParam", 0]
[Sz_Win32ApiFcn_CryptGetKeyParam: B$ "CryptGetKeyParam", 0]
[Sz_Win32ApiFcn_CryptGetMessageCertificates: B$ "CryptGetMessageCertificates", 0]
[Sz_Win32ApiFcn_CryptGetMessageSignerCount: B$ "CryptGetMessageSignerCount", 0]
[Sz_Win32ApiFcn_CryptGetOIDFunctionAddress: B$ "CryptGetOIDFunctionAddress", 0]
[Sz_Win32ApiFcn_CryptGetOIDFunctionValue: B$ "CryptGetOIDFunctionValue", 0]
[Sz_Win32ApiFcn_CryptGetProvParam: B$ "CryptGetProvParam", 0]
[Sz_Win32ApiFcn_CryptGetUserKey: B$ "CryptGetUserKey", 0]
[Sz_Win32ApiFcn_CryptHashCertificate: B$ "CryptHashCertificate", 0]
[Sz_Win32ApiFcn_CryptHashData: B$ "CryptHashData", 0]
[Sz_Win32ApiFcn_CryptHashMessage: B$ "CryptHashMessage", 0]
[Sz_Win32ApiFcn_CryptHashPublicKeyInfo: B$ "CryptHashPublicKeyInfo", 0]
[Sz_Win32ApiFcn_CryptHashSessionKey: B$ "CryptHashSessionKey", 0]
[Sz_Win32ApiFcn_CryptHashToBeSigned: B$ "CryptHashToBeSigned", 0]
[Sz_Win32ApiFcn_CryptImportKey: B$ "CryptImportKey", 0]
[Sz_Win32ApiFcn_CryptImportPublicKeyInfo: B$ "CryptImportPublicKeyInfo", 0]
[Sz_Win32ApiFcn_CryptImportPublicKeyInfoEx: B$ "CryptImportPublicKeyInfoEx", 0]
[Sz_Win32ApiFcn_CryptInitOIDFunctionSet: B$ "CryptInitOIDFunctionSet", 0]
[Sz_Win32ApiFcn_CryptInstallOIDFunctionAddress: B$ "CryptInstallOIDFunctionAddress", 0]
[Sz_Win32ApiFcn_CryptLoadSip: B$ "CryptLoadSip", 0]
[Sz_Win32ApiFcn_CryptMsgCalculateEncodedLength: B$ "CryptMsgCalculateEncodedLength", 0]
[Sz_Win32ApiFcn_CryptMsgClose: B$ "CryptMsgClose", 0]
[Sz_Win32ApiFcn_CryptMsgControl: B$ "CryptMsgControl", 0]
[Sz_Win32ApiFcn_CryptMsgCountersign: B$ "CryptMsgCountersign", 0]
[Sz_Win32ApiFcn_CryptMsgCountersignEncoded: B$ "CryptMsgCountersignEncoded", 0]
[Sz_Win32ApiFcn_CryptMsgEncodeAndSignCTL: B$ "CryptMsgEncodeAndSignCTL", 0]
[Sz_Win32ApiFcn_CryptMsgGetAndVerifySigner: B$ "CryptMsgGetAndVerifySigner", 0]
[Sz_Win32ApiFcn_CryptMsgGetParam: B$ "CryptMsgGetParam", 0]
[Sz_Win32ApiFcn_CryptMsgOpenToDecode: B$ "CryptMsgOpenToDecode", 0]
[Sz_Win32ApiFcn_CryptMsgOpenToEncode: B$ "CryptMsgOpenToEncode", 0]
[Sz_Win32ApiFcn_CryptMsgSignCTL: B$ "CryptMsgSignCTL", 0]
[Sz_Win32ApiFcn_CryptMsgUpdate: B$ "CryptMsgUpdate", 0]
[Sz_Win32ApiFcn_CryptMsgVerifyCountersignatureEncoded: B$ "CryptMsgVerifyCountersignatureEncoded", 0]
[Sz_Win32ApiFcn_CryptRegisterDefaultOIDFunction: B$ "CryptRegisterDefaultOIDFunction", 0]
[Sz_Win32ApiFcn_CryptRegisterOIDFunction: B$ "CryptRegisterOIDFunction", 0]
[Sz_Win32ApiFcn_CryptReleaseContext: B$ "CryptReleaseContext", 0]
[Sz_Win32ApiFcn_CryptSetHashParam: B$ "CryptSetHashParam", 0]
[Sz_Win32ApiFcn_CryptSetKeyParam: B$ "CryptSetKeyParam", 0]
[Sz_Win32ApiFcn_CryptSetOIDFunctionValue: B$ "CryptSetOIDFunctionValue", 0]
[Sz_Win32ApiFcn_CryptSetProviderA: B$ "CryptSetProviderA", 0]
[Sz_Win32ApiFcn_CryptSetProviderExA: B$ "CryptSetProviderExA", 0]
[Sz_Win32ApiFcn_CryptSetProviderU: B$ "CryptSetProviderU", 0]
[Sz_Win32ApiFcn_CryptSetProvParam: B$ "CryptSetProvParam", 0]
[Sz_Win32ApiFcn_CryptSignAndEncodeCertificate: B$ "CryptSignAndEncodeCertificate", 0]
[Sz_Win32ApiFcn_CryptSignAndEncryptMessage: B$ "CryptSignAndEncryptMessage", 0]
[Sz_Win32ApiFcn_CryptSignCertificate: B$ "CryptSignCertificate", 0]
[Sz_Win32ApiFcn_CryptSignHashA: B$ "CryptSignHashA", 0]
[Sz_Win32ApiFcn_CryptSignHashU: B$ "CryptSignHashU", 0]
[Sz_Win32ApiFcn_CryptSignMessage: B$ "CryptSignMessage", 0]
[Sz_Win32ApiFcn_CryptSignMessageWithKey: B$ "CryptSignMessageWithKey", 0]
[Sz_Win32ApiFcn_CryptSIPRetrieveSubjectGuid: B$ "CryptSIPRetrieveSubjectGuid", 0]
[Sz_Win32ApiFcn_CryptUnregisterDefaultOIDFunction: B$ "CryptUnregisterDefaultOIDFunction", 0]
[Sz_Win32ApiFcn_CryptUnregisterOIDFunction: B$ "CryptUnregisterOIDFunction", 0]
[Sz_Win32ApiFcn_CryptVerifyCertificateSignature: B$ "CryptVerifyCertificateSignature", 0]
[Sz_Win32ApiFcn_CryptVerifyDetachedMessageHash: B$ "CryptVerifyDetachedMessageHash", 0]
[Sz_Win32ApiFcn_CryptVerifyDetachedMessageSignature: B$ "CryptVerifyDetachedMessageSignature", 0]
[Sz_Win32ApiFcn_CryptVerifyMessageHash: B$ "CryptVerifyMessageHash", 0]
[Sz_Win32ApiFcn_CryptVerifyMessageSignature: B$ "CryptVerifyMessageSignature", 0]
[Sz_Win32ApiFcn_CryptVerifyMessageSignatureWithKey: B$ "CryptVerifyMessageSignatureWithKey", 0]
[Sz_Win32ApiFcn_CryptVerifySignatureA: B$ "CryptVerifySignatureA", 0]
[Sz_Win32ApiFcn_CryptVerifySignatureU: B$ "CryptVerifySignatureU", 0]
[Sz_Win32ApiFcn_CStdStubBuffer_AddRef: B$ "CStdStubBuffer_AddRef", 0]
[Sz_Win32ApiFcn_CStdStubBuffer_Connect: B$ "CStdStubBuffer_Connect", 0]
[Sz_Win32ApiFcn_CStdStubBuffer_CountRefs: B$ "CStdStubBuffer_CountRefs", 0]
[Sz_Win32ApiFcn_CStdStubBuffer_DebugServerQueryInterface: B$ "CStdStubBuffer_DebugServerQueryInterface", 0]
[Sz_Win32ApiFcn_CStdStubBuffer_DebugServerRelease: B$ "CStdStubBuffer_DebugServerRelease", 0]
[Sz_Win32ApiFcn_CStdStubBuffer_Disconnect: B$ "CStdStubBuffer_Disconnect", 0]
[Sz_Win32ApiFcn_CStdStubBuffer_Invoke: B$ "CStdStubBuffer_Invoke", 0]
[Sz_Win32ApiFcn_CStdStubBuffer_IsIIDSupported: B$ "CStdStubBuffer_IsIIDSupported", 0]
[Sz_Win32ApiFcn_CStdStubBuffer_QueryInterface: B$ "CStdStubBuffer_QueryInterface", 0]
[Sz_Win32ApiFcn_CSUMCompute: B$ "CSUMCompute", 0]
[Sz_Win32ApiFcn_CursorLibTransact: B$ "CursorLibTransact", 0]
[Sz_Win32ApiFcn_D3DRMColorGetAlpha: B$ "D3DRMColorGetAlpha", 0]
[Sz_Win32ApiFcn_D3DRMColorGetBlue: B$ "D3DRMColorGetBlue", 0]
[Sz_Win32ApiFcn_D3DRMColorGetGreen: B$ "D3DRMColorGetGreen", 0]
[Sz_Win32ApiFcn_D3DRMColorGetRed: B$ "D3DRMColorGetRed", 0]
[Sz_Win32ApiFcn_D3DRMCreateColorRGBA: B$ "D3DRMCreateColorRGBA", 0]
[Sz_Win32ApiFcn_D3DRMMatrixFromQuaternion: B$ "D3DRMMatrixFromQuaternion", 0]
[Sz_Win32ApiFcn_D3DRMQuaternionFromRotation: B$ "D3DRMQuaternionFromRotation", 0]
[Sz_Win32ApiFcn_D3DRMQuaternionMultiply: B$ "D3DRMQuaternionMultiply", 0]
[Sz_Win32ApiFcn_D3DRMQuaternionSlerp: B$ "D3DRMQuaternionSlerp", 0]
[Sz_Win32ApiFcn_D3DRMVectorAdd: B$ "D3DRMVectorAdd", 0]
[Sz_Win32ApiFcn_D3DRMVectorCrossProduct: B$ "D3DRMVectorCrossProduct", 0]
[Sz_Win32ApiFcn_D3DRMVectorDotProduct: B$ "D3DRMVectorDotProduct", 0]
[Sz_Win32ApiFcn_D3DRMVectorModulus: B$ "D3DRMVectorModulus", 0]
[Sz_Win32ApiFcn_D3DRMVectorNormalize: B$ "D3DRMVectorNormalize", 0]
[Sz_Win32ApiFcn_D3DRMVectorRandom: B$ "D3DRMVectorRandom", 0]
[Sz_Win32ApiFcn_D3DRMVectorReflect: B$ "D3DRMVectorReflect", 0]
[Sz_Win32ApiFcn_D3DRMVectorRotate: B$ "D3DRMVectorRotate", 0]
[Sz_Win32ApiFcn_D3DRMVectorScale: B$ "D3DRMVectorScale", 0]
[Sz_Win32ApiFcn_D3DRMVectorSubtract: B$ "D3DRMVectorSubtract", 0]
[Sz_Win32ApiFcn_data_from_ndr: B$ "data_from_ndr", 0]
[Sz_Win32ApiFcn_data_into_ndr: B$ "data_into_ndr", 0]
[Sz_Win32ApiFcn_data_size_ndr: B$ "data_size_ndr", 0]
[Sz_Win32ApiFcn_DBToAmpFactor: B$ "DBToAmpFactor", 0]
[Sz_Win32ApiFcn_DceErrorInqTextA: B$ "DceErrorInqTextA", 0]
[Sz_Win32ApiFcn_DComp_Close: B$ "DComp_Close", 0]
[Sz_Win32ApiFcn_DComp_DecompressBlock: B$ "DComp_DecompressBlock", 0]
[Sz_Win32ApiFcn_DComp_Init: B$ "DComp_Init", 0]
[Sz_Win32ApiFcn_DComp_Reset: B$ "DComp_Reset", 0]
[Sz_Win32ApiFcn_DComp_Ring_Close: B$ "DComp_Ring_Close", 0]
[Sz_Win32ApiFcn_DComp_Ring_Init: B$ "DComp_Ring_Init", 0]
[Sz_Win32ApiFcn_DComp_Ring_Load: B$ "DComp_Ring_Load", 0]
[Sz_Win32ApiFcn_DComp_Ring_Reset: B$ "DComp_Ring_Reset", 0]
[Sz_Win32ApiFcn_DdeAbandonTransaction: B$ "DdeAbandonTransaction", 0]
[Sz_Win32ApiFcn_DdeAccessData: B$ "DdeAccessData", 0]
[Sz_Win32ApiFcn_DdeAddData: B$ "DdeAddData", 0]
[Sz_Win32ApiFcn_DdeClientTransaction: B$ "DdeClientTransaction", 0]
[Sz_Win32ApiFcn_DdeCmpStringHandles: B$ "DdeCmpStringHandles", 0]
[Sz_Win32ApiFcn_DdeConnect: B$ "DdeConnect", 0]
[Sz_Win32ApiFcn_DdeConnectList: B$ "DdeConnectList", 0]
[Sz_Win32ApiFcn_DdeCreateDataHandle: B$ "DdeCreateDataHandle", 0]
[Sz_Win32ApiFcn_DdeCreateStringHandleA: B$ "DdeCreateStringHandleA", 0]
[Sz_Win32ApiFcn_DdeDisconnect: B$ "DdeDisconnect", 0]
[Sz_Win32ApiFcn_DdeDisconnectList: B$ "DdeDisconnectList", 0]
[Sz_Win32ApiFcn_DdeEnableCallback: B$ "DdeEnableCallback", 0]
[Sz_Win32ApiFcn_DdeFreeDataHandle: B$ "DdeFreeDataHandle", 0]
[Sz_Win32ApiFcn_DdeFreeStringHandle: B$ "DdeFreeStringHandle", 0]
[Sz_Win32ApiFcn_DdeGetData: B$ "DdeGetData", 0]
[Sz_Win32ApiFcn_DdeGetLastError: B$ "DdeGetLastError", 0]
[Sz_Win32ApiFcn_DdeGetQualityOfService: B$ "DdeGetQualityOfService", 0]
[Sz_Win32ApiFcn_DdeImpersonateClient: B$ "DdeImpersonateClient", 0]
[Sz_Win32ApiFcn_DdeInitializeA: B$ "DdeInitializeA", 0]
[Sz_Win32ApiFcn_DdeKeepStringHandle: B$ "DdeKeepStringHandle", 0]
[Sz_Win32ApiFcn_DdeNameService: B$ "DdeNameService", 0]
[Sz_Win32ApiFcn_DdePostAdvise: B$ "DdePostAdvise", 0]
[Sz_Win32ApiFcn_DdeQueryConvInfo: B$ "DdeQueryConvInfo", 0]
[Sz_Win32ApiFcn_DdeQueryNextServer: B$ "DdeQueryNextServer", 0]
[Sz_Win32ApiFcn_DdeQueryStringA: B$ "DdeQueryStringA", 0]
[Sz_Win32ApiFcn_DdeReconnect: B$ "DdeReconnect", 0]
[Sz_Win32ApiFcn_DdeSetQualityOfService: B$ "DdeSetQualityOfService", 0]
[Sz_Win32ApiFcn_DdeSetUserHandle: B$ "DdeSetUserHandle", 0]
[Sz_Win32ApiFcn_DdeUnaccessData: B$ "DdeUnaccessData", 0]
[Sz_Win32ApiFcn_DdeUninitialize: B$ "DdeUninitialize", 0]
[Sz_Win32ApiFcn_DDHAL32_VidMemAlloc: B$ "DDHAL32_VidMemAlloc", 0]
[Sz_Win32ApiFcn_DDHAL32_VidMemFree: B$ "DDHAL32_VidMemFree", 0]
[Sz_Win32ApiFcn_DDInternalLock: B$ "DDInternalLock", 0]
[Sz_Win32ApiFcn_DDInternalUnlock: B$ "DDInternalUnlock", 0]
[Sz_Win32ApiFcn_DDMGetPhonebookInfo: B$ "DDMGetPhonebookInfo", 0]
[Sz_Win32ApiFcn_DeallocateNtmsMedia: B$ "DeallocateNtmsMedia", 0]
[Sz_Win32ApiFcn_DebugActiveProcess: B$ "DebugActiveProcess", 0]
[Sz_Win32ApiFcn_DebugBreak: B$ "DebugBreak", 0]
[Sz_Win32ApiFcn_DecommissionNtmsMedia: B$ "DecommissionNtmsMedia", 0]
[Sz_Win32ApiFcn_DecryptFileA: B$ "DecryptFileA", 0]
[Sz_Win32ApiFcn_DefaultHandleExpose: B$ "DefaultHandleExpose", 0]
[Sz_Win32ApiFcn_DefaultHandleReshape: B$ "DefaultHandleReshape", 0]
[Sz_Win32ApiFcn_DefDlgProcA: B$ "DefDlgProcA", 0]
[Sz_Win32ApiFcn_DefDriverProc: B$ "DefDriverProc", 0]
[Sz_Win32ApiFcn_DeferWindowPos: B$ "DeferWindowPos", 0]
[Sz_Win32ApiFcn_DefFrameProcA: B$ "DefFrameProcA", 0]
[Sz_Win32ApiFcn_DefineDosDeviceA: B$ "DefineDosDeviceA", 0]
[Sz_Win32ApiFcn_DefMDIChildProcA: B$ "DefMDIChildProcA", 0]
[Sz_Win32ApiFcn_DefScreenSaverProc: B$ "DefScreenSaverProc", 0]
[Sz_Win32ApiFcn_DefWindowProcA: B$ "DefWindowProcA", 0]
[Sz_Win32ApiFcn_DeinitMapiUtil: B$ "DeinitMapiUtil", 0]
[Sz_Win32ApiFcn_DelayedMove: B$ "DelayedMove", 0]
[Sz_Win32ApiFcn_DelayPaletteRealization: B$ "DelayPaletteRealization", 0]
[Sz_Win32ApiFcn_DeleteAce: B$ "DeleteAce", 0]
[Sz_Win32ApiFcn_DeleteAtom: B$ "DeleteAtom", 0]
[Sz_Win32ApiFcn_DeleteClusterGroup: B$ "DeleteClusterGroup", 0]
[Sz_Win32ApiFcn_DeleteClusterResource: B$ "DeleteClusterResource", 0]
[Sz_Win32ApiFcn_DeleteClusterResourceType: B$ "DeleteClusterResourceType", 0]
[Sz_Win32ApiFcn_DeleteColorSpace: B$ "DeleteColorSpace", 0]
[Sz_Win32ApiFcn_DeleteColorTransform: B$ "DeleteColorTransform", 0]
[Sz_Win32ApiFcn_DeleteCriticalSection: B$ "DeleteCriticalSection", 0]
[Sz_Win32ApiFcn_DeleteDC: B$ "DeleteDC", 0]
[Sz_Win32ApiFcn_DeleteEnhMetaFile: B$ "DeleteEnhMetaFile", 0]
[Sz_Win32ApiFcn_DeleteFiber: B$ "DeleteFiber", 0]
[Sz_Win32ApiFcn_DeleteFileA: B$ "DeleteFileA", 0]
[Sz_Win32ApiFcn_DeleteFormA: B$ "DeleteFormA", 0]
[Sz_Win32ApiFcn_DeleteIE3Cache: B$ "DeleteIE3Cache", 0]
[Sz_Win32ApiFcn_DeleteMenu: B$ "DeleteMenu", 0]
[Sz_Win32ApiFcn_DeleteMetaFile: B$ "DeleteMetaFile", 0]
[Sz_Win32ApiFcn_DeleteMonitorA: B$ "DeleteMonitorA", 0]
[Sz_Win32ApiFcn_DeleteNtmsLibrary: B$ "DeleteNtmsLibrary", 0]
[Sz_Win32ApiFcn_DeleteNtmsMedia: B$ "DeleteNtmsMedia", 0]
[Sz_Win32ApiFcn_DeleteNtmsMediaPool: B$ "DeleteNtmsMediaPool", 0]
[Sz_Win32ApiFcn_DeleteObject: B$ "DeleteObject", 0]
[Sz_Win32ApiFcn_DeletePerMachineConnectionA: B$ "DeletePerMachineConnectionA", 0]
[Sz_Win32ApiFcn_DeletePortA: B$ "DeletePortA", 0]
[Sz_Win32ApiFcn_DeletePrinter: B$ "DeletePrinter", 0]
[Sz_Win32ApiFcn_DeletePrinterConnectionA: B$ "DeletePrinterConnectionA", 0]
[Sz_Win32ApiFcn_DeletePrinterDataA: B$ "DeletePrinterDataA", 0]
[Sz_Win32ApiFcn_DeletePrinterDataExA: B$ "DeletePrinterDataExA", 0]
[Sz_Win32ApiFcn_DeletePrinterDriverA: B$ "DeletePrinterDriverA", 0]
[Sz_Win32ApiFcn_DeletePrinterDriverExA: B$ "DeletePrinterDriverExA", 0]
[Sz_Win32ApiFcn_DeletePrinterIC: B$ "DeletePrinterIC", 0]
[Sz_Win32ApiFcn_DeletePrinterKeyA: B$ "DeletePrinterKeyA", 0]
[Sz_Win32ApiFcn_DeletePrintProcessorA: B$ "DeletePrintProcessorA", 0]
[Sz_Win32ApiFcn_DeletePrintProvidorA: B$ "DeletePrintProvidorA", 0]
[Sz_Win32ApiFcn_DeleteService: B$ "DeleteService", 0]
[Sz_Win32ApiFcn_DeleteSocketPort: B$ "DeleteSocketPort", 0]
[Sz_Win32ApiFcn_DeleteUrlCacheContainerA: B$ "DeleteUrlCacheContainerA", 0]
[Sz_Win32ApiFcn_DeleteUrlCacheEntry: B$ "DeleteUrlCacheEntry", 0]
[Sz_Win32ApiFcn_DeleteUrlCacheGroup: B$ "DeleteUrlCacheGroup", 0]
[Sz_Win32ApiFcn_DelimStringToMultiSz: B$ "DelimStringToMultiSz", 0]
[Sz_Win32ApiFcn_DeregisterEventSource: B$ "DeregisterEventSource", 0]
[Sz_Win32ApiFcn_DeregisterIdleRoutine: B$ "DeregisterIdleRoutine", 0]
[Sz_Win32ApiFcn_DescribePixelFormat: B$ "DescribePixelFormat", 0]
[Sz_Win32ApiFcn_DestroyAcceleratorTable: B$ "DestroyAcceleratorTable", 0]
[Sz_Win32ApiFcn_DestroyCaret: B$ "DestroyCaret", 0]
[Sz_Win32ApiFcn_DestroyCursor: B$ "DestroyCursor", 0]
[Sz_Win32ApiFcn_DestroyHRC: B$ "DestroyHRC", 0]
[Sz_Win32ApiFcn_DestroyHRCRESULT: B$ "DestroyHRCRESULT", 0]
[Sz_Win32ApiFcn_DestroyHWL: B$ "DestroyHWL", 0]
[Sz_Win32ApiFcn_DestroyIcon: B$ "DestroyIcon", 0]
[Sz_Win32ApiFcn_DestroyInkset: B$ "DestroyInkset", 0]
[Sz_Win32ApiFcn_DestroyMenu: B$ "DestroyMenu", 0]
[Sz_Win32ApiFcn_DestroyPenData: B$ "DestroyPenData", 0]
[Sz_Win32ApiFcn_DestroyPrivateObjectSecurity: B$ "DestroyPrivateObjectSecurity", 0]
[Sz_Win32ApiFcn_DestroyPropertySheetPage: B$ "DestroyPropertySheetPage", 0]
[Sz_Win32ApiFcn_DestroyTextFileReadBuffer: B$ "DestroyTextFileReadBuffer", 0]
[Sz_Win32ApiFcn_DestroyThisWindow: B$ "DestroyThisWindow", 0]
[Sz_Win32ApiFcn_DestroyWindow: B$ "DestroyWindow", 0]
[Sz_Win32ApiFcn_DEVICECAPABILITIES: B$ "DEVICECAPABILITIES", 0]
[Sz_Win32ApiFcn_DeviceCapabilitiesA: B$ "DeviceCapabilitiesA", 0]
[Sz_Win32ApiFcn_DeviceCapabilitiesExA: B$ "DeviceCapabilitiesExA", 0]
[Sz_Win32ApiFcn_DeviceIoControl: B$ "DeviceIoControl", 0]
[Sz_Win32ApiFcn_DeviceMode: B$ "DeviceMode", 0]
[Sz_Win32ApiFcn_DevicePropertySheets: B$ "DevicePropertySheets", 0]
[Sz_Win32ApiFcn_DevQueryPrint: B$ "DevQueryPrint", 0]
[Sz_Win32ApiFcn_DevQueryPrintEx: B$ "DevQueryPrintEx", 0]
[Sz_Win32ApiFcn_DialogBoxIndirectParamA: B$ "DialogBoxIndirectParamA", 0]
[Sz_Win32ApiFcn_DialogBoxParamA: B$ "DialogBoxParamA", 0]
[Sz_Win32ApiFcn_DibNumColors: B$ "DibNumColors", 0]
[Sz_Win32ApiFcn_diff3: B$ "diff3", 0]
[Sz_Win32ApiFcn_Direct3DRMCreate: B$ "Direct3DRMCreate", 0]
[Sz_Win32ApiFcn_DirectDrawCreate: B$ "DirectDrawCreate", 0]
[Sz_Win32ApiFcn_DirectDrawCreateClipper: B$ "DirectDrawCreateClipper", 0]
[Sz_Win32ApiFcn_DirectDrawCreateFromDevice: B$ "DirectDrawCreateFromDevice", 0]
[Sz_Win32ApiFcn_DirectDrawCreateFromDeviceEx: B$ "DirectDrawCreateFromDeviceEx", 0]
[Sz_Win32ApiFcn_DirectDrawEnumerateA: B$ "DirectDrawEnumerateA", 0]
[Sz_Win32ApiFcn_DirectInputCreateA: B$ "DirectInputCreateA", 0]
[Sz_Win32ApiFcn_DirectPlayCreate: B$ "DirectPlayCreate", 0]
[Sz_Win32ApiFcn_DirectPlayEnumerateA: B$ "DirectPlayEnumerateA", 0]
[Sz_Win32ApiFcn_DirectPlayLobbyCreateA: B$ "DirectPlayLobbyCreateA", 0]
[Sz_Win32ApiFcn_DirectSoundCaptureCreate: B$ "DirectSoundCaptureCreate", 0]
[Sz_Win32ApiFcn_DirectSoundCaptureEnumerateA: B$ "DirectSoundCaptureEnumerateA", 0]
[Sz_Win32ApiFcn_DirectSoundCreate: B$ "DirectSoundCreate", 0]
[Sz_Win32ApiFcn_DirectSoundEnumerateA: B$ "DirectSoundEnumerateA", 0]
[Sz_Win32ApiFcn_DirectXDeviceDriverSetupA: B$ "DirectXDeviceDriverSetupA", 0]
[Sz_Win32ApiFcn_DirectXLoadString: B$ "DirectXLoadString", 0]
[Sz_Win32ApiFcn_DirectXRegisterApplicationA: B$ "DirectXRegisterApplicationA", 0]
[Sz_Win32ApiFcn_DirectXSetupA: B$ "DirectXSetupA", 0]
[Sz_Win32ApiFcn_DirectXSetupCallback: B$ "DirectXSetupCallback", 0]
[Sz_Win32ApiFcn_DirectXSetupGetVersion: B$ "DirectXSetupGetVersion", 0]
[Sz_Win32ApiFcn_DirectXSetupIsJapan: B$ "DirectXSetupIsJapan", 0]
[Sz_Win32ApiFcn_DirectXSetupIsJapanNec: B$ "DirectXSetupIsJapanNec", 0]
[Sz_Win32ApiFcn_DirectXSetupSetCallback: B$ "DirectXSetupSetCallback", 0]
[Sz_Win32ApiFcn_DirectXUnRegisterApplication: B$ "DirectXUnRegisterApplication", 0]
[Sz_Win32ApiFcn_DisableNtmsObject: B$ "DisableNtmsObject", 0]
[Sz_Win32ApiFcn_DisableThreadLibraryCalls: B$ "DisableThreadLibraryCalls", 0]
[Sz_Win32ApiFcn_DisassociateColorProfileFromDeviceA: B$ "DisassociateColorProfileFromDeviceA", 0]
[Sz_Win32ApiFcn_DisconnectNamedPipe: B$ "DisconnectNamedPipe", 0]
[Sz_Win32ApiFcn_DismountNtmsDrive: B$ "DismountNtmsDrive", 0]
[Sz_Win32ApiFcn_DismountNtmsMedia: B$ "DismountNtmsMedia", 0]
[Sz_Win32ApiFcn_DispatchMessageA: B$ "DispatchMessageA", 0]
[Sz_Win32ApiFcn_DispCallFunc: B$ "DispCallFunc", 0]
[Sz_Win32ApiFcn_DispGetIDsOfNames: B$ "DispGetIDsOfNames", 0]
[Sz_Win32ApiFcn_DispGetParam: B$ "DispGetParam", 0]
[Sz_Win32ApiFcn_DispInvoke: B$ "DispInvoke", 0]
[Sz_Win32ApiFcn_dist3: B$ "dist3", 0]
[Sz_Win32ApiFcn_DlcCallDriver: B$ "DlcCallDriver", 0]
[Sz_Win32ApiFcn_DlgDirListA: B$ "DlgDirListA", 0]
[Sz_Win32ApiFcn_DlgDirListComboBoxA: B$ "DlgDirListComboBoxA", 0]
[Sz_Win32ApiFcn_DlgDirSelectComboBoxExA: B$ "DlgDirSelectComboBoxExA", 0]
[Sz_Win32ApiFcn_DlgDirSelectExA: B$ "DlgDirSelectExA", 0]
[Sz_Win32ApiFcn_DllCanUnloadNow: B$ "DllCanUnloadNow", 0]
[Sz_Win32ApiFcn_DllDebugObjectRPCHook: B$ "DllDebugObjectRPCHook", 0]
[Sz_Win32ApiFcn_DllEntryPoint: B$ "DllEntryPoint", 0]
[Sz_Win32ApiFcn_DllGetClassObject: B$ "DllGetClassObject", 0]
[Sz_Win32ApiFcn_DLLInit: B$ "DLLInit", 0]
[Sz_Win32ApiFcn_DllInitialize: B$ "DllInitialize", 0]
[Sz_Win32ApiFcn_dn_expand: B$ "dn_expand", 0]
[Sz_Win32ApiFcn_doCabinetInfoNotify: B$ "doCabinetInfoNotify", 0]
[Sz_Win32ApiFcn_DoChangePw: B$ "DoChangePw", 0]
[Sz_Win32ApiFcn_DoConfigBox: B$ "DoConfigBox", 0]
[Sz_Win32ApiFcn_DocumentEvent: B$ "DocumentEvent", 0]
[Sz_Win32ApiFcn_DocumentPropertiesA: B$ "DocumentPropertiesA", 0]
[Sz_Win32ApiFcn_DocumentPropertySheets: B$ "DocumentPropertySheets", 0]
[Sz_Win32ApiFcn_dodecahedron: B$ "dodecahedron", 0]
[Sz_Win32ApiFcn_DoDefaultPenInput: B$ "DoDefaultPenInput", 0]
[Sz_Win32ApiFcn_DoDragDrop: B$ "DoDragDrop", 0]
[Sz_Win32ApiFcn_DoEnvironmentSubstA: B$ "DoEnvironmentSubstA", 0]
[Sz_Win32ApiFcn_DoesUserHavePrivilege: B$ "DoesUserHavePrivilege", 0]
[Sz_Win32ApiFcn_DoInstallActionWithParams: B$ "DoInstallActionWithParams", 0]
[Sz_Win32ApiFcn_DoPasswordCheck: B$ "DoPasswordCheck", 0]
[Sz_Win32ApiFcn_DoSaverPreview: B$ "DoSaverPreview", 0]
[Sz_Win32ApiFcn_DoScreenSave: B$ "DoScreenSave", 0]
[Sz_Win32ApiFcn_DosDateTimeToFileTime: B$ "DosDateTimeToFileTime", 0]
[Sz_Win32ApiFcn_DosDateTimeToVariantTime: B$ "DosDateTimeToVariantTime", 0]
[Sz_Win32ApiFcn_dot3: B$ "dot3", 0]
[Sz_Win32ApiFcn_double_array_from_ndr: B$ "double_array_from_ndr", 0]
[Sz_Win32ApiFcn_double_from_ndr: B$ "double_from_ndr", 0]
[Sz_Win32ApiFcn_doughnut: B$ "doughnut", 0]
[Sz_Win32ApiFcn_DPtoLP: B$ "DPtoLP", 0]
[Sz_Win32ApiFcn_DPtoTP: B$ "DPtoTP", 0]
[Sz_Win32ApiFcn_DragAcceptFiles: B$ "DragAcceptFiles", 0]
[Sz_Win32ApiFcn_DragDetect: B$ "DragDetect", 0]
[Sz_Win32ApiFcn_DragFinish: B$ "DragFinish", 0]
[Sz_Win32ApiFcn_DragObject: B$ "DragObject", 0]
[Sz_Win32ApiFcn_DragQueryFileA: B$ "DragQueryFileA", 0]
[Sz_Win32ApiFcn_DragQueryPoint: B$ "DragQueryPoint", 0]
[Sz_Win32ApiFcn_DrawAnimatedRects: B$ "DrawAnimatedRects", 0]
[Sz_Win32ApiFcn_DrawBitmap: B$ "DrawBitmap", 0]
[Sz_Win32ApiFcn_drawbox: B$ "drawbox", 0]
[Sz_Win32ApiFcn_DrawCaption: B$ "DrawCaption", 0]
[Sz_Win32ApiFcn_DrawDibBegin: B$ "DrawDibBegin", 0]
[Sz_Win32ApiFcn_DrawDibChangePalette: B$ "DrawDibChangePalette", 0]
[Sz_Win32ApiFcn_DrawDibClose: B$ "DrawDibClose", 0]
[Sz_Win32ApiFcn_DrawDibDraw: B$ "DrawDibDraw", 0]
[Sz_Win32ApiFcn_DrawDibEnd: B$ "DrawDibEnd", 0]
[Sz_Win32ApiFcn_DrawDibGetBuffer: B$ "DrawDibGetBuffer", 0]
[Sz_Win32ApiFcn_DrawDibGetPalette: B$ "DrawDibGetPalette", 0]
[Sz_Win32ApiFcn_DrawDibOpen: B$ "DrawDibOpen", 0]
[Sz_Win32ApiFcn_DrawDibProfileDisplay: B$ "DrawDibProfileDisplay", 0]
[Sz_Win32ApiFcn_DrawDibRealize: B$ "DrawDibRealize", 0]
[Sz_Win32ApiFcn_DrawDibSetPalette: B$ "DrawDibSetPalette", 0]
[Sz_Win32ApiFcn_DrawDibStart: B$ "DrawDibStart", 0]
[Sz_Win32ApiFcn_DrawDibStop: B$ "DrawDibStop", 0]
[Sz_Win32ApiFcn_DrawDibTime: B$ "DrawDibTime", 0]
[Sz_Win32ApiFcn_DrawEdge: B$ "DrawEdge", 0]
[Sz_Win32ApiFcn_DrawEscape: B$ "DrawEscape", 0]
[Sz_Win32ApiFcn_DrawFocusRect: B$ "DrawFocusRect", 0]
[Sz_Win32ApiFcn_DrawFrame: B$ "DrawFrame", 0]
[Sz_Win32ApiFcn_DrawFrameControl: B$ "DrawFrameControl", 0]
[Sz_Win32ApiFcn_DrawIcon: B$ "DrawIcon", 0]
[Sz_Win32ApiFcn_DrawIconEx: B$ "DrawIconEx", 0]
[Sz_Win32ApiFcn_DrawInsert: B$ "DrawInsert", 0]
[Sz_Win32ApiFcn_DrawMenuBar: B$ "DrawMenuBar", 0]
[Sz_Win32ApiFcn_DrawPenDataEx: B$ "DrawPenDataEx", 0]
[Sz_Win32ApiFcn_DrawStateA: B$ "DrawStateA", 0]
[Sz_Win32ApiFcn_DrawStatusTextA: B$ "DrawStatusTextA", 0]
[Sz_Win32ApiFcn_DrawTextA: B$ "DrawTextA", 0]
[Sz_Win32ApiFcn_DrawTextExA: B$ "DrawTextExA", 0]
[Sz_Win32ApiFcn_drawtriangle: B$ "drawtriangle", 0]
[Sz_Win32ApiFcn_DriverCallback: B$ "DriverCallback", 0]
[Sz_Win32ApiFcn_DrvGetModuleHandle: B$ "DrvGetModuleHandle", 0]
[Sz_Win32ApiFcn_DsGetDcClose: B$ "DsGetDcClose", 0]
[Sz_Win32ApiFcn_DsGetDcNameA: B$ "DsGetDcNameA", 0]
[Sz_Win32ApiFcn_DsGetDcNext: B$ "DsGetDcNext", 0]
[Sz_Win32ApiFcn_DsGetDcOpen: B$ "DsGetDcOpen", 0]
[Sz_Win32ApiFcn_DsGetSiteNameA: B$ "DsGetSiteNameA", 0]
[Sz_Win32ApiFcn_DSoundHelp: B$ "DSoundHelp", 0]
[Sz_Win32ApiFcn_DsValidateSubnetNameA: B$ "DsValidateSubnetNameA", 0]
[Sz_Win32ApiFcn_DummyEntry: B$ "DummyEntry", 0]
[Sz_Win32ApiFcn_DuplicateConsoleHandle: B$ "DuplicateConsoleHandle", 0]
[Sz_Win32ApiFcn_DuplicateHandle: B$ "DuplicateHandle", 0]
[Sz_Win32ApiFcn_DuplicateIcon: B$ "DuplicateIcon", 0]
[Sz_Win32ApiFcn_DuplicatePenData: B$ "DuplicatePenData", 0]
[Sz_Win32ApiFcn_DuplicateString: B$ "DuplicateString", 0]
[Sz_Win32ApiFcn_DuplicateToken: B$ "DuplicateToken", 0]
[Sz_Win32ApiFcn_DuplicateTokenEx: B$ "DuplicateTokenEx", 0]
[Sz_Win32ApiFcn_dwLBSubclass: B$ "dwLBSubclass", 0]
[Sz_Win32ApiFcn_dwOKSubclass: B$ "dwOKSubclass", 0]
[Sz_Win32ApiFcn_EditStreamClone: B$ "EditStreamClone", 0]
[Sz_Win32ApiFcn_EditStreamCopy: B$ "EditStreamCopy", 0]
[Sz_Win32ApiFcn_EditStreamCut: B$ "EditStreamCut", 0]
[Sz_Win32ApiFcn_EditStreamPaste: B$ "EditStreamPaste", 0]
[Sz_Win32ApiFcn_EditStreamSetInfoA: B$ "EditStreamSetInfoA", 0]
[Sz_Win32ApiFcn_EditStreamSetNameA: B$ "EditStreamSetNameA", 0]
[Sz_Win32ApiFcn_EditWndProc: B$ "EditWndProc", 0]
[Sz_Win32ApiFcn_EjectNtmsCleaner: B$ "EjectNtmsCleaner", 0]
[Sz_Win32ApiFcn_EjectNtmsMedia: B$ "EjectNtmsMedia", 0]
[Sz_Win32ApiFcn_ElfBackupEventLogFileA: B$ "ElfBackupEventLogFileA", 0]
[Sz_Win32ApiFcn_ElfChangeNotify: B$ "ElfChangeNotify", 0]
[Sz_Win32ApiFcn_ElfClearEventLogFileA: B$ "ElfClearEventLogFileA", 0]
[Sz_Win32ApiFcn_ElfCloseEventLog: B$ "ElfCloseEventLog", 0]
[Sz_Win32ApiFcn_ElfDeregisterEventSource: B$ "ElfDeregisterEventSource", 0]
[Sz_Win32ApiFcn_ElfNumberOfRecords: B$ "ElfNumberOfRecords", 0]
[Sz_Win32ApiFcn_ElfOldestRecord: B$ "ElfOldestRecord", 0]
[Sz_Win32ApiFcn_ElfOpenBackupEventLogA: B$ "ElfOpenBackupEventLogA", 0]
[Sz_Win32ApiFcn_ElfOpenEventLogA: B$ "ElfOpenEventLogA", 0]
[Sz_Win32ApiFcn_ElfReadEventLogA: B$ "ElfReadEventLogA", 0]
[Sz_Win32ApiFcn_ElfRegisterEventSourceA: B$ "ElfRegisterEventSourceA", 0]
[Sz_Win32ApiFcn_ElfReportEventA: B$ "ElfReportEventA", 0]
[Sz_Win32ApiFcn_EliminateSubKey: B$ "EliminateSubKey", 0]
[Sz_Win32ApiFcn_Ellipse: B$ "Ellipse", 0]
[Sz_Win32ApiFcn_EmptyClipboard: B$ "EmptyClipboard", 0]
[Sz_Win32ApiFcn_EnableEUDC: B$ "EnableEUDC", 0]
[Sz_Win32ApiFcn_EnableGestureSetHRC: B$ "EnableGestureSetHRC", 0]
[Sz_Win32ApiFcn_EnableHookObject: B$ "EnableHookObject", 0]
[Sz_Win32ApiFcn_EnableIdleRoutine: B$ "EnableIdleRoutine", 0]
[Sz_Win32ApiFcn_EnableMenuItem: B$ "EnableMenuItem", 0]
[Sz_Win32ApiFcn_EnableNtmsObject: B$ "EnableNtmsObject", 0]
[Sz_Win32ApiFcn_EnablePrivilege: B$ "EnablePrivilege", 0]
[Sz_Win32ApiFcn_EnableScrollBar: B$ "EnableScrollBar", 0]
[Sz_Win32ApiFcn_EnableSystemDictionaryHRC: B$ "EnableSystemDictionaryHRC", 0]
[Sz_Win32ApiFcn_EnableWindow: B$ "EnableWindow", 0]
[Sz_Win32ApiFcn_EncodeID: B$ "EncodeID", 0]
[Sz_Win32ApiFcn_EncryptFileA: B$ "EncryptFileA", 0]
[Sz_Win32ApiFcn_EndDeferWindowPos: B$ "EndDeferWindowPos", 0]
[Sz_Win32ApiFcn_EndDialog: B$ "EndDialog", 0]
[Sz_Win32ApiFcn_EndDoc: B$ "EndDoc", 0]
[Sz_Win32ApiFcn_EndDocPrinter: B$ "EndDocPrinter", 0]
[Sz_Win32ApiFcn_EndMenu: B$ "EndMenu", 0]
[Sz_Win32ApiFcn_EndPage: B$ "EndPage", 0]
[Sz_Win32ApiFcn_EndPagePrinter: B$ "EndPagePrinter", 0]
[Sz_Win32ApiFcn_EndPaint: B$ "EndPaint", 0]
[Sz_Win32ApiFcn_EndPath: B$ "EndPath", 0]
[Sz_Win32ApiFcn_EndPenInputHRC: B$ "EndPenInputHRC", 0]
[Sz_Win32ApiFcn_EndUpdateResourceA: B$ "EndUpdateResourceA", 0]
[Sz_Win32ApiFcn_EnterCriticalSection: B$ "EnterCriticalSection", 0]
[Sz_Win32ApiFcn_enum_from_ndr: B$ "enum_from_ndr", 0]
[Sz_Win32ApiFcn_EnumCalendarInfoA: B$ "EnumCalendarInfoA", 0]
[Sz_Win32ApiFcn_EnumCalendarInfoExA: B$ "EnumCalendarInfoExA", 0]
[Sz_Win32ApiFcn_EnumChildWindows: B$ "EnumChildWindows", 0]
[Sz_Win32ApiFcn_EnumClipboardFormats: B$ "EnumClipboardFormats", 0]
[Sz_Win32ApiFcn_EnumColorProfilesA: B$ "EnumColorProfilesA", 0]
[Sz_Win32ApiFcn_EnumDateFormatsA: B$ "EnumDateFormatsA", 0]
[Sz_Win32ApiFcn_EnumDateFormatsExA: B$ "EnumDateFormatsExA", 0]
[Sz_Win32ApiFcn_EnumDependentServicesA: B$ "EnumDependentServicesA", 0]
[Sz_Win32ApiFcn_EnumDesktopsA: B$ "EnumDesktopsA", 0]
[Sz_Win32ApiFcn_EnumDesktopWindows: B$ "EnumDesktopWindows", 0]
[Sz_Win32ApiFcn_EnumDisplayMonitors: B$ "EnumDisplayMonitors", 0]
[Sz_Win32ApiFcn_EnumDisplaySettingsA: B$ "EnumDisplaySettingsA", 0]
[Sz_Win32ApiFcn_EnumDisplaySettingsExA: B$ "EnumDisplaySettingsExA", 0]
[Sz_Win32ApiFcn_EnumEnhMetaFile: B$ "EnumEnhMetaFile", 0]
[Sz_Win32ApiFcn_EnumerateLoadedModules: B$ "EnumerateLoadedModules", 0]
[Sz_Win32ApiFcn_EnumerateMonitors: B$ "EnumerateMonitors", 0]
[Sz_Win32ApiFcn_EnumerateNtmsObject: B$ "EnumerateNtmsObject", 0]
[Sz_Win32ApiFcn_EnumFontFamiliesA: B$ "EnumFontFamiliesA", 0]
[Sz_Win32ApiFcn_EnumFontFamiliesExA: B$ "EnumFontFamiliesExA", 0]
[Sz_Win32ApiFcn_EnumFontsA: B$ "EnumFontsA", 0]
[Sz_Win32ApiFcn_EnumFormsA: B$ "EnumFormsA", 0]
[Sz_Win32ApiFcn_EnumICMProfilesA: B$ "EnumICMProfilesA", 0]
[Sz_Win32ApiFcn_EnumJobsA: B$ "EnumJobsA", 0]
[Sz_Win32ApiFcn_EnumMetaFile: B$ "EnumMetaFile", 0]
[Sz_Win32ApiFcn_EnumMonitorsA: B$ "EnumMonitorsA", 0]
[Sz_Win32ApiFcn_EnumObjects: B$ "EnumObjects", 0]
[Sz_Win32ApiFcn_EnumPerMachineConnectionsA: B$ "EnumPerMachineConnectionsA", 0]
[Sz_Win32ApiFcn_EnumPortsA: B$ "EnumPortsA", 0]
[Sz_Win32ApiFcn_EnumPrinterDataA: B$ "EnumPrinterDataA", 0]
[Sz_Win32ApiFcn_EnumPrinterDataExA: B$ "EnumPrinterDataExA", 0]
[Sz_Win32ApiFcn_EnumPrinterDriversA: B$ "EnumPrinterDriversA", 0]
[Sz_Win32ApiFcn_EnumPrinterKeyA: B$ "EnumPrinterKeyA", 0]
[Sz_Win32ApiFcn_EnumPrinterPropertySheets: B$ "EnumPrinterPropertySheets", 0]
[Sz_Win32ApiFcn_EnumPrintersA: B$ "EnumPrintersA", 0]
[Sz_Win32ApiFcn_EnumPrintProcessorDatatypesA: B$ "EnumPrintProcessorDatatypesA", 0]
[Sz_Win32ApiFcn_EnumPrintProcessorsA: B$ "EnumPrintProcessorsA", 0]
[Sz_Win32ApiFcn_EnumPropsA: B$ "EnumPropsA", 0]
[Sz_Win32ApiFcn_EnumPropsExA: B$ "EnumPropsExA", 0]
[Sz_Win32ApiFcn_EnumProtocolsA: B$ "EnumProtocolsA", 0]
[Sz_Win32ApiFcn_EnumResourceLanguagesA: B$ "EnumResourceLanguagesA", 0]
[Sz_Win32ApiFcn_EnumResourceNamesA: B$ "EnumResourceNamesA", 0]
[Sz_Win32ApiFcn_EnumResourceTypesA: B$ "EnumResourceTypesA", 0]
[Sz_Win32ApiFcn_EnumServicesStatusA: B$ "EnumServicesStatusA", 0]
[Sz_Win32ApiFcn_EnumSystemCodePagesA: B$ "EnumSystemCodePagesA", 0]
[Sz_Win32ApiFcn_EnumSystemLocalesA: B$ "EnumSystemLocalesA", 0]
[Sz_Win32ApiFcn_EnumThreadWindows: B$ "EnumThreadWindows", 0]
[Sz_Win32ApiFcn_EnumTimeFormatsA: B$ "EnumTimeFormatsA", 0]
[Sz_Win32ApiFcn_EnumWindows: B$ "EnumWindows", 0]
[Sz_Win32ApiFcn_EnumWindowStationsA: B$ "EnumWindowStationsA", 0]
[Sz_Win32ApiFcn_EqualPrefixSid: B$ "EqualPrefixSid", 0]
[Sz_Win32ApiFcn_EqualRect: B$ "EqualRect", 0]
[Sz_Win32ApiFcn_EqualRgn: B$ "EqualRgn", 0]
[Sz_Win32ApiFcn_EqualSid: B$ "EqualSid", 0]
[Sz_Win32ApiFcn_EraseTape: B$ "EraseTape", 0]
[Sz_Win32ApiFcn_ErfSetCodes: B$ "ErfSetCodes", 0]
[Sz_Win32ApiFcn_error: B$ "error", 0]
[Sz_Win32ApiFcn_Escape: B$ "Escape", 0]
[Sz_Win32ApiFcn_EscapeCommFunction: B$ "EscapeCommFunction", 0]
[Sz_Win32ApiFcn_EvictClusterNode: B$ "EvictClusterNode", 0]
[Sz_Win32ApiFcn_ExcludeClipRect: B$ "ExcludeClipRect", 0]
[Sz_Win32ApiFcn_ExcludeUpdateRgn: B$ "ExcludeUpdateRgn", 0]
[Sz_Win32ApiFcn_ExitProcess: B$ "ExitProcess", 0]
[Sz_Win32ApiFcn_ExitThread: B$ "ExitThread", 0]
[Sz_Win32ApiFcn_ExitVDM: B$ "ExitVDM", 0]
[Sz_Win32ApiFcn_ExitWindowsEx: B$ "ExitWindowsEx", 0]
[Sz_Win32ApiFcn_ExpandEnvironmentStringsA: B$ "ExpandEnvironmentStringsA", 0]
[Sz_Win32ApiFcn_ExportNtmsDatabase: B$ "ExportNtmsDatabase", 0]
[Sz_Win32ApiFcn_ExpungeConsoleCommandHistoryA: B$ "ExpungeConsoleCommandHistoryA", 0]
[Sz_Win32ApiFcn_ExtCreatePen: B$ "ExtCreatePen", 0]
[Sz_Win32ApiFcn_ExtCreateRegion: B$ "ExtCreateRegion", 0]
[Sz_Win32ApiFcn_ExtDeviceMode: B$ "ExtDeviceMode", 0]
[Sz_Win32ApiFcn_ExtendVirtualBuffer: B$ "ExtendVirtualBuffer", 0]
[Sz_Win32ApiFcn_ExtensionPropSheetPageProc: B$ "ExtensionPropSheetPageProc", 0]
[Sz_Win32ApiFcn_ExtEscape: B$ "ExtEscape", 0]
[Sz_Win32ApiFcn_ExtFloodFill: B$ "ExtFloodFill", 0]
[Sz_Win32ApiFcn_Extract: B$ "Extract", 0]
[Sz_Win32ApiFcn_ExtractAssociatedIconA: B$ "ExtractAssociatedIconA", 0]
[Sz_Win32ApiFcn_ExtractAssociatedIconExA: B$ "ExtractAssociatedIconExA", 0]
[Sz_Win32ApiFcn_ExtractIconA: B$ "ExtractIconA", 0]
[Sz_Win32ApiFcn_ExtractIconExA: B$ "ExtractIconExA", 0]
[Sz_Win32ApiFcn_ExtractIconResInfoA: B$ "ExtractIconResInfoA", 0]
[Sz_Win32ApiFcn_ExtractPenDataPoints: B$ "ExtractPenDataPoints", 0]
[Sz_Win32ApiFcn_ExtractPenDataStrokes: B$ "ExtractPenDataStrokes", 0]
[Sz_Win32ApiFcn_ExtSelectClipRgn: B$ "ExtSelectClipRgn", 0]
[Sz_Win32ApiFcn_ExtTextOutA: B$ "ExtTextOutA", 0]
[Sz_Win32ApiFcn_FAbortCheck: B$ "FAbortCheck", 0]
[Sz_Win32ApiFcn_FailClusterResource: B$ "FailClusterResource", 0]
[Sz_Win32ApiFcn_FatalAppExitA: B$ "FatalAppExitA", 0]
[Sz_Win32ApiFcn_FatalExit: B$ "FatalExit", 0]
[Sz_Win32ApiFcn_FBadColumnSet: B$ "FBadColumnSet", 0]
[Sz_Win32ApiFcn_FBadEntryList: B$ "FBadEntryList", 0]
[Sz_Win32ApiFcn_FBadProp: B$ "FBadProp", 0]
[Sz_Win32ApiFcn_FBadPropTag: B$ "FBadPropTag", 0]
[Sz_Win32ApiFcn_FBadRestriction: B$ "FBadRestriction", 0]
[Sz_Win32ApiFcn_FBadRglpNameID: B$ "FBadRglpNameID", 0]
[Sz_Win32ApiFcn_FBadRglpszA: B$ "FBadRglpszA", 0]
[Sz_Win32ApiFcn_FBadRow: B$ "FBadRow", 0]
[Sz_Win32ApiFcn_FBadRowSet: B$ "FBadRowSet", 0]
[Sz_Win32ApiFcn_FBadSortOrderSet: B$ "FBadSortOrderSet", 0]
[Sz_Win32ApiFcn_FBinFromHex: B$ "FBinFromHex", 0]
[Sz_Win32ApiFcn_FDecodeID: B$ "FDecodeID", 0]
[Sz_Win32ApiFcn_FDIGetDataBlock: B$ "FDIGetDataBlock", 0]
[Sz_Win32ApiFcn_FDIGetFile: B$ "FDIGetFile", 0]
[Sz_Win32ApiFcn_FDIReadCFDATAEntry: B$ "FDIReadCFDATAEntry", 0]
[Sz_Win32ApiFcn_FDIReadCFFILEEntry: B$ "FDIReadCFFILEEntry", 0]
[Sz_Win32ApiFcn_FDIReadPSZ: B$ "FDIReadPSZ", 0]
[Sz_Win32ApiFcn_FEqualNames: B$ "FEqualNames", 0]
[Sz_Win32ApiFcn_FileExists: B$ "FileExists", 0]
[Sz_Win32ApiFcn_FileTimeToDosDateTime: B$ "FileTimeToDosDateTime", 0]
[Sz_Win32ApiFcn_FileTimeToLocalFileTime: B$ "FileTimeToLocalFileTime", 0]
[Sz_Win32ApiFcn_FileTimeToSystemTime: B$ "FileTimeToSystemTime", 0]
[Sz_Win32ApiFcn_FillConsoleOutputAttribute: B$ "FillConsoleOutputAttribute", 0]
[Sz_Win32ApiFcn_FillConsoleOutputCharacterA: B$ "FillConsoleOutputCharacterA", 0]
[Sz_Win32ApiFcn_FillPath: B$ "FillPath", 0]
[Sz_Win32ApiFcn_FillRect: B$ "FillRect", 0]
[Sz_Win32ApiFcn_FillRgbPaletteEntries: B$ "FillRgbPaletteEntries", 0]
[Sz_Win32ApiFcn_FillRgn: B$ "FillRgn", 0]
[Sz_Win32ApiFcn_FindAtomA: B$ "FindAtomA", 0]
[Sz_Win32ApiFcn_FindBestPixelFormat: B$ "FindBestPixelFormat", 0]
[Sz_Win32ApiFcn_FindClose: B$ "FindClose", 0]
[Sz_Win32ApiFcn_FindCloseChangeNotification: B$ "FindCloseChangeNotification", 0]
[Sz_Win32ApiFcn_FindClosePrinterChangeNotification: B$ "FindClosePrinterChangeNotification", 0]
[Sz_Win32ApiFcn_FindCloseUrlCache: B$ "FindCloseUrlCache", 0]
[Sz_Win32ApiFcn_FindDebugInfoFile: B$ "FindDebugInfoFile", 0]
[Sz_Win32ApiFcn_FindExactPixelFormat: B$ "FindExactPixelFormat", 0]
[Sz_Win32ApiFcn_FindExecutableA: B$ "FindExecutableA", 0]
[Sz_Win32ApiFcn_FindExecutableImage: B$ "FindExecutableImage", 0]
[Sz_Win32ApiFcn_FindExeDlgProc: B$ "FindExeDlgProc", 0]
[Sz_Win32ApiFcn_FindFileDir: B$ "FindFileDir", 0]
[Sz_Win32ApiFcn_FindFirstChangeNotificationA: B$ "FindFirstChangeNotificationA", 0]
[Sz_Win32ApiFcn_FindFirstFileA: B$ "FindFirstFileA", 0]
[Sz_Win32ApiFcn_FindFirstFileExA: B$ "FindFirstFileExA", 0]
[Sz_Win32ApiFcn_FindFirstFreeAce: B$ "FindFirstFreeAce", 0]
[Sz_Win32ApiFcn_FindFirstPrinterChangeNotification: B$ "FindFirstPrinterChangeNotification", 0]
[Sz_Win32ApiFcn_FindFirstUrlCacheContainerA: B$ "FindFirstUrlCacheContainerA", 0]
[Sz_Win32ApiFcn_FindFirstUrlCacheEntryA: B$ "FindFirstUrlCacheEntryA", 0]
[Sz_Win32ApiFcn_FindFirstUrlCacheEntryExA: B$ "FindFirstUrlCacheEntryExA", 0]
[Sz_Win32ApiFcn_findList: B$ "findList", 0]
[Sz_Win32ApiFcn_FindMediaType: B$ "FindMediaType", 0]
[Sz_Win32ApiFcn_FindMediaTypeClass: B$ "FindMediaTypeClass", 0]
[Sz_Win32ApiFcn_FindMimeFromData: B$ "FindMimeFromData", 0]
[Sz_Win32ApiFcn_FindNextChangeNotification: B$ "FindNextChangeNotification", 0]
[Sz_Win32ApiFcn_FindNextFileA: B$ "FindNextFileA", 0]
[Sz_Win32ApiFcn_FindNextPrinterChangeNotification: B$ "FindNextPrinterChangeNotification", 0]
[Sz_Win32ApiFcn_FindNextUrlCacheContainerA: B$ "FindNextUrlCacheContainerA", 0]
[Sz_Win32ApiFcn_FindNextUrlCacheEntryA: B$ "FindNextUrlCacheEntryA", 0]
[Sz_Win32ApiFcn_FindNextUrlCacheEntryExA: B$ "FindNextUrlCacheEntryExA", 0]
[Sz_Win32ApiFcn_FindPixelFormat: B$ "FindPixelFormat", 0]
[Sz_Win32ApiFcn_FindResourceA: B$ "FindResourceA", 0]
[Sz_Win32ApiFcn_FindResourceExA: B$ "FindResourceExA", 0]
[Sz_Win32ApiFcn_FindTextA: B$ "FindTextA", 0]
[Sz_Win32ApiFcn_FindWindowA: B$ "FindWindowA", 0]
[Sz_Win32ApiFcn_FindWindowExA: B$ "FindWindowExA", 0]
[Sz_Win32ApiFcn_FixBrushOrgEx: B$ "FixBrushOrgEx", 0]
[Sz_Win32ApiFcn_FlashWindow: B$ "FlashWindow", 0]
[Sz_Win32ApiFcn_FlatSB_EnableScrollBar: B$ "FlatSB_EnableScrollBar", 0]
[Sz_Win32ApiFcn_FlatSB_GetScrollInfo: B$ "FlatSB_GetScrollInfo", 0]
[Sz_Win32ApiFcn_FlatSB_GetScrollPos: B$ "FlatSB_GetScrollPos", 0]
[Sz_Win32ApiFcn_FlatSB_GetScrollProp: B$ "FlatSB_GetScrollProp", 0]
[Sz_Win32ApiFcn_FlatSB_GetScrollRange: B$ "FlatSB_GetScrollRange", 0]
[Sz_Win32ApiFcn_FlatSB_SetScrollInfo: B$ "FlatSB_SetScrollInfo", 0]
[Sz_Win32ApiFcn_FlatSB_SetScrollPos: B$ "FlatSB_SetScrollPos", 0]
[Sz_Win32ApiFcn_FlatSB_SetScrollProp: B$ "FlatSB_SetScrollProp", 0]
[Sz_Win32ApiFcn_FlatSB_SetScrollRange: B$ "FlatSB_SetScrollRange", 0]
[Sz_Win32ApiFcn_FlatSB_ShowScrollBar: B$ "FlatSB_ShowScrollBar", 0]
[Sz_Win32ApiFcn_FlattenPath: B$ "FlattenPath", 0]
[Sz_Win32ApiFcn_float_array_from_ndr: B$ "float_array_from_ndr", 0]
[Sz_Win32ApiFcn_float_from_ndr: B$ "float_from_ndr", 0]
[Sz_Win32ApiFcn_FloodFill: B$ "FloodFill", 0]
[Sz_Win32ApiFcn_FlushConsoleInputBuffer: B$ "FlushConsoleInputBuffer", 0]
[Sz_Win32ApiFcn_FlushFileBuffers: B$ "FlushFileBuffers", 0]
[Sz_Win32ApiFcn_FlushInstructionCache: B$ "FlushInstructionCache", 0]
[Sz_Win32ApiFcn_FlushPalette: B$ "FlushPalette", 0]
[Sz_Win32ApiFcn_FlushViewOfFile: B$ "FlushViewOfFile", 0]
[Sz_Win32ApiFcn_FmtIdToPropStgName: B$ "FmtIdToPropStgName", 0]
[Sz_Win32ApiFcn_FoldStringA: B$ "FoldStringA", 0]
[Sz_Win32ApiFcn_ForceRedraw: B$ "ForceRedraw", 0]
[Sz_Win32ApiFcn_FormatCharDlgProc: B$ "FormatCharDlgProc", 0]
[Sz_Win32ApiFcn_FormatMessageA: B$ "FormatMessageA", 0]
[Sz_Win32ApiFcn_FORWARD_FUNCTION: B$ "FORWARD_FUNCTION", 0]
[Sz_Win32ApiFcn_FPropCompareProp: B$ "FPropCompareProp", 0]
[Sz_Win32ApiFcn_FPropContainsProp: B$ "FPropContainsProp", 0]
[Sz_Win32ApiFcn_FPropExists: B$ "FPropExists", 0]
[Sz_Win32ApiFcn_FrameRect: B$ "FrameRect", 0]
[Sz_Win32ApiFcn_FrameRgn: B$ "FrameRgn", 0]
[Sz_Win32ApiFcn_FreeADsMem: B$ "FreeADsMem", 0]
[Sz_Win32ApiFcn_FreeADsStr: B$ "FreeADsStr", 0]
[Sz_Win32ApiFcn_FreeBSTR: B$ "FreeBSTR", 0]
[Sz_Win32ApiFcn_FreeConsole: B$ "FreeConsole", 0]
[Sz_Win32ApiFcn_FreeDDElParam: B$ "FreeDDElParam", 0]
[Sz_Win32ApiFcn_FreeEnvironmentStringsA: B$ "FreeEnvironmentStringsA", 0]
[Sz_Win32ApiFcn_FreeIconList: B$ "FreeIconList", 0]
[Sz_Win32ApiFcn_FreeLibrary: B$ "FreeLibrary", 0]
[Sz_Win32ApiFcn_FreeLibraryAndExitThread: B$ "FreeLibraryAndExitThread", 0]
[Sz_Win32ApiFcn_FreeMemory: B$ "FreeMemory", 0]
[Sz_Win32ApiFcn_FreePadrlist: B$ "FreePadrlist", 0]
[Sz_Win32ApiFcn_FreePrinterNotifyInfo: B$ "FreePrinterNotifyInfo", 0]
[Sz_Win32ApiFcn_FreePropVariantArray: B$ "FreePropVariantArray", 0]
[Sz_Win32ApiFcn_FreeProws: B$ "FreeProws", 0]
[Sz_Win32ApiFcn_FreeResource: B$ "FreeResource", 0]
[Sz_Win32ApiFcn_FreeSid: B$ "FreeSid", 0]
[Sz_Win32ApiFcn_FreeStringArray: B$ "FreeStringArray", 0]
[Sz_Win32ApiFcn_FreeUrlCacheSpaceA: B$ "FreeUrlCacheSpaceA", 0]
[Sz_Win32ApiFcn_FreeVirtualBuffer: B$ "FreeVirtualBuffer", 0]
[Sz_Win32ApiFcn_FtAdcFt: B$ "FtAdcFt", 0]
[Sz_Win32ApiFcn_FtAddFt: B$ "FtAddFt", 0]
[Sz_Win32ApiFcn_FtDivFtBogus: B$ "FtDivFtBogus", 0]
[Sz_Win32ApiFcn_FtgRegisterIdleRoutine: B$ "FtgRegisterIdleRoutine", 0]
[Sz_Win32ApiFcn_FtMulDw: B$ "FtMulDw", 0]
[Sz_Win32ApiFcn_FtMulDwDw: B$ "FtMulDwDw", 0]
[Sz_Win32ApiFcn_FtNegFt: B$ "FtNegFt", 0]
[Sz_Win32ApiFcn_FtpCreateDirectoryA: B$ "FtpCreateDirectoryA", 0]
[Sz_Win32ApiFcn_FtpDeleteFileA: B$ "FtpDeleteFileA", 0]
[Sz_Win32ApiFcn_FtpFindFirstFileA: B$ "FtpFindFirstFileA", 0]
[Sz_Win32ApiFcn_FtpGetCurrentDirectoryA: B$ "FtpGetCurrentDirectoryA", 0]
[Sz_Win32ApiFcn_FtpGetFileA: B$ "FtpGetFileA", 0]
[Sz_Win32ApiFcn_FtpOpenFileA: B$ "FtpOpenFileA", 0]
[Sz_Win32ApiFcn_FtpPutFileA: B$ "FtpPutFileA", 0]
[Sz_Win32ApiFcn_FtpRemoveDirectoryA: B$ "FtpRemoveDirectoryA", 0]
[Sz_Win32ApiFcn_FtpRenameFileA: B$ "FtpRenameFileA", 0]
[Sz_Win32ApiFcn_FtpSetCurrentDirectoryA: B$ "FtpSetCurrentDirectoryA", 0]
[Sz_Win32ApiFcn_FtSubFt: B$ "FtSubFt", 0]
[Sz_Win32ApiFcn_FwBindFwInterfaceToAdapter: B$ "FwBindFwInterfaceToAdapter", 0]
[Sz_Win32ApiFcn_FwConnectionRequestFailed: B$ "FwConnectionRequestFailed", 0]
[Sz_Win32ApiFcn_FwCreateInterface: B$ "FwCreateInterface", 0]
[Sz_Win32ApiFcn_FwDeleteInterface: B$ "FwDeleteInterface", 0]
[Sz_Win32ApiFcn_FwDisableFwInterface: B$ "FwDisableFwInterface", 0]
[Sz_Win32ApiFcn_FwEnableFwInterface: B$ "FwEnableFwInterface", 0]
[Sz_Win32ApiFcn_FwGetInterface: B$ "FwGetInterface", 0]
[Sz_Win32ApiFcn_FwGetNotificationResult: B$ "FwGetNotificationResult", 0]
[Sz_Win32ApiFcn_FwGetStaticNetbiosNames: B$ "FwGetStaticNetbiosNames", 0]
[Sz_Win32ApiFcn_FwNotifyConnectionRequest: B$ "FwNotifyConnectionRequest", 0]
[Sz_Win32ApiFcn_FwSetInterface: B$ "FwSetInterface", 0]
[Sz_Win32ApiFcn_FwSetStaticNetbiosNames: B$ "FwSetStaticNetbiosNames", 0]
[Sz_Win32ApiFcn_FwStart: B$ "FwStart", 0]
[Sz_Win32ApiFcn_FwStop: B$ "FwStop", 0]
[Sz_Win32ApiFcn_FwUnbindFwInterfaceFromAdapter: B$ "FwUnbindFwInterfaceFromAdapter", 0]
[Sz_Win32ApiFcn_FwUpdateRouteTable: B$ "FwUpdateRouteTable", 0]
[Sz_Win32ApiFcn_GdiComment: B$ "GdiComment", 0]
[Sz_Win32ApiFcn_GdiDeleteSpoolFileHandle: B$ "GdiDeleteSpoolFileHandle", 0]
[Sz_Win32ApiFcn_GdiEndDocEMF: B$ "GdiEndDocEMF", 0]
[Sz_Win32ApiFcn_GdiEndPageEMF: B$ "GdiEndPageEMF", 0]
[Sz_Win32ApiFcn_GdiFlush: B$ "GdiFlush", 0]
[Sz_Win32ApiFcn_GdiGetBatchLimit: B$ "GdiGetBatchLimit", 0]
[Sz_Win32ApiFcn_GdiGetDC: B$ "GdiGetDC", 0]
[Sz_Win32ApiFcn_GdiGetDevmodeForPage: B$ "GdiGetDevmodeForPage", 0]
[Sz_Win32ApiFcn_GdiGetPageCount: B$ "GdiGetPageCount", 0]
[Sz_Win32ApiFcn_GdiGetPageHandle: B$ "GdiGetPageHandle", 0]
[Sz_Win32ApiFcn_GdiGetSpoolFileHandle: B$ "GdiGetSpoolFileHandle", 0]
[Sz_Win32ApiFcn_GdiPlayDCScript: B$ "GdiPlayDCScript", 0]
[Sz_Win32ApiFcn_GdiPlayEMF: B$ "GdiPlayEMF", 0]
[Sz_Win32ApiFcn_GdiPlayJournal: B$ "GdiPlayJournal", 0]
[Sz_Win32ApiFcn_GdiPlayPageEMF: B$ "GdiPlayPageEMF", 0]
[Sz_Win32ApiFcn_GdiPlayPrivatePageEMF: B$ "GdiPlayPrivatePageEMF", 0]
[Sz_Win32ApiFcn_GdiPlayScript: B$ "GdiPlayScript", 0]
[Sz_Win32ApiFcn_gdiPlaySpoolStream: B$ "gdiPlaySpoolStream", 0]
[Sz_Win32ApiFcn_GdiResetDCEMF: B$ "GdiResetDCEMF", 0]
[Sz_Win32ApiFcn_GdiSetBatchLimit: B$ "GdiSetBatchLimit", 0]
[Sz_Win32ApiFcn_GdiStartDocEMF: B$ "GdiStartDocEMF", 0]
[Sz_Win32ApiFcn_GdiStartPageEMF: B$ "GdiStartPageEMF", 0]
[Sz_Win32ApiFcn_GenerateConsoleCtrlEvent: B$ "GenerateConsoleCtrlEvent", 0]
[Sz_Win32ApiFcn_GenerateCopyFilePaths: B$ "GenerateCopyFilePaths", 0]
[Sz_Win32ApiFcn_GetAcceptExSockaddrs: B$ "GetAcceptExSockaddrs", 0]
[Sz_Win32ApiFcn_GetAccessPermissionsForObjectA: B$ "GetAccessPermissionsForObjectA", 0]
[Sz_Win32ApiFcn_GetAce: B$ "GetAce", 0]
[Sz_Win32ApiFcn_GetAclInformation: B$ "GetAclInformation", 0]
[Sz_Win32ApiFcn_GetACP: B$ "GetACP", 0]
[Sz_Win32ApiFcn_GetActiveObject: B$ "GetActiveObject", 0]
[Sz_Win32ApiFcn_GetActiveWindow: B$ "GetActiveWindow", 0]
[Sz_Win32ApiFcn_GetAddressByNameA: B$ "GetAddressByNameA", 0]
[Sz_Win32ApiFcn_GetAlphabetHRC: B$ "GetAlphabetHRC", 0]
[Sz_Win32ApiFcn_GetAlphabetPriorityHRC: B$ "GetAlphabetPriorityHRC", 0]
[Sz_Win32ApiFcn_GetAlternateWordsHRCRESULT: B$ "GetAlternateWordsHRCRESULT", 0]
[Sz_Win32ApiFcn_GetAltMonthNames: B$ "GetAltMonthNames", 0]
[Sz_Win32ApiFcn_GetAltTabInfoA: B$ "GetAltTabInfoA", 0]
[Sz_Win32ApiFcn_GetAncestor: B$ "GetAncestor", 0]
[Sz_Win32ApiFcn_GetArcDirection: B$ "GetArcDirection", 0]
[Sz_Win32ApiFcn_GetAspectRatioFilterEx: B$ "GetAspectRatioFilterEx", 0]
[Sz_Win32ApiFcn_GetAsyncKeyState: B$ "GetAsyncKeyState", 0]
[Sz_Win32ApiFcn_GetAtomNameA: B$ "GetAtomNameA", 0]
[Sz_Win32ApiFcn_GetAttribIMsgOnIStg: B$ "GetAttribIMsgOnIStg", 0]
[Sz_Win32ApiFcn_GetAuditedPermissionsFromAclA: B$ "GetAuditedPermissionsFromAclA", 0]
[Sz_Win32ApiFcn_GetAutoTests: B$ "GetAutoTests", 0]
[Sz_Win32ApiFcn_GetBinaryTypeA: B$ "GetBinaryTypeA", 0]
[Sz_Win32ApiFcn_GetBitCount: B$ "GetBitCount", 0]
[Sz_Win32ApiFcn_GetBitmapBits: B$ "GetBitmapBits", 0]
[Sz_Win32ApiFcn_GetBitmapDimensionEx: B$ "GetBitmapDimensionEx", 0]
[Sz_Win32ApiFcn_GetBitmapFormatSize: B$ "GetBitmapFormatSize", 0]
[Sz_Win32ApiFcn_GetBitmapPalette: B$ "GetBitmapPalette", 0]
[Sz_Win32ApiFcn_GetBitmapSize: B$ "GetBitmapSize", 0]
[Sz_Win32ApiFcn_GetBitmapSubtype: B$ "GetBitmapSubtype", 0]
[Sz_Win32ApiFcn_GetBkColor: B$ "GetBkColor", 0]
[Sz_Win32ApiFcn_GetBkMode: B$ "GetBkMode", 0]
[Sz_Win32ApiFcn_GetBoundsRect: B$ "GetBoundsRect", 0]
[Sz_Win32ApiFcn_GetBoxMappingHRCRESULT: B$ "GetBoxMappingHRCRESULT", 0]
[Sz_Win32ApiFcn_GetBoxResultsHRC: B$ "GetBoxResultsHRC", 0]
[Sz_Win32ApiFcn_GetBrushOrgEx: B$ "GetBrushOrgEx", 0]
[Sz_Win32ApiFcn_GetCapture: B$ "GetCapture", 0]
[Sz_Win32ApiFcn_GetCaretBlinkTime: B$ "GetCaretBlinkTime", 0]
[Sz_Win32ApiFcn_GetCaretPos: B$ "GetCaretPos", 0]
[Sz_Win32ApiFcn_GetCharABCWidthsA: B$ "GetCharABCWidthsA", 0]
[Sz_Win32ApiFcn_GetCharABCWidthsFloatA: B$ "GetCharABCWidthsFloatA", 0]
[Sz_Win32ApiFcn_GetCharABCWidthsI: B$ "GetCharABCWidthsI", 0]
[Sz_Win32ApiFcn_GetCharacterPlacementA: B$ "GetCharacterPlacementA", 0]
[Sz_Win32ApiFcn_GetCharWidth32A: B$ "GetCharWidth32A", 0]
[Sz_Win32ApiFcn_GetCharWidthA: B$ "GetCharWidthA", 0]
[Sz_Win32ApiFcn_GetCharWidthFloatA: B$ "GetCharWidthFloatA", 0]
[Sz_Win32ApiFcn_GetCharWidthI: B$ "GetCharWidthI", 0]
[Sz_Win32ApiFcn_GetClassFile: B$ "GetClassFile", 0]
[Sz_Win32ApiFcn_GetClassFileOrMime: B$ "GetClassFileOrMime", 0]
[Sz_Win32ApiFcn_GetClassInfoA: B$ "GetClassInfoA", 0]
[Sz_Win32ApiFcn_GetClassInfoExA: B$ "GetClassInfoExA", 0]
[Sz_Win32ApiFcn_GetClassLongA: B$ "GetClassLongA", 0]
[Sz_Win32ApiFcn_GetClassNameA: B$ "GetClassNameA", 0]
[Sz_Win32ApiFcn_GetClassURL: B$ "GetClassURL", 0]
[Sz_Win32ApiFcn_GetClassWord: B$ "GetClassWord", 0]
[Sz_Win32ApiFcn_GetClientRect: B$ "GetClientRect", 0]
[Sz_Win32ApiFcn_GetClipboardData: B$ "GetClipboardData", 0]
[Sz_Win32ApiFcn_GetClipboardFormatNameA: B$ "GetClipboardFormatNameA", 0]
[Sz_Win32ApiFcn_GetClipboardOwner: B$ "GetClipboardOwner", 0]
[Sz_Win32ApiFcn_GetClipboardSequenceNumber: B$ "GetClipboardSequenceNumber", 0]
[Sz_Win32ApiFcn_GetClipboardViewer: B$ "GetClipboardViewer", 0]
[Sz_Win32ApiFcn_GetClipBox: B$ "GetClipBox", 0]
[Sz_Win32ApiFcn_GetClipCursor: B$ "GetClipCursor", 0]
[Sz_Win32ApiFcn_GetClipRgn: B$ "GetClipRgn", 0]
[Sz_Win32ApiFcn_GetClusterGroupKey: B$ "GetClusterGroupKey", 0]
[Sz_Win32ApiFcn_GetClusterGroupState: B$ "GetClusterGroupState", 0]
[Sz_Win32ApiFcn_GetClusterInformation: B$ "GetClusterInformation", 0]
[Sz_Win32ApiFcn_GetClusterKey: B$ "GetClusterKey", 0]
[Sz_Win32ApiFcn_GetClusterNetInterface: B$ "GetClusterNetInterface", 0]
[Sz_Win32ApiFcn_GetClusterNetInterfaceKey: B$ "GetClusterNetInterfaceKey", 0]
[Sz_Win32ApiFcn_GetClusterNetInterfaceState: B$ "GetClusterNetInterfaceState", 0]
[Sz_Win32ApiFcn_GetClusterNetworkId: B$ "GetClusterNetworkId", 0]
[Sz_Win32ApiFcn_GetClusterNetworkKey: B$ "GetClusterNetworkKey", 0]
[Sz_Win32ApiFcn_GetClusterNetworkState: B$ "GetClusterNetworkState", 0]
[Sz_Win32ApiFcn_GetClusterNodeId: B$ "GetClusterNodeId", 0]
[Sz_Win32ApiFcn_GetClusterNodeKey: B$ "GetClusterNodeKey", 0]
[Sz_Win32ApiFcn_GetClusterNodeState: B$ "GetClusterNodeState", 0]
[Sz_Win32ApiFcn_GetClusterNotify: B$ "GetClusterNotify", 0]
[Sz_Win32ApiFcn_GetClusterQuorumResource: B$ "GetClusterQuorumResource", 0]
[Sz_Win32ApiFcn_GetClusterResourceKey: B$ "GetClusterResourceKey", 0]
[Sz_Win32ApiFcn_GetClusterResourceNetworkName: B$ "GetClusterResourceNetworkName", 0]
[Sz_Win32ApiFcn_GetClusterResourceState: B$ "GetClusterResourceState", 0]
[Sz_Win32ApiFcn_GetClusterResourceTypeKey: B$ "GetClusterResourceTypeKey", 0]
[Sz_Win32ApiFcn_GetCMMInfo: B$ "GetCMMInfo", 0]
[Sz_Win32ApiFcn_GetColorAdjustment: B$ "GetColorAdjustment", 0]
[Sz_Win32ApiFcn_GetColorDirectoryA: B$ "GetColorDirectoryA", 0]
[Sz_Win32ApiFcn_GetColorProfileElement: B$ "GetColorProfileElement", 0]
[Sz_Win32ApiFcn_GetColorProfileElementTag: B$ "GetColorProfileElementTag", 0]
[Sz_Win32ApiFcn_GetColorProfileFromHandle: B$ "GetColorProfileFromHandle", 0]
[Sz_Win32ApiFcn_GetColorProfileHeader: B$ "GetColorProfileHeader", 0]
[Sz_Win32ApiFcn_GetColorSpace: B$ "GetColorSpace", 0]
[Sz_Win32ApiFcn_GetComboBoxInfo: B$ "GetComboBoxInfo", 0]
[Sz_Win32ApiFcn_GetCommandLineA: B$ "GetCommandLineA", 0]
[Sz_Win32ApiFcn_GetCommConfig: B$ "GetCommConfig", 0]
[Sz_Win32ApiFcn_GetCommMask: B$ "GetCommMask", 0]
[Sz_Win32ApiFcn_GetCommModemStatus: B$ "GetCommModemStatus", 0]
[Sz_Win32ApiFcn_GetCommProperties: B$ "GetCommProperties", 0]
[Sz_Win32ApiFcn_GetCommState: B$ "GetCommState", 0]
[Sz_Win32ApiFcn_GetCommTimeouts: B$ "GetCommTimeouts", 0]
[Sz_Win32ApiFcn_GetCompressedFileSizeA: B$ "GetCompressedFileSizeA", 0]
[Sz_Win32ApiFcn_GetComputerNameA: B$ "GetComputerNameA", 0]
[Sz_Win32ApiFcn_GetConsoleAliasA: B$ "GetConsoleAliasA", 0]
[Sz_Win32ApiFcn_GetConsoleAliasesA: B$ "GetConsoleAliasesA", 0]
[Sz_Win32ApiFcn_GetConsoleAliasesLengthA: B$ "GetConsoleAliasesLengthA", 0]
[Sz_Win32ApiFcn_GetConsoleAliasExesA: B$ "GetConsoleAliasExesA", 0]
[Sz_Win32ApiFcn_GetConsoleAliasExesLengthA: B$ "GetConsoleAliasExesLengthA", 0]
[Sz_Win32ApiFcn_GetConsoleCommandHistoryA: B$ "GetConsoleCommandHistoryA", 0]
[Sz_Win32ApiFcn_GetConsoleCommandHistoryLengthA: B$ "GetConsoleCommandHistoryLengthA", 0]
[Sz_Win32ApiFcn_GetConsoleCP: B$ "GetConsoleCP", 0]
[Sz_Win32ApiFcn_GetConsoleCursorInfo: B$ "GetConsoleCursorInfo", 0]
[Sz_Win32ApiFcn_GetConsoleDisplayMode: B$ "GetConsoleDisplayMode", 0]
[Sz_Win32ApiFcn_GetConsoleFontInfo: B$ "GetConsoleFontInfo", 0]
[Sz_Win32ApiFcn_GetConsoleFontSize: B$ "GetConsoleFontSize", 0]
[Sz_Win32ApiFcn_GetConsoleHardwareState: B$ "GetConsoleHardwareState", 0]
[Sz_Win32ApiFcn_GetConsoleInputExeNameA: B$ "GetConsoleInputExeNameA", 0]
[Sz_Win32ApiFcn_GetConsoleInputWaitHandle: B$ "GetConsoleInputWaitHandle", 0]
[Sz_Win32ApiFcn_GetConsoleKeyboardLayoutNameA: B$ "GetConsoleKeyboardLayoutNameA", 0]
[Sz_Win32ApiFcn_GetConsoleMode: B$ "GetConsoleMode", 0]
[Sz_Win32ApiFcn_GetConsoleOutputCP: B$ "GetConsoleOutputCP", 0]
[Sz_Win32ApiFcn_GetConsoleScreenBufferInfo: B$ "GetConsoleScreenBufferInfo", 0]
[Sz_Win32ApiFcn_GetConsoleTitleA: B$ "GetConsoleTitleA", 0]
[Sz_Win32ApiFcn_GetConsoleWindow: B$ "GetConsoleWindow", 0]
[Sz_Win32ApiFcn_GetConvertStg: B$ "GetConvertStg", 0]
[Sz_Win32ApiFcn_GetCount: B$ "GetCount", 0]
[Sz_Win32ApiFcn_GetCountColorProfileElements: B$ "GetCountColorProfileElements", 0]
[Sz_Win32ApiFcn_GetCPInfo: B$ "GetCPInfo", 0]
[Sz_Win32ApiFcn_GetCPInfoExA: B$ "GetCPInfoExA", 0]
[Sz_Win32ApiFcn_GetCurrencyFormatA: B$ "GetCurrencyFormatA", 0]
[Sz_Win32ApiFcn_GetCurrentConsoleFont: B$ "GetCurrentConsoleFont", 0]
[Sz_Win32ApiFcn_GetCurrentDirectoryA: B$ "GetCurrentDirectoryA", 0]
[Sz_Win32ApiFcn_GetCurrentHwProfileA: B$ "GetCurrentHwProfileA", 0]
[Sz_Win32ApiFcn_GetCurrentObject: B$ "GetCurrentObject", 0]
[Sz_Win32ApiFcn_GetCurrentPositionEx: B$ "GetCurrentPositionEx", 0]
[Sz_Win32ApiFcn_GetCurrentProcess: B$ "GetCurrentProcess", 0]
[Sz_Win32ApiFcn_GetCurrentProcessId: B$ "GetCurrentProcessId", 0]
[Sz_Win32ApiFcn_GetCurrentThread: B$ "GetCurrentThread", 0]
[Sz_Win32ApiFcn_GetCurrentThreadId: B$ "GetCurrentThreadId", 0]
[Sz_Win32ApiFcn_GetCursor: B$ "GetCursor", 0]
[Sz_Win32ApiFcn_GetCursorInfo: B$ "GetCursorInfo", 0]
[Sz_Win32ApiFcn_GetCursorPos: B$ "GetCursorPos", 0]
[Sz_Win32ApiFcn_GetDateFormatA: B$ "GetDateFormatA", 0]
[Sz_Win32ApiFcn_GetDC: B$ "GetDC", 0]
[Sz_Win32ApiFcn_GetDCBrushColor: B$ "GetDCBrushColor", 0]
[Sz_Win32ApiFcn_GetDCEx: B$ "GetDCEx", 0]
[Sz_Win32ApiFcn_GetDCOrgEx: B$ "GetDCOrgEx", 0]
[Sz_Win32ApiFcn_GetDCPenColor: B$ "GetDCPenColor", 0]
[Sz_Win32ApiFcn_GetDefaultCommConfigA: B$ "GetDefaultCommConfigA", 0]
[Sz_Win32ApiFcn_GetDefaultPrinterA: B$ "GetDefaultPrinterA", 0]
[Sz_Win32ApiFcn_GetDesktopWindow: B$ "GetDesktopWindow", 0]
[Sz_Win32ApiFcn_GetDeviceCaps: B$ "GetDeviceCaps", 0]
[Sz_Win32ApiFcn_GetDeviceGammaRamp: B$ "GetDeviceGammaRamp", 0]
[Sz_Win32ApiFcn_GetDevicePowerState: B$ "GetDevicePowerState", 0]
[Sz_Win32ApiFcn_GetDialogBaseUnits: B$ "GetDialogBaseUnits", 0]
[Sz_Win32ApiFcn_GetDIBColorTable: B$ "GetDIBColorTable", 0]
[Sz_Win32ApiFcn_GetDIBits: B$ "GetDIBits", 0]
[Sz_Win32ApiFcn_GetDiskFreeSpaceA: B$ "GetDiskFreeSpaceA", 0]
[Sz_Win32ApiFcn_GetDiskFreeSpaceExA: B$ "GetDiskFreeSpaceExA", 0]
[Sz_Win32ApiFcn_GetDlgCtrlID: B$ "GetDlgCtrlID", 0]
[Sz_Win32ApiFcn_GetDlgItem: B$ "GetDlgItem", 0]
[Sz_Win32ApiFcn_GetDlgItemInt: B$ "GetDlgItemInt", 0]
[Sz_Win32ApiFcn_GetDlgItemTextA: B$ "GetDlgItemTextA", 0]
[Sz_Win32ApiFcn_GetDocumentBitStg: B$ "GetDocumentBitStg", 0]
[Sz_Win32ApiFcn_GetDoubleClickTime: B$ "GetDoubleClickTime", 0]
[Sz_Win32ApiFcn_GetDriverModuleHandle: B$ "GetDriverModuleHandle", 0]
[Sz_Win32ApiFcn_GetDriveTypeA: B$ "GetDriveTypeA", 0]
[Sz_Win32ApiFcn_GetEffectiveClientRect: B$ "GetEffectiveClientRect", 0]
[Sz_Win32ApiFcn_GetEffectiveRightsFromAclA: B$ "GetEffectiveRightsFromAclA", 0]
[Sz_Win32ApiFcn_GetElapsedTime: B$ "GetElapsedTime", 0]
[Sz_Win32ApiFcn_GetEnhMetaFileA: B$ "GetEnhMetaFileA", 0]
[Sz_Win32ApiFcn_GetEnhMetaFileBits: B$ "GetEnhMetaFileBits", 0]
[Sz_Win32ApiFcn_GetEnhMetaFileDescriptionA: B$ "GetEnhMetaFileDescriptionA", 0]
[Sz_Win32ApiFcn_GetEnhMetaFileHeader: B$ "GetEnhMetaFileHeader", 0]
[Sz_Win32ApiFcn_GetEnhMetaFilePaletteEntries: B$ "GetEnhMetaFilePaletteEntries", 0]
[Sz_Win32ApiFcn_GetEnhMetaFilePixelFormat: B$ "GetEnhMetaFilePixelFormat", 0]
[Sz_Win32ApiFcn_GetEnvironmentStringsA: B$ "GetEnvironmentStringsA", 0]
[Sz_Win32ApiFcn_GetEnvironmentVariableA: B$ "GetEnvironmentVariableA", 0]
[Sz_Win32ApiFcn_GetErrorInfo: B$ "GetErrorInfo", 0]
[Sz_Win32ApiFcn_GetExitCodeProcess: B$ "GetExitCodeProcess", 0]
[Sz_Win32ApiFcn_GetExitCodeThread: B$ "GetExitCodeThread", 0]
[Sz_Win32ApiFcn_GetExpandedNameA: B$ "GetExpandedNameA", 0]
[Sz_Win32ApiFcn_GetExplicitEntriesFromAclA: B$ "GetExplicitEntriesFromAclA", 0]
[Sz_Win32ApiFcn_GetFileAttributesA: B$ "GetFileAttributesA", 0]
[Sz_Win32ApiFcn_GetFileAttributesExA: B$ "GetFileAttributesExA", 0]
[Sz_Win32ApiFcn_GetFileInformationByHandle: B$ "GetFileInformationByHandle", 0]
[Sz_Win32ApiFcn_GetFileSecurityA: B$ "GetFileSecurityA", 0]
[Sz_Win32ApiFcn_GetFileSize: B$ "GetFileSize", 0]
[Sz_Win32ApiFcn_GetFileTime: B$ "GetFileTime", 0]
[Sz_Win32ApiFcn_GetFileTitleA: B$ "GetFileTitleA", 0]
[Sz_Win32ApiFcn_GetFileType: B$ "GetFileType", 0]
[Sz_Win32ApiFcn_GetFileVersionInfoA: B$ "GetFileVersionInfoA", 0]
[Sz_Win32ApiFcn_GetFileVersionInfoSizeA: B$ "GetFileVersionInfoSizeA", 0]
[Sz_Win32ApiFcn_GetFilters: B$ "GetFilters", 0]
[Sz_Win32ApiFcn_GetFocus: B$ "GetFocus", 0]
[Sz_Win32ApiFcn_GetFontAssocStatus: B$ "GetFontAssocStatus", 0]
[Sz_Win32ApiFcn_GetFontData: B$ "GetFontData", 0]
[Sz_Win32ApiFcn_GetFontLanguageInfo: B$ "GetFontLanguageInfo", 0]
[Sz_Win32ApiFcn_GetFontUnicodeRanges: B$ "GetFontUnicodeRanges", 0]
[Sz_Win32ApiFcn_GetForegroundWindow: B$ "GetForegroundWindow", 0]
[Sz_Win32ApiFcn_GetFormA: B$ "GetFormA", 0]
[Sz_Win32ApiFcn_GetFullPathNameA: B$ "GetFullPathNameA", 0]
[Sz_Win32ApiFcn_GetGlyphIndicesA: B$ "GetGlyphIndicesA", 0]
[Sz_Win32ApiFcn_GetGlyphOutlineA: B$ "GetGlyphOutlineA", 0]
[Sz_Win32ApiFcn_GetGraphicsMode: B$ "GetGraphicsMode", 0]
[Sz_Win32ApiFcn_GetGuideHRC: B$ "GetGuideHRC", 0]
[Sz_Win32ApiFcn_GetGuiResources: B$ "GetGuiResources", 0]
[Sz_Win32ApiFcn_GetGUIThreadInfo: B$ "GetGUIThreadInfo", 0]
[Sz_Win32ApiFcn_GetHandleInformation: B$ "GetHandleInformation", 0]
[Sz_Win32ApiFcn_GetHGlobalFromILockBytes: B$ "GetHGlobalFromILockBytes", 0]
[Sz_Win32ApiFcn_GetHGlobalFromStream: B$ "GetHGlobalFromStream", 0]
[Sz_Win32ApiFcn_GetHookInterface: B$ "GetHookInterface", 0]
[Sz_Win32ApiFcn_gethostbyaddr: B$ "gethostbyaddr", 0]
[Sz_Win32ApiFcn_gethostbyname: B$ "gethostbyname", 0]
[Sz_Win32ApiFcn_gethostname: B$ "gethostname", 0]
[Sz_Win32ApiFcn_GetHotspotsHRCRESULT: B$ "GetHotspotsHRCRESULT", 0]
[Sz_Win32ApiFcn_GetHRECFromHRC: B$ "GetHRECFromHRC", 0]
[Sz_Win32ApiFcn_GetICMProfileA: B$ "GetICMProfileA", 0]
[Sz_Win32ApiFcn_GetIconInfo: B$ "GetIconInfo", 0]
[Sz_Win32ApiFcn_GetImageConfigInformation: B$ "GetImageConfigInformation", 0]
[Sz_Win32ApiFcn_GetImageUnusedHeaderBytes: B$ "GetImageUnusedHeaderBytes", 0]
[Sz_Win32ApiFcn_GetIniNameUsage: B$ "GetIniNameUsage", 0]
[Sz_Win32ApiFcn_GetInksetInterval: B$ "GetInksetInterval", 0]
[Sz_Win32ApiFcn_GetInksetIntervalCount: B$ "GetInksetIntervalCount", 0]
[Sz_Win32ApiFcn_GetInputDesktop: B$ "GetInputDesktop", 0]
[Sz_Win32ApiFcn_GetInputState: B$ "GetInputState", 0]
[Sz_Win32ApiFcn_GetInterface: B$ "GetInterface", 0]
[Sz_Win32ApiFcn_GetInternationalHRC: B$ "GetInternationalHRC", 0]
[Sz_Win32ApiFcn_GetJobA: B$ "GetJobA", 0]
[Sz_Win32ApiFcn_GetKBCodePage: B$ "GetKBCodePage", 0]
[Sz_Win32ApiFcn_GetKernelObjectSecurity: B$ "GetKernelObjectSecurity", 0]
[Sz_Win32ApiFcn_GetKerningPairsA: B$ "GetKerningPairsA", 0]
[Sz_Win32ApiFcn_GetKeyboardLayout: B$ "GetKeyboardLayout", 0]
[Sz_Win32ApiFcn_GetKeyboardLayoutList: B$ "GetKeyboardLayoutList", 0]
[Sz_Win32ApiFcn_GetKeyboardLayoutNameA: B$ "GetKeyboardLayoutNameA", 0]
[Sz_Win32ApiFcn_GetKeyboardState: B$ "GetKeyboardState", 0]
[Sz_Win32ApiFcn_GetKeyboardType: B$ "GetKeyboardType", 0]
[Sz_Win32ApiFcn_GetKeyNameTextA: B$ "GetKeyNameTextA", 0]
[Sz_Win32ApiFcn_GetKeyState: B$ "GetKeyState", 0]
[Sz_Win32ApiFcn_GetLargestConsoleWindowSize: B$ "GetLargestConsoleWindowSize", 0]
[Sz_Win32ApiFcn_GetLastActivePopup: B$ "GetLastActivePopup", 0]
[Sz_Win32ApiFcn_GetLastError: B$ "GetLastError", 0]
[Sz_Win32ApiFcn_GetLastInputInfo: B$ "GetLastInputInfo", 0]
[Sz_Win32ApiFcn_GetLengthSid: B$ "GetLengthSid", 0]
[Sz_Win32ApiFcn_GetListBoxInfo: B$ "GetListBoxInfo", 0]
[Sz_Win32ApiFcn_GetLocaleInfoA: B$ "GetLocaleInfoA", 0]
[Sz_Win32ApiFcn_GetLocalTime: B$ "GetLocalTime", 0]
[Sz_Win32ApiFcn_GetLogColorSpaceA: B$ "GetLogColorSpaceA", 0]
[Sz_Win32ApiFcn_GetLogFile: B$ "GetLogFile", 0]
[Sz_Win32ApiFcn_GetLogicalDrives: B$ "GetLogicalDrives", 0]
[Sz_Win32ApiFcn_GetLogicalDriveStringsA: B$ "GetLogicalDriveStringsA", 0]
[Sz_Win32ApiFcn_GetLongPathNameA: B$ "GetLongPathNameA", 0]
[Sz_Win32ApiFcn_GetMailslotInfo: B$ "GetMailslotInfo", 0]
[Sz_Win32ApiFcn_GetMapMode: B$ "GetMapMode", 0]
[Sz_Win32ApiFcn_GetMaxResultsHRC: B$ "GetMaxResultsHRC", 0]
[Sz_Win32ApiFcn_GetMenu: B$ "GetMenu", 0]
[Sz_Win32ApiFcn_GetMenuBarInfo: B$ "GetMenuBarInfo", 0]
[Sz_Win32ApiFcn_GetMenuCheckMarkDimensions: B$ "GetMenuCheckMarkDimensions", 0]
[Sz_Win32ApiFcn_GetMenuContextHelpId: B$ "GetMenuContextHelpId", 0]
[Sz_Win32ApiFcn_GetMenuDefaultItem: B$ "GetMenuDefaultItem", 0]
[Sz_Win32ApiFcn_GetMenuInfo: B$ "GetMenuInfo", 0]
[Sz_Win32ApiFcn_GetMenuItemCount: B$ "GetMenuItemCount", 0]
[Sz_Win32ApiFcn_GetMenuItemID: B$ "GetMenuItemID", 0]
[Sz_Win32ApiFcn_GetMenuItemInfoA: B$ "GetMenuItemInfoA", 0]
[Sz_Win32ApiFcn_GetMenuItemRect: B$ "GetMenuItemRect", 0]
[Sz_Win32ApiFcn_GetMenuPosFromID: B$ "GetMenuPosFromID", 0]
[Sz_Win32ApiFcn_GetMenuState: B$ "GetMenuState", 0]
[Sz_Win32ApiFcn_GetMenuStringA: B$ "GetMenuStringA", 0]
[Sz_Win32ApiFcn_GetMessageA: B$ "GetMessageA", 0]
[Sz_Win32ApiFcn_GetMessageExtraInfo: B$ "GetMessageExtraInfo", 0]
[Sz_Win32ApiFcn_GetMessagePos: B$ "GetMessagePos", 0]
[Sz_Win32ApiFcn_GetMessageTime: B$ "GetMessageTime", 0]
[Sz_Win32ApiFcn_GetMetaFileA: B$ "GetMetaFileA", 0]
[Sz_Win32ApiFcn_GetMetaFileBitsEx: B$ "GetMetaFileBitsEx", 0]
[Sz_Win32ApiFcn_GetMetaRgn: B$ "GetMetaRgn", 0]
[Sz_Win32ApiFcn_GetMiterLimit: B$ "GetMiterLimit", 0]
[Sz_Win32ApiFcn_GetModuleFileNameA: B$ "GetModuleFileNameA", 0]
[Sz_Win32ApiFcn_GetModuleHandleA: B$ "GetModuleHandleA", 0]
[Sz_Win32ApiFcn_GetMonitorInfoA: B$ "GetMonitorInfoA", 0]
[Sz_Win32ApiFcn_GetMouseMovePoints: B$ "GetMouseMovePoints", 0]
[Sz_Win32ApiFcn_getmsg: B$ "getmsg", 0]
[Sz_Win32ApiFcn_GetMultipleTrusteeA: B$ "GetMultipleTrusteeA", 0]
[Sz_Win32ApiFcn_GetMultipleTrusteeOperationA: B$ "GetMultipleTrusteeOperationA", 0]
[Sz_Win32ApiFcn_GetNameByTypeA: B$ "GetNameByTypeA", 0]
[Sz_Win32ApiFcn_GetNamedPipeHandleStateA: B$ "GetNamedPipeHandleStateA", 0]
[Sz_Win32ApiFcn_GetNamedPipeInfo: B$ "GetNamedPipeInfo", 0]
[Sz_Win32ApiFcn_GetNamedSecurityInfoA: B$ "GetNamedSecurityInfoA", 0]
[Sz_Win32ApiFcn_GetNamedSecurityInfoExA: B$ "GetNamedSecurityInfoExA", 0]
[Sz_Win32ApiFcn_GetNearestColor: B$ "GetNearestColor", 0]
[Sz_Win32ApiFcn_GetNearestPaletteIndex: B$ "GetNearestPaletteIndex", 0]
[Sz_Win32ApiFcn_getnetbyname: B$ "getnetbyname", 0]
[Sz_Win32ApiFcn_GetNewInfName: B$ "GetNewInfName", 0]
[Sz_Win32ApiFcn_GetNextDlgGroupItem: B$ "GetNextDlgGroupItem", 0]
[Sz_Win32ApiFcn_GetNextDlgTabItem: B$ "GetNextDlgTabItem", 0]
[Sz_Win32ApiFcn_GetNextVDMCommand: B$ "GetNextVDMCommand", 0]
[Sz_Win32ApiFcn_GetNtmsMediaPoolNameA: B$ "GetNtmsMediaPoolNameA", 0]
[Sz_Win32ApiFcn_GetNtmsObjectAttributeA: B$ "GetNtmsObjectAttributeA", 0]
[Sz_Win32ApiFcn_GetNtmsObjectInformationA: B$ "GetNtmsObjectInformationA", 0]
[Sz_Win32ApiFcn_GetNtmsObjectSecurity: B$ "GetNtmsObjectSecurity", 0]
[Sz_Win32ApiFcn_GetNumberFormatA: B$ "GetNumberFormatA", 0]
[Sz_Win32ApiFcn_GetNumberOfConsoleFonts: B$ "GetNumberOfConsoleFonts", 0]
[Sz_Win32ApiFcn_GetNumberOfConsoleInputEvents: B$ "GetNumberOfConsoleInputEvents", 0]
[Sz_Win32ApiFcn_GetNumberOfConsoleMouseButtons: B$ "GetNumberOfConsoleMouseButtons", 0]
[Sz_Win32ApiFcn_GetNumberOfEventLogRecords: B$ "GetNumberOfEventLogRecords", 0]
[Sz_Win32ApiFcn_GetObjectA: B$ "GetObjectA", 0]
[Sz_Win32ApiFcn_GetObjectType: B$ "GetObjectType", 0]
[Sz_Win32ApiFcn_GetOEMCP: B$ "GetOEMCP", 0]
[Sz_Win32ApiFcn_GetOldestEventLogRecord: B$ "GetOldestEventLogRecord", 0]
[Sz_Win32ApiFcn_GetOpenCardNameA: B$ "GetOpenCardNameA", 0]
[Sz_Win32ApiFcn_GetOpenClipboardWindow: B$ "GetOpenClipboardWindow", 0]
[Sz_Win32ApiFcn_GetOpenFileNameA: B$ "GetOpenFileNameA", 0]
[Sz_Win32ApiFcn_GetOpenFileNamePreviewA: B$ "GetOpenFileNamePreviewA", 0]
[Sz_Win32ApiFcn_GetOutlineTextMetricsA: B$ "GetOutlineTextMetricsA", 0]
[Sz_Win32ApiFcn_GetOverlappedAccessResults: B$ "GetOverlappedAccessResults", 0]
[Sz_Win32ApiFcn_GetOverlappedResult: B$ "GetOverlappedResult", 0]
[Sz_Win32ApiFcn_GetPaletteEntries: B$ "GetPaletteEntries", 0]
[Sz_Win32ApiFcn_GetParent: B$ "GetParent", 0]
[Sz_Win32ApiFcn_GetPath: B$ "GetPath", 0]
[Sz_Win32ApiFcn_getpeername: B$ "getpeername", 0]
[Sz_Win32ApiFcn_GetPenAppFlags: B$ "GetPenAppFlags", 0]
[Sz_Win32ApiFcn_GetPenAsyncState: B$ "GetPenAsyncState", 0]
[Sz_Win32ApiFcn_GetPenDataAttributes: B$ "GetPenDataAttributes", 0]
[Sz_Win32ApiFcn_GetPenDataInfo: B$ "GetPenDataInfo", 0]
[Sz_Win32ApiFcn_GetPenInput: B$ "GetPenInput", 0]
[Sz_Win32ApiFcn_GetPenMiscInfo: B$ "GetPenMiscInfo", 0]
[Sz_Win32ApiFcn_GetPixel: B$ "GetPixel", 0]
[Sz_Win32ApiFcn_GetPixelFormat: B$ "GetPixelFormat", 0]
[Sz_Win32ApiFcn_GetPointsFromPenData: B$ "GetPointsFromPenData", 0]
[Sz_Win32ApiFcn_GetPolyFillMode: B$ "GetPolyFillMode", 0]
[Sz_Win32ApiFcn_GetPrinterA: B$ "GetPrinterA", 0]
[Sz_Win32ApiFcn_GetPrinterDataA: B$ "GetPrinterDataA", 0]
[Sz_Win32ApiFcn_GetPrinterDataExA: B$ "GetPrinterDataExA", 0]
[Sz_Win32ApiFcn_GetPrinterDriverA: B$ "GetPrinterDriverA", 0]
[Sz_Win32ApiFcn_GetPrinterDriverDirectoryA: B$ "GetPrinterDriverDirectoryA", 0]
[Sz_Win32ApiFcn_GetPrinterHTMLViewA: B$ "GetPrinterHTMLViewA", 0]
[Sz_Win32ApiFcn_GetPrinterWebInformation: B$ "GetPrinterWebInformation", 0]
[Sz_Win32ApiFcn_GetPrintProcessorDirectoryA: B$ "GetPrintProcessorDirectoryA", 0]
[Sz_Win32ApiFcn_GetPriorityClass: B$ "GetPriorityClass", 0]
[Sz_Win32ApiFcn_GetPriorityClipboardFormat: B$ "GetPriorityClipboardFormat", 0]
[Sz_Win32ApiFcn_GetPrivateObjectSecurity: B$ "GetPrivateObjectSecurity", 0]
[Sz_Win32ApiFcn_GetPrivateProfileIntA: B$ "GetPrivateProfileIntA", 0]
[Sz_Win32ApiFcn_GetPrivateProfileSectionA: B$ "GetPrivateProfileSectionA", 0]
[Sz_Win32ApiFcn_GetPrivateProfileSectionNamesA: B$ "GetPrivateProfileSectionNamesA", 0]
[Sz_Win32ApiFcn_GetPrivateProfileStringA: B$ "GetPrivateProfileStringA", 0]
[Sz_Win32ApiFcn_GetPrivateProfileStructA: B$ "GetPrivateProfileStructA", 0]
[Sz_Win32ApiFcn_GetProcAddress: B$ "GetProcAddress", 0]
[Sz_Win32ApiFcn_GetProcessAffinityMask: B$ "GetProcessAffinityMask", 0]
[Sz_Win32ApiFcn_GetProcessHeap: B$ "GetProcessHeap", 0]
[Sz_Win32ApiFcn_GetProcessHeaps: B$ "GetProcessHeaps", 0]
[Sz_Win32ApiFcn_GetProcessPriorityBoost: B$ "GetProcessPriorityBoost", 0]
[Sz_Win32ApiFcn_GetProcessShutdownParameters: B$ "GetProcessShutdownParameters", 0]
[Sz_Win32ApiFcn_GetProcessTimes: B$ "GetProcessTimes", 0]
[Sz_Win32ApiFcn_GetProcessVersion: B$ "GetProcessVersion", 0]
[Sz_Win32ApiFcn_GetProcessWindowStation: B$ "GetProcessWindowStation", 0]
[Sz_Win32ApiFcn_GetProcessWorkingSetSize: B$ "GetProcessWorkingSetSize", 0]
[Sz_Win32ApiFcn_GetProfileIntA: B$ "GetProfileIntA", 0]
[Sz_Win32ApiFcn_GetProfileSectionA: B$ "GetProfileSectionA", 0]
[Sz_Win32ApiFcn_GetProfileStringA: B$ "GetProfileStringA", 0]
[Sz_Win32ApiFcn_GetPropA: B$ "GetPropA", 0]
[Sz_Win32ApiFcn_getprotobyname: B$ "getprotobyname", 0]
[Sz_Win32ApiFcn_getprotobynumber: B$ "getprotobynumber", 0]
[Sz_Win32ApiFcn_GetPS2ColorRenderingDictionary: B$ "GetPS2ColorRenderingDictionary", 0]
[Sz_Win32ApiFcn_GetPS2ColorRenderingIntent: B$ "GetPS2ColorRenderingIntent", 0]
[Sz_Win32ApiFcn_GetPS2ColorSpaceArray: B$ "GetPS2ColorSpaceArray", 0]
[Sz_Win32ApiFcn_GetQueuedCompletionStatus: B$ "GetQueuedCompletionStatus", 0]
[Sz_Win32ApiFcn_GetQueueStatus: B$ "GetQueueStatus", 0]
[Sz_Win32ApiFcn_GetRandomRgn: B$ "GetRandomRgn", 0]
[Sz_Win32ApiFcn_GetRasDialOutProtocols: B$ "GetRasDialOutProtocols", 0]
[Sz_Win32ApiFcn_GetRasterizerCaps: B$ "GetRasterizerCaps", 0]
[Sz_Win32ApiFcn_GetRCString: B$ "GetRCString", 0]
[Sz_Win32ApiFcn_GetRecordInfoFromGuids: B$ "GetRecordInfoFromGuids", 0]
[Sz_Win32ApiFcn_GetRecordInfoFromTypeInfo: B$ "GetRecordInfoFromTypeInfo", 0]
[Sz_Win32ApiFcn_GetRegionData: B$ "GetRegionData", 0]
[Sz_Win32ApiFcn_GetRegistrySysColors: B$ "GetRegistrySysColors", 0]
[Sz_Win32ApiFcn_GetRelAbs: B$ "GetRelAbs", 0]
[Sz_Win32ApiFcn_GetResultsHRC: B$ "GetResultsHRC", 0]
[Sz_Win32ApiFcn_GetRgnBox: B$ "GetRgnBox", 0]
[Sz_Win32ApiFcn_GetRoleTextA: B$ "GetRoleTextA", 0]
[Sz_Win32ApiFcn_GetROP2: B$ "GetROP2", 0]
[Sz_Win32ApiFcn_GetRunningObjectTable: B$ "GetRunningObjectTable", 0]
[Sz_Win32ApiFcn_GetSaveFileNameA: B$ "GetSaveFileNameA", 0]
[Sz_Win32ApiFcn_GetSaveFileNamePreviewA: B$ "GetSaveFileNamePreviewA", 0]
[Sz_Win32ApiFcn_GetScrollBarInfo: B$ "GetScrollBarInfo", 0]
[Sz_Win32ApiFcn_GetScrollInfo: B$ "GetScrollInfo", 0]
[Sz_Win32ApiFcn_GetScrollPos: B$ "GetScrollPos", 0]
[Sz_Win32ApiFcn_GetScrollRange: B$ "GetScrollRange", 0]
[Sz_Win32ApiFcn_GetSecurityDescriptorControl: B$ "GetSecurityDescriptorControl", 0]
[Sz_Win32ApiFcn_GetSecurityDescriptorDacl: B$ "GetSecurityDescriptorDacl", 0]
[Sz_Win32ApiFcn_GetSecurityDescriptorGroup: B$ "GetSecurityDescriptorGroup", 0]
[Sz_Win32ApiFcn_GetSecurityDescriptorLength: B$ "GetSecurityDescriptorLength", 0]
[Sz_Win32ApiFcn_GetSecurityDescriptorOwner: B$ "GetSecurityDescriptorOwner", 0]
[Sz_Win32ApiFcn_GetSecurityDescriptorSacl: B$ "GetSecurityDescriptorSacl", 0]
[Sz_Win32ApiFcn_GetSecurityInfo: B$ "GetSecurityInfo", 0]
[Sz_Win32ApiFcn_GetSecurityInfoExA: B$ "GetSecurityInfoExA", 0]
[Sz_Win32ApiFcn_getservbyname: B$ "getservbyname", 0]
[Sz_Win32ApiFcn_getservbyport: B$ "getservbyport", 0]
[Sz_Win32ApiFcn_GetServiceA: B$ "GetServiceA", 0]
[Sz_Win32ApiFcn_GetServiceDisplayNameA: B$ "GetServiceDisplayNameA", 0]
[Sz_Win32ApiFcn_GetServiceKeyNameA: B$ "GetServiceKeyNameA", 0]
[Sz_Win32ApiFcn_GetSetFileTimestamp: B$ "GetSetFileTimestamp", 0]
[Sz_Win32ApiFcn_GetSetLastRunInfo: B$ "GetSetLastRunInfo", 0]
[Sz_Win32ApiFcn_GetShellWindow: B$ "GetShellWindow", 0]
[Sz_Win32ApiFcn_GetShortPathNameA: B$ "GetShortPathNameA", 0]
[Sz_Win32ApiFcn_GetSidIdentifierAuthority: B$ "GetSidIdentifierAuthority", 0]
[Sz_Win32ApiFcn_GetSidLengthRequired: B$ "GetSidLengthRequired", 0]
[Sz_Win32ApiFcn_GetSidSubAuthority: B$ "GetSidSubAuthority", 0]
[Sz_Win32ApiFcn_GetSidSubAuthorityCount: B$ "GetSidSubAuthorityCount", 0]
[Sz_Win32ApiFcn_getsockname: B$ "getsockname", 0]
[Sz_Win32ApiFcn_getsockopt: B$ "getsockopt", 0]
[Sz_Win32ApiFcn_GetSoftwareUpdateInfo: B$ "GetSoftwareUpdateInfo", 0]
[Sz_Win32ApiFcn_GetStandardColorSpaceProfileA: B$ "GetStandardColorSpaceProfileA", 0]
[Sz_Win32ApiFcn_GetStartupInfoA: B$ "GetStartupInfoA", 0]
[Sz_Win32ApiFcn_GetStateTextA: B$ "GetStateTextA", 0]
[Sz_Win32ApiFcn_GetStdHandle: B$ "GetStdHandle", 0]
[Sz_Win32ApiFcn_GetStockObject: B$ "GetStockObject", 0]
[Sz_Win32ApiFcn_GetStretchBltMode: B$ "GetStretchBltMode", 0]
[Sz_Win32ApiFcn_GetStringTypeA: B$ "GetStringTypeA", 0]
[Sz_Win32ApiFcn_GetStringTypeExA: B$ "GetStringTypeExA", 0]
[Sz_Win32ApiFcn_GetStrokeAttributes: B$ "GetStrokeAttributes", 0]
[Sz_Win32ApiFcn_GetStrokeTableAttributes: B$ "GetStrokeTableAttributes", 0]
[Sz_Win32ApiFcn_GetSubMenu: B$ "GetSubMenu", 0]
[Sz_Win32ApiFcn_GetSubtypeName: B$ "GetSubtypeName", 0]
[Sz_Win32ApiFcn_GetSurfaceFromDC: B$ "GetSurfaceFromDC", 0]
[Sz_Win32ApiFcn_GetSymbolCountHRCRESULT: B$ "GetSymbolCountHRCRESULT", 0]
[Sz_Win32ApiFcn_GetSymbolsHRCRESULT: B$ "GetSymbolsHRCRESULT", 0]
[Sz_Win32ApiFcn_GetSysColor: B$ "GetSysColor", 0]
[Sz_Win32ApiFcn_GetSysColorBrush: B$ "GetSysColorBrush", 0]
[Sz_Win32ApiFcn_GetSystemDefaultLangID: B$ "GetSystemDefaultLangID", 0]
[Sz_Win32ApiFcn_GetSystemDefaultLCID: B$ "GetSystemDefaultLCID", 0]
[Sz_Win32ApiFcn_GetSystemDirectoryA: B$ "GetSystemDirectoryA", 0]
[Sz_Win32ApiFcn_GetSystemInfo: B$ "GetSystemInfo", 0]
[Sz_Win32ApiFcn_GetSystemMenu: B$ "GetSystemMenu", 0]
[Sz_Win32ApiFcn_GetSystemMetrics: B$ "GetSystemMetrics", 0]
[Sz_Win32ApiFcn_GetSystemPaletteEntries: B$ "GetSystemPaletteEntries", 0]
[Sz_Win32ApiFcn_GetSystemPaletteUse: B$ "GetSystemPaletteUse", 0]
[Sz_Win32ApiFcn_GetSystemPowerStatus: B$ "GetSystemPowerStatus", 0]
[Sz_Win32ApiFcn_GetSystemTime: B$ "GetSystemTime", 0]
[Sz_Win32ApiFcn_GetSystemTimeAdjustment: B$ "GetSystemTimeAdjustment", 0]
[Sz_Win32ApiFcn_GetSystemTimeAsFileTime: B$ "GetSystemTimeAsFileTime", 0]
[Sz_Win32ApiFcn_GetTabbedTextExtentA: B$ "GetTabbedTextExtentA", 0]
[Sz_Win32ApiFcn_GetTapeParameters: B$ "GetTapeParameters", 0]
[Sz_Win32ApiFcn_GetTapePosition: B$ "GetTapePosition", 0]
[Sz_Win32ApiFcn_GetTapeStatus: B$ "GetTapeStatus", 0]
[Sz_Win32ApiFcn_GetTempFileNameA: B$ "GetTempFileNameA", 0]
[Sz_Win32ApiFcn_GetTempPathA: B$ "GetTempPathA", 0]
[Sz_Win32ApiFcn_GetTestCases: B$ "GetTestCases", 0]
[Sz_Win32ApiFcn_GetTestGroups: B$ "GetTestGroups", 0]
[Sz_Win32ApiFcn_GetTextAlign: B$ "GetTextAlign", 0]
[Sz_Win32ApiFcn_GetTextCharacterExtra: B$ "GetTextCharacterExtra", 0]
[Sz_Win32ApiFcn_GetTextCharset: B$ "GetTextCharset", 0]
[Sz_Win32ApiFcn_GetTextCharsetInfo: B$ "GetTextCharsetInfo", 0]
[Sz_Win32ApiFcn_GetTextColor: B$ "GetTextColor", 0]
[Sz_Win32ApiFcn_GetTextExtentExPointA: B$ "GetTextExtentExPointA", 0]
[Sz_Win32ApiFcn_GetTextExtentExPointI: B$ "GetTextExtentExPointI", 0]
[Sz_Win32ApiFcn_GetTextExtentPoint32A: B$ "GetTextExtentPoint32A", 0]
[Sz_Win32ApiFcn_GetTextExtentPointA: B$ "GetTextExtentPointA", 0]
[Sz_Win32ApiFcn_GetTextExtentPointI: B$ "GetTextExtentPointI", 0]
[Sz_Win32ApiFcn_GetTextFaceA: B$ "GetTextFaceA", 0]
[Sz_Win32ApiFcn_GetTextMetricsA: B$ "GetTextMetricsA", 0]
[Sz_Win32ApiFcn_GetTheFunctionPtr: B$ "GetTheFunctionPtr", 0]
[Sz_Win32ApiFcn_GetThreadContext: B$ "GetThreadContext", 0]
[Sz_Win32ApiFcn_GetThreadDesktop: B$ "GetThreadDesktop", 0]
[Sz_Win32ApiFcn_GetThreadLocale: B$ "GetThreadLocale", 0]
[Sz_Win32ApiFcn_GetThreadPriority: B$ "GetThreadPriority", 0]
[Sz_Win32ApiFcn_GetThreadPriorityBoost: B$ "GetThreadPriorityBoost", 0]
[Sz_Win32ApiFcn_GetThreadSelectorEntry: B$ "GetThreadSelectorEntry", 0]
[Sz_Win32ApiFcn_GetThreadTimes: B$ "GetThreadTimes", 0]
[Sz_Win32ApiFcn_GetTickCount: B$ "GetTickCount", 0]
[Sz_Win32ApiFcn_GetTimeFormatA: B$ "GetTimeFormatA", 0]
[Sz_Win32ApiFcn_GetTimestampForLoadedLibrary: B$ "GetTimestampForLoadedLibrary", 0]
[Sz_Win32ApiFcn_GetTimeZoneInformation: B$ "GetTimeZoneInformation", 0]
[Sz_Win32ApiFcn_GetTitleBarInfo: B$ "GetTitleBarInfo", 0]
[Sz_Win32ApiFcn_GetTnefStreamCodepage: B$ "GetTnefStreamCodepage", 0]
[Sz_Win32ApiFcn_GetTokenInformation: B$ "GetTokenInformation", 0]
[Sz_Win32ApiFcn_GetTopWindow: B$ "GetTopWindow", 0]
[Sz_Win32ApiFcn_GetTrueColorType: B$ "GetTrueColorType", 0]
[Sz_Win32ApiFcn_GetTrusteeNameA: B$ "GetTrusteeNameA", 0]
[Sz_Win32ApiFcn_GetTrusteeTypeA: B$ "GetTrusteeTypeA", 0]
[Sz_Win32ApiFcn_GetTypeByNameA: B$ "GetTypeByNameA", 0]
[Sz_Win32ApiFcn_GetUpdateRect: B$ "GetUpdateRect", 0]
[Sz_Win32ApiFcn_GetUpdateRgn: B$ "GetUpdateRgn", 0]
[Sz_Win32ApiFcn_GetUrlCacheConfigInfoA: B$ "GetUrlCacheConfigInfoA", 0]
[Sz_Win32ApiFcn_GetUrlCacheEntryInfoA: B$ "GetUrlCacheEntryInfoA", 0]
[Sz_Win32ApiFcn_GetUrlCacheEntryInfoExA: B$ "GetUrlCacheEntryInfoExA", 0]
[Sz_Win32ApiFcn_GetUrlCacheHeaderData: B$ "GetUrlCacheHeaderData", 0]
[Sz_Win32ApiFcn_GetUserDefaultLangID: B$ "GetUserDefaultLangID", 0]
[Sz_Win32ApiFcn_GetUserDefaultLCID: B$ "GetUserDefaultLCID", 0]
[Sz_Win32ApiFcn_GetUserNameA: B$ "GetUserNameA", 0]
[Sz_Win32ApiFcn_GetUserObjectInformationA: B$ "GetUserObjectInformationA", 0]
[Sz_Win32ApiFcn_GetUserObjectSecurity: B$ "GetUserObjectSecurity", 0]
[Sz_Win32ApiFcn_GetVDMCurrentDirectories: B$ "GetVDMCurrentDirectories", 0]
[Sz_Win32ApiFcn_GetVersion: B$ "GetVersion", 0]
[Sz_Win32ApiFcn_GetVersionExA: B$ "GetVersionExA", 0]
[Sz_Win32ApiFcn_GetVersionInfoFromImage: B$ "GetVersionInfoFromImage", 0]
[Sz_Win32ApiFcn_GetVersionPenWin: B$ "GetVersionPenWin", 0]
[Sz_Win32ApiFcn_GetViewportExtEx: B$ "GetViewportExtEx", 0]
[Sz_Win32ApiFcn_GetViewportOrgEx: B$ "GetViewportOrgEx", 0]
[Sz_Win32ApiFcn_GetVolumeInformationA: B$ "GetVolumeInformationA", 0]
[Sz_Win32ApiFcn_GetWindow: B$ "GetWindow", 0]
[Sz_Win32ApiFcn_GetWindowContextHelpId: B$ "GetWindowContextHelpId", 0]
[Sz_Win32ApiFcn_GetWindowDC: B$ "GetWindowDC", 0]
[Sz_Win32ApiFcn_GetWindowExtEx: B$ "GetWindowExtEx", 0]
[Sz_Win32ApiFcn_GetWindowInfo: B$ "GetWindowInfo", 0]
[Sz_Win32ApiFcn_GetWindowLongA: B$ "GetWindowLongA", 0]
[Sz_Win32ApiFcn_GetWindowModuleFileNameA: B$ "GetWindowModuleFileNameA", 0]
[Sz_Win32ApiFcn_GetWindowOrgEx: B$ "GetWindowOrgEx", 0]
[Sz_Win32ApiFcn_GetWindowPlacement: B$ "GetWindowPlacement", 0]
[Sz_Win32ApiFcn_GetWindowRect: B$ "GetWindowRect", 0]
[Sz_Win32ApiFcn_GetWindowRgn: B$ "GetWindowRgn", 0]
[Sz_Win32ApiFcn_GetWindowsDirectoryA: B$ "GetWindowsDirectoryA", 0]
[Sz_Win32ApiFcn_GetWindowTextA: B$ "GetWindowTextA", 0]
[Sz_Win32ApiFcn_GetWindowTextLengthA: B$ "GetWindowTextLengthA", 0]
[Sz_Win32ApiFcn_GetWindowThreadProcessId: B$ "GetWindowThreadProcessId", 0]
[Sz_Win32ApiFcn_GetWindowWord: B$ "GetWindowWord", 0]
[Sz_Win32ApiFcn_GetWinMetaFileBits: B$ "GetWinMetaFileBits", 0]
[Sz_Win32ApiFcn_GetWordlistCoercionHRC: B$ "GetWordlistCoercionHRC", 0]
[Sz_Win32ApiFcn_GetWordlistHRC: B$ "GetWordlistHRC", 0]
[Sz_Win32ApiFcn_GetWorldTransform: B$ "GetWorldTransform", 0]
[Sz_Win32ApiFcn_glAccum: B$ "glAccum", 0]
[Sz_Win32ApiFcn_glAlphaFunc: B$ "glAlphaFunc", 0]
[Sz_Win32ApiFcn_glAreTexturesResident: B$ "glAreTexturesResident", 0]
[Sz_Win32ApiFcn_glArrayElement: B$ "glArrayElement", 0]
[Sz_Win32ApiFcn_glBegin: B$ "glBegin", 0]
[Sz_Win32ApiFcn_glBindTexture: B$ "glBindTexture", 0]
[Sz_Win32ApiFcn_glBitmap: B$ "glBitmap", 0]
[Sz_Win32ApiFcn_glBlendFunc: B$ "glBlendFunc", 0]
[Sz_Win32ApiFcn_glCallList: B$ "glCallList", 0]
[Sz_Win32ApiFcn_glCallLists: B$ "glCallLists", 0]
[Sz_Win32ApiFcn_glClear: B$ "glClear", 0]
[Sz_Win32ApiFcn_glClearAccum: B$ "glClearAccum", 0]
[Sz_Win32ApiFcn_glClearColor: B$ "glClearColor", 0]
[Sz_Win32ApiFcn_glClearDepth: B$ "glClearDepth", 0]
[Sz_Win32ApiFcn_glClearIndex: B$ "glClearIndex", 0]
[Sz_Win32ApiFcn_glClearStencil: B$ "glClearStencil", 0]
[Sz_Win32ApiFcn_glClipPlane: B$ "glClipPlane", 0]
[Sz_Win32ApiFcn_glColor3b: B$ "glColor3b", 0]
[Sz_Win32ApiFcn_glColor3bv: B$ "glColor3bv", 0]
[Sz_Win32ApiFcn_glColor3d: B$ "glColor3d", 0]
[Sz_Win32ApiFcn_glColor3dv: B$ "glColor3dv", 0]
[Sz_Win32ApiFcn_glColor3f: B$ "glColor3f", 0]
[Sz_Win32ApiFcn_glColor3fv: B$ "glColor3fv", 0]
[Sz_Win32ApiFcn_glColor3i: B$ "glColor3i", 0]
[Sz_Win32ApiFcn_glColor3iv: B$ "glColor3iv", 0]
[Sz_Win32ApiFcn_glColor3s: B$ "glColor3s", 0]
[Sz_Win32ApiFcn_glColor3sv: B$ "glColor3sv", 0]
[Sz_Win32ApiFcn_glColor3ub: B$ "glColor3ub", 0]
[Sz_Win32ApiFcn_glColor3ubv: B$ "glColor3ubv", 0]
[Sz_Win32ApiFcn_glColor3ui: B$ "glColor3ui", 0]
[Sz_Win32ApiFcn_glColor3uiv: B$ "glColor3uiv", 0]
[Sz_Win32ApiFcn_glColor3us: B$ "glColor3us", 0]
[Sz_Win32ApiFcn_glColor3usv: B$ "glColor3usv", 0]
[Sz_Win32ApiFcn_glColor4b: B$ "glColor4b", 0]
[Sz_Win32ApiFcn_glColor4bv: B$ "glColor4bv", 0]
[Sz_Win32ApiFcn_glColor4d: B$ "glColor4d", 0]
[Sz_Win32ApiFcn_glColor4dv: B$ "glColor4dv", 0]
[Sz_Win32ApiFcn_glColor4f: B$ "glColor4f", 0]
[Sz_Win32ApiFcn_glColor4fv: B$ "glColor4fv", 0]
[Sz_Win32ApiFcn_glColor4i: B$ "glColor4i", 0]
[Sz_Win32ApiFcn_glColor4iv: B$ "glColor4iv", 0]
[Sz_Win32ApiFcn_glColor4s: B$ "glColor4s", 0]
[Sz_Win32ApiFcn_glColor4sv: B$ "glColor4sv", 0]
[Sz_Win32ApiFcn_glColor4ub: B$ "glColor4ub", 0]
[Sz_Win32ApiFcn_glColor4ubv: B$ "glColor4ubv", 0]
[Sz_Win32ApiFcn_glColor4ui: B$ "glColor4ui", 0]
[Sz_Win32ApiFcn_glColor4uiv: B$ "glColor4uiv", 0]
[Sz_Win32ApiFcn_glColor4us: B$ "glColor4us", 0]
[Sz_Win32ApiFcn_glColor4usv: B$ "glColor4usv", 0]
[Sz_Win32ApiFcn_glColorMask: B$ "glColorMask", 0]
[Sz_Win32ApiFcn_glColorMaterial: B$ "glColorMaterial", 0]
[Sz_Win32ApiFcn_glColorPointer: B$ "glColorPointer", 0]
[Sz_Win32ApiFcn_glCopyPixels: B$ "glCopyPixels", 0]
[Sz_Win32ApiFcn_glCopyTexImage1D: B$ "glCopyTexImage1D", 0]
[Sz_Win32ApiFcn_glCopyTexImage2D: B$ "glCopyTexImage2D", 0]
[Sz_Win32ApiFcn_glCopyTexSubImage1D: B$ "glCopyTexSubImage1D", 0]
[Sz_Win32ApiFcn_glCopyTexSubImage2D: B$ "glCopyTexSubImage2D", 0]
[Sz_Win32ApiFcn_glCullFace: B$ "glCullFace", 0]
[Sz_Win32ApiFcn_glDebugEntry: B$ "glDebugEntry", 0]
[Sz_Win32ApiFcn_glDeleteLists: B$ "glDeleteLists", 0]
[Sz_Win32ApiFcn_glDeleteTextures: B$ "glDeleteTextures", 0]
[Sz_Win32ApiFcn_glDepthFunc: B$ "glDepthFunc", 0]
[Sz_Win32ApiFcn_glDepthMask: B$ "glDepthMask", 0]
[Sz_Win32ApiFcn_glDepthRange: B$ "glDepthRange", 0]
[Sz_Win32ApiFcn_glDisable: B$ "glDisable", 0]
[Sz_Win32ApiFcn_glDisableClientState: B$ "glDisableClientState", 0]
[Sz_Win32ApiFcn_glDrawArrays: B$ "glDrawArrays", 0]
[Sz_Win32ApiFcn_glDrawBuffer: B$ "glDrawBuffer", 0]
[Sz_Win32ApiFcn_glDrawElements: B$ "glDrawElements", 0]
[Sz_Win32ApiFcn_glDrawPixels: B$ "glDrawPixels", 0]
[Sz_Win32ApiFcn_glEdgeFlag: B$ "glEdgeFlag", 0]
[Sz_Win32ApiFcn_glEdgeFlagPointer: B$ "glEdgeFlagPointer", 0]
[Sz_Win32ApiFcn_glEdgeFlagv: B$ "glEdgeFlagv", 0]
[Sz_Win32ApiFcn_glEnable: B$ "glEnable", 0]
[Sz_Win32ApiFcn_glEnableClientState: B$ "glEnableClientState", 0]
[Sz_Win32ApiFcn_glEnd: B$ "glEnd", 0]
[Sz_Win32ApiFcn_glEndList: B$ "glEndList", 0]
[Sz_Win32ApiFcn_glEvalCoord1d: B$ "glEvalCoord1d", 0]
[Sz_Win32ApiFcn_glEvalCoord1dv: B$ "glEvalCoord1dv", 0]
[Sz_Win32ApiFcn_glEvalCoord1f: B$ "glEvalCoord1f", 0]
[Sz_Win32ApiFcn_glEvalCoord1fv: B$ "glEvalCoord1fv", 0]
[Sz_Win32ApiFcn_glEvalCoord2d: B$ "glEvalCoord2d", 0]
[Sz_Win32ApiFcn_glEvalCoord2dv: B$ "glEvalCoord2dv", 0]
[Sz_Win32ApiFcn_glEvalCoord2f: B$ "glEvalCoord2f", 0]
[Sz_Win32ApiFcn_glEvalCoord2fv: B$ "glEvalCoord2fv", 0]
[Sz_Win32ApiFcn_glEvalMesh1: B$ "glEvalMesh1", 0]
[Sz_Win32ApiFcn_glEvalMesh2: B$ "glEvalMesh2", 0]
[Sz_Win32ApiFcn_glEvalPoint1: B$ "glEvalPoint1", 0]
[Sz_Win32ApiFcn_glEvalPoint2: B$ "glEvalPoint2", 0]
[Sz_Win32ApiFcn_glFeedbackBuffer: B$ "glFeedbackBuffer", 0]
[Sz_Win32ApiFcn_glFinish: B$ "glFinish", 0]
[Sz_Win32ApiFcn_glFlush: B$ "glFlush", 0]
[Sz_Win32ApiFcn_glFogf: B$ "glFogf", 0]
[Sz_Win32ApiFcn_glFogfv: B$ "glFogfv", 0]
[Sz_Win32ApiFcn_glFogi: B$ "glFogi", 0]
[Sz_Win32ApiFcn_glFogiv: B$ "glFogiv", 0]
[Sz_Win32ApiFcn_glFrontFace: B$ "glFrontFace", 0]
[Sz_Win32ApiFcn_glFrustum: B$ "glFrustum", 0]
[Sz_Win32ApiFcn_glGenLists: B$ "glGenLists", 0]
[Sz_Win32ApiFcn_glGenTextures: B$ "glGenTextures", 0]
[Sz_Win32ApiFcn_glGetBooleanv: B$ "glGetBooleanv", 0]
[Sz_Win32ApiFcn_glGetClipPlane: B$ "glGetClipPlane", 0]
[Sz_Win32ApiFcn_glGetDoublev: B$ "glGetDoublev", 0]
[Sz_Win32ApiFcn_glGetError: B$ "glGetError", 0]
[Sz_Win32ApiFcn_glGetFloatv: B$ "glGetFloatv", 0]
[Sz_Win32ApiFcn_glGetIntegerv: B$ "glGetIntegerv", 0]
[Sz_Win32ApiFcn_glGetLightfv: B$ "glGetLightfv", 0]
[Sz_Win32ApiFcn_glGetLightiv: B$ "glGetLightiv", 0]
[Sz_Win32ApiFcn_glGetMapdv: B$ "glGetMapdv", 0]
[Sz_Win32ApiFcn_glGetMapfv: B$ "glGetMapfv", 0]
[Sz_Win32ApiFcn_glGetMapiv: B$ "glGetMapiv", 0]
[Sz_Win32ApiFcn_glGetMaterialfv: B$ "glGetMaterialfv", 0]
[Sz_Win32ApiFcn_glGetMaterialiv: B$ "glGetMaterialiv", 0]
[Sz_Win32ApiFcn_glGetPixelMapfv: B$ "glGetPixelMapfv", 0]
[Sz_Win32ApiFcn_glGetPixelMapuiv: B$ "glGetPixelMapuiv", 0]
[Sz_Win32ApiFcn_glGetPixelMapusv: B$ "glGetPixelMapusv", 0]
[Sz_Win32ApiFcn_glGetPointerv: B$ "glGetPointerv", 0]
[Sz_Win32ApiFcn_glGetPolygonStipple: B$ "glGetPolygonStipple", 0]
[Sz_Win32ApiFcn_glGetString: B$ "glGetString", 0]
[Sz_Win32ApiFcn_glGetTexEnvfv: B$ "glGetTexEnvfv", 0]
[Sz_Win32ApiFcn_glGetTexEnviv: B$ "glGetTexEnviv", 0]
[Sz_Win32ApiFcn_glGetTexGendv: B$ "glGetTexGendv", 0]
[Sz_Win32ApiFcn_glGetTexGenfv: B$ "glGetTexGenfv", 0]
[Sz_Win32ApiFcn_glGetTexGeniv: B$ "glGetTexGeniv", 0]
[Sz_Win32ApiFcn_glGetTexImage: B$ "glGetTexImage", 0]
[Sz_Win32ApiFcn_glGetTexLevelParameterfv: B$ "glGetTexLevelParameterfv", 0]
[Sz_Win32ApiFcn_glGetTexLevelParameteriv: B$ "glGetTexLevelParameteriv", 0]
[Sz_Win32ApiFcn_glGetTexParameterfv: B$ "glGetTexParameterfv", 0]
[Sz_Win32ApiFcn_glGetTexParameteriv: B$ "glGetTexParameteriv", 0]
[Sz_Win32ApiFcn_glHint: B$ "glHint", 0]
[Sz_Win32ApiFcn_glIndexd: B$ "glIndexd", 0]
[Sz_Win32ApiFcn_glIndexdv: B$ "glIndexdv", 0]
[Sz_Win32ApiFcn_glIndexf: B$ "glIndexf", 0]
[Sz_Win32ApiFcn_glIndexfv: B$ "glIndexfv", 0]
[Sz_Win32ApiFcn_glIndexi: B$ "glIndexi", 0]
[Sz_Win32ApiFcn_glIndexiv: B$ "glIndexiv", 0]
[Sz_Win32ApiFcn_glIndexMask: B$ "glIndexMask", 0]
[Sz_Win32ApiFcn_glIndexPointer: B$ "glIndexPointer", 0]
[Sz_Win32ApiFcn_glIndexs: B$ "glIndexs", 0]
[Sz_Win32ApiFcn_glIndexsv: B$ "glIndexsv", 0]
[Sz_Win32ApiFcn_glIndexub: B$ "glIndexub", 0]
[Sz_Win32ApiFcn_glIndexubv: B$ "glIndexubv", 0]
[Sz_Win32ApiFcn_glInitNames: B$ "glInitNames", 0]
[Sz_Win32ApiFcn_glInterleavedArrays: B$ "glInterleavedArrays", 0]
[Sz_Win32ApiFcn_glIsEnabled: B$ "glIsEnabled", 0]
[Sz_Win32ApiFcn_glIsList: B$ "glIsList", 0]
[Sz_Win32ApiFcn_glIsTexture: B$ "glIsTexture", 0]
[Sz_Win32ApiFcn_glLightf: B$ "glLightf", 0]
[Sz_Win32ApiFcn_glLightfv: B$ "glLightfv", 0]
[Sz_Win32ApiFcn_glLighti: B$ "glLighti", 0]
[Sz_Win32ApiFcn_glLightiv: B$ "glLightiv", 0]
[Sz_Win32ApiFcn_glLightModelf: B$ "glLightModelf", 0]
[Sz_Win32ApiFcn_glLightModelfv: B$ "glLightModelfv", 0]
[Sz_Win32ApiFcn_glLightModeli: B$ "glLightModeli", 0]
[Sz_Win32ApiFcn_glLightModeliv: B$ "glLightModeliv", 0]
[Sz_Win32ApiFcn_glLineStipple: B$ "glLineStipple", 0]
[Sz_Win32ApiFcn_glLineWidth: B$ "glLineWidth", 0]
[Sz_Win32ApiFcn_glListBase: B$ "glListBase", 0]
[Sz_Win32ApiFcn_glLoadIdentity: B$ "glLoadIdentity", 0]
[Sz_Win32ApiFcn_glLoadMatrixd: B$ "glLoadMatrixd", 0]
[Sz_Win32ApiFcn_glLoadMatrixf: B$ "glLoadMatrixf", 0]
[Sz_Win32ApiFcn_glLoadName: B$ "glLoadName", 0]
[Sz_Win32ApiFcn_glLogicOp: B$ "glLogicOp", 0]
[Sz_Win32ApiFcn_glMap1d: B$ "glMap1d", 0]
[Sz_Win32ApiFcn_glMap1f: B$ "glMap1f", 0]
[Sz_Win32ApiFcn_glMap2d: B$ "glMap2d", 0]
[Sz_Win32ApiFcn_glMap2f: B$ "glMap2f", 0]
[Sz_Win32ApiFcn_glMapGrid1d: B$ "glMapGrid1d", 0]
[Sz_Win32ApiFcn_glMapGrid1f: B$ "glMapGrid1f", 0]
[Sz_Win32ApiFcn_glMapGrid2d: B$ "glMapGrid2d", 0]
[Sz_Win32ApiFcn_glMapGrid2f: B$ "glMapGrid2f", 0]
[Sz_Win32ApiFcn_glMaterialf: B$ "glMaterialf", 0]
[Sz_Win32ApiFcn_glMaterialfv: B$ "glMaterialfv", 0]
[Sz_Win32ApiFcn_glMateriali: B$ "glMateriali", 0]
[Sz_Win32ApiFcn_glMaterialiv: B$ "glMaterialiv", 0]
[Sz_Win32ApiFcn_glMatrixMode: B$ "glMatrixMode", 0]
[Sz_Win32ApiFcn_GlmfBeginGlsBlock: B$ "GlmfBeginGlsBlock", 0]
[Sz_Win32ApiFcn_GlmfCloseMetaFile: B$ "GlmfCloseMetaFile", 0]
[Sz_Win32ApiFcn_GlmfEndGlsBlock: B$ "GlmfEndGlsBlock", 0]
[Sz_Win32ApiFcn_GlmfEndPlayback: B$ "GlmfEndPlayback", 0]
[Sz_Win32ApiFcn_GlmfInitPlayback: B$ "GlmfInitPlayback", 0]
[Sz_Win32ApiFcn_GlmfPlayGlsRecord: B$ "GlmfPlayGlsRecord", 0]
[Sz_Win32ApiFcn_glMultMatrixd: B$ "glMultMatrixd", 0]
[Sz_Win32ApiFcn_glMultMatrixf: B$ "glMultMatrixf", 0]
[Sz_Win32ApiFcn_glNewList: B$ "glNewList", 0]
[Sz_Win32ApiFcn_glNormal3b: B$ "glNormal3b", 0]
[Sz_Win32ApiFcn_glNormal3bv: B$ "glNormal3bv", 0]
[Sz_Win32ApiFcn_glNormal3d: B$ "glNormal3d", 0]
[Sz_Win32ApiFcn_glNormal3dv: B$ "glNormal3dv", 0]
[Sz_Win32ApiFcn_glNormal3f: B$ "glNormal3f", 0]
[Sz_Win32ApiFcn_glNormal3fv: B$ "glNormal3fv", 0]
[Sz_Win32ApiFcn_glNormal3i: B$ "glNormal3i", 0]
[Sz_Win32ApiFcn_glNormal3iv: B$ "glNormal3iv", 0]
[Sz_Win32ApiFcn_glNormal3s: B$ "glNormal3s", 0]
[Sz_Win32ApiFcn_glNormal3sv: B$ "glNormal3sv", 0]
[Sz_Win32ApiFcn_glNormalPointer: B$ "glNormalPointer", 0]
[Sz_Win32ApiFcn_GlobalAddAtomA: B$ "GlobalAddAtomA", 0]
[Sz_Win32ApiFcn_GlobalAlloc: B$ "GlobalAlloc", 0]
[Sz_Win32ApiFcn_GlobalCompact: B$ "GlobalCompact", 0]
[Sz_Win32ApiFcn_GlobalDeleteAtom: B$ "GlobalDeleteAtom", 0]
[Sz_Win32ApiFcn_GlobalFindAtomA: B$ "GlobalFindAtomA", 0]
[Sz_Win32ApiFcn_GlobalFix: B$ "GlobalFix", 0]
[Sz_Win32ApiFcn_GlobalFlags: B$ "GlobalFlags", 0]
[Sz_Win32ApiFcn_GlobalFree: B$ "GlobalFree", 0]
[Sz_Win32ApiFcn_GlobalGetAtomNameA: B$ "GlobalGetAtomNameA", 0]
[Sz_Win32ApiFcn_GlobalHandle: B$ "GlobalHandle", 0]
[Sz_Win32ApiFcn_GlobalLock: B$ "GlobalLock", 0]
[Sz_Win32ApiFcn_GlobalMemoryStatus: B$ "GlobalMemoryStatus", 0]
[Sz_Win32ApiFcn_GlobalMemoryStatusVlm: B$ "GlobalMemoryStatusVlm", 0]
[Sz_Win32ApiFcn_GlobalMutexClear: B$ "GlobalMutexClear", 0]
[Sz_Win32ApiFcn_GlobalMutexRequest: B$ "GlobalMutexRequest", 0]
[Sz_Win32ApiFcn_GlobalReAlloc: B$ "GlobalReAlloc", 0]
[Sz_Win32ApiFcn_GlobalSize: B$ "GlobalSize", 0]
[Sz_Win32ApiFcn_GlobalUnfix: B$ "GlobalUnfix", 0]
[Sz_Win32ApiFcn_GlobalUnlock: B$ "GlobalUnlock", 0]
[Sz_Win32ApiFcn_GlobalUnWire: B$ "GlobalUnWire", 0]
[Sz_Win32ApiFcn_GlobalWire: B$ "GlobalWire", 0]
[Sz_Win32ApiFcn_glOrtho: B$ "glOrtho", 0]
[Sz_Win32ApiFcn_glPassThrough: B$ "glPassThrough", 0]
[Sz_Win32ApiFcn_glPixelMapfv: B$ "glPixelMapfv", 0]
[Sz_Win32ApiFcn_glPixelMapuiv: B$ "glPixelMapuiv", 0]
[Sz_Win32ApiFcn_glPixelMapusv: B$ "glPixelMapusv", 0]
[Sz_Win32ApiFcn_glPixelStoref: B$ "glPixelStoref", 0]
[Sz_Win32ApiFcn_glPixelStorei: B$ "glPixelStorei", 0]
[Sz_Win32ApiFcn_glPixelTransferf: B$ "glPixelTransferf", 0]
[Sz_Win32ApiFcn_glPixelTransferi: B$ "glPixelTransferi", 0]
[Sz_Win32ApiFcn_glPixelZoom: B$ "glPixelZoom", 0]
[Sz_Win32ApiFcn_glPointSize: B$ "glPointSize", 0]
[Sz_Win32ApiFcn_glPolygonMode: B$ "glPolygonMode", 0]
[Sz_Win32ApiFcn_glPolygonOffset: B$ "glPolygonOffset", 0]
[Sz_Win32ApiFcn_glPolygonStipple: B$ "glPolygonStipple", 0]
[Sz_Win32ApiFcn_glPopAttrib: B$ "glPopAttrib", 0]
[Sz_Win32ApiFcn_glPopClientAttrib: B$ "glPopClientAttrib", 0]
[Sz_Win32ApiFcn_glPopMatrix: B$ "glPopMatrix", 0]
[Sz_Win32ApiFcn_glPopName: B$ "glPopName", 0]
[Sz_Win32ApiFcn_glPrioritizeTextures: B$ "glPrioritizeTextures", 0]
[Sz_Win32ApiFcn_glPushAttrib: B$ "glPushAttrib", 0]
[Sz_Win32ApiFcn_glPushClientAttrib: B$ "glPushClientAttrib", 0]
[Sz_Win32ApiFcn_glPushMatrix: B$ "glPushMatrix", 0]
[Sz_Win32ApiFcn_glPushName: B$ "glPushName", 0]
[Sz_Win32ApiFcn_glRasterPos2d: B$ "glRasterPos2d", 0]
[Sz_Win32ApiFcn_glRasterPos2dv: B$ "glRasterPos2dv", 0]
[Sz_Win32ApiFcn_glRasterPos2f: B$ "glRasterPos2f", 0]
[Sz_Win32ApiFcn_glRasterPos2fv: B$ "glRasterPos2fv", 0]
[Sz_Win32ApiFcn_glRasterPos2i: B$ "glRasterPos2i", 0]
[Sz_Win32ApiFcn_glRasterPos2iv: B$ "glRasterPos2iv", 0]
[Sz_Win32ApiFcn_glRasterPos2s: B$ "glRasterPos2s", 0]
[Sz_Win32ApiFcn_glRasterPos2sv: B$ "glRasterPos2sv", 0]
[Sz_Win32ApiFcn_glRasterPos3d: B$ "glRasterPos3d", 0]
[Sz_Win32ApiFcn_glRasterPos3dv: B$ "glRasterPos3dv", 0]
[Sz_Win32ApiFcn_glRasterPos3f: B$ "glRasterPos3f", 0]
[Sz_Win32ApiFcn_glRasterPos3fv: B$ "glRasterPos3fv", 0]
[Sz_Win32ApiFcn_glRasterPos3i: B$ "glRasterPos3i", 0]
[Sz_Win32ApiFcn_glRasterPos3iv: B$ "glRasterPos3iv", 0]
[Sz_Win32ApiFcn_glRasterPos3s: B$ "glRasterPos3s", 0]
[Sz_Win32ApiFcn_glRasterPos3sv: B$ "glRasterPos3sv", 0]
[Sz_Win32ApiFcn_glRasterPos4d: B$ "glRasterPos4d", 0]
[Sz_Win32ApiFcn_glRasterPos4dv: B$ "glRasterPos4dv", 0]
[Sz_Win32ApiFcn_glRasterPos4f: B$ "glRasterPos4f", 0]
[Sz_Win32ApiFcn_glRasterPos4fv: B$ "glRasterPos4fv", 0]
[Sz_Win32ApiFcn_glRasterPos4i: B$ "glRasterPos4i", 0]
[Sz_Win32ApiFcn_glRasterPos4iv: B$ "glRasterPos4iv", 0]
[Sz_Win32ApiFcn_glRasterPos4s: B$ "glRasterPos4s", 0]
[Sz_Win32ApiFcn_glRasterPos4sv: B$ "glRasterPos4sv", 0]
[Sz_Win32ApiFcn_glReadBuffer: B$ "glReadBuffer", 0]
[Sz_Win32ApiFcn_glReadPixels: B$ "glReadPixels", 0]
[Sz_Win32ApiFcn_glRectd: B$ "glRectd", 0]
[Sz_Win32ApiFcn_glRectdv: B$ "glRectdv", 0]
[Sz_Win32ApiFcn_glRectf: B$ "glRectf", 0]
[Sz_Win32ApiFcn_glRectfv: B$ "glRectfv", 0]
[Sz_Win32ApiFcn_glRecti: B$ "glRecti", 0]
[Sz_Win32ApiFcn_glRectiv: B$ "glRectiv", 0]
[Sz_Win32ApiFcn_glRects: B$ "glRects", 0]
[Sz_Win32ApiFcn_glRectsv: B$ "glRectsv", 0]
[Sz_Win32ApiFcn_glRenderMode: B$ "glRenderMode", 0]
[Sz_Win32ApiFcn_glRotated: B$ "glRotated", 0]
[Sz_Win32ApiFcn_glRotatef: B$ "glRotatef", 0]
[Sz_Win32ApiFcn_glScaled: B$ "glScaled", 0]
[Sz_Win32ApiFcn_glScalef: B$ "glScalef", 0]
[Sz_Win32ApiFcn_glScissor: B$ "glScissor", 0]
[Sz_Win32ApiFcn_glSelectBuffer: B$ "glSelectBuffer", 0]
[Sz_Win32ApiFcn_glShadeModel: B$ "glShadeModel", 0]
[Sz_Win32ApiFcn_glStencilFunc: B$ "glStencilFunc", 0]
[Sz_Win32ApiFcn_glStencilMask: B$ "glStencilMask", 0]
[Sz_Win32ApiFcn_glStencilOp: B$ "glStencilOp", 0]
[Sz_Win32ApiFcn_glTexCoord1d: B$ "glTexCoord1d", 0]
[Sz_Win32ApiFcn_glTexCoord1dv: B$ "glTexCoord1dv", 0]
[Sz_Win32ApiFcn_glTexCoord1f: B$ "glTexCoord1f", 0]
[Sz_Win32ApiFcn_glTexCoord1fv: B$ "glTexCoord1fv", 0]
[Sz_Win32ApiFcn_glTexCoord1i: B$ "glTexCoord1i", 0]
[Sz_Win32ApiFcn_glTexCoord1iv: B$ "glTexCoord1iv", 0]
[Sz_Win32ApiFcn_glTexCoord1s: B$ "glTexCoord1s", 0]
[Sz_Win32ApiFcn_glTexCoord1sv: B$ "glTexCoord1sv", 0]
[Sz_Win32ApiFcn_glTexCoord2d: B$ "glTexCoord2d", 0]
[Sz_Win32ApiFcn_glTexCoord2dv: B$ "glTexCoord2dv", 0]
[Sz_Win32ApiFcn_glTexCoord2f: B$ "glTexCoord2f", 0]
[Sz_Win32ApiFcn_glTexCoord2fv: B$ "glTexCoord2fv", 0]
[Sz_Win32ApiFcn_glTexCoord2i: B$ "glTexCoord2i", 0]
[Sz_Win32ApiFcn_glTexCoord2iv: B$ "glTexCoord2iv", 0]
[Sz_Win32ApiFcn_glTexCoord2s: B$ "glTexCoord2s", 0]
[Sz_Win32ApiFcn_glTexCoord2sv: B$ "glTexCoord2sv", 0]
[Sz_Win32ApiFcn_glTexCoord3d: B$ "glTexCoord3d", 0]
[Sz_Win32ApiFcn_glTexCoord3dv: B$ "glTexCoord3dv", 0]
[Sz_Win32ApiFcn_glTexCoord3f: B$ "glTexCoord3f", 0]
[Sz_Win32ApiFcn_glTexCoord3fv: B$ "glTexCoord3fv", 0]
[Sz_Win32ApiFcn_glTexCoord3i: B$ "glTexCoord3i", 0]
[Sz_Win32ApiFcn_glTexCoord3iv: B$ "glTexCoord3iv", 0]
[Sz_Win32ApiFcn_glTexCoord3s: B$ "glTexCoord3s", 0]
[Sz_Win32ApiFcn_glTexCoord3sv: B$ "glTexCoord3sv", 0]
[Sz_Win32ApiFcn_glTexCoord4d: B$ "glTexCoord4d", 0]
[Sz_Win32ApiFcn_glTexCoord4dv: B$ "glTexCoord4dv", 0]
[Sz_Win32ApiFcn_glTexCoord4f: B$ "glTexCoord4f", 0]
[Sz_Win32ApiFcn_glTexCoord4fv: B$ "glTexCoord4fv", 0]
[Sz_Win32ApiFcn_glTexCoord4i: B$ "glTexCoord4i", 0]
[Sz_Win32ApiFcn_glTexCoord4iv: B$ "glTexCoord4iv", 0]
[Sz_Win32ApiFcn_glTexCoord4s: B$ "glTexCoord4s", 0]
[Sz_Win32ApiFcn_glTexCoord4sv: B$ "glTexCoord4sv", 0]
[Sz_Win32ApiFcn_glTexCoordPointer: B$ "glTexCoordPointer", 0]
[Sz_Win32ApiFcn_glTexEnvf: B$ "glTexEnvf", 0]
[Sz_Win32ApiFcn_glTexEnvfv: B$ "glTexEnvfv", 0]
[Sz_Win32ApiFcn_glTexEnvi: B$ "glTexEnvi", 0]
[Sz_Win32ApiFcn_glTexEnviv: B$ "glTexEnviv", 0]
[Sz_Win32ApiFcn_glTexGend: B$ "glTexGend", 0]
[Sz_Win32ApiFcn_glTexGendv: B$ "glTexGendv", 0]
[Sz_Win32ApiFcn_glTexGenf: B$ "glTexGenf", 0]
[Sz_Win32ApiFcn_glTexGenfv: B$ "glTexGenfv", 0]
[Sz_Win32ApiFcn_glTexGeni: B$ "glTexGeni", 0]
[Sz_Win32ApiFcn_glTexGeniv: B$ "glTexGeniv", 0]
[Sz_Win32ApiFcn_glTexImage1D: B$ "glTexImage1D", 0]
[Sz_Win32ApiFcn_glTexImage2D: B$ "glTexImage2D", 0]
[Sz_Win32ApiFcn_glTexParameterf: B$ "glTexParameterf", 0]
[Sz_Win32ApiFcn_glTexParameterfv: B$ "glTexParameterfv", 0]
[Sz_Win32ApiFcn_glTexParameteri: B$ "glTexParameteri", 0]
[Sz_Win32ApiFcn_glTexParameteriv: B$ "glTexParameteriv", 0]
[Sz_Win32ApiFcn_glTexSubImage1D: B$ "glTexSubImage1D", 0]
[Sz_Win32ApiFcn_glTexSubImage2D: B$ "glTexSubImage2D", 0]
[Sz_Win32ApiFcn_glTranslated: B$ "glTranslated", 0]
[Sz_Win32ApiFcn_glTranslatef: B$ "glTranslatef", 0]
[Sz_Win32ApiFcn_gluBeginCurve: B$ "gluBeginCurve", 0]
[Sz_Win32ApiFcn_gluBeginPolygon: B$ "gluBeginPolygon", 0]
[Sz_Win32ApiFcn_gluBeginSurface: B$ "gluBeginSurface", 0]
[Sz_Win32ApiFcn_gluBeginTrim: B$ "gluBeginTrim", 0]
[Sz_Win32ApiFcn_gluBuild1DMipmaps: B$ "gluBuild1DMipmaps", 0]
[Sz_Win32ApiFcn_gluBuild2DMipmaps: B$ "gluBuild2DMipmaps", 0]
[Sz_Win32ApiFcn_gluCylinder: B$ "gluCylinder", 0]
[Sz_Win32ApiFcn_gluDeleteNurbsRenderer: B$ "gluDeleteNurbsRenderer", 0]
[Sz_Win32ApiFcn_gluDeleteQuadric: B$ "gluDeleteQuadric", 0]
[Sz_Win32ApiFcn_gluDeleteTess: B$ "gluDeleteTess", 0]
[Sz_Win32ApiFcn_gluDisk: B$ "gluDisk", 0]
[Sz_Win32ApiFcn_gluEndCurve: B$ "gluEndCurve", 0]
[Sz_Win32ApiFcn_gluEndPolygon: B$ "gluEndPolygon", 0]
[Sz_Win32ApiFcn_gluEndSurface: B$ "gluEndSurface", 0]
[Sz_Win32ApiFcn_gluEndTrim: B$ "gluEndTrim", 0]
[Sz_Win32ApiFcn_gluErrorString: B$ "gluErrorString", 0]
[Sz_Win32ApiFcn_gluErrorUnicodeStringEXT: B$ "gluErrorUnicodeStringEXT", 0]
[Sz_Win32ApiFcn_gluGetNurbsProperty: B$ "gluGetNurbsProperty", 0]
[Sz_Win32ApiFcn_gluGetString: B$ "gluGetString", 0]
[Sz_Win32ApiFcn_gluGetTessProperty: B$ "gluGetTessProperty", 0]
[Sz_Win32ApiFcn_gluLoadSamplingMatrices: B$ "gluLoadSamplingMatrices", 0]
[Sz_Win32ApiFcn_gluLookAt: B$ "gluLookAt", 0]
[Sz_Win32ApiFcn_gluNewNurbsRenderer: B$ "gluNewNurbsRenderer", 0]
[Sz_Win32ApiFcn_gluNewQuadric: B$ "gluNewQuadric", 0]
[Sz_Win32ApiFcn_gluNewTess: B$ "gluNewTess", 0]
[Sz_Win32ApiFcn_gluNextContour: B$ "gluNextContour", 0]
[Sz_Win32ApiFcn_gluNurbsCallback: B$ "gluNurbsCallback", 0]
[Sz_Win32ApiFcn_gluNurbsCurve: B$ "gluNurbsCurve", 0]
[Sz_Win32ApiFcn_gluNurbsProperty: B$ "gluNurbsProperty", 0]
[Sz_Win32ApiFcn_gluNurbsSurface: B$ "gluNurbsSurface", 0]
[Sz_Win32ApiFcn_gluOrtho2D: B$ "gluOrtho2D", 0]
[Sz_Win32ApiFcn_gluPartialDisk: B$ "gluPartialDisk", 0]
[Sz_Win32ApiFcn_gluPerspective: B$ "gluPerspective", 0]
[Sz_Win32ApiFcn_gluPickMatrix: B$ "gluPickMatrix", 0]
[Sz_Win32ApiFcn_gluProject: B$ "gluProject", 0]
[Sz_Win32ApiFcn_gluPwlCurve: B$ "gluPwlCurve", 0]
[Sz_Win32ApiFcn_gluQuadricCallback: B$ "gluQuadricCallback", 0]
[Sz_Win32ApiFcn_gluQuadricDrawStyle: B$ "gluQuadricDrawStyle", 0]
[Sz_Win32ApiFcn_gluQuadricNormals: B$ "gluQuadricNormals", 0]
[Sz_Win32ApiFcn_gluQuadricOrientation: B$ "gluQuadricOrientation", 0]
[Sz_Win32ApiFcn_gluQuadricTexture: B$ "gluQuadricTexture", 0]
[Sz_Win32ApiFcn_gluScaleImage: B$ "gluScaleImage", 0]
[Sz_Win32ApiFcn_gluSphere: B$ "gluSphere", 0]
[Sz_Win32ApiFcn_gluTessBeginContour: B$ "gluTessBeginContour", 0]
[Sz_Win32ApiFcn_gluTessBeginPolygon: B$ "gluTessBeginPolygon", 0]
[Sz_Win32ApiFcn_gluTessCallback: B$ "gluTessCallback", 0]
[Sz_Win32ApiFcn_gluTessEndContour: B$ "gluTessEndContour", 0]
[Sz_Win32ApiFcn_gluTessEndPolygon: B$ "gluTessEndPolygon", 0]
[Sz_Win32ApiFcn_gluTessNormal: B$ "gluTessNormal", 0]
[Sz_Win32ApiFcn_gluTessProperty: B$ "gluTessProperty", 0]
[Sz_Win32ApiFcn_gluTessVertex: B$ "gluTessVertex", 0]
[Sz_Win32ApiFcn_gluUnProject: B$ "gluUnProject", 0]
[Sz_Win32ApiFcn_glVertex2d: B$ "glVertex2d", 0]
[Sz_Win32ApiFcn_glVertex2dv: B$ "glVertex2dv", 0]
[Sz_Win32ApiFcn_glVertex2f: B$ "glVertex2f", 0]
[Sz_Win32ApiFcn_glVertex2fv: B$ "glVertex2fv", 0]
[Sz_Win32ApiFcn_glVertex2i: B$ "glVertex2i", 0]
[Sz_Win32ApiFcn_glVertex2iv: B$ "glVertex2iv", 0]
[Sz_Win32ApiFcn_glVertex2s: B$ "glVertex2s", 0]
[Sz_Win32ApiFcn_glVertex2sv: B$ "glVertex2sv", 0]
[Sz_Win32ApiFcn_glVertex3d: B$ "glVertex3d", 0]
[Sz_Win32ApiFcn_glVertex3dv: B$ "glVertex3dv", 0]
[Sz_Win32ApiFcn_glVertex3f: B$ "glVertex3f", 0]
[Sz_Win32ApiFcn_glVertex3fv: B$ "glVertex3fv", 0]
[Sz_Win32ApiFcn_glVertex3i: B$ "glVertex3i", 0]
[Sz_Win32ApiFcn_glVertex3iv: B$ "glVertex3iv", 0]
[Sz_Win32ApiFcn_glVertex3s: B$ "glVertex3s", 0]
[Sz_Win32ApiFcn_glVertex3sv: B$ "glVertex3sv", 0]
[Sz_Win32ApiFcn_glVertex4d: B$ "glVertex4d", 0]
[Sz_Win32ApiFcn_glVertex4dv: B$ "glVertex4dv", 0]
[Sz_Win32ApiFcn_glVertex4f: B$ "glVertex4f", 0]
[Sz_Win32ApiFcn_glVertex4fv: B$ "glVertex4fv", 0]
[Sz_Win32ApiFcn_glVertex4i: B$ "glVertex4i", 0]
[Sz_Win32ApiFcn_glVertex4iv: B$ "glVertex4iv", 0]
[Sz_Win32ApiFcn_glVertex4s: B$ "glVertex4s", 0]
[Sz_Win32ApiFcn_glVertex4sv: B$ "glVertex4sv", 0]
[Sz_Win32ApiFcn_glVertexPointer: B$ "glVertexPointer", 0]
[Sz_Win32ApiFcn_glViewport: B$ "glViewport", 0]
[Sz_Win32ApiFcn_GopherCreateLocatorA: B$ "GopherCreateLocatorA", 0]
[Sz_Win32ApiFcn_GopherFindFirstFileA: B$ "GopherFindFirstFileA", 0]
[Sz_Win32ApiFcn_GopherGetAttributeA: B$ "GopherGetAttributeA", 0]
[Sz_Win32ApiFcn_GopherGetLocatorTypeA: B$ "GopherGetLocatorTypeA", 0]
[Sz_Win32ApiFcn_GopherOpenFileA: B$ "GopherOpenFileA", 0]
[Sz_Win32ApiFcn_GrabStaticEntries: B$ "GrabStaticEntries", 0]
[Sz_Win32ApiFcn_GradientFill: B$ "GradientFill", 0]
[Sz_Win32ApiFcn_GrayStringA: B$ "GrayStringA", 0]
[Sz_Win32ApiFcn_HACCEL_UserFree: B$ "HACCEL_UserFree", 0]
[Sz_Win32ApiFcn_HACCEL_UserMarshal: B$ "HACCEL_UserMarshal", 0]
[Sz_Win32ApiFcn_HACCEL_UserSize: B$ "HACCEL_UserSize", 0]
[Sz_Win32ApiFcn_HACCEL_UserUnmarshal: B$ "HACCEL_UserUnmarshal", 0]
[Sz_Win32ApiFcn_HashData: B$ "HashData", 0]
[Sz_Win32ApiFcn_HBITMAP_UserFree: B$ "HBITMAP_UserFree", 0]
[Sz_Win32ApiFcn_HBITMAP_UserMarshal: B$ "HBITMAP_UserMarshal", 0]
[Sz_Win32ApiFcn_HBITMAP_UserSize: B$ "HBITMAP_UserSize", 0]
[Sz_Win32ApiFcn_HBITMAP_UserUnmarshal: B$ "HBITMAP_UserUnmarshal", 0]
[Sz_Win32ApiFcn_HBRUSH_UserFree: B$ "HBRUSH_UserFree", 0]
[Sz_Win32ApiFcn_HBRUSH_UserMarshal: B$ "HBRUSH_UserMarshal", 0]
[Sz_Win32ApiFcn_HBRUSH_UserSize: B$ "HBRUSH_UserSize", 0]
[Sz_Win32ApiFcn_HBRUSH_UserUnmarshal: B$ "HBRUSH_UserUnmarshal", 0]
[Sz_Win32ApiFcn_Heap32First: B$ "Heap32First", 0]
[Sz_Win32ApiFcn_Heap32ListFirst: B$ "Heap32ListFirst", 0]
[Sz_Win32ApiFcn_Heap32ListNext: B$ "Heap32ListNext", 0]
[Sz_Win32ApiFcn_Heap32Next: B$ "Heap32Next", 0]
[Sz_Win32ApiFcn_HeapAlloc: B$ "HeapAlloc", 0]
[Sz_Win32ApiFcn_HeapCompact: B$ "HeapCompact", 0]
[Sz_Win32ApiFcn_HeapCreate: B$ "HeapCreate", 0]
[Sz_Win32ApiFcn_HeapDestroy: B$ "HeapDestroy", 0]
[Sz_Win32ApiFcn_HeapExtend: B$ "HeapExtend", 0]
[Sz_Win32ApiFcn_HeapFree: B$ "HeapFree", 0]
[Sz_Win32ApiFcn_HeapLock: B$ "HeapLock", 0]
[Sz_Win32ApiFcn_HeapReAlloc: B$ "HeapReAlloc", 0]
[Sz_Win32ApiFcn_HeapSize: B$ "HeapSize", 0]
[Sz_Win32ApiFcn_HeapSummary: B$ "HeapSummary", 0]
[Sz_Win32ApiFcn_HeapUnlock: B$ "HeapUnlock", 0]
[Sz_Win32ApiFcn_HeapUsage: B$ "HeapUsage", 0]
[Sz_Win32ApiFcn_HeapValidate: B$ "HeapValidate", 0]
[Sz_Win32ApiFcn_HeapVidMemAllocAligned: B$ "HeapVidMemAllocAligned", 0]
[Sz_Win32ApiFcn_HeapWalk: B$ "HeapWalk", 0]
[Sz_Win32ApiFcn_HENHMETAFILE_UserFree: B$ "HENHMETAFILE_UserFree", 0]
[Sz_Win32ApiFcn_HENHMETAFILE_UserMarshal: B$ "HENHMETAFILE_UserMarshal", 0]
[Sz_Win32ApiFcn_HENHMETAFILE_UserSize: B$ "HENHMETAFILE_UserSize", 0]
[Sz_Win32ApiFcn_HENHMETAFILE_UserUnmarshal: B$ "HENHMETAFILE_UserUnmarshal", 0]
[Sz_Win32ApiFcn_HexFromBin: B$ "HexFromBin", 0]
[Sz_Win32ApiFcn_HGLOBAL_UserFree: B$ "HGLOBAL_UserFree", 0]
[Sz_Win32ApiFcn_HGLOBAL_UserMarshal: B$ "HGLOBAL_UserMarshal", 0]
[Sz_Win32ApiFcn_HGLOBAL_UserSize: B$ "HGLOBAL_UserSize", 0]
[Sz_Win32ApiFcn_HGLOBAL_UserUnmarshal: B$ "HGLOBAL_UserUnmarshal", 0]
[Sz_Win32ApiFcn_HideCaret: B$ "HideCaret", 0]
[Sz_Win32ApiFcn_HiliteMenuItem: B$ "HiliteMenuItem", 0]
[Sz_Win32ApiFcn_HitTestPenData: B$ "HitTestPenData", 0]
[Sz_Win32ApiFcn_HkOleRegisterObject: B$ "HkOleRegisterObject", 0]
[Sz_Win32ApiFcn_HlinkClone: B$ "HlinkClone", 0]
[Sz_Win32ApiFcn_HlinkCreateBrowseContext: B$ "HlinkCreateBrowseContext", 0]
[Sz_Win32ApiFcn_HlinkCreateExtensionServices: B$ "HlinkCreateExtensionServices", 0]
[Sz_Win32ApiFcn_HlinkCreateFromData: B$ "HlinkCreateFromData", 0]
[Sz_Win32ApiFcn_HlinkCreateFromMoniker: B$ "HlinkCreateFromMoniker", 0]
[Sz_Win32ApiFcn_HlinkCreateFromString: B$ "HlinkCreateFromString", 0]
[Sz_Win32ApiFcn_HlinkCreateShortcut: B$ "HlinkCreateShortcut", 0]
[Sz_Win32ApiFcn_HlinkCreateShortcutFromMoniker: B$ "HlinkCreateShortcutFromMoniker", 0]
[Sz_Win32ApiFcn_HlinkCreateShortcutFromString: B$ "HlinkCreateShortcutFromString", 0]
[Sz_Win32ApiFcn_HlinkGetSpecialReference: B$ "HlinkGetSpecialReference", 0]
[Sz_Win32ApiFcn_HlinkGetValueFromParams: B$ "HlinkGetValueFromParams", 0]
[Sz_Win32ApiFcn_HlinkGoBack: B$ "HlinkGoBack", 0]
[Sz_Win32ApiFcn_HlinkGoForward: B$ "HlinkGoForward", 0]
[Sz_Win32ApiFcn_HlinkIsShortcut: B$ "HlinkIsShortcut", 0]
[Sz_Win32ApiFcn_HlinkNavigate: B$ "HlinkNavigate", 0]
[Sz_Win32ApiFcn_HlinkNavigateMoniker: B$ "HlinkNavigateMoniker", 0]
[Sz_Win32ApiFcn_HlinkNavigateString: B$ "HlinkNavigateString", 0]
[Sz_Win32ApiFcn_HlinkNavigateToStringReference: B$ "HlinkNavigateToStringReference", 0]
[Sz_Win32ApiFcn_HlinkOnNavigate: B$ "HlinkOnNavigate", 0]
[Sz_Win32ApiFcn_HlinkOnRenameDocument: B$ "HlinkOnRenameDocument", 0]
[Sz_Win32ApiFcn_HlinkParseDisplayName: B$ "HlinkParseDisplayName", 0]
[Sz_Win32ApiFcn_HlinkPreprocessMoniker: B$ "HlinkPreprocessMoniker", 0]
[Sz_Win32ApiFcn_HlinkQueryCreateFromData: B$ "HlinkQueryCreateFromData", 0]
[Sz_Win32ApiFcn_HlinkResolveMonikerForData: B$ "HlinkResolveMonikerForData", 0]
[Sz_Win32ApiFcn_HlinkResolveShortcut: B$ "HlinkResolveShortcut", 0]
[Sz_Win32ApiFcn_HlinkResolveShortcutToMoniker: B$ "HlinkResolveShortcutToMoniker", 0]
[Sz_Win32ApiFcn_HlinkResolveShortcutToString: B$ "HlinkResolveShortcutToString", 0]
[Sz_Win32ApiFcn_HlinkResolveStringForData: B$ "HlinkResolveStringForData", 0]
[Sz_Win32ApiFcn_HlinkSetSpecialReference: B$ "HlinkSetSpecialReference", 0]
[Sz_Win32ApiFcn_HlinkSimpleNavigateToMoniker: B$ "HlinkSimpleNavigateToMoniker", 0]
[Sz_Win32ApiFcn_HlinkSimpleNavigateToString: B$ "HlinkSimpleNavigateToString", 0]
[Sz_Win32ApiFcn_HlinkTranslateURL: B$ "HlinkTranslateURL", 0]
[Sz_Win32ApiFcn_HlinkUpdateStackItem: B$ "HlinkUpdateStackItem", 0]
[Sz_Win32ApiFcn_HMENU_UserFree: B$ "HMENU_UserFree", 0]
[Sz_Win32ApiFcn_HMENU_UserMarshal: B$ "HMENU_UserMarshal", 0]
[Sz_Win32ApiFcn_HMENU_UserSize: B$ "HMENU_UserSize", 0]
[Sz_Win32ApiFcn_HMENU_UserUnmarshal: B$ "HMENU_UserUnmarshal", 0]
[Sz_Win32ApiFcn_HMETAFILE_UserFree: B$ "HMETAFILE_UserFree", 0]
[Sz_Win32ApiFcn_HMETAFILE_UserMarshal: B$ "HMETAFILE_UserMarshal", 0]
[Sz_Win32ApiFcn_HMETAFILE_UserSize: B$ "HMETAFILE_UserSize", 0]
[Sz_Win32ApiFcn_HMETAFILE_UserUnmarshal: B$ "HMETAFILE_UserUnmarshal", 0]
[Sz_Win32ApiFcn_HMETAFILEPICT_UserFree: B$ "HMETAFILEPICT_UserFree", 0]
[Sz_Win32ApiFcn_HMETAFILEPICT_UserMarshal: B$ "HMETAFILEPICT_UserMarshal", 0]
[Sz_Win32ApiFcn_HMETAFILEPICT_UserSize: B$ "HMETAFILEPICT_UserSize", 0]
[Sz_Win32ApiFcn_HMETAFILEPICT_UserUnmarshal: B$ "HMETAFILEPICT_UserUnmarshal", 0]
[Sz_Win32ApiFcn_HogMachine: B$ "HogMachine", 0]
[Sz_Win32ApiFcn_HPALETTE_UserFree: B$ "HPALETTE_UserFree", 0]
[Sz_Win32ApiFcn_HPALETTE_UserMarshal: B$ "HPALETTE_UserMarshal", 0]
[Sz_Win32ApiFcn_HPALETTE_UserSize: B$ "HPALETTE_UserSize", 0]
[Sz_Win32ApiFcn_HPALETTE_UserUnmarshal: B$ "HPALETTE_UserUnmarshal", 0]
[Sz_Win32ApiFcn_HrAddColumns: B$ "HrAddColumns", 0]
[Sz_Win32ApiFcn_HrAddColumnsEx: B$ "HrAddColumnsEx", 0]
[Sz_Win32ApiFcn_HrAllocAdviseSink: B$ "HrAllocAdviseSink", 0]
[Sz_Win32ApiFcn_HrComposeEID: B$ "HrComposeEID", 0]
[Sz_Win32ApiFcn_HrComposeMsgID: B$ "HrComposeMsgID", 0]
[Sz_Win32ApiFcn_HrDecomposeEID: B$ "HrDecomposeEID", 0]
[Sz_Win32ApiFcn_HrDecomposeMsgID: B$ "HrDecomposeMsgID", 0]
[Sz_Win32ApiFcn_HrDispatchNotifications: B$ "HrDispatchNotifications", 0]
[Sz_Win32ApiFcn_HrEntryIDFromSz: B$ "HrEntryIDFromSz", 0]
[Sz_Win32ApiFcn_HrGetOneProp: B$ "HrGetOneProp", 0]
[Sz_Win32ApiFcn_HrIStorageFromStream: B$ "HrIStorageFromStream", 0]
[Sz_Win32ApiFcn_HrQueryAllRows: B$ "HrQueryAllRows", 0]
[Sz_Win32ApiFcn_HrSetOneProp: B$ "HrSetOneProp", 0]
[Sz_Win32ApiFcn_HrSzFromEntryID: B$ "HrSzFromEntryID", 0]
[Sz_Win32ApiFcn_HrThisThreadAdviseSink: B$ "HrThisThreadAdviseSink", 0]
[Sz_Win32ApiFcn_HrValidateIPMSubtree: B$ "HrValidateIPMSubtree", 0]
[Sz_Win32ApiFcn_HrValidateParameters: B$ "HrValidateParameters", 0]
[Sz_Win32ApiFcn_htonl: B$ "htonl", 0]
[Sz_Win32ApiFcn_htons: B$ "htons", 0]
[Sz_Win32ApiFcn_HttpAddRequestHeadersA: B$ "HttpAddRequestHeadersA", 0]
[Sz_Win32ApiFcn_HttpEndRequestA: B$ "HttpEndRequestA", 0]
[Sz_Win32ApiFcn_HttpOpenRequestA: B$ "HttpOpenRequestA", 0]
[Sz_Win32ApiFcn_HttpQueryInfoA: B$ "HttpQueryInfoA", 0]
[Sz_Win32ApiFcn_HttpSendRequestA: B$ "HttpSendRequestA", 0]
[Sz_Win32ApiFcn_HttpSendRequestExA: B$ "HttpSendRequestExA", 0]
[Sz_Win32ApiFcn_HuftBuild: B$ "HuftBuild", 0]
[Sz_Win32ApiFcn_HWND_UserFree: B$ "HWND_UserFree", 0]
[Sz_Win32ApiFcn_HWND_UserMarshal: B$ "HWND_UserMarshal", 0]
[Sz_Win32ApiFcn_HWND_UserSize: B$ "HWND_UserSize", 0]
[Sz_Win32ApiFcn_HWND_UserUnmarshal: B$ "HWND_UserUnmarshal", 0]
[Sz_Win32ApiFcn_I_BrowserDebugCall: B$ "I_BrowserDebugCall", 0]
[Sz_Win32ApiFcn_I_BrowserDebugTrace: B$ "I_BrowserDebugTrace", 0]
[Sz_Win32ApiFcn_I_BrowserQueryEmulatedDomains: B$ "I_BrowserQueryEmulatedDomains", 0]
[Sz_Win32ApiFcn_I_BrowserQueryOtherDomains: B$ "I_BrowserQueryOtherDomains", 0]
[Sz_Win32ApiFcn_I_BrowserQueryStatistics: B$ "I_BrowserQueryStatistics", 0]
[Sz_Win32ApiFcn_I_BrowserResetNetlogonState: B$ "I_BrowserResetNetlogonState", 0]
[Sz_Win32ApiFcn_I_BrowserResetStatistics: B$ "I_BrowserResetStatistics", 0]
[Sz_Win32ApiFcn_I_BrowserServerEnum: B$ "I_BrowserServerEnum", 0]
[Sz_Win32ApiFcn_I_BrowserSetNetlogonState: B$ "I_BrowserSetNetlogonState", 0]
[Sz_Win32ApiFcn_I_CryptAllocTls: B$ "I_CryptAllocTls", 0]
[Sz_Win32ApiFcn_I_CryptDetachTls: B$ "I_CryptDetachTls", 0]
[Sz_Win32ApiFcn_I_CryptGetOssGlobal: B$ "I_CryptGetOssGlobal", 0]
[Sz_Win32ApiFcn_I_CryptGetTls: B$ "I_CryptGetTls", 0]
[Sz_Win32ApiFcn_I_CryptInstallOssGlobal: B$ "I_CryptInstallOssGlobal", 0]
[Sz_Win32ApiFcn_I_CryptSetTls: B$ "I_CryptSetTls", 0]
[Sz_Win32ApiFcn_I_GetDefaultEntrySyntax: B$ "I_GetDefaultEntrySyntax", 0]
[Sz_Win32ApiFcn_I_MprSaveConn: B$ "I_MprSaveConn", 0]
[Sz_Win32ApiFcn_I_NetAccountDeltas: B$ "I_NetAccountDeltas", 0]
[Sz_Win32ApiFcn_I_NetAccountSync: B$ "I_NetAccountSync", 0]
[Sz_Win32ApiFcn_I_NetDatabaseDeltas: B$ "I_NetDatabaseDeltas", 0]
[Sz_Win32ApiFcn_I_NetDatabaseRedo: B$ "I_NetDatabaseRedo", 0]
[Sz_Win32ApiFcn_I_NetDatabaseSync: B$ "I_NetDatabaseSync", 0]
[Sz_Win32ApiFcn_I_NetDatabaseSync2: B$ "I_NetDatabaseSync2", 0]
[Sz_Win32ApiFcn_I_NetDfsCreateExitPoint: B$ "I_NetDfsCreateExitPoint", 0]
[Sz_Win32ApiFcn_I_NetDfsCreateLocalPartition: B$ "I_NetDfsCreateLocalPartition", 0]
[Sz_Win32ApiFcn_I_NetDfsDeleteExitPoint: B$ "I_NetDfsDeleteExitPoint", 0]
[Sz_Win32ApiFcn_I_NetDfsDeleteLocalPartition: B$ "I_NetDfsDeleteLocalPartition", 0]
[Sz_Win32ApiFcn_I_NetDfsFixLocalVolume: B$ "I_NetDfsFixLocalVolume", 0]
[Sz_Win32ApiFcn_I_NetDfsGetFtServers: B$ "I_NetDfsGetFtServers", 0]
[Sz_Win32ApiFcn_I_NetDfsGetVersion: B$ "I_NetDfsGetVersion", 0]
[Sz_Win32ApiFcn_I_NetDfsIsThisADomainName: B$ "I_NetDfsIsThisADomainName", 0]
[Sz_Win32ApiFcn_I_NetDfsModifyPrefix: B$ "I_NetDfsModifyPrefix", 0]
[Sz_Win32ApiFcn_I_NetDfsSetLocalVolumeState: B$ "I_NetDfsSetLocalVolumeState", 0]
[Sz_Win32ApiFcn_I_NetDfsSetServerInfo: B$ "I_NetDfsSetServerInfo", 0]
[Sz_Win32ApiFcn_I_NetGetDCList: B$ "I_NetGetDCList", 0]
[Sz_Win32ApiFcn_I_NetListCanonicalize: B$ "I_NetListCanonicalize", 0]
[Sz_Win32ApiFcn_I_NetListTraverse: B$ "I_NetListTraverse", 0]
[Sz_Win32ApiFcn_I_NetlogonComputeClientDigest: B$ "I_NetlogonComputeClientDigest", 0]
[Sz_Win32ApiFcn_I_NetlogonComputeServerDigest: B$ "I_NetlogonComputeServerDigest", 0]
[Sz_Win32ApiFcn_I_NetLogonControl: B$ "I_NetLogonControl", 0]
[Sz_Win32ApiFcn_I_NetLogonControl2: B$ "I_NetLogonControl2", 0]
[Sz_Win32ApiFcn_I_NetLogonGetDomainInfo: B$ "I_NetLogonGetDomainInfo", 0]
[Sz_Win32ApiFcn_I_NetlogonGetTrustRid: B$ "I_NetlogonGetTrustRid", 0]
[Sz_Win32ApiFcn_I_NetLogonSamLogoff: B$ "I_NetLogonSamLogoff", 0]
[Sz_Win32ApiFcn_I_NetLogonSamLogon: B$ "I_NetLogonSamLogon", 0]
[Sz_Win32ApiFcn_I_NetLogonUasLogoff: B$ "I_NetLogonUasLogoff", 0]
[Sz_Win32ApiFcn_I_NetLogonUasLogon: B$ "I_NetLogonUasLogon", 0]
[Sz_Win32ApiFcn_I_NetNameCanonicalize: B$ "I_NetNameCanonicalize", 0]
[Sz_Win32ApiFcn_I_NetNameCompare: B$ "I_NetNameCompare", 0]
[Sz_Win32ApiFcn_I_NetNameValidate: B$ "I_NetNameValidate", 0]
[Sz_Win32ApiFcn_I_NetPathCanonicalize: B$ "I_NetPathCanonicalize", 0]
[Sz_Win32ApiFcn_I_NetPathCompare: B$ "I_NetPathCompare", 0]
[Sz_Win32ApiFcn_I_NetPathType: B$ "I_NetPathType", 0]
[Sz_Win32ApiFcn_I_NetServerAuthenticate: B$ "I_NetServerAuthenticate", 0]
[Sz_Win32ApiFcn_I_NetServerAuthenticate2: B$ "I_NetServerAuthenticate2", 0]
[Sz_Win32ApiFcn_I_NetServerAuthenticate3: B$ "I_NetServerAuthenticate3", 0]
[Sz_Win32ApiFcn_I_NetServerPasswordSet: B$ "I_NetServerPasswordSet", 0]
[Sz_Win32ApiFcn_I_NetServerPasswordSet2: B$ "I_NetServerPasswordSet2", 0]
[Sz_Win32ApiFcn_I_NetServerReqChallenge: B$ "I_NetServerReqChallenge", 0]
[Sz_Win32ApiFcn_I_NetServerSetServiceBits: B$ "I_NetServerSetServiceBits", 0]
[Sz_Win32ApiFcn_I_NetServerSetServiceBitsEx: B$ "I_NetServerSetServiceBitsEx", 0]
[Sz_Win32ApiFcn_I_RpcAbortAsyncCall: B$ "I_RpcAbortAsyncCall", 0]
[Sz_Win32ApiFcn_I_RpcAllocate: B$ "I_RpcAllocate", 0]
[Sz_Win32ApiFcn_I_RpcAsyncAbortCall: B$ "I_RpcAsyncAbortCall", 0]
[Sz_Win32ApiFcn_I_RpcAsyncSendReceive: B$ "I_RpcAsyncSendReceive", 0]
[Sz_Win32ApiFcn_I_RpcAsyncSetHandle: B$ "I_RpcAsyncSetHandle", 0]
[Sz_Win32ApiFcn_I_RpcBindingCopy: B$ "I_RpcBindingCopy", 0]
[Sz_Win32ApiFcn_I_RpcBindingInqDynamicEndpointA: B$ "I_RpcBindingInqDynamicEndpointA", 0]
[Sz_Win32ApiFcn_I_RpcBindingInqTransportType: B$ "I_RpcBindingInqTransportType", 0]
[Sz_Win32ApiFcn_I_RpcBindingIsClientLocal: B$ "I_RpcBindingIsClientLocal", 0]
[Sz_Win32ApiFcn_I_RpcBindingSetAsync: B$ "I_RpcBindingSetAsync", 0]
[Sz_Win32ApiFcn_I_RpcClearMutex: B$ "I_RpcClearMutex", 0]
[Sz_Win32ApiFcn_I_RpcConnectionInqSockBuffSize: B$ "I_RpcConnectionInqSockBuffSize", 0]
[Sz_Win32ApiFcn_I_RpcConnectionSetSockBuffSize: B$ "I_RpcConnectionSetSockBuffSize", 0]
[Sz_Win32ApiFcn_I_RpcDeleteMutex: B$ "I_RpcDeleteMutex", 0]
[Sz_Win32ApiFcn_I_RpcFree: B$ "I_RpcFree", 0]
[Sz_Win32ApiFcn_I_RpcFreeBuffer: B$ "I_RpcFreeBuffer", 0]
[Sz_Win32ApiFcn_I_RpcFreePipeBuffer: B$ "I_RpcFreePipeBuffer", 0]
[Sz_Win32ApiFcn_I_RpcGetAssociationContext: B$ "I_RpcGetAssociationContext", 0]
[Sz_Win32ApiFcn_I_RpcGetBuffer: B$ "I_RpcGetBuffer", 0]
[Sz_Win32ApiFcn_I_RpcGetCurrentCallHandle: B$ "I_RpcGetCurrentCallHandle", 0]
[Sz_Win32ApiFcn_I_RpcGetServerContextList: B$ "I_RpcGetServerContextList", 0]
[Sz_Win32ApiFcn_I_RpcGetThreadWindowHandle: B$ "I_RpcGetThreadWindowHandle", 0]
[Sz_Win32ApiFcn_I_RpcIfInqTransferSyntaxes: B$ "I_RpcIfInqTransferSyntaxes", 0]
[Sz_Win32ApiFcn_I_RpcMapWin32Status: B$ "I_RpcMapWin32Status", 0]
[Sz_Win32ApiFcn_I_RpcMonitorAssociation: B$ "I_RpcMonitorAssociation", 0]
[Sz_Win32ApiFcn_I_RpcNsBindingSetEntryNameA: B$ "I_RpcNsBindingSetEntryNameA", 0]
[Sz_Win32ApiFcn_I_RpcNsGetBuffer: B$ "I_RpcNsGetBuffer", 0]
[Sz_Win32ApiFcn_I_RpcNsRaiseException: B$ "I_RpcNsRaiseException", 0]
[Sz_Win32ApiFcn_I_RpcNsSendReceive: B$ "I_RpcNsSendReceive", 0]
[Sz_Win32ApiFcn_I_RpcParseSecurity: B$ "I_RpcParseSecurity", 0]
[Sz_Win32ApiFcn_I_RpcPauseExecution: B$ "I_RpcPauseExecution", 0]
[Sz_Win32ApiFcn_I_RpcReallocPipeBuffer: B$ "I_RpcReallocPipeBuffer", 0]
[Sz_Win32ApiFcn_I_RpcReBindBuffer: B$ "I_RpcReBindBuffer", 0]
[Sz_Win32ApiFcn_I_RpcReceive: B$ "I_RpcReceive", 0]
[Sz_Win32ApiFcn_I_RpcRequestMutex: B$ "I_RpcRequestMutex", 0]
[Sz_Win32ApiFcn_I_RpcSend: B$ "I_RpcSend", 0]
[Sz_Win32ApiFcn_I_RpcSendReceive: B$ "I_RpcSendReceive", 0]
[Sz_Win32ApiFcn_I_RpcServerAllocateIpPort: B$ "I_RpcServerAllocateIpPort", 0]
[Sz_Win32ApiFcn_I_RpcServerInqTransportType: B$ "I_RpcServerInqTransportType", 0]
[Sz_Win32ApiFcn_I_RpcServerRegisterForwardFunction: B$ "I_RpcServerRegisterForwardFunction", 0]
[Sz_Win32ApiFcn_I_RpcServerStartListening: B$ "I_RpcServerStartListening", 0]
[Sz_Win32ApiFcn_I_RpcServerStopListening: B$ "I_RpcServerStopListening", 0]
[Sz_Win32ApiFcn_I_RpcSetAsyncHandle: B$ "I_RpcSetAsyncHandle", 0]
[Sz_Win32ApiFcn_I_RpcSetServerContextList: B$ "I_RpcSetServerContextList", 0]
[Sz_Win32ApiFcn_I_RpcSetWMsgEndpoint: B$ "I_RpcSetWMsgEndpoint", 0]
[Sz_Win32ApiFcn_I_RpcSsDontSerializeContext: B$ "I_RpcSsDontSerializeContext", 0]
[Sz_Win32ApiFcn_I_RpcStopMonitorAssociation: B$ "I_RpcStopMonitorAssociation", 0]
[Sz_Win32ApiFcn_I_RpcTransConnectionAllocatePacket: B$ "I_RpcTransConnectionAllocatePacket", 0]
[Sz_Win32ApiFcn_I_RpcTransConnectionFreePacket: B$ "I_RpcTransConnectionFreePacket", 0]
[Sz_Win32ApiFcn_I_RpcTransConnectionReallocPacket: B$ "I_RpcTransConnectionReallocPacket", 0]
[Sz_Win32ApiFcn_I_RpcTransDatagramAllocate: B$ "I_RpcTransDatagramAllocate", 0]
[Sz_Win32ApiFcn_I_RpcTransDatagramAllocate2: B$ "I_RpcTransDatagramAllocate2", 0]
[Sz_Win32ApiFcn_I_RpcTransDatagramFree: B$ "I_RpcTransDatagramFree", 0]
[Sz_Win32ApiFcn_I_RpcTransGetReadEvent: B$ "I_RpcTransGetReadEvent", 0]
[Sz_Win32ApiFcn_I_RpcTransGetWriteEvent: B$ "I_RpcTransGetWriteEvent", 0]
[Sz_Win32ApiFcn_I_RpcTransIoCancelled: B$ "I_RpcTransIoCancelled", 0]
[Sz_Win32ApiFcn_I_RpcTransPingServer: B$ "I_RpcTransPingServer", 0]
[Sz_Win32ApiFcn_I_RpcTransProtectThread: B$ "I_RpcTransProtectThread", 0]
[Sz_Win32ApiFcn_I_RpcTransServerAllocatePacket: B$ "I_RpcTransServerAllocatePacket", 0]
[Sz_Win32ApiFcn_I_RpcTransServerFreePacket: B$ "I_RpcTransServerFreePacket", 0]
[Sz_Win32ApiFcn_I_RpcTransServerNewConnection: B$ "I_RpcTransServerNewConnection", 0]
[Sz_Win32ApiFcn_I_RpcTransServerReallocPacket: B$ "I_RpcTransServerReallocPacket", 0]
[Sz_Win32ApiFcn_I_RpcTransUnprotectThread: B$ "I_RpcTransUnprotectThread", 0]
[Sz_Win32ApiFcn_I_RpcWindowProc: B$ "I_RpcWindowProc", 0]
[Sz_Win32ApiFcn_I_ScSetServiceBitsA: B$ "I_ScSetServiceBitsA", 0]
[Sz_Win32ApiFcn_I_UuidCreate: B$ "I_UuidCreate", 0]
[Sz_Win32ApiFcn_ICClose: B$ "ICClose", 0]
[Sz_Win32ApiFcn_ICCompressorChoose: B$ "ICCompressorChoose", 0]
[Sz_Win32ApiFcn_ICCompressorFree: B$ "ICCompressorFree", 0]
[Sz_Win32ApiFcn_ICGetDisplayFormat: B$ "ICGetDisplayFormat", 0]
[Sz_Win32ApiFcn_ICGetInfo: B$ "ICGetInfo", 0]
[Sz_Win32ApiFcn_ICImageCompress: B$ "ICImageCompress", 0]
[Sz_Win32ApiFcn_ICImageDecompress: B$ "ICImageDecompress", 0]
[Sz_Win32ApiFcn_ICInfo: B$ "ICInfo", 0]
[Sz_Win32ApiFcn_ICInstall: B$ "ICInstall", 0]
[Sz_Win32ApiFcn_ICLocate: B$ "ICLocate", 0]
[Sz_Win32ApiFcn_ICMThunk32: B$ "ICMThunk32", 0]
[Sz_Win32ApiFcn_ICOpen: B$ "ICOpen", 0]
[Sz_Win32ApiFcn_ICOpenFunction: B$ "ICOpenFunction", 0]
[Sz_Win32ApiFcn_icosahedron: B$ "icosahedron", 0]
[Sz_Win32ApiFcn_ICRemove: B$ "ICRemove", 0]
[Sz_Win32ApiFcn_ICSendMessage: B$ "ICSendMessage", 0]
[Sz_Win32ApiFcn_ICSeqCompressFrame: B$ "ICSeqCompressFrame", 0]
[Sz_Win32ApiFcn_ICSeqCompressFrameEnd: B$ "ICSeqCompressFrameEnd", 0]
[Sz_Win32ApiFcn_ICSeqCompressFrameStart: B$ "ICSeqCompressFrameStart", 0]
[Sz_Win32ApiFcn_identifymat3: B$ "identifymat3", 0]
[Sz_Win32ApiFcn_IF_CALLBACK_FN: B$ "IF_CALLBACK_FN", 0]
[Sz_Win32ApiFcn_IIDFromString: B$ "IIDFromString", 0]
[Sz_Win32ApiFcn_ImageAddCertificate: B$ "ImageAddCertificate", 0]
[Sz_Win32ApiFcn_ImageDirectoryEntryToData: B$ "ImageDirectoryEntryToData", 0]
[Sz_Win32ApiFcn_ImageEnumerateCertificates: B$ "ImageEnumerateCertificates", 0]
[Sz_Win32ApiFcn_ImageGetCertificateData: B$ "ImageGetCertificateData", 0]
[Sz_Win32ApiFcn_ImageGetCertificateHeader: B$ "ImageGetCertificateHeader", 0]
[Sz_Win32ApiFcn_ImageGetDigestStream: B$ "ImageGetDigestStream", 0]
[Sz_Win32ApiFcn_ImagehlpApiVersion: B$ "ImagehlpApiVersion", 0]
[Sz_Win32ApiFcn_ImagehlpApiVersionEx: B$ "ImagehlpApiVersionEx", 0]
[Sz_Win32ApiFcn_ImageList_Add: B$ "ImageList_Add", 0]
[Sz_Win32ApiFcn_ImageList_AddIcon: B$ "ImageList_AddIcon", 0]
[Sz_Win32ApiFcn_ImageList_AddMasked: B$ "ImageList_AddMasked", 0]
[Sz_Win32ApiFcn_ImageList_BeginDrag: B$ "ImageList_BeginDrag", 0]
[Sz_Win32ApiFcn_ImageList_Copy: B$ "ImageList_Copy", 0]
[Sz_Win32ApiFcn_ImageList_Create: B$ "ImageList_Create", 0]
[Sz_Win32ApiFcn_ImageList_Destroy: B$ "ImageList_Destroy", 0]
[Sz_Win32ApiFcn_ImageList_DragEnter: B$ "ImageList_DragEnter", 0]
[Sz_Win32ApiFcn_ImageList_DragLeave: B$ "ImageList_DragLeave", 0]
[Sz_Win32ApiFcn_ImageList_DragMove: B$ "ImageList_DragMove", 0]
[Sz_Win32ApiFcn_ImageList_DragShowNolock: B$ "ImageList_DragShowNolock", 0]
[Sz_Win32ApiFcn_ImageList_Draw: B$ "ImageList_Draw", 0]
[Sz_Win32ApiFcn_ImageList_DrawEx: B$ "ImageList_DrawEx", 0]
[Sz_Win32ApiFcn_ImageList_DrawIndirect: B$ "ImageList_DrawIndirect", 0]
[Sz_Win32ApiFcn_ImageList_Duplicate: B$ "ImageList_Duplicate", 0]
[Sz_Win32ApiFcn_ImageList_EndDrag: B$ "ImageList_EndDrag", 0]
[Sz_Win32ApiFcn_ImageList_GetBkColor: B$ "ImageList_GetBkColor", 0]
[Sz_Win32ApiFcn_ImageList_GetDragImage: B$ "ImageList_GetDragImage", 0]
[Sz_Win32ApiFcn_ImageList_GetIcon: B$ "ImageList_GetIcon", 0]
[Sz_Win32ApiFcn_ImageList_GetIconSize: B$ "ImageList_GetIconSize", 0]
[Sz_Win32ApiFcn_ImageList_GetImageCount: B$ "ImageList_GetImageCount", 0]
[Sz_Win32ApiFcn_ImageList_GetImageInfo: B$ "ImageList_GetImageInfo", 0]
[Sz_Win32ApiFcn_ImageList_GetImageRect: B$ "ImageList_GetImageRect", 0]
[Sz_Win32ApiFcn_ImageList_LoadImageA: B$ "ImageList_LoadImageA", 0]
[Sz_Win32ApiFcn_ImageList_Merge: B$ "ImageList_Merge", 0]
[Sz_Win32ApiFcn_ImageList_Read: B$ "ImageList_Read", 0]
[Sz_Win32ApiFcn_ImageList_Remove: B$ "ImageList_Remove", 0]
[Sz_Win32ApiFcn_ImageList_Replace: B$ "ImageList_Replace", 0]
[Sz_Win32ApiFcn_ImageList_ReplaceIcon: B$ "ImageList_ReplaceIcon", 0]
[Sz_Win32ApiFcn_ImageList_SetBkColor: B$ "ImageList_SetBkColor", 0]
[Sz_Win32ApiFcn_ImageList_SetDragCursorImage: B$ "ImageList_SetDragCursorImage", 0]
[Sz_Win32ApiFcn_ImageList_SetFilter: B$ "ImageList_SetFilter", 0]
[Sz_Win32ApiFcn_ImageList_SetIconSize: B$ "ImageList_SetIconSize", 0]
[Sz_Win32ApiFcn_ImageList_SetImageCount: B$ "ImageList_SetImageCount", 0]
[Sz_Win32ApiFcn_ImageList_SetOverlayImage: B$ "ImageList_SetOverlayImage", 0]
[Sz_Win32ApiFcn_ImageList_Write: B$ "ImageList_Write", 0]
[Sz_Win32ApiFcn_ImageLoad: B$ "ImageLoad", 0]
[Sz_Win32ApiFcn_ImageNtHeader: B$ "ImageNtHeader", 0]
[Sz_Win32ApiFcn_ImageRemoveCertificate: B$ "ImageRemoveCertificate", 0]
[Sz_Win32ApiFcn_ImageRvaToSection: B$ "ImageRvaToSection", 0]
[Sz_Win32ApiFcn_ImageRvaToVa: B$ "ImageRvaToVa", 0]
[Sz_Win32ApiFcn_ImageUnload: B$ "ImageUnload", 0]
[Sz_Win32ApiFcn_ImmAssociateContext: B$ "ImmAssociateContext", 0]
[Sz_Win32ApiFcn_ImmAssociateContextEx: B$ "ImmAssociateContextEx", 0]
[Sz_Win32ApiFcn_ImmConfigureIMEA: B$ "ImmConfigureIMEA", 0]
[Sz_Win32ApiFcn_ImmCreateContext: B$ "ImmCreateContext", 0]
[Sz_Win32ApiFcn_ImmCreateIMCC: B$ "ImmCreateIMCC", 0]
[Sz_Win32ApiFcn_ImmCreateSoftKeyboard: B$ "ImmCreateSoftKeyboard", 0]
[Sz_Win32ApiFcn_ImmDestroyContext: B$ "ImmDestroyContext", 0]
[Sz_Win32ApiFcn_ImmDestroyIMCC: B$ "ImmDestroyIMCC", 0]
[Sz_Win32ApiFcn_ImmDestroySoftKeyboard: B$ "ImmDestroySoftKeyboard", 0]
[Sz_Win32ApiFcn_ImmDisableIME: B$ "ImmDisableIME", 0]
[Sz_Win32ApiFcn_ImmEnumRegisterWordA: B$ "ImmEnumRegisterWordA", 0]
[Sz_Win32ApiFcn_ImmEscapeA: B$ "ImmEscapeA", 0]
[Sz_Win32ApiFcn_ImmGenerateMessage: B$ "ImmGenerateMessage", 0]
[Sz_Win32ApiFcn_ImmGetCandidateListA: B$ "ImmGetCandidateListA", 0]
[Sz_Win32ApiFcn_ImmGetCandidateListCountA: B$ "ImmGetCandidateListCountA", 0]
[Sz_Win32ApiFcn_ImmGetCandidateWindow: B$ "ImmGetCandidateWindow", 0]
[Sz_Win32ApiFcn_ImmGetCompositionFontA: B$ "ImmGetCompositionFontA", 0]
[Sz_Win32ApiFcn_ImmGetCompositionStringA: B$ "ImmGetCompositionStringA", 0]
[Sz_Win32ApiFcn_ImmGetCompositionWindow: B$ "ImmGetCompositionWindow", 0]
[Sz_Win32ApiFcn_ImmGetContext: B$ "ImmGetContext", 0]
[Sz_Win32ApiFcn_ImmGetConversionListA: B$ "ImmGetConversionListA", 0]
[Sz_Win32ApiFcn_ImmGetConversionStatus: B$ "ImmGetConversionStatus", 0]
[Sz_Win32ApiFcn_ImmGetDefaultIMEWnd: B$ "ImmGetDefaultIMEWnd", 0]
[Sz_Win32ApiFcn_ImmGetDescriptionA: B$ "ImmGetDescriptionA", 0]
[Sz_Win32ApiFcn_ImmGetGuideLineA: B$ "ImmGetGuideLineA", 0]
[Sz_Win32ApiFcn_ImmGetHotKey: B$ "ImmGetHotKey", 0]
[Sz_Win32ApiFcn_ImmGetIMCCLockCount: B$ "ImmGetIMCCLockCount", 0]
[Sz_Win32ApiFcn_ImmGetIMCCSize: B$ "ImmGetIMCCSize", 0]
[Sz_Win32ApiFcn_ImmGetIMCLockCount: B$ "ImmGetIMCLockCount", 0]
[Sz_Win32ApiFcn_ImmGetIMEFileNameA: B$ "ImmGetIMEFileNameA", 0]
[Sz_Win32ApiFcn_ImmGetImeMenuItemsA: B$ "ImmGetImeMenuItemsA", 0]
[Sz_Win32ApiFcn_ImmGetOpenStatus: B$ "ImmGetOpenStatus", 0]
[Sz_Win32ApiFcn_ImmGetProperty: B$ "ImmGetProperty", 0]
[Sz_Win32ApiFcn_ImmGetRegisterWordStyleA: B$ "ImmGetRegisterWordStyleA", 0]
[Sz_Win32ApiFcn_ImmGetStatusWindowPos: B$ "ImmGetStatusWindowPos", 0]
[Sz_Win32ApiFcn_ImmGetVirtualKey: B$ "ImmGetVirtualKey", 0]
[Sz_Win32ApiFcn_ImmInstallIMEA: B$ "ImmInstallIMEA", 0]
[Sz_Win32ApiFcn_ImmIsIME: B$ "ImmIsIME", 0]
[Sz_Win32ApiFcn_ImmIsUIMessageA: B$ "ImmIsUIMessageA", 0]
[Sz_Win32ApiFcn_ImmLockIMC: B$ "ImmLockIMC", 0]
[Sz_Win32ApiFcn_ImmLockIMCC: B$ "ImmLockIMCC", 0]
[Sz_Win32ApiFcn_ImmNotifyIME: B$ "ImmNotifyIME", 0]
[Sz_Win32ApiFcn_ImmRegisterWordA: B$ "ImmRegisterWordA", 0]
[Sz_Win32ApiFcn_ImmReleaseContext: B$ "ImmReleaseContext", 0]
[Sz_Win32ApiFcn_ImmRequestMessageA: B$ "ImmRequestMessageA", 0]
[Sz_Win32ApiFcn_ImmReSizeIMCC: B$ "ImmReSizeIMCC", 0]
[Sz_Win32ApiFcn_ImmSetCandidateWindow: B$ "ImmSetCandidateWindow", 0]
[Sz_Win32ApiFcn_ImmSetCompositionFontA: B$ "ImmSetCompositionFontA", 0]
[Sz_Win32ApiFcn_ImmSetCompositionStringA: B$ "ImmSetCompositionStringA", 0]
[Sz_Win32ApiFcn_ImmSetCompositionWindow: B$ "ImmSetCompositionWindow", 0]
[Sz_Win32ApiFcn_ImmSetConversionStatus: B$ "ImmSetConversionStatus", 0]
[Sz_Win32ApiFcn_ImmSetHotKey: B$ "ImmSetHotKey", 0]
[Sz_Win32ApiFcn_ImmSetOpenStatus: B$ "ImmSetOpenStatus", 0]
[Sz_Win32ApiFcn_ImmSetStatusWindowPos: B$ "ImmSetStatusWindowPos", 0]
[Sz_Win32ApiFcn_ImmShowSoftKeyboard: B$ "ImmShowSoftKeyboard", 0]
[Sz_Win32ApiFcn_ImmSimulateHotKey: B$ "ImmSimulateHotKey", 0]
[Sz_Win32ApiFcn_ImmUnlockIMC: B$ "ImmUnlockIMC", 0]
[Sz_Win32ApiFcn_ImmUnlockIMCC: B$ "ImmUnlockIMCC", 0]
[Sz_Win32ApiFcn_ImmUnregisterWordA: B$ "ImmUnregisterWordA", 0]
[Sz_Win32ApiFcn_ImpersonateDdeClientWindow: B$ "ImpersonateDdeClientWindow", 0]
[Sz_Win32ApiFcn_ImpersonateLoggedOnUser: B$ "ImpersonateLoggedOnUser", 0]
[Sz_Win32ApiFcn_ImpersonateNamedPipeClient: B$ "ImpersonateNamedPipeClient", 0]
[Sz_Win32ApiFcn_ImpersonateSelf: B$ "ImpersonateSelf", 0]
[Sz_Win32ApiFcn_IMPGetIMEA: B$ "IMPGetIMEA", 0]
[Sz_Win32ApiFcn_ImportNtmsDatabase: B$ "ImportNtmsDatabase", 0]
[Sz_Win32ApiFcn_IMPQueryIMEA: B$ "IMPQueryIMEA", 0]
[Sz_Win32ApiFcn_IMPSetIMEA: B$ "IMPSetIMEA", 0]
[Sz_Win32ApiFcn_IncrementUrlCacheHeaderData: B$ "IncrementUrlCacheHeaderData", 0]
[Sz_Win32ApiFcn_inet_addr: B$ "inet_addr", 0]
[Sz_Win32ApiFcn_inet_network: B$ "inet_network", 0]
[Sz_Win32ApiFcn_inet_ntoa: B$ "inet_ntoa", 0]
[Sz_Win32ApiFcn_InetIsOffline: B$ "InetIsOffline", 0]
[Sz_Win32ApiFcn_InfIsFromOemLocation: B$ "InfIsFromOemLocation", 0]
[Sz_Win32ApiFcn_InflateBlock: B$ "InflateBlock", 0]
[Sz_Win32ApiFcn_InflateCodes: B$ "InflateCodes", 0]
[Sz_Win32ApiFcn_InflateDynamic: B$ "InflateDynamic", 0]
[Sz_Win32ApiFcn_InflateFixed: B$ "InflateFixed", 0]
[Sz_Win32ApiFcn_InflateRect: B$ "InflateRect", 0]
[Sz_Win32ApiFcn_InflateStored: B$ "InflateStored", 0]
[Sz_Win32ApiFcn_InitAtomTable: B$ "InitAtomTable", 0]
[Sz_Win32ApiFcn_InitCommonControls: B$ "InitCommonControls", 0]
[Sz_Win32ApiFcn_InitCommonControlsEx: B$ "InitCommonControlsEx", 0]
[Sz_Win32ApiFcn_initdodec: B$ "initdodec", 0]
[Sz_Win32ApiFcn_InitFixed: B$ "InitFixed", 0]
[Sz_Win32ApiFcn_InitFolder: B$ "InitFolder", 0]
[Sz_Win32ApiFcn_InitializeAcl: B$ "InitializeAcl", 0]
[Sz_Win32ApiFcn_InitializeCriticalSection: B$ "InitializeCriticalSection", 0]
[Sz_Win32ApiFcn_InitializeCriticalSectionAndSpinCount: B$ "InitializeCriticalSectionAndSpinCount", 0]
[Sz_Win32ApiFcn_InitializeDll: B$ "InitializeDll", 0]
[Sz_Win32ApiFcn_InitializeFlatSB: B$ "InitializeFlatSB", 0]
[Sz_Win32ApiFcn_InitializePrintMonitor: B$ "InitializePrintMonitor", 0]
[Sz_Win32ApiFcn_InitializePrintProvidor: B$ "InitializePrintProvidor", 0]
[Sz_Win32ApiFcn_InitializeSecurityDescriptor: B$ "InitializeSecurityDescriptor", 0]
[Sz_Win32ApiFcn_InitializeSid: B$ "InitializeSid", 0]
[Sz_Win32ApiFcn_InitiateSystemShutdownA: B$ "InitiateSystemShutdownA", 0]
[Sz_Win32ApiFcn_InitRealScreenSave: B$ "InitRealScreenSave", 0]
[Sz_Win32ApiFcn_InjectNtmsCleaner: B$ "InjectNtmsCleaner", 0]
[Sz_Win32ApiFcn_InjectNtmsMedia: B$ "InjectNtmsMedia", 0]
[Sz_Win32ApiFcn_InSendMessage: B$ "InSendMessage", 0]
[Sz_Win32ApiFcn_InSendMessageEx: B$ "InSendMessageEx", 0]
[Sz_Win32ApiFcn_InsertMenuA: B$ "InsertMenuA", 0]
[Sz_Win32ApiFcn_InsertMenuItemA: B$ "InsertMenuItemA", 0]
[Sz_Win32ApiFcn_InsertPenData: B$ "InsertPenData", 0]
[Sz_Win32ApiFcn_InsertPenDataPoints: B$ "InsertPenDataPoints", 0]
[Sz_Win32ApiFcn_InsertPenDataStroke: B$ "InsertPenDataStroke", 0]
[Sz_Win32ApiFcn_InstallColorProfileA: B$ "InstallColorProfileA", 0]
[Sz_Win32ApiFcn_InstallFilterHook: B$ "InstallFilterHook", 0]
[Sz_Win32ApiFcn_InstallHinfSectionA: B$ "InstallHinfSectionA", 0]
[Sz_Win32ApiFcn_InstallRecognizer: B$ "InstallRecognizer", 0]
[Sz_Win32ApiFcn_InstallStop: B$ "InstallStop", 0]
[Sz_Win32ApiFcn_InterlockedCompareExchange: B$ "InterlockedCompareExchange", 0]
[Sz_Win32ApiFcn_InterlockedDecrement: B$ "InterlockedDecrement", 0]
[Sz_Win32ApiFcn_InterlockedExchange: B$ "InterlockedExchange", 0]
[Sz_Win32ApiFcn_InterlockedExchangeAdd: B$ "InterlockedExchangeAdd", 0]
[Sz_Win32ApiFcn_InterlockedIncrement: B$ "InterlockedIncrement", 0]
[Sz_Win32ApiFcn_Internal_Literal: B$ "Internal_Literal", 0]
[Sz_Win32ApiFcn_Internal_Match: B$ "Internal_Match", 0]
[Sz_Win32ApiFcn_InternalExtractIconListA: B$ "InternalExtractIconListA", 0]
[Sz_Win32ApiFcn_InternetAttemptConnect: B$ "InternetAttemptConnect", 0]
[Sz_Win32ApiFcn_InternetAutodial: B$ "InternetAutodial", 0]
[Sz_Win32ApiFcn_InternetAutodialCallback: B$ "InternetAutodialCallback", 0]
[Sz_Win32ApiFcn_InternetAutodialHangup: B$ "InternetAutodialHangup", 0]
[Sz_Win32ApiFcn_InternetCanonicalizeUrlA: B$ "InternetCanonicalizeUrlA", 0]
[Sz_Win32ApiFcn_InternetCheckConnectionA: B$ "InternetCheckConnectionA", 0]
[Sz_Win32ApiFcn_InternetCloseHandle: B$ "InternetCloseHandle", 0]
[Sz_Win32ApiFcn_InternetCombineUrlA: B$ "InternetCombineUrlA", 0]
[Sz_Win32ApiFcn_InternetConfirmZoneCrossing: B$ "InternetConfirmZoneCrossing", 0]
[Sz_Win32ApiFcn_InternetConnectA: B$ "InternetConnectA", 0]
[Sz_Win32ApiFcn_InternetCrackUrlA: B$ "InternetCrackUrlA", 0]
[Sz_Win32ApiFcn_InternetCreateUrlA: B$ "InternetCreateUrlA", 0]
[Sz_Win32ApiFcn_InternetDebugGetLocalTime: B$ "InternetDebugGetLocalTime", 0]
[Sz_Win32ApiFcn_InternetDial: B$ "InternetDial", 0]
[Sz_Win32ApiFcn_InternetErrorDlg: B$ "InternetErrorDlg", 0]
[Sz_Win32ApiFcn_InternetFindNextFileA: B$ "InternetFindNextFileA", 0]
[Sz_Win32ApiFcn_InternetGetCertByURL: B$ "InternetGetCertByURL", 0]
[Sz_Win32ApiFcn_InternetGetConnectedState: B$ "InternetGetConnectedState", 0]
[Sz_Win32ApiFcn_InternetGetCookieA: B$ "InternetGetCookieA", 0]
[Sz_Win32ApiFcn_InternetGetLastResponseInfoA: B$ "InternetGetLastResponseInfoA", 0]
[Sz_Win32ApiFcn_InternetGoOnline: B$ "InternetGoOnline", 0]
[Sz_Win32ApiFcn_InternetHangUp: B$ "InternetHangUp", 0]
[Sz_Win32ApiFcn_InternetLockRequestFile: B$ "InternetLockRequestFile", 0]
[Sz_Win32ApiFcn_InternetOpenA: B$ "InternetOpenA", 0]
[Sz_Win32ApiFcn_InternetOpenUrlA: B$ "InternetOpenUrlA", 0]
[Sz_Win32ApiFcn_InternetQueryDataAvailable: B$ "InternetQueryDataAvailable", 0]
[Sz_Win32ApiFcn_InternetQueryOptionA: B$ "InternetQueryOptionA", 0]
[Sz_Win32ApiFcn_InternetReadFile: B$ "InternetReadFile", 0]
[Sz_Win32ApiFcn_InternetReadFileExA: B$ "InternetReadFileExA", 0]
[Sz_Win32ApiFcn_InternetSetCookieA: B$ "InternetSetCookieA", 0]
[Sz_Win32ApiFcn_InternetSetDialState: B$ "InternetSetDialState", 0]
[Sz_Win32ApiFcn_InternetSetFilePointer: B$ "InternetSetFilePointer", 0]
[Sz_Win32ApiFcn_InternetSetOptionA: B$ "InternetSetOptionA", 0]
[Sz_Win32ApiFcn_InternetSetOptionExA: B$ "InternetSetOptionExA", 0]
[Sz_Win32ApiFcn_InternetSetStatusCallback: B$ "InternetSetStatusCallback", 0]
[Sz_Win32ApiFcn_InternetShowSecurityInfoByURL: B$ "InternetShowSecurityInfoByURL", 0]
[Sz_Win32ApiFcn_InternetTimeFromSystemTime: B$ "InternetTimeFromSystemTime", 0]
[Sz_Win32ApiFcn_InternetTimeToSystemTime: B$ "InternetTimeToSystemTime", 0]
[Sz_Win32ApiFcn_InternetUnlockRequestFile: B$ "InternetUnlockRequestFile", 0]
[Sz_Win32ApiFcn_InternetWriteFile: B$ "InternetWriteFile", 0]
[Sz_Win32ApiFcn_InternetWriteFileExA: B$ "InternetWriteFileExA", 0]
[Sz_Win32ApiFcn_IntersectClipRect: B$ "IntersectClipRect", 0]
[Sz_Win32ApiFcn_IntersectRect: B$ "IntersectRect", 0]
[Sz_Win32ApiFcn_IntlStrEqWorkerA: B$ "IntlStrEqWorkerA", 0]
[Sz_Win32ApiFcn_IntroDialogProc: B$ "IntroDialogProc", 0]
[Sz_Win32ApiFcn_InvalidateConsoleDIBits: B$ "InvalidateConsoleDIBits", 0]
[Sz_Win32ApiFcn_InvalidateRect: B$ "InvalidateRect", 0]
[Sz_Win32ApiFcn_InvalidateRgn: B$ "InvalidateRgn", 0]
[Sz_Win32ApiFcn_InventoryNtmsLibrary: B$ "InventoryNtmsLibrary", 0]
[Sz_Win32ApiFcn_InvertRect: B$ "InvertRect", 0]
[Sz_Win32ApiFcn_InvertRgn: B$ "InvertRgn", 0]
[Sz_Win32ApiFcn_ioctlsocket: B$ "ioctlsocket", 0]
[Sz_Win32ApiFcn_IpxAdjustIoCompletionParams: B$ "IpxAdjustIoCompletionParams", 0]
[Sz_Win32ApiFcn_IpxCreateAdapterConfigurationPort: B$ "IpxCreateAdapterConfigurationPort", 0]
[Sz_Win32ApiFcn_IpxDeleteAdapterConfigurationPort: B$ "IpxDeleteAdapterConfigurationPort", 0]
[Sz_Win32ApiFcn_IpxGetOverlappedResult: B$ "IpxGetOverlappedResult", 0]
[Sz_Win32ApiFcn_IpxGetQueuedAdapterConfigurationStatus: B$ "IpxGetQueuedAdapterConfigurationStatus", 0]
[Sz_Win32ApiFcn_IpxGetQueuedCompletionStatus: B$ "IpxGetQueuedCompletionStatus", 0]
[Sz_Win32ApiFcn_IpxPostQueuedCompletionStatus: B$ "IpxPostQueuedCompletionStatus", 0]
[Sz_Win32ApiFcn_IpxRecvPacket: B$ "IpxRecvPacket", 0]
[Sz_Win32ApiFcn_IpxSendPacket: B$ "IpxSendPacket", 0]
[Sz_Win32ApiFcn_IpxWanCreateAdapterConfigurationPort: B$ "IpxWanCreateAdapterConfigurationPort", 0]
[Sz_Win32ApiFcn_IpxWanQueryInactivityTimer: B$ "IpxWanQueryInactivityTimer", 0]
[Sz_Win32ApiFcn_IpxWanSetAdapterConfiguration: B$ "IpxWanSetAdapterConfiguration", 0]
[Sz_Win32ApiFcn_IsAccelerator: B$ "IsAccelerator", 0]
[Sz_Win32ApiFcn_IsAsyncMoniker: B$ "IsAsyncMoniker", 0]
[Sz_Win32ApiFcn_IsBadBoundedStringPtr: B$ "IsBadBoundedStringPtr", 0]
[Sz_Win32ApiFcn_IsBadCodePtr: B$ "IsBadCodePtr", 0]
[Sz_Win32ApiFcn_IsBadHugeReadPtr: B$ "IsBadHugeReadPtr", 0]
[Sz_Win32ApiFcn_IsBadHugeWritePtr: B$ "IsBadHugeWritePtr", 0]
[Sz_Win32ApiFcn_IsBadReadPtr: B$ "IsBadReadPtr", 0]
[Sz_Win32ApiFcn_IsBadStringPtrA: B$ "IsBadStringPtrA", 0]
[Sz_Win32ApiFcn_IsBadWritePtr: B$ "IsBadWritePtr", 0]
[Sz_Win32ApiFcn_IsCharAlphaA: B$ "IsCharAlphaA", 0]
[Sz_Win32ApiFcn_IsCharAlphaNumericA: B$ "IsCharAlphaNumericA", 0]
[Sz_Win32ApiFcn_IsCharLowerA: B$ "IsCharLowerA", 0]
[Sz_Win32ApiFcn_IsCharUpperA: B$ "IsCharUpperA", 0]
[Sz_Win32ApiFcn_IsChicago: B$ "IsChicago", 0]
[Sz_Win32ApiFcn_IsChild: B$ "IsChild", 0]
[Sz_Win32ApiFcn_IsClipboardFormatAvailable: B$ "IsClipboardFormatAvailable", 0]
[Sz_Win32ApiFcn_IsColorProfileTagPresent: B$ "IsColorProfileTagPresent", 0]
[Sz_Win32ApiFcn_IsColorProfileValid: B$ "IsColorProfileValid", 0]
[Sz_Win32ApiFcn_IsDBCSLeadByte: B$ "IsDBCSLeadByte", 0]
[Sz_Win32ApiFcn_IsDBCSLeadByteEx: B$ "IsDBCSLeadByteEx", 0]
[Sz_Win32ApiFcn_IsDebuggerPresent: B$ "IsDebuggerPresent", 0]
[Sz_Win32ApiFcn_IsDialogMessageA: B$ "IsDialogMessageA", 0]
[Sz_Win32ApiFcn_IsDlgButtonChecked: B$ "IsDlgButtonChecked", 0]
[Sz_Win32ApiFcn_IsEqualGUID: B$ "IsEqualGUID", 0]
[Sz_Win32ApiFcn_IsHostInProxyBypassList: B$ "IsHostInProxyBypassList", 0]
[Sz_Win32ApiFcn_IsIconic: B$ "IsIconic", 0]
[Sz_Win32ApiFcn_IsLoggingEnabledA: B$ "IsLoggingEnabledA", 0]
[Sz_Win32ApiFcn_IsMenu: B$ "IsMenu", 0]
[Sz_Win32ApiFcn_IsPenEvent: B$ "IsPenEvent", 0]
[Sz_Win32ApiFcn_IsPixelFormatValid: B$ "IsPixelFormatValid", 0]
[Sz_Win32ApiFcn_IsProcessorFeaturePresent: B$ "IsProcessorFeaturePresent", 0]
[Sz_Win32ApiFcn_IsRectEmpty: B$ "IsRectEmpty", 0]
[Sz_Win32ApiFcn_IsTextUnicode: B$ "IsTextUnicode", 0]
[Sz_Win32ApiFcn_IsTokenRestricted: B$ "IsTokenRestricted", 0]
[Sz_Win32ApiFcn_IsUserAdmin: B$ "IsUserAdmin", 0]
[Sz_Win32ApiFcn_IsValidAcl: B$ "IsValidAcl", 0]
[Sz_Win32ApiFcn_IsValidCodePage: B$ "IsValidCodePage", 0]
[Sz_Win32ApiFcn_IsValidIid: B$ "IsValidIid", 0]
[Sz_Win32ApiFcn_IsValidInterface: B$ "IsValidInterface", 0]
[Sz_Win32ApiFcn_IsValidLocale: B$ "IsValidLocale", 0]
[Sz_Win32ApiFcn_IsValidPtrIn: B$ "IsValidPtrIn", 0]
[Sz_Win32ApiFcn_IsValidPtrOut: B$ "IsValidPtrOut", 0]
[Sz_Win32ApiFcn_IsValidSecurityDescriptor: B$ "IsValidSecurityDescriptor", 0]
[Sz_Win32ApiFcn_IsValidSid: B$ "IsValidSid", 0]
[Sz_Win32ApiFcn_IsValidURL: B$ "IsValidURL", 0]
[Sz_Win32ApiFcn_IsWindow: B$ "IsWindow", 0]
[Sz_Win32ApiFcn_IsWindowEnabled: B$ "IsWindowEnabled", 0]
[Sz_Win32ApiFcn_IsWindowUnicode: B$ "IsWindowUnicode", 0]
[Sz_Win32ApiFcn_IsWindowVisible: B$ "IsWindowVisible", 0]
[Sz_Win32ApiFcn_IsZoomed: B$ "IsZoomed", 0]
[Sz_Win32ApiFcn_IUnknown_AddRef_Proxy: B$ "IUnknown_AddRef_Proxy", 0]
[Sz_Win32ApiFcn_IUnknown_QueryInterface_Proxy: B$ "IUnknown_QueryInterface_Proxy", 0]
[Sz_Win32ApiFcn_IUnknown_Release_Proxy: B$ "IUnknown_Release_Proxy", 0]
[Sz_Win32ApiFcn_joy32Message: B$ "joy32Message", 0]
[Sz_Win32ApiFcn_joyConfigChanged: B$ "joyConfigChanged", 0]
[Sz_Win32ApiFcn_joyGetDevCapsA: B$ "joyGetDevCapsA", 0]
[Sz_Win32ApiFcn_joyGetNumDevs: B$ "joyGetNumDevs", 0]
[Sz_Win32ApiFcn_joyGetPos: B$ "joyGetPos", 0]
[Sz_Win32ApiFcn_joyGetPosEx: B$ "joyGetPosEx", 0]
[Sz_Win32ApiFcn_joyGetThreshold: B$ "joyGetThreshold", 0]
[Sz_Win32ApiFcn_joyReleaseCapture: B$ "joyReleaseCapture", 0]
[Sz_Win32ApiFcn_joySetCapture: B$ "joySetCapture", 0]
[Sz_Win32ApiFcn_joySetThreshold: B$ "joySetThreshold", 0]
[Sz_Win32ApiFcn_K32Thk1632Epilog: B$ "K32Thk1632Epilog", 0]
[Sz_Win32ApiFcn_K32Thk1632Prolog: B$ "K32Thk1632Prolog", 0]
[Sz_Win32ApiFcn_keybd_event: B$ "keybd_event", 0]
[Sz_Win32ApiFcn_KeyDown: B$ "KeyDown", 0]
[Sz_Win32ApiFcn_KillSystemTimer: B$ "KillSystemTimer", 0]
[Sz_Win32ApiFcn_KillTimer: B$ "KillTimer", 0]
[Sz_Win32ApiFcn_LateAllocateSurfaceMem: B$ "LateAllocateSurfaceMem", 0]
[Sz_Win32ApiFcn_LaunchWizard: B$ "LaunchWizard", 0]
[Sz_Win32ApiFcn_LBItemFromPt: B$ "LBItemFromPt", 0]
[Sz_Win32ApiFcn_LCMapStringA: B$ "LCMapStringA", 0]
[Sz_Win32ApiFcn_LdapDllInit: B$ "LdapDllInit", 0]
[Sz_Win32ApiFcn_LeaveCriticalSection: B$ "LeaveCriticalSection", 0]
[Sz_Win32ApiFcn_length3: B$ "length3", 0]
[Sz_Win32ApiFcn_LHashValOfNameSysA: B$ "LHashValOfNameSysA", 0]
[Sz_Win32ApiFcn_LibMain: B$ "LibMain", 0]
[Sz_Win32ApiFcn_lineAccept: B$ "lineAccept", 0]
[Sz_Win32ApiFcn_lineAddProviderA: B$ "lineAddProviderA", 0]
[Sz_Win32ApiFcn_lineAddToConference: B$ "lineAddToConference", 0]
[Sz_Win32ApiFcn_lineAgentSpecific: B$ "lineAgentSpecific", 0]
[Sz_Win32ApiFcn_lineAnswer: B$ "lineAnswer", 0]
[Sz_Win32ApiFcn_lineBlindTransferA: B$ "lineBlindTransferA", 0]
[Sz_Win32ApiFcn_lineClose: B$ "lineClose", 0]
[Sz_Win32ApiFcn_lineCompleteCall: B$ "lineCompleteCall", 0]
[Sz_Win32ApiFcn_lineCompleteTransfer: B$ "lineCompleteTransfer", 0]
[Sz_Win32ApiFcn_lineConfigDialogA: B$ "lineConfigDialogA", 0]
[Sz_Win32ApiFcn_lineConfigDialogEditA: B$ "lineConfigDialogEditA", 0]
[Sz_Win32ApiFcn_lineConfigProvider: B$ "lineConfigProvider", 0]
[Sz_Win32ApiFcn_LineDDA: B$ "LineDDA", 0]
[Sz_Win32ApiFcn_lineDeallocateCall: B$ "lineDeallocateCall", 0]
[Sz_Win32ApiFcn_lineDevSpecific: B$ "lineDevSpecific", 0]
[Sz_Win32ApiFcn_lineDevSpecificFeature: B$ "lineDevSpecificFeature", 0]
[Sz_Win32ApiFcn_lineDialA: B$ "lineDialA", 0]
[Sz_Win32ApiFcn_lineDrop: B$ "lineDrop", 0]
[Sz_Win32ApiFcn_lineForwardA: B$ "lineForwardA", 0]
[Sz_Win32ApiFcn_lineGatherDigitsA: B$ "lineGatherDigitsA", 0]
[Sz_Win32ApiFcn_lineGenerateDigitsA: B$ "lineGenerateDigitsA", 0]
[Sz_Win32ApiFcn_lineGenerateTone: B$ "lineGenerateTone", 0]
[Sz_Win32ApiFcn_lineGetAddressCapsA: B$ "lineGetAddressCapsA", 0]
[Sz_Win32ApiFcn_lineGetAddressIDA: B$ "lineGetAddressIDA", 0]
[Sz_Win32ApiFcn_lineGetAddressStatusA: B$ "lineGetAddressStatusA", 0]
[Sz_Win32ApiFcn_lineGetAgentActivityListA: B$ "lineGetAgentActivityListA", 0]
[Sz_Win32ApiFcn_lineGetAgentCapsA: B$ "lineGetAgentCapsA", 0]
[Sz_Win32ApiFcn_lineGetAgentGroupListA: B$ "lineGetAgentGroupListA", 0]
[Sz_Win32ApiFcn_lineGetAgentStatusA: B$ "lineGetAgentStatusA", 0]
[Sz_Win32ApiFcn_lineGetAppPriorityA: B$ "lineGetAppPriorityA", 0]
[Sz_Win32ApiFcn_lineGetCallInfoA: B$ "lineGetCallInfoA", 0]
[Sz_Win32ApiFcn_lineGetCallStatus: B$ "lineGetCallStatus", 0]
[Sz_Win32ApiFcn_lineGetConfRelatedCalls: B$ "lineGetConfRelatedCalls", 0]
[Sz_Win32ApiFcn_lineGetCountryA: B$ "lineGetCountryA", 0]
[Sz_Win32ApiFcn_lineGetDevCapsA: B$ "lineGetDevCapsA", 0]
[Sz_Win32ApiFcn_lineGetDevConfigA: B$ "lineGetDevConfigA", 0]
[Sz_Win32ApiFcn_lineGetIconA: B$ "lineGetIconA", 0]
[Sz_Win32ApiFcn_lineGetIDA: B$ "lineGetIDA", 0]
[Sz_Win32ApiFcn_lineGetLineDevStatusA: B$ "lineGetLineDevStatusA", 0]
[Sz_Win32ApiFcn_lineGetMessage: B$ "lineGetMessage", 0]
[Sz_Win32ApiFcn_lineGetNewCalls: B$ "lineGetNewCalls", 0]
[Sz_Win32ApiFcn_lineGetNumRings: B$ "lineGetNumRings", 0]
[Sz_Win32ApiFcn_lineGetProviderListA: B$ "lineGetProviderListA", 0]
[Sz_Win32ApiFcn_lineGetRequestA: B$ "lineGetRequestA", 0]
[Sz_Win32ApiFcn_lineGetStatusMessages: B$ "lineGetStatusMessages", 0]
[Sz_Win32ApiFcn_lineGetTranslateCapsA: B$ "lineGetTranslateCapsA", 0]
[Sz_Win32ApiFcn_lineHandoffA: B$ "lineHandoffA", 0]
[Sz_Win32ApiFcn_lineHold: B$ "lineHold", 0]
[Sz_Win32ApiFcn_lineInitialize: B$ "lineInitialize", 0]
[Sz_Win32ApiFcn_lineInitializeExA: B$ "lineInitializeExA", 0]
[Sz_Win32ApiFcn_lineMakeCallA: B$ "lineMakeCallA", 0]
[Sz_Win32ApiFcn_lineMonitorDigits: B$ "lineMonitorDigits", 0]
[Sz_Win32ApiFcn_lineMonitorMedia: B$ "lineMonitorMedia", 0]
[Sz_Win32ApiFcn_lineMonitorTones: B$ "lineMonitorTones", 0]
[Sz_Win32ApiFcn_lineNegotiateAPIVersion: B$ "lineNegotiateAPIVersion", 0]
[Sz_Win32ApiFcn_lineNegotiateExtVersion: B$ "lineNegotiateExtVersion", 0]
[Sz_Win32ApiFcn_lineOpenA: B$ "lineOpenA", 0]
[Sz_Win32ApiFcn_lineParkA: B$ "lineParkA", 0]
[Sz_Win32ApiFcn_linePickupA: B$ "linePickupA", 0]
[Sz_Win32ApiFcn_linePrepareAddToConferenceA: B$ "linePrepareAddToConferenceA", 0]
[Sz_Win32ApiFcn_lineProxyMessage: B$ "lineProxyMessage", 0]
[Sz_Win32ApiFcn_lineProxyResponse: B$ "lineProxyResponse", 0]
[Sz_Win32ApiFcn_lineRedirectA: B$ "lineRedirectA", 0]
[Sz_Win32ApiFcn_lineRegisterRequestRecipient: B$ "lineRegisterRequestRecipient", 0]
[Sz_Win32ApiFcn_lineReleaseUserUserInfo: B$ "lineReleaseUserUserInfo", 0]
[Sz_Win32ApiFcn_lineRemoveFromConference: B$ "lineRemoveFromConference", 0]
[Sz_Win32ApiFcn_lineRemoveProvider: B$ "lineRemoveProvider", 0]
[Sz_Win32ApiFcn_lineSecureCall: B$ "lineSecureCall", 0]
[Sz_Win32ApiFcn_lineSendUserUserInfo: B$ "lineSendUserUserInfo", 0]
[Sz_Win32ApiFcn_lineSetAgentActivity: B$ "lineSetAgentActivity", 0]
[Sz_Win32ApiFcn_lineSetAgentGroup: B$ "lineSetAgentGroup", 0]
[Sz_Win32ApiFcn_lineSetAgentState: B$ "lineSetAgentState", 0]
[Sz_Win32ApiFcn_lineSetAppPriorityA: B$ "lineSetAppPriorityA", 0]
[Sz_Win32ApiFcn_lineSetAppSpecific: B$ "lineSetAppSpecific", 0]
[Sz_Win32ApiFcn_lineSetCallData: B$ "lineSetCallData", 0]
[Sz_Win32ApiFcn_lineSetCallParams: B$ "lineSetCallParams", 0]
[Sz_Win32ApiFcn_lineSetCallPrivilege: B$ "lineSetCallPrivilege", 0]
[Sz_Win32ApiFcn_lineSetCallQualityOfService: B$ "lineSetCallQualityOfService", 0]
[Sz_Win32ApiFcn_lineSetCallTreatment: B$ "lineSetCallTreatment", 0]
[Sz_Win32ApiFcn_lineSetCurrentLocation: B$ "lineSetCurrentLocation", 0]
[Sz_Win32ApiFcn_lineSetDevConfigA: B$ "lineSetDevConfigA", 0]
[Sz_Win32ApiFcn_lineSetLineDevStatus: B$ "lineSetLineDevStatus", 0]
[Sz_Win32ApiFcn_lineSetMediaControl: B$ "lineSetMediaControl", 0]
[Sz_Win32ApiFcn_lineSetMediaMode: B$ "lineSetMediaMode", 0]
[Sz_Win32ApiFcn_lineSetNumRings: B$ "lineSetNumRings", 0]
[Sz_Win32ApiFcn_lineSetStatusMessages: B$ "lineSetStatusMessages", 0]
[Sz_Win32ApiFcn_lineSetTerminal: B$ "lineSetTerminal", 0]
[Sz_Win32ApiFcn_lineSetTollListA: B$ "lineSetTollListA", 0]
[Sz_Win32ApiFcn_lineSetupConferenceA: B$ "lineSetupConferenceA", 0]
[Sz_Win32ApiFcn_lineSetupTransferA: B$ "lineSetupTransferA", 0]
[Sz_Win32ApiFcn_lineShutdown: B$ "lineShutdown", 0]
[Sz_Win32ApiFcn_lineSwapHold: B$ "lineSwapHold", 0]
[Sz_Win32ApiFcn_LineTo: B$ "LineTo", 0]
[Sz_Win32ApiFcn_lineTranslateAddressA: B$ "lineTranslateAddressA", 0]
[Sz_Win32ApiFcn_lineTranslateDialogA: B$ "lineTranslateDialogA", 0]
[Sz_Win32ApiFcn_lineUncompleteCall: B$ "lineUncompleteCall", 0]
[Sz_Win32ApiFcn_lineUnhold: B$ "lineUnhold", 0]
[Sz_Win32ApiFcn_lineUnparkA: B$ "lineUnparkA", 0]
[Sz_Win32ApiFcn_listen: B$ "listen", 0]
[Sz_Win32ApiFcn_LoadAcceleratorsA: B$ "LoadAcceleratorsA", 0]
[Sz_Win32ApiFcn_LoadAlterBitmap: B$ "LoadAlterBitmap", 0]
[Sz_Win32ApiFcn_LoadBitmapA: B$ "LoadBitmapA", 0]
[Sz_Win32ApiFcn_LoadCursorA: B$ "LoadCursorA", 0]
[Sz_Win32ApiFcn_LoadCursorFromFileA: B$ "LoadCursorFromFileA", 0]
[Sz_Win32ApiFcn_LoadIconA: B$ "LoadIconA", 0]
[Sz_Win32ApiFcn_LoadIFilter: B$ "LoadIFilter", 0]
[Sz_Win32ApiFcn_LoadImageA: B$ "LoadImageA", 0]
[Sz_Win32ApiFcn_LoadKeyboardLayoutA: B$ "LoadKeyboardLayoutA", 0]
[Sz_Win32ApiFcn_LoadLibraryA: B$ "LoadLibraryA", 0]
[Sz_Win32ApiFcn_LoadLibraryExA: B$ "LoadLibraryExA", 0]
[Sz_Win32ApiFcn_LoadMenuA: B$ "LoadMenuA", 0]
[Sz_Win32ApiFcn_LoadMenuIndirectA: B$ "LoadMenuIndirectA", 0]
[Sz_Win32ApiFcn_LoadModule: B$ "LoadModule", 0]
[Sz_Win32ApiFcn_LoadPerfCounterTextStringsA: B$ "LoadPerfCounterTextStringsA", 0]
[Sz_Win32ApiFcn_LoadPrinterDriver: B$ "LoadPrinterDriver", 0]
[Sz_Win32ApiFcn_LoadPwdDLL: B$ "LoadPwdDLL", 0]
[Sz_Win32ApiFcn_LoadRegTypeLib: B$ "LoadRegTypeLib", 0]
[Sz_Win32ApiFcn_LoadResource: B$ "LoadResource", 0]
[Sz_Win32ApiFcn_LoadStringA: B$ "LoadStringA", 0]
[Sz_Win32ApiFcn_LoadTypeLib: B$ "LoadTypeLib", 0]
[Sz_Win32ApiFcn_LoadTypeLibEx: B$ "LoadTypeLibEx", 0]
[Sz_Win32ApiFcn_LoadUrlCacheContent: B$ "LoadUrlCacheContent", 0]
[Sz_Win32ApiFcn_LocalAlloc: B$ "LocalAlloc", 0]
[Sz_Win32ApiFcn_LocalCompact: B$ "LocalCompact", 0]
[Sz_Win32ApiFcn_LocalFileTimeToFileTime: B$ "LocalFileTimeToFileTime", 0]
[Sz_Win32ApiFcn_LocalFlags: B$ "LocalFlags", 0]
[Sz_Win32ApiFcn_LocalFree: B$ "LocalFree", 0]
[Sz_Win32ApiFcn_LocalHandle: B$ "LocalHandle", 0]
[Sz_Win32ApiFcn_LocalLock: B$ "LocalLock", 0]
[Sz_Win32ApiFcn_LocalReAlloc: B$ "LocalReAlloc", 0]
[Sz_Win32ApiFcn_LocalShrink: B$ "LocalShrink", 0]
[Sz_Win32ApiFcn_LocalSize: B$ "LocalSize", 0]
[Sz_Win32ApiFcn_LocalUnlock: B$ "LocalUnlock", 0]
[Sz_Win32ApiFcn_LocateCatalogsA: B$ "LocateCatalogsA", 0]
[Sz_Win32ApiFcn_LockFile: B$ "LockFile", 0]
[Sz_Win32ApiFcn_LockFileEx: B$ "LockFileEx", 0]
[Sz_Win32ApiFcn_LockResource: B$ "LockResource", 0]
[Sz_Win32ApiFcn_LockServiceDatabase: B$ "LockServiceDatabase", 0]
[Sz_Win32ApiFcn_LockWindowUpdate: B$ "LockWindowUpdate", 0]
[Sz_Win32ApiFcn_LockWorkStation: B$ "LockWorkStation", 0]
[Sz_Win32ApiFcn_LogErrorA: B$ "LogErrorA", 0]
[Sz_Win32ApiFcn_LogEventA: B$ "LogEventA", 0]
[Sz_Win32ApiFcn_LoginCabinet: B$ "LoginCabinet", 0]
[Sz_Win32ApiFcn_LogonUserA: B$ "LogonUserA", 0]
[Sz_Win32ApiFcn_long_array_from_ndr: B$ "long_array_from_ndr", 0]
[Sz_Win32ApiFcn_long_from_ndr: B$ "long_from_ndr", 0]
[Sz_Win32ApiFcn_long_from_ndr_temp: B$ "long_from_ndr_temp", 0]
[Sz_Win32ApiFcn_LookupAccountNameA: B$ "LookupAccountNameA", 0]
[Sz_Win32ApiFcn_LookupAccountSidA: B$ "LookupAccountSidA", 0]
[Sz_Win32ApiFcn_LookupIconIdFromDirectory: B$ "LookupIconIdFromDirectory", 0]
[Sz_Win32ApiFcn_LookupIconIdFromDirectoryEx: B$ "LookupIconIdFromDirectoryEx", 0]
[Sz_Win32ApiFcn_LookupPrivilegeDisplayNameA: B$ "LookupPrivilegeDisplayNameA", 0]
[Sz_Win32ApiFcn_LookupPrivilegeNameA: B$ "LookupPrivilegeNameA", 0]
[Sz_Win32ApiFcn_LookupPrivilegeValueA: B$ "LookupPrivilegeValueA", 0]
[Sz_Win32ApiFcn_LookupSecurityDescriptorPartsA: B$ "LookupSecurityDescriptorPartsA", 0]
[Sz_Win32ApiFcn_LookUpStringInTable: B$ "LookUpStringInTable", 0]
[Sz_Win32ApiFcn_LPropCompareProp: B$ "LPropCompareProp", 0]
[Sz_Win32ApiFcn_LPSAFEARRAY_Marshal: B$ "LPSAFEARRAY_Marshal", 0]
[Sz_Win32ApiFcn_LPSAFEARRAY_Size: B$ "LPSAFEARRAY_Size", 0]
[Sz_Win32ApiFcn_LPSAFEARRAY_Unmarshal: B$ "LPSAFEARRAY_Unmarshal", 0]
[Sz_Win32ApiFcn_LPSAFEARRAY_UserFree: B$ "LPSAFEARRAY_UserFree", 0]
[Sz_Win32ApiFcn_LPSAFEARRAY_UserMarshal: B$ "LPSAFEARRAY_UserMarshal", 0]
[Sz_Win32ApiFcn_LPSAFEARRAY_UserSize: B$ "LPSAFEARRAY_UserSize", 0]
[Sz_Win32ApiFcn_LPSAFEARRAY_UserUnmarshal: B$ "LPSAFEARRAY_UserUnmarshal", 0]
[Sz_Win32ApiFcn_LPtoDP: B$ "LPtoDP", 0]
[Sz_Win32ApiFcn_LpValFindProp: B$ "LpValFindProp", 0]
[Sz_Win32ApiFcn_LresultFromObject: B$ "LresultFromObject", 0]
[Sz_Win32ApiFcn_LsaAddAccountRights: B$ "LsaAddAccountRights", 0]
[Sz_Win32ApiFcn_LsaAddPrivilegesToAccount: B$ "LsaAddPrivilegesToAccount", 0]
[Sz_Win32ApiFcn_LsaClearAuditLog: B$ "LsaClearAuditLog", 0]
[Sz_Win32ApiFcn_LsaClose: B$ "LsaClose", 0]
[Sz_Win32ApiFcn_LsaCreateAccount: B$ "LsaCreateAccount", 0]
[Sz_Win32ApiFcn_LsaCreateSecret: B$ "LsaCreateSecret", 0]
[Sz_Win32ApiFcn_LsaCreateTrustedDomain: B$ "LsaCreateTrustedDomain", 0]
[Sz_Win32ApiFcn_LsaCreateTrustedDomainEx: B$ "LsaCreateTrustedDomainEx", 0]
[Sz_Win32ApiFcn_LsaDelete: B$ "LsaDelete", 0]
[Sz_Win32ApiFcn_LsaDeleteTrustedDomain: B$ "LsaDeleteTrustedDomain", 0]
[Sz_Win32ApiFcn_LsaEnumerateAccountRights: B$ "LsaEnumerateAccountRights", 0]
[Sz_Win32ApiFcn_LsaEnumerateAccounts: B$ "LsaEnumerateAccounts", 0]
[Sz_Win32ApiFcn_LsaEnumerateAccountsWithUserRight: B$ "LsaEnumerateAccountsWithUserRight", 0]
[Sz_Win32ApiFcn_LsaEnumeratePrivileges: B$ "LsaEnumeratePrivileges", 0]
[Sz_Win32ApiFcn_LsaEnumeratePrivilegesOfAccount: B$ "LsaEnumeratePrivilegesOfAccount", 0]
[Sz_Win32ApiFcn_LsaEnumerateTrustedDomains: B$ "LsaEnumerateTrustedDomains", 0]
[Sz_Win32ApiFcn_LsaEnumerateTrustedDomainsEx: B$ "LsaEnumerateTrustedDomainsEx", 0]
[Sz_Win32ApiFcn_LsaFreeMemory: B$ "LsaFreeMemory", 0]
[Sz_Win32ApiFcn_LsaGetQuotasForAccount: B$ "LsaGetQuotasForAccount", 0]
[Sz_Win32ApiFcn_LsaGetSystemAccessAccount: B$ "LsaGetSystemAccessAccount", 0]
[Sz_Win32ApiFcn_LsaGetUserName: B$ "LsaGetUserName", 0]
[Sz_Win32ApiFcn_LsaICLookupNames: B$ "LsaICLookupNames", 0]
[Sz_Win32ApiFcn_LsaICLookupSids: B$ "LsaICLookupSids", 0]
[Sz_Win32ApiFcn_LsaIGetTrustedDomainAuthInfoBlobs: B$ "LsaIGetTrustedDomainAuthInfoBlobs", 0]
[Sz_Win32ApiFcn_LsaISetTrustedDomainAuthInfoBlobs: B$ "LsaISetTrustedDomainAuthInfoBlobs", 0]
[Sz_Win32ApiFcn_LsaLookupNames: B$ "LsaLookupNames", 0]
[Sz_Win32ApiFcn_LsaLookupPrivilegeDisplayName: B$ "LsaLookupPrivilegeDisplayName", 0]
[Sz_Win32ApiFcn_LsaLookupPrivilegeName: B$ "LsaLookupPrivilegeName", 0]
[Sz_Win32ApiFcn_LsaLookupPrivilegeValue: B$ "LsaLookupPrivilegeValue", 0]
[Sz_Win32ApiFcn_LsaLookupSids: B$ "LsaLookupSids", 0]
[Sz_Win32ApiFcn_LsaNtStatusToWinError: B$ "LsaNtStatusToWinError", 0]
[Sz_Win32ApiFcn_LsaOpenAccount: B$ "LsaOpenAccount", 0]
[Sz_Win32ApiFcn_LsaOpenPolicy: B$ "LsaOpenPolicy", 0]
[Sz_Win32ApiFcn_LsaOpenSecret: B$ "LsaOpenSecret", 0]
[Sz_Win32ApiFcn_LsaOpenTrustedDomain: B$ "LsaOpenTrustedDomain", 0]
[Sz_Win32ApiFcn_LsaQueryDomainInformationPolicy: B$ "LsaQueryDomainInformationPolicy", 0]
[Sz_Win32ApiFcn_LsaQueryInformationPolicy: B$ "LsaQueryInformationPolicy", 0]
[Sz_Win32ApiFcn_LsaQueryInfoTrustedDomain: B$ "LsaQueryInfoTrustedDomain", 0]
[Sz_Win32ApiFcn_LsaQueryLocalInformationPolicy: B$ "LsaQueryLocalInformationPolicy", 0]
[Sz_Win32ApiFcn_LsaQuerySecret: B$ "LsaQuerySecret", 0]
[Sz_Win32ApiFcn_LsaQuerySecurityObject: B$ "LsaQuerySecurityObject", 0]
[Sz_Win32ApiFcn_LsaQueryTrustedDomainInfo: B$ "LsaQueryTrustedDomainInfo", 0]
[Sz_Win32ApiFcn_LsaQueryTrustedDomainInfoByName: B$ "LsaQueryTrustedDomainInfoByName", 0]
[Sz_Win32ApiFcn_LsaRemoveAccountRights: B$ "LsaRemoveAccountRights", 0]
[Sz_Win32ApiFcn_LsaRemovePrivilegesFromAccount: B$ "LsaRemovePrivilegesFromAccount", 0]
[Sz_Win32ApiFcn_LsaRetrievePrivateData: B$ "LsaRetrievePrivateData", 0]
[Sz_Win32ApiFcn_LsaSetDomainInformationPolicy: B$ "LsaSetDomainInformationPolicy", 0]
[Sz_Win32ApiFcn_LsaSetInformationPolicy: B$ "LsaSetInformationPolicy", 0]
[Sz_Win32ApiFcn_LsaSetInformationTrustedDomain: B$ "LsaSetInformationTrustedDomain", 0]
[Sz_Win32ApiFcn_LsaSetLocalInformationPolicy: B$ "LsaSetLocalInformationPolicy", 0]
[Sz_Win32ApiFcn_LsaSetQuotasForAccount: B$ "LsaSetQuotasForAccount", 0]
[Sz_Win32ApiFcn_LsaSetSecret: B$ "LsaSetSecret", 0]
[Sz_Win32ApiFcn_LsaSetSecurityObject: B$ "LsaSetSecurityObject", 0]
[Sz_Win32ApiFcn_LsaSetSystemAccessAccount: B$ "LsaSetSystemAccessAccount", 0]
[Sz_Win32ApiFcn_LsaSetTrustedDomainInfoByName: B$ "LsaSetTrustedDomainInfoByName", 0]
[Sz_Win32ApiFcn_LsaSetTrustedDomainInformation: B$ "LsaSetTrustedDomainInformation", 0]
[Sz_Win32ApiFcn_LsaStorePrivateData: B$ "LsaStorePrivateData", 0]
[Sz_Win32ApiFcn_LSEnumProviders: B$ "LSEnumProviders", 0]
[Sz_Win32ApiFcn_LSFreeHandle: B$ "LSFreeHandle", 0]
[Sz_Win32ApiFcn_LSGetMessage: B$ "LSGetMessage", 0]
[Sz_Win32ApiFcn_LSInstall: B$ "LSInstall", 0]
[Sz_Win32ApiFcn_LSLicenseUnitsGet: B$ "LSLicenseUnitsGet", 0]
[Sz_Win32ApiFcn_LSLicenseUnitsSet: B$ "LSLicenseUnitsSet", 0]
[Sz_Win32ApiFcn_LSQuery: B$ "LSQuery", 0]
[Sz_Win32ApiFcn_LSRelease: B$ "LSRelease", 0]
[Sz_Win32ApiFcn_LSRequest: B$ "LSRequest", 0]
[Sz_Win32ApiFcn_lstrcatA: B$ "lstrcatA", 0]
[Sz_Win32ApiFcn_lstrcmpA: B$ "lstrcmpA", 0]
[Sz_Win32ApiFcn_lstrcmpiA: B$ "lstrcmpiA", 0]
[Sz_Win32ApiFcn_lstrcpyA: B$ "lstrcpyA", 0]
[Sz_Win32ApiFcn_lstrcpynA: B$ "lstrcpynA", 0]
[Sz_Win32ApiFcn_lstrlenA: B$ "lstrlenA", 0]
[Sz_Win32ApiFcn_LSUpdate: B$ "LSUpdate", 0]
[Sz_Win32ApiFcn_LZClose: B$ "LZClose", 0]
[Sz_Win32ApiFcn_LZCopy: B$ "LZCopy", 0]
[Sz_Win32ApiFcn_LZDone: B$ "LZDone", 0]
[Sz_Win32ApiFcn_LZInit: B$ "LZInit", 0]
[Sz_Win32ApiFcn_LZOpenFileA: B$ "LZOpenFileA", 0]
[Sz_Win32ApiFcn_LZRead: B$ "LZRead", 0]
[Sz_Win32ApiFcn_LZSeek: B$ "LZSeek", 0]
[Sz_Win32ApiFcn_LZStart: B$ "LZStart", 0]
[Sz_Win32ApiFcn_m_popmatrix: B$ "m_popmatrix", 0]
[Sz_Win32ApiFcn_m_pushmatrix: B$ "m_pushmatrix", 0]
[Sz_Win32ApiFcn_m_scale: B$ "m_scale", 0]
[Sz_Win32ApiFcn_m_translate: B$ "m_translate", 0]
[Sz_Win32ApiFcn_m_xformpt: B$ "m_xformpt", 0]
[Sz_Win32ApiFcn_m_xformptonly: B$ "m_xformptonly", 0]
[Sz_Win32ApiFcn_MakeAbsoluteSD: B$ "MakeAbsoluteSD", 0]
[Sz_Win32ApiFcn_MakeDragList: B$ "MakeDragList", 0]
[Sz_Win32ApiFcn_makeModelPtr: B$ "makeModelPtr", 0]
[Sz_Win32ApiFcn_MakeSelfRelativeSD: B$ "MakeSelfRelativeSD", 0]
[Sz_Win32ApiFcn_MakeSureDirectoryPathExists: B$ "MakeSureDirectoryPathExists", 0]
[Sz_Win32ApiFcn_ManageGroups: B$ "ManageGroups", 0]
[Sz_Win32ApiFcn_ManageSources: B$ "ManageSources", 0]
[Sz_Win32ApiFcn_ManageTests: B$ "ManageTests", 0]
[Sz_Win32ApiFcn_MapAndLoad: B$ "MapAndLoad", 0]
[Sz_Win32ApiFcn_MapDebugInformation: B$ "MapDebugInformation", 0]
[Sz_Win32ApiFcn_MapDialogRect: B$ "MapDialogRect", 0]
[Sz_Win32ApiFcn_MapFileAndCheckSumA: B$ "MapFileAndCheckSumA", 0]
[Sz_Win32ApiFcn_MapGenericMask: B$ "MapGenericMask", 0]
[Sz_Win32ApiFcn_MAPIAdminProfiles: B$ "MAPIAdminProfiles", 0]
[Sz_Win32ApiFcn_MAPIAllocateBuffer: B$ "MAPIAllocateBuffer", 0]
[Sz_Win32ApiFcn_MAPIAllocateMore: B$ "MAPIAllocateMore", 0]
[Sz_Win32ApiFcn_MAPIDeinitIdle: B$ "MAPIDeinitIdle", 0]
[Sz_Win32ApiFcn_MAPIFreeBuffer: B$ "MAPIFreeBuffer", 0]
[Sz_Win32ApiFcn_MAPIGetDefaultMalloc: B$ "MAPIGetDefaultMalloc", 0]
[Sz_Win32ApiFcn_MAPIInitialize: B$ "MAPIInitialize", 0]
[Sz_Win32ApiFcn_MAPIInitIdle: B$ "MAPIInitIdle", 0]
[Sz_Win32ApiFcn_MAPILogonEx: B$ "MAPILogonEx", 0]
[Sz_Win32ApiFcn_MAPIOpenFormMgr: B$ "MAPIOpenFormMgr", 0]
[Sz_Win32ApiFcn_MAPIOpenLocalFormContainer: B$ "MAPIOpenLocalFormContainer", 0]
[Sz_Win32ApiFcn_MAPIUninitialize: B$ "MAPIUninitialize", 0]
[Sz_Win32ApiFcn_MapLS: B$ "MapLS", 0]
[Sz_Win32ApiFcn_MapSL: B$ "MapSL", 0]
[Sz_Win32ApiFcn_MapSLFix: B$ "MapSLFix", 0]
[Sz_Win32ApiFcn_MapStorageSCode: B$ "MapStorageSCode", 0]
[Sz_Win32ApiFcn_MapViewOfFile: B$ "MapViewOfFile", 0]
[Sz_Win32ApiFcn_MapViewOfFileEx: B$ "MapViewOfFileEx", 0]
[Sz_Win32ApiFcn_MapViewOfFileVlm: B$ "MapViewOfFileVlm", 0]
[Sz_Win32ApiFcn_MapVirtualKeyA: B$ "MapVirtualKeyA", 0]
[Sz_Win32ApiFcn_MapVirtualKeyExA: B$ "MapVirtualKeyExA", 0]
[Sz_Win32ApiFcn_MapWindowPoints: B$ "MapWindowPoints", 0]
[Sz_Win32ApiFcn_MarkImageAsRunFromSwap: B$ "MarkImageAsRunFromSwap", 0]
[Sz_Win32ApiFcn_MaskBlt: B$ "MaskBlt", 0]
[Sz_Win32ApiFcn_mci32Message: B$ "mci32Message", 0]
[Sz_Win32ApiFcn_mciDriverNotify: B$ "mciDriverNotify", 0]
[Sz_Win32ApiFcn_mciDriverYield: B$ "mciDriverYield", 0]
[Sz_Win32ApiFcn_mciExecute: B$ "mciExecute", 0]
[Sz_Win32ApiFcn_mciFreeCommandResource: B$ "mciFreeCommandResource", 0]
[Sz_Win32ApiFcn_mciGetCreatorTask: B$ "mciGetCreatorTask", 0]
[Sz_Win32ApiFcn_mciGetDeviceIDA: B$ "mciGetDeviceIDA", 0]
[Sz_Win32ApiFcn_mciGetDeviceIDFromElementIDA: B$ "mciGetDeviceIDFromElementIDA", 0]
[Sz_Win32ApiFcn_mciGetDriverData: B$ "mciGetDriverData", 0]
[Sz_Win32ApiFcn_mciGetErrorStringA: B$ "mciGetErrorStringA", 0]
[Sz_Win32ApiFcn_mciGetYieldProc: B$ "mciGetYieldProc", 0]
[Sz_Win32ApiFcn_mciLoadCommandResource: B$ "mciLoadCommandResource", 0]
[Sz_Win32ApiFcn_mciSendCommandA: B$ "mciSendCommandA", 0]
[Sz_Win32ApiFcn_mciSendStringA: B$ "mciSendStringA", 0]
[Sz_Win32ApiFcn_mciSetDriverData: B$ "mciSetDriverData", 0]
[Sz_Win32ApiFcn_mciSetYieldProc: B$ "mciSetYieldProc", 0]
[Sz_Win32ApiFcn_MDICreateDecompressionGlobal: B$ "MDICreateDecompressionGlobal", 0]
[Sz_Win32ApiFcn_MDIDecompressGlobal: B$ "MDIDecompressGlobal", 0]
[Sz_Win32ApiFcn_MDIDestroyDecompressionGlobal: B$ "MDIDestroyDecompressionGlobal", 0]
[Sz_Win32ApiFcn_MDIResetDecompressionGlobal: B$ "MDIResetDecompressionGlobal", 0]
[Sz_Win32ApiFcn_memmoveInternal: B$ "memmoveInternal", 0]
[Sz_Win32ApiFcn_MemoryInitialize: B$ "MemoryInitialize", 0]
[Sz_Win32ApiFcn_MenuHelp: B$ "MenuHelp", 0]
[Sz_Win32ApiFcn_MenuItemFromPoint: B$ "MenuItemFromPoint", 0]
[Sz_Win32ApiFcn_MesBufferHandleReset: B$ "MesBufferHandleReset", 0]
[Sz_Win32ApiFcn_MesDecodeBufferHandleCreate: B$ "MesDecodeBufferHandleCreate", 0]
[Sz_Win32ApiFcn_MesDecodeIncrementalHandleCreate: B$ "MesDecodeIncrementalHandleCreate", 0]
[Sz_Win32ApiFcn_MesEncodeDynBufferHandleCreate: B$ "MesEncodeDynBufferHandleCreate", 0]
[Sz_Win32ApiFcn_MesEncodeFixedBufferHandleCreate: B$ "MesEncodeFixedBufferHandleCreate", 0]
[Sz_Win32ApiFcn_MesEncodeIncrementalHandleCreate: B$ "MesEncodeIncrementalHandleCreate", 0]
[Sz_Win32ApiFcn_MesHandleFree: B$ "MesHandleFree", 0]
[Sz_Win32ApiFcn_MesIncrementalHandleReset: B$ "MesIncrementalHandleReset", 0]
[Sz_Win32ApiFcn_MesInqProcEncodingId: B$ "MesInqProcEncodingId", 0]
[Sz_Win32ApiFcn_MessageBeep: B$ "MessageBeep", 0]
[Sz_Win32ApiFcn_MessageBoxA: B$ "MessageBoxA", 0]
[Sz_Win32ApiFcn_MessageBoxExA: B$ "MessageBoxExA", 0]
[Sz_Win32ApiFcn_MessageBoxIndirectA: B$ "MessageBoxIndirectA", 0]
[Sz_Win32ApiFcn_MetricScalePenData: B$ "MetricScalePenData", 0]
[Sz_Win32ApiFcn_mid32Message: B$ "mid32Message", 0]
[Sz_Win32ApiFcn_midiConnect: B$ "midiConnect", 0]
[Sz_Win32ApiFcn_midiDisconnect: B$ "midiDisconnect", 0]
[Sz_Win32ApiFcn_midiInAddBuffer: B$ "midiInAddBuffer", 0]
[Sz_Win32ApiFcn_midiInClose: B$ "midiInClose", 0]
[Sz_Win32ApiFcn_midiInGetDevCapsA: B$ "midiInGetDevCapsA", 0]
[Sz_Win32ApiFcn_midiInGetErrorTextA: B$ "midiInGetErrorTextA", 0]
[Sz_Win32ApiFcn_midiInGetID: B$ "midiInGetID", 0]
[Sz_Win32ApiFcn_midiInGetNumDevs: B$ "midiInGetNumDevs", 0]
[Sz_Win32ApiFcn_midiInMessage: B$ "midiInMessage", 0]
[Sz_Win32ApiFcn_midiInOpen: B$ "midiInOpen", 0]
[Sz_Win32ApiFcn_midiInPrepareHeader: B$ "midiInPrepareHeader", 0]
[Sz_Win32ApiFcn_midiInReset: B$ "midiInReset", 0]
[Sz_Win32ApiFcn_midiInStart: B$ "midiInStart", 0]
[Sz_Win32ApiFcn_midiInStop: B$ "midiInStop", 0]
[Sz_Win32ApiFcn_midiInUnprepareHeader: B$ "midiInUnprepareHeader", 0]
[Sz_Win32ApiFcn_midiOutCacheDrumPatches: B$ "midiOutCacheDrumPatches", 0]
[Sz_Win32ApiFcn_midiOutCachePatches: B$ "midiOutCachePatches", 0]
[Sz_Win32ApiFcn_midiOutClose: B$ "midiOutClose", 0]
[Sz_Win32ApiFcn_midiOutGetDevCapsA: B$ "midiOutGetDevCapsA", 0]
[Sz_Win32ApiFcn_midiOutGetErrorTextA: B$ "midiOutGetErrorTextA", 0]
[Sz_Win32ApiFcn_midiOutGetID: B$ "midiOutGetID", 0]
[Sz_Win32ApiFcn_midiOutGetNumDevs: B$ "midiOutGetNumDevs", 0]
[Sz_Win32ApiFcn_midiOutGetVolume: B$ "midiOutGetVolume", 0]
[Sz_Win32ApiFcn_midiOutLongMsg: B$ "midiOutLongMsg", 0]
[Sz_Win32ApiFcn_midiOutMessage: B$ "midiOutMessage", 0]
[Sz_Win32ApiFcn_midiOutOpen: B$ "midiOutOpen", 0]
[Sz_Win32ApiFcn_midiOutPrepareHeader: B$ "midiOutPrepareHeader", 0]
[Sz_Win32ApiFcn_midiOutReset: B$ "midiOutReset", 0]
[Sz_Win32ApiFcn_midiOutSetVolume: B$ "midiOutSetVolume", 0]
[Sz_Win32ApiFcn_midiOutShortMsg: B$ "midiOutShortMsg", 0]
[Sz_Win32ApiFcn_midiOutUnprepareHeader: B$ "midiOutUnprepareHeader", 0]
[Sz_Win32ApiFcn_midiStreamClose: B$ "midiStreamClose", 0]
[Sz_Win32ApiFcn_midiStreamOpen: B$ "midiStreamOpen", 0]
[Sz_Win32ApiFcn_midiStreamOut: B$ "midiStreamOut", 0]
[Sz_Win32ApiFcn_midiStreamPause: B$ "midiStreamPause", 0]
[Sz_Win32ApiFcn_midiStreamPosition: B$ "midiStreamPosition", 0]
[Sz_Win32ApiFcn_midiStreamProperty: B$ "midiStreamProperty", 0]
[Sz_Win32ApiFcn_midiStreamRestart: B$ "midiStreamRestart", 0]
[Sz_Win32ApiFcn_midiStreamStop: B$ "midiStreamStop", 0]
[Sz_Win32ApiFcn_midl_allocate: B$ "midl_allocate", 0]
[Sz_Win32ApiFcn_MIDL_user_allocate: B$ "MIDL_user_allocate", 0]
[Sz_Win32ApiFcn_MIDL_wchar_strcpy: B$ "MIDL_wchar_strcpy", 0]
[Sz_Win32ApiFcn_MIDL_wchar_strlen: B$ "MIDL_wchar_strlen", 0]
[Sz_Win32ApiFcn_MigrateAllDrivers: B$ "MigrateAllDrivers", 0]
[Sz_Win32ApiFcn_MigrateMidiUser: B$ "MigrateMidiUser", 0]
[Sz_Win32ApiFcn_MigrateSoundEvents: B$ "MigrateSoundEvents", 0]
[Sz_Win32ApiFcn_MigrateWinsockConfiguration: B$ "MigrateWinsockConfiguration", 0]
[Sz_Win32ApiFcn_MIMEAssociationDialogA: B$ "MIMEAssociationDialogA", 0]
[Sz_Win32ApiFcn_mixerClose: B$ "mixerClose", 0]
[Sz_Win32ApiFcn_mixerGetControlDetailsA: B$ "mixerGetControlDetailsA", 0]
[Sz_Win32ApiFcn_mixerGetDevCapsA: B$ "mixerGetDevCapsA", 0]
[Sz_Win32ApiFcn_mixerGetID: B$ "mixerGetID", 0]
[Sz_Win32ApiFcn_mixerGetLineControlsA: B$ "mixerGetLineControlsA", 0]
[Sz_Win32ApiFcn_mixerGetLineInfoA: B$ "mixerGetLineInfoA", 0]
[Sz_Win32ApiFcn_mixerGetNumDevs: B$ "mixerGetNumDevs", 0]
[Sz_Win32ApiFcn_mixerMessage: B$ "mixerMessage", 0]
[Sz_Win32ApiFcn_mixerOpen: B$ "mixerOpen", 0]
[Sz_Win32ApiFcn_mixerSetControlDetails: B$ "mixerSetControlDetails", 0]
[Sz_Win32ApiFcn_MkParseDisplayName: B$ "MkParseDisplayName", 0]
[Sz_Win32ApiFcn_MkParseDisplayNameEx: B$ "MkParseDisplayNameEx", 0]
[Sz_Win32ApiFcn_MMCFreeNotifyHandle: B$ "MMCFreeNotifyHandle", 0]
[Sz_Win32ApiFcn_MMCIsMTNodeValid: B$ "MMCIsMTNodeValid", 0]
[Sz_Win32ApiFcn_MMCPropertyChangeNotify: B$ "MMCPropertyChangeNotify", 0]
[Sz_Win32ApiFcn_MMCPropPageCallback: B$ "MMCPropPageCallback", 0]
[Sz_Win32ApiFcn_mmDrvInstall: B$ "mmDrvInstall", 0]
[Sz_Win32ApiFcn_mmGetCurrentTask: B$ "mmGetCurrentTask", 0]
[Sz_Win32ApiFcn_mmioAdvance: B$ "mmioAdvance", 0]
[Sz_Win32ApiFcn_mmioAscend: B$ "mmioAscend", 0]
[Sz_Win32ApiFcn_mmioClose: B$ "mmioClose", 0]
[Sz_Win32ApiFcn_mmioCreateChunk: B$ "mmioCreateChunk", 0]
[Sz_Win32ApiFcn_mmioDescend: B$ "mmioDescend", 0]
[Sz_Win32ApiFcn_mmioFlush: B$ "mmioFlush", 0]
[Sz_Win32ApiFcn_mmioGetInfo: B$ "mmioGetInfo", 0]
[Sz_Win32ApiFcn_mmioInstallIOProcA: B$ "mmioInstallIOProcA", 0]
[Sz_Win32ApiFcn_mmioOpenA: B$ "mmioOpenA", 0]
[Sz_Win32ApiFcn_mmioRead: B$ "mmioRead", 0]
[Sz_Win32ApiFcn_mmioRenameA: B$ "mmioRenameA", 0]
[Sz_Win32ApiFcn_mmioSeek: B$ "mmioSeek", 0]
[Sz_Win32ApiFcn_mmioSendMessage: B$ "mmioSendMessage", 0]
[Sz_Win32ApiFcn_mmioSetBuffer: B$ "mmioSetBuffer", 0]
[Sz_Win32ApiFcn_mmioSetInfo: B$ "mmioSetInfo", 0]
[Sz_Win32ApiFcn_mmioStringToFOURCCA: B$ "mmioStringToFOURCCA", 0]
[Sz_Win32ApiFcn_mmioWrite: B$ "mmioWrite", 0]
[Sz_Win32ApiFcn_mmsystemGetVersion: B$ "mmsystemGetVersion", 0]
[Sz_Win32ApiFcn_mmTaskBlock: B$ "mmTaskBlock", 0]
[Sz_Win32ApiFcn_mmTaskCreate: B$ "mmTaskCreate", 0]
[Sz_Win32ApiFcn_mmTaskSignal: B$ "mmTaskSignal", 0]
[Sz_Win32ApiFcn_mmTaskYield: B$ "mmTaskYield", 0]
[Sz_Win32ApiFcn_MNLS_MultiByteToWideChar: B$ "MNLS_MultiByteToWideChar", 0]
[Sz_Win32ApiFcn_MNLS_WideCharToMultiByte: B$ "MNLS_WideCharToMultiByte", 0]
[Sz_Win32ApiFcn_mod32Message: B$ "mod32Message", 0]
[Sz_Win32ApiFcn_ModifyMenuA: B$ "ModifyMenuA", 0]
[Sz_Win32ApiFcn_ModifyWorldTransform: B$ "ModifyWorldTransform", 0]
[Sz_Win32ApiFcn_Module32First: B$ "Module32First", 0]
[Sz_Win32ApiFcn_Module32Next: B$ "Module32Next", 0]
[Sz_Win32ApiFcn_MonikerCommonPrefixWith: B$ "MonikerCommonPrefixWith", 0]
[Sz_Win32ApiFcn_MonikerRelativePathTo: B$ "MonikerRelativePathTo", 0]
[Sz_Win32ApiFcn_MonitorFromPoint: B$ "MonitorFromPoint", 0]
[Sz_Win32ApiFcn_MonitorFromRect: B$ "MonitorFromRect", 0]
[Sz_Win32ApiFcn_MonitorFromWindow: B$ "MonitorFromWindow", 0]
[Sz_Win32ApiFcn_MountNtmsMedia: B$ "MountNtmsMedia", 0]
[Sz_Win32ApiFcn_mouse_event: B$ "mouse_event", 0]
[Sz_Win32ApiFcn_MouseDown: B$ "MouseDown", 0]
[Sz_Win32ApiFcn_MouseLoc: B$ "MouseLoc", 0]
[Sz_Win32ApiFcn_MouseUp: B$ "MouseUp", 0]
[Sz_Win32ApiFcn_MoveClusterGroup: B$ "MoveClusterGroup", 0]
[Sz_Win32ApiFcn_MoveFileA: B$ "MoveFileA", 0]
[Sz_Win32ApiFcn_MoveFileExA: B$ "MoveFileExA", 0]
[Sz_Win32ApiFcn_MoveFileWithProgressA: B$ "MoveFileWithProgressA", 0]
[Sz_Win32ApiFcn_MoveToEx: B$ "MoveToEx", 0]
[Sz_Win32ApiFcn_MoveToNtmsMediaPool: B$ "MoveToNtmsMediaPool", 0]
[Sz_Win32ApiFcn_MoveWindow: B$ "MoveWindow", 0]
[Sz_Win32ApiFcn_MprAdminBufferFree: B$ "MprAdminBufferFree", 0]
[Sz_Win32ApiFcn_MprAdminConnectionClearStats: B$ "MprAdminConnectionClearStats", 0]
[Sz_Win32ApiFcn_MprAdminConnectionEnum: B$ "MprAdminConnectionEnum", 0]
[Sz_Win32ApiFcn_MprAdminConnectionGetInfo: B$ "MprAdminConnectionGetInfo", 0]
[Sz_Win32ApiFcn_MprAdminGetErrorString: B$ "MprAdminGetErrorString", 0]
[Sz_Win32ApiFcn_MprAdminGetPDCServer: B$ "MprAdminGetPDCServer", 0]
[Sz_Win32ApiFcn_MprAdminInterfaceConnect: B$ "MprAdminInterfaceConnect", 0]
[Sz_Win32ApiFcn_MprAdminInterfaceCreate: B$ "MprAdminInterfaceCreate", 0]
[Sz_Win32ApiFcn_MprAdminInterfaceDelete: B$ "MprAdminInterfaceDelete", 0]
[Sz_Win32ApiFcn_MprAdminInterfaceDisconnect: B$ "MprAdminInterfaceDisconnect", 0]
[Sz_Win32ApiFcn_MprAdminInterfaceEnum: B$ "MprAdminInterfaceEnum", 0]
[Sz_Win32ApiFcn_MprAdminInterfaceGetCredentials: B$ "MprAdminInterfaceGetCredentials", 0]
[Sz_Win32ApiFcn_MprAdminInterfaceGetHandle: B$ "MprAdminInterfaceGetHandle", 0]
[Sz_Win32ApiFcn_MprAdminInterfaceGetInfo: B$ "MprAdminInterfaceGetInfo", 0]
[Sz_Win32ApiFcn_MprAdminInterfaceQueryUpdateResult: B$ "MprAdminInterfaceQueryUpdateResult", 0]
[Sz_Win32ApiFcn_MprAdminInterfaceSetCredentials: B$ "MprAdminInterfaceSetCredentials", 0]
[Sz_Win32ApiFcn_MprAdminInterfaceSetInfo: B$ "MprAdminInterfaceSetInfo", 0]
[Sz_Win32ApiFcn_MprAdminInterfaceTransportAdd: B$ "MprAdminInterfaceTransportAdd", 0]
[Sz_Win32ApiFcn_MprAdminInterfaceTransportGetInfo: B$ "MprAdminInterfaceTransportGetInfo", 0]
[Sz_Win32ApiFcn_MprAdminInterfaceTransportRemove: B$ "MprAdminInterfaceTransportRemove", 0]
[Sz_Win32ApiFcn_MprAdminInterfaceTransportSetInfo: B$ "MprAdminInterfaceTransportSetInfo", 0]
[Sz_Win32ApiFcn_MprAdminInterfaceUpdatePhonebookInfo: B$ "MprAdminInterfaceUpdatePhonebookInfo", 0]
[Sz_Win32ApiFcn_MprAdminInterfaceUpdateRoutes: B$ "MprAdminInterfaceUpdateRoutes", 0]
[Sz_Win32ApiFcn_MprAdminIsServiceRunning: B$ "MprAdminIsServiceRunning", 0]
[Sz_Win32ApiFcn_MprAdminMIBBufferFree: B$ "MprAdminMIBBufferFree", 0]
[Sz_Win32ApiFcn_MprAdminMIBEntryCreate: B$ "MprAdminMIBEntryCreate", 0]
[Sz_Win32ApiFcn_MprAdminMIBEntryDelete: B$ "MprAdminMIBEntryDelete", 0]
[Sz_Win32ApiFcn_MprAdminMIBEntryGet: B$ "MprAdminMIBEntryGet", 0]
[Sz_Win32ApiFcn_MprAdminMIBEntryGetFirst: B$ "MprAdminMIBEntryGetFirst", 0]
[Sz_Win32ApiFcn_MprAdminMIBEntryGetNext: B$ "MprAdminMIBEntryGetNext", 0]
[Sz_Win32ApiFcn_MprAdminMIBEntrySet: B$ "MprAdminMIBEntrySet", 0]
[Sz_Win32ApiFcn_MprAdminMIBServerConnect: B$ "MprAdminMIBServerConnect", 0]
[Sz_Win32ApiFcn_MprAdminMIBServerDisconnect: B$ "MprAdminMIBServerDisconnect", 0]
[Sz_Win32ApiFcn_MprAdminPortClearStats: B$ "MprAdminPortClearStats", 0]
[Sz_Win32ApiFcn_MprAdminPortDisconnect: B$ "MprAdminPortDisconnect", 0]
[Sz_Win32ApiFcn_MprAdminPortEnum: B$ "MprAdminPortEnum", 0]
[Sz_Win32ApiFcn_MprAdminPortGetInfo: B$ "MprAdminPortGetInfo", 0]
[Sz_Win32ApiFcn_MprAdminPortReset: B$ "MprAdminPortReset", 0]
[Sz_Win32ApiFcn_MprAdminServerConnect: B$ "MprAdminServerConnect", 0]
[Sz_Win32ApiFcn_MprAdminServerDisconnect: B$ "MprAdminServerDisconnect", 0]
[Sz_Win32ApiFcn_MprAdminServerGetInfo: B$ "MprAdminServerGetInfo", 0]
[Sz_Win32ApiFcn_MprAdminTransportGetInfo: B$ "MprAdminTransportGetInfo", 0]
[Sz_Win32ApiFcn_MprAdminTransportSetInfo: B$ "MprAdminTransportSetInfo", 0]
[Sz_Win32ApiFcn_MprAdminUserGetInfo: B$ "MprAdminUserGetInfo", 0]
[Sz_Win32ApiFcn_MprAdminUserSetInfo: B$ "MprAdminUserSetInfo", 0]
[Sz_Win32ApiFcn_MprConfigBufferFree: B$ "MprConfigBufferFree", 0]
[Sz_Win32ApiFcn_MprConfigInterfaceCreate: B$ "MprConfigInterfaceCreate", 0]
[Sz_Win32ApiFcn_MprConfigInterfaceDelete: B$ "MprConfigInterfaceDelete", 0]
[Sz_Win32ApiFcn_MprConfigInterfaceEnum: B$ "MprConfigInterfaceEnum", 0]
[Sz_Win32ApiFcn_MprConfigInterfaceGetHandle: B$ "MprConfigInterfaceGetHandle", 0]
[Sz_Win32ApiFcn_MprConfigInterfaceGetInfo: B$ "MprConfigInterfaceGetInfo", 0]
[Sz_Win32ApiFcn_MprConfigInterfaceSetInfo: B$ "MprConfigInterfaceSetInfo", 0]
[Sz_Win32ApiFcn_MprConfigInterfaceTransportAdd: B$ "MprConfigInterfaceTransportAdd", 0]
[Sz_Win32ApiFcn_MprConfigInterfaceTransportEnum: B$ "MprConfigInterfaceTransportEnum", 0]
[Sz_Win32ApiFcn_MprConfigInterfaceTransportGetHandle: B$ "MprConfigInterfaceTransportGetHandle", 0]
[Sz_Win32ApiFcn_MprConfigInterfaceTransportGetInfo: B$ "MprConfigInterfaceTransportGetInfo", 0]
[Sz_Win32ApiFcn_MprConfigInterfaceTransportRemove: B$ "MprConfigInterfaceTransportRemove", 0]
[Sz_Win32ApiFcn_MprConfigInterfaceTransportSetInfo: B$ "MprConfigInterfaceTransportSetInfo", 0]
[Sz_Win32ApiFcn_MprConfigServerBackup: B$ "MprConfigServerBackup", 0]
[Sz_Win32ApiFcn_MprConfigServerConnect: B$ "MprConfigServerConnect", 0]
[Sz_Win32ApiFcn_MprConfigServerDisconnect: B$ "MprConfigServerDisconnect", 0]
[Sz_Win32ApiFcn_MprConfigServerGetInfo: B$ "MprConfigServerGetInfo", 0]
[Sz_Win32ApiFcn_MprConfigServerRestore: B$ "MprConfigServerRestore", 0]
[Sz_Win32ApiFcn_MprConfigTransportCreate: B$ "MprConfigTransportCreate", 0]
[Sz_Win32ApiFcn_MprConfigTransportDelete: B$ "MprConfigTransportDelete", 0]
[Sz_Win32ApiFcn_MprConfigTransportEnum: B$ "MprConfigTransportEnum", 0]
[Sz_Win32ApiFcn_MprConfigTransportGetHandle: B$ "MprConfigTransportGetHandle", 0]
[Sz_Win32ApiFcn_MprConfigTransportGetInfo: B$ "MprConfigTransportGetInfo", 0]
[Sz_Win32ApiFcn_MprConfigTransportSetInfo: B$ "MprConfigTransportSetInfo", 0]
[Sz_Win32ApiFcn_MprInfoBlockAdd: B$ "MprInfoBlockAdd", 0]
[Sz_Win32ApiFcn_MprInfoBlockFind: B$ "MprInfoBlockFind", 0]
[Sz_Win32ApiFcn_MprInfoBlockRemove: B$ "MprInfoBlockRemove", 0]
[Sz_Win32ApiFcn_MprInfoBlockSet: B$ "MprInfoBlockSet", 0]
[Sz_Win32ApiFcn_MprInfoCreate: B$ "MprInfoCreate", 0]
[Sz_Win32ApiFcn_MprInfoDelete: B$ "MprInfoDelete", 0]
[Sz_Win32ApiFcn_MprInfoDuplicate: B$ "MprInfoDuplicate", 0]
[Sz_Win32ApiFcn_MprInfoRemoveAll: B$ "MprInfoRemoveAll", 0]
[Sz_Win32ApiFcn_MprSetupProtocolEnum: B$ "MprSetupProtocolEnum", 0]
[Sz_Win32ApiFcn_MprSetupProtocolFree: B$ "MprSetupProtocolFree", 0]
[Sz_Win32ApiFcn_MQBeginTransaction: B$ "MQBeginTransaction", 0]
[Sz_Win32ApiFcn_MQCloseCursor: B$ "MQCloseCursor", 0]
[Sz_Win32ApiFcn_MQCloseQueue: B$ "MQCloseQueue", 0]
[Sz_Win32ApiFcn_MQCreateCursor: B$ "MQCreateCursor", 0]
[Sz_Win32ApiFcn_MQCreateInternalCert: B$ "MQCreateInternalCert", 0]
[Sz_Win32ApiFcn_MQCreateQueue: B$ "MQCreateQueue", 0]
[Sz_Win32ApiFcn_MQDeleteInternalCert: B$ "MQDeleteInternalCert", 0]
[Sz_Win32ApiFcn_MQDeleteQueue: B$ "MQDeleteQueue", 0]
[Sz_Win32ApiFcn_MQFreeMemory: B$ "MQFreeMemory", 0]
[Sz_Win32ApiFcn_MQFreeSecurityContext: B$ "MQFreeSecurityContext", 0]
[Sz_Win32ApiFcn_MQGetInternalCert: B$ "MQGetInternalCert", 0]
[Sz_Win32ApiFcn_MQGetInternalCertificate: B$ "MQGetInternalCertificate", 0]
[Sz_Win32ApiFcn_MQGetMachineProperties: B$ "MQGetMachineProperties", 0]
[Sz_Win32ApiFcn_MQGetQueueProperties: B$ "MQGetQueueProperties", 0]
[Sz_Win32ApiFcn_MQGetQueueSecurity: B$ "MQGetQueueSecurity", 0]
[Sz_Win32ApiFcn_MQGetSecurityContext: B$ "MQGetSecurityContext", 0]
[Sz_Win32ApiFcn_MQGetUserCerts: B$ "MQGetUserCerts", 0]
[Sz_Win32ApiFcn_MQHandleToFormatName: B$ "MQHandleToFormatName", 0]
[Sz_Win32ApiFcn_MQInstanceToFormatName: B$ "MQInstanceToFormatName", 0]
[Sz_Win32ApiFcn_MQLocateBegin: B$ "MQLocateBegin", 0]
[Sz_Win32ApiFcn_MQLocateEnd: B$ "MQLocateEnd", 0]
[Sz_Win32ApiFcn_MQLocateNext: B$ "MQLocateNext", 0]
[Sz_Win32ApiFcn_MQOpenQueue: B$ "MQOpenQueue", 0]
[Sz_Win32ApiFcn_MQPathNameToFormatName: B$ "MQPathNameToFormatName", 0]
[Sz_Win32ApiFcn_MQPurgeQueue: B$ "MQPurgeQueue", 0]
[Sz_Win32ApiFcn_MQReceiveMessage: B$ "MQReceiveMessage", 0]
[Sz_Win32ApiFcn_MQRegisterUserCert: B$ "MQRegisterUserCert", 0]
[Sz_Win32ApiFcn_MQRemoveUserCert: B$ "MQRemoveUserCert", 0]
[Sz_Win32ApiFcn_MQSendMessage: B$ "MQSendMessage", 0]
[Sz_Win32ApiFcn_MQSetQueueProperties: B$ "MQSetQueueProperties", 0]
[Sz_Win32ApiFcn_MQSetQueueSecurity: B$ "MQSetQueueSecurity", 0]
[Sz_Win32ApiFcn_MsgWaitForMultipleObjects: B$ "MsgWaitForMultipleObjects", 0]
[Sz_Win32ApiFcn_MsgWaitForMultipleObjectsEx: B$ "MsgWaitForMultipleObjectsEx", 0]
[Sz_Win32ApiFcn_Msr_Control: B$ "Msr_Control", 0]
[Sz_Win32ApiFcn_Msr_Dump: B$ "Msr_Dump", 0]
[Sz_Win32ApiFcn_Msr_DumpStats: B$ "Msr_DumpStats", 0]
[Sz_Win32ApiFcn_Msr_Init: B$ "Msr_Init", 0]
[Sz_Win32ApiFcn_Msr_Integer: B$ "Msr_Integer", 0]
[Sz_Win32ApiFcn_Msr_Note: B$ "Msr_Note", 0]
[Sz_Win32ApiFcn_Msr_Register: B$ "Msr_Register", 0]
[Sz_Win32ApiFcn_Msr_Reset: B$ "Msr_Reset", 0]
[Sz_Win32ApiFcn_Msr_Start: B$ "Msr_Start", 0]
[Sz_Win32ApiFcn_Msr_Stop: B$ "Msr_Stop", 0]
[Sz_Win32ApiFcn_Msr_Terminate: B$ "Msr_Terminate", 0]
[Sz_Win32ApiFcn_MTSCreateActivity: B$ "MTSCreateActivity", 0]
[Sz_Win32ApiFcn_MulDiv: B$ "MulDiv", 0]
[Sz_Win32ApiFcn_MultiByteToUnicode: B$ "MultiByteToUnicode", 0]
[Sz_Win32ApiFcn_MultiByteToWideChar: B$ "MultiByteToWideChar", 0]
[Sz_Win32ApiFcn_MultinetGetConnectionPerformanceA: B$ "MultinetGetConnectionPerformanceA", 0]
[Sz_Win32ApiFcn_MultinetGetErrorTextA: B$ "MultinetGetErrorTextA", 0]
[Sz_Win32ApiFcn_MultiSzFromSearchControl: B$ "MultiSzFromSearchControl", 0]
[Sz_Win32ApiFcn_mxd32Message: B$ "mxd32Message", 0]
[Sz_Win32ApiFcn_MyFree: B$ "MyFree", 0]
[Sz_Win32ApiFcn_MyGetFileTitle: B$ "MyGetFileTitle", 0]
[Sz_Win32ApiFcn_MyMalloc: B$ "MyMalloc", 0]
[Sz_Win32ApiFcn_MyRealloc: B$ "MyRealloc", 0]
[Sz_Win32ApiFcn_NDdeGetErrorStringA: B$ "NDdeGetErrorStringA", 0]
[Sz_Win32ApiFcn_NDdeGetShareSecurityA: B$ "NDdeGetShareSecurityA", 0]
[Sz_Win32ApiFcn_NDdeGetTrustedShareA: B$ "NDdeGetTrustedShareA", 0]
[Sz_Win32ApiFcn_NDdeIsValidAppTopicListA: B$ "NDdeIsValidAppTopicListA", 0]
[Sz_Win32ApiFcn_NDdeIsValidShareNameA: B$ "NDdeIsValidShareNameA", 0]
[Sz_Win32ApiFcn_NDdeSetShareSecurityA: B$ "NDdeSetShareSecurityA", 0]
[Sz_Win32ApiFcn_NDdeSetTrustedShareA: B$ "NDdeSetTrustedShareA", 0]
[Sz_Win32ApiFcn_NDdeShareAddA: B$ "NDdeShareAddA", 0]
[Sz_Win32ApiFcn_NDdeShareDelA: B$ "NDdeShareDelA", 0]
[Sz_Win32ApiFcn_NDdeShareEnumA: B$ "NDdeShareEnumA", 0]
[Sz_Win32ApiFcn_NDdeShareGetInfoA: B$ "NDdeShareGetInfoA", 0]
[Sz_Win32ApiFcn_NDdeShareSetInfoA: B$ "NDdeShareSetInfoA", 0]
[Sz_Win32ApiFcn_NDdeSpecialCommandA: B$ "NDdeSpecialCommandA", 0]
[Sz_Win32ApiFcn_NDdeTrustedShareEnumA: B$ "NDdeTrustedShareEnumA", 0]
[Sz_Win32ApiFcn_NdrAllocate: B$ "NdrAllocate", 0]
[Sz_Win32ApiFcn_NdrAsyncServerCall: B$ "NdrAsyncServerCall", 0]
[Sz_Win32ApiFcn_NdrAsyncStubCall: B$ "NdrAsyncStubCall", 0]
[Sz_Win32ApiFcn_NdrByteCountPointerBufferSize: B$ "NdrByteCountPointerBufferSize", 0]
[Sz_Win32ApiFcn_NdrByteCountPointerFree: B$ "NdrByteCountPointerFree", 0]
[Sz_Win32ApiFcn_NdrByteCountPointerMarshall: B$ "NdrByteCountPointerMarshall", 0]
[Sz_Win32ApiFcn_NdrByteCountPointerUnmarshall: B$ "NdrByteCountPointerUnmarshall", 0]
[Sz_Win32ApiFcn_NDRCContextBinding: B$ "NDRCContextBinding", 0]
[Sz_Win32ApiFcn_NDRCContextMarshall: B$ "NDRCContextMarshall", 0]
[Sz_Win32ApiFcn_NDRCContextUnmarshall: B$ "NDRCContextUnmarshall", 0]
[Sz_Win32ApiFcn_NdrClearOutParameters: B$ "NdrClearOutParameters", 0]
[Sz_Win32ApiFcn_NdrClientContextMarshall: B$ "NdrClientContextMarshall", 0]
[Sz_Win32ApiFcn_NdrClientContextUnmarshall: B$ "NdrClientContextUnmarshall", 0]
[Sz_Win32ApiFcn_NdrClientInitialize: B$ "NdrClientInitialize", 0]
[Sz_Win32ApiFcn_NdrClientInitializeNew: B$ "NdrClientInitializeNew", 0]
[Sz_Win32ApiFcn_NdrComplexArrayBufferSize: B$ "NdrComplexArrayBufferSize", 0]
[Sz_Win32ApiFcn_NdrComplexArrayFree: B$ "NdrComplexArrayFree", 0]
[Sz_Win32ApiFcn_NdrComplexArrayMarshall: B$ "NdrComplexArrayMarshall", 0]
[Sz_Win32ApiFcn_NdrComplexArrayMemorySize: B$ "NdrComplexArrayMemorySize", 0]
[Sz_Win32ApiFcn_NdrComplexArrayUnmarshall: B$ "NdrComplexArrayUnmarshall", 0]
[Sz_Win32ApiFcn_NdrComplexStructBufferSize: B$ "NdrComplexStructBufferSize", 0]
[Sz_Win32ApiFcn_NdrComplexStructFree: B$ "NdrComplexStructFree", 0]
[Sz_Win32ApiFcn_NdrComplexStructMarshall: B$ "NdrComplexStructMarshall", 0]
[Sz_Win32ApiFcn_NdrComplexStructMemorySize: B$ "NdrComplexStructMemorySize", 0]
[Sz_Win32ApiFcn_NdrComplexStructUnmarshall: B$ "NdrComplexStructUnmarshall", 0]
[Sz_Win32ApiFcn_NdrConformantArrayBufferSize: B$ "NdrConformantArrayBufferSize", 0]
[Sz_Win32ApiFcn_NdrConformantArrayFree: B$ "NdrConformantArrayFree", 0]
[Sz_Win32ApiFcn_NdrConformantArrayMarshall: B$ "NdrConformantArrayMarshall", 0]
[Sz_Win32ApiFcn_NdrConformantArrayMemorySize: B$ "NdrConformantArrayMemorySize", 0]
[Sz_Win32ApiFcn_NdrConformantArrayUnmarshall: B$ "NdrConformantArrayUnmarshall", 0]
[Sz_Win32ApiFcn_NdrConformantStringBufferSize: B$ "NdrConformantStringBufferSize", 0]
[Sz_Win32ApiFcn_NdrConformantStringMarshall: B$ "NdrConformantStringMarshall", 0]
[Sz_Win32ApiFcn_NdrConformantStringMemorySize: B$ "NdrConformantStringMemorySize", 0]
[Sz_Win32ApiFcn_NdrConformantStringUnmarshall: B$ "NdrConformantStringUnmarshall", 0]
[Sz_Win32ApiFcn_NdrConformantStructBufferSize: B$ "NdrConformantStructBufferSize", 0]
[Sz_Win32ApiFcn_NdrConformantStructFree: B$ "NdrConformantStructFree", 0]
[Sz_Win32ApiFcn_NdrConformantStructMarshall: B$ "NdrConformantStructMarshall", 0]
[Sz_Win32ApiFcn_NdrConformantStructMemorySize: B$ "NdrConformantStructMemorySize", 0]
[Sz_Win32ApiFcn_NdrConformantStructUnmarshall: B$ "NdrConformantStructUnmarshall", 0]
[Sz_Win32ApiFcn_NdrConformantVaryingArrayBufferSize: B$ "NdrConformantVaryingArrayBufferSize", 0]
[Sz_Win32ApiFcn_NdrConformantVaryingArrayFree: B$ "NdrConformantVaryingArrayFree", 0]
[Sz_Win32ApiFcn_NdrConformantVaryingArrayMarshall: B$ "NdrConformantVaryingArrayMarshall", 0]
[Sz_Win32ApiFcn_NdrConformantVaryingArrayMemorySize: B$ "NdrConformantVaryingArrayMemorySize", 0]
[Sz_Win32ApiFcn_NdrConformantVaryingArrayUnmarshall: B$ "NdrConformantVaryingArrayUnmarshall", 0]
[Sz_Win32ApiFcn_NdrConformantVaryingStructBufferSize: B$ "NdrConformantVaryingStructBufferSize", 0]
[Sz_Win32ApiFcn_NdrConformantVaryingStructFree: B$ "NdrConformantVaryingStructFree", 0]
[Sz_Win32ApiFcn_NdrConformantVaryingStructMarshall: B$ "NdrConformantVaryingStructMarshall", 0]
[Sz_Win32ApiFcn_NdrConformantVaryingStructMemorySize: B$ "NdrConformantVaryingStructMemorySize", 0]
[Sz_Win32ApiFcn_NdrConformantVaryingStructUnmarshall: B$ "NdrConformantVaryingStructUnmarshall", 0]
[Sz_Win32ApiFcn_NdrContextHandleSize: B$ "NdrContextHandleSize", 0]
[Sz_Win32ApiFcn_NdrConvert: B$ "NdrConvert", 0]
[Sz_Win32ApiFcn_NdrConvert2: B$ "NdrConvert2", 0]
[Sz_Win32ApiFcn_NDRcopy: B$ "NDRcopy", 0]
[Sz_Win32ApiFcn_NdrCStdStubBuffer_Release: B$ "NdrCStdStubBuffer_Release", 0]
[Sz_Win32ApiFcn_NdrCStdStubBuffer2_Release: B$ "NdrCStdStubBuffer2_Release", 0]
[Sz_Win32ApiFcn_NdrDllCanUnloadNow: B$ "NdrDllCanUnloadNow", 0]
[Sz_Win32ApiFcn_NdrDllGetClassObject: B$ "NdrDllGetClassObject", 0]
[Sz_Win32ApiFcn_NdrDllRegisterProxy: B$ "NdrDllRegisterProxy", 0]
[Sz_Win32ApiFcn_NdrDllUnregisterProxy: B$ "NdrDllUnregisterProxy", 0]
[Sz_Win32ApiFcn_NdrEncapsulatedUnionBufferSize: B$ "NdrEncapsulatedUnionBufferSize", 0]
[Sz_Win32ApiFcn_NdrEncapsulatedUnionFree: B$ "NdrEncapsulatedUnionFree", 0]
[Sz_Win32ApiFcn_NdrEncapsulatedUnionMarshall: B$ "NdrEncapsulatedUnionMarshall", 0]
[Sz_Win32ApiFcn_NdrEncapsulatedUnionMemorySize: B$ "NdrEncapsulatedUnionMemorySize", 0]
[Sz_Win32ApiFcn_NdrEncapsulatedUnionUnmarshall: B$ "NdrEncapsulatedUnionUnmarshall", 0]
[Sz_Win32ApiFcn_NdrFixedArrayBufferSize: B$ "NdrFixedArrayBufferSize", 0]
[Sz_Win32ApiFcn_NdrFixedArrayFree: B$ "NdrFixedArrayFree", 0]
[Sz_Win32ApiFcn_NdrFixedArrayMarshall: B$ "NdrFixedArrayMarshall", 0]
[Sz_Win32ApiFcn_NdrFixedArrayMemorySize: B$ "NdrFixedArrayMemorySize", 0]
[Sz_Win32ApiFcn_NdrFixedArrayUnmarshall: B$ "NdrFixedArrayUnmarshall", 0]
[Sz_Win32ApiFcn_NdrFreeBuffer: B$ "NdrFreeBuffer", 0]
[Sz_Win32ApiFcn_NdrFullPointerFree: B$ "NdrFullPointerFree", 0]
[Sz_Win32ApiFcn_NdrFullPointerInsertRefId: B$ "NdrFullPointerInsertRefId", 0]
[Sz_Win32ApiFcn_NdrFullPointerQueryPointer: B$ "NdrFullPointerQueryPointer", 0]
[Sz_Win32ApiFcn_NdrFullPointerQueryRefId: B$ "NdrFullPointerQueryRefId", 0]
[Sz_Win32ApiFcn_NdrFullPointerXlatFree: B$ "NdrFullPointerXlatFree", 0]
[Sz_Win32ApiFcn_NdrFullPointerXlatInit: B$ "NdrFullPointerXlatInit", 0]
[Sz_Win32ApiFcn_NdrGetBuffer: B$ "NdrGetBuffer", 0]
[Sz_Win32ApiFcn_NdrGetDcomProtocolVersion: B$ "NdrGetDcomProtocolVersion", 0]
[Sz_Win32ApiFcn_NdrGetPartialBuffer: B$ "NdrGetPartialBuffer", 0]
[Sz_Win32ApiFcn_NdrGetPipeBuffer: B$ "NdrGetPipeBuffer", 0]
[Sz_Win32ApiFcn_NdrHardStructBufferSize: B$ "NdrHardStructBufferSize", 0]
[Sz_Win32ApiFcn_NdrHardStructFree: B$ "NdrHardStructFree", 0]
[Sz_Win32ApiFcn_NdrHardStructMarshall: B$ "NdrHardStructMarshall", 0]
[Sz_Win32ApiFcn_NdrHardStructMemorySize: B$ "NdrHardStructMemorySize", 0]
[Sz_Win32ApiFcn_NdrHardStructUnmarshall: B$ "NdrHardStructUnmarshall", 0]
[Sz_Win32ApiFcn_NdrInterfacePointerBufferSize: B$ "NdrInterfacePointerBufferSize", 0]
[Sz_Win32ApiFcn_NdrInterfacePointerFree: B$ "NdrInterfacePointerFree", 0]
[Sz_Win32ApiFcn_NdrInterfacePointerMarshall: B$ "NdrInterfacePointerMarshall", 0]
[Sz_Win32ApiFcn_NdrInterfacePointerMemorySize: B$ "NdrInterfacePointerMemorySize", 0]
[Sz_Win32ApiFcn_NdrInterfacePointerUnmarshall: B$ "NdrInterfacePointerUnmarshall", 0]
[Sz_Win32ApiFcn_NdrIsAppDoneWithPipes: B$ "NdrIsAppDoneWithPipes", 0]
[Sz_Win32ApiFcn_NdrMapCommAndFaultStatus: B$ "NdrMapCommAndFaultStatus", 0]
[Sz_Win32ApiFcn_NdrMarkNextActivePipe: B$ "NdrMarkNextActivePipe", 0]
[Sz_Win32ApiFcn_NdrMesSimpleTypeAlignSize: B$ "NdrMesSimpleTypeAlignSize", 0]
[Sz_Win32ApiFcn_NdrMesSimpleTypeDecode: B$ "NdrMesSimpleTypeDecode", 0]
[Sz_Win32ApiFcn_NdrMesSimpleTypeEncode: B$ "NdrMesSimpleTypeEncode", 0]
[Sz_Win32ApiFcn_NdrMesTypeAlignSize: B$ "NdrMesTypeAlignSize", 0]
[Sz_Win32ApiFcn_NdrMesTypeDecode: B$ "NdrMesTypeDecode", 0]
[Sz_Win32ApiFcn_NdrMesTypeEncode: B$ "NdrMesTypeEncode", 0]
[Sz_Win32ApiFcn_NdrNonConformantStringBufferSize: B$ "NdrNonConformantStringBufferSize", 0]
[Sz_Win32ApiFcn_NdrNonConformantStringMarshall: B$ "NdrNonConformantStringMarshall", 0]
[Sz_Win32ApiFcn_NdrNonConformantStringMemorySize: B$ "NdrNonConformantStringMemorySize", 0]
[Sz_Win32ApiFcn_NdrNonConformantStringUnmarshall: B$ "NdrNonConformantStringUnmarshall", 0]
[Sz_Win32ApiFcn_NdrNonEncapsulatedUnionBufferSize: B$ "NdrNonEncapsulatedUnionBufferSize", 0]
[Sz_Win32ApiFcn_NdrNonEncapsulatedUnionFree: B$ "NdrNonEncapsulatedUnionFree", 0]
[Sz_Win32ApiFcn_NdrNonEncapsulatedUnionMarshall: B$ "NdrNonEncapsulatedUnionMarshall", 0]
[Sz_Win32ApiFcn_NdrNonEncapsulatedUnionMemorySize: B$ "NdrNonEncapsulatedUnionMemorySize", 0]
[Sz_Win32ApiFcn_NdrNonEncapsulatedUnionUnmarshall: B$ "NdrNonEncapsulatedUnionUnmarshall", 0]
[Sz_Win32ApiFcn_NdrNsGetBuffer: B$ "NdrNsGetBuffer", 0]
[Sz_Win32ApiFcn_NdrNsSendReceive: B$ "NdrNsSendReceive", 0]
[Sz_Win32ApiFcn_NdrOleAllocate: B$ "NdrOleAllocate", 0]
[Sz_Win32ApiFcn_NdrOleFree: B$ "NdrOleFree", 0]
[Sz_Win32ApiFcn_NdrPipePull: B$ "NdrPipePull", 0]
[Sz_Win32ApiFcn_NdrPipePush: B$ "NdrPipePush", 0]
[Sz_Win32ApiFcn_NdrPipesDone: B$ "NdrPipesDone", 0]
[Sz_Win32ApiFcn_NdrPipeSendReceive: B$ "NdrPipeSendReceive", 0]
[Sz_Win32ApiFcn_NdrPipesInitialize: B$ "NdrPipesInitialize", 0]
[Sz_Win32ApiFcn_NdrPointerBufferSize: B$ "NdrPointerBufferSize", 0]
[Sz_Win32ApiFcn_NdrPointerFree: B$ "NdrPointerFree", 0]
[Sz_Win32ApiFcn_NdrPointerMarshall: B$ "NdrPointerMarshall", 0]
[Sz_Win32ApiFcn_NdrPointerMemorySize: B$ "NdrPointerMemorySize", 0]
[Sz_Win32ApiFcn_NdrPointerUnmarshall: B$ "NdrPointerUnmarshall", 0]
[Sz_Win32ApiFcn_NdrProxyErrorHandler: B$ "NdrProxyErrorHandler", 0]
[Sz_Win32ApiFcn_NdrProxyFreeBuffer: B$ "NdrProxyFreeBuffer", 0]
[Sz_Win32ApiFcn_NdrProxyGetBuffer: B$ "NdrProxyGetBuffer", 0]
[Sz_Win32ApiFcn_NdrProxyInitialize: B$ "NdrProxyInitialize", 0]
[Sz_Win32ApiFcn_NdrProxySendReceive: B$ "NdrProxySendReceive", 0]
[Sz_Win32ApiFcn_NdrpSetRpcSsDefaults: B$ "NdrpSetRpcSsDefaults", 0]
[Sz_Win32ApiFcn_NdrRpcSmClientAllocate: B$ "NdrRpcSmClientAllocate", 0]
[Sz_Win32ApiFcn_NdrRpcSmClientFree: B$ "NdrRpcSmClientFree", 0]
[Sz_Win32ApiFcn_NdrRpcSmSetClientToOsf: B$ "NdrRpcSmSetClientToOsf", 0]
[Sz_Win32ApiFcn_NdrRpcSsDefaultAllocate: B$ "NdrRpcSsDefaultAllocate", 0]
[Sz_Win32ApiFcn_NdrRpcSsDefaultFree: B$ "NdrRpcSsDefaultFree", 0]
[Sz_Win32ApiFcn_NdrRpcSsDisableAllocate: B$ "NdrRpcSsDisableAllocate", 0]
[Sz_Win32ApiFcn_NdrRpcSsEnableAllocate: B$ "NdrRpcSsEnableAllocate", 0]
[Sz_Win32ApiFcn_NDRSContextMarshall: B$ "NDRSContextMarshall", 0]
[Sz_Win32ApiFcn_NDRSContextMarshallEx: B$ "NDRSContextMarshallEx", 0]
[Sz_Win32ApiFcn_NDRSContextUnmarshall: B$ "NDRSContextUnmarshall", 0]
[Sz_Win32ApiFcn_NDRSContextUnmarshallEx: B$ "NDRSContextUnmarshallEx", 0]
[Sz_Win32ApiFcn_NdrSendReceive: B$ "NdrSendReceive", 0]
[Sz_Win32ApiFcn_NdrServerCall: B$ "NdrServerCall", 0]
[Sz_Win32ApiFcn_NdrServerCall2: B$ "NdrServerCall2", 0]
[Sz_Win32ApiFcn_NdrServerContextMarshall: B$ "NdrServerContextMarshall", 0]
[Sz_Win32ApiFcn_NdrServerContextUnmarshall: B$ "NdrServerContextUnmarshall", 0]
[Sz_Win32ApiFcn_NdrServerInitialize: B$ "NdrServerInitialize", 0]
[Sz_Win32ApiFcn_NdrServerInitializeMarshall: B$ "NdrServerInitializeMarshall", 0]
[Sz_Win32ApiFcn_NdrServerInitializeNew: B$ "NdrServerInitializeNew", 0]
[Sz_Win32ApiFcn_NdrServerInitializePartial: B$ "NdrServerInitializePartial", 0]
[Sz_Win32ApiFcn_NdrServerInitializeUnmarshall: B$ "NdrServerInitializeUnmarshall", 0]
[Sz_Win32ApiFcn_NdrServerMarshall: B$ "NdrServerMarshall", 0]
[Sz_Win32ApiFcn_NdrServerUnmarshall: B$ "NdrServerUnmarshall", 0]
[Sz_Win32ApiFcn_NdrSimpleStructBufferSize: B$ "NdrSimpleStructBufferSize", 0]
[Sz_Win32ApiFcn_NdrSimpleStructFree: B$ "NdrSimpleStructFree", 0]
[Sz_Win32ApiFcn_NdrSimpleStructMarshall: B$ "NdrSimpleStructMarshall", 0]
[Sz_Win32ApiFcn_NdrSimpleStructMemorySize: B$ "NdrSimpleStructMemorySize", 0]
[Sz_Win32ApiFcn_NdrSimpleStructUnmarshall: B$ "NdrSimpleStructUnmarshall", 0]
[Sz_Win32ApiFcn_NdrSimpleTypeMarshall: B$ "NdrSimpleTypeMarshall", 0]
[Sz_Win32ApiFcn_NdrSimpleTypeUnmarshall: B$ "NdrSimpleTypeUnmarshall", 0]
[Sz_Win32ApiFcn_NdrStubCall: B$ "NdrStubCall", 0]
[Sz_Win32ApiFcn_NdrStubCall2: B$ "NdrStubCall2", 0]
[Sz_Win32ApiFcn_NdrStubForwardingFunction: B$ "NdrStubForwardingFunction", 0]
[Sz_Win32ApiFcn_NdrStubGetBuffer: B$ "NdrStubGetBuffer", 0]
[Sz_Win32ApiFcn_NdrStubInitialize: B$ "NdrStubInitialize", 0]
[Sz_Win32ApiFcn_NdrStubInitializeMarshall: B$ "NdrStubInitializeMarshall", 0]
[Sz_Win32ApiFcn_NdrUserMarshalBufferSize: B$ "NdrUserMarshalBufferSize", 0]
[Sz_Win32ApiFcn_NdrUserMarshalFree: B$ "NdrUserMarshalFree", 0]
[Sz_Win32ApiFcn_NdrUserMarshalMarshall: B$ "NdrUserMarshalMarshall", 0]
[Sz_Win32ApiFcn_NdrUserMarshalMemorySize: B$ "NdrUserMarshalMemorySize", 0]
[Sz_Win32ApiFcn_NdrUserMarshalSimpleTypeConvert: B$ "NdrUserMarshalSimpleTypeConvert", 0]
[Sz_Win32ApiFcn_NdrUserMarshalUnmarshall: B$ "NdrUserMarshalUnmarshall", 0]
[Sz_Win32ApiFcn_NdrVaryingArrayBufferSize: B$ "NdrVaryingArrayBufferSize", 0]
[Sz_Win32ApiFcn_NdrVaryingArrayFree: B$ "NdrVaryingArrayFree", 0]
[Sz_Win32ApiFcn_NdrVaryingArrayMarshall: B$ "NdrVaryingArrayMarshall", 0]
[Sz_Win32ApiFcn_NdrVaryingArrayMemorySize: B$ "NdrVaryingArrayMemorySize", 0]
[Sz_Win32ApiFcn_NdrVaryingArrayUnmarshall: B$ "NdrVaryingArrayUnmarshall", 0]
[Sz_Win32ApiFcn_NdrXmitOrRepAsBufferSize: B$ "NdrXmitOrRepAsBufferSize", 0]
[Sz_Win32ApiFcn_NdrXmitOrRepAsFree: B$ "NdrXmitOrRepAsFree", 0]
[Sz_Win32ApiFcn_NdrXmitOrRepAsMarshall: B$ "NdrXmitOrRepAsMarshall", 0]
[Sz_Win32ApiFcn_NdrXmitOrRepAsMemorySize: B$ "NdrXmitOrRepAsMemorySize", 0]
[Sz_Win32ApiFcn_NdrXmitOrRepAsUnmarshall: B$ "NdrXmitOrRepAsUnmarshall", 0]
[Sz_Win32ApiFcn_NetAccessAdd: B$ "NetAccessAdd", 0]
[Sz_Win32ApiFcn_NetAccessCheck: B$ "NetAccessCheck", 0]
[Sz_Win32ApiFcn_NetAccessDel: B$ "NetAccessDel", 0]
[Sz_Win32ApiFcn_NetAccessEnum: B$ "NetAccessEnum", 0]
[Sz_Win32ApiFcn_NetAccessGetInfo: B$ "NetAccessGetInfo", 0]
[Sz_Win32ApiFcn_NetAccessGetUserPerms: B$ "NetAccessGetUserPerms", 0]
[Sz_Win32ApiFcn_NetAccessSetInfo: B$ "NetAccessSetInfo", 0]
[Sz_Win32ApiFcn_NetAlertRaise: B$ "NetAlertRaise", 0]
[Sz_Win32ApiFcn_NetAlertRaiseEx: B$ "NetAlertRaiseEx", 0]
[Sz_Win32ApiFcn_NetApiBufferAllocate: B$ "NetApiBufferAllocate", 0]
[Sz_Win32ApiFcn_NetApiBufferFree: B$ "NetApiBufferFree", 0]
[Sz_Win32ApiFcn_NetApiBufferReallocate: B$ "NetApiBufferReallocate", 0]
[Sz_Win32ApiFcn_NetApiBufferSize: B$ "NetApiBufferSize", 0]
[Sz_Win32ApiFcn_NetapipBufferAllocate: B$ "NetapipBufferAllocate", 0]
[Sz_Win32ApiFcn_NetAuditClear: B$ "NetAuditClear", 0]
[Sz_Win32ApiFcn_NetAuditRead: B$ "NetAuditRead", 0]
[Sz_Win32ApiFcn_NetAuditWrite: B$ "NetAuditWrite", 0]
[Sz_Win32ApiFcn_Netbios: B$ "Netbios", 0]
[Sz_Win32ApiFcn_NetBrowserStatisticsGet: B$ "NetBrowserStatisticsGet", 0]
[Sz_Win32ApiFcn_NetConfigGet: B$ "NetConfigGet", 0]
[Sz_Win32ApiFcn_NetConfigGetAll: B$ "NetConfigGetAll", 0]
[Sz_Win32ApiFcn_NetConfigSet: B$ "NetConfigSet", 0]
[Sz_Win32ApiFcn_NetConnectionEnum: B$ "NetConnectionEnum", 0]
[Sz_Win32ApiFcn_NetDfsAdd: B$ "NetDfsAdd", 0]
[Sz_Win32ApiFcn_NetDfsEnum: B$ "NetDfsEnum", 0]
[Sz_Win32ApiFcn_NetDfsGetInfo: B$ "NetDfsGetInfo", 0]
[Sz_Win32ApiFcn_NetDfsManagerGetConfigInfo: B$ "NetDfsManagerGetConfigInfo", 0]
[Sz_Win32ApiFcn_NetDfsMove: B$ "NetDfsMove", 0]
[Sz_Win32ApiFcn_NetDfsRemove: B$ "NetDfsRemove", 0]
[Sz_Win32ApiFcn_NetDfsRename: B$ "NetDfsRename", 0]
[Sz_Win32ApiFcn_NetDfsSetInfo: B$ "NetDfsSetInfo", 0]
[Sz_Win32ApiFcn_NetEnumerateTrustedDomains: B$ "NetEnumerateTrustedDomains", 0]
[Sz_Win32ApiFcn_NetErrorLogClear: B$ "NetErrorLogClear", 0]
[Sz_Win32ApiFcn_NetErrorLogRead: B$ "NetErrorLogRead", 0]
[Sz_Win32ApiFcn_NetErrorLogWrite: B$ "NetErrorLogWrite", 0]
[Sz_Win32ApiFcn_NetFileClose: B$ "NetFileClose", 0]
[Sz_Win32ApiFcn_NetFileClose2: B$ "NetFileClose2", 0]
[Sz_Win32ApiFcn_NetFileEnum: B$ "NetFileEnum", 0]
[Sz_Win32ApiFcn_NetFileGetInfo: B$ "NetFileGetInfo", 0]
[Sz_Win32ApiFcn_NetGetAnyDCName: B$ "NetGetAnyDCName", 0]
[Sz_Win32ApiFcn_NetGetDCName: B$ "NetGetDCName", 0]
[Sz_Win32ApiFcn_NetGetDisplayInformationIndex: B$ "NetGetDisplayInformationIndex", 0]
[Sz_Win32ApiFcn_NetGroupAdd: B$ "NetGroupAdd", 0]
[Sz_Win32ApiFcn_NetGroupAddUser: B$ "NetGroupAddUser", 0]
[Sz_Win32ApiFcn_NetGroupDel: B$ "NetGroupDel", 0]
[Sz_Win32ApiFcn_NetGroupDelUser: B$ "NetGroupDelUser", 0]
[Sz_Win32ApiFcn_NetGroupEnum: B$ "NetGroupEnum", 0]
[Sz_Win32ApiFcn_NetGroupGetInfo: B$ "NetGroupGetInfo", 0]
[Sz_Win32ApiFcn_NetGroupGetUsers: B$ "NetGroupGetUsers", 0]
[Sz_Win32ApiFcn_NetGroupSetInfo: B$ "NetGroupSetInfo", 0]
[Sz_Win32ApiFcn_NetGroupSetUsers: B$ "NetGroupSetUsers", 0]
[Sz_Win32ApiFcn_NetLocalGroupAdd: B$ "NetLocalGroupAdd", 0]
[Sz_Win32ApiFcn_NetLocalGroupAddMember: B$ "NetLocalGroupAddMember", 0]
[Sz_Win32ApiFcn_NetLocalGroupAddMembers: B$ "NetLocalGroupAddMembers", 0]
[Sz_Win32ApiFcn_NetLocalGroupDel: B$ "NetLocalGroupDel", 0]
[Sz_Win32ApiFcn_NetLocalGroupDelMember: B$ "NetLocalGroupDelMember", 0]
[Sz_Win32ApiFcn_NetLocalGroupDelMembers: B$ "NetLocalGroupDelMembers", 0]
[Sz_Win32ApiFcn_NetLocalGroupEnum: B$ "NetLocalGroupEnum", 0]
[Sz_Win32ApiFcn_NetLocalGroupGetInfo: B$ "NetLocalGroupGetInfo", 0]
[Sz_Win32ApiFcn_NetLocalGroupGetMembers: B$ "NetLocalGroupGetMembers", 0]
[Sz_Win32ApiFcn_NetLocalGroupSetInfo: B$ "NetLocalGroupSetInfo", 0]
[Sz_Win32ApiFcn_NetLocalGroupSetMembers: B$ "NetLocalGroupSetMembers", 0]
[Sz_Win32ApiFcn_NetLogonSetServiceBits: B$ "NetLogonSetServiceBits", 0]
[Sz_Win32ApiFcn_NetMessageBufferSend: B$ "NetMessageBufferSend", 0]
[Sz_Win32ApiFcn_NetMessageNameAdd: B$ "NetMessageNameAdd", 0]
[Sz_Win32ApiFcn_NetMessageNameDel: B$ "NetMessageNameDel", 0]
[Sz_Win32ApiFcn_NetMessageNameEnum: B$ "NetMessageNameEnum", 0]
[Sz_Win32ApiFcn_NetMessageNameGetInfo: B$ "NetMessageNameGetInfo", 0]
[Sz_Win32ApiFcn_NetpAccessCheck: B$ "NetpAccessCheck", 0]
[Sz_Win32ApiFcn_NetpAccessCheckAndAudit: B$ "NetpAccessCheckAndAudit", 0]
[Sz_Win32ApiFcn_NetpAllocConfigName: B$ "NetpAllocConfigName", 0]
[Sz_Win32ApiFcn_NetpAllocStrFromStr: B$ "NetpAllocStrFromStr", 0]
[Sz_Win32ApiFcn_NetpAllocStrFromWStr: B$ "NetpAllocStrFromWStr", 0]
[Sz_Win32ApiFcn_NetpAllocTStrFromString: B$ "NetpAllocTStrFromString", 0]
[Sz_Win32ApiFcn_NetpAllocWStrFromStr: B$ "NetpAllocWStrFromStr", 0]
[Sz_Win32ApiFcn_NetpAllocWStrFromWStr: B$ "NetpAllocWStrFromWStr", 0]
[Sz_Win32ApiFcn_NetpApiStatusToNtStatus: B$ "NetpApiStatusToNtStatus", 0]
[Sz_Win32ApiFcn_NetpAssertFailed: B$ "NetpAssertFailed", 0]
[Sz_Win32ApiFcn_NetpCloseConfigData: B$ "NetpCloseConfigData", 0]
[Sz_Win32ApiFcn_NetpCopyStringToBuffer: B$ "NetpCopyStringToBuffer", 0]
[Sz_Win32ApiFcn_NetpCreateSecurityObject: B$ "NetpCreateSecurityObject", 0]
[Sz_Win32ApiFcn_NetpDbgDisplayServerInfo: B$ "NetpDbgDisplayServerInfo", 0]
[Sz_Win32ApiFcn_NetpDeleteSecurityObject: B$ "NetpDeleteSecurityObject", 0]
[Sz_Win32ApiFcn_NetpGetComputerName: B$ "NetpGetComputerName", 0]
[Sz_Win32ApiFcn_NetpGetConfigBool: B$ "NetpGetConfigBool", 0]
[Sz_Win32ApiFcn_NetpGetConfigDword: B$ "NetpGetConfigDword", 0]
[Sz_Win32ApiFcn_NetpGetConfigTStrArray: B$ "NetpGetConfigTStrArray", 0]
[Sz_Win32ApiFcn_NetpGetConfigValue: B$ "NetpGetConfigValue", 0]
[Sz_Win32ApiFcn_NetpGetDomainName: B$ "NetpGetDomainName", 0]
[Sz_Win32ApiFcn_NetpGetFileSecurity: B$ "NetpGetFileSecurity", 0]
[Sz_Win32ApiFcn_NetpGetPrivilege: B$ "NetpGetPrivilege", 0]
[Sz_Win32ApiFcn_NetpHexDump: B$ "NetpHexDump", 0]
[Sz_Win32ApiFcn_NetpInitOemString: B$ "NetpInitOemString", 0]
[Sz_Win32ApiFcn_NetpIsRemote: B$ "NetpIsRemote", 0]
[Sz_Win32ApiFcn_NetpIsUncComputerNameValid: B$ "NetpIsUncComputerNameValid", 0]
[Sz_Win32ApiFcn_NetpLocalTimeZoneOffset: B$ "NetpLocalTimeZoneOffset", 0]
[Sz_Win32ApiFcn_NetpLogonPutUnicodeString: B$ "NetpLogonPutUnicodeString", 0]
[Sz_Win32ApiFcn_NetpNetBiosAddName: B$ "NetpNetBiosAddName", 0]
[Sz_Win32ApiFcn_NetpNetBiosCall: B$ "NetpNetBiosCall", 0]
[Sz_Win32ApiFcn_NetpNetBiosDelName: B$ "NetpNetBiosDelName", 0]
[Sz_Win32ApiFcn_NetpNetBiosGetAdapterNumbers: B$ "NetpNetBiosGetAdapterNumbers", 0]
[Sz_Win32ApiFcn_NetpNetBiosHangup: B$ "NetpNetBiosHangup", 0]
[Sz_Win32ApiFcn_NetpNetBiosReceive: B$ "NetpNetBiosReceive", 0]
[Sz_Win32ApiFcn_NetpNetBiosReset: B$ "NetpNetBiosReset", 0]
[Sz_Win32ApiFcn_NetpNetBiosSend: B$ "NetpNetBiosSend", 0]
[Sz_Win32ApiFcn_NetpNetBiosStatusToApiStatus: B$ "NetpNetBiosStatusToApiStatus", 0]
[Sz_Win32ApiFcn_NetpNtStatusToApiStatus: B$ "NetpNtStatusToApiStatus", 0]
[Sz_Win32ApiFcn_NetpOpenConfigData: B$ "NetpOpenConfigData", 0]
[Sz_Win32ApiFcn_NetpPackString: B$ "NetpPackString", 0]
[Sz_Win32ApiFcn_NetpReleasePrivilege: B$ "NetpReleasePrivilege", 0]
[Sz_Win32ApiFcn_NetpSetConfigBool: B$ "NetpSetConfigBool", 0]
[Sz_Win32ApiFcn_NetpSetConfigDword: B$ "NetpSetConfigDword", 0]
[Sz_Win32ApiFcn_NetpSetConfigTStrArray: B$ "NetpSetConfigTStrArray", 0]
[Sz_Win32ApiFcn_NetpSetFileSecurity: B$ "NetpSetFileSecurity", 0]
[Sz_Win32ApiFcn_NetpSmbCheck: B$ "NetpSmbCheck", 0]
[Sz_Win32ApiFcn_NetpStringToNetBiosName: B$ "NetpStringToNetBiosName", 0]
[Sz_Win32ApiFcn_NetpTStrArrayEntryCount: B$ "NetpTStrArrayEntryCount", 0]
[Sz_Win32ApiFcn_NetpwNameCanonicalize: B$ "NetpwNameCanonicalize", 0]
[Sz_Win32ApiFcn_NetpwNameCompare: B$ "NetpwNameCompare", 0]
[Sz_Win32ApiFcn_NetpwNameValidate: B$ "NetpwNameValidate", 0]
[Sz_Win32ApiFcn_NetpwPathCanonicalize: B$ "NetpwPathCanonicalize", 0]
[Sz_Win32ApiFcn_NetpwPathCompare: B$ "NetpwPathCompare", 0]
[Sz_Win32ApiFcn_NetpwPathType: B$ "NetpwPathType", 0]
[Sz_Win32ApiFcn_NetQueryDisplayInformation: B$ "NetQueryDisplayInformation", 0]
[Sz_Win32ApiFcn_NetRemoteComputerSupports: B$ "NetRemoteComputerSupports", 0]
[Sz_Win32ApiFcn_NetRemoteTOD: B$ "NetRemoteTOD", 0]
[Sz_Win32ApiFcn_NetReplExportDirAdd: B$ "NetReplExportDirAdd", 0]
[Sz_Win32ApiFcn_NetReplExportDirDel: B$ "NetReplExportDirDel", 0]
[Sz_Win32ApiFcn_NetReplExportDirEnum: B$ "NetReplExportDirEnum", 0]
[Sz_Win32ApiFcn_NetReplExportDirGetInfo: B$ "NetReplExportDirGetInfo", 0]
[Sz_Win32ApiFcn_NetReplExportDirLock: B$ "NetReplExportDirLock", 0]
[Sz_Win32ApiFcn_NetReplExportDirSetInfo: B$ "NetReplExportDirSetInfo", 0]
[Sz_Win32ApiFcn_NetReplExportDirUnlock: B$ "NetReplExportDirUnlock", 0]
[Sz_Win32ApiFcn_NetReplGetInfo: B$ "NetReplGetInfo", 0]
[Sz_Win32ApiFcn_NetReplImportDirAdd: B$ "NetReplImportDirAdd", 0]
[Sz_Win32ApiFcn_NetReplImportDirDel: B$ "NetReplImportDirDel", 0]
[Sz_Win32ApiFcn_NetReplImportDirEnum: B$ "NetReplImportDirEnum", 0]
[Sz_Win32ApiFcn_NetReplImportDirGetInfo: B$ "NetReplImportDirGetInfo", 0]
[Sz_Win32ApiFcn_NetReplImportDirLock: B$ "NetReplImportDirLock", 0]
[Sz_Win32ApiFcn_NetReplImportDirUnlock: B$ "NetReplImportDirUnlock", 0]
[Sz_Win32ApiFcn_NetReplSetInfo: B$ "NetReplSetInfo", 0]
[Sz_Win32ApiFcn_NetScheduleJobAdd: B$ "NetScheduleJobAdd", 0]
[Sz_Win32ApiFcn_NetScheduleJobDel: B$ "NetScheduleJobDel", 0]
[Sz_Win32ApiFcn_NetScheduleJobEnum: B$ "NetScheduleJobEnum", 0]
[Sz_Win32ApiFcn_NetScheduleJobGetInfo: B$ "NetScheduleJobGetInfo", 0]
[Sz_Win32ApiFcn_NetSecurityGetInfo: B$ "NetSecurityGetInfo", 0]
[Sz_Win32ApiFcn_NetServerComputerNameAdd: B$ "NetServerComputerNameAdd", 0]
[Sz_Win32ApiFcn_NetServerComputerNameDel: B$ "NetServerComputerNameDel", 0]
[Sz_Win32ApiFcn_NetServerDiskEnum: B$ "NetServerDiskEnum", 0]
[Sz_Win32ApiFcn_NetServerEnum: B$ "NetServerEnum", 0]
[Sz_Win32ApiFcn_NetServerEnumEx: B$ "NetServerEnumEx", 0]
[Sz_Win32ApiFcn_NetServerGetInfo: B$ "NetServerGetInfo", 0]
[Sz_Win32ApiFcn_NetServerSetInfo: B$ "NetServerSetInfo", 0]
[Sz_Win32ApiFcn_NetServerTransportAdd: B$ "NetServerTransportAdd", 0]
[Sz_Win32ApiFcn_NetServerTransportAddEx: B$ "NetServerTransportAddEx", 0]
[Sz_Win32ApiFcn_NetServerTransportDel: B$ "NetServerTransportDel", 0]
[Sz_Win32ApiFcn_NetServerTransportEnum: B$ "NetServerTransportEnum", 0]
[Sz_Win32ApiFcn_NetServiceControl: B$ "NetServiceControl", 0]
[Sz_Win32ApiFcn_NetServiceEnum: B$ "NetServiceEnum", 0]
[Sz_Win32ApiFcn_NetServiceGetInfo: B$ "NetServiceGetInfo", 0]
[Sz_Win32ApiFcn_NetServiceInstall: B$ "NetServiceInstall", 0]
[Sz_Win32ApiFcn_NetSessionDel: B$ "NetSessionDel", 0]
[Sz_Win32ApiFcn_NetSessionEnum: B$ "NetSessionEnum", 0]
[Sz_Win32ApiFcn_NetSessionGetInfo: B$ "NetSessionGetInfo", 0]
[Sz_Win32ApiFcn_NetShareAdd: B$ "NetShareAdd", 0]
[Sz_Win32ApiFcn_NetShareCheck: B$ "NetShareCheck", 0]
[Sz_Win32ApiFcn_NetShareDel: B$ "NetShareDel", 0]
[Sz_Win32ApiFcn_NetShareDelSticky: B$ "NetShareDelSticky", 0]
[Sz_Win32ApiFcn_NetShareEnum: B$ "NetShareEnum", 0]
[Sz_Win32ApiFcn_NetShareEnumSticky: B$ "NetShareEnumSticky", 0]
[Sz_Win32ApiFcn_NetShareGetInfo: B$ "NetShareGetInfo", 0]
[Sz_Win32ApiFcn_NetShareSetInfo: B$ "NetShareSetInfo", 0]
[Sz_Win32ApiFcn_NetStatisticsGet: B$ "NetStatisticsGet", 0]
[Sz_Win32ApiFcn_NetUseAdd: B$ "NetUseAdd", 0]
[Sz_Win32ApiFcn_NetUseDel: B$ "NetUseDel", 0]
[Sz_Win32ApiFcn_NetUseEnum: B$ "NetUseEnum", 0]
[Sz_Win32ApiFcn_NetUseGetInfo: B$ "NetUseGetInfo", 0]
[Sz_Win32ApiFcn_NetUserAdd: B$ "NetUserAdd", 0]
[Sz_Win32ApiFcn_NetUserChangePassword: B$ "NetUserChangePassword", 0]
[Sz_Win32ApiFcn_NetUserDel: B$ "NetUserDel", 0]
[Sz_Win32ApiFcn_NetUserEnum: B$ "NetUserEnum", 0]
[Sz_Win32ApiFcn_NetUserGetGroups: B$ "NetUserGetGroups", 0]
[Sz_Win32ApiFcn_NetUserGetInfo: B$ "NetUserGetInfo", 0]
[Sz_Win32ApiFcn_NetUserGetLocalGroups: B$ "NetUserGetLocalGroups", 0]
[Sz_Win32ApiFcn_NetUserModalsGet: B$ "NetUserModalsGet", 0]
[Sz_Win32ApiFcn_NetUserModalsSet: B$ "NetUserModalsSet", 0]
[Sz_Win32ApiFcn_NetUserSetGroups: B$ "NetUserSetGroups", 0]
[Sz_Win32ApiFcn_NetUserSetInfo: B$ "NetUserSetInfo", 0]
[Sz_Win32ApiFcn_NetWkstaGetInfo: B$ "NetWkstaGetInfo", 0]
[Sz_Win32ApiFcn_NetWkstaSetInfo: B$ "NetWkstaSetInfo", 0]
[Sz_Win32ApiFcn_NetWkstaTransportAdd: B$ "NetWkstaTransportAdd", 0]
[Sz_Win32ApiFcn_NetWkstaTransportDel: B$ "NetWkstaTransportDel", 0]
[Sz_Win32ApiFcn_NetWkstaTransportEnum: B$ "NetWkstaTransportEnum", 0]
[Sz_Win32ApiFcn_NetWkstaUserEnum: B$ "NetWkstaUserEnum", 0]
[Sz_Win32ApiFcn_NetWkstaUserGetInfo: B$ "NetWkstaUserGetInfo", 0]
[Sz_Win32ApiFcn_NetWkstaUserSetInfo: B$ "NetWkstaUserSetInfo", 0]
[Sz_Win32ApiFcn_NFM_Decompress: B$ "NFM_Decompress", 0]
[Sz_Win32ApiFcn_NFM_Prepare: B$ "NFM_Prepare", 0]
[Sz_Win32ApiFcn_NFMDestroyContext: B$ "NFMDestroyContext", 0]
[Sz_Win32ApiFcn_NFMInitializeContext: B$ "NFMInitializeContext", 0]
[Sz_Win32ApiFcn_NlBindingAddServerToCache: B$ "NlBindingAddServerToCache", 0]
[Sz_Win32ApiFcn_NlBindingRemoveServerFromCache: B$ "NlBindingRemoveServerFromCache", 0]
[Sz_Win32ApiFcn_normalize: B$ "normalize", 0]
[Sz_Win32ApiFcn_NotfDeliverNotification: B$ "NotfDeliverNotification", 0]
[Sz_Win32ApiFcn_NotifyBootConfigStatus: B$ "NotifyBootConfigStatus", 0]
[Sz_Win32ApiFcn_NotifyCallbackData: B$ "NotifyCallbackData", 0]
[Sz_Win32ApiFcn_NotifyChangeEventLog: B$ "NotifyChangeEventLog", 0]
[Sz_Win32ApiFcn_NotifyWinEvent: B$ "NotifyWinEvent", 0]
[Sz_Win32ApiFcn_NPLoadNameSpaces: B$ "NPLoadNameSpaces", 0]
[Sz_Win32ApiFcn_NtAcsLan: B$ "NtAcsLan", 0]
[Sz_Win32ApiFcn_ntohl: B$ "ntohl", 0]
[Sz_Win32ApiFcn_ntohs: B$ "ntohs", 0]
[Sz_Win32ApiFcn_OaBuildVersion: B$ "OaBuildVersion", 0]
[Sz_Win32ApiFcn_OACreateTypeLib2: B$ "OACreateTypeLib2", 0]
[Sz_Win32ApiFcn_OBJECT_INQ_FN: B$ "OBJECT_INQ_FN", 0]
[Sz_Win32ApiFcn_ObjectCloseAuditAlarmA: B$ "ObjectCloseAuditAlarmA", 0]
[Sz_Win32ApiFcn_ObjectDeleteAuditAlarmA: B$ "ObjectDeleteAuditAlarmA", 0]
[Sz_Win32ApiFcn_ObjectFromLresult: B$ "ObjectFromLresult", 0]
[Sz_Win32ApiFcn_ObjectOpenAuditAlarmA: B$ "ObjectOpenAuditAlarmA", 0]
[Sz_Win32ApiFcn_ObjectPrivilegeAuditAlarmA: B$ "ObjectPrivilegeAuditAlarmA", 0]
[Sz_Win32ApiFcn_ObtainUserAgentString: B$ "ObtainUserAgentString", 0]
[Sz_Win32ApiFcn_octahedron: B$ "octahedron", 0]
[Sz_Win32ApiFcn_OemKeyScan: B$ "OemKeyScan", 0]
[Sz_Win32ApiFcn_OemToCharA: B$ "OemToCharA", 0]
[Sz_Win32ApiFcn_OemToCharBuffA: B$ "OemToCharBuffA", 0]
[Sz_Win32ApiFcn_OfflineClusterGroup: B$ "OfflineClusterGroup", 0]
[Sz_Win32ApiFcn_OfflineClusterResource: B$ "OfflineClusterResource", 0]
[Sz_Win32ApiFcn_OffsetClipRgn: B$ "OffsetClipRgn", 0]
[Sz_Win32ApiFcn_OffsetPenData: B$ "OffsetPenData", 0]
[Sz_Win32ApiFcn_OffsetRect: B$ "OffsetRect", 0]
[Sz_Win32ApiFcn_OffsetRgn: B$ "OffsetRgn", 0]
[Sz_Win32ApiFcn_OffsetViewportOrgEx: B$ "OffsetViewportOrgEx", 0]
[Sz_Win32ApiFcn_OffsetWindowOrgEx: B$ "OffsetWindowOrgEx", 0]
[Sz_Win32ApiFcn_OleBuildVersion: B$ "OleBuildVersion", 0]
[Sz_Win32ApiFcn_OleConvertIStorageToOLESTREAM: B$ "OleConvertIStorageToOLESTREAM", 0]
[Sz_Win32ApiFcn_OleConvertIStorageToOLESTREAMEx: B$ "OleConvertIStorageToOLESTREAMEx", 0]
[Sz_Win32ApiFcn_OleConvertOLESTREAMToIStorage: B$ "OleConvertOLESTREAMToIStorage", 0]
[Sz_Win32ApiFcn_OleConvertOLESTREAMToIStorageEx: B$ "OleConvertOLESTREAMToIStorageEx", 0]
[Sz_Win32ApiFcn_OleCreate: B$ "OleCreate", 0]
[Sz_Win32ApiFcn_OleCreateDefaultHandler: B$ "OleCreateDefaultHandler", 0]
[Sz_Win32ApiFcn_OleCreateEmbeddingHelper: B$ "OleCreateEmbeddingHelper", 0]
[Sz_Win32ApiFcn_OleCreateEx: B$ "OleCreateEx", 0]
[Sz_Win32ApiFcn_OleCreateFontIndirect: B$ "OleCreateFontIndirect", 0]
[Sz_Win32ApiFcn_OleCreateFromData: B$ "OleCreateFromData", 0]
[Sz_Win32ApiFcn_OleCreateFromDataEx: B$ "OleCreateFromDataEx", 0]
[Sz_Win32ApiFcn_OleCreateFromFile: B$ "OleCreateFromFile", 0]
[Sz_Win32ApiFcn_OleCreateFromFileEx: B$ "OleCreateFromFileEx", 0]
[Sz_Win32ApiFcn_OleCreateLink: B$ "OleCreateLink", 0]
[Sz_Win32ApiFcn_OleCreateLinkEx: B$ "OleCreateLinkEx", 0]
[Sz_Win32ApiFcn_OleCreateLinkFromData: B$ "OleCreateLinkFromData", 0]
[Sz_Win32ApiFcn_OleCreateLinkFromDataEx: B$ "OleCreateLinkFromDataEx", 0]
[Sz_Win32ApiFcn_OleCreateLinkToFile: B$ "OleCreateLinkToFile", 0]
[Sz_Win32ApiFcn_OleCreateLinkToFileEx: B$ "OleCreateLinkToFileEx", 0]
[Sz_Win32ApiFcn_OleCreateMenuDescriptor: B$ "OleCreateMenuDescriptor", 0]
[Sz_Win32ApiFcn_OleCreatePictureIndirect: B$ "OleCreatePictureIndirect", 0]
[Sz_Win32ApiFcn_OleCreatePropertyFrame: B$ "OleCreatePropertyFrame", 0]
[Sz_Win32ApiFcn_OleCreatePropertyFrameIndirect: B$ "OleCreatePropertyFrameIndirect", 0]
[Sz_Win32ApiFcn_OleCreateStaticFromData: B$ "OleCreateStaticFromData", 0]
[Sz_Win32ApiFcn_OleDestroyMenuDescriptor: B$ "OleDestroyMenuDescriptor", 0]
[Sz_Win32ApiFcn_OleDoAutoConvert: B$ "OleDoAutoConvert", 0]
[Sz_Win32ApiFcn_OleDraw: B$ "OleDraw", 0]
[Sz_Win32ApiFcn_OleDuplicateData: B$ "OleDuplicateData", 0]
[Sz_Win32ApiFcn_OleFlushClipboard: B$ "OleFlushClipboard", 0]
[Sz_Win32ApiFcn_OleGetAutoConvert: B$ "OleGetAutoConvert", 0]
[Sz_Win32ApiFcn_OleGetClipboard: B$ "OleGetClipboard", 0]
[Sz_Win32ApiFcn_OleGetIconOfClass: B$ "OleGetIconOfClass", 0]
[Sz_Win32ApiFcn_OleGetIconOfFile: B$ "OleGetIconOfFile", 0]
[Sz_Win32ApiFcn_OleIconToCursor: B$ "OleIconToCursor", 0]
[Sz_Win32ApiFcn_OleInitialize: B$ "OleInitialize", 0]
[Sz_Win32ApiFcn_OleIsCurrentClipboard: B$ "OleIsCurrentClipboard", 0]
[Sz_Win32ApiFcn_OleIsRunning: B$ "OleIsRunning", 0]
[Sz_Win32ApiFcn_OleLoad: B$ "OleLoad", 0]
[Sz_Win32ApiFcn_OleLoadFromStream: B$ "OleLoadFromStream", 0]
[Sz_Win32ApiFcn_OleLoadPicture: B$ "OleLoadPicture", 0]
[Sz_Win32ApiFcn_OleLoadPictureEx: B$ "OleLoadPictureEx", 0]
[Sz_Win32ApiFcn_OleLoadPictureFile: B$ "OleLoadPictureFile", 0]
[Sz_Win32ApiFcn_OleLoadPictureFileEx: B$ "OleLoadPictureFileEx", 0]
[Sz_Win32ApiFcn_OleLoadPicturePath: B$ "OleLoadPicturePath", 0]
[Sz_Win32ApiFcn_OleLockRunning: B$ "OleLockRunning", 0]
[Sz_Win32ApiFcn_OleMetafilePictFromIconAndLabel: B$ "OleMetafilePictFromIconAndLabel", 0]
[Sz_Win32ApiFcn_OleNoteObjectVisible: B$ "OleNoteObjectVisible", 0]
[Sz_Win32ApiFcn_OleQueryCreateFromData: B$ "OleQueryCreateFromData", 0]
[Sz_Win32ApiFcn_OleQueryLinkFromData: B$ "OleQueryLinkFromData", 0]
[Sz_Win32ApiFcn_OleRegEnumFormatEtc: B$ "OleRegEnumFormatEtc", 0]
[Sz_Win32ApiFcn_OleRegEnumVerbs: B$ "OleRegEnumVerbs", 0]
[Sz_Win32ApiFcn_OleRegGetMiscStatus: B$ "OleRegGetMiscStatus", 0]
[Sz_Win32ApiFcn_OleRegGetUserType: B$ "OleRegGetUserType", 0]
[Sz_Win32ApiFcn_OleRun: B$ "OleRun", 0]
[Sz_Win32ApiFcn_OleSave: B$ "OleSave", 0]
[Sz_Win32ApiFcn_OleSavePictureFile: B$ "OleSavePictureFile", 0]
[Sz_Win32ApiFcn_OleSaveToStream: B$ "OleSaveToStream", 0]
[Sz_Win32ApiFcn_OleSaveToStreamEx: B$ "OleSaveToStreamEx", 0]
[Sz_Win32ApiFcn_OleSetAutoConvert: B$ "OleSetAutoConvert", 0]
[Sz_Win32ApiFcn_OleSetClipboard: B$ "OleSetClipboard", 0]
[Sz_Win32ApiFcn_OleSetContainedObject: B$ "OleSetContainedObject", 0]
[Sz_Win32ApiFcn_OleSetMenuDescriptor: B$ "OleSetMenuDescriptor", 0]
[Sz_Win32ApiFcn_OleTranslateAccelerator: B$ "OleTranslateAccelerator", 0]
[Sz_Win32ApiFcn_OleTranslateColor: B$ "OleTranslateColor", 0]
[Sz_Win32ApiFcn_OleUIAddVerbMenu: B$ "OleUIAddVerbMenu", 0]
[Sz_Win32ApiFcn_OleUIAddVerbMenuA: B$ "OleUIAddVerbMenuA", 0]
[Sz_Win32ApiFcn_OleUIBusy: B$ "OleUIBusy", 0]
[Sz_Win32ApiFcn_OleUIBusyA: B$ "OleUIBusyA", 0]
[Sz_Win32ApiFcn_OleUICanConvertOrActivateAs: B$ "OleUICanConvertOrActivateAs", 0]
[Sz_Win32ApiFcn_OleUIChangeIcon: B$ "OleUIChangeIcon", 0]
[Sz_Win32ApiFcn_OleUIChangeIconA: B$ "OleUIChangeIconA", 0]
[Sz_Win32ApiFcn_OleUIChangeSourceA: B$ "OleUIChangeSourceA", 0]
[Sz_Win32ApiFcn_OleUIConvert: B$ "OleUIConvert", 0]
[Sz_Win32ApiFcn_OleUIConvertA: B$ "OleUIConvertA", 0]
[Sz_Win32ApiFcn_OleUIEditLinks: B$ "OleUIEditLinks", 0]
[Sz_Win32ApiFcn_OleUIEditLinksA: B$ "OleUIEditLinksA", 0]
[Sz_Win32ApiFcn_OleUIInsertObject: B$ "OleUIInsertObject", 0]
[Sz_Win32ApiFcn_OleUIInsertObjectA: B$ "OleUIInsertObjectA", 0]
[Sz_Win32ApiFcn_OleUIObjectPropertiesA: B$ "OleUIObjectPropertiesA", 0]
[Sz_Win32ApiFcn_OleUIPasteSpecial: B$ "OleUIPasteSpecial", 0]
[Sz_Win32ApiFcn_OleUIPasteSpecialA: B$ "OleUIPasteSpecialA", 0]
[Sz_Win32ApiFcn_OleUIUpdateLinks: B$ "OleUIUpdateLinks", 0]
[Sz_Win32ApiFcn_OleUIUpdateLinksA: B$ "OleUIUpdateLinksA", 0]
[Sz_Win32ApiFcn_OleUninitialize: B$ "OleUninitialize", 0]
[Sz_Win32ApiFcn_OnlineClusterGroup: B$ "OnlineClusterGroup", 0]
[Sz_Win32ApiFcn_OnlineClusterResource: B$ "OnlineClusterResource", 0]
[Sz_Win32ApiFcn_OpenAndMapFileForRead: B$ "OpenAndMapFileForRead", 0]
[Sz_Win32ApiFcn_OpenBackupEventLogA: B$ "OpenBackupEventLogA", 0]
[Sz_Win32ApiFcn_OpenClipboard: B$ "OpenClipboard", 0]
[Sz_Win32ApiFcn_OpenCluster: B$ "OpenCluster", 0]
[Sz_Win32ApiFcn_OpenClusterGroup: B$ "OpenClusterGroup", 0]
[Sz_Win32ApiFcn_OpenClusterNetInterface: B$ "OpenClusterNetInterface", 0]
[Sz_Win32ApiFcn_OpenClusterNetwork: B$ "OpenClusterNetwork", 0]
[Sz_Win32ApiFcn_OpenClusterNode: B$ "OpenClusterNode", 0]
[Sz_Win32ApiFcn_OpenClusterResource: B$ "OpenClusterResource", 0]
[Sz_Win32ApiFcn_OpenColorProfileA: B$ "OpenColorProfileA", 0]
[Sz_Win32ApiFcn_OpenDesktopA: B$ "OpenDesktopA", 0]
[Sz_Win32ApiFcn_OpenDriver: B$ "OpenDriver", 0]
[Sz_Win32ApiFcn_OpenEventA: B$ "OpenEventA", 0]
[Sz_Win32ApiFcn_OpenEventLogA: B$ "OpenEventLogA", 0]
[Sz_Win32ApiFcn_OpenFile: B$ "OpenFile", 0]
[Sz_Win32ApiFcn_OpenFileMappingA: B$ "OpenFileMappingA", 0]
[Sz_Win32ApiFcn_OpenIcon: B$ "OpenIcon", 0]
[Sz_Win32ApiFcn_OpenIMsgOnIStg: B$ "OpenIMsgOnIStg", 0]
[Sz_Win32ApiFcn_OpenIMsgSession: B$ "OpenIMsgSession", 0]
[Sz_Win32ApiFcn_OpenInputDesktop: B$ "OpenInputDesktop", 0]
[Sz_Win32ApiFcn_OpenJobObjectA: B$ "OpenJobObjectA", 0]
[Sz_Win32ApiFcn_OpenMutexA: B$ "OpenMutexA", 0]
[Sz_Win32ApiFcn_OpenNtmsNotification: B$ "OpenNtmsNotification", 0]
[Sz_Win32ApiFcn_OpenNtmsSessionA: B$ "OpenNtmsSessionA", 0]
[Sz_Win32ApiFcn_OpenOrCreateStream: B$ "OpenOrCreateStream", 0]
[Sz_Win32ApiFcn_OpenPrinterA: B$ "OpenPrinterA", 0]
[Sz_Win32ApiFcn_OpenProcess: B$ "OpenProcess", 0]
[Sz_Win32ApiFcn_OpenProcessToken: B$ "OpenProcessToken", 0]
[Sz_Win32ApiFcn_OpenProfileUserMapping: B$ "OpenProfileUserMapping", 0]
[Sz_Win32ApiFcn_OpenRawA: B$ "OpenRawA", 0]
[Sz_Win32ApiFcn_OpenSCManagerA: B$ "OpenSCManagerA", 0]
[Sz_Win32ApiFcn_OpenSemaphoreA: B$ "OpenSemaphoreA", 0]
[Sz_Win32ApiFcn_OpenServiceA: B$ "OpenServiceA", 0]
[Sz_Win32ApiFcn_OpenStream: B$ "OpenStream", 0]
[Sz_Win32ApiFcn_OpenStreamOnFile: B$ "OpenStreamOnFile", 0]
[Sz_Win32ApiFcn_OpenThreadToken: B$ "OpenThreadToken", 0]
[Sz_Win32ApiFcn_OpenTnefStream: B$ "OpenTnefStream", 0]
[Sz_Win32ApiFcn_OpenTnefStreamEx: B$ "OpenTnefStreamEx", 0]
[Sz_Win32ApiFcn_OpenWaitableTimerA: B$ "OpenWaitableTimerA", 0]
[Sz_Win32ApiFcn_OpenWindowStationA: B$ "OpenWindowStationA", 0]
[Sz_Win32ApiFcn_OssX509SpcIndirectDataContentDecode: B$ "OssX509SpcIndirectDataContentDecode", 0]
[Sz_Win32ApiFcn_OssX509SpcIndirectDataContentEncode: B$ "OssX509SpcIndirectDataContentEncode", 0]
[Sz_Win32ApiFcn_OutOfMemory: B$ "OutOfMemory", 0]
[Sz_Win32ApiFcn_OutputDebugStringA: B$ "OutputDebugStringA", 0]
[Sz_Win32ApiFcn_PackDDElParam: B$ "PackDDElParam", 0]
[Sz_Win32ApiFcn_PageSetupDlgA: B$ "PageSetupDlgA", 0]
[Sz_Win32ApiFcn_PaintDesktop: B$ "PaintDesktop", 0]
[Sz_Win32ApiFcn_PaintRgn: B$ "PaintRgn", 0]
[Sz_Win32ApiFcn_ParseX509EncodedCertificateForListBoxEntry: B$ "ParseX509EncodedCertificateForListBoxEntry", 0]
[Sz_Win32ApiFcn_PatBlt: B$ "PatBlt", 0]
[Sz_Win32ApiFcn_PathAddBackslashA: B$ "PathAddBackslashA", 0]
[Sz_Win32ApiFcn_PathAddExtensionA: B$ "PathAddExtensionA", 0]
[Sz_Win32ApiFcn_PathAppendA: B$ "PathAppendA", 0]
[Sz_Win32ApiFcn_PathBuildRootA: B$ "PathBuildRootA", 0]
[Sz_Win32ApiFcn_PathCanonicalizeA: B$ "PathCanonicalizeA", 0]
[Sz_Win32ApiFcn_PathCombineA: B$ "PathCombineA", 0]
[Sz_Win32ApiFcn_PathCommonPrefixA: B$ "PathCommonPrefixA", 0]
[Sz_Win32ApiFcn_PathCompactPathA: B$ "PathCompactPathA", 0]
[Sz_Win32ApiFcn_PathCompactPathExA: B$ "PathCompactPathExA", 0]
[Sz_Win32ApiFcn_PathCreateFromUrlA: B$ "PathCreateFromUrlA", 0]
[Sz_Win32ApiFcn_PathFileExistsA: B$ "PathFileExistsA", 0]
[Sz_Win32ApiFcn_PathFindExtensionA: B$ "PathFindExtensionA", 0]
[Sz_Win32ApiFcn_PathFindFileNameA: B$ "PathFindFileNameA", 0]
[Sz_Win32ApiFcn_PathFindNextComponentA: B$ "PathFindNextComponentA", 0]
[Sz_Win32ApiFcn_PathFindOnPathA: B$ "PathFindOnPathA", 0]
[Sz_Win32ApiFcn_PathGetArgsA: B$ "PathGetArgsA", 0]
[Sz_Win32ApiFcn_PathGetCharTypeA: B$ "PathGetCharTypeA", 0]
[Sz_Win32ApiFcn_PathGetDriveNumberA: B$ "PathGetDriveNumberA", 0]
[Sz_Win32ApiFcn_PathIsContentTypeA: B$ "PathIsContentTypeA", 0]
[Sz_Win32ApiFcn_PathIsDirectoryA: B$ "PathIsDirectoryA", 0]
[Sz_Win32ApiFcn_PathIsFileSpecA: B$ "PathIsFileSpecA", 0]
[Sz_Win32ApiFcn_PathIsPrefixA: B$ "PathIsPrefixA", 0]
[Sz_Win32ApiFcn_PathIsRelativeA: B$ "PathIsRelativeA", 0]
[Sz_Win32ApiFcn_PathIsRootA: B$ "PathIsRootA", 0]
[Sz_Win32ApiFcn_PathIsSameRootA: B$ "PathIsSameRootA", 0]
[Sz_Win32ApiFcn_PathIsSystemFolderA: B$ "PathIsSystemFolderA", 0]
[Sz_Win32ApiFcn_PathIsUNCA: B$ "PathIsUNCA", 0]
[Sz_Win32ApiFcn_PathIsUNCServerA: B$ "PathIsUNCServerA", 0]
[Sz_Win32ApiFcn_PathIsUNCServerShareA: B$ "PathIsUNCServerShareA", 0]
[Sz_Win32ApiFcn_PathIsURLA: B$ "PathIsURLA", 0]
[Sz_Win32ApiFcn_PathMakePrettyA: B$ "PathMakePrettyA", 0]
[Sz_Win32ApiFcn_PathMakeSystemFolderA: B$ "PathMakeSystemFolderA", 0]
[Sz_Win32ApiFcn_PathMatchSpecA: B$ "PathMatchSpecA", 0]
[Sz_Win32ApiFcn_PathParseIconLocationA: B$ "PathParseIconLocationA", 0]
[Sz_Win32ApiFcn_PathQuoteSpacesA: B$ "PathQuoteSpacesA", 0]
[Sz_Win32ApiFcn_PathRelativePathToA: B$ "PathRelativePathToA", 0]
[Sz_Win32ApiFcn_PathRemoveArgsA: B$ "PathRemoveArgsA", 0]
[Sz_Win32ApiFcn_PathRemoveBackslashA: B$ "PathRemoveBackslashA", 0]
[Sz_Win32ApiFcn_PathRemoveBlanksA: B$ "PathRemoveBlanksA", 0]
[Sz_Win32ApiFcn_PathRemoveExtensionA: B$ "PathRemoveExtensionA", 0]
[Sz_Win32ApiFcn_PathRemoveFileSpecA: B$ "PathRemoveFileSpecA", 0]
[Sz_Win32ApiFcn_PathRenameExtensionA: B$ "PathRenameExtensionA", 0]
[Sz_Win32ApiFcn_PathSearchAndQualifyA: B$ "PathSearchAndQualifyA", 0]
[Sz_Win32ApiFcn_PathSetDlgItemPathA: B$ "PathSetDlgItemPathA", 0]
[Sz_Win32ApiFcn_PathSkipRootA: B$ "PathSkipRootA", 0]
[Sz_Win32ApiFcn_PathStripPathA: B$ "PathStripPathA", 0]
[Sz_Win32ApiFcn_PathStripToRootA: B$ "PathStripToRootA", 0]
[Sz_Win32ApiFcn_PathToRegion: B$ "PathToRegion", 0]
[Sz_Win32ApiFcn_PathUnmakeSystemFolderA: B$ "PathUnmakeSystemFolderA", 0]
[Sz_Win32ApiFcn_PathUnquoteSpacesA: B$ "PathUnquoteSpacesA", 0]
[Sz_Win32ApiFcn_PauseClusterNode: B$ "PauseClusterNode", 0]
[Sz_Win32ApiFcn_PdhAddCounterA: B$ "PdhAddCounterA", 0]
[Sz_Win32ApiFcn_PdhBrowseCountersA: B$ "PdhBrowseCountersA", 0]
[Sz_Win32ApiFcn_PdhCalculateCounterFromRawValue: B$ "PdhCalculateCounterFromRawValue", 0]
[Sz_Win32ApiFcn_PdhCloseLog: B$ "PdhCloseLog", 0]
[Sz_Win32ApiFcn_PdhCloseQuery: B$ "PdhCloseQuery", 0]
[Sz_Win32ApiFcn_PdhCollectQueryData: B$ "PdhCollectQueryData", 0]
[Sz_Win32ApiFcn_PdhCollectQueryDataEx: B$ "PdhCollectQueryDataEx", 0]
[Sz_Win32ApiFcn_PdhComputeCounterStatistics: B$ "PdhComputeCounterStatistics", 0]
[Sz_Win32ApiFcn_PdhConnectMachineA: B$ "PdhConnectMachineA", 0]
[Sz_Win32ApiFcn_PdhDecodeWmiPathA: B$ "PdhDecodeWmiPathA", 0]
[Sz_Win32ApiFcn_PdhEncodeWmiPathA: B$ "PdhEncodeWmiPathA", 0]
[Sz_Win32ApiFcn_PdhEnumMachinesA: B$ "PdhEnumMachinesA", 0]
[Sz_Win32ApiFcn_PdhEnumObjectItemsA: B$ "PdhEnumObjectItemsA", 0]
[Sz_Win32ApiFcn_PdhEnumObjectsA: B$ "PdhEnumObjectsA", 0]
[Sz_Win32ApiFcn_PdhExpandCounterPathA: B$ "PdhExpandCounterPathA", 0]
[Sz_Win32ApiFcn_PdhFormatFromRawValue: B$ "PdhFormatFromRawValue", 0]
[Sz_Win32ApiFcn_PdhGetCounterInfoA: B$ "PdhGetCounterInfoA", 0]
[Sz_Win32ApiFcn_PdhGetCounterTimeBase: B$ "PdhGetCounterTimeBase", 0]
[Sz_Win32ApiFcn_PdhGetDataSourceTimeRangeA: B$ "PdhGetDataSourceTimeRangeA", 0]
[Sz_Win32ApiFcn_PdhGetDefaultPerfCounterA: B$ "PdhGetDefaultPerfCounterA", 0]
[Sz_Win32ApiFcn_PdhGetDefaultPerfObjectA: B$ "PdhGetDefaultPerfObjectA", 0]
[Sz_Win32ApiFcn_PdhGetDllVersion: B$ "PdhGetDllVersion", 0]
[Sz_Win32ApiFcn_PdhGetFormattedCounterArrayA: B$ "PdhGetFormattedCounterArrayA", 0]
[Sz_Win32ApiFcn_PdhGetFormattedCounterValue: B$ "PdhGetFormattedCounterValue", 0]
[Sz_Win32ApiFcn_PdhGetLogFileSize: B$ "PdhGetLogFileSize", 0]
[Sz_Win32ApiFcn_PdhGetRawCounterArrayA: B$ "PdhGetRawCounterArrayA", 0]
[Sz_Win32ApiFcn_PdhGetRawCounterValue: B$ "PdhGetRawCounterValue", 0]
[Sz_Win32ApiFcn_PdhIsRealTimeQuery: B$ "PdhIsRealTimeQuery", 0]
[Sz_Win32ApiFcn_PdhLogServiceCommandA: B$ "PdhLogServiceCommandA", 0]
[Sz_Win32ApiFcn_PdhLogServiceControlA: B$ "PdhLogServiceControlA", 0]
[Sz_Win32ApiFcn_PdhLookupPerfIndexByNameA: B$ "PdhLookupPerfIndexByNameA", 0]
[Sz_Win32ApiFcn_PdhLookupPerfNameByIndexA: B$ "PdhLookupPerfNameByIndexA", 0]
[Sz_Win32ApiFcn_PdhMakeCounterPathA: B$ "PdhMakeCounterPathA", 0]
[Sz_Win32ApiFcn_PdhOpenLogA: B$ "PdhOpenLogA", 0]
[Sz_Win32ApiFcn_PdhOpenQueryA: B$ "PdhOpenQueryA", 0]
[Sz_Win32ApiFcn_PdhParseCounterPathA: B$ "PdhParseCounterPathA", 0]
[Sz_Win32ApiFcn_PdhParseInstanceNameA: B$ "PdhParseInstanceNameA", 0]
[Sz_Win32ApiFcn_PdhReadRawLogRecord: B$ "PdhReadRawLogRecord", 0]
[Sz_Win32ApiFcn_PdhRemoveCounter: B$ "PdhRemoveCounter", 0]
[Sz_Win32ApiFcn_PdhSelectDataSourceA: B$ "PdhSelectDataSourceA", 0]
[Sz_Win32ApiFcn_PdhSetCounterScaleFactor: B$ "PdhSetCounterScaleFactor", 0]
[Sz_Win32ApiFcn_PdhSetQueryTimeRange: B$ "PdhSetQueryTimeRange", 0]
[Sz_Win32ApiFcn_PdhUpdateLogA: B$ "PdhUpdateLogA", 0]
[Sz_Win32ApiFcn_PdhValidatePathA: B$ "PdhValidatePathA", 0]
[Sz_Win32ApiFcn_PdhVbAddCounter: B$ "PdhVbAddCounter", 0]
[Sz_Win32ApiFcn_PdhVbCreateCounterPathList: B$ "PdhVbCreateCounterPathList", 0]
[Sz_Win32ApiFcn_PdhVbGetCounterPathElements: B$ "PdhVbGetCounterPathElements", 0]
[Sz_Win32ApiFcn_PdhVbGetCounterPathFromList: B$ "PdhVbGetCounterPathFromList", 0]
[Sz_Win32ApiFcn_PdhVbGetDoubleCounterValue: B$ "PdhVbGetDoubleCounterValue", 0]
[Sz_Win32ApiFcn_PdhVbGetOneCounterPath: B$ "PdhVbGetOneCounterPath", 0]
[Sz_Win32ApiFcn_PdhVbIsGoodStatus: B$ "PdhVbIsGoodStatus", 0]
[Sz_Win32ApiFcn_PdhVbOpenQuery: B$ "PdhVbOpenQuery", 0]
[Sz_Win32ApiFcn_PeekConsoleInputA: B$ "PeekConsoleInputA", 0]
[Sz_Win32ApiFcn_PeekMessageA: B$ "PeekMessageA", 0]
[Sz_Win32ApiFcn_PeekNamedPipe: B$ "PeekNamedPipe", 0]
[Sz_Win32ApiFcn_PeekPenInput: B$ "PeekPenInput", 0]
[Sz_Win32ApiFcn_PenDataFromBuffer: B$ "PenDataFromBuffer", 0]
[Sz_Win32ApiFcn_PenDataToBuffer: B$ "PenDataToBuffer", 0]
[Sz_Win32ApiFcn_pentagon: B$ "pentagon", 0]
[Sz_Win32ApiFcn_perpnorm: B$ "perpnorm", 0]
[Sz_Win32ApiFcn_phoneClose: B$ "phoneClose", 0]
[Sz_Win32ApiFcn_phoneConfigDialogA: B$ "phoneConfigDialogA", 0]
[Sz_Win32ApiFcn_phoneDevSpecific: B$ "phoneDevSpecific", 0]
[Sz_Win32ApiFcn_phoneGetButtonInfoA: B$ "phoneGetButtonInfoA", 0]
[Sz_Win32ApiFcn_phoneGetData: B$ "phoneGetData", 0]
[Sz_Win32ApiFcn_phoneGetDevCapsA: B$ "phoneGetDevCapsA", 0]
[Sz_Win32ApiFcn_phoneGetDisplay: B$ "phoneGetDisplay", 0]
[Sz_Win32ApiFcn_phoneGetGain: B$ "phoneGetGain", 0]
[Sz_Win32ApiFcn_phoneGetHookSwitch: B$ "phoneGetHookSwitch", 0]
[Sz_Win32ApiFcn_phoneGetIconA: B$ "phoneGetIconA", 0]
[Sz_Win32ApiFcn_phoneGetIDA: B$ "phoneGetIDA", 0]
[Sz_Win32ApiFcn_phoneGetLamp: B$ "phoneGetLamp", 0]
[Sz_Win32ApiFcn_phoneGetMessage: B$ "phoneGetMessage", 0]
[Sz_Win32ApiFcn_phoneGetRing: B$ "phoneGetRing", 0]
[Sz_Win32ApiFcn_phoneGetStatusA: B$ "phoneGetStatusA", 0]
[Sz_Win32ApiFcn_phoneGetStatusMessages: B$ "phoneGetStatusMessages", 0]
[Sz_Win32ApiFcn_phoneGetVolume: B$ "phoneGetVolume", 0]
[Sz_Win32ApiFcn_phoneInitialize: B$ "phoneInitialize", 0]
[Sz_Win32ApiFcn_phoneInitializeExA: B$ "phoneInitializeExA", 0]
[Sz_Win32ApiFcn_phoneNegotiateAPIVersion: B$ "phoneNegotiateAPIVersion", 0]
[Sz_Win32ApiFcn_phoneNegotiateExtVersion: B$ "phoneNegotiateExtVersion", 0]
[Sz_Win32ApiFcn_phoneOpen: B$ "phoneOpen", 0]
[Sz_Win32ApiFcn_phoneSetButtonInfoA: B$ "phoneSetButtonInfoA", 0]
[Sz_Win32ApiFcn_phoneSetData: B$ "phoneSetData", 0]
[Sz_Win32ApiFcn_phoneSetDisplay: B$ "phoneSetDisplay", 0]
[Sz_Win32ApiFcn_phoneSetGain: B$ "phoneSetGain", 0]
[Sz_Win32ApiFcn_phoneSetHookSwitch: B$ "phoneSetHookSwitch", 0]
[Sz_Win32ApiFcn_phoneSetLamp: B$ "phoneSetLamp", 0]
[Sz_Win32ApiFcn_phoneSetRing: B$ "phoneSetRing", 0]
[Sz_Win32ApiFcn_phoneSetStatusMessages: B$ "phoneSetStatusMessages", 0]
[Sz_Win32ApiFcn_phoneSetVolume: B$ "phoneSetVolume", 0]
[Sz_Win32ApiFcn_phoneShutdown: B$ "phoneShutdown", 0]
[Sz_Win32ApiFcn_Pie: B$ "Pie", 0]
[Sz_Win32ApiFcn_PixelFormatDescriptorFromDc: B$ "PixelFormatDescriptorFromDc", 0]
[Sz_Win32ApiFcn_PlayEnhMetaFile: B$ "PlayEnhMetaFile", 0]
[Sz_Win32ApiFcn_PlayEnhMetaFileRecord: B$ "PlayEnhMetaFileRecord", 0]
[Sz_Win32ApiFcn_PlayGdiScriptOnPrinterIC: B$ "PlayGdiScriptOnPrinterIC", 0]
[Sz_Win32ApiFcn_PlayMetaFile: B$ "PlayMetaFile", 0]
[Sz_Win32ApiFcn_PlayMetaFileRecord: B$ "PlayMetaFileRecord", 0]
[Sz_Win32ApiFcn_PlaySoundA: B$ "PlaySoundA", 0]
[Sz_Win32ApiFcn_PlgBlt: B$ "PlgBlt", 0]
[Sz_Win32ApiFcn_poll: B$ "poll", 0]
[Sz_Win32ApiFcn_PolyBezier: B$ "PolyBezier", 0]
[Sz_Win32ApiFcn_PolyBezierTo: B$ "PolyBezierTo", 0]
[Sz_Win32ApiFcn_PolyDraw: B$ "PolyDraw", 0]
[Sz_Win32ApiFcn_Polygon: B$ "Polygon", 0]
[Sz_Win32ApiFcn_Polyline: B$ "Polyline", 0]
[Sz_Win32ApiFcn_PolylineTo: B$ "PolylineTo", 0]
[Sz_Win32ApiFcn_PolyPatBlt: B$ "PolyPatBlt", 0]
[Sz_Win32ApiFcn_PolyPolygon: B$ "PolyPolygon", 0]
[Sz_Win32ApiFcn_PolyPolyline: B$ "PolyPolyline", 0]
[Sz_Win32ApiFcn_PolyTextOutA: B$ "PolyTextOutA", 0]
[Sz_Win32ApiFcn_PostComponentError: B$ "PostComponentError", 0]
[Sz_Win32ApiFcn_PostMessageA: B$ "PostMessageA", 0]
[Sz_Win32ApiFcn_PostODBCComponentError: B$ "PostODBCComponentError", 0]
[Sz_Win32ApiFcn_PostODBCError: B$ "PostODBCError", 0]
[Sz_Win32ApiFcn_PostQueuedCompletionStatus: B$ "PostQueuedCompletionStatus", 0]
[Sz_Win32ApiFcn_PostQuitMessage: B$ "PostQuitMessage", 0]
[Sz_Win32ApiFcn_PostThreadMessageA: B$ "PostThreadMessageA", 0]
[Sz_Win32ApiFcn_PpropFindProp: B$ "PpropFindProp", 0]
[Sz_Win32ApiFcn_PrepareTape: B$ "PrepareTape", 0]
[Sz_Win32ApiFcn_PrintDlgA: B$ "PrintDlgA", 0]
[Sz_Win32ApiFcn_PrinterMessageBoxA: B$ "PrinterMessageBoxA", 0]
[Sz_Win32ApiFcn_PrinterProperties: B$ "PrinterProperties", 0]
[Sz_Win32ApiFcn_PrivilegeCheck: B$ "PrivilegeCheck", 0]
[Sz_Win32ApiFcn_PrivilegedServiceAuditAlarmA: B$ "PrivilegedServiceAuditAlarmA", 0]
[Sz_Win32ApiFcn_Process32First: B$ "Process32First", 0]
[Sz_Win32ApiFcn_Process32Next: B$ "Process32Next", 0]
[Sz_Win32ApiFcn_ProcessHRC: B$ "ProcessHRC", 0]
[Sz_Win32ApiFcn_ProgIDFromCLSID: B$ "ProgIDFromCLSID", 0]
[Sz_Win32ApiFcn_PropCopyMore: B$ "PropCopyMore", 0]
[Sz_Win32ApiFcn_PropertySheetA: B$ "PropertySheetA", 0]
[Sz_Win32ApiFcn_PropStgNameToFmtId: B$ "PropStgNameToFmtId", 0]
[Sz_Win32ApiFcn_PropSysAllocString: B$ "PropSysAllocString", 0]
[Sz_Win32ApiFcn_PropSysFreeString: B$ "PropSysFreeString", 0]
[Sz_Win32ApiFcn_PropVariantClear: B$ "PropVariantClear", 0]
[Sz_Win32ApiFcn_PropVariantCopy: B$ "PropVariantCopy", 0]
[Sz_Win32ApiFcn_PropVariantToAdsType: B$ "PropVariantToAdsType", 0]
[Sz_Win32ApiFcn_pSetupDiGetDeviceInfoContext: B$ "pSetupDiGetDeviceInfoContext", 0]
[Sz_Win32ApiFcn_pSetupDirectoryIdToPath: B$ "pSetupDirectoryIdToPath", 0]
[Sz_Win32ApiFcn_pSetupDiSetDeviceInfoContext: B$ "pSetupDiSetDeviceInfoContext", 0]
[Sz_Win32ApiFcn_pSetupGetField: B$ "pSetupGetField", 0]
[Sz_Win32ApiFcn_pSetupGetOsLoaderDriveAndPath: B$ "pSetupGetOsLoaderDriveAndPath", 0]
[Sz_Win32ApiFcn_pSetupGetVersionDatum: B$ "pSetupGetVersionDatum", 0]
[Sz_Win32ApiFcn_pSetupGuidFromString: B$ "pSetupGuidFromString", 0]
[Sz_Win32ApiFcn_pSetupIsGuidNull: B$ "pSetupIsGuidNull", 0]
[Sz_Win32ApiFcn_pSetupMakeSurePathExists: B$ "pSetupMakeSurePathExists", 0]
[Sz_Win32ApiFcn_pSetupSetSystemSourcePath: B$ "pSetupSetSystemSourcePath", 0]
[Sz_Win32ApiFcn_pSetupStringFromGuid: B$ "pSetupStringFromGuid", 0]
[Sz_Win32ApiFcn_PtInRect: B$ "PtInRect", 0]
[Sz_Win32ApiFcn_PtInRegion: B$ "PtInRegion", 0]
[Sz_Win32ApiFcn_PtVisible: B$ "PtVisible", 0]
[Sz_Win32ApiFcn_PulseEvent: B$ "PulseEvent", 0]
[Sz_Win32ApiFcn_PurgeComm: B$ "PurgeComm", 0]
[Sz_Win32ApiFcn_putmsg: B$ "putmsg", 0]
[Sz_Win32ApiFcn_QueryDosDeviceA: B$ "QueryDosDeviceA", 0]
[Sz_Win32ApiFcn_QueryInformationJobObject: B$ "QueryInformationJobObject", 0]
[Sz_Win32ApiFcn_QueryMultiSzValueToArray: B$ "QueryMultiSzValueToArray", 0]
[Sz_Win32ApiFcn_QueryPathOfRegTypeLib: B$ "QueryPathOfRegTypeLib", 0]
[Sz_Win32ApiFcn_QueryPerformanceCounter: B$ "QueryPerformanceCounter", 0]
[Sz_Win32ApiFcn_QueryPerformanceFrequency: B$ "QueryPerformanceFrequency", 0]
[Sz_Win32ApiFcn_QueryRecoveryAgentsA: B$ "QueryRecoveryAgentsA", 0]
[Sz_Win32ApiFcn_QueryRegistryValue: B$ "QueryRegistryValue", 0]
[Sz_Win32ApiFcn_QueryRemoteFonts: B$ "QueryRemoteFonts", 0]
[Sz_Win32ApiFcn_QueryServiceConfig2A: B$ "QueryServiceConfig2A", 0]
[Sz_Win32ApiFcn_QueryServiceConfigA: B$ "QueryServiceConfigA", 0]
[Sz_Win32ApiFcn_QueryServiceLockStatusA: B$ "QueryServiceLockStatusA", 0]
[Sz_Win32ApiFcn_QueryServiceObjectSecurity: B$ "QueryServiceObjectSecurity", 0]
[Sz_Win32ApiFcn_QueryServiceStatus: B$ "QueryServiceStatus", 0]
[Sz_Win32ApiFcn_QuerySpoolMode: B$ "QuerySpoolMode", 0]
[Sz_Win32ApiFcn_QueryWin31IniFilesMappedToRegistry: B$ "QueryWin31IniFilesMappedToRegistry", 0]
[Sz_Win32ApiFcn_QueryWindows31FilesMigration: B$ "QueryWindows31FilesMigration", 0]
[Sz_Win32ApiFcn_QueueUserAPC: B$ "QueueUserAPC", 0]
[Sz_Win32ApiFcn_QueueWorkItem: B$ "QueueWorkItem", 0]
[Sz_Win32ApiFcn_RaiseException: B$ "RaiseException", 0]
[Sz_Win32ApiFcn_RasAdminCompressPhoneNumber: B$ "RasAdminCompressPhoneNumber", 0]
[Sz_Win32ApiFcn_RasAdminDLLInit: B$ "RasAdminDLLInit", 0]
[Sz_Win32ApiFcn_RasAdminFreeBuffer: B$ "RasAdminFreeBuffer", 0]
[Sz_Win32ApiFcn_RasAdminGetErrorString: B$ "RasAdminGetErrorString", 0]
[Sz_Win32ApiFcn_RasAdminGetUserAccountServer: B$ "RasAdminGetUserAccountServer", 0]
[Sz_Win32ApiFcn_RasAdminGetUserParms: B$ "RasAdminGetUserParms", 0]
[Sz_Win32ApiFcn_RasAdminPortClearStatistics: B$ "RasAdminPortClearStatistics", 0]
[Sz_Win32ApiFcn_RasAdminPortDisconnect: B$ "RasAdminPortDisconnect", 0]
[Sz_Win32ApiFcn_RasAdminPortEnum: B$ "RasAdminPortEnum", 0]
[Sz_Win32ApiFcn_RasAdminPortGetInfo: B$ "RasAdminPortGetInfo", 0]
[Sz_Win32ApiFcn_RasAdminServerGetInfo: B$ "RasAdminServerGetInfo", 0]
[Sz_Win32ApiFcn_RasAdminSetUserParms: B$ "RasAdminSetUserParms", 0]
[Sz_Win32ApiFcn_RasAdminUserGetInfo: B$ "RasAdminUserGetInfo", 0]
[Sz_Win32ApiFcn_RasAdminUserSetInfo: B$ "RasAdminUserSetInfo", 0]
[Sz_Win32ApiFcn_RasAutodialAddressToNetwork: B$ "RasAutodialAddressToNetwork", 0]
[Sz_Win32ApiFcn_RasAutodialDisableDlgA: B$ "RasAutodialDisableDlgA", 0]
[Sz_Win32ApiFcn_RasAutodialEntryToNetwork: B$ "RasAutodialEntryToNetwork", 0]
[Sz_Win32ApiFcn_RasAutodialQueryDlgA: B$ "RasAutodialQueryDlgA", 0]
[Sz_Win32ApiFcn_RasConnectionNotificationA: B$ "RasConnectionNotificationA", 0]
[Sz_Win32ApiFcn_RasCreatePhonebookEntryA: B$ "RasCreatePhonebookEntryA", 0]
[Sz_Win32ApiFcn_RasDeleteEntryA: B$ "RasDeleteEntryA", 0]
[Sz_Win32ApiFcn_RasDialA: B$ "RasDialA", 0]
[Sz_Win32ApiFcn_RasDialDlgA: B$ "RasDialDlgA", 0]
[Sz_Win32ApiFcn_RasDialWow: B$ "RasDialWow", 0]
[Sz_Win32ApiFcn_RasEditPhonebookEntryA: B$ "RasEditPhonebookEntryA", 0]
[Sz_Win32ApiFcn_RasEntryDlgA: B$ "RasEntryDlgA", 0]
[Sz_Win32ApiFcn_RasEnumAutodialAddressesA: B$ "RasEnumAutodialAddressesA", 0]
[Sz_Win32ApiFcn_RasEnumConnectionsA: B$ "RasEnumConnectionsA", 0]
[Sz_Win32ApiFcn_RasEnumConnectionsWow: B$ "RasEnumConnectionsWow", 0]
[Sz_Win32ApiFcn_RasEnumDevicesA: B$ "RasEnumDevicesA", 0]
[Sz_Win32ApiFcn_RasEnumEntriesA: B$ "RasEnumEntriesA", 0]
[Sz_Win32ApiFcn_RasEnumEntriesWow: B$ "RasEnumEntriesWow", 0]
[Sz_Win32ApiFcn_RasGetAutodialAddressA: B$ "RasGetAutodialAddressA", 0]
[Sz_Win32ApiFcn_RasGetAutodialEnableA: B$ "RasGetAutodialEnableA", 0]
[Sz_Win32ApiFcn_RasGetAutodialParamA: B$ "RasGetAutodialParamA", 0]
[Sz_Win32ApiFcn_RasGetConnectResponse: B$ "RasGetConnectResponse", 0]
[Sz_Win32ApiFcn_RasGetConnectStatusA: B$ "RasGetConnectStatusA", 0]
[Sz_Win32ApiFcn_RasGetConnectStatusWow: B$ "RasGetConnectStatusWow", 0]
[Sz_Win32ApiFcn_RasGetCountryInfoA: B$ "RasGetCountryInfoA", 0]
[Sz_Win32ApiFcn_RasGetCredentialsA: B$ "RasGetCredentialsA", 0]
[Sz_Win32ApiFcn_RasGetEntryDialParamsA: B$ "RasGetEntryDialParamsA", 0]
[Sz_Win32ApiFcn_RasGetEntryPropertiesA: B$ "RasGetEntryPropertiesA", 0]
[Sz_Win32ApiFcn_RasGetErrorStringA: B$ "RasGetErrorStringA", 0]
[Sz_Win32ApiFcn_RasGetErrorStringWow: B$ "RasGetErrorStringWow", 0]
[Sz_Win32ApiFcn_RasGetHport: B$ "RasGetHport", 0]
[Sz_Win32ApiFcn_RasGetProjectionInfoA: B$ "RasGetProjectionInfoA", 0]
[Sz_Win32ApiFcn_RasGetSubEntryHandleA: B$ "RasGetSubEntryHandleA", 0]
[Sz_Win32ApiFcn_RasGetSubEntryPropertiesA: B$ "RasGetSubEntryPropertiesA", 0]
[Sz_Win32ApiFcn_RasHangUpA: B$ "RasHangUpA", 0]
[Sz_Win32ApiFcn_RasHangUpWow: B$ "RasHangUpWow", 0]
[Sz_Win32ApiFcn_RasIsRouterConnection: B$ "RasIsRouterConnection", 0]
[Sz_Win32ApiFcn_RasMonitorDlgA: B$ "RasMonitorDlgA", 0]
[Sz_Win32ApiFcn_RasPhonebookDlgA: B$ "RasPhonebookDlgA", 0]
[Sz_Win32ApiFcn_RasRenameEntryA: B$ "RasRenameEntryA", 0]
[Sz_Win32ApiFcn_RasSetAutodialAddressA: B$ "RasSetAutodialAddressA", 0]
[Sz_Win32ApiFcn_RasSetAutodialEnableA: B$ "RasSetAutodialEnableA", 0]
[Sz_Win32ApiFcn_RasSetAutodialParamA: B$ "RasSetAutodialParamA", 0]
[Sz_Win32ApiFcn_RasSetCredentialsA: B$ "RasSetCredentialsA", 0]
[Sz_Win32ApiFcn_RasSetEntryDialParamsA: B$ "RasSetEntryDialParamsA", 0]
[Sz_Win32ApiFcn_RasSetEntryPropertiesA: B$ "RasSetEntryPropertiesA", 0]
[Sz_Win32ApiFcn_RasSetOldPassword: B$ "RasSetOldPassword", 0]
[Sz_Win32ApiFcn_RasSetSubEntryPropertiesA: B$ "RasSetSubEntryPropertiesA", 0]
[Sz_Win32ApiFcn_RasValidateEntryNameA: B$ "RasValidateEntryNameA", 0]
[Sz_Win32ApiFcn_RatingAccessDeniedDialog: B$ "RatingAccessDeniedDialog", 0]
[Sz_Win32ApiFcn_RatingAccessDeniedDialog2: B$ "RatingAccessDeniedDialog2", 0]
[Sz_Win32ApiFcn_RatingAddPropertyPages: B$ "RatingAddPropertyPages", 0]
[Sz_Win32ApiFcn_RatingCheckUserAccess: B$ "RatingCheckUserAccess", 0]
[Sz_Win32ApiFcn_RatingEnable: B$ "RatingEnable", 0]
[Sz_Win32ApiFcn_RatingEnabledQuery: B$ "RatingEnabledQuery", 0]
[Sz_Win32ApiFcn_RatingFreeDetails: B$ "RatingFreeDetails", 0]
[Sz_Win32ApiFcn_RatingInit: B$ "RatingInit", 0]
[Sz_Win32ApiFcn_RatingObtainCancel: B$ "RatingObtainCancel", 0]
[Sz_Win32ApiFcn_RatingObtainQuery: B$ "RatingObtainQuery", 0]
[Sz_Win32ApiFcn_RatingSetupUI: B$ "RatingSetupUI", 0]
[Sz_Win32ApiFcn_RawImageClose: B$ "RawImageClose", 0]
[Sz_Win32ApiFcn_RawImageGetData: B$ "RawImageGetData", 0]
[Sz_Win32ApiFcn_RawImageGetRow: B$ "RawImageGetRow", 0]
[Sz_Win32ApiFcn_rcmd: B$ "rcmd", 0]
[Sz_Win32ApiFcn_ReadAsciiOrUnicodeTextFile: B$ "ReadAsciiOrUnicodeTextFile", 0]
[Sz_Win32ApiFcn_ReadClassStg: B$ "ReadClassStg", 0]
[Sz_Win32ApiFcn_ReadClassStm: B$ "ReadClassStm", 0]
[Sz_Win32ApiFcn_ReadConsoleA: B$ "ReadConsoleA", 0]
[Sz_Win32ApiFcn_ReadConsoleInputA: B$ "ReadConsoleInputA", 0]
[Sz_Win32ApiFcn_ReadConsoleInputExA: B$ "ReadConsoleInputExA", 0]
[Sz_Win32ApiFcn_ReadConsoleOutputA: B$ "ReadConsoleOutputA", 0]
[Sz_Win32ApiFcn_ReadConsoleOutputAttribute: B$ "ReadConsoleOutputAttribute", 0]
[Sz_Win32ApiFcn_ReadConsoleOutputCharacterA: B$ "ReadConsoleOutputCharacterA", 0]
[Sz_Win32ApiFcn_ReadEventLogA: B$ "ReadEventLogA", 0]
[Sz_Win32ApiFcn_ReadFile: B$ "ReadFile", 0]
[Sz_Win32ApiFcn_ReadFileEx: B$ "ReadFileEx", 0]
[Sz_Win32ApiFcn_ReadFileScatter: B$ "ReadFileScatter", 0]
[Sz_Win32ApiFcn_ReadFileVlm: B$ "ReadFileVlm", 0]
[Sz_Win32ApiFcn_ReadFmtUserTypeStg: B$ "ReadFmtUserTypeStg", 0]
[Sz_Win32ApiFcn_ReadHWL: B$ "ReadHWL", 0]
[Sz_Win32ApiFcn_ReadInt: B$ "ReadInt", 0]
[Sz_Win32ApiFcn_ReadOleStg: B$ "ReadOleStg", 0]
[Sz_Win32ApiFcn_ReadPrinter: B$ "ReadPrinter", 0]
[Sz_Win32ApiFcn_ReadProcessMemory: B$ "ReadProcessMemory", 0]
[Sz_Win32ApiFcn_ReadProcessMemoryVlm: B$ "ReadProcessMemoryVlm", 0]
[Sz_Win32ApiFcn_ReadRaw: B$ "ReadRaw", 0]
[Sz_Win32ApiFcn_ReadStringStream: B$ "ReadStringStream", 0]
[Sz_Win32ApiFcn_ReadUrlCacheEntryStream: B$ "ReadUrlCacheEntryStream", 0]
[Sz_Win32ApiFcn_RealChildWindowFromPoint: B$ "RealChildWindowFromPoint", 0]
[Sz_Win32ApiFcn_RealGetWindowClassA: B$ "RealGetWindowClassA", 0]
[Sz_Win32ApiFcn_RealizePalette: B$ "RealizePalette", 0]
[Sz_Win32ApiFcn_RealizePaletteNow: B$ "RealizePaletteNow", 0]
[Sz_Win32ApiFcn_ReallocADsMem: B$ "ReallocADsMem", 0]
[Sz_Win32ApiFcn_ReallocADsStr: B$ "ReallocADsStr", 0]
[Sz_Win32ApiFcn_RealScreenSaverProc: B$ "RealScreenSaverProc", 0]
[Sz_Win32ApiFcn_RealShellExecuteA: B$ "RealShellExecuteA", 0]
[Sz_Win32ApiFcn_RealShellExecuteExA: B$ "RealShellExecuteExA", 0]
[Sz_Win32ApiFcn_ReBaseImage: B$ "ReBaseImage", 0]
[Sz_Win32ApiFcn_recorditem: B$ "recorditem", 0]
[Sz_Win32ApiFcn_Rectangle: B$ "Rectangle", 0]
[Sz_Win32ApiFcn_RectInRegion: B$ "RectInRegion", 0]
[Sz_Win32ApiFcn_RectVisible: B$ "RectVisible", 0]
[Sz_Win32ApiFcn_recv: B$ "recv", 0]
[Sz_Win32ApiFcn_recvfrom: B$ "recvfrom", 0]
[Sz_Win32ApiFcn_RedisplayPenData: B$ "RedisplayPenData", 0]
[Sz_Win32ApiFcn_RedrawWindow: B$ "RedrawWindow", 0]
[Sz_Win32ApiFcn_RefreshInstalledTestList: B$ "RefreshInstalledTestList", 0]
[Sz_Win32ApiFcn_RegCloseKey: B$ "RegCloseKey", 0]
[Sz_Win32ApiFcn_RegConnectRegistryA: B$ "RegConnectRegistryA", 0]
[Sz_Win32ApiFcn_RegCreateKeyA: B$ "RegCreateKeyA", 0]
[Sz_Win32ApiFcn_RegCreateKeyExA: B$ "RegCreateKeyExA", 0]
[Sz_Win32ApiFcn_RegCreateKeyExU: B$ "RegCreateKeyExU", 0]
[Sz_Win32ApiFcn_RegDeleteKeyA: B$ "RegDeleteKeyA", 0]
[Sz_Win32ApiFcn_RegDeleteValueA: B$ "RegDeleteValueA", 0]
[Sz_Win32ApiFcn_RegDeleteValueU: B$ "RegDeleteValueU", 0]
[Sz_Win32ApiFcn_RegenerateUserEnvironment: B$ "RegenerateUserEnvironment", 0]
[Sz_Win32ApiFcn_RegEnumKeyA: B$ "RegEnumKeyA", 0]
[Sz_Win32ApiFcn_RegEnumKeyExA: B$ "RegEnumKeyExA", 0]
[Sz_Win32ApiFcn_RegEnumValueA: B$ "RegEnumValueA", 0]
[Sz_Win32ApiFcn_RegEnumValueU: B$ "RegEnumValueU", 0]
[Sz_Win32ApiFcn_RegFlushKey: B$ "RegFlushKey", 0]
[Sz_Win32ApiFcn_RegGetKeySecurity: B$ "RegGetKeySecurity", 0]
[Sz_Win32ApiFcn_RegisterActiveObject: B$ "RegisterActiveObject", 0]
[Sz_Win32ApiFcn_RegisterAllServers: B$ "RegisterAllServers", 0]
[Sz_Win32ApiFcn_RegisterBindStatusCallback: B$ "RegisterBindStatusCallback", 0]
[Sz_Win32ApiFcn_RegisterClassA: B$ "RegisterClassA", 0]
[Sz_Win32ApiFcn_RegisterClassExA: B$ "RegisterClassExA", 0]
[Sz_Win32ApiFcn_RegisterClipboardFormatA: B$ "RegisterClipboardFormatA", 0]
[Sz_Win32ApiFcn_RegisterClusterNotify: B$ "RegisterClusterNotify", 0]
[Sz_Win32ApiFcn_RegisterCMMA: B$ "RegisterCMMA", 0]
[Sz_Win32ApiFcn_RegisterConsoleVDM: B$ "RegisterConsoleVDM", 0]
[Sz_Win32ApiFcn_RegisterDeviceNotificationA: B$ "RegisterDeviceNotificationA", 0]
[Sz_Win32ApiFcn_RegisterDialogClasses: B$ "RegisterDialogClasses", 0]
[Sz_Win32ApiFcn_RegisterDragDrop: B$ "RegisterDragDrop", 0]
[Sz_Win32ApiFcn_RegisterEventSourceA: B$ "RegisterEventSourceA", 0]
[Sz_Win32ApiFcn_RegisterFormatEnumerator: B$ "RegisterFormatEnumerator", 0]
[Sz_Win32ApiFcn_RegisterHotKey: B$ "RegisterHotKey", 0]
[Sz_Win32ApiFcn_RegisterMediaTypeClass: B$ "RegisterMediaTypeClass", 0]
[Sz_Win32ApiFcn_RegisterMediaTypes: B$ "RegisterMediaTypes", 0]
[Sz_Win32ApiFcn_RegisterServiceCtrlHandlerA: B$ "RegisterServiceCtrlHandlerA", 0]
[Sz_Win32ApiFcn_RegisterTypeLib: B$ "RegisterTypeLib", 0]
[Sz_Win32ApiFcn_RegisterWaitForInputIdle: B$ "RegisterWaitForInputIdle", 0]
[Sz_Win32ApiFcn_RegisterWindowMessageA: B$ "RegisterWindowMessageA", 0]
[Sz_Win32ApiFcn_RegisterWowBaseHandlers: B$ "RegisterWowBaseHandlers", 0]
[Sz_Win32ApiFcn_RegisterWowExec: B$ "RegisterWowExec", 0]
[Sz_Win32ApiFcn_RegistryDelnode: B$ "RegistryDelnode", 0]
[Sz_Win32ApiFcn_RegLoadKeyA: B$ "RegLoadKeyA", 0]
[Sz_Win32ApiFcn_RegNotifyChangeKeyValue: B$ "RegNotifyChangeKeyValue", 0]
[Sz_Win32ApiFcn_RegOpenKeyA: B$ "RegOpenKeyA", 0]
[Sz_Win32ApiFcn_RegOpenKeyExA: B$ "RegOpenKeyExA", 0]
[Sz_Win32ApiFcn_RegOverridePredefKey: B$ "RegOverridePredefKey", 0]
[Sz_Win32ApiFcn_RegQueryInfoKeyA: B$ "RegQueryInfoKeyA", 0]
[Sz_Win32ApiFcn_RegQueryInfoKeyU: B$ "RegQueryInfoKeyU", 0]
[Sz_Win32ApiFcn_RegQueryMultipleValuesA: B$ "RegQueryMultipleValuesA", 0]
[Sz_Win32ApiFcn_RegQueryValueA: B$ "RegQueryValueA", 0]
[Sz_Win32ApiFcn_RegQueryValueExA: B$ "RegQueryValueExA", 0]
[Sz_Win32ApiFcn_RegQueryValueExU: B$ "RegQueryValueExU", 0]
[Sz_Win32ApiFcn_RegReplaceKeyA: B$ "RegReplaceKeyA", 0]
[Sz_Win32ApiFcn_RegRestoreKeyA: B$ "RegRestoreKeyA", 0]
[Sz_Win32ApiFcn_RegSaveKeyA: B$ "RegSaveKeyA", 0]
[Sz_Win32ApiFcn_RegSetKeySecurity: B$ "RegSetKeySecurity", 0]
[Sz_Win32ApiFcn_RegSetValueA: B$ "RegSetValueA", 0]
[Sz_Win32ApiFcn_RegSetValueExA: B$ "RegSetValueExA", 0]
[Sz_Win32ApiFcn_RegSetValueExU: B$ "RegSetValueExU", 0]
[Sz_Win32ApiFcn_RegUnLoadKeyA: B$ "RegUnLoadKeyA", 0]
[Sz_Win32ApiFcn_ReleaseBindInfo: B$ "ReleaseBindInfo", 0]
[Sz_Win32ApiFcn_ReleaseCapture: B$ "ReleaseCapture", 0]
[Sz_Win32ApiFcn_ReleaseDC: B$ "ReleaseDC", 0]
[Sz_Win32ApiFcn_ReleaseMutex: B$ "ReleaseMutex", 0]
[Sz_Win32ApiFcn_ReleaseNtmsCleanerSlot: B$ "ReleaseNtmsCleanerSlot", 0]
[Sz_Win32ApiFcn_ReleaseSemaphore: B$ "ReleaseSemaphore", 0]
[Sz_Win32ApiFcn_ReleaseStaticEntries: B$ "ReleaseStaticEntries", 0]
[Sz_Win32ApiFcn_ReleaseStgMedium: B$ "ReleaseStgMedium", 0]
[Sz_Win32ApiFcn_Remove_Symbol: B$ "Remove_Symbol", 0]
[Sz_Win32ApiFcn_RemoveClusterResourceDependency: B$ "RemoveClusterResourceDependency", 0]
[Sz_Win32ApiFcn_RemoveClusterResourceNode: B$ "RemoveClusterResourceNode", 0]
[Sz_Win32ApiFcn_RemoveDirectoryA: B$ "RemoveDirectoryA", 0]
[Sz_Win32ApiFcn_RemoveFontMemResourceEx: B$ "RemoveFontMemResourceEx", 0]
[Sz_Win32ApiFcn_RemoveFontResourceA: B$ "RemoveFontResourceA", 0]
[Sz_Win32ApiFcn_RemoveFontResourceExA: B$ "RemoveFontResourceExA", 0]
[Sz_Win32ApiFcn_RemoveMenu: B$ "RemoveMenu", 0]
[Sz_Win32ApiFcn_RemovePenDataStrokes: B$ "RemovePenDataStrokes", 0]
[Sz_Win32ApiFcn_RemovePrivateCvSymbolic: B$ "RemovePrivateCvSymbolic", 0]
[Sz_Win32ApiFcn_RemovePrivateCvSymbolicEx: B$ "RemovePrivateCvSymbolicEx", 0]
[Sz_Win32ApiFcn_RemovePropA: B$ "RemovePropA", 0]
[Sz_Win32ApiFcn_RemoveRelocations: B$ "RemoveRelocations", 0]
[Sz_Win32ApiFcn_ReplaceTextA: B$ "ReplaceTextA", 0]
[Sz_Win32ApiFcn_ReplyMessage: B$ "ReplyMessage", 0]
[Sz_Win32ApiFcn_ReportEventA: B$ "ReportEventA", 0]
[Sz_Win32ApiFcn_RequestWakeupLatency: B$ "RequestWakeupLatency", 0]
[Sz_Win32ApiFcn_ReserveNtmsCleanerSlot: B$ "ReserveNtmsCleanerSlot", 0]
[Sz_Win32ApiFcn_ResetDCA: B$ "ResetDCA", 0]
[Sz_Win32ApiFcn_ResetEvent: B$ "ResetEvent", 0]
[Sz_Win32ApiFcn_ResetForRunList: B$ "ResetForRunList", 0]
[Sz_Win32ApiFcn_ResetPrinterA: B$ "ResetPrinterA", 0]
[Sz_Win32ApiFcn_ResizePalette: B$ "ResizePalette", 0]
[Sz_Win32ApiFcn_ResizePenData: B$ "ResizePenData", 0]
[Sz_Win32ApiFcn_RestoreConnectionA0: B$ "RestoreConnectionA0", 0]
[Sz_Win32ApiFcn_RestoreDC: B$ "RestoreDC", 0]
[Sz_Win32ApiFcn_ResumeClusterNode: B$ "ResumeClusterNode", 0]
[Sz_Win32ApiFcn_ResumeThread: B$ "ResumeThread", 0]
[Sz_Win32ApiFcn_ResUtilAddUnknownProperties: B$ "ResUtilAddUnknownProperties", 0]
[Sz_Win32ApiFcn_ResUtilDoIoctl: B$ "ResUtilDoIoctl", 0]
[Sz_Win32ApiFcn_ResUtilDupParameterBlock: B$ "ResUtilDupParameterBlock", 0]
[Sz_Win32ApiFcn_ResUtilDupString: B$ "ResUtilDupString", 0]
[Sz_Win32ApiFcn_ResUtilEnumPrivateProperties: B$ "ResUtilEnumPrivateProperties", 0]
[Sz_Win32ApiFcn_ResUtilEnumProperties: B$ "ResUtilEnumProperties", 0]
[Sz_Win32ApiFcn_ResUtilEnumResources: B$ "ResUtilEnumResources", 0]
[Sz_Win32ApiFcn_ResUtilFindDwordProperty: B$ "ResUtilFindDwordProperty", 0]
[Sz_Win32ApiFcn_ResUtilFindSzProperty: B$ "ResUtilFindSzProperty", 0]
[Sz_Win32ApiFcn_ResUtilFreeParameterBlock: B$ "ResUtilFreeParameterBlock", 0]
[Sz_Win32ApiFcn_ResUtilGetAllProperties: B$ "ResUtilGetAllProperties", 0]
[Sz_Win32ApiFcn_ResUtilGetBinaryProperty: B$ "ResUtilGetBinaryProperty", 0]
[Sz_Win32ApiFcn_ResUtilGetBinaryValue: B$ "ResUtilGetBinaryValue", 0]
[Sz_Win32ApiFcn_ResUtilGetDwordProperty: B$ "ResUtilGetDwordProperty", 0]
[Sz_Win32ApiFcn_ResUtilGetDwordValue: B$ "ResUtilGetDwordValue", 0]
[Sz_Win32ApiFcn_ResUtilGetEnvironmentWithNetName: B$ "ResUtilGetEnvironmentWithNetName", 0]
[Sz_Win32ApiFcn_ResUtilGetMultiSzProperty: B$ "ResUtilGetMultiSzProperty", 0]
[Sz_Win32ApiFcn_ResUtilGetPrivateProperties: B$ "ResUtilGetPrivateProperties", 0]
[Sz_Win32ApiFcn_ResUtilGetProperties: B$ "ResUtilGetProperties", 0]
[Sz_Win32ApiFcn_ResUtilGetPropertiesToParameterBlock: B$ "ResUtilGetPropertiesToParameterBlock", 0]
[Sz_Win32ApiFcn_ResUtilGetProperty: B$ "ResUtilGetProperty", 0]
[Sz_Win32ApiFcn_ResUtilGetPropertySize: B$ "ResUtilGetPropertySize", 0]
[Sz_Win32ApiFcn_ResUtilGetResourceDependency: B$ "ResUtilGetResourceDependency", 0]
[Sz_Win32ApiFcn_ResUtilGetResourceNameDependency: B$ "ResUtilGetResourceNameDependency", 0]
[Sz_Win32ApiFcn_ResUtilGetSzProperty: B$ "ResUtilGetSzProperty", 0]
[Sz_Win32ApiFcn_ResUtilGetSzValue: B$ "ResUtilGetSzValue", 0]
[Sz_Win32ApiFcn_ResUtilIsPathValid: B$ "ResUtilIsPathValid", 0]
[Sz_Win32ApiFcn_ResUtilOpenDriver: B$ "ResUtilOpenDriver", 0]
[Sz_Win32ApiFcn_ResUtilPropertyListFromParameterBlock: B$ "ResUtilPropertyListFromParameterBlock", 0]
[Sz_Win32ApiFcn_ResUtilResourcesEqual: B$ "ResUtilResourcesEqual", 0]
[Sz_Win32ApiFcn_ResUtilResourceTypesEqual: B$ "ResUtilResourceTypesEqual", 0]
[Sz_Win32ApiFcn_ResUtilSetBinaryValue: B$ "ResUtilSetBinaryValue", 0]
[Sz_Win32ApiFcn_ResUtilSetDwordValue: B$ "ResUtilSetDwordValue", 0]
[Sz_Win32ApiFcn_ResUtilSetExpandSzValue: B$ "ResUtilSetExpandSzValue", 0]
[Sz_Win32ApiFcn_ResUtilSetMultiSzValue: B$ "ResUtilSetMultiSzValue", 0]
[Sz_Win32ApiFcn_ResUtilSetPrivatePropertyList: B$ "ResUtilSetPrivatePropertyList", 0]
[Sz_Win32ApiFcn_ResUtilSetPropertyParameterBlock: B$ "ResUtilSetPropertyParameterBlock", 0]
[Sz_Win32ApiFcn_ResUtilSetPropertyTable: B$ "ResUtilSetPropertyTable", 0]
[Sz_Win32ApiFcn_ResUtilSetSzValue: B$ "ResUtilSetSzValue", 0]
[Sz_Win32ApiFcn_ResUtilStartResourceService: B$ "ResUtilStartResourceService", 0]
[Sz_Win32ApiFcn_ResUtilStopResourceService: B$ "ResUtilStopResourceService", 0]
[Sz_Win32ApiFcn_ResUtilStopService: B$ "ResUtilStopService", 0]
[Sz_Win32ApiFcn_ResUtilVerifyPrivatePropertyList: B$ "ResUtilVerifyPrivatePropertyList", 0]
[Sz_Win32ApiFcn_ResUtilVerifyPropertyTable: B$ "ResUtilVerifyPropertyTable", 0]
[Sz_Win32ApiFcn_ResUtilVerifyResourceService: B$ "ResUtilVerifyResourceService", 0]
[Sz_Win32ApiFcn_ResUtilVerifyService: B$ "ResUtilVerifyService", 0]
[Sz_Win32ApiFcn_RetreiveFileSecurity: B$ "RetreiveFileSecurity", 0]
[Sz_Win32ApiFcn_RetrieveServiceConfig: B$ "RetrieveServiceConfig", 0]
[Sz_Win32ApiFcn_RetrieveUrlCacheEntryFileA: B$ "RetrieveUrlCacheEntryFileA", 0]
[Sz_Win32ApiFcn_RetrieveUrlCacheEntryStreamA: B$ "RetrieveUrlCacheEntryStreamA", 0]
[Sz_Win32ApiFcn_ReuseDDElParam: B$ "ReuseDDElParam", 0]
[Sz_Win32ApiFcn_RevertToSelf : B$ "RevertToSelf ", 0]
[Sz_Win32ApiFcn_RevokeActiveObject: B$ "RevokeActiveObject", 0]
[Sz_Win32ApiFcn_RevokeBindStatusCallback: B$ "RevokeBindStatusCallback", 0]
[Sz_Win32ApiFcn_RevokeDragDrop: B$ "RevokeDragDrop", 0]
[Sz_Win32ApiFcn_RevokeFormatEnumerator: B$ "RevokeFormatEnumerator", 0]
[Sz_Win32ApiFcn_rexec: B$ "rexec", 0]
[Sz_Win32ApiFcn_Ring_Literal: B$ "Ring_Literal", 0]
[Sz_Win32ApiFcn_Ring_Match: B$ "Ring_Match", 0]
[Sz_Win32ApiFcn_RoundRect: B$ "RoundRect", 0]
[Sz_Win32ApiFcn_RouterAssert: B$ "RouterAssert", 0]
[Sz_Win32ApiFcn_RouterEntryDlgA: B$ "RouterEntryDlgA", 0]
[Sz_Win32ApiFcn_RouterGetErrorStringA: B$ "RouterGetErrorStringA", 0]
[Sz_Win32ApiFcn_RouterLogDeregisterA: B$ "RouterLogDeregisterA", 0]
[Sz_Win32ApiFcn_RouterLogEventA: B$ "RouterLogEventA", 0]
[Sz_Win32ApiFcn_RouterLogEventDataA: B$ "RouterLogEventDataA", 0]
[Sz_Win32ApiFcn_RouterLogEventStringA: B$ "RouterLogEventStringA", 0]
[Sz_Win32ApiFcn_RouterLogRegisterA: B$ "RouterLogRegisterA", 0]
[Sz_Win32ApiFcn_ROUTINE: B$ "ROUTINE", 0]
[Sz_Win32ApiFcn_RpcAbortAsyncCall: B$ "RpcAbortAsyncCall", 0]
[Sz_Win32ApiFcn_RpcAsyncAbortCall: B$ "RpcAsyncAbortCall", 0]
[Sz_Win32ApiFcn_RpcAsyncCancelCall: B$ "RpcAsyncCancelCall", 0]
[Sz_Win32ApiFcn_RpcAsyncCompleteCall: B$ "RpcAsyncCompleteCall", 0]
[Sz_Win32ApiFcn_RpcAsyncGetCallStatus: B$ "RpcAsyncGetCallStatus", 0]
[Sz_Win32ApiFcn_RpcAsyncInitializeHandle: B$ "RpcAsyncInitializeHandle", 0]
[Sz_Win32ApiFcn_RpcAsyncRegisterInfo: B$ "RpcAsyncRegisterInfo", 0]
[Sz_Win32ApiFcn_RpcBindingCopy: B$ "RpcBindingCopy", 0]
[Sz_Win32ApiFcn_RpcBindingFree: B$ "RpcBindingFree", 0]
[Sz_Win32ApiFcn_RpcBindingFromStringBindingA: B$ "RpcBindingFromStringBindingA", 0]
[Sz_Win32ApiFcn_RpcBindingInqAuthClientA: B$ "RpcBindingInqAuthClientA", 0]
[Sz_Win32ApiFcn_RpcBindingInqAuthInfoA: B$ "RpcBindingInqAuthInfoA", 0]
[Sz_Win32ApiFcn_RpcBindingInqAuthInfoExA: B$ "RpcBindingInqAuthInfoExA", 0]
[Sz_Win32ApiFcn_RpcBindingInqObject: B$ "RpcBindingInqObject", 0]
[Sz_Win32ApiFcn_RpcBindingInqOption: B$ "RpcBindingInqOption", 0]
[Sz_Win32ApiFcn_RpcBindingReset: B$ "RpcBindingReset", 0]
[Sz_Win32ApiFcn_RpcBindingServerFromClient: B$ "RpcBindingServerFromClient", 0]
[Sz_Win32ApiFcn_RpcBindingSetAuthInfoA: B$ "RpcBindingSetAuthInfoA", 0]
[Sz_Win32ApiFcn_RpcBindingSetAuthInfoExA: B$ "RpcBindingSetAuthInfoExA", 0]
[Sz_Win32ApiFcn_RpcBindingSetObject: B$ "RpcBindingSetObject", 0]
[Sz_Win32ApiFcn_RpcBindingSetOption: B$ "RpcBindingSetOption", 0]
[Sz_Win32ApiFcn_RpcBindingToStringBindingA: B$ "RpcBindingToStringBindingA", 0]
[Sz_Win32ApiFcn_RpcBindingVectorFree: B$ "RpcBindingVectorFree", 0]
[Sz_Win32ApiFcn_RpcCancelAsyncCall: B$ "RpcCancelAsyncCall", 0]
[Sz_Win32ApiFcn_RpcCancelThread: B$ "RpcCancelThread", 0]
[Sz_Win32ApiFcn_RpcCompleteAsyncCall: B$ "RpcCompleteAsyncCall", 0]
[Sz_Win32ApiFcn_RpcEpRegisterA: B$ "RpcEpRegisterA", 0]
[Sz_Win32ApiFcn_RpcEpRegisterNoReplaceA: B$ "RpcEpRegisterNoReplaceA", 0]
[Sz_Win32ApiFcn_RpcEpResolveBinding: B$ "RpcEpResolveBinding", 0]
[Sz_Win32ApiFcn_RpcEpUnregister: B$ "RpcEpUnregister", 0]
[Sz_Win32ApiFcn_RpcGetAsyncCallStatus: B$ "RpcGetAsyncCallStatus", 0]
[Sz_Win32ApiFcn_RpcIfIdVectorFree: B$ "RpcIfIdVectorFree", 0]
[Sz_Win32ApiFcn_RpcIfInqId: B$ "RpcIfInqId", 0]
[Sz_Win32ApiFcn_RpcImpersonateClient: B$ "RpcImpersonateClient", 0]
[Sz_Win32ApiFcn_RpcInitializeAsyncHandle: B$ "RpcInitializeAsyncHandle", 0]
[Sz_Win32ApiFcn_RpcMgmtBindingInqParameter: B$ "RpcMgmtBindingInqParameter", 0]
[Sz_Win32ApiFcn_RpcMgmtBindingSetParameter: B$ "RpcMgmtBindingSetParameter", 0]
[Sz_Win32ApiFcn_RpcMgmtEnableIdleCleanup: B$ "RpcMgmtEnableIdleCleanup", 0]
[Sz_Win32ApiFcn_RpcMgmtEpEltInqBegin: B$ "RpcMgmtEpEltInqBegin", 0]
[Sz_Win32ApiFcn_RpcMgmtEpEltInqDone: B$ "RpcMgmtEpEltInqDone", 0]
[Sz_Win32ApiFcn_RpcMgmtEpEltInqNextA: B$ "RpcMgmtEpEltInqNextA", 0]
[Sz_Win32ApiFcn_RpcMgmtEpUnregister: B$ "RpcMgmtEpUnregister", 0]
[Sz_Win32ApiFcn_RpcMgmtInqComTimeout: B$ "RpcMgmtInqComTimeout", 0]
[Sz_Win32ApiFcn_RpcMgmtInqDefaultProtectLevel: B$ "RpcMgmtInqDefaultProtectLevel", 0]
[Sz_Win32ApiFcn_RpcMgmtInqIfIds: B$ "RpcMgmtInqIfIds", 0]
[Sz_Win32ApiFcn_RpcMgmtInqParameter: B$ "RpcMgmtInqParameter", 0]
[Sz_Win32ApiFcn_RpcMgmtInqServerPrincNameA: B$ "RpcMgmtInqServerPrincNameA", 0]
[Sz_Win32ApiFcn_RpcMgmtInqStats: B$ "RpcMgmtInqStats", 0]
[Sz_Win32ApiFcn_RpcMgmtIsServerListening: B$ "RpcMgmtIsServerListening", 0]
[Sz_Win32ApiFcn_RpcMgmtSetAuthorizationFn: B$ "RpcMgmtSetAuthorizationFn", 0]
[Sz_Win32ApiFcn_RpcMgmtSetCancelTimeout: B$ "RpcMgmtSetCancelTimeout", 0]
[Sz_Win32ApiFcn_RpcMgmtSetComTimeout: B$ "RpcMgmtSetComTimeout", 0]
[Sz_Win32ApiFcn_RpcMgmtSetParameter: B$ "RpcMgmtSetParameter", 0]
[Sz_Win32ApiFcn_RpcMgmtSetServerStackSize: B$ "RpcMgmtSetServerStackSize", 0]
[Sz_Win32ApiFcn_RpcMgmtStatsVectorFree: B$ "RpcMgmtStatsVectorFree", 0]
[Sz_Win32ApiFcn_RpcMgmtStopServerListening: B$ "RpcMgmtStopServerListening", 0]
[Sz_Win32ApiFcn_RpcMgmtWaitServerListen: B$ "RpcMgmtWaitServerListen", 0]
[Sz_Win32ApiFcn_RpcNetworkInqProtseqsA: B$ "RpcNetworkInqProtseqsA", 0]
[Sz_Win32ApiFcn_RpcNetworkIsProtseqValidA: B$ "RpcNetworkIsProtseqValidA", 0]
[Sz_Win32ApiFcn_RpcNsBindingExportA: B$ "RpcNsBindingExportA", 0]
[Sz_Win32ApiFcn_RpcNsBindingImportBeginA: B$ "RpcNsBindingImportBeginA", 0]
[Sz_Win32ApiFcn_RpcNsBindingImportDone: B$ "RpcNsBindingImportDone", 0]
[Sz_Win32ApiFcn_RpcNsBindingImportNext: B$ "RpcNsBindingImportNext", 0]
[Sz_Win32ApiFcn_RpcNsBindingInqEntryNameA: B$ "RpcNsBindingInqEntryNameA", 0]
[Sz_Win32ApiFcn_RpcNsBindingLookupBeginA: B$ "RpcNsBindingLookupBeginA", 0]
[Sz_Win32ApiFcn_RpcNsBindingLookupDone: B$ "RpcNsBindingLookupDone", 0]
[Sz_Win32ApiFcn_RpcNsBindingLookupNext: B$ "RpcNsBindingLookupNext", 0]
[Sz_Win32ApiFcn_RpcNsBindingSelect: B$ "RpcNsBindingSelect", 0]
[Sz_Win32ApiFcn_RpcNsBindingUnexportA: B$ "RpcNsBindingUnexportA", 0]
[Sz_Win32ApiFcn_RpcNsEntryExpandNameA: B$ "RpcNsEntryExpandNameA", 0]
[Sz_Win32ApiFcn_RpcNsEntryObjectInqBeginA: B$ "RpcNsEntryObjectInqBeginA", 0]
[Sz_Win32ApiFcn_RpcNsEntryObjectInqDone: B$ "RpcNsEntryObjectInqDone", 0]
[Sz_Win32ApiFcn_RpcNsEntryObjectInqNext: B$ "RpcNsEntryObjectInqNext", 0]
[Sz_Win32ApiFcn_RpcNsGroupDeleteA: B$ "RpcNsGroupDeleteA", 0]
[Sz_Win32ApiFcn_RpcNsGroupMbrAddA: B$ "RpcNsGroupMbrAddA", 0]
[Sz_Win32ApiFcn_RpcNsGroupMbrInqBeginA: B$ "RpcNsGroupMbrInqBeginA", 0]
[Sz_Win32ApiFcn_RpcNsGroupMbrInqDone: B$ "RpcNsGroupMbrInqDone", 0]
[Sz_Win32ApiFcn_RpcNsGroupMbrInqNextA: B$ "RpcNsGroupMbrInqNextA", 0]
[Sz_Win32ApiFcn_RpcNsGroupMbrRemoveA: B$ "RpcNsGroupMbrRemoveA", 0]
[Sz_Win32ApiFcn_RpcNsMgmtBindingUnexportA: B$ "RpcNsMgmtBindingUnexportA", 0]
[Sz_Win32ApiFcn_RpcNsMgmtEntryCreateA: B$ "RpcNsMgmtEntryCreateA", 0]
[Sz_Win32ApiFcn_RpcNsMgmtEntryDeleteA: B$ "RpcNsMgmtEntryDeleteA", 0]
[Sz_Win32ApiFcn_RpcNsMgmtEntryInqIfIdsA: B$ "RpcNsMgmtEntryInqIfIdsA", 0]
[Sz_Win32ApiFcn_RpcNsMgmtHandleSetExpAge: B$ "RpcNsMgmtHandleSetExpAge", 0]
[Sz_Win32ApiFcn_RpcNsMgmtInqExpAge: B$ "RpcNsMgmtInqExpAge", 0]
[Sz_Win32ApiFcn_RpcNsMgmtSetExpAge: B$ "RpcNsMgmtSetExpAge", 0]
[Sz_Win32ApiFcn_RpcNsProfileDeleteA: B$ "RpcNsProfileDeleteA", 0]
[Sz_Win32ApiFcn_RpcNsProfileEltAddA: B$ "RpcNsProfileEltAddA", 0]
[Sz_Win32ApiFcn_RpcNsProfileEltInqBeginA: B$ "RpcNsProfileEltInqBeginA", 0]
[Sz_Win32ApiFcn_RpcNsProfileEltInqDone: B$ "RpcNsProfileEltInqDone", 0]
[Sz_Win32ApiFcn_RpcNsProfileEltInqNextA: B$ "RpcNsProfileEltInqNextA", 0]
[Sz_Win32ApiFcn_RpcNsProfileEltRemoveA: B$ "RpcNsProfileEltRemoveA", 0]
[Sz_Win32ApiFcn_RpcObjectInqType: B$ "RpcObjectInqType", 0]
[Sz_Win32ApiFcn_RpcObjectSetInqFn: B$ "RpcObjectSetInqFn", 0]
[Sz_Win32ApiFcn_RpcObjectSetType: B$ "RpcObjectSetType", 0]
[Sz_Win32ApiFcn_RpcProtseqVectorFreeA: B$ "RpcProtseqVectorFreeA", 0]
[Sz_Win32ApiFcn_RpcRaiseException: B$ "RpcRaiseException", 0]
[Sz_Win32ApiFcn_RpcRegisterAsyncInfo: B$ "RpcRegisterAsyncInfo", 0]
[Sz_Win32ApiFcn_RpcRevertToSelf: B$ "RpcRevertToSelf", 0]
[Sz_Win32ApiFcn_RpcRevertToSelfEx: B$ "RpcRevertToSelfEx", 0]
[Sz_Win32ApiFcn_RpcServerInqBindings: B$ "RpcServerInqBindings", 0]
[Sz_Win32ApiFcn_RpcServerInqDefaultPrincNameA: B$ "RpcServerInqDefaultPrincNameA", 0]
[Sz_Win32ApiFcn_RpcServerInqIf: B$ "RpcServerInqIf", 0]
[Sz_Win32ApiFcn_RpcServerListen: B$ "RpcServerListen", 0]
[Sz_Win32ApiFcn_RpcServerRegisterAuthInfoA: B$ "RpcServerRegisterAuthInfoA", 0]
[Sz_Win32ApiFcn_RpcServerRegisterIf: B$ "RpcServerRegisterIf", 0]
[Sz_Win32ApiFcn_RpcServerRegisterIfEx: B$ "RpcServerRegisterIfEx", 0]
[Sz_Win32ApiFcn_RpcServerTestCancel: B$ "RpcServerTestCancel", 0]
[Sz_Win32ApiFcn_RpcServerUnregisterIf: B$ "RpcServerUnregisterIf", 0]
[Sz_Win32ApiFcn_RpcServerUseAllProtseqs: B$ "RpcServerUseAllProtseqs", 0]
[Sz_Win32ApiFcn_RpcServerUseAllProtseqsEx: B$ "RpcServerUseAllProtseqsEx", 0]
[Sz_Win32ApiFcn_RpcServerUseAllProtseqsIf: B$ "RpcServerUseAllProtseqsIf", 0]
[Sz_Win32ApiFcn_RpcServerUseAllProtseqsIfEx: B$ "RpcServerUseAllProtseqsIfEx", 0]
[Sz_Win32ApiFcn_RpcServerUseProtseqA: B$ "RpcServerUseProtseqA", 0]
[Sz_Win32ApiFcn_RpcServerUseProtseqEpA: B$ "RpcServerUseProtseqEpA", 0]
[Sz_Win32ApiFcn_RpcServerUseProtseqEpExA: B$ "RpcServerUseProtseqEpExA", 0]
[Sz_Win32ApiFcn_RpcServerUseProtseqExA: B$ "RpcServerUseProtseqExA", 0]
[Sz_Win32ApiFcn_RpcServerUseProtseqIfA: B$ "RpcServerUseProtseqIfA", 0]
[Sz_Win32ApiFcn_RpcServerUseProtseqIfExA: B$ "RpcServerUseProtseqIfExA", 0]
[Sz_Win32ApiFcn_RpcSmAllocate: B$ "RpcSmAllocate", 0]
[Sz_Win32ApiFcn_RpcSmClientFree: B$ "RpcSmClientFree", 0]
[Sz_Win32ApiFcn_RpcSmDestroyClientContext: B$ "RpcSmDestroyClientContext", 0]
[Sz_Win32ApiFcn_RpcSmDisableAllocate: B$ "RpcSmDisableAllocate", 0]
[Sz_Win32ApiFcn_RpcSmEnableAllocate: B$ "RpcSmEnableAllocate", 0]
[Sz_Win32ApiFcn_RpcSmFree: B$ "RpcSmFree", 0]
[Sz_Win32ApiFcn_RpcSmGetThreadHandle: B$ "RpcSmGetThreadHandle", 0]
[Sz_Win32ApiFcn_RpcSmSetClientAllocFree: B$ "RpcSmSetClientAllocFree", 0]
[Sz_Win32ApiFcn_RpcSmSetThreadHandle: B$ "RpcSmSetThreadHandle", 0]
[Sz_Win32ApiFcn_RpcSmSwapClientAllocFree: B$ "RpcSmSwapClientAllocFree", 0]
[Sz_Win32ApiFcn_RpcSsAllocate: B$ "RpcSsAllocate", 0]
[Sz_Win32ApiFcn_RpcSsDestroyClientContext: B$ "RpcSsDestroyClientContext", 0]
[Sz_Win32ApiFcn_RpcSsDisableAllocate: B$ "RpcSsDisableAllocate", 0]
[Sz_Win32ApiFcn_RpcSsDontSerializeContext: B$ "RpcSsDontSerializeContext", 0]
[Sz_Win32ApiFcn_RpcSsEnableAllocate: B$ "RpcSsEnableAllocate", 0]
[Sz_Win32ApiFcn_RpcSsFree: B$ "RpcSsFree", 0]
[Sz_Win32ApiFcn_RpcSsGetThreadHandle: B$ "RpcSsGetThreadHandle", 0]
[Sz_Win32ApiFcn_RpcSsSetClientAllocFree: B$ "RpcSsSetClientAllocFree", 0]
[Sz_Win32ApiFcn_RpcSsSetThreadHandle: B$ "RpcSsSetThreadHandle", 0]
[Sz_Win32ApiFcn_RpcSsSwapClientAllocFree: B$ "RpcSsSwapClientAllocFree", 0]
[Sz_Win32ApiFcn_RpcStringBindingComposeA: B$ "RpcStringBindingComposeA", 0]
[Sz_Win32ApiFcn_RpcStringBindingParseA: B$ "RpcStringBindingParseA", 0]
[Sz_Win32ApiFcn_RpcStringFreeA: B$ "RpcStringFreeA", 0]
[Sz_Win32ApiFcn_RpcTestCancel: B$ "RpcTestCancel", 0]
[Sz_Win32ApiFcn_rresvport: B$ "rresvport", 0]
[Sz_Win32ApiFcn_RTFSync: B$ "RTFSync", 0]
[Sz_Win32ApiFcn_Rtl_Free: B$ "Rtl_Free", 0]
[Sz_Win32ApiFcn_Rtl_Malloc: B$ "Rtl_Malloc", 0]
[Sz_Win32ApiFcn_RtlFillMemory: B$ "RtlFillMemory", 0]
[Sz_Win32ApiFcn_RtlMoveMemory: B$ "RtlMoveMemory", 0]
[Sz_Win32ApiFcn_RtlUnwind: B$ "RtlUnwind", 0]
[Sz_Win32ApiFcn_RtlZeroMemory: B$ "RtlZeroMemory", 0]
[Sz_Win32ApiFcn_RtmAddRoute: B$ "RtmAddRoute", 0]
[Sz_Win32ApiFcn_RtmBlockConvertRoutesToStatic: B$ "RtmBlockConvertRoutesToStatic", 0]
[Sz_Win32ApiFcn_RtmBlockDeleteRoutes: B$ "RtmBlockDeleteRoutes", 0]
[Sz_Win32ApiFcn_RtmBlockSetRouteEnable: B$ "RtmBlockSetRouteEnable", 0]
[Sz_Win32ApiFcn_RtmCloseEnumerationHandle: B$ "RtmCloseEnumerationHandle", 0]
[Sz_Win32ApiFcn_RtmCreateEnumerationHandle: B$ "RtmCreateEnumerationHandle", 0]
[Sz_Win32ApiFcn_RtmCreateRouteTable: B$ "RtmCreateRouteTable", 0]
[Sz_Win32ApiFcn_RtmDeleteRoute: B$ "RtmDeleteRoute", 0]
[Sz_Win32ApiFcn_RtmDeleteRouteTable: B$ "RtmDeleteRouteTable", 0]
[Sz_Win32ApiFcn_RtmDequeueRouteChangeMessage: B$ "RtmDequeueRouteChangeMessage", 0]
[Sz_Win32ApiFcn_RtmDeregisterClient: B$ "RtmDeregisterClient", 0]
[Sz_Win32ApiFcn_RtmEnumerateGetNextRoute: B$ "RtmEnumerateGetNextRoute", 0]
[Sz_Win32ApiFcn_RtmGetFirstRoute: B$ "RtmGetFirstRoute", 0]
[Sz_Win32ApiFcn_RtmGetNetworkCount: B$ "RtmGetNetworkCount", 0]
[Sz_Win32ApiFcn_RtmGetNextRoute: B$ "RtmGetNextRoute", 0]
[Sz_Win32ApiFcn_RtmGetRouteAge: B$ "RtmGetRouteAge", 0]
[Sz_Win32ApiFcn_RtmIsRoute: B$ "RtmIsRoute", 0]
[Sz_Win32ApiFcn_RtmRegisterClient: B$ "RtmRegisterClient", 0]
[Sz_Win32ApiFcn_RunAutoTest: B$ "RunAutoTest", 0]
[Sz_Win32ApiFcn_RunOnceUrlCache: B$ "RunOnceUrlCache", 0]
[Sz_Win32ApiFcn_RxNetAccessAdd: B$ "RxNetAccessAdd", 0]
[Sz_Win32ApiFcn_RxNetAccessDel: B$ "RxNetAccessDel", 0]
[Sz_Win32ApiFcn_RxNetAccessEnum: B$ "RxNetAccessEnum", 0]
[Sz_Win32ApiFcn_RxNetAccessGetInfo: B$ "RxNetAccessGetInfo", 0]
[Sz_Win32ApiFcn_RxNetAccessGetUserPerms: B$ "RxNetAccessGetUserPerms", 0]
[Sz_Win32ApiFcn_RxNetAccessSetInfo: B$ "RxNetAccessSetInfo", 0]
[Sz_Win32ApiFcn_RxNetServerEnum: B$ "RxNetServerEnum", 0]
[Sz_Win32ApiFcn_RxNetUserPasswordSet: B$ "RxNetUserPasswordSet", 0]
[Sz_Win32ApiFcn_s_ioctl: B$ "s_ioctl", 0]
[Sz_Win32ApiFcn_s_open: B$ "s_open", 0]
[Sz_Win32ApiFcn_s_perror: B$ "s_perror", 0]
[Sz_Win32ApiFcn_SafeArrayAccessData: B$ "SafeArrayAccessData", 0]
[Sz_Win32ApiFcn_SafeArrayAllocData: B$ "SafeArrayAllocData", 0]
[Sz_Win32ApiFcn_SafeArrayAllocDescriptor: B$ "SafeArrayAllocDescriptor", 0]
[Sz_Win32ApiFcn_SafeArrayAllocDescriptorEx: B$ "SafeArrayAllocDescriptorEx", 0]
[Sz_Win32ApiFcn_SafeArrayCopy: B$ "SafeArrayCopy", 0]
[Sz_Win32ApiFcn_SafeArrayCopyData: B$ "SafeArrayCopyData", 0]
[Sz_Win32ApiFcn_SafeArrayCreate: B$ "SafeArrayCreate", 0]
[Sz_Win32ApiFcn_SafeArrayCreateEx: B$ "SafeArrayCreateEx", 0]
[Sz_Win32ApiFcn_SafeArrayCreateVector: B$ "SafeArrayCreateVector", 0]
[Sz_Win32ApiFcn_SafeArrayCreateVectorEx: B$ "SafeArrayCreateVectorEx", 0]
[Sz_Win32ApiFcn_SafeArrayDestroy: B$ "SafeArrayDestroy", 0]
[Sz_Win32ApiFcn_SafeArrayDestroyData: B$ "SafeArrayDestroyData", 0]
[Sz_Win32ApiFcn_SafeArrayDestroyDescriptor: B$ "SafeArrayDestroyDescriptor", 0]
[Sz_Win32ApiFcn_SafeArrayGetDim: B$ "SafeArrayGetDim", 0]
[Sz_Win32ApiFcn_SafeArrayGetElement: B$ "SafeArrayGetElement", 0]
[Sz_Win32ApiFcn_SafeArrayGetElemsize: B$ "SafeArrayGetElemsize", 0]
[Sz_Win32ApiFcn_SafeArrayGetIID: B$ "SafeArrayGetIID", 0]
[Sz_Win32ApiFcn_SafeArrayGetLBound: B$ "SafeArrayGetLBound", 0]
[Sz_Win32ApiFcn_SafeArrayGetRecordInfo: B$ "SafeArrayGetRecordInfo", 0]
[Sz_Win32ApiFcn_SafeArrayGetUBound: B$ "SafeArrayGetUBound", 0]
[Sz_Win32ApiFcn_SafeArrayGetVartype: B$ "SafeArrayGetVartype", 0]
[Sz_Win32ApiFcn_SafeArrayLock: B$ "SafeArrayLock", 0]
[Sz_Win32ApiFcn_SafeArrayPtrOfIndex: B$ "SafeArrayPtrOfIndex", 0]
[Sz_Win32ApiFcn_SafeArrayPutElement: B$ "SafeArrayPutElement", 0]
[Sz_Win32ApiFcn_SafeArrayRedim: B$ "SafeArrayRedim", 0]
[Sz_Win32ApiFcn_SafeArraySetIID: B$ "SafeArraySetIID", 0]
[Sz_Win32ApiFcn_SafeArraySetRecordInfo: B$ "SafeArraySetRecordInfo", 0]
[Sz_Win32ApiFcn_SafeArrayUnaccessData: B$ "SafeArrayUnaccessData", 0]
[Sz_Win32ApiFcn_SafeArrayUnlock: B$ "SafeArrayUnlock", 0]
[Sz_Win32ApiFcn_samepoint: B$ "samepoint", 0]
[Sz_Win32ApiFcn_SatisfyNtmsOperatorRequest: B$ "SatisfyNtmsOperatorRequest", 0]
[Sz_Win32ApiFcn_SaveDC: B$ "SaveDC", 0]
[Sz_Win32ApiFcn_scalarmult: B$ "scalarmult", 0]
[Sz_Win32ApiFcn_ScaleViewportExtEx: B$ "ScaleViewportExtEx", 0]
[Sz_Win32ApiFcn_ScaleWindowExtEx: B$ "ScaleWindowExtEx", 0]
[Sz_Win32ApiFcn_SCardAddReaderToGroupA: B$ "SCardAddReaderToGroupA", 0]
[Sz_Win32ApiFcn_SCardBeginTransaction: B$ "SCardBeginTransaction", 0]
[Sz_Win32ApiFcn_SCardCancel: B$ "SCardCancel", 0]
[Sz_Win32ApiFcn_SCardConnectA: B$ "SCardConnectA", 0]
[Sz_Win32ApiFcn_SCardControl: B$ "SCardControl", 0]
[Sz_Win32ApiFcn_SCardDisconnect: B$ "SCardDisconnect", 0]
[Sz_Win32ApiFcn_SCardDlgExtendedError: B$ "SCardDlgExtendedError", 0]
[Sz_Win32ApiFcn_SCardEndTransaction: B$ "SCardEndTransaction", 0]
[Sz_Win32ApiFcn_SCardEstablishContext: B$ "SCardEstablishContext", 0]
[Sz_Win32ApiFcn_SCardForgetCardTypeA: B$ "SCardForgetCardTypeA", 0]
[Sz_Win32ApiFcn_SCardForgetReaderA: B$ "SCardForgetReaderA", 0]
[Sz_Win32ApiFcn_SCardForgetReaderGroupA: B$ "SCardForgetReaderGroupA", 0]
[Sz_Win32ApiFcn_SCardFreeMemory: B$ "SCardFreeMemory", 0]
[Sz_Win32ApiFcn_SCardGetAttrib: B$ "SCardGetAttrib", 0]
[Sz_Win32ApiFcn_SCardGetProviderIdA: B$ "SCardGetProviderIdA", 0]
[Sz_Win32ApiFcn_SCardGetStatusChangeA: B$ "SCardGetStatusChangeA", 0]
[Sz_Win32ApiFcn_SCardIntroduceCardTypeA: B$ "SCardIntroduceCardTypeA", 0]
[Sz_Win32ApiFcn_SCardIntroduceReaderA: B$ "SCardIntroduceReaderA", 0]
[Sz_Win32ApiFcn_SCardIntroduceReaderGroupA: B$ "SCardIntroduceReaderGroupA", 0]
[Sz_Win32ApiFcn_SCardListCardsA: B$ "SCardListCardsA", 0]
[Sz_Win32ApiFcn_SCardListInterfacesA: B$ "SCardListInterfacesA", 0]
[Sz_Win32ApiFcn_SCardListReaderGroupsA: B$ "SCardListReaderGroupsA", 0]
[Sz_Win32ApiFcn_SCardListReadersA: B$ "SCardListReadersA", 0]
[Sz_Win32ApiFcn_SCardLocateCardsA: B$ "SCardLocateCardsA", 0]
[Sz_Win32ApiFcn_SCardReconnect: B$ "SCardReconnect", 0]
[Sz_Win32ApiFcn_SCardReleaseContext: B$ "SCardReleaseContext", 0]
[Sz_Win32ApiFcn_SCardRemoveReaderFromGroupA: B$ "SCardRemoveReaderFromGroupA", 0]
[Sz_Win32ApiFcn_SCardSetAttrib: B$ "SCardSetAttrib", 0]
[Sz_Win32ApiFcn_SCardState: B$ "SCardState", 0]
[Sz_Win32ApiFcn_SCardStatusA: B$ "SCardStatusA", 0]
[Sz_Win32ApiFcn_SCardTransmit: B$ "SCardTransmit", 0]
[Sz_Win32ApiFcn_ScBinFromHexBounded: B$ "ScBinFromHexBounded", 0]
[Sz_Win32ApiFcn_ScCopyNotifications: B$ "ScCopyNotifications", 0]
[Sz_Win32ApiFcn_ScCopyProps: B$ "ScCopyProps", 0]
[Sz_Win32ApiFcn_ScCountNotifications: B$ "ScCountNotifications", 0]
[Sz_Win32ApiFcn_ScCountProps: B$ "ScCountProps", 0]
[Sz_Win32ApiFcn_ScCreateConversationIndex: B$ "ScCreateConversationIndex", 0]
[Sz_Win32ApiFcn_ScDupPropset: B$ "ScDupPropset", 0]
[Sz_Win32ApiFcn_ScGenerateMuid: B$ "ScGenerateMuid", 0]
[Sz_Win32ApiFcn_ScheduleJob: B$ "ScheduleJob", 0]
[Sz_Win32ApiFcn_ScInitMapiUtil: B$ "ScInitMapiUtil", 0]
[Sz_Win32ApiFcn_ScLocalPathFromUNC: B$ "ScLocalPathFromUNC", 0]
[Sz_Win32ApiFcn_ScreenSaverChangePassword: B$ "ScreenSaverChangePassword", 0]
[Sz_Win32ApiFcn_ScreenSaverConfigureDialog: B$ "ScreenSaverConfigureDialog", 0]
[Sz_Win32ApiFcn_ScreenSaverProc: B$ "ScreenSaverProc", 0]
[Sz_Win32ApiFcn_ScreenToClient: B$ "ScreenToClient", 0]
[Sz_Win32ApiFcn_ScRelocNotifications: B$ "ScRelocNotifications", 0]
[Sz_Win32ApiFcn_ScRelocProps: B$ "ScRelocProps", 0]
[Sz_Win32ApiFcn_ScrollChildren: B$ "ScrollChildren", 0]
[Sz_Win32ApiFcn_ScrollConsoleScreenBufferA: B$ "ScrollConsoleScreenBufferA", 0]
[Sz_Win32ApiFcn_ScrollDC: B$ "ScrollDC", 0]
[Sz_Win32ApiFcn_ScrollWindow: B$ "ScrollWindow", 0]
[Sz_Win32ApiFcn_ScrollWindowEx: B$ "ScrollWindowEx", 0]
[Sz_Win32ApiFcn_ScUNCFromLocalPath: B$ "ScUNCFromLocalPath", 0]
[Sz_Win32ApiFcn_SearchForInfFile: B$ "SearchForInfFile", 0]
[Sz_Win32ApiFcn_SearchPathA: B$ "SearchPathA", 0]
[Sz_Win32ApiFcn_SearchStatusCode: B$ "SearchStatusCode", 0]
[Sz_Win32ApiFcn_SearchTreeForFile: B$ "SearchTreeForFile", 0]
[Sz_Win32ApiFcn_SeekFolder: B$ "SeekFolder", 0]
[Sz_Win32ApiFcn_SeekPrinter: B$ "SeekPrinter", 0]
[Sz_Win32ApiFcn_select: B$ "select", 0]
[Sz_Win32ApiFcn_SelectBrushLocal: B$ "SelectBrushLocal", 0]
[Sz_Win32ApiFcn_SelectClipPath: B$ "SelectClipPath", 0]
[Sz_Win32ApiFcn_SelectClipRgn: B$ "SelectClipRgn", 0]
[Sz_Win32ApiFcn_SelectCMM: B$ "SelectCMM", 0]
[Sz_Win32ApiFcn_SelectFontLocal: B$ "SelectFontLocal", 0]
[Sz_Win32ApiFcn_SelectObject: B$ "SelectObject", 0]
[Sz_Win32ApiFcn_SelectPalette: B$ "SelectPalette", 0]
[Sz_Win32ApiFcn_send: B$ "send", 0]
[Sz_Win32ApiFcn_SendDlgItemMessageA: B$ "SendDlgItemMessageA", 0]
[Sz_Win32ApiFcn_SendDriverMessage: B$ "SendDriverMessage", 0]
[Sz_Win32ApiFcn_SendIMEMessageExA: B$ "SendIMEMessageExA", 0]
[Sz_Win32ApiFcn_SendInput: B$ "SendInput", 0]
[Sz_Win32ApiFcn_SendMessageA: B$ "SendMessageA", 0]
[Sz_Win32ApiFcn_SendMessageCallbackA: B$ "SendMessageCallbackA", 0]
[Sz_Win32ApiFcn_SendMessageTimeoutA: B$ "SendMessageTimeoutA", 0]
[Sz_Win32ApiFcn_SendNotifyMessageA: B$ "SendNotifyMessageA", 0]
[Sz_Win32ApiFcn_sendto: B$ "sendto", 0]
[Sz_Win32ApiFcn_serverTrapThread: B$ "serverTrapThread", 0]
[Sz_Win32ApiFcn_ServiceHandler: B$ "ServiceHandler", 0]
[Sz_Win32ApiFcn_ServiceMain: B$ "ServiceMain", 0]
[Sz_Win32ApiFcn_SetAbortProc: B$ "SetAbortProc", 0]
[Sz_Win32ApiFcn_SetAclInformation: B$ "SetAclInformation", 0]
[Sz_Win32ApiFcn_SetActiveWindow: B$ "SetActiveWindow", 0]
[Sz_Win32ApiFcn_SetAllocFailCount: B$ "SetAllocFailCount", 0]
[Sz_Win32ApiFcn_SetAlphabetHRC: B$ "SetAlphabetHRC", 0]
[Sz_Win32ApiFcn_SetAlphabetPriorityHRC: B$ "SetAlphabetPriorityHRC", 0]
[Sz_Win32ApiFcn_SetArcDirection: B$ "SetArcDirection", 0]
[Sz_Win32ApiFcn_SetArrayToMultiSzValue: B$ "SetArrayToMultiSzValue", 0]
[Sz_Win32ApiFcn_SetAttribIMsgOnIStg: B$ "SetAttribIMsgOnIStg", 0]
[Sz_Win32ApiFcn_SetBitmapBits: B$ "SetBitmapBits", 0]
[Sz_Win32ApiFcn_SetBitmapDimensionEx: B$ "SetBitmapDimensionEx", 0]
[Sz_Win32ApiFcn_SetBkColor: B$ "SetBkColor", 0]
[Sz_Win32ApiFcn_SetBkMode: B$ "SetBkMode", 0]
[Sz_Win32ApiFcn_SetBoundsRect: B$ "SetBoundsRect", 0]
[Sz_Win32ApiFcn_SetBoxAlphabetHRC: B$ "SetBoxAlphabetHRC", 0]
[Sz_Win32ApiFcn_SetBrushOrgEx: B$ "SetBrushOrgEx", 0]
[Sz_Win32ApiFcn_SetCapture: B$ "SetCapture", 0]
[Sz_Win32ApiFcn_SetCaretBlinkTime: B$ "SetCaretBlinkTime", 0]
[Sz_Win32ApiFcn_SetCaretPos: B$ "SetCaretPos", 0]
[Sz_Win32ApiFcn_SetClassLongA: B$ "SetClassLongA", 0]
[Sz_Win32ApiFcn_SetClassWord: B$ "SetClassWord", 0]
[Sz_Win32ApiFcn_SetClipboardData: B$ "SetClipboardData", 0]
[Sz_Win32ApiFcn_SetClipboardViewer: B$ "SetClipboardViewer", 0]
[Sz_Win32ApiFcn_SetClusterGroupName: B$ "SetClusterGroupName", 0]
[Sz_Win32ApiFcn_SetClusterGroupNodeList: B$ "SetClusterGroupNodeList", 0]
[Sz_Win32ApiFcn_SetClusterName: B$ "SetClusterName", 0]
[Sz_Win32ApiFcn_SetClusterNetworkName: B$ "SetClusterNetworkName", 0]
[Sz_Win32ApiFcn_SetClusterNetworkPriorityOrder: B$ "SetClusterNetworkPriorityOrder", 0]
[Sz_Win32ApiFcn_SetClusterQuorumResource: B$ "SetClusterQuorumResource", 0]
[Sz_Win32ApiFcn_SetClusterResourceName: B$ "SetClusterResourceName", 0]
[Sz_Win32ApiFcn_SetColorAdjustment: B$ "SetColorAdjustment", 0]
[Sz_Win32ApiFcn_SetColorProfileElement: B$ "SetColorProfileElement", 0]
[Sz_Win32ApiFcn_SetColorProfileElementReference: B$ "SetColorProfileElementReference", 0]
[Sz_Win32ApiFcn_SetColorProfileElementSize: B$ "SetColorProfileElementSize", 0]
[Sz_Win32ApiFcn_SetColorProfileHeader: B$ "SetColorProfileHeader", 0]
[Sz_Win32ApiFcn_SetColorSpace: B$ "SetColorSpace", 0]
[Sz_Win32ApiFcn_SetCommBreak: B$ "SetCommBreak", 0]
[Sz_Win32ApiFcn_SetCommConfig: B$ "SetCommConfig", 0]
[Sz_Win32ApiFcn_SetCommMask: B$ "SetCommMask", 0]
[Sz_Win32ApiFcn_SetCommState: B$ "SetCommState", 0]
[Sz_Win32ApiFcn_SetCommTimeouts: B$ "SetCommTimeouts", 0]
[Sz_Win32ApiFcn_SetComputerNameA: B$ "SetComputerNameA", 0]
[Sz_Win32ApiFcn_SetConsoleActiveScreenBuffer: B$ "SetConsoleActiveScreenBuffer", 0]
[Sz_Win32ApiFcn_SetConsoleCommandHistoryMode: B$ "SetConsoleCommandHistoryMode", 0]
[Sz_Win32ApiFcn_SetConsoleCP: B$ "SetConsoleCP", 0]
[Sz_Win32ApiFcn_SetConsoleCtrlHandler: B$ "SetConsoleCtrlHandler", 0]
[Sz_Win32ApiFcn_SetConsoleCursor: B$ "SetConsoleCursor", 0]
[Sz_Win32ApiFcn_SetConsoleCursorInfo: B$ "SetConsoleCursorInfo", 0]
[Sz_Win32ApiFcn_SetConsoleCursorPosition: B$ "SetConsoleCursorPosition", 0]
[Sz_Win32ApiFcn_SetConsoleDisplayMode: B$ "SetConsoleDisplayMode", 0]
[Sz_Win32ApiFcn_SetConsoleFont: B$ "SetConsoleFont", 0]
[Sz_Win32ApiFcn_SetConsoleHardwareState: B$ "SetConsoleHardwareState", 0]
[Sz_Win32ApiFcn_SetConsoleIcon: B$ "SetConsoleIcon", 0]
[Sz_Win32ApiFcn_SetConsoleInputExeNameA: B$ "SetConsoleInputExeNameA", 0]
[Sz_Win32ApiFcn_SetConsoleKeyShortcuts: B$ "SetConsoleKeyShortcuts", 0]
[Sz_Win32ApiFcn_SetConsoleMaximumWindowSize: B$ "SetConsoleMaximumWindowSize", 0]
[Sz_Win32ApiFcn_SetConsoleMenuClose: B$ "SetConsoleMenuClose", 0]
[Sz_Win32ApiFcn_SetConsoleMode: B$ "SetConsoleMode", 0]
[Sz_Win32ApiFcn_SetConsoleNumberOfCommandsA: B$ "SetConsoleNumberOfCommandsA", 0]
[Sz_Win32ApiFcn_SetConsoleOutputCP: B$ "SetConsoleOutputCP", 0]
[Sz_Win32ApiFcn_SetConsolePalette: B$ "SetConsolePalette", 0]
[Sz_Win32ApiFcn_SetConsoleScreenBufferSize: B$ "SetConsoleScreenBufferSize", 0]
[Sz_Win32ApiFcn_SetConsoleTextAttribute: B$ "SetConsoleTextAttribute", 0]
[Sz_Win32ApiFcn_SetConsoleTitleA: B$ "SetConsoleTitleA", 0]
[Sz_Win32ApiFcn_SetConsoleWindowInfo: B$ "SetConsoleWindowInfo", 0]
[Sz_Win32ApiFcn_SetConvertStg: B$ "SetConvertStg", 0]
[Sz_Win32ApiFcn_SetCriticalSectionSpinCount: B$ "SetCriticalSectionSpinCount", 0]
[Sz_Win32ApiFcn_SetCurrentDirectoryA: B$ "SetCurrentDirectoryA", 0]
[Sz_Win32ApiFcn_SetCursor: B$ "SetCursor", 0]
[Sz_Win32ApiFcn_SetCursorPos: B$ "SetCursorPos", 0]
[Sz_Win32ApiFcn_SetDCBrushColor: B$ "SetDCBrushColor", 0]
[Sz_Win32ApiFcn_SetDCPenColor: B$ "SetDCPenColor", 0]
[Sz_Win32ApiFcn_SetDebugErrorLevel: B$ "SetDebugErrorLevel", 0]
[Sz_Win32ApiFcn_SetDecompressionType: B$ "SetDecompressionType", 0]
[Sz_Win32ApiFcn_SetDefaultCommConfigA: B$ "SetDefaultCommConfigA", 0]
[Sz_Win32ApiFcn_SetDefaultPrinterA: B$ "SetDefaultPrinterA", 0]
[Sz_Win32ApiFcn_SetDeskWallpaper: B$ "SetDeskWallpaper", 0]
[Sz_Win32ApiFcn_SetDeviceGammaRamp: B$ "SetDeviceGammaRamp", 0]
[Sz_Win32ApiFcn_SetDIBColorTable: B$ "SetDIBColorTable", 0]
[Sz_Win32ApiFcn_SetDIBits: B$ "SetDIBits", 0]
[Sz_Win32ApiFcn_SetDIBitsToDevice: B$ "SetDIBitsToDevice", 0]
[Sz_Win32ApiFcn_SetDlgItemInt: B$ "SetDlgItemInt", 0]
[Sz_Win32ApiFcn_SetDlgItemTextA: B$ "SetDlgItemTextA", 0]
[Sz_Win32ApiFcn_SetDocumentBitStg: B$ "SetDocumentBitStg", 0]
[Sz_Win32ApiFcn_SetDoubleClickTime: B$ "SetDoubleClickTime", 0]
[Sz_Win32ApiFcn_SetEndOfFile: B$ "SetEndOfFile", 0]
[Sz_Win32ApiFcn_SetEnhMetaFileBits: B$ "SetEnhMetaFileBits", 0]
[Sz_Win32ApiFcn_SetEntriesInAccessListA: B$ "SetEntriesInAccessListA", 0]
[Sz_Win32ApiFcn_SetEntriesInAclA: B$ "SetEntriesInAclA", 0]
[Sz_Win32ApiFcn_SetEntriesInAuditListA: B$ "SetEntriesInAuditListA", 0]
[Sz_Win32ApiFcn_SetEnvironmentVariableA: B$ "SetEnvironmentVariableA", 0]
[Sz_Win32ApiFcn_seterrorfunc: B$ "seterrorfunc", 0]
[Sz_Win32ApiFcn_SetErrorInfo: B$ "SetErrorInfo", 0]
[Sz_Win32ApiFcn_SetErrorMode: B$ "SetErrorMode", 0]
[Sz_Win32ApiFcn_SetEvent: B$ "SetEvent", 0]
[Sz_Win32ApiFcn_SetFileApisToANSI: B$ "SetFileApisToANSI", 0]
[Sz_Win32ApiFcn_SetFileApisToOEM: B$ "SetFileApisToOEM", 0]
[Sz_Win32ApiFcn_SetFileAttributesA: B$ "SetFileAttributesA", 0]
[Sz_Win32ApiFcn_SetFilePointer: B$ "SetFilePointer", 0]
[Sz_Win32ApiFcn_SetFileSecurityA: B$ "SetFileSecurityA", 0]
[Sz_Win32ApiFcn_SetFileTime: B$ "SetFileTime", 0]
[Sz_Win32ApiFcn_SetFilters: B$ "SetFilters", 0]
[Sz_Win32ApiFcn_SetFocus: B$ "SetFocus", 0]
[Sz_Win32ApiFcn_SetFontEnumeration: B$ "SetFontEnumeration", 0]
[Sz_Win32ApiFcn_SetForegroundWindow: B$ "SetForegroundWindow", 0]
[Sz_Win32ApiFcn_SetFormA: B$ "SetFormA", 0]
[Sz_Win32ApiFcn_SetGraphicsMode: B$ "SetGraphicsMode", 0]
[Sz_Win32ApiFcn_SetGuideHRC: B$ "SetGuideHRC", 0]
[Sz_Win32ApiFcn_SetHandleCount: B$ "SetHandleCount", 0]
[Sz_Win32ApiFcn_SetHandleInformation: B$ "SetHandleInformation", 0]
[Sz_Win32ApiFcn_sethostname: B$ "sethostname", 0]
[Sz_Win32ApiFcn_SetICMMode: B$ "SetICMMode", 0]
[Sz_Win32ApiFcn_SetICMProfileA: B$ "SetICMProfileA", 0]
[Sz_Win32ApiFcn_SetImageConfigInformation: B$ "SetImageConfigInformation", 0]
[Sz_Win32ApiFcn_SetInformationJobObject: B$ "SetInformationJobObject", 0]
[Sz_Win32ApiFcn_SetInternationalHRC: B$ "SetInternationalHRC", 0]
[Sz_Win32ApiFcn_SetIoCompletionProc: B$ "SetIoCompletionProc", 0]
[Sz_Win32ApiFcn_SetJobA: B$ "SetJobA", 0]
[Sz_Win32ApiFcn_SetKernelObjectSecurity: B$ "SetKernelObjectSecurity", 0]
[Sz_Win32ApiFcn_SetKeyboardState: B$ "SetKeyboardState", 0]
[Sz_Win32ApiFcn_SetLastConsoleEventActive: B$ "SetLastConsoleEventActive", 0]
[Sz_Win32ApiFcn_SetLastError: B$ "SetLastError", 0]
[Sz_Win32ApiFcn_SetLastErrorEx: B$ "SetLastErrorEx", 0]
[Sz_Win32ApiFcn_SetLocaleInfoA: B$ "SetLocaleInfoA", 0]
[Sz_Win32ApiFcn_SetLocalTime: B$ "SetLocalTime", 0]
[Sz_Win32ApiFcn_SetMagicColors: B$ "SetMagicColors", 0]
[Sz_Win32ApiFcn_SetMailslotInfo: B$ "SetMailslotInfo", 0]
[Sz_Win32ApiFcn_SetMapMode: B$ "SetMapMode", 0]
[Sz_Win32ApiFcn_SetMapperFlags: B$ "SetMapperFlags", 0]
[Sz_Win32ApiFcn_SetMaxResultsHRC: B$ "SetMaxResultsHRC", 0]
[Sz_Win32ApiFcn_SetMenu: B$ "SetMenu", 0]
[Sz_Win32ApiFcn_SetMenuContextHelpId: B$ "SetMenuContextHelpId", 0]
[Sz_Win32ApiFcn_SetMenuDefaultItem: B$ "SetMenuDefaultItem", 0]
[Sz_Win32ApiFcn_SetMenuInfo: B$ "SetMenuInfo", 0]
[Sz_Win32ApiFcn_SetMenuItemBitmaps: B$ "SetMenuItemBitmaps", 0]
[Sz_Win32ApiFcn_SetMenuItemInfoA: B$ "SetMenuItemInfoA", 0]
[Sz_Win32ApiFcn_SetMessageExtraInfo: B$ "SetMessageExtraInfo", 0]
[Sz_Win32ApiFcn_SetMessageQueue: B$ "SetMessageQueue", 0]
[Sz_Win32ApiFcn_SetMetaFileBitsEx: B$ "SetMetaFileBitsEx", 0]
[Sz_Win32ApiFcn_SetMetaRgn: B$ "SetMetaRgn", 0]
[Sz_Win32ApiFcn_SetMiterLimit: B$ "SetMiterLimit", 0]
[Sz_Win32ApiFcn_SetNamedPipeHandleState: B$ "SetNamedPipeHandleState", 0]
[Sz_Win32ApiFcn_SetNamedSecurityInfoA: B$ "SetNamedSecurityInfoA", 0]
[Sz_Win32ApiFcn_SetNamedSecurityInfoExA: B$ "SetNamedSecurityInfoExA", 0]
[Sz_Win32ApiFcn_SetNtmsMediaComplete: B$ "SetNtmsMediaComplete", 0]
[Sz_Win32ApiFcn_SetNtmsObjectAttributeA: B$ "SetNtmsObjectAttributeA", 0]
[Sz_Win32ApiFcn_SetNtmsObjectInformationA: B$ "SetNtmsObjectInformationA", 0]
[Sz_Win32ApiFcn_SetNtmsObjectSecurity: B$ "SetNtmsObjectSecurity", 0]
[Sz_Win32ApiFcn_SetPaletteEntries: B$ "SetPaletteEntries", 0]
[Sz_Win32ApiFcn_SetParent: B$ "SetParent", 0]
[Sz_Win32ApiFcn_SetPenAppFlags: B$ "SetPenAppFlags", 0]
[Sz_Win32ApiFcn_SetPenMiscInfo: B$ "SetPenMiscInfo", 0]
[Sz_Win32ApiFcn_SetPixel: B$ "SetPixel", 0]
[Sz_Win32ApiFcn_SetPixelFormat: B$ "SetPixelFormat", 0]
[Sz_Win32ApiFcn_SetPixelV: B$ "SetPixelV", 0]
[Sz_Win32ApiFcn_SetPolyFillMode: B$ "SetPolyFillMode", 0]
[Sz_Win32ApiFcn_SetPortA: B$ "SetPortA", 0]
[Sz_Win32ApiFcn_SetPrinterA: B$ "SetPrinterA", 0]
[Sz_Win32ApiFcn_SetPrinterDataA: B$ "SetPrinterDataA", 0]
[Sz_Win32ApiFcn_SetPrinterDataExA: B$ "SetPrinterDataExA", 0]
[Sz_Win32ApiFcn_SetPrinterHTMLViewA: B$ "SetPrinterHTMLViewA", 0]
[Sz_Win32ApiFcn_SetPriorityClass: B$ "SetPriorityClass", 0]
[Sz_Win32ApiFcn_SetPrivateObjectSecurity: B$ "SetPrivateObjectSecurity", 0]
[Sz_Win32ApiFcn_SetPrivateObjectSecurityEx: B$ "SetPrivateObjectSecurityEx", 0]
[Sz_Win32ApiFcn_SetProcessAffinityMask: B$ "SetProcessAffinityMask", 0]
[Sz_Win32ApiFcn_SetProcessPriorityBoost: B$ "SetProcessPriorityBoost", 0]
[Sz_Win32ApiFcn_SetProcessShutdownParameters: B$ "SetProcessShutdownParameters", 0]
[Sz_Win32ApiFcn_SetProcessWindowStation: B$ "SetProcessWindowStation", 0]
[Sz_Win32ApiFcn_SetProcessWorkingSetSize: B$ "SetProcessWorkingSetSize", 0]
[Sz_Win32ApiFcn_SetPropA: B$ "SetPropA", 0]
[Sz_Win32ApiFcn_SetRect: B$ "SetRect", 0]
[Sz_Win32ApiFcn_SetRectEmpty: B$ "SetRectEmpty", 0]
[Sz_Win32ApiFcn_SetRectRgn: B$ "SetRectRgn", 0]
[Sz_Win32ApiFcn_SetRelAbs: B$ "SetRelAbs", 0]
[Sz_Win32ApiFcn_SetResultsHookHREC: B$ "SetResultsHookHREC", 0]
[Sz_Win32ApiFcn_SetROP2: B$ "SetROP2", 0]
[Sz_Win32ApiFcn_SetScrollInfo: B$ "SetScrollInfo", 0]
[Sz_Win32ApiFcn_SetScrollPos: B$ "SetScrollPos", 0]
[Sz_Win32ApiFcn_SetScrollRange: B$ "SetScrollRange", 0]
[Sz_Win32ApiFcn_SetSecurityDescriptorControl: B$ "SetSecurityDescriptorControl", 0]
[Sz_Win32ApiFcn_SetSecurityDescriptorDacl: B$ "SetSecurityDescriptorDacl", 0]
[Sz_Win32ApiFcn_SetSecurityDescriptorGroup: B$ "SetSecurityDescriptorGroup", 0]
[Sz_Win32ApiFcn_SetSecurityDescriptorOwner: B$ "SetSecurityDescriptorOwner", 0]
[Sz_Win32ApiFcn_SetSecurityDescriptorSacl: B$ "SetSecurityDescriptorSacl", 0]
[Sz_Win32ApiFcn_SetSecurityInfo: B$ "SetSecurityInfo", 0]
[Sz_Win32ApiFcn_SetSecurityInfoExA: B$ "SetSecurityInfoExA", 0]
[Sz_Win32ApiFcn_SetServiceA: B$ "SetServiceA", 0]
[Sz_Win32ApiFcn_SetServiceBits: B$ "SetServiceBits", 0]
[Sz_Win32ApiFcn_SetServiceObjectSecurity: B$ "SetServiceObjectSecurity", 0]
[Sz_Win32ApiFcn_SetServiceStatus: B$ "SetServiceStatus", 0]
[Sz_Win32ApiFcn_SetShellWindow: B$ "SetShellWindow", 0]
[Sz_Win32ApiFcn_setsockopt: B$ "setsockopt", 0]
[Sz_Win32ApiFcn_SetSoftwareUpdateAdvertisementState: B$ "SetSoftwareUpdateAdvertisementState", 0]
[Sz_Win32ApiFcn_SetStandardColorSpaceProfileA: B$ "SetStandardColorSpaceProfileA", 0]
[Sz_Win32ApiFcn_SetStdHandle: B$ "SetStdHandle", 0]
[Sz_Win32ApiFcn_SetStretchBltMode: B$ "SetStretchBltMode", 0]
[Sz_Win32ApiFcn_SetStrokeAttributes: B$ "SetStrokeAttributes", 0]
[Sz_Win32ApiFcn_SetStrokeTableAttributes: B$ "SetStrokeTableAttributes", 0]
[Sz_Win32ApiFcn_SetSysColors: B$ "SetSysColors", 0]
[Sz_Win32ApiFcn_SetSystemCursor: B$ "SetSystemCursor", 0]
[Sz_Win32ApiFcn_SetSystemMenu: B$ "SetSystemMenu", 0]
[Sz_Win32ApiFcn_SetSystemPaletteUse: B$ "SetSystemPaletteUse", 0]
[Sz_Win32ApiFcn_SetSystemPowerState: B$ "SetSystemPowerState", 0]
[Sz_Win32ApiFcn_SetSystemTime: B$ "SetSystemTime", 0]
[Sz_Win32ApiFcn_SetSystemTimeAdjustment: B$ "SetSystemTimeAdjustment", 0]
[Sz_Win32ApiFcn_SetSystemTimer: B$ "SetSystemTimer", 0]
[Sz_Win32ApiFcn_SetTapeParameters: B$ "SetTapeParameters", 0]
[Sz_Win32ApiFcn_SetTapePosition: B$ "SetTapePosition", 0]
[Sz_Win32ApiFcn_SetTextAlign: B$ "SetTextAlign", 0]
[Sz_Win32ApiFcn_SetTextCharacterExtra: B$ "SetTextCharacterExtra", 0]
[Sz_Win32ApiFcn_SetTextColor: B$ "SetTextColor", 0]
[Sz_Win32ApiFcn_SetTextJustification: B$ "SetTextJustification", 0]
[Sz_Win32ApiFcn_SetThreadAffinityMask: B$ "SetThreadAffinityMask", 0]
[Sz_Win32ApiFcn_SetThreadContext: B$ "SetThreadContext", 0]
[Sz_Win32ApiFcn_SetThreadDesktop: B$ "SetThreadDesktop", 0]
[Sz_Win32ApiFcn_SetThreadExecutionState: B$ "SetThreadExecutionState", 0]
[Sz_Win32ApiFcn_SetThreadIdealProcessor: B$ "SetThreadIdealProcessor", 0]
[Sz_Win32ApiFcn_SetThreadLocale: B$ "SetThreadLocale", 0]
[Sz_Win32ApiFcn_SetThreadPriority: B$ "SetThreadPriority", 0]
[Sz_Win32ApiFcn_SetThreadPriorityBoost: B$ "SetThreadPriorityBoost", 0]
[Sz_Win32ApiFcn_SetThreadToken: B$ "SetThreadToken", 0]
[Sz_Win32ApiFcn_SetTimer: B$ "SetTimer", 0]
[Sz_Win32ApiFcn_SetTimeZoneInformation: B$ "SetTimeZoneInformation", 0]
[Sz_Win32ApiFcn_SetTokenInformation: B$ "SetTokenInformation", 0]
[Sz_Win32ApiFcn_SetUnhandledExceptionFilter: B$ "SetUnhandledExceptionFilter", 0]
[Sz_Win32ApiFcn_SetupAddInstallSectionToDiskSpaceListA: B$ "SetupAddInstallSectionToDiskSpaceListA", 0]
[Sz_Win32ApiFcn_SetupAddSectionToDiskSpaceListA: B$ "SetupAddSectionToDiskSpaceListA", 0]
[Sz_Win32ApiFcn_SetupAddToDiskSpaceListA: B$ "SetupAddToDiskSpaceListA", 0]
[Sz_Win32ApiFcn_SetupAddToSourceListA: B$ "SetupAddToSourceListA", 0]
[Sz_Win32ApiFcn_SetupAdjustDiskSpaceListA: B$ "SetupAdjustDiskSpaceListA", 0]
[Sz_Win32ApiFcn_SetupCancelTemporarySourceList: B$ "SetupCancelTemporarySourceList", 0]
[Sz_Win32ApiFcn_SetupCloseFileQueue: B$ "SetupCloseFileQueue", 0]
[Sz_Win32ApiFcn_SetupCloseInfFile: B$ "SetupCloseInfFile", 0]
[Sz_Win32ApiFcn_SetupCloseLog: B$ "SetupCloseLog", 0]
[Sz_Win32ApiFcn_SetupColorMatchingA: B$ "SetupColorMatchingA", 0]
[Sz_Win32ApiFcn_SetupComm: B$ "SetupComm", 0]
[Sz_Win32ApiFcn_SetupCommitFileQueueA: B$ "SetupCommitFileQueueA", 0]
[Sz_Win32ApiFcn_SetupCopyErrorA: B$ "SetupCopyErrorA", 0]
[Sz_Win32ApiFcn_SetupCopyOEMInfA: B$ "SetupCopyOEMInfA", 0]
[Sz_Win32ApiFcn_SetupCreateDiskSpaceListA: B$ "SetupCreateDiskSpaceListA", 0]
[Sz_Win32ApiFcn_SetupDecompressOrCopyFileA: B$ "SetupDecompressOrCopyFileA", 0]
[Sz_Win32ApiFcn_SetupDefaultQueueCallbackA: B$ "SetupDefaultQueueCallbackA", 0]
[Sz_Win32ApiFcn_SetupDeleteErrorA: B$ "SetupDeleteErrorA", 0]
[Sz_Win32ApiFcn_SetupDestroyDiskSpaceList: B$ "SetupDestroyDiskSpaceList", 0]
[Sz_Win32ApiFcn_SetupDiAskForOEMDisk: B$ "SetupDiAskForOEMDisk", 0]
[Sz_Win32ApiFcn_SetupDiBuildClassInfoList: B$ "SetupDiBuildClassInfoList", 0]
[Sz_Win32ApiFcn_SetupDiBuildClassInfoListExA: B$ "SetupDiBuildClassInfoListExA", 0]
[Sz_Win32ApiFcn_SetupDiBuildDriverInfoList: B$ "SetupDiBuildDriverInfoList", 0]
[Sz_Win32ApiFcn_SetupDiCallClassInstaller: B$ "SetupDiCallClassInstaller", 0]
[Sz_Win32ApiFcn_SetupDiCancelDriverInfoSearch: B$ "SetupDiCancelDriverInfoSearch", 0]
[Sz_Win32ApiFcn_SetupDiChangeState: B$ "SetupDiChangeState", 0]
[Sz_Win32ApiFcn_SetupDiClassGuidsFromNameA: B$ "SetupDiClassGuidsFromNameA", 0]
[Sz_Win32ApiFcn_SetupDiClassGuidsFromNameExA: B$ "SetupDiClassGuidsFromNameExA", 0]
[Sz_Win32ApiFcn_SetupDiClassNameFromGuidA: B$ "SetupDiClassNameFromGuidA", 0]
[Sz_Win32ApiFcn_SetupDiClassNameFromGuidExA: B$ "SetupDiClassNameFromGuidExA", 0]
[Sz_Win32ApiFcn_SetupDiCreateDeviceInfoA: B$ "SetupDiCreateDeviceInfoA", 0]
[Sz_Win32ApiFcn_SetupDiCreateDeviceInfoList: B$ "SetupDiCreateDeviceInfoList", 0]
[Sz_Win32ApiFcn_SetupDiCreateDeviceInfoListExA: B$ "SetupDiCreateDeviceInfoListExA", 0]
[Sz_Win32ApiFcn_SetupDiCreateDeviceInterfaceA: B$ "SetupDiCreateDeviceInterfaceA", 0]
[Sz_Win32ApiFcn_SetupDiCreateDeviceInterfaceRegKeyA: B$ "SetupDiCreateDeviceInterfaceRegKeyA", 0]
[Sz_Win32ApiFcn_SetupDiCreateDevRegKeyA: B$ "SetupDiCreateDevRegKeyA", 0]
[Sz_Win32ApiFcn_SetupDiDeleteDeviceInfo: B$ "SetupDiDeleteDeviceInfo", 0]
[Sz_Win32ApiFcn_SetupDiDeleteDeviceInterfaceData: B$ "SetupDiDeleteDeviceInterfaceData", 0]
[Sz_Win32ApiFcn_SetupDiDeleteDeviceInterfaceRegKey: B$ "SetupDiDeleteDeviceInterfaceRegKey", 0]
[Sz_Win32ApiFcn_SetupDiDeleteDevRegKey: B$ "SetupDiDeleteDevRegKey", 0]
[Sz_Win32ApiFcn_SetupDiDestroyClassImageList: B$ "SetupDiDestroyClassImageList", 0]
[Sz_Win32ApiFcn_SetupDiDestroyDeviceInfoList: B$ "SetupDiDestroyDeviceInfoList", 0]
[Sz_Win32ApiFcn_SetupDiDestroyDriverInfoList: B$ "SetupDiDestroyDriverInfoList", 0]
[Sz_Win32ApiFcn_SetupDiDrawMiniIcon: B$ "SetupDiDrawMiniIcon", 0]
[Sz_Win32ApiFcn_SetupDiEnumDeviceInfo: B$ "SetupDiEnumDeviceInfo", 0]
[Sz_Win32ApiFcn_SetupDiEnumDeviceInterfaces: B$ "SetupDiEnumDeviceInterfaces", 0]
[Sz_Win32ApiFcn_SetupDiEnumDriverInfoA: B$ "SetupDiEnumDriverInfoA", 0]
[Sz_Win32ApiFcn_SetupDiGetActualSectionToInstallA: B$ "SetupDiGetActualSectionToInstallA", 0]
[Sz_Win32ApiFcn_SetupDiGetClassBitmapIndex: B$ "SetupDiGetClassBitmapIndex", 0]
[Sz_Win32ApiFcn_SetupDiGetClassDescriptionA: B$ "SetupDiGetClassDescriptionA", 0]
[Sz_Win32ApiFcn_SetupDiGetClassDescriptionExA: B$ "SetupDiGetClassDescriptionExA", 0]
[Sz_Win32ApiFcn_SetupDiGetClassDevPropertySheetsA: B$ "SetupDiGetClassDevPropertySheetsA", 0]
[Sz_Win32ApiFcn_SetupDiGetClassDevsA: B$ "SetupDiGetClassDevsA", 0]
[Sz_Win32ApiFcn_SetupDiGetClassDevsExA: B$ "SetupDiGetClassDevsExA", 0]
[Sz_Win32ApiFcn_SetupDiGetClassImageIndex: B$ "SetupDiGetClassImageIndex", 0]
[Sz_Win32ApiFcn_SetupDiGetClassImageList: B$ "SetupDiGetClassImageList", 0]
[Sz_Win32ApiFcn_SetupDiGetClassImageListExA: B$ "SetupDiGetClassImageListExA", 0]
[Sz_Win32ApiFcn_SetupDiGetClassInstallParamsA: B$ "SetupDiGetClassInstallParamsA", 0]
[Sz_Win32ApiFcn_SetupDiGetDeviceInfoListClass: B$ "SetupDiGetDeviceInfoListClass", 0]
[Sz_Win32ApiFcn_SetupDiGetDeviceInfoListDetailA: B$ "SetupDiGetDeviceInfoListDetailA", 0]
[Sz_Win32ApiFcn_SetupDiGetDeviceInstallParamsA: B$ "SetupDiGetDeviceInstallParamsA", 0]
[Sz_Win32ApiFcn_SetupDiGetDeviceInstanceIdA: B$ "SetupDiGetDeviceInstanceIdA", 0]
[Sz_Win32ApiFcn_SetupDiGetDeviceInterfaceAlias: B$ "SetupDiGetDeviceInterfaceAlias", 0]
[Sz_Win32ApiFcn_SetupDiGetDeviceInterfaceDetailA: B$ "SetupDiGetDeviceInterfaceDetailA", 0]
[Sz_Win32ApiFcn_SetupDiGetDeviceRegistryPropertyA: B$ "SetupDiGetDeviceRegistryPropertyA", 0]
[Sz_Win32ApiFcn_SetupDiGetDriverInfoDetailA: B$ "SetupDiGetDriverInfoDetailA", 0]
[Sz_Win32ApiFcn_SetupDiGetDriverInstallParamsA: B$ "SetupDiGetDriverInstallParamsA", 0]
[Sz_Win32ApiFcn_SetupDiGetHwProfileFriendlyNameA: B$ "SetupDiGetHwProfileFriendlyNameA", 0]
[Sz_Win32ApiFcn_SetupDiGetHwProfileFriendlyNameExA: B$ "SetupDiGetHwProfileFriendlyNameExA", 0]
[Sz_Win32ApiFcn_SetupDiGetHwProfileList: B$ "SetupDiGetHwProfileList", 0]
[Sz_Win32ApiFcn_SetupDiGetHwProfileListExA: B$ "SetupDiGetHwProfileListExA", 0]
[Sz_Win32ApiFcn_SetupDiGetINFClassA: B$ "SetupDiGetINFClassA", 0]
[Sz_Win32ApiFcn_SetupDiGetSelectedDevice: B$ "SetupDiGetSelectedDevice", 0]
[Sz_Win32ApiFcn_SetupDiGetSelectedDriverA: B$ "SetupDiGetSelectedDriverA", 0]
[Sz_Win32ApiFcn_SetupDiGetWizardPage: B$ "SetupDiGetWizardPage", 0]
[Sz_Win32ApiFcn_SetupDiInstallClassA: B$ "SetupDiInstallClassA", 0]
[Sz_Win32ApiFcn_SetupDiInstallClassExA: B$ "SetupDiInstallClassExA", 0]
[Sz_Win32ApiFcn_SetupDiInstallDevice: B$ "SetupDiInstallDevice", 0]
[Sz_Win32ApiFcn_SetupDiInstallDeviceInterfaces: B$ "SetupDiInstallDeviceInterfaces", 0]
[Sz_Win32ApiFcn_SetupDiInstallDriverFiles: B$ "SetupDiInstallDriverFiles", 0]
[Sz_Win32ApiFcn_SetupDiLoadClassIcon: B$ "SetupDiLoadClassIcon", 0]
[Sz_Win32ApiFcn_SetupDiMoveDuplicateDevice: B$ "SetupDiMoveDuplicateDevice", 0]
[Sz_Win32ApiFcn_SetupDiOpenClassRegKey: B$ "SetupDiOpenClassRegKey", 0]
[Sz_Win32ApiFcn_SetupDiOpenClassRegKeyExA: B$ "SetupDiOpenClassRegKeyExA", 0]
[Sz_Win32ApiFcn_SetupDiOpenDeviceInfoA: B$ "SetupDiOpenDeviceInfoA", 0]
[Sz_Win32ApiFcn_SetupDiOpenDeviceInterfaceA: B$ "SetupDiOpenDeviceInterfaceA", 0]
[Sz_Win32ApiFcn_SetupDiOpenDeviceInterfaceRegKey: B$ "SetupDiOpenDeviceInterfaceRegKey", 0]
[Sz_Win32ApiFcn_SetupDiOpenDevRegKey: B$ "SetupDiOpenDevRegKey", 0]
[Sz_Win32ApiFcn_SetupDiRegisterCoDeviceInstallers: B$ "SetupDiRegisterCoDeviceInstallers", 0]
[Sz_Win32ApiFcn_SetupDiRegisterDeviceInfo: B$ "SetupDiRegisterDeviceInfo", 0]
[Sz_Win32ApiFcn_SetupDiRemoveDevice: B$ "SetupDiRemoveDevice", 0]
[Sz_Win32ApiFcn_SetupDiRemoveDeviceInterface: B$ "SetupDiRemoveDeviceInterface", 0]
[Sz_Win32ApiFcn_SetupDiSelectBestCompatDrv: B$ "SetupDiSelectBestCompatDrv", 0]
[Sz_Win32ApiFcn_SetupDiSelectDevice: B$ "SetupDiSelectDevice", 0]
[Sz_Win32ApiFcn_SetupDiSelectOEMDrv: B$ "SetupDiSelectOEMDrv", 0]
[Sz_Win32ApiFcn_SetupDiSetClassInstallParamsA: B$ "SetupDiSetClassInstallParamsA", 0]
[Sz_Win32ApiFcn_SetupDiSetDeviceInstallParamsA: B$ "SetupDiSetDeviceInstallParamsA", 0]
[Sz_Win32ApiFcn_SetupDiSetDeviceRegistryPropertyA: B$ "SetupDiSetDeviceRegistryPropertyA", 0]
[Sz_Win32ApiFcn_SetupDiSetDriverInstallParamsA: B$ "SetupDiSetDriverInstallParamsA", 0]
[Sz_Win32ApiFcn_SetupDiSetSelectedDevice: B$ "SetupDiSetSelectedDevice", 0]
[Sz_Win32ApiFcn_SetupDiSetSelectedDriverA: B$ "SetupDiSetSelectedDriverA", 0]
[Sz_Win32ApiFcn_SetupDiUnremoveDevice: B$ "SetupDiUnremoveDevice", 0]
[Sz_Win32ApiFcn_SetupDuplicateDiskSpaceListA: B$ "SetupDuplicateDiskSpaceListA", 0]
[Sz_Win32ApiFcn_SetupFileInfo: B$ "SetupFileInfo", 0]
[Sz_Win32ApiFcn_SetupFindFirstLineA: B$ "SetupFindFirstLineA", 0]
[Sz_Win32ApiFcn_SetupFindNextLine: B$ "SetupFindNextLine", 0]
[Sz_Win32ApiFcn_SetupFindNextMatchLineA: B$ "SetupFindNextMatchLineA", 0]
[Sz_Win32ApiFcn_SetupFreeSourceListA: B$ "SetupFreeSourceListA", 0]
[Sz_Win32ApiFcn_SetupGetBinaryField: B$ "SetupGetBinaryField", 0]
[Sz_Win32ApiFcn_SetupGetFieldCount: B$ "SetupGetFieldCount", 0]
[Sz_Win32ApiFcn_SetupGetFileCompressionInfoA: B$ "SetupGetFileCompressionInfoA", 0]
[Sz_Win32ApiFcn_SetupGetInfFileListA: B$ "SetupGetInfFileListA", 0]
[Sz_Win32ApiFcn_SetupGetInfInformationA: B$ "SetupGetInfInformationA", 0]
[Sz_Win32ApiFcn_SetupGetInfSections: B$ "SetupGetInfSections", 0]
[Sz_Win32ApiFcn_SetupGetIntField: B$ "SetupGetIntField", 0]
[Sz_Win32ApiFcn_SetupGetLineByIndexA: B$ "SetupGetLineByIndexA", 0]
[Sz_Win32ApiFcn_SetupGetLineCountA: B$ "SetupGetLineCountA", 0]
[Sz_Win32ApiFcn_SetupGetLineTextA: B$ "SetupGetLineTextA", 0]
[Sz_Win32ApiFcn_SetupGetMultiSzFieldA: B$ "SetupGetMultiSzFieldA", 0]
[Sz_Win32ApiFcn_SetupGetSourceFileLocationA: B$ "SetupGetSourceFileLocationA", 0]
[Sz_Win32ApiFcn_SetupGetSourceFileSizeA: B$ "SetupGetSourceFileSizeA", 0]
[Sz_Win32ApiFcn_SetupGetSourceInfoA: B$ "SetupGetSourceInfoA", 0]
[Sz_Win32ApiFcn_SetupGetStringFieldA: B$ "SetupGetStringFieldA", 0]
[Sz_Win32ApiFcn_SetupGetTargetPathA: B$ "SetupGetTargetPathA", 0]
[Sz_Win32ApiFcn_SetupInitDefaultQueueCallback: B$ "SetupInitDefaultQueueCallback", 0]
[Sz_Win32ApiFcn_SetupInitDefaultQueueCallbackEx: B$ "SetupInitDefaultQueueCallbackEx", 0]
[Sz_Win32ApiFcn_SetupInitializeFileLogA: B$ "SetupInitializeFileLogA", 0]
[Sz_Win32ApiFcn_SetupInstallFileA: B$ "SetupInstallFileA", 0]
[Sz_Win32ApiFcn_SetupInstallFileExA: B$ "SetupInstallFileExA", 0]
[Sz_Win32ApiFcn_SetupInstallFilesFromInfSectionA: B$ "SetupInstallFilesFromInfSectionA", 0]
[Sz_Win32ApiFcn_SetupInstallFromInfSectionA: B$ "SetupInstallFromInfSectionA", 0]
[Sz_Win32ApiFcn_SetupInstallServicesFromInfSectionA: B$ "SetupInstallServicesFromInfSectionA", 0]
[Sz_Win32ApiFcn_SetupInstallServicesFromInfSectionExA: B$ "SetupInstallServicesFromInfSectionExA", 0]
[Sz_Win32ApiFcn_SetupIterateCabinetA: B$ "SetupIterateCabinetA", 0]
[Sz_Win32ApiFcn_SetupLogErrorA: B$ "SetupLogErrorA", 0]
[Sz_Win32ApiFcn_SetupLogFileA: B$ "SetupLogFileA", 0]
[Sz_Win32ApiFcn_SetupOpenAppendInfFileA: B$ "SetupOpenAppendInfFileA", 0]
[Sz_Win32ApiFcn_SetupOpenFileQueue: B$ "SetupOpenFileQueue", 0]
[Sz_Win32ApiFcn_SetupOpenInfFileA: B$ "SetupOpenInfFileA", 0]
[Sz_Win32ApiFcn_SetupOpenLog: B$ "SetupOpenLog", 0]
[Sz_Win32ApiFcn_SetupOpenMasterInf: B$ "SetupOpenMasterInf", 0]
[Sz_Win32ApiFcn_SetupPromptForDiskA: B$ "SetupPromptForDiskA", 0]
[Sz_Win32ApiFcn_SetupPromptReboot: B$ "SetupPromptReboot", 0]
[Sz_Win32ApiFcn_SetupQueryDrivesInDiskSpaceListA: B$ "SetupQueryDrivesInDiskSpaceListA", 0]
[Sz_Win32ApiFcn_SetupQueryFileLogA: B$ "SetupQueryFileLogA", 0]
[Sz_Win32ApiFcn_SetupQueryInfFileInformationA: B$ "SetupQueryInfFileInformationA", 0]
[Sz_Win32ApiFcn_SetupQueryInfVersionInformationA: B$ "SetupQueryInfVersionInformationA", 0]
[Sz_Win32ApiFcn_SetupQuerySourceListA: B$ "SetupQuerySourceListA", 0]
[Sz_Win32ApiFcn_SetupQuerySpaceRequiredOnDriveA: B$ "SetupQuerySpaceRequiredOnDriveA", 0]
[Sz_Win32ApiFcn_SetupQueueCopyA: B$ "SetupQueueCopyA", 0]
[Sz_Win32ApiFcn_SetupQueueCopySectionA: B$ "SetupQueueCopySectionA", 0]
[Sz_Win32ApiFcn_SetupQueueDefaultCopyA: B$ "SetupQueueDefaultCopyA", 0]
[Sz_Win32ApiFcn_SetupQueueDeleteA: B$ "SetupQueueDeleteA", 0]
[Sz_Win32ApiFcn_SetupQueueDeleteSectionA: B$ "SetupQueueDeleteSectionA", 0]
[Sz_Win32ApiFcn_SetupQueueRenameA: B$ "SetupQueueRenameA", 0]
[Sz_Win32ApiFcn_SetupQueueRenameSectionA: B$ "SetupQueueRenameSectionA", 0]
[Sz_Win32ApiFcn_SetupRemoveFileLogEntryA: B$ "SetupRemoveFileLogEntryA", 0]
[Sz_Win32ApiFcn_SetupRemoveFromDiskSpaceListA: B$ "SetupRemoveFromDiskSpaceListA", 0]
[Sz_Win32ApiFcn_SetupRemoveFromSourceListA: B$ "SetupRemoveFromSourceListA", 0]
[Sz_Win32ApiFcn_SetupRemoveInstallSectionFromDiskSpaceListA: B$ "SetupRemoveInstallSectionFromDiskSpaceListA", 0]
[Sz_Win32ApiFcn_SetupRemoveSectionFromDiskSpaceListA: B$ "SetupRemoveSectionFromDiskSpaceListA", 0]
[Sz_Win32ApiFcn_SetupRenameErrorA: B$ "SetupRenameErrorA", 0]
[Sz_Win32ApiFcn_SetupScanFileQueueA: B$ "SetupScanFileQueueA", 0]
[Sz_Win32ApiFcn_SetupSetDirectoryIdA: B$ "SetupSetDirectoryIdA", 0]
[Sz_Win32ApiFcn_SetupSetDirectoryIdExA: B$ "SetupSetDirectoryIdExA", 0]
[Sz_Win32ApiFcn_SetupSetPlatformPathOverrideA: B$ "SetupSetPlatformPathOverrideA", 0]
[Sz_Win32ApiFcn_SetupSetSourceListA: B$ "SetupSetSourceListA", 0]
[Sz_Win32ApiFcn_SetupTermDefaultQueueCallback: B$ "SetupTermDefaultQueueCallback", 0]
[Sz_Win32ApiFcn_SetupTerminateFileLog: B$ "SetupTerminateFileLog", 0]
[Sz_Win32ApiFcn_SetUrlCacheConfigInfoA: B$ "SetUrlCacheConfigInfoA", 0]
[Sz_Win32ApiFcn_SetUrlCacheEntryGroup: B$ "SetUrlCacheEntryGroup", 0]
[Sz_Win32ApiFcn_SetUrlCacheEntryInfoA: B$ "SetUrlCacheEntryInfoA", 0]
[Sz_Win32ApiFcn_SetUrlCacheHeaderData: B$ "SetUrlCacheHeaderData", 0]
[Sz_Win32ApiFcn_SetUserObjectInformationA: B$ "SetUserObjectInformationA", 0]
[Sz_Win32ApiFcn_SetUserObjectSecurity: B$ "SetUserObjectSecurity", 0]
[Sz_Win32ApiFcn_SetVDMCurrentDirectories: B$ "SetVDMCurrentDirectories", 0]
[Sz_Win32ApiFcn_SetViewportExtEx: B$ "SetViewportExtEx", 0]
[Sz_Win32ApiFcn_SetViewportOrgEx: B$ "SetViewportOrgEx", 0]
[Sz_Win32ApiFcn_SetVolumeLabelA: B$ "SetVolumeLabelA", 0]
[Sz_Win32ApiFcn_SetWaitableTimer: B$ "SetWaitableTimer", 0]
[Sz_Win32ApiFcn_SetWindowContextHelpId: B$ "SetWindowContextHelpId", 0]
[Sz_Win32ApiFcn_SetWindowExtEx: B$ "SetWindowExtEx", 0]
[Sz_Win32ApiFcn_SetWindowLongA: B$ "SetWindowLongA", 0]
[Sz_Win32ApiFcn_SetWindowOrgEx: B$ "SetWindowOrgEx", 0]
[Sz_Win32ApiFcn_SetWindowPlacement: B$ "SetWindowPlacement", 0]
[Sz_Win32ApiFcn_SetWindowPos: B$ "SetWindowPos", 0]
[Sz_Win32ApiFcn_SetWindowRgn: B$ "SetWindowRgn", 0]
[Sz_Win32ApiFcn_SetWindowsHookA: B$ "SetWindowsHookA", 0]
[Sz_Win32ApiFcn_SetWindowsHookExA: B$ "SetWindowsHookExA", 0]
[Sz_Win32ApiFcn_SetWindowTextA: B$ "SetWindowTextA", 0]
[Sz_Win32ApiFcn_SetWindowWord: B$ "SetWindowWord", 0]
[Sz_Win32ApiFcn_SetWinEventHook: B$ "SetWinEventHook", 0]
[Sz_Win32ApiFcn_SetWinMetaFileBits: B$ "SetWinMetaFileBits", 0]
[Sz_Win32ApiFcn_SetWordlistCoercionHRC: B$ "SetWordlistCoercionHRC", 0]
[Sz_Win32ApiFcn_SetWordlistHRC: B$ "SetWordlistHRC", 0]
[Sz_Win32ApiFcn_SetWorldTransform: B$ "SetWorldTransform", 0]
[Sz_Win32ApiFcn_SHAddToRecentDocs: B$ "SHAddToRecentDocs", 0]
[Sz_Win32ApiFcn_SHAppBarMessage: B$ "SHAppBarMessage", 0]
[Sz_Win32ApiFcn_SHBrowseForFolderA: B$ "SHBrowseForFolderA", 0]
[Sz_Win32ApiFcn_SHChangeNotify: B$ "SHChangeNotify", 0]
[Sz_Win32ApiFcn_SHCreateShellPalette: B$ "SHCreateShellPalette", 0]
[Sz_Win32ApiFcn_SHDeleteEmptyKeyA: B$ "SHDeleteEmptyKeyA", 0]
[Sz_Win32ApiFcn_SHDeleteKeyA: B$ "SHDeleteKeyA", 0]
[Sz_Win32ApiFcn_SHDeleteOrphanKeyA: B$ "SHDeleteOrphanKeyA", 0]
[Sz_Win32ApiFcn_SHDeleteValueA: B$ "SHDeleteValueA", 0]
[Sz_Win32ApiFcn_SheChangeDirA: B$ "SheChangeDirA", 0]
[Sz_Win32ApiFcn_SheChangeDirExA: B$ "SheChangeDirExA", 0]
[Sz_Win32ApiFcn_SheFullPathA: B$ "SheFullPathA", 0]
[Sz_Win32ApiFcn_SheGetCurDrive: B$ "SheGetCurDrive", 0]
[Sz_Win32ApiFcn_SheGetDirA: B$ "SheGetDirA", 0]
[Sz_Win32ApiFcn_Shell_NotifyIconA: B$ "Shell_NotifyIconA", 0]
[Sz_Win32ApiFcn_ShellAboutA: B$ "ShellAboutA", 0]
[Sz_Win32ApiFcn_ShellExecuteA: B$ "ShellExecuteA", 0]
[Sz_Win32ApiFcn_ShellExecuteExA: B$ "ShellExecuteExA", 0]
[Sz_Win32ApiFcn_ShellHookProc: B$ "ShellHookProc", 0]
[Sz_Win32ApiFcn_SHEmptyRecycleBinA: B$ "SHEmptyRecycleBinA", 0]
[Sz_Win32ApiFcn_SHEnumKeyExA: B$ "SHEnumKeyExA", 0]
[Sz_Win32ApiFcn_SHEnumValueA: B$ "SHEnumValueA", 0]
[Sz_Win32ApiFcn_SheRemoveQuotesA: B$ "SheRemoveQuotesA", 0]
[Sz_Win32ApiFcn_SheSetCurDrive: B$ "SheSetCurDrive", 0]
[Sz_Win32ApiFcn_SheShortenPathA: B$ "SheShortenPathA", 0]
[Sz_Win32ApiFcn_SHFileOperationA: B$ "SHFileOperationA", 0]
[Sz_Win32ApiFcn_SHFormatDrive: B$ "SHFormatDrive", 0]
[Sz_Win32ApiFcn_SHFreeNameMappings: B$ "SHFreeNameMappings", 0]
[Sz_Win32ApiFcn_SHGetDataFromIDListA: B$ "SHGetDataFromIDListA", 0]
[Sz_Win32ApiFcn_SHGetDesktopFolder: B$ "SHGetDesktopFolder", 0]
[Sz_Win32ApiFcn_SHGetDiskFreeSpaceA: B$ "SHGetDiskFreeSpaceA", 0]
[Sz_Win32ApiFcn_SHGetFileInfoA: B$ "SHGetFileInfoA", 0]
[Sz_Win32ApiFcn_SHGetInstanceExplorer: B$ "SHGetInstanceExplorer", 0]
[Sz_Win32ApiFcn_SHGetInverseCMAP: B$ "SHGetInverseCMAP", 0]
[Sz_Win32ApiFcn_SHGetMalloc: B$ "SHGetMalloc", 0]
[Sz_Win32ApiFcn_SHGetNewLinkInfo: B$ "SHGetNewLinkInfo", 0]
[Sz_Win32ApiFcn_SHGetPathFromIDListA: B$ "SHGetPathFromIDListA", 0]
[Sz_Win32ApiFcn_SHGetSettings: B$ "SHGetSettings", 0]
[Sz_Win32ApiFcn_SHGetSpecialFolderLocation: B$ "SHGetSpecialFolderLocation", 0]
[Sz_Win32ApiFcn_SHGetSpecialFolderPathA: B$ "SHGetSpecialFolderPathA", 0]
[Sz_Win32ApiFcn_SHGetValueA: B$ "SHGetValueA", 0]
[Sz_Win32ApiFcn_SHInvokePrinterCommandA: B$ "SHInvokePrinterCommandA", 0]
[Sz_Win32ApiFcn_SHIsLowMemoryMachine: B$ "SHIsLowMemoryMachine", 0]
[Sz_Win32ApiFcn_SHLoadInProc: B$ "SHLoadInProc", 0]
[Sz_Win32ApiFcn_SHOpenRegStreamA: B$ "SHOpenRegStreamA", 0]
[Sz_Win32ApiFcn_short_array_from_ndr: B$ "short_array_from_ndr", 0]
[Sz_Win32ApiFcn_short_from_ndr: B$ "short_from_ndr", 0]
[Sz_Win32ApiFcn_short_from_ndr_temp: B$ "short_from_ndr_temp", 0]
[Sz_Win32ApiFcn_ShouldDeviceBeExcluded: B$ "ShouldDeviceBeExcluded", 0]
[Sz_Win32ApiFcn_ShowCaret: B$ "ShowCaret", 0]
[Sz_Win32ApiFcn_ShowClientAuthCerts: B$ "ShowClientAuthCerts", 0]
[Sz_Win32ApiFcn_ShowConsoleCursor: B$ "ShowConsoleCursor", 0]
[Sz_Win32ApiFcn_ShowCursor: B$ "ShowCursor", 0]
[Sz_Win32ApiFcn_ShowHideMenuCtl: B$ "ShowHideMenuCtl", 0]
[Sz_Win32ApiFcn_ShowOwnedPopups: B$ "ShowOwnedPopups", 0]
[Sz_Win32ApiFcn_ShowScrollBar: B$ "ShowScrollBar", 0]
[Sz_Win32ApiFcn_ShowSecurityInfo: B$ "ShowSecurityInfo", 0]
[Sz_Win32ApiFcn_ShowWindow: B$ "ShowWindow", 0]
[Sz_Win32ApiFcn_ShowWindowAsync: B$ "ShowWindowAsync", 0]
[Sz_Win32ApiFcn_ShowX509EncodedCertificate: B$ "ShowX509EncodedCertificate", 0]
[Sz_Win32ApiFcn_SHQueryInfoKeyA: B$ "SHQueryInfoKeyA", 0]
[Sz_Win32ApiFcn_SHQueryRecycleBinA: B$ "SHQueryRecycleBinA", 0]
[Sz_Win32ApiFcn_SHQueryValueExA: B$ "SHQueryValueExA", 0]
[Sz_Win32ApiFcn_SHRegCloseUSKey: B$ "SHRegCloseUSKey", 0]
[Sz_Win32ApiFcn_SHRegCreateUSKeyA: B$ "SHRegCreateUSKeyA", 0]
[Sz_Win32ApiFcn_SHRegDeleteEmptyUSKeyA: B$ "SHRegDeleteEmptyUSKeyA", 0]
[Sz_Win32ApiFcn_SHRegDeleteUSValueA: B$ "SHRegDeleteUSValueA", 0]
[Sz_Win32ApiFcn_SHRegEnumUSKeyA: B$ "SHRegEnumUSKeyA", 0]
[Sz_Win32ApiFcn_SHRegEnumUSValueA: B$ "SHRegEnumUSValueA", 0]
[Sz_Win32ApiFcn_SHRegGetBoolUSValueA: B$ "SHRegGetBoolUSValueA", 0]
[Sz_Win32ApiFcn_SHRegGetUSValueA: B$ "SHRegGetUSValueA", 0]
[Sz_Win32ApiFcn_SHRegOpenUSKeyA: B$ "SHRegOpenUSKeyA", 0]
[Sz_Win32ApiFcn_SHRegQueryInfoUSKeyA: B$ "SHRegQueryInfoUSKeyA", 0]
[Sz_Win32ApiFcn_SHRegQueryUSValueA: B$ "SHRegQueryUSValueA", 0]
[Sz_Win32ApiFcn_SHRegSetUSValueA: B$ "SHRegSetUSValueA", 0]
[Sz_Win32ApiFcn_SHRegWriteUSValueA: B$ "SHRegWriteUSValueA", 0]
[Sz_Win32ApiFcn_SHSetValueA: B$ "SHSetValueA", 0]
[Sz_Win32ApiFcn_SHUpdateRecycleBinIcon: B$ "SHUpdateRecycleBinIcon", 0]
[Sz_Win32ApiFcn_shutdown: B$ "shutdown", 0]
[Sz_Win32ApiFcn_SignalObjectAndWait: B$ "SignalObjectAndWait", 0]
[Sz_Win32ApiFcn_SizeofResource: B$ "SizeofResource", 0]
[Sz_Win32ApiFcn_Sleep: B$ "Sleep", 0]
[Sz_Win32ApiFcn_SleepEx: B$ "SleepEx", 0]
[Sz_Win32ApiFcn_SNB_UserFree: B$ "SNB_UserFree", 0]
[Sz_Win32ApiFcn_SNB_UserMarshal: B$ "SNB_UserMarshal", 0]
[Sz_Win32ApiFcn_SNB_UserSize: B$ "SNB_UserSize", 0]
[Sz_Win32ApiFcn_SNB_UserUnmarshal: B$ "SNB_UserUnmarshal", 0]
[Sz_Win32ApiFcn_sndPlaySoundA: B$ "sndPlaySoundA", 0]
[Sz_Win32ApiFcn_SnmpCleanup: B$ "SnmpCleanup", 0]
[Sz_Win32ApiFcn_SnmpClose: B$ "SnmpClose", 0]
[Sz_Win32ApiFcn_SnmpContextToStr: B$ "SnmpContextToStr", 0]
[Sz_Win32ApiFcn_SnmpCountVbl: B$ "SnmpCountVbl", 0]
[Sz_Win32ApiFcn_SnmpCreatePdu: B$ "SnmpCreatePdu", 0]
[Sz_Win32ApiFcn_SnmpCreateSession: B$ "SnmpCreateSession", 0]
[Sz_Win32ApiFcn_SnmpCreateVbl: B$ "SnmpCreateVbl", 0]
[Sz_Win32ApiFcn_SnmpDecodeMsg: B$ "SnmpDecodeMsg", 0]
[Sz_Win32ApiFcn_SnmpDeleteVb: B$ "SnmpDeleteVb", 0]
[Sz_Win32ApiFcn_SnmpDuplicatePdu: B$ "SnmpDuplicatePdu", 0]
[Sz_Win32ApiFcn_SnmpDuplicateVbl: B$ "SnmpDuplicateVbl", 0]
[Sz_Win32ApiFcn_SnmpEncodeMsg: B$ "SnmpEncodeMsg", 0]
[Sz_Win32ApiFcn_SnmpEntityToStr: B$ "SnmpEntityToStr", 0]
[Sz_Win32ApiFcn_SnmpFreeContext: B$ "SnmpFreeContext", 0]
[Sz_Win32ApiFcn_SnmpFreeDescriptor: B$ "SnmpFreeDescriptor", 0]
[Sz_Win32ApiFcn_SnmpFreeEntity: B$ "SnmpFreeEntity", 0]
[Sz_Win32ApiFcn_SnmpFreePdu: B$ "SnmpFreePdu", 0]
[Sz_Win32ApiFcn_SnmpFreeVbl: B$ "SnmpFreeVbl", 0]
[Sz_Win32ApiFcn_SnmpGetLastError: B$ "SnmpGetLastError", 0]
[Sz_Win32ApiFcn_SnmpGetPduData: B$ "SnmpGetPduData", 0]
[Sz_Win32ApiFcn_SnmpGetRetransmitMode: B$ "SnmpGetRetransmitMode", 0]
[Sz_Win32ApiFcn_SnmpGetRetry: B$ "SnmpGetRetry", 0]
[Sz_Win32ApiFcn_SnmpGetTimeout: B$ "SnmpGetTimeout", 0]
[Sz_Win32ApiFcn_SnmpGetTranslateMode: B$ "SnmpGetTranslateMode", 0]
[Sz_Win32ApiFcn_SnmpGetVb: B$ "SnmpGetVb", 0]
[Sz_Win32ApiFcn_SnmpListen: B$ "SnmpListen", 0]
[Sz_Win32ApiFcn_SnmpMgrClose: B$ "SnmpMgrClose", 0]
[Sz_Win32ApiFcn_SnmpMgrGetTrap: B$ "SnmpMgrGetTrap", 0]
[Sz_Win32ApiFcn_SnmpMgrGetTrapEx: B$ "SnmpMgrGetTrapEx", 0]
[Sz_Win32ApiFcn_SnmpMgrMIB2Disk: B$ "SnmpMgrMIB2Disk", 0]
[Sz_Win32ApiFcn_SnmpMgrOidToStr: B$ "SnmpMgrOidToStr", 0]
[Sz_Win32ApiFcn_SnmpMgrOpen: B$ "SnmpMgrOpen", 0]
[Sz_Win32ApiFcn_SnmpMgrRequest: B$ "SnmpMgrRequest", 0]
[Sz_Win32ApiFcn_SnmpMgrStrToOid: B$ "SnmpMgrStrToOid", 0]
[Sz_Win32ApiFcn_SnmpMgrTrapListen: B$ "SnmpMgrTrapListen", 0]
[Sz_Win32ApiFcn_SnmpOidCompare: B$ "SnmpOidCompare", 0]
[Sz_Win32ApiFcn_SnmpOidCopy: B$ "SnmpOidCopy", 0]
[Sz_Win32ApiFcn_SnmpOidToStr: B$ "SnmpOidToStr", 0]
[Sz_Win32ApiFcn_SnmpOpen: B$ "SnmpOpen", 0]
[Sz_Win32ApiFcn_SnmpRecvMsg: B$ "SnmpRecvMsg", 0]
[Sz_Win32ApiFcn_SnmpRegister: B$ "SnmpRegister", 0]
[Sz_Win32ApiFcn_SnmpSendMsg: B$ "SnmpSendMsg", 0]
[Sz_Win32ApiFcn_SnmpSetPduData: B$ "SnmpSetPduData", 0]
[Sz_Win32ApiFcn_SnmpSetPort: B$ "SnmpSetPort", 0]
[Sz_Win32ApiFcn_SnmpSetRetransmitMode: B$ "SnmpSetRetransmitMode", 0]
[Sz_Win32ApiFcn_SnmpSetRetry: B$ "SnmpSetRetry", 0]
[Sz_Win32ApiFcn_SnmpSetTimeout: B$ "SnmpSetTimeout", 0]
[Sz_Win32ApiFcn_SnmpSetTranslateMode: B$ "SnmpSetTranslateMode", 0]
[Sz_Win32ApiFcn_SnmpSetVb: B$ "SnmpSetVb", 0]
[Sz_Win32ApiFcn_SnmpStartup: B$ "SnmpStartup", 0]
[Sz_Win32ApiFcn_SnmpStrToContext: B$ "SnmpStrToContext", 0]
[Sz_Win32ApiFcn_SnmpStrToEntity: B$ "SnmpStrToEntity", 0]
[Sz_Win32ApiFcn_SnmpStrToOid: B$ "SnmpStrToOid", 0]
[Sz_Win32ApiFcn_SnmpSvcAddrIsIpx: B$ "SnmpSvcAddrIsIpx", 0]
[Sz_Win32ApiFcn_SnmpSvcAddrToSocket: B$ "SnmpSvcAddrToSocket", 0]
[Sz_Win32ApiFcn_SnmpSvcGetEnterpriseOID: B$ "SnmpSvcGetEnterpriseOID", 0]
[Sz_Win32ApiFcn_SnmpSvcGetUptime: B$ "SnmpSvcGetUptime", 0]
[Sz_Win32ApiFcn_SnmpSvcInitUptime: B$ "SnmpSvcInitUptime", 0]
[Sz_Win32ApiFcn_SnmpSvcSetLogLevel: B$ "SnmpSvcSetLogLevel", 0]
[Sz_Win32ApiFcn_SnmpSvcSetLogType: B$ "SnmpSvcSetLogType", 0]
[Sz_Win32ApiFcn_SnmpUtilAsnAnyCpy: B$ "SnmpUtilAsnAnyCpy", 0]
[Sz_Win32ApiFcn_SnmpUtilAsnAnyFree: B$ "SnmpUtilAsnAnyFree", 0]
[Sz_Win32ApiFcn_SnmpUtilIdsToA: B$ "SnmpUtilIdsToA", 0]
[Sz_Win32ApiFcn_SnmpUtilMemAlloc: B$ "SnmpUtilMemAlloc", 0]
[Sz_Win32ApiFcn_SnmpUtilMemFree: B$ "SnmpUtilMemFree", 0]
[Sz_Win32ApiFcn_SnmpUtilMemReAlloc: B$ "SnmpUtilMemReAlloc", 0]
[Sz_Win32ApiFcn_SnmpUtilOctetsCmp: B$ "SnmpUtilOctetsCmp", 0]
[Sz_Win32ApiFcn_SnmpUtilOctetsCpy: B$ "SnmpUtilOctetsCpy", 0]
[Sz_Win32ApiFcn_SnmpUtilOctetsFree: B$ "SnmpUtilOctetsFree", 0]
[Sz_Win32ApiFcn_SnmpUtilOctetsNCmp: B$ "SnmpUtilOctetsNCmp", 0]
[Sz_Win32ApiFcn_SnmpUtilOidAppend: B$ "SnmpUtilOidAppend", 0]
[Sz_Win32ApiFcn_SnmpUtilOidCmp: B$ "SnmpUtilOidCmp", 0]
[Sz_Win32ApiFcn_SnmpUtilOidCpy: B$ "SnmpUtilOidCpy", 0]
[Sz_Win32ApiFcn_SnmpUtilOidFree: B$ "SnmpUtilOidFree", 0]
[Sz_Win32ApiFcn_SnmpUtilOidNCmp: B$ "SnmpUtilOidNCmp", 0]
[Sz_Win32ApiFcn_SnmpUtilOidToA: B$ "SnmpUtilOidToA", 0]
[Sz_Win32ApiFcn_SnmpUtilPrintAsnAny: B$ "SnmpUtilPrintAsnAny", 0]
[Sz_Win32ApiFcn_SnmpUtilPrintOid: B$ "SnmpUtilPrintOid", 0]
[Sz_Win32ApiFcn_SnmpUtilVarBindCpy: B$ "SnmpUtilVarBindCpy", 0]
[Sz_Win32ApiFcn_SnmpUtilVarBindFree: B$ "SnmpUtilVarBindFree", 0]
[Sz_Win32ApiFcn_SnmpUtilVarBindListCpy: B$ "SnmpUtilVarBindListCpy", 0]
[Sz_Win32ApiFcn_SnmpUtilVarBindListFree: B$ "SnmpUtilVarBindListFree", 0]
[Sz_Win32ApiFcn_socket: B$ "socket", 0]
[Sz_Win32ApiFcn_solidTeapot: B$ "solidTeapot", 0]
[Sz_Win32ApiFcn_SplitSymbols: B$ "SplitSymbols", 0]
[Sz_Win32ApiFcn_SpoolerCopyFileEvent: B$ "SpoolerCopyFileEvent", 0]
[Sz_Win32ApiFcn_SpoolerInit: B$ "SpoolerInit", 0]
[Sz_Win32ApiFcn_SpoolerPrinterEvent: B$ "SpoolerPrinterEvent", 0]
[Sz_Win32ApiFcn_SQLAllocConnect: B$ "SQLAllocConnect", 0]
[Sz_Win32ApiFcn_SQLAllocEnv: B$ "SQLAllocEnv", 0]
[Sz_Win32ApiFcn_SQLAllocHandle: B$ "SQLAllocHandle", 0]
[Sz_Win32ApiFcn_SQLAllocHandleStd: B$ "SQLAllocHandleStd", 0]
[Sz_Win32ApiFcn_SQLAllocStmt: B$ "SQLAllocStmt", 0]
[Sz_Win32ApiFcn_SQLBindCol: B$ "SQLBindCol", 0]
[Sz_Win32ApiFcn_SQLBindParam: B$ "SQLBindParam", 0]
[Sz_Win32ApiFcn_SQLBindParameter: B$ "SQLBindParameter", 0]
[Sz_Win32ApiFcn_SQLBrowseConnectA: B$ "SQLBrowseConnectA", 0]
[Sz_Win32ApiFcn_SQLBulkOperations: B$ "SQLBulkOperations", 0]
[Sz_Win32ApiFcn_SQLCancel: B$ "SQLCancel", 0]
[Sz_Win32ApiFcn_SQLCloseCursor: B$ "SQLCloseCursor", 0]
[Sz_Win32ApiFcn_SQLColAttributeA: B$ "SQLColAttributeA", 0]
[Sz_Win32ApiFcn_SQLColAttributesA: B$ "SQLColAttributesA", 0]
[Sz_Win32ApiFcn_SQLColumnPrivilegesA: B$ "SQLColumnPrivilegesA", 0]
[Sz_Win32ApiFcn_SQLColumnsA: B$ "SQLColumnsA", 0]
[Sz_Win32ApiFcn_SQLConfigDataSource: B$ "SQLConfigDataSource", 0]
[Sz_Win32ApiFcn_SQLConfigDriver: B$ "SQLConfigDriver", 0]
[Sz_Win32ApiFcn_SQLConnectA: B$ "SQLConnectA", 0]
[Sz_Win32ApiFcn_SQLCopyDesc: B$ "SQLCopyDesc", 0]
[Sz_Win32ApiFcn_SQLCreateDataSource: B$ "SQLCreateDataSource", 0]
[Sz_Win32ApiFcn_SQLDataSourcesA: B$ "SQLDataSourcesA", 0]
[Sz_Win32ApiFcn_SQLDescribeColA: B$ "SQLDescribeColA", 0]
[Sz_Win32ApiFcn_SQLDescribeParam: B$ "SQLDescribeParam", 0]
[Sz_Win32ApiFcn_SQLDisconnect: B$ "SQLDisconnect", 0]
[Sz_Win32ApiFcn_SQLDriverConnectA: B$ "SQLDriverConnectA", 0]
[Sz_Win32ApiFcn_SQLDriversA: B$ "SQLDriversA", 0]
[Sz_Win32ApiFcn_SQLEndTran: B$ "SQLEndTran", 0]
[Sz_Win32ApiFcn_SQLErrorA: B$ "SQLErrorA", 0]
[Sz_Win32ApiFcn_SQLExecDirectA: B$ "SQLExecDirectA", 0]
[Sz_Win32ApiFcn_SQLExecute: B$ "SQLExecute", 0]
[Sz_Win32ApiFcn_SQLExtendedFetch: B$ "SQLExtendedFetch", 0]
[Sz_Win32ApiFcn_SQLFetch: B$ "SQLFetch", 0]
[Sz_Win32ApiFcn_SQLFetchScroll: B$ "SQLFetchScroll", 0]
[Sz_Win32ApiFcn_SQLForeignKeysA: B$ "SQLForeignKeysA", 0]
[Sz_Win32ApiFcn_SQLFreeConnect: B$ "SQLFreeConnect", 0]
[Sz_Win32ApiFcn_SQLFreeEnv: B$ "SQLFreeEnv", 0]
[Sz_Win32ApiFcn_SQLFreeHandle: B$ "SQLFreeHandle", 0]
[Sz_Win32ApiFcn_SQLFreeStmt: B$ "SQLFreeStmt", 0]
[Sz_Win32ApiFcn_SQLGetAvailableDrivers: B$ "SQLGetAvailableDrivers", 0]
[Sz_Win32ApiFcn_SQLGetConfigMode: B$ "SQLGetConfigMode", 0]
[Sz_Win32ApiFcn_SQLGetConnectAttrA: B$ "SQLGetConnectAttrA", 0]
[Sz_Win32ApiFcn_SQLGetConnectOptionA: B$ "SQLGetConnectOptionA", 0]
[Sz_Win32ApiFcn_SQLGetCursorNameA: B$ "SQLGetCursorNameA", 0]
[Sz_Win32ApiFcn_SQLGetData: B$ "SQLGetData", 0]
[Sz_Win32ApiFcn_SQLGetDescFieldA: B$ "SQLGetDescFieldA", 0]
[Sz_Win32ApiFcn_SQLGetDescRecA: B$ "SQLGetDescRecA", 0]
[Sz_Win32ApiFcn_SQLGetDiagFieldA: B$ "SQLGetDiagFieldA", 0]
[Sz_Win32ApiFcn_SQLGetDiagRecA: B$ "SQLGetDiagRecA", 0]
[Sz_Win32ApiFcn_SQLGetEnvAttr: B$ "SQLGetEnvAttr", 0]
[Sz_Win32ApiFcn_SQLGetFunctions: B$ "SQLGetFunctions", 0]
[Sz_Win32ApiFcn_SQLGetInfoA: B$ "SQLGetInfoA", 0]
[Sz_Win32ApiFcn_SQLGetInstalledDrivers: B$ "SQLGetInstalledDrivers", 0]
[Sz_Win32ApiFcn_SQLGetPrivateProfileString: B$ "SQLGetPrivateProfileString", 0]
[Sz_Win32ApiFcn_SQLGetStmtAttrA: B$ "SQLGetStmtAttrA", 0]
[Sz_Win32ApiFcn_SQLGetStmtOption: B$ "SQLGetStmtOption", 0]
[Sz_Win32ApiFcn_SQLGetTranslator: B$ "SQLGetTranslator", 0]
[Sz_Win32ApiFcn_SQLGetTypeInfoA: B$ "SQLGetTypeInfoA", 0]
[Sz_Win32ApiFcn_SQLInstallDriver: B$ "SQLInstallDriver", 0]
[Sz_Win32ApiFcn_SQLInstallDriverEx: B$ "SQLInstallDriverEx", 0]
[Sz_Win32ApiFcn_SQLInstallDriverManager: B$ "SQLInstallDriverManager", 0]
[Sz_Win32ApiFcn_SQLInstallerError: B$ "SQLInstallerError", 0]
[Sz_Win32ApiFcn_SQLInstallODBC: B$ "SQLInstallODBC", 0]
[Sz_Win32ApiFcn_SQLInstallTranslator: B$ "SQLInstallTranslator", 0]
[Sz_Win32ApiFcn_SQLInstallTranslatorEx: B$ "SQLInstallTranslatorEx", 0]
[Sz_Win32ApiFcn_sqlite3_aggregate_context: B$ "sqlite3_aggregate_context", 0]
[Sz_Win32ApiFcn_sqlite3_aggregate_count: B$ "sqlite3_aggregate_count", 0]
[Sz_Win32ApiFcn_sqlite3_bind_blob: B$ "sqlite3_bind_blob", 0]
[Sz_Win32ApiFcn_sqlite3_bind_double: B$ "sqlite3_bind_double", 0]
[Sz_Win32ApiFcn_sqlite3_bind_int: B$ "sqlite3_bind_int", 0]
[Sz_Win32ApiFcn_sqlite3_bind_int64: B$ "sqlite3_bind_int64", 0]
[Sz_Win32ApiFcn_sqlite3_bind_null: B$ "sqlite3_bind_null", 0]
[Sz_Win32ApiFcn_sqlite3_bind_text: B$ "sqlite3_bind_text", 0]
[Sz_Win32ApiFcn_sqlite3_bind_text16: B$ "sqlite3_bind_text16", 0]
[Sz_Win32ApiFcn_sqlite3_busy_handler: B$ "sqlite3_busy_handler", 0]
[Sz_Win32ApiFcn_sqlite3_busy_timeout: B$ "sqlite3_busy_timeout", 0]
[Sz_Win32ApiFcn_sqlite3_close: B$ "sqlite3_close", 0]
[Sz_Win32ApiFcn_sqlite3_column_blob: B$ "sqlite3_column_blob", 0]
[Sz_Win32ApiFcn_sqlite3_column_bytes: B$ "sqlite3_column_bytes", 0]
[Sz_Win32ApiFcn_sqlite3_column_bytes16: B$ "sqlite3_column_bytes16", 0]
[Sz_Win32ApiFcn_sqlite3_column_count: B$ "sqlite3_column_count", 0]
[Sz_Win32ApiFcn_sqlite3_column_decltype: B$ "sqlite3_column_decltype", 0]
[Sz_Win32ApiFcn_sqlite3_column_decltype16: B$ "sqlite3_column_decltype16", 0]
[Sz_Win32ApiFcn_sqlite3_column_double: B$ "sqlite3_column_double", 0]
[Sz_Win32ApiFcn_sqlite3_column_int: B$ "sqlite3_column_int", 0]
[Sz_Win32ApiFcn_sqlite3_column_int64: B$ "sqlite3_column_int64", 0]
[Sz_Win32ApiFcn_sqlite3_column_name: B$ "sqlite3_column_name", 0]
[Sz_Win32ApiFcn_sqlite3_column_name16: B$ "sqlite3_column_name16", 0]
[Sz_Win32ApiFcn_sqlite3_column_text: B$ "sqlite3_column_text", 0]
[Sz_Win32ApiFcn_sqlite3_column_text16: B$ "sqlite3_column_text16", 0]
[Sz_Win32ApiFcn_sqlite3_column_type: B$ "sqlite3_column_type", 0]
[Sz_Win32ApiFcn_sqlite3_complete: B$ "sqlite3_complete", 0]
[Sz_Win32ApiFcn_sqlite3_complete16: B$ "sqlite3_complete16", 0]
[Sz_Win32ApiFcn_sqlite3_create_function: B$ "sqlite3_create_function", 0]
[Sz_Win32ApiFcn_sqlite3_create_function16: B$ "sqlite3_create_function16", 0]
[Sz_Win32ApiFcn_sqlite3_errcode: B$ "sqlite3_errcode", 0]
[Sz_Win32ApiFcn_sqlite3_errmsg: B$ "sqlite3_errmsg", 0]
[Sz_Win32ApiFcn_sqlite3_errmsg16: B$ "sqlite3_errmsg16", 0]
[Sz_Win32ApiFcn_sqlite3_finalize: B$ "sqlite3_finalize", 0]
[Sz_Win32ApiFcn_sqlite3_free: B$ "sqlite3_free", 0]
[Sz_Win32ApiFcn_sqlite3_interrupt: B$ "sqlite3_interrupt", 0]
[Sz_Win32ApiFcn_sqlite3_last_insert_rowid: B$ "sqlite3_last_insert_rowid", 0]
[Sz_Win32ApiFcn_sqlite3_mprintf: B$ "sqlite3_mprintf", 0]
[Sz_Win32ApiFcn_sqlite3_open: B$ "sqlite3_open", 0]
[Sz_Win32ApiFcn_sqlite3_open16: B$ "sqlite3_open16", 0]
[Sz_Win32ApiFcn_sqlite3_prepare: B$ "sqlite3_prepare", 0]
[Sz_Win32ApiFcn_sqlite3_prepare16: B$ "sqlite3_prepare16", 0]
[Sz_Win32ApiFcn_sqlite3_reset: B$ "sqlite3_reset", 0]
[Sz_Win32ApiFcn_sqlite3_result_blob: B$ "sqlite3_result_blob", 0]
[Sz_Win32ApiFcn_sqlite3_result_double: B$ "sqlite3_result_double", 0]
[Sz_Win32ApiFcn_sqlite3_result_error: B$ "sqlite3_result_error", 0]
[Sz_Win32ApiFcn_sqlite3_result_error16: B$ "sqlite3_result_error16", 0]
[Sz_Win32ApiFcn_sqlite3_result_int: B$ "sqlite3_result_int", 0]
[Sz_Win32ApiFcn_sqlite3_result_int64: B$ "sqlite3_result_int64", 0]
[Sz_Win32ApiFcn_sqlite3_result_null: B$ "sqlite3_result_null", 0]
[Sz_Win32ApiFcn_sqlite3_result_text: B$ "sqlite3_result_text", 0]
[Sz_Win32ApiFcn_sqlite3_result_text16: B$ "sqlite3_result_text16", 0]
[Sz_Win32ApiFcn_sqlite3_result_value: B$ "sqlite3_result_value", 0]
[Sz_Win32ApiFcn_sqlite3_set_authorizer: B$ "sqlite3_set_authorizer", 0]
[Sz_Win32ApiFcn_sqlite3_step: B$ "sqlite3_step", 0]
[Sz_Win32ApiFcn_sqlite3_user_data: B$ "sqlite3_user_data", 0]
[Sz_Win32ApiFcn_sqlite3_value_blob: B$ "sqlite3_value_blob", 0]
[Sz_Win32ApiFcn_sqlite3_value_bytes: B$ "sqlite3_value_bytes", 0]
[Sz_Win32ApiFcn_sqlite3_value_bytes16: B$ "sqlite3_value_bytes16", 0]
[Sz_Win32ApiFcn_sqlite3_value_double: B$ "sqlite3_value_double", 0]
[Sz_Win32ApiFcn_sqlite3_value_int: B$ "sqlite3_value_int", 0]
[Sz_Win32ApiFcn_sqlite3_value_int64: B$ "sqlite3_value_int64", 0]
[Sz_Win32ApiFcn_sqlite3_value_text: B$ "sqlite3_value_text", 0]
[Sz_Win32ApiFcn_sqlite3_value_text16: B$ "sqlite3_value_text16", 0]
[Sz_Win32ApiFcn_sqlite3_value_type: B$ "sqlite3_value_type", 0]
[Sz_Win32ApiFcn_sqlite3_vmprintf: B$ "sqlite3_vmprintf", 0]
[Sz_Win32ApiFcn_SQLManageDataSources: B$ "SQLManageDataSources", 0]
[Sz_Win32ApiFcn_SQLMoreResults: B$ "SQLMoreResults", 0]
[Sz_Win32ApiFcn_SQLNativeSqlA: B$ "SQLNativeSqlA", 0]
[Sz_Win32ApiFcn_SQLNumParams: B$ "SQLNumParams", 0]
[Sz_Win32ApiFcn_SQLNumResultCols: B$ "SQLNumResultCols", 0]
[Sz_Win32ApiFcn_SQLParamData: B$ "SQLParamData", 0]
[Sz_Win32ApiFcn_SQLParamOptions: B$ "SQLParamOptions", 0]
[Sz_Win32ApiFcn_SQLPostInstallerError: B$ "SQLPostInstallerError", 0]
[Sz_Win32ApiFcn_SQLPrepareA: B$ "SQLPrepareA", 0]
[Sz_Win32ApiFcn_SQLPrimaryKeysA: B$ "SQLPrimaryKeysA", 0]
[Sz_Win32ApiFcn_SQLProcedureColumnsA: B$ "SQLProcedureColumnsA", 0]
[Sz_Win32ApiFcn_SQLProceduresA: B$ "SQLProceduresA", 0]
[Sz_Win32ApiFcn_SQLPutData: B$ "SQLPutData", 0]
[Sz_Win32ApiFcn_SQLReadFileDSN: B$ "SQLReadFileDSN", 0]
[Sz_Win32ApiFcn_SQLRemoveDefaultDataSource: B$ "SQLRemoveDefaultDataSource", 0]
[Sz_Win32ApiFcn_SQLRemoveDriver: B$ "SQLRemoveDriver", 0]
[Sz_Win32ApiFcn_SQLRemoveDriverManager: B$ "SQLRemoveDriverManager", 0]
[Sz_Win32ApiFcn_SQLRemoveDSNFromIni: B$ "SQLRemoveDSNFromIni", 0]
[Sz_Win32ApiFcn_SQLRemoveTranslator: B$ "SQLRemoveTranslator", 0]
[Sz_Win32ApiFcn_SQLRowCount: B$ "SQLRowCount", 0]
[Sz_Win32ApiFcn_SQLSetConfigMode: B$ "SQLSetConfigMode", 0]
[Sz_Win32ApiFcn_SQLSetConnectAttrA: B$ "SQLSetConnectAttrA", 0]
[Sz_Win32ApiFcn_SQLSetConnectOptionA: B$ "SQLSetConnectOptionA", 0]
[Sz_Win32ApiFcn_SQLSetCursorNameA: B$ "SQLSetCursorNameA", 0]
[Sz_Win32ApiFcn_SQLSetDescFieldA: B$ "SQLSetDescFieldA", 0]
[Sz_Win32ApiFcn_SQLSetDescRec: B$ "SQLSetDescRec", 0]
[Sz_Win32ApiFcn_SQLSetEnvAttr: B$ "SQLSetEnvAttr", 0]
[Sz_Win32ApiFcn_SQLSetParam: B$ "SQLSetParam", 0]
[Sz_Win32ApiFcn_SQLSetPos: B$ "SQLSetPos", 0]
[Sz_Win32ApiFcn_SQLSetScrollOptions: B$ "SQLSetScrollOptions", 0]
[Sz_Win32ApiFcn_SQLSetStmtAttrA: B$ "SQLSetStmtAttrA", 0]
[Sz_Win32ApiFcn_SQLSetStmtOption: B$ "SQLSetStmtOption", 0]
[Sz_Win32ApiFcn_SQLSpecialColumnsA: B$ "SQLSpecialColumnsA", 0]
[Sz_Win32ApiFcn_SQLStatisticsA: B$ "SQLStatisticsA", 0]
[Sz_Win32ApiFcn_SQLTablePrivilegesA: B$ "SQLTablePrivilegesA", 0]
[Sz_Win32ApiFcn_SQLTablesA: B$ "SQLTablesA", 0]
[Sz_Win32ApiFcn_SQLTransact: B$ "SQLTransact", 0]
[Sz_Win32ApiFcn_SQLValidDSN: B$ "SQLValidDSN", 0]
[Sz_Win32ApiFcn_SQLWriteDSNToIni: B$ "SQLWriteDSNToIni", 0]
[Sz_Win32ApiFcn_SQLWriteFileDSN: B$ "SQLWriteFileDSN", 0]
[Sz_Win32ApiFcn_SQLWritePrivateProfileString: B$ "SQLWritePrivateProfileString", 0]
[Sz_Win32ApiFcn_StackWalk: B$ "StackWalk", 0]
[Sz_Win32ApiFcn_StampFileSecurity: B$ "StampFileSecurity", 0]
[Sz_Win32ApiFcn_StartDocA: B$ "StartDocA", 0]
[Sz_Win32ApiFcn_StartDocDlgA: B$ "StartDocDlgA", 0]
[Sz_Win32ApiFcn_StartDocPrinterA: B$ "StartDocPrinterA", 0]
[Sz_Win32ApiFcn_StartInking: B$ "StartInking", 0]
[Sz_Win32ApiFcn_StartPage: B$ "StartPage", 0]
[Sz_Win32ApiFcn_StartPagePrinter: B$ "StartPagePrinter", 0]
[Sz_Win32ApiFcn_StartPenInput: B$ "StartPenInput", 0]
[Sz_Win32ApiFcn_StartServiceA: B$ "StartServiceA", 0]
[Sz_Win32ApiFcn_StartServiceCtrlDispatcherA: B$ "StartServiceCtrlDispatcherA", 0]
[Sz_Win32ApiFcn_StgCreateDocfile: B$ "StgCreateDocfile", 0]
[Sz_Win32ApiFcn_StgCreateDocfileOnILockBytes: B$ "StgCreateDocfileOnILockBytes", 0]
[Sz_Win32ApiFcn_StgCreatePropSetStg: B$ "StgCreatePropSetStg", 0]
[Sz_Win32ApiFcn_StgCreatePropStg: B$ "StgCreatePropStg", 0]
[Sz_Win32ApiFcn_StgCreateStorageEx: B$ "StgCreateStorageEx", 0]
[Sz_Win32ApiFcn_StgGetIFillLockBytesOnFile: B$ "StgGetIFillLockBytesOnFile", 0]
[Sz_Win32ApiFcn_StgGetIFillLockBytesOnILockBytes: B$ "StgGetIFillLockBytesOnILockBytes", 0]
[Sz_Win32ApiFcn_StgIsStorageFile: B$ "StgIsStorageFile", 0]
[Sz_Win32ApiFcn_StgIsStorageILockBytes: B$ "StgIsStorageILockBytes", 0]
[Sz_Win32ApiFcn_STGMEDIUM_UserFree: B$ "STGMEDIUM_UserFree", 0]
[Sz_Win32ApiFcn_STGMEDIUM_UserMarshal: B$ "STGMEDIUM_UserMarshal", 0]
[Sz_Win32ApiFcn_STGMEDIUM_UserSize: B$ "STGMEDIUM_UserSize", 0]
[Sz_Win32ApiFcn_STGMEDIUM_UserUnmarshal: B$ "STGMEDIUM_UserUnmarshal", 0]
[Sz_Win32ApiFcn_StgOpenAsyncDocfileOnIFillLockBytes: B$ "StgOpenAsyncDocfileOnIFillLockBytes", 0]
[Sz_Win32ApiFcn_StgOpenLayoutDocfile: B$ "StgOpenLayoutDocfile", 0]
[Sz_Win32ApiFcn_StgOpenPropStg: B$ "StgOpenPropStg", 0]
[Sz_Win32ApiFcn_StgOpenStorage: B$ "StgOpenStorage", 0]
[Sz_Win32ApiFcn_StgOpenStorageEx: B$ "StgOpenStorageEx", 0]
[Sz_Win32ApiFcn_StgOpenStorageOnILockBytes: B$ "StgOpenStorageOnILockBytes", 0]
[Sz_Win32ApiFcn_StgSetTimes: B$ "StgSetTimes", 0]
[Sz_Win32ApiFcn_StopInking: B$ "StopInking", 0]
[Sz_Win32ApiFcn_StopPenInput: B$ "StopPenInput", 0]
[Sz_Win32ApiFcn_StrChrA: B$ "StrChrA", 0]
[Sz_Win32ApiFcn_StrChrIA: B$ "StrChrIA", 0]
[Sz_Win32ApiFcn_StrCmpNA: B$ "StrCmpNA", 0]
[Sz_Win32ApiFcn_StrCmpNIA: B$ "StrCmpNIA", 0]
[Sz_Win32ApiFcn_StrCpyNA: B$ "StrCpyNA", 0]
[Sz_Win32ApiFcn_StrCSpnA: B$ "StrCSpnA", 0]
[Sz_Win32ApiFcn_StrCSpnIA: B$ "StrCSpnIA", 0]
[Sz_Win32ApiFcn_StrDupA: B$ "StrDupA", 0]
[Sz_Win32ApiFcn_StretchBlt: B$ "StretchBlt", 0]
[Sz_Win32ApiFcn_StretchDIB: B$ "StretchDIB", 0]
[Sz_Win32ApiFcn_StretchDIBits: B$ "StretchDIBits", 0]
[Sz_Win32ApiFcn_StrFormatByteSizeA: B$ "StrFormatByteSizeA", 0]
[Sz_Win32ApiFcn_StrFromTimeIntervalA: B$ "StrFromTimeIntervalA", 0]
[Sz_Win32ApiFcn_StringFromCLSID: B$ "StringFromCLSID", 0]
[Sz_Win32ApiFcn_StringFromGUID2: B$ "StringFromGUID2", 0]
[Sz_Win32ApiFcn_StringFromIID: B$ "StringFromIID", 0]
[Sz_Win32ApiFcn_StringTableAddString: B$ "StringTableAddString", 0]
[Sz_Win32ApiFcn_StringTableAddStringEx: B$ "StringTableAddStringEx", 0]
[Sz_Win32ApiFcn_StringTableDestroy: B$ "StringTableDestroy", 0]
[Sz_Win32ApiFcn_StringTableDuplicate: B$ "StringTableDuplicate", 0]
[Sz_Win32ApiFcn_StringTableEnum: B$ "StringTableEnum", 0]
[Sz_Win32ApiFcn_StringTableGetExtraData: B$ "StringTableGetExtraData", 0]
[Sz_Win32ApiFcn_StringTableInitialize: B$ "StringTableInitialize", 0]
[Sz_Win32ApiFcn_StringTableInitializeEx: B$ "StringTableInitializeEx", 0]
[Sz_Win32ApiFcn_StringTableLookUpString: B$ "StringTableLookUpString", 0]
[Sz_Win32ApiFcn_StringTableLookUpStringEx: B$ "StringTableLookUpStringEx", 0]
[Sz_Win32ApiFcn_StringTableSetExtraData: B$ "StringTableSetExtraData", 0]
[Sz_Win32ApiFcn_StringTableStringFromId: B$ "StringTableStringFromId", 0]
[Sz_Win32ApiFcn_StringTableTrim: B$ "StringTableTrim", 0]
[Sz_Win32ApiFcn_StrIsIntlEqualA: B$ "StrIsIntlEqualA", 0]
[Sz_Win32ApiFcn_StrNCatA: B$ "StrNCatA", 0]
[Sz_Win32ApiFcn_StrNCmpA: B$ "StrNCmpA", 0]
[Sz_Win32ApiFcn_StrNCmpIA: B$ "StrNCmpIA", 0]
[Sz_Win32ApiFcn_StrNCpyA: B$ "StrNCpyA", 0]
[Sz_Win32ApiFcn_StrokeAndFillPath: B$ "StrokeAndFillPath", 0]
[Sz_Win32ApiFcn_StrokePath: B$ "StrokePath", 0]
[Sz_Win32ApiFcn_StrPBrkA: B$ "StrPBrkA", 0]
[Sz_Win32ApiFcn_StrRChrA: B$ "StrRChrA", 0]
[Sz_Win32ApiFcn_StrRChrIA: B$ "StrRChrIA", 0]
[Sz_Win32ApiFcn_StrRStrA: B$ "StrRStrA", 0]
[Sz_Win32ApiFcn_StrRStrIA: B$ "StrRStrIA", 0]
[Sz_Win32ApiFcn_StrSpnA: B$ "StrSpnA", 0]
[Sz_Win32ApiFcn_StrStrA: B$ "StrStrA", 0]
[Sz_Win32ApiFcn_StrStrIA: B$ "StrStrIA", 0]
[Sz_Win32ApiFcn_StrToIntA: B$ "StrToIntA", 0]
[Sz_Win32ApiFcn_StrToIntExA: B$ "StrToIntExA", 0]
[Sz_Win32ApiFcn_StrTrimA: B$ "StrTrimA", 0]
[Sz_Win32ApiFcn_subdivide: B$ "subdivide", 0]
[Sz_Win32ApiFcn_SubmitNtmsOperatorRequestA: B$ "SubmitNtmsOperatorRequestA", 0]
[Sz_Win32ApiFcn_SubtractRect: B$ "SubtractRect", 0]
[Sz_Win32ApiFcn_SuspendThread: B$ "SuspendThread", 0]
[Sz_Win32ApiFcn_SwapBuffers: B$ "SwapBuffers", 0]
[Sz_Win32ApiFcn_SwapMouseButton: B$ "SwapMouseButton", 0]
[Sz_Win32ApiFcn_SwapNtmsMedia: B$ "SwapNtmsMedia", 0]
[Sz_Win32ApiFcn_SwapPlong: B$ "SwapPlong", 0]
[Sz_Win32ApiFcn_SwapPword: B$ "SwapPword", 0]
[Sz_Win32ApiFcn_SwitchDesktop: B$ "SwitchDesktop", 0]
[Sz_Win32ApiFcn_SwitchToFiber: B$ "SwitchToFiber", 0]
[Sz_Win32ApiFcn_SwitchToNewCab: B$ "SwitchToNewCab", 0]
[Sz_Win32ApiFcn_SwitchToThread: B$ "SwitchToThread", 0]
[Sz_Win32ApiFcn_SymbolToCharacter: B$ "SymbolToCharacter", 0]
[Sz_Win32ApiFcn_SymCleanup: B$ "SymCleanup", 0]
[Sz_Win32ApiFcn_SymEnumerateModules: B$ "SymEnumerateModules", 0]
[Sz_Win32ApiFcn_SymEnumerateSymbols: B$ "SymEnumerateSymbols", 0]
[Sz_Win32ApiFcn_SymFunctionTableAccess: B$ "SymFunctionTableAccess", 0]
[Sz_Win32ApiFcn_SymGetLineFromAddr: B$ "SymGetLineFromAddr", 0]
[Sz_Win32ApiFcn_SymGetLineFromName: B$ "SymGetLineFromName", 0]
[Sz_Win32ApiFcn_SymGetLineNext: B$ "SymGetLineNext", 0]
[Sz_Win32ApiFcn_SymGetLinePrev: B$ "SymGetLinePrev", 0]
[Sz_Win32ApiFcn_SymGetModuleBase: B$ "SymGetModuleBase", 0]
[Sz_Win32ApiFcn_SymGetModuleInfo: B$ "SymGetModuleInfo", 0]
[Sz_Win32ApiFcn_SymGetOptions: B$ "SymGetOptions", 0]
[Sz_Win32ApiFcn_SymGetSearchPath: B$ "SymGetSearchPath", 0]
[Sz_Win32ApiFcn_SymGetSymFromAddr: B$ "SymGetSymFromAddr", 0]
[Sz_Win32ApiFcn_SymGetSymFromName: B$ "SymGetSymFromName", 0]
[Sz_Win32ApiFcn_SymGetSymNext: B$ "SymGetSymNext", 0]
[Sz_Win32ApiFcn_SymGetSymPrev: B$ "SymGetSymPrev", 0]
[Sz_Win32ApiFcn_SymInitialize: B$ "SymInitialize", 0]
[Sz_Win32ApiFcn_SymLoadModule: B$ "SymLoadModule", 0]
[Sz_Win32ApiFcn_SymMatchFileName: B$ "SymMatchFileName", 0]
[Sz_Win32ApiFcn_SymRegisterCallback: B$ "SymRegisterCallback", 0]
[Sz_Win32ApiFcn_SymSetOptions: B$ "SymSetOptions", 0]
[Sz_Win32ApiFcn_SymSetSearchPath: B$ "SymSetSearchPath", 0]
[Sz_Win32ApiFcn_SymUnDName: B$ "SymUnDName", 0]
[Sz_Win32ApiFcn_SymUnloadModule: B$ "SymUnloadModule", 0]
[Sz_Win32ApiFcn_SynchronizeWindows31FilesAndWindowsNTRegistry: B$ "SynchronizeWindows31FilesAndWindowsNTRegistry", 0]
[Sz_Win32ApiFcn_SysAllocString: B$ "SysAllocString", 0]
[Sz_Win32ApiFcn_SysAllocStringByteLen: B$ "SysAllocStringByteLen", 0]
[Sz_Win32ApiFcn_SysAllocStringLen: B$ "SysAllocStringLen", 0]
[Sz_Win32ApiFcn_SysFreeString: B$ "SysFreeString", 0]
[Sz_Win32ApiFcn_SysReAllocString: B$ "SysReAllocString", 0]
[Sz_Win32ApiFcn_SysReAllocStringLen: B$ "SysReAllocStringLen", 0]
[Sz_Win32ApiFcn_SysStringByteLen: B$ "SysStringByteLen", 0]
[Sz_Win32ApiFcn_SysStringLen: B$ "SysStringLen", 0]
[Sz_Win32ApiFcn_SystemFunction001: B$ "SystemFunction001", 0]
[Sz_Win32ApiFcn_SystemFunction002: B$ "SystemFunction002", 0]
[Sz_Win32ApiFcn_SystemFunction003: B$ "SystemFunction003", 0]
[Sz_Win32ApiFcn_SystemFunction004: B$ "SystemFunction004", 0]
[Sz_Win32ApiFcn_SystemFunction005: B$ "SystemFunction005", 0]
[Sz_Win32ApiFcn_SystemFunction006: B$ "SystemFunction006", 0]
[Sz_Win32ApiFcn_SystemFunction007: B$ "SystemFunction007", 0]
[Sz_Win32ApiFcn_SystemFunction008: B$ "SystemFunction008", 0]
[Sz_Win32ApiFcn_SystemFunction009: B$ "SystemFunction009", 0]
[Sz_Win32ApiFcn_SystemFunction010: B$ "SystemFunction010", 0]
[Sz_Win32ApiFcn_SystemFunction011: B$ "SystemFunction011", 0]
[Sz_Win32ApiFcn_SystemFunction012: B$ "SystemFunction012", 0]
[Sz_Win32ApiFcn_SystemFunction013: B$ "SystemFunction013", 0]
[Sz_Win32ApiFcn_SystemFunction014: B$ "SystemFunction014", 0]
[Sz_Win32ApiFcn_SystemFunction015: B$ "SystemFunction015", 0]
[Sz_Win32ApiFcn_SystemFunction016: B$ "SystemFunction016", 0]
[Sz_Win32ApiFcn_SystemFunction017: B$ "SystemFunction017", 0]
[Sz_Win32ApiFcn_SystemFunction018: B$ "SystemFunction018", 0]
[Sz_Win32ApiFcn_SystemFunction019: B$ "SystemFunction019", 0]
[Sz_Win32ApiFcn_SystemFunction020: B$ "SystemFunction020", 0]
[Sz_Win32ApiFcn_SystemFunction021: B$ "SystemFunction021", 0]
[Sz_Win32ApiFcn_SystemFunction022: B$ "SystemFunction022", 0]
[Sz_Win32ApiFcn_SystemFunction023: B$ "SystemFunction023", 0]
[Sz_Win32ApiFcn_SystemFunction024: B$ "SystemFunction024", 0]
[Sz_Win32ApiFcn_SystemFunction025: B$ "SystemFunction025", 0]
[Sz_Win32ApiFcn_SystemFunction026: B$ "SystemFunction026", 0]
[Sz_Win32ApiFcn_SystemFunction027: B$ "SystemFunction027", 0]
[Sz_Win32ApiFcn_SystemFunction028: B$ "SystemFunction028", 0]
[Sz_Win32ApiFcn_SystemFunction029: B$ "SystemFunction029", 0]
[Sz_Win32ApiFcn_SystemFunction030: B$ "SystemFunction030", 0]
[Sz_Win32ApiFcn_SystemFunction031: B$ "SystemFunction031", 0]
[Sz_Win32ApiFcn_SystemFunction032: B$ "SystemFunction032", 0]
[Sz_Win32ApiFcn_SystemFunction033: B$ "SystemFunction033", 0]
[Sz_Win32ApiFcn_SystemParametersInfoA: B$ "SystemParametersInfoA", 0]
[Sz_Win32ApiFcn_SystemTimeToFileTime: B$ "SystemTimeToFileTime", 0]
[Sz_Win32ApiFcn_SystemTimeToTzSpecificLocalTime: B$ "SystemTimeToTzSpecificLocalTime", 0]
[Sz_Win32ApiFcn_SystemTimeToVariantTime: B$ "SystemTimeToVariantTime", 0]
[Sz_Win32ApiFcn_SzFindCh: B$ "SzFindCh", 0]
[Sz_Win32ApiFcn_SzFindLastCh: B$ "SzFindLastCh", 0]
[Sz_Win32ApiFcn_SzFindSz: B$ "SzFindSz", 0]
[Sz_Win32ApiFcn_TabbedTextOutA: B$ "TabbedTextOutA", 0]
[Sz_Win32ApiFcn_TakeOwnershipOfFile: B$ "TakeOwnershipOfFile", 0]
[Sz_Win32ApiFcn_tapiGetLocationInfoA: B$ "tapiGetLocationInfoA", 0]
[Sz_Win32ApiFcn_tapiPlaySound: B$ "tapiPlaySound", 0]
[Sz_Win32ApiFcn_tapiRequestDrop: B$ "tapiRequestDrop", 0]
[Sz_Win32ApiFcn_tapiRequestMakeCallA: B$ "tapiRequestMakeCallA", 0]
[Sz_Win32ApiFcn_tapiRequestMediaCallA: B$ "tapiRequestMediaCallA", 0]
[Sz_Win32ApiFcn_TargetPoints: B$ "TargetPoints", 0]
[Sz_Win32ApiFcn_TerminateJobObject: B$ "TerminateJobObject", 0]
[Sz_Win32ApiFcn_TerminateProcess: B$ "TerminateProcess", 0]
[Sz_Win32ApiFcn_TerminateThread: B$ "TerminateThread", 0]
[Sz_Win32ApiFcn_TestProc: B$ "TestProc", 0]
[Sz_Win32ApiFcn_tetrahedron: B$ "tetrahedron", 0]
[Sz_Win32ApiFcn_TextOutA: B$ "TextOutA", 0]
[Sz_Win32ApiFcn_Thread32First: B$ "Thread32First", 0]
[Sz_Win32ApiFcn_Thread32Next: B$ "Thread32Next", 0]
[Sz_Win32ApiFcn_ThunkConnect32: B$ "ThunkConnect32", 0]
[Sz_Win32ApiFcn_tid32Message: B$ "tid32Message", 0]
[Sz_Win32ApiFcn_TileChildWindows: B$ "TileChildWindows", 0]
[Sz_Win32ApiFcn_TileWindows: B$ "TileWindows", 0]
[Sz_Win32ApiFcn_timeBeginPeriod: B$ "timeBeginPeriod", 0]
[Sz_Win32ApiFcn_timeEndPeriod: B$ "timeEndPeriod", 0]
[Sz_Win32ApiFcn_timeGetDevCaps: B$ "timeGetDevCaps", 0]
[Sz_Win32ApiFcn_timeGetSystemTime: B$ "timeGetSystemTime", 0]
[Sz_Win32ApiFcn_timeGetTime: B$ "timeGetTime", 0]
[Sz_Win32ApiFcn_timeKillEvent: B$ "timeKillEvent", 0]
[Sz_Win32ApiFcn_timeSetEvent: B$ "timeSetEvent", 0]
[Sz_Win32ApiFcn_tkCloseWindow: B$ "tkCloseWindow", 0]
[Sz_Win32ApiFcn_tkCreateBitmapFont: B$ "tkCreateBitmapFont", 0]
[Sz_Win32ApiFcn_tkCreateFilledFont: B$ "tkCreateFilledFont", 0]
[Sz_Win32ApiFcn_tkCreateOutlineFont: B$ "tkCreateOutlineFont", 0]
[Sz_Win32ApiFcn_tkCreateStrokeFont: B$ "tkCreateStrokeFont", 0]
[Sz_Win32ApiFcn_tkDIBImageLoad: B$ "tkDIBImageLoad", 0]
[Sz_Win32ApiFcn_tkDisplayFunc: B$ "tkDisplayFunc", 0]
[Sz_Win32ApiFcn_tkDrawStr: B$ "tkDrawStr", 0]
[Sz_Win32ApiFcn_tkErrorPopups: B$ "tkErrorPopups", 0]
[Sz_Win32ApiFcn_tkExec: B$ "tkExec", 0]
[Sz_Win32ApiFcn_tkExposeFunc: B$ "tkExposeFunc", 0]
[Sz_Win32ApiFcn_tkGetColorMapSize: B$ "tkGetColorMapSize", 0]
[Sz_Win32ApiFcn_tkGetDisplayMode: B$ "tkGetDisplayMode", 0]
[Sz_Win32ApiFcn_tkGetDisplayModeID: B$ "tkGetDisplayModeID", 0]
[Sz_Win32ApiFcn_tkGetDisplayModePolicy: B$ "tkGetDisplayModePolicy", 0]
[Sz_Win32ApiFcn_tkGetHDC: B$ "tkGetHDC", 0]
[Sz_Win32ApiFcn_tkGetHRC: B$ "tkGetHRC", 0]
[Sz_Win32ApiFcn_tkGetHWND: B$ "tkGetHWND", 0]
[Sz_Win32ApiFcn_tkGetMouseLoc: B$ "tkGetMouseLoc", 0]
[Sz_Win32ApiFcn_tkIdleFunc: B$ "tkIdleFunc", 0]
[Sz_Win32ApiFcn_tkInitDisplayMode: B$ "tkInitDisplayMode", 0]
[Sz_Win32ApiFcn_tkInitDisplayModeID: B$ "tkInitDisplayModeID", 0]
[Sz_Win32ApiFcn_tkInitDisplayModePolicy: B$ "tkInitDisplayModePolicy", 0]
[Sz_Win32ApiFcn_tkInitPosition: B$ "tkInitPosition", 0]
[Sz_Win32ApiFcn_tkInitWindow: B$ "tkInitWindow", 0]
[Sz_Win32ApiFcn_tkKeyDownFunc: B$ "tkKeyDownFunc", 0]
[Sz_Win32ApiFcn_tkMouseDownFunc: B$ "tkMouseDownFunc", 0]
[Sz_Win32ApiFcn_tkMouseMoveFunc: B$ "tkMouseMoveFunc", 0]
[Sz_Win32ApiFcn_tkMouseUpFunc: B$ "tkMouseUpFunc", 0]
[Sz_Win32ApiFcn_tkQuit: B$ "tkQuit", 0]
[Sz_Win32ApiFcn_tkReshapeFunc: B$ "tkReshapeFunc", 0]
[Sz_Win32ApiFcn_tkRGBImageLoad: B$ "tkRGBImageLoad", 0]
[Sz_Win32ApiFcn_tkSetFogRamp: B$ "tkSetFogRamp", 0]
[Sz_Win32ApiFcn_tkSetGreyRamp: B$ "tkSetGreyRamp", 0]
[Sz_Win32ApiFcn_tkSetOneColor: B$ "tkSetOneColor", 0]
[Sz_Win32ApiFcn_tkSetRGBMap: B$ "tkSetRGBMap", 0]
[Sz_Win32ApiFcn_tkSwapBuffers: B$ "tkSwapBuffers", 0]
[Sz_Win32ApiFcn_tkWndProc: B$ "tkWndProc", 0]
[Sz_Win32ApiFcn_TlsAlloc: B$ "TlsAlloc", 0]
[Sz_Win32ApiFcn_TlsFree: B$ "TlsFree", 0]
[Sz_Win32ApiFcn_TlsGetValue: B$ "TlsGetValue", 0]
[Sz_Win32ApiFcn_TlsSetValue: B$ "TlsSetValue", 0]
[Sz_Win32ApiFcn_ToAscii: B$ "ToAscii", 0]
[Sz_Win32ApiFcn_ToAsciiEx: B$ "ToAsciiEx", 0]
[Sz_Win32ApiFcn_Toolhelp32ReadProcessMemory: B$ "Toolhelp32ReadProcessMemory", 0]
[Sz_Win32ApiFcn_TouchFileTimes: B$ "TouchFileTimes", 0]
[Sz_Win32ApiFcn_ToUnicode: B$ "ToUnicode", 0]
[Sz_Win32ApiFcn_ToUnicodeEx: B$ "ToUnicodeEx", 0]
[Sz_Win32ApiFcn_TowerConstruct: B$ "TowerConstruct", 0]
[Sz_Win32ApiFcn_TowerExplode: B$ "TowerExplode", 0]
[Sz_Win32ApiFcn_TPtoDP: B$ "TPtoDP", 0]
[Sz_Win32ApiFcn_TraceDeregisterA: B$ "TraceDeregisterA", 0]
[Sz_Win32ApiFcn_TraceDeregisterExA: B$ "TraceDeregisterExA", 0]
[Sz_Win32ApiFcn_TraceDumpExA: B$ "TraceDumpExA", 0]
[Sz_Win32ApiFcn_TraceGetConsoleA: B$ "TraceGetConsoleA", 0]
[Sz_Win32ApiFcn_TracePutsExA: B$ "TracePutsExA", 0]
[Sz_Win32ApiFcn_TraceRegisterExA: B$ "TraceRegisterExA", 0]
[Sz_Win32ApiFcn_TraceVprintfExA: B$ "TraceVprintfExA", 0]
[Sz_Win32ApiFcn_TrackMouseEvent2: B$ "TrackMouseEvent", 0]
[Sz_Win32ApiFcn_TrackPopupMenu: B$ "TrackPopupMenu", 0]
[Sz_Win32ApiFcn_TrackPopupMenuEx: B$ "TrackPopupMenuEx", 0]
[Sz_Win32ApiFcn_TrainHREC: B$ "TrainHREC", 0]
[Sz_Win32ApiFcn_TransactNamedPipe: B$ "TransactNamedPipe", 0]
[Sz_Win32ApiFcn_TranslateAcceleratorA: B$ "TranslateAcceleratorA", 0]
[Sz_Win32ApiFcn_TranslateBitmapBits: B$ "TranslateBitmapBits", 0]
[Sz_Win32ApiFcn_TranslateCharsetInfo: B$ "TranslateCharsetInfo", 0]
[Sz_Win32ApiFcn_TranslateColors: B$ "TranslateColors", 0]
[Sz_Win32ApiFcn_TranslateMDISysAccel: B$ "TranslateMDISysAccel", 0]
[Sz_Win32ApiFcn_TranslateMessage: B$ "TranslateMessage", 0]
[Sz_Win32ApiFcn_TranslateURLA: B$ "TranslateURLA", 0]
[Sz_Win32ApiFcn_TransmitCommChar: B$ "TransmitCommChar", 0]
[Sz_Win32ApiFcn_TransmitFile: B$ "TransmitFile", 0]
[Sz_Win32ApiFcn_TransparentBlt: B$ "TransparentBlt", 0]
[Sz_Win32ApiFcn_tree_into_ndr: B$ "tree_into_ndr", 0]
[Sz_Win32ApiFcn_tree_peek_ndr: B$ "tree_peek_ndr", 0]
[Sz_Win32ApiFcn_tree_size_ndr: B$ "tree_size_ndr", 0]
[Sz_Win32ApiFcn_TrimPenData: B$ "TrimPenData", 0]
[Sz_Win32ApiFcn_TrimVirtualBuffer: B$ "TrimVirtualBuffer", 0]
[Sz_Win32ApiFcn_TrusteeAccessToObjectA: B$ "TrusteeAccessToObjectA", 0]
[Sz_Win32ApiFcn_TryEnterCriticalSection: B$ "TryEnterCriticalSection", 0]
[Sz_Win32ApiFcn_UFromSz: B$ "UFromSz", 0]
[Sz_Win32ApiFcn_UlAddRef: B$ "UlAddRef", 0]
[Sz_Win32ApiFcn_UlFromSzHex: B$ "UlFromSzHex", 0]
[Sz_Win32ApiFcn_UlPropSize: B$ "UlPropSize", 0]
[Sz_Win32ApiFcn_UlRelease: B$ "UlRelease", 0]
[Sz_Win32ApiFcn_UnDecorateSymbolName: B$ "UnDecorateSymbolName", 0]
[Sz_Win32ApiFcn_UnhandledExceptionFilter: B$ "UnhandledExceptionFilter", 0]
[Sz_Win32ApiFcn_UnhookResultsHookHREC: B$ "UnhookResultsHookHREC", 0]
[Sz_Win32ApiFcn_UnhookWindowsHook: B$ "UnhookWindowsHook", 0]
[Sz_Win32ApiFcn_UnhookWindowsHookEx: B$ "UnhookWindowsHookEx", 0]
[Sz_Win32ApiFcn_UnhookWinEvent: B$ "UnhookWinEvent", 0]
[Sz_Win32ApiFcn_UnicodeToMultiByte: B$ "UnicodeToMultiByte", 0]
[Sz_Win32ApiFcn_UninitializeFlatSB: B$ "UninitializeFlatSB", 0]
[Sz_Win32ApiFcn_UninstallColorProfileA: B$ "UninstallColorProfileA", 0]
[Sz_Win32ApiFcn_UninstallRecognizer: B$ "UninstallRecognizer", 0]
[Sz_Win32ApiFcn_UnionRect: B$ "UnionRect", 0]
[Sz_Win32ApiFcn_UNKOBJ_COFree: B$ "UNKOBJ_COFree", 0]
[Sz_Win32ApiFcn_UNKOBJ_Free: B$ "UNKOBJ_Free", 0]
[Sz_Win32ApiFcn_UNKOBJ_FreeRows: B$ "UNKOBJ_FreeRows", 0]
[Sz_Win32ApiFcn_UNKOBJ_ScAllocate: B$ "UNKOBJ_ScAllocate", 0]
[Sz_Win32ApiFcn_UNKOBJ_ScAllocateMore: B$ "UNKOBJ_ScAllocateMore", 0]
[Sz_Win32ApiFcn_UNKOBJ_ScCOAllocate: B$ "UNKOBJ_ScCOAllocate", 0]
[Sz_Win32ApiFcn_UNKOBJ_ScCOReallocate: B$ "UNKOBJ_ScCOReallocate", 0]
[Sz_Win32ApiFcn_UNKOBJ_ScSzFromIdsAlloc: B$ "UNKOBJ_ScSzFromIdsAlloc", 0]
[Sz_Win32ApiFcn_UnloadKeyboardLayout: B$ "UnloadKeyboardLayout", 0]
[Sz_Win32ApiFcn_UnloadPerfCounterTextStringsA: B$ "UnloadPerfCounterTextStringsA", 0]
[Sz_Win32ApiFcn_UnloadPwdDLL: B$ "UnloadPwdDLL", 0]
[Sz_Win32ApiFcn_UnlockFile: B$ "UnlockFile", 0]
[Sz_Win32ApiFcn_UnlockFileEx: B$ "UnlockFileEx", 0]
[Sz_Win32ApiFcn_UnlockServiceDatabase: B$ "UnlockServiceDatabase", 0]
[Sz_Win32ApiFcn_UnlockUrlCacheEntryFile: B$ "UnlockUrlCacheEntryFile", 0]
[Sz_Win32ApiFcn_UnlockUrlCacheEntryStream: B$ "UnlockUrlCacheEntryStream", 0]
[Sz_Win32ApiFcn_UnmapAndCloseFile: B$ "UnmapAndCloseFile", 0]
[Sz_Win32ApiFcn_UnMapAndLoad: B$ "UnMapAndLoad", 0]
[Sz_Win32ApiFcn_UnmapDebugInformation: B$ "UnmapDebugInformation", 0]
[Sz_Win32ApiFcn_UnMapLS: B$ "UnMapLS", 0]
[Sz_Win32ApiFcn_UnMapSLFixArray: B$ "UnMapSLFixArray", 0]
[Sz_Win32ApiFcn_UnmapViewOfFile: B$ "UnmapViewOfFile", 0]
[Sz_Win32ApiFcn_UnmapViewOfFileVlm: B$ "UnmapViewOfFileVlm", 0]
[Sz_Win32ApiFcn_UnpackDDElParam: B$ "UnpackDDElParam", 0]
[Sz_Win32ApiFcn_UnrealizeObject: B$ "UnrealizeObject", 0]
[Sz_Win32ApiFcn_UnregisterClassA: B$ "UnregisterClassA", 0]
[Sz_Win32ApiFcn_UnregisterCMMA: B$ "UnregisterCMMA", 0]
[Sz_Win32ApiFcn_UnregisterDeviceNotification: B$ "UnregisterDeviceNotification", 0]
[Sz_Win32ApiFcn_UnregisterHotKey: B$ "UnregisterHotKey", 0]
[Sz_Win32ApiFcn_UnRegisterTypeLib: B$ "UnRegisterTypeLib", 0]
[Sz_Win32ApiFcn_UpdateClassStoreSettings: B$ "UpdateClassStoreSettings", 0]
[Sz_Win32ApiFcn_UpdateColors: B$ "UpdateColors", 0]
[Sz_Win32ApiFcn_UpdateDCOMSettings: B$ "UpdateDCOMSettings", 0]
[Sz_Win32ApiFcn_UpdateDebugInfoFile: B$ "UpdateDebugInfoFile", 0]
[Sz_Win32ApiFcn_UpdateDebugInfoFileEx: B$ "UpdateDebugInfoFileEx", 0]
[Sz_Win32ApiFcn_UpdateICMRegKeyA: B$ "UpdateICMRegKeyA", 0]
[Sz_Win32ApiFcn_UpdateNtmsOmidInfo: B$ "UpdateNtmsOmidInfo", 0]
[Sz_Win32ApiFcn_UpdateResourceA: B$ "UpdateResourceA", 0]
[Sz_Win32ApiFcn_UpdateStaticMapping: B$ "UpdateStaticMapping", 0]
[Sz_Win32ApiFcn_UpdateUrlCacheContentPath: B$ "UpdateUrlCacheContentPath", 0]
[Sz_Win32ApiFcn_UpdateWindow: B$ "UpdateWindow", 0]
[Sz_Win32ApiFcn_UrlApplySchemeA: B$ "UrlApplySchemeA", 0]
[Sz_Win32ApiFcn_URLAssociationDialogA: B$ "URLAssociationDialogA", 0]
[Sz_Win32ApiFcn_UrlCanonicalizeA: B$ "UrlCanonicalizeA", 0]
[Sz_Win32ApiFcn_UrlCombineA: B$ "UrlCombineA", 0]
[Sz_Win32ApiFcn_UrlCompareA: B$ "UrlCompareA", 0]
[Sz_Win32ApiFcn_UrlCreateFromPathA: B$ "UrlCreateFromPathA", 0]
[Sz_Win32ApiFcn_URLDownloadA: B$ "URLDownloadA", 0]
[Sz_Win32ApiFcn_URLDownloadToCacheFileA: B$ "URLDownloadToCacheFileA", 0]
[Sz_Win32ApiFcn_URLDownloadToFileA: B$ "URLDownloadToFileA", 0]
[Sz_Win32ApiFcn_UrlEscapeA: B$ "UrlEscapeA", 0]
[Sz_Win32ApiFcn_UrlGetLocationA: B$ "UrlGetLocationA", 0]
[Sz_Win32ApiFcn_UrlGetPartA: B$ "UrlGetPartA", 0]
[Sz_Win32ApiFcn_UrlHashA: B$ "UrlHashA", 0]
[Sz_Win32ApiFcn_UrlIsA: B$ "UrlIsA", 0]
[Sz_Win32ApiFcn_UrlIsNoHistoryA: B$ "UrlIsNoHistoryA", 0]
[Sz_Win32ApiFcn_UrlIsOpaqueA: B$ "UrlIsOpaqueA", 0]
[Sz_Win32ApiFcn_UrlMkBuildVersion: B$ "UrlMkBuildVersion", 0]
[Sz_Win32ApiFcn_UrlMkGetSessionOption: B$ "UrlMkGetSessionOption", 0]
[Sz_Win32ApiFcn_UrlMkSetSessionOption: B$ "UrlMkSetSessionOption", 0]
[Sz_Win32ApiFcn_URLOpenBlockingStreamA: B$ "URLOpenBlockingStreamA", 0]
[Sz_Win32ApiFcn_URLOpenPullStreamA: B$ "URLOpenPullStreamA", 0]
[Sz_Win32ApiFcn_URLOpenStreamA: B$ "URLOpenStreamA", 0]
[Sz_Win32ApiFcn_UrlUnescapeA: B$ "UrlUnescapeA", 0]
[Sz_Win32ApiFcn_UserBSTR_free_inst: B$ "UserBSTR_free_inst", 0]
[Sz_Win32ApiFcn_UserBSTR_free_local: B$ "UserBSTR_free_local", 0]
[Sz_Win32ApiFcn_UserBSTR_from_local: B$ "UserBSTR_from_local", 0]
[Sz_Win32ApiFcn_UserBSTR_to_local: B$ "UserBSTR_to_local", 0]
[Sz_Win32ApiFcn_UserEXCEPINFO_free_inst: B$ "UserEXCEPINFO_free_inst", 0]
[Sz_Win32ApiFcn_UserEXCEPINFO_free_local: B$ "UserEXCEPINFO_free_local", 0]
[Sz_Win32ApiFcn_UserEXCEPINFO_from_local: B$ "UserEXCEPINFO_from_local", 0]
[Sz_Win32ApiFcn_UserEXCEPINFO_to_local: B$ "UserEXCEPINFO_to_local", 0]
[Sz_Win32ApiFcn_UserHandleGrantAccess: B$ "UserHandleGrantAccess", 0]
[Sz_Win32ApiFcn_UserHWND_free_inst: B$ "UserHWND_free_inst", 0]
[Sz_Win32ApiFcn_UserHWND_free_local: B$ "UserHWND_free_local", 0]
[Sz_Win32ApiFcn_UserHWND_from_local: B$ "UserHWND_from_local", 0]
[Sz_Win32ApiFcn_UserHWND_to_local: B$ "UserHWND_to_local", 0]
[Sz_Win32ApiFcn_UserMSG_free_inst: B$ "UserMSG_free_inst", 0]
[Sz_Win32ApiFcn_UserMSG_free_local: B$ "UserMSG_free_local", 0]
[Sz_Win32ApiFcn_UserMSG_from_local: B$ "UserMSG_from_local", 0]
[Sz_Win32ApiFcn_UserMSG_to_local: B$ "UserMSG_to_local", 0]
[Sz_Win32ApiFcn_UserVARIANT_free_inst: B$ "UserVARIANT_free_inst", 0]
[Sz_Win32ApiFcn_UserVARIANT_free_local: B$ "UserVARIANT_free_local", 0]
[Sz_Win32ApiFcn_UserVARIANT_from_local: B$ "UserVARIANT_from_local", 0]
[Sz_Win32ApiFcn_UserVARIANT_to_local: B$ "UserVARIANT_to_local", 0]
[Sz_Win32ApiFcn_UtConvertDvtd16toDvtd32: B$ "UtConvertDvtd16toDvtd32", 0]
[Sz_Win32ApiFcn_UtConvertDvtd32toDvtd16: B$ "UtConvertDvtd32toDvtd16", 0]
[Sz_Win32ApiFcn_UtGetDvtd16Info: B$ "UtGetDvtd16Info", 0]
[Sz_Win32ApiFcn_UtGetDvtd32Info: B$ "UtGetDvtd32Info", 0]
[Sz_Win32ApiFcn_UuidCompare: B$ "UuidCompare", 0]
[Sz_Win32ApiFcn_UuidCreate: B$ "UuidCreate", 0]
[Sz_Win32ApiFcn_UuidCreateNil: B$ "UuidCreateNil", 0]
[Sz_Win32ApiFcn_UuidEqual: B$ "UuidEqual", 0]
[Sz_Win32ApiFcn_UuidFromStringA: B$ "UuidFromStringA", 0]
[Sz_Win32ApiFcn_UuidHash: B$ "UuidHash", 0]
[Sz_Win32ApiFcn_UuidIsNil: B$ "UuidIsNil", 0]
[Sz_Win32ApiFcn_UuidToStringA: B$ "UuidToStringA", 0]
[Sz_Win32ApiFcn_ValidateErrorQueue: B$ "ValidateErrorQueue", 0]
[Sz_Win32ApiFcn_ValidateRect: B$ "ValidateRect", 0]
[Sz_Win32ApiFcn_ValidateRgn: B$ "ValidateRgn", 0]
[Sz_Win32ApiFcn_VarAbs: B$ "VarAbs", 0]
[Sz_Win32ApiFcn_VarAdd: B$ "VarAdd", 0]
[Sz_Win32ApiFcn_VarAnd: B$ "VarAnd", 0]
[Sz_Win32ApiFcn_VarBoolFromCy: B$ "VarBoolFromCy", 0]
[Sz_Win32ApiFcn_VarBoolFromDate: B$ "VarBoolFromDate", 0]
[Sz_Win32ApiFcn_VarBoolFromDec: B$ "VarBoolFromDec", 0]
[Sz_Win32ApiFcn_VarBoolFromDisp: B$ "VarBoolFromDisp", 0]
[Sz_Win32ApiFcn_VarBoolFromI1: B$ "VarBoolFromI1", 0]
[Sz_Win32ApiFcn_VarBoolFromI2: B$ "VarBoolFromI2", 0]
[Sz_Win32ApiFcn_VarBoolFromI4: B$ "VarBoolFromI4", 0]
[Sz_Win32ApiFcn_VarBoolFromR4: B$ "VarBoolFromR4", 0]
[Sz_Win32ApiFcn_VarBoolFromR8: B$ "VarBoolFromR8", 0]
[Sz_Win32ApiFcn_VarBoolFromStr: B$ "VarBoolFromStr", 0]
[Sz_Win32ApiFcn_VarBoolFromUI1: B$ "VarBoolFromUI1", 0]
[Sz_Win32ApiFcn_VarBoolFromUI2: B$ "VarBoolFromUI2", 0]
[Sz_Win32ApiFcn_VarBoolFromUI4: B$ "VarBoolFromUI4", 0]
[Sz_Win32ApiFcn_VarBstrCat: B$ "VarBstrCat", 0]
[Sz_Win32ApiFcn_VarBstrCmp: B$ "VarBstrCmp", 0]
[Sz_Win32ApiFcn_VarBstrFromBool: B$ "VarBstrFromBool", 0]
[Sz_Win32ApiFcn_VarBstrFromCy: B$ "VarBstrFromCy", 0]
[Sz_Win32ApiFcn_VarBstrFromDate: B$ "VarBstrFromDate", 0]
[Sz_Win32ApiFcn_VarBstrFromDec: B$ "VarBstrFromDec", 0]
[Sz_Win32ApiFcn_VarBstrFromDisp: B$ "VarBstrFromDisp", 0]
[Sz_Win32ApiFcn_VarBstrFromI1: B$ "VarBstrFromI1", 0]
[Sz_Win32ApiFcn_VarBstrFromI2: B$ "VarBstrFromI2", 0]
[Sz_Win32ApiFcn_VarBstrFromI4: B$ "VarBstrFromI4", 0]
[Sz_Win32ApiFcn_VarBstrFromR4: B$ "VarBstrFromR4", 0]
[Sz_Win32ApiFcn_VarBstrFromR8: B$ "VarBstrFromR8", 0]
[Sz_Win32ApiFcn_VarBstrFromUI1: B$ "VarBstrFromUI1", 0]
[Sz_Win32ApiFcn_VarBstrFromUI2: B$ "VarBstrFromUI2", 0]
[Sz_Win32ApiFcn_VarBstrFromUI4: B$ "VarBstrFromUI4", 0]
[Sz_Win32ApiFcn_VarCat: B$ "VarCat", 0]
[Sz_Win32ApiFcn_VarCmp: B$ "VarCmp", 0]
[Sz_Win32ApiFcn_VarCyAbs: B$ "VarCyAbs", 0]
[Sz_Win32ApiFcn_VarCyAdd: B$ "VarCyAdd", 0]
[Sz_Win32ApiFcn_VarCyCmp: B$ "VarCyCmp", 0]
[Sz_Win32ApiFcn_VarCyCmpR8: B$ "VarCyCmpR8", 0]
[Sz_Win32ApiFcn_VarCyFix: B$ "VarCyFix", 0]
[Sz_Win32ApiFcn_VarCyFromBool: B$ "VarCyFromBool", 0]
[Sz_Win32ApiFcn_VarCyFromDate: B$ "VarCyFromDate", 0]
[Sz_Win32ApiFcn_VarCyFromDec: B$ "VarCyFromDec", 0]
[Sz_Win32ApiFcn_VarCyFromDisp: B$ "VarCyFromDisp", 0]
[Sz_Win32ApiFcn_VarCyFromI1: B$ "VarCyFromI1", 0]
[Sz_Win32ApiFcn_VarCyFromI2: B$ "VarCyFromI2", 0]
[Sz_Win32ApiFcn_VarCyFromI4: B$ "VarCyFromI4", 0]
[Sz_Win32ApiFcn_VarCyFromR4: B$ "VarCyFromR4", 0]
[Sz_Win32ApiFcn_VarCyFromR8: B$ "VarCyFromR8", 0]
[Sz_Win32ApiFcn_VarCyFromStr: B$ "VarCyFromStr", 0]
[Sz_Win32ApiFcn_VarCyFromUI1: B$ "VarCyFromUI1", 0]
[Sz_Win32ApiFcn_VarCyFromUI2: B$ "VarCyFromUI2", 0]
[Sz_Win32ApiFcn_VarCyFromUI4: B$ "VarCyFromUI4", 0]
[Sz_Win32ApiFcn_VarCyInt: B$ "VarCyInt", 0]
[Sz_Win32ApiFcn_VarCyMul: B$ "VarCyMul", 0]
[Sz_Win32ApiFcn_VarCyMulI4: B$ "VarCyMulI4", 0]
[Sz_Win32ApiFcn_VarCyNeg: B$ "VarCyNeg", 0]
[Sz_Win32ApiFcn_VarCyRound: B$ "VarCyRound", 0]
[Sz_Win32ApiFcn_VarCySub: B$ "VarCySub", 0]
[Sz_Win32ApiFcn_VarDateFromBool: B$ "VarDateFromBool", 0]
[Sz_Win32ApiFcn_VarDateFromCy: B$ "VarDateFromCy", 0]
[Sz_Win32ApiFcn_VarDateFromDec: B$ "VarDateFromDec", 0]
[Sz_Win32ApiFcn_VarDateFromDisp: B$ "VarDateFromDisp", 0]
[Sz_Win32ApiFcn_VarDateFromI1: B$ "VarDateFromI1", 0]
[Sz_Win32ApiFcn_VarDateFromI2: B$ "VarDateFromI2", 0]
[Sz_Win32ApiFcn_VarDateFromI4: B$ "VarDateFromI4", 0]
[Sz_Win32ApiFcn_VarDateFromR4: B$ "VarDateFromR4", 0]
[Sz_Win32ApiFcn_VarDateFromR8: B$ "VarDateFromR8", 0]
[Sz_Win32ApiFcn_VarDateFromStr: B$ "VarDateFromStr", 0]
[Sz_Win32ApiFcn_VarDateFromUdate: B$ "VarDateFromUdate", 0]
[Sz_Win32ApiFcn_VarDateFromUI1: B$ "VarDateFromUI1", 0]
[Sz_Win32ApiFcn_VarDateFromUI2: B$ "VarDateFromUI2", 0]
[Sz_Win32ApiFcn_VarDateFromUI4: B$ "VarDateFromUI4", 0]
[Sz_Win32ApiFcn_VarDecAbs: B$ "VarDecAbs", 0]
[Sz_Win32ApiFcn_VarDecAdd: B$ "VarDecAdd", 0]
[Sz_Win32ApiFcn_VarDecCmp: B$ "VarDecCmp", 0]
[Sz_Win32ApiFcn_VarDecCmpR8: B$ "VarDecCmpR8", 0]
[Sz_Win32ApiFcn_VarDecDiv: B$ "VarDecDiv", 0]
[Sz_Win32ApiFcn_VarDecFix: B$ "VarDecFix", 0]
[Sz_Win32ApiFcn_VarDecFromBool: B$ "VarDecFromBool", 0]
[Sz_Win32ApiFcn_VarDecFromCy: B$ "VarDecFromCy", 0]
[Sz_Win32ApiFcn_VarDecFromDate: B$ "VarDecFromDate", 0]
[Sz_Win32ApiFcn_VarDecFromDisp: B$ "VarDecFromDisp", 0]
[Sz_Win32ApiFcn_VarDecFromI1: B$ "VarDecFromI1", 0]
[Sz_Win32ApiFcn_VarDecFromI2: B$ "VarDecFromI2", 0]
[Sz_Win32ApiFcn_VarDecFromI4: B$ "VarDecFromI4", 0]
[Sz_Win32ApiFcn_VarDecFromR4: B$ "VarDecFromR4", 0]
[Sz_Win32ApiFcn_VarDecFromR8: B$ "VarDecFromR8", 0]
[Sz_Win32ApiFcn_VarDecFromStr: B$ "VarDecFromStr", 0]
[Sz_Win32ApiFcn_VarDecFromUI1: B$ "VarDecFromUI1", 0]
[Sz_Win32ApiFcn_VarDecFromUI2: B$ "VarDecFromUI2", 0]
[Sz_Win32ApiFcn_VarDecFromUI4: B$ "VarDecFromUI4", 0]
[Sz_Win32ApiFcn_VarDecInt: B$ "VarDecInt", 0]
[Sz_Win32ApiFcn_VarDecMul: B$ "VarDecMul", 0]
[Sz_Win32ApiFcn_VarDecNeg: B$ "VarDecNeg", 0]
[Sz_Win32ApiFcn_VarDecRound: B$ "VarDecRound", 0]
[Sz_Win32ApiFcn_VarDecSub: B$ "VarDecSub", 0]
[Sz_Win32ApiFcn_VarDiv: B$ "VarDiv", 0]
[Sz_Win32ApiFcn_VarEqv: B$ "VarEqv", 0]
[Sz_Win32ApiFcn_VarFix: B$ "VarFix", 0]
[Sz_Win32ApiFcn_VarFormat: B$ "VarFormat", 0]
[Sz_Win32ApiFcn_VarFormatCurrency: B$ "VarFormatCurrency", 0]
[Sz_Win32ApiFcn_VarFormatDateTime: B$ "VarFormatDateTime", 0]
[Sz_Win32ApiFcn_VarFormatFromTokens: B$ "VarFormatFromTokens", 0]
[Sz_Win32ApiFcn_VarFormatNumber: B$ "VarFormatNumber", 0]
[Sz_Win32ApiFcn_VarFormatPercent: B$ "VarFormatPercent", 0]
[Sz_Win32ApiFcn_VarI1FromBool: B$ "VarI1FromBool", 0]
[Sz_Win32ApiFcn_VarI1FromCy: B$ "VarI1FromCy", 0]
[Sz_Win32ApiFcn_VarI1FromDate: B$ "VarI1FromDate", 0]
[Sz_Win32ApiFcn_VarI1FromDec: B$ "VarI1FromDec", 0]
[Sz_Win32ApiFcn_VarI1FromDisp: B$ "VarI1FromDisp", 0]
[Sz_Win32ApiFcn_VarI1FromI2: B$ "VarI1FromI2", 0]
[Sz_Win32ApiFcn_VarI1FromI4: B$ "VarI1FromI4", 0]
[Sz_Win32ApiFcn_VarI1FromR4: B$ "VarI1FromR4", 0]
[Sz_Win32ApiFcn_VarI1FromR8: B$ "VarI1FromR8", 0]
[Sz_Win32ApiFcn_VarI1FromStr: B$ "VarI1FromStr", 0]
[Sz_Win32ApiFcn_VarI1FromUI1: B$ "VarI1FromUI1", 0]
[Sz_Win32ApiFcn_VarI1FromUI2: B$ "VarI1FromUI2", 0]
[Sz_Win32ApiFcn_VarI1FromUI4: B$ "VarI1FromUI4", 0]
[Sz_Win32ApiFcn_VarI2FromBool: B$ "VarI2FromBool", 0]
[Sz_Win32ApiFcn_VarI2FromCy: B$ "VarI2FromCy", 0]
[Sz_Win32ApiFcn_VarI2FromDate: B$ "VarI2FromDate", 0]
[Sz_Win32ApiFcn_VarI2FromDec: B$ "VarI2FromDec", 0]
[Sz_Win32ApiFcn_VarI2FromDisp: B$ "VarI2FromDisp", 0]
[Sz_Win32ApiFcn_VarI2FromI1: B$ "VarI2FromI1", 0]
[Sz_Win32ApiFcn_VarI2FromI4: B$ "VarI2FromI4", 0]
[Sz_Win32ApiFcn_VarI2FromR4: B$ "VarI2FromR4", 0]
[Sz_Win32ApiFcn_VarI2FromR8: B$ "VarI2FromR8", 0]
[Sz_Win32ApiFcn_VarI2FromStr: B$ "VarI2FromStr", 0]
[Sz_Win32ApiFcn_VarI2FromUI1: B$ "VarI2FromUI1", 0]
[Sz_Win32ApiFcn_VarI2FromUI2: B$ "VarI2FromUI2", 0]
[Sz_Win32ApiFcn_VarI2FromUI4: B$ "VarI2FromUI4", 0]
[Sz_Win32ApiFcn_VarI4FromBool: B$ "VarI4FromBool", 0]
[Sz_Win32ApiFcn_VarI4FromCy: B$ "VarI4FromCy", 0]
[Sz_Win32ApiFcn_VarI4FromDate: B$ "VarI4FromDate", 0]
[Sz_Win32ApiFcn_VarI4FromDec: B$ "VarI4FromDec", 0]
[Sz_Win32ApiFcn_VarI4FromDisp: B$ "VarI4FromDisp", 0]
[Sz_Win32ApiFcn_VarI4FromI1: B$ "VarI4FromI1", 0]
[Sz_Win32ApiFcn_VarI4FromI2: B$ "VarI4FromI2", 0]
[Sz_Win32ApiFcn_VarI4FromR4: B$ "VarI4FromR4", 0]
[Sz_Win32ApiFcn_VarI4FromR8: B$ "VarI4FromR8", 0]
[Sz_Win32ApiFcn_VarI4FromStr: B$ "VarI4FromStr", 0]
[Sz_Win32ApiFcn_VarI4FromUI1: B$ "VarI4FromUI1", 0]
[Sz_Win32ApiFcn_VarI4FromUI2: B$ "VarI4FromUI2", 0]
[Sz_Win32ApiFcn_VarI4FromUI4: B$ "VarI4FromUI4", 0]
[Sz_Win32ApiFcn_VARIANT_UserFree: B$ "VARIANT_UserFree", 0]
[Sz_Win32ApiFcn_VARIANT_UserMarshal: B$ "VARIANT_UserMarshal", 0]
[Sz_Win32ApiFcn_VARIANT_UserSize: B$ "VARIANT_UserSize", 0]
[Sz_Win32ApiFcn_VARIANT_UserUnmarshal: B$ "VARIANT_UserUnmarshal", 0]
[Sz_Win32ApiFcn_VariantChangeType: B$ "VariantChangeType", 0]
[Sz_Win32ApiFcn_VariantChangeTypeEx: B$ "VariantChangeTypeEx", 0]
[Sz_Win32ApiFcn_VariantClear: B$ "VariantClear", 0]
[Sz_Win32ApiFcn_VariantCopy: B$ "VariantCopy", 0]
[Sz_Win32ApiFcn_VariantCopyInd: B$ "VariantCopyInd", 0]
[Sz_Win32ApiFcn_VariantInit: B$ "VariantInit", 0]
[Sz_Win32ApiFcn_VariantTimeToDosDateTime: B$ "VariantTimeToDosDateTime", 0]
[Sz_Win32ApiFcn_VariantTimeToSystemTime: B$ "VariantTimeToSystemTime", 0]
[Sz_Win32ApiFcn_VarIdiv: B$ "VarIdiv", 0]
[Sz_Win32ApiFcn_VarImp: B$ "VarImp", 0]
[Sz_Win32ApiFcn_VarInt: B$ "VarInt", 0]
[Sz_Win32ApiFcn_VarMod: B$ "VarMod", 0]
[Sz_Win32ApiFcn_VarMonthName: B$ "VarMonthName", 0]
[Sz_Win32ApiFcn_VarMul: B$ "VarMul", 0]
[Sz_Win32ApiFcn_VarNeg: B$ "VarNeg", 0]
[Sz_Win32ApiFcn_VarNot: B$ "VarNot", 0]
[Sz_Win32ApiFcn_VarNumFromParseNum: B$ "VarNumFromParseNum", 0]
[Sz_Win32ApiFcn_VarOr: B$ "VarOr", 0]
[Sz_Win32ApiFcn_VarParseNumFromStr: B$ "VarParseNumFromStr", 0]
[Sz_Win32ApiFcn_VarPow: B$ "VarPow", 0]
[Sz_Win32ApiFcn_VarR4CmpR8: B$ "VarR4CmpR8", 0]
[Sz_Win32ApiFcn_VarR4FromBool: B$ "VarR4FromBool", 0]
[Sz_Win32ApiFcn_VarR4FromCy: B$ "VarR4FromCy", 0]
[Sz_Win32ApiFcn_VarR4FromDate: B$ "VarR4FromDate", 0]
[Sz_Win32ApiFcn_VarR4FromDec: B$ "VarR4FromDec", 0]
[Sz_Win32ApiFcn_VarR4FromDisp: B$ "VarR4FromDisp", 0]
[Sz_Win32ApiFcn_VarR4FromI1: B$ "VarR4FromI1", 0]
[Sz_Win32ApiFcn_VarR4FromI2: B$ "VarR4FromI2", 0]
[Sz_Win32ApiFcn_VarR4FromI4: B$ "VarR4FromI4", 0]
[Sz_Win32ApiFcn_VarR4FromR8: B$ "VarR4FromR8", 0]
[Sz_Win32ApiFcn_VarR4FromStr: B$ "VarR4FromStr", 0]
[Sz_Win32ApiFcn_VarR4FromUI1: B$ "VarR4FromUI1", 0]
[Sz_Win32ApiFcn_VarR4FromUI2: B$ "VarR4FromUI2", 0]
[Sz_Win32ApiFcn_VarR4FromUI4: B$ "VarR4FromUI4", 0]
[Sz_Win32ApiFcn_VarR8FromBool: B$ "VarR8FromBool", 0]
[Sz_Win32ApiFcn_VarR8FromCy: B$ "VarR8FromCy", 0]
[Sz_Win32ApiFcn_VarR8FromDate: B$ "VarR8FromDate", 0]
[Sz_Win32ApiFcn_VarR8FromDec: B$ "VarR8FromDec", 0]
[Sz_Win32ApiFcn_VarR8FromDisp: B$ "VarR8FromDisp", 0]
[Sz_Win32ApiFcn_VarR8FromI1: B$ "VarR8FromI1", 0]
[Sz_Win32ApiFcn_VarR8FromI2: B$ "VarR8FromI2", 0]
[Sz_Win32ApiFcn_VarR8FromI4: B$ "VarR8FromI4", 0]
[Sz_Win32ApiFcn_VarR8FromR4: B$ "VarR8FromR4", 0]
[Sz_Win32ApiFcn_VarR8FromStr: B$ "VarR8FromStr", 0]
[Sz_Win32ApiFcn_VarR8FromUI1: B$ "VarR8FromUI1", 0]
[Sz_Win32ApiFcn_VarR8FromUI2: B$ "VarR8FromUI2", 0]
[Sz_Win32ApiFcn_VarR8FromUI4: B$ "VarR8FromUI4", 0]
[Sz_Win32ApiFcn_VarR8Pow: B$ "VarR8Pow", 0]
[Sz_Win32ApiFcn_VarR8Round: B$ "VarR8Round", 0]
[Sz_Win32ApiFcn_VarRound: B$ "VarRound", 0]
[Sz_Win32ApiFcn_VarSub: B$ "VarSub", 0]
[Sz_Win32ApiFcn_VarTokenizeFormatString: B$ "VarTokenizeFormatString", 0]
[Sz_Win32ApiFcn_VarUdateFromDate: B$ "VarUdateFromDate", 0]
[Sz_Win32ApiFcn_VarUI1FromBool: B$ "VarUI1FromBool", 0]
[Sz_Win32ApiFcn_VarUI1FromCy: B$ "VarUI1FromCy", 0]
[Sz_Win32ApiFcn_VarUI1FromDate: B$ "VarUI1FromDate", 0]
[Sz_Win32ApiFcn_VarUI1FromDec: B$ "VarUI1FromDec", 0]
[Sz_Win32ApiFcn_VarUI1FromDisp: B$ "VarUI1FromDisp", 0]
[Sz_Win32ApiFcn_VarUI1FromI1: B$ "VarUI1FromI1", 0]
[Sz_Win32ApiFcn_VarUI1FromI2: B$ "VarUI1FromI2", 0]
[Sz_Win32ApiFcn_VarUI1FromI4: B$ "VarUI1FromI4", 0]
[Sz_Win32ApiFcn_VarUI1FromR4: B$ "VarUI1FromR4", 0]
[Sz_Win32ApiFcn_VarUI1FromR8: B$ "VarUI1FromR8", 0]
[Sz_Win32ApiFcn_VarUI1FromStr: B$ "VarUI1FromStr", 0]
[Sz_Win32ApiFcn_VarUI1FromUI2: B$ "VarUI1FromUI2", 0]
[Sz_Win32ApiFcn_VarUI1FromUI4: B$ "VarUI1FromUI4", 0]
[Sz_Win32ApiFcn_VarUI2FromBool: B$ "VarUI2FromBool", 0]
[Sz_Win32ApiFcn_VarUI2FromCy: B$ "VarUI2FromCy", 0]
[Sz_Win32ApiFcn_VarUI2FromDate: B$ "VarUI2FromDate", 0]
[Sz_Win32ApiFcn_VarUI2FromDec: B$ "VarUI2FromDec", 0]
[Sz_Win32ApiFcn_VarUI2FromDisp: B$ "VarUI2FromDisp", 0]
[Sz_Win32ApiFcn_VarUI2FromI1: B$ "VarUI2FromI1", 0]
[Sz_Win32ApiFcn_VarUI2FromI2: B$ "VarUI2FromI2", 0]
[Sz_Win32ApiFcn_VarUI2FromI4: B$ "VarUI2FromI4", 0]
[Sz_Win32ApiFcn_VarUI2FromR4: B$ "VarUI2FromR4", 0]
[Sz_Win32ApiFcn_VarUI2FromR8: B$ "VarUI2FromR8", 0]
[Sz_Win32ApiFcn_VarUI2FromStr: B$ "VarUI2FromStr", 0]
[Sz_Win32ApiFcn_VarUI2FromUI1: B$ "VarUI2FromUI1", 0]
[Sz_Win32ApiFcn_VarUI2FromUI4: B$ "VarUI2FromUI4", 0]
[Sz_Win32ApiFcn_VarUI4FromBool: B$ "VarUI4FromBool", 0]
[Sz_Win32ApiFcn_VarUI4FromCy: B$ "VarUI4FromCy", 0]
[Sz_Win32ApiFcn_VarUI4FromDate: B$ "VarUI4FromDate", 0]
[Sz_Win32ApiFcn_VarUI4FromDec: B$ "VarUI4FromDec", 0]
[Sz_Win32ApiFcn_VarUI4FromDisp: B$ "VarUI4FromDisp", 0]
[Sz_Win32ApiFcn_VarUI4FromI1: B$ "VarUI4FromI1", 0]
[Sz_Win32ApiFcn_VarUI4FromI2: B$ "VarUI4FromI2", 0]
[Sz_Win32ApiFcn_VarUI4FromI4: B$ "VarUI4FromI4", 0]
[Sz_Win32ApiFcn_VarUI4FromR4: B$ "VarUI4FromR4", 0]
[Sz_Win32ApiFcn_VarUI4FromR8: B$ "VarUI4FromR8", 0]
[Sz_Win32ApiFcn_VarUI4FromStr: B$ "VarUI4FromStr", 0]
[Sz_Win32ApiFcn_VarUI4FromUI1: B$ "VarUI4FromUI1", 0]
[Sz_Win32ApiFcn_VarUI4FromUI2: B$ "VarUI4FromUI2", 0]
[Sz_Win32ApiFcn_VarWeekdayName: B$ "VarWeekdayName", 0]
[Sz_Win32ApiFcn_VarXor: B$ "VarXor", 0]
[Sz_Win32ApiFcn_VDMBreakThread: B$ "VDMBreakThread", 0]
[Sz_Win32ApiFcn_VDMConsoleOperation: B$ "VDMConsoleOperation", 0]
[Sz_Win32ApiFcn_VDMEnumTaskWOWEx: B$ "VDMEnumTaskWOWEx", 0]
[Sz_Win32ApiFcn_VDMGetAddrExpression: B$ "VDMGetAddrExpression", 0]
[Sz_Win32ApiFcn_VDMGetContext: B$ "VDMGetContext", 0]
[Sz_Win32ApiFcn_VDMGetDbgFlags: B$ "VDMGetDbgFlags", 0]
[Sz_Win32ApiFcn_VDMGetModuleSelector: B$ "VDMGetModuleSelector", 0]
[Sz_Win32ApiFcn_VDMGetPointer: B$ "VDMGetPointer", 0]
[Sz_Win32ApiFcn_VDMGetSegmentInfo: B$ "VDMGetSegmentInfo", 0]
[Sz_Win32ApiFcn_VDMGetSegtablePointer: B$ "VDMGetSegtablePointer", 0]
[Sz_Win32ApiFcn_VDMGetSelectorModule: B$ "VDMGetSelectorModule", 0]
[Sz_Win32ApiFcn_VDMGetSymbol: B$ "VDMGetSymbol", 0]
[Sz_Win32ApiFcn_VDMGetThreadContext: B$ "VDMGetThreadContext", 0]
[Sz_Win32ApiFcn_VDMGetThreadSelectorEntry: B$ "VDMGetThreadSelectorEntry", 0]
[Sz_Win32ApiFcn_VDMGlobalFirst: B$ "VDMGlobalFirst", 0]
[Sz_Win32ApiFcn_VDMGlobalNext: B$ "VDMGlobalNext", 0]
[Sz_Win32ApiFcn_VDMIsModuleLoaded: B$ "VDMIsModuleLoaded", 0]
[Sz_Win32ApiFcn_VDMModuleFirst: B$ "VDMModuleFirst", 0]
[Sz_Win32ApiFcn_VDMModuleNext: B$ "VDMModuleNext", 0]
[Sz_Win32ApiFcn_VDMOperationStarted: B$ "VDMOperationStarted", 0]
[Sz_Win32ApiFcn_VDMProcessException: B$ "VDMProcessException", 0]
[Sz_Win32ApiFcn_VDMSetContext: B$ "VDMSetContext", 0]
[Sz_Win32ApiFcn_VDMSetDbgFlags: B$ "VDMSetDbgFlags", 0]
[Sz_Win32ApiFcn_VDMSetThreadContext: B$ "VDMSetThreadContext", 0]
[Sz_Win32ApiFcn_VectorFromBstr: B$ "VectorFromBstr", 0]
[Sz_Win32ApiFcn_VerFindFileA: B$ "VerFindFileA", 0]
[Sz_Win32ApiFcn_VerifyConsoleIoHandle: B$ "VerifyConsoleIoHandle", 0]
[Sz_Win32ApiFcn_VerifySupervisorPassword: B$ "VerifySupervisorPassword", 0]
[Sz_Win32ApiFcn_VerifyTestCaseCount: B$ "VerifyTestCaseCount", 0]
[Sz_Win32ApiFcn_VerInstallFileA: B$ "VerInstallFileA", 0]
[Sz_Win32ApiFcn_VerLanguageNameA: B$ "VerLanguageNameA", 0]
[Sz_Win32ApiFcn_VerQueryValueA: B$ "VerQueryValueA", 0]
[Sz_Win32ApiFcn_VerQueryValueIndexA: B$ "VerQueryValueIndexA", 0]
[Sz_Win32ApiFcn_VFreeErrors: B$ "VFreeErrors", 0]
[Sz_Win32ApiFcn_VideoForWindowsVersion: B$ "VideoForWindowsVersion", 0]
[Sz_Win32ApiFcn_videoThunk32: B$ "videoThunk32", 0]
[Sz_Win32ApiFcn_VidMemAlloc: B$ "VidMemAlloc", 0]
[Sz_Win32ApiFcn_VidMemAmountFree: B$ "VidMemAmountFree", 0]
[Sz_Win32ApiFcn_VidMemFini: B$ "VidMemFini", 0]
[Sz_Win32ApiFcn_VidMemFree: B$ "VidMemFree", 0]
[Sz_Win32ApiFcn_VidMemInit: B$ "VidMemInit", 0]
[Sz_Win32ApiFcn_VidMemLargestFree: B$ "VidMemLargestFree", 0]
[Sz_Win32ApiFcn_VirtualAlloc: B$ "VirtualAlloc", 0]
[Sz_Win32ApiFcn_VirtualAllocEx: B$ "VirtualAllocEx", 0]
[Sz_Win32ApiFcn_VirtualAllocVlm: B$ "VirtualAllocVlm", 0]
[Sz_Win32ApiFcn_VirtualBufferExceptionHandler: B$ "VirtualBufferExceptionHandler", 0]
[Sz_Win32ApiFcn_VirtualFree: B$ "VirtualFree", 0]
[Sz_Win32ApiFcn_VirtualFreeEx: B$ "VirtualFreeEx", 0]
[Sz_Win32ApiFcn_VirtualFreeVlm: B$ "VirtualFreeVlm", 0]
[Sz_Win32ApiFcn_VirtualLock: B$ "VirtualLock", 0]
[Sz_Win32ApiFcn_VirtualProtect: B$ "VirtualProtect", 0]
[Sz_Win32ApiFcn_VirtualProtectEx: B$ "VirtualProtectEx", 0]
[Sz_Win32ApiFcn_VirtualProtectVlm: B$ "VirtualProtectVlm", 0]
[Sz_Win32ApiFcn_VirtualQuery: B$ "VirtualQuery", 0]
[Sz_Win32ApiFcn_VirtualQueryEx: B$ "VirtualQueryEx", 0]
[Sz_Win32ApiFcn_VirtualQueryVlm: B$ "VirtualQueryVlm", 0]
[Sz_Win32ApiFcn_VirtualUnlock: B$ "VirtualUnlock", 0]
[Sz_Win32ApiFcn_VkKeyScanA: B$ "VkKeyScanA", 0]
[Sz_Win32ApiFcn_VkKeyScanExA: B$ "VkKeyScanExA", 0]
[Sz_Win32ApiFcn_VRetrieveDriverErrorsRowCol: B$ "VRetrieveDriverErrorsRowCol", 0]
[Sz_Win32ApiFcn_WaitCommEvent: B$ "WaitCommEvent", 0]
[Sz_Win32ApiFcn_WaitForDebugEvent: B$ "WaitForDebugEvent", 0]
[Sz_Win32ApiFcn_WaitForInputIdle: B$ "WaitForInputIdle", 0]
[Sz_Win32ApiFcn_WaitForMultipleObjects: B$ "WaitForMultipleObjects", 0]
[Sz_Win32ApiFcn_WaitForMultipleObjectsEx: B$ "WaitForMultipleObjectsEx", 0]
[Sz_Win32ApiFcn_WaitForNtmsNotification: B$ "WaitForNtmsNotification", 0]
[Sz_Win32ApiFcn_WaitForNtmsOperatorRequest: B$ "WaitForNtmsOperatorRequest", 0]
[Sz_Win32ApiFcn_WaitForPrinterChange: B$ "WaitForPrinterChange", 0]
[Sz_Win32ApiFcn_WaitForSingleObject: B$ "WaitForSingleObject", 0]
[Sz_Win32ApiFcn_WaitForSingleObjectEx: B$ "WaitForSingleObjectEx", 0]
[Sz_Win32ApiFcn_WaitMessage: B$ "WaitMessage", 0]
[Sz_Win32ApiFcn_WaitNamedPipeA: B$ "WaitNamedPipeA", 0]
[Sz_Win32ApiFcn_WantArrows: B$ "WantArrows", 0]
[Sz_Win32ApiFcn_waveInAddBuffer: B$ "waveInAddBuffer", 0]
[Sz_Win32ApiFcn_waveInClose: B$ "waveInClose", 0]
[Sz_Win32ApiFcn_waveInGetDevCapsA: B$ "waveInGetDevCapsA", 0]
[Sz_Win32ApiFcn_waveInGetErrorTextA: B$ "waveInGetErrorTextA", 0]
[Sz_Win32ApiFcn_waveInGetID: B$ "waveInGetID", 0]
[Sz_Win32ApiFcn_waveInGetNumDevs: B$ "waveInGetNumDevs", 0]
[Sz_Win32ApiFcn_waveInGetPosition: B$ "waveInGetPosition", 0]
[Sz_Win32ApiFcn_waveInMessage: B$ "waveInMessage", 0]
[Sz_Win32ApiFcn_waveInOpen: B$ "waveInOpen", 0]
[Sz_Win32ApiFcn_waveInPrepareHeader: B$ "waveInPrepareHeader", 0]
[Sz_Win32ApiFcn_waveInReset: B$ "waveInReset", 0]
[Sz_Win32ApiFcn_waveInStart: B$ "waveInStart", 0]
[Sz_Win32ApiFcn_waveInStop: B$ "waveInStop", 0]
[Sz_Win32ApiFcn_waveInUnprepareHeader: B$ "waveInUnprepareHeader", 0]
[Sz_Win32ApiFcn_waveOutBreakLoop: B$ "waveOutBreakLoop", 0]
[Sz_Win32ApiFcn_waveOutClose: B$ "waveOutClose", 0]
[Sz_Win32ApiFcn_waveOutGetDevCapsA: B$ "waveOutGetDevCapsA", 0]
[Sz_Win32ApiFcn_waveOutGetErrorTextA: B$ "waveOutGetErrorTextA", 0]
[Sz_Win32ApiFcn_waveOutGetID: B$ "waveOutGetID", 0]
[Sz_Win32ApiFcn_waveOutGetNumDevs: B$ "waveOutGetNumDevs", 0]
[Sz_Win32ApiFcn_waveOutGetPitch: B$ "waveOutGetPitch", 0]
[Sz_Win32ApiFcn_waveOutGetPlaybackRate: B$ "waveOutGetPlaybackRate", 0]
[Sz_Win32ApiFcn_waveOutGetPosition: B$ "waveOutGetPosition", 0]
[Sz_Win32ApiFcn_waveOutGetVolume: B$ "waveOutGetVolume", 0]
[Sz_Win32ApiFcn_waveOutMessage: B$ "waveOutMessage", 0]
[Sz_Win32ApiFcn_waveOutOpen: B$ "waveOutOpen", 0]
[Sz_Win32ApiFcn_waveOutPause: B$ "waveOutPause", 0]
[Sz_Win32ApiFcn_waveOutPrepareHeader: B$ "waveOutPrepareHeader", 0]
[Sz_Win32ApiFcn_waveOutReset: B$ "waveOutReset", 0]
[Sz_Win32ApiFcn_waveOutRestart: B$ "waveOutRestart", 0]
[Sz_Win32ApiFcn_waveOutSetPitch: B$ "waveOutSetPitch", 0]
[Sz_Win32ApiFcn_waveOutSetPlaybackRate: B$ "waveOutSetPlaybackRate", 0]
[Sz_Win32ApiFcn_waveOutSetVolume: B$ "waveOutSetVolume", 0]
[Sz_Win32ApiFcn_waveOutUnprepareHeader: B$ "waveOutUnprepareHeader", 0]
[Sz_Win32ApiFcn_waveOutWrite: B$ "waveOutWrite", 0]
[Sz_Win32ApiFcn_WEP: B$ "WEP", 0]
[Sz_Win32ApiFcn_wglChoosePixelFormat: B$ "wglChoosePixelFormat", 0]
[Sz_Win32ApiFcn_wglCopyContext: B$ "wglCopyContext", 0]
[Sz_Win32ApiFcn_wglCreateContext: B$ "wglCreateContext", 0]
[Sz_Win32ApiFcn_wglCreateLayerContext: B$ "wglCreateLayerContext", 0]
[Sz_Win32ApiFcn_wglDeleteContext: B$ "wglDeleteContext", 0]
[Sz_Win32ApiFcn_wglDescribeLayerPlane: B$ "wglDescribeLayerPlane", 0]
[Sz_Win32ApiFcn_wglDescribePixelFormat: B$ "wglDescribePixelFormat", 0]
[Sz_Win32ApiFcn_wglGetCurrentContext: B$ "wglGetCurrentContext", 0]
[Sz_Win32ApiFcn_wglGetCurrentDC: B$ "wglGetCurrentDC", 0]
[Sz_Win32ApiFcn_wglGetDefaultProcAddress: B$ "wglGetDefaultProcAddress", 0]
[Sz_Win32ApiFcn_wglGetLayerPaletteEntries: B$ "wglGetLayerPaletteEntries", 0]
[Sz_Win32ApiFcn_wglGetPixelFormat: B$ "wglGetPixelFormat", 0]
[Sz_Win32ApiFcn_wglGetProcAddress: B$ "wglGetProcAddress", 0]
[Sz_Win32ApiFcn_wglMakeCurrent: B$ "wglMakeCurrent", 0]
[Sz_Win32ApiFcn_wglRealizeLayerPalette: B$ "wglRealizeLayerPalette", 0]
[Sz_Win32ApiFcn_wglSetLayerPaletteEntries: B$ "wglSetLayerPaletteEntries", 0]
[Sz_Win32ApiFcn_wglSetPixelFormat: B$ "wglSetPixelFormat", 0]
[Sz_Win32ApiFcn_wglShareLists: B$ "wglShareLists", 0]
[Sz_Win32ApiFcn_wglSwapBuffers: B$ "wglSwapBuffers", 0]
[Sz_Win32ApiFcn_wglSwapLayerBuffers: B$ "wglSwapLayerBuffers", 0]
[Sz_Win32ApiFcn_wglSwapMultipleBuffers: B$ "wglSwapMultipleBuffers", 0]
[Sz_Win32ApiFcn_wglUseFontBitmapsA: B$ "wglUseFontBitmapsA", 0]
[Sz_Win32ApiFcn_wglUseFontOutlinesA: B$ "wglUseFontOutlinesA", 0]
[Sz_Win32ApiFcn_wid32Message: B$ "wid32Message", 0]
[Sz_Win32ApiFcn_WideCharToMultiByte: B$ "WideCharToMultiByte", 0]
[Sz_Win32ApiFcn_WidenPath: B$ "WidenPath", 0]
[Sz_Win32ApiFcn_WindowFromAccessibleObject: B$ "WindowFromAccessibleObject", 0]
[Sz_Win32ApiFcn_WindowFromDC: B$ "WindowFromDC", 0]
[Sz_Win32ApiFcn_WindowFromPoint: B$ "WindowFromPoint", 0]
[Sz_Win32ApiFcn_WinExec: B$ "WinExec", 0]
[Sz_Win32ApiFcn_WinHelpA: B$ "WinHelpA", 0]
[Sz_Win32ApiFcn_WinLoadTrustProvider: B$ "WinLoadTrustProvider", 0]
[Sz_Win32ApiFcn_WinMain: B$ "WinMain", 0]
[Sz_Win32ApiFcn_WinMainN: B$ "WinMainN", 0]
[Sz_Win32ApiFcn_winmmSetDebugLevel: B$ "winmmSetDebugLevel", 0]
[Sz_Win32ApiFcn_WINNLSEnableIME: B$ "WINNLSEnableIME", 0]
[Sz_Win32ApiFcn_WINNLSGetEnableStatus: B$ "WINNLSGetEnableStatus", 0]
[Sz_Win32ApiFcn_WINNLSGetIMEHotkey: B$ "WINNLSGetIMEHotkey", 0]
[Sz_Win32ApiFcn_WinSubmitCertificate: B$ "WinSubmitCertificate", 0]
[Sz_Win32ApiFcn_WinTrustProviderClientInitialize: B$ "WinTrustProviderClientInitialize", 0]
[Sz_Win32ApiFcn_WinVerifyTrust: B$ "WinVerifyTrust", 0]
[Sz_Win32ApiFcn_wireTeapot: B$ "wireTeapot", 0]
[Sz_Win32ApiFcn_WNetAddConnection2A: B$ "WNetAddConnection2A", 0]
[Sz_Win32ApiFcn_WNetAddConnection3A: B$ "WNetAddConnection3A", 0]
[Sz_Win32ApiFcn_WNetAddConnectionA: B$ "WNetAddConnectionA", 0]
[Sz_Win32ApiFcn_WNetCancelConnection2A: B$ "WNetCancelConnection2A", 0]
[Sz_Win32ApiFcn_WNetCancelConnectionA: B$ "WNetCancelConnectionA", 0]
[Sz_Win32ApiFcn_WNetClearConnections: B$ "WNetClearConnections", 0]
[Sz_Win32ApiFcn_WNetCloseEnum: B$ "WNetCloseEnum", 0]
[Sz_Win32ApiFcn_WNetConnectionDialog: B$ "WNetConnectionDialog", 0]
[Sz_Win32ApiFcn_WNetConnectionDialog1A: B$ "WNetConnectionDialog1A", 0]
[Sz_Win32ApiFcn_WNetConnectionDialog2: B$ "WNetConnectionDialog2", 0]
[Sz_Win32ApiFcn_WNetDirectoryNotifyA: B$ "WNetDirectoryNotifyA", 0]
[Sz_Win32ApiFcn_WNetDisconnectDialog: B$ "WNetDisconnectDialog", 0]
[Sz_Win32ApiFcn_WNetDisconnectDialog1A: B$ "WNetDisconnectDialog1A", 0]
[Sz_Win32ApiFcn_WNetDisconnectDialog2: B$ "WNetDisconnectDialog2", 0]
[Sz_Win32ApiFcn_WNetEnumResourceA: B$ "WNetEnumResourceA", 0]
[Sz_Win32ApiFcn_WNetFMXEditPerm: B$ "WNetFMXEditPerm", 0]
[Sz_Win32ApiFcn_WNetFMXGetPermCaps: B$ "WNetFMXGetPermCaps", 0]
[Sz_Win32ApiFcn_WNetFMXGetPermHelp: B$ "WNetFMXGetPermHelp", 0]
[Sz_Win32ApiFcn_WNetFormatNetworkNameA: B$ "WNetFormatNetworkNameA", 0]
[Sz_Win32ApiFcn_WNetGetConnection2A: B$ "WNetGetConnection2A", 0]
[Sz_Win32ApiFcn_WNetGetConnection3A: B$ "WNetGetConnection3A", 0]
[Sz_Win32ApiFcn_WNetGetConnectionA: B$ "WNetGetConnectionA", 0]
[Sz_Win32ApiFcn_WNetGetDirectoryTypeA: B$ "WNetGetDirectoryTypeA", 0]
[Sz_Win32ApiFcn_WNetGetLastErrorA: B$ "WNetGetLastErrorA", 0]
[Sz_Win32ApiFcn_WNetGetNetworkInformationA: B$ "WNetGetNetworkInformationA", 0]
[Sz_Win32ApiFcn_WNetGetPropertyTextA: B$ "WNetGetPropertyTextA", 0]
[Sz_Win32ApiFcn_WNetGetProviderNameA: B$ "WNetGetProviderNameA", 0]
[Sz_Win32ApiFcn_WNetGetProviderTypeA: B$ "WNetGetProviderTypeA", 0]
[Sz_Win32ApiFcn_WNetGetResourceInformationA: B$ "WNetGetResourceInformationA", 0]
[Sz_Win32ApiFcn_WNetGetResourceParentA: B$ "WNetGetResourceParentA", 0]
[Sz_Win32ApiFcn_WNetGetSearchDialog: B$ "WNetGetSearchDialog", 0]
[Sz_Win32ApiFcn_WNetGetUniversalNameA: B$ "WNetGetUniversalNameA", 0]
[Sz_Win32ApiFcn_WNetGetUserA: B$ "WNetGetUserA", 0]
[Sz_Win32ApiFcn_WNetLogonNotify: B$ "WNetLogonNotify", 0]
[Sz_Win32ApiFcn_WNetOpenEnumA: B$ "WNetOpenEnumA", 0]
[Sz_Win32ApiFcn_WNetPasswordChangeNotify: B$ "WNetPasswordChangeNotify", 0]
[Sz_Win32ApiFcn_WNetPropertyDialogA: B$ "WNetPropertyDialogA", 0]
[Sz_Win32ApiFcn_WNetSetConnectionA: B$ "WNetSetConnectionA", 0]
[Sz_Win32ApiFcn_WNetSetLastErrorA: B$ "WNetSetLastErrorA", 0]
[Sz_Win32ApiFcn_WNetSupportGlobalEnum: B$ "WNetSupportGlobalEnum", 0]
[Sz_Win32ApiFcn_WNetUseConnectionA: B$ "WNetUseConnectionA", 0]
[Sz_Win32ApiFcn_wod32Message: B$ "wod32Message", 0]
[Sz_Win32ApiFcn_WOW32DriverCallback: B$ "WOW32DriverCallback", 0]
[Sz_Win32ApiFcn_WOW32ResolveMultiMediaHandle: B$ "WOW32ResolveMultiMediaHandle", 0]
[Sz_Win32ApiFcn_WOWAppExit: B$ "WOWAppExit", 0]
[Sz_Win32ApiFcn_WOWCallback16: B$ "WOWCallback16", 0]
[Sz_Win32ApiFcn_WOWCallback16Ex: B$ "WOWCallback16Ex", 0]
[Sz_Win32ApiFcn_WOWDirectedYield16: B$ "WOWDirectedYield16", 0]
[Sz_Win32ApiFcn_WOWGetDescriptor: B$ "WOWGetDescriptor", 0]
[Sz_Win32ApiFcn_WOWGetVDMPointer: B$ "WOWGetVDMPointer", 0]
[Sz_Win32ApiFcn_WOWGetVDMPointerFix: B$ "WOWGetVDMPointerFix", 0]
[Sz_Win32ApiFcn_WOWGetVDMPointerUnfix: B$ "WOWGetVDMPointerUnfix", 0]
[Sz_Win32ApiFcn_WOWGlobalAlloc16: B$ "WOWGlobalAlloc16", 0]
[Sz_Win32ApiFcn_WOWGlobalAllocLock16: B$ "WOWGlobalAllocLock16", 0]
[Sz_Win32ApiFcn_WOWGlobalFree16: B$ "WOWGlobalFree16", 0]
[Sz_Win32ApiFcn_WOWGlobalLock16: B$ "WOWGlobalLock16", 0]
[Sz_Win32ApiFcn_WOWGlobalLockSize16: B$ "WOWGlobalLockSize16", 0]
[Sz_Win32ApiFcn_WOWGlobalUnlock16: B$ "WOWGlobalUnlock16", 0]
[Sz_Win32ApiFcn_WOWGlobalUnlockFree16: B$ "WOWGlobalUnlockFree16", 0]
[Sz_Win32ApiFcn_WOWHandle16: B$ "WOWHandle16", 0]
[Sz_Win32ApiFcn_WOWHandle32: B$ "WOWHandle32", 0]
[Sz_Win32ApiFcn_WOWShellExecute: B$ "WOWShellExecute", 0]
[Sz_Win32ApiFcn_WOWYield16: B$ "WOWYield16", 0]
[Sz_Win32ApiFcn_WpBindToSiteA: B$ "WpBindToSiteA", 0]
[Sz_Win32ApiFcn_WpCreateSiteA: B$ "WpCreateSiteA", 0]
[Sz_Win32ApiFcn_WpDeleteSiteA: B$ "WpDeleteSiteA", 0]
[Sz_Win32ApiFcn_WpDoesSiteExistA: B$ "WpDoesSiteExistA", 0]
[Sz_Win32ApiFcn_WpEnumProvidersA: B$ "WpEnumProvidersA", 0]
[Sz_Win32ApiFcn_WpGetErrorStringA: B$ "WpGetErrorStringA", 0]
[Sz_Win32ApiFcn_WpListSitesA: B$ "WpListSitesA", 0]
[Sz_Win32ApiFcn_WpPostA: B$ "WpPostA", 0]
[Sz_Win32ApiFcn_WPUCompleteOverlappedRequest: B$ "WPUCompleteOverlappedRequest", 0]
[Sz_Win32ApiFcn_WrapCompressedRTFStream: B$ "WrapCompressedRTFStream", 0]
[Sz_Win32ApiFcn_WrapProgress: B$ "WrapProgress", 0]
[Sz_Win32ApiFcn_WrapStoreEntryID: B$ "WrapStoreEntryID", 0]
[Sz_Win32ApiFcn_WriteBSTR: B$ "WriteBSTR", 0]
[Sz_Win32ApiFcn_WriteClassStg: B$ "WriteClassStg", 0]
[Sz_Win32ApiFcn_WriteClassStm: B$ "WriteClassStm", 0]
[Sz_Win32ApiFcn_WriteConsoleA: B$ "WriteConsoleA", 0]
[Sz_Win32ApiFcn_WriteConsoleInputA: B$ "WriteConsoleInputA", 0]
[Sz_Win32ApiFcn_WriteConsoleInputVDMA: B$ "WriteConsoleInputVDMA", 0]
[Sz_Win32ApiFcn_WriteConsoleOutputA: B$ "WriteConsoleOutputA", 0]
[Sz_Win32ApiFcn_WriteConsoleOutputAttribute: B$ "WriteConsoleOutputAttribute", 0]
[Sz_Win32ApiFcn_WriteConsoleOutputCharacterA: B$ "WriteConsoleOutputCharacterA", 0]
[Sz_Win32ApiFcn_WriteFile: B$ "WriteFile", 0]
[Sz_Win32ApiFcn_WriteFileEx: B$ "WriteFileEx", 0]
[Sz_Win32ApiFcn_WriteFileGather: B$ "WriteFileGather", 0]
[Sz_Win32ApiFcn_WriteFileVlm: B$ "WriteFileVlm", 0]
[Sz_Win32ApiFcn_WriteFmtUserTypeStg: B$ "WriteFmtUserTypeStg", 0]
[Sz_Win32ApiFcn_WriteHitLogging: B$ "WriteHitLogging", 0]
[Sz_Win32ApiFcn_WriteHWL: B$ "WriteHWL", 0]
[Sz_Win32ApiFcn_WriteInt: B$ "WriteInt", 0]
[Sz_Win32ApiFcn_WriteOleStg: B$ "WriteOleStg", 0]
[Sz_Win32ApiFcn_WritePrinter: B$ "WritePrinter", 0]
[Sz_Win32ApiFcn_WritePrivateProfileSectionA: B$ "WritePrivateProfileSectionA", 0]
[Sz_Win32ApiFcn_WritePrivateProfileStringA: B$ "WritePrivateProfileStringA", 0]
[Sz_Win32ApiFcn_WritePrivateProfileStructA: B$ "WritePrivateProfileStructA", 0]
[Sz_Win32ApiFcn_WriteProcessMemory: B$ "WriteProcessMemory", 0]
[Sz_Win32ApiFcn_WriteProcessMemoryVlm: B$ "WriteProcessMemoryVlm", 0]
[Sz_Win32ApiFcn_WriteProfileSectionA: B$ "WriteProfileSectionA", 0]
[Sz_Win32ApiFcn_WriteProfileStringA: B$ "WriteProfileStringA", 0]
[Sz_Win32ApiFcn_WriteRaw: B$ "WriteRaw", 0]
[Sz_Win32ApiFcn_WriteStringStream: B$ "WriteStringStream", 0]
[Sz_Win32ApiFcn_WriteTapemark: B$ "WriteTapemark", 0]
[Sz_Win32ApiFcn_WSAAccept: B$ "WSAAccept", 0]
[Sz_Win32ApiFcn_WSAAddressToStringA: B$ "WSAAddressToStringA", 0]
[Sz_Win32ApiFcn_WSAAsyncGetHostByAddr: B$ "WSAAsyncGetHostByAddr", 0]
[Sz_Win32ApiFcn_WSAAsyncGetHostByName: B$ "WSAAsyncGetHostByName", 0]
[Sz_Win32ApiFcn_WSAAsyncGetProtoByName: B$ "WSAAsyncGetProtoByName", 0]
[Sz_Win32ApiFcn_WSAAsyncGetProtoByNumber: B$ "WSAAsyncGetProtoByNumber", 0]
[Sz_Win32ApiFcn_WSAAsyncGetServByName: B$ "WSAAsyncGetServByName", 0]
[Sz_Win32ApiFcn_WSAAsyncGetServByPort: B$ "WSAAsyncGetServByPort", 0]
[Sz_Win32ApiFcn_WSAAsyncSelect: B$ "WSAAsyncSelect", 0]
[Sz_Win32ApiFcn_WSACancelAsyncRequest: B$ "WSACancelAsyncRequest", 0]
[Sz_Win32ApiFcn_WSACancelBlockingCall: B$ "WSACancelBlockingCall", 0]
[Sz_Win32ApiFcn_WSACleanup: B$ "WSACleanup", 0]
[Sz_Win32ApiFcn_WSACloseEvent: B$ "WSACloseEvent", 0]
[Sz_Win32ApiFcn_WSAConnect: B$ "WSAConnect", 0]
[Sz_Win32ApiFcn_WSACreateEvent: B$ "WSACreateEvent", 0]
[Sz_Win32ApiFcn_WSADuplicateSocketA: B$ "WSADuplicateSocketA", 0]
[Sz_Win32ApiFcn_WSAEnumNameSpaceProvidersA: B$ "WSAEnumNameSpaceProvidersA", 0]
[Sz_Win32ApiFcn_WSAEnumNetworkEvents: B$ "WSAEnumNetworkEvents", 0]
[Sz_Win32ApiFcn_WSAEnumProtocolsA: B$ "WSAEnumProtocolsA", 0]
[Sz_Win32ApiFcn_WSAEventSelect: B$ "WSAEventSelect", 0]
[Sz_Win32ApiFcn_WSAGetLastError: B$ "WSAGetLastError", 0]
[Sz_Win32ApiFcn_WSAGetOverlappedResult: B$ "WSAGetOverlappedResult", 0]
[Sz_Win32ApiFcn_WSAGetQOSByName: B$ "WSAGetQOSByName", 0]
[Sz_Win32ApiFcn_WSAGetServiceClassInfoA: B$ "WSAGetServiceClassInfoA", 0]
[Sz_Win32ApiFcn_WSAGetServiceClassNameByClassIdA: B$ "WSAGetServiceClassNameByClassIdA", 0]
[Sz_Win32ApiFcn_WSAHtonl: B$ "WSAHtonl", 0]
[Sz_Win32ApiFcn_WSAHtons: B$ "WSAHtons", 0]
[Sz_Win32ApiFcn_WSAInstallServiceClassA: B$ "WSAInstallServiceClassA", 0]
[Sz_Win32ApiFcn_WSAIoctl: B$ "WSAIoctl", 0]
[Sz_Win32ApiFcn_WSAIsBlocking: B$ "WSAIsBlocking", 0]
[Sz_Win32ApiFcn_WSAJoinLeaf: B$ "WSAJoinLeaf", 0]
[Sz_Win32ApiFcn_WSALookupServiceBeginA: B$ "WSALookupServiceBeginA", 0]
[Sz_Win32ApiFcn_WSALookupServiceEnd: B$ "WSALookupServiceEnd", 0]
[Sz_Win32ApiFcn_WSALookupServiceNextA: B$ "WSALookupServiceNextA", 0]
[Sz_Win32ApiFcn_WSANtohl: B$ "WSANtohl", 0]
[Sz_Win32ApiFcn_WSANtohs: B$ "WSANtohs", 0]
[Sz_Win32ApiFcn_WSAProviderConfigChange: B$ "WSAProviderConfigChange", 0]
[Sz_Win32ApiFcn_WSARecv: B$ "WSARecv", 0]
[Sz_Win32ApiFcn_WSARecvDisconnect: B$ "WSARecvDisconnect", 0]
[Sz_Win32ApiFcn_WSARecvEx: B$ "WSARecvEx", 0]
[Sz_Win32ApiFcn_WSARecvFrom: B$ "WSARecvFrom", 0]
[Sz_Win32ApiFcn_WSARemoveServiceClass: B$ "WSARemoveServiceClass", 0]
[Sz_Win32ApiFcn_WSAResetEvent: B$ "WSAResetEvent", 0]
[Sz_Win32ApiFcn_WSASend: B$ "WSASend", 0]
[Sz_Win32ApiFcn_WSASendDisconnect: B$ "WSASendDisconnect", 0]
[Sz_Win32ApiFcn_WSASendTo: B$ "WSASendTo", 0]
[Sz_Win32ApiFcn_WSASetBlockingHook: B$ "WSASetBlockingHook", 0]
[Sz_Win32ApiFcn_WSASetEvent: B$ "WSASetEvent", 0]
[Sz_Win32ApiFcn_WSASetLastError: B$ "WSASetLastError", 0]
[Sz_Win32ApiFcn_WSASetServiceA: B$ "WSASetServiceA", 0]
[Sz_Win32ApiFcn_WSASocketA: B$ "WSASocketA", 0]
[Sz_Win32ApiFcn_WSAStartup: B$ "WSAStartup", 0]
[Sz_Win32ApiFcn_WSAStringToAddressA: B$ "WSAStringToAddressA", 0]
[Sz_Win32ApiFcn_WSAUnhookBlockingHook: B$ "WSAUnhookBlockingHook", 0]
[Sz_Win32ApiFcn_WSAWaitForMultipleEvents: B$ "WSAWaitForMultipleEvents", 0]
[Sz_Win32ApiFcn_WSCDeinstallProvider: B$ "WSCDeinstallProvider", 0]
[Sz_Win32ApiFcn_WSCEnableNSProvider: B$ "WSCEnableNSProvider", 0]
[Sz_Win32ApiFcn_WSCEnumProtocols: B$ "WSCEnumProtocols", 0]
[Sz_Win32ApiFcn_WSCGetProviderPath: B$ "WSCGetProviderPath", 0]
[Sz_Win32ApiFcn_WSCInstallNameSpace: B$ "WSCInstallNameSpace", 0]
[Sz_Win32ApiFcn_WSCInstallProvider: B$ "WSCInstallProvider", 0]
[Sz_Win32ApiFcn_WSCUnInstallNameSpace: B$ "WSCUnInstallNameSpace", 0]
[Sz_Win32ApiFcn_WSCWriteProviderOrder: B$ "WSCWriteProviderOrder", 0]
[Sz_Win32ApiFcn_wvsprintfA: B$ "wvsprintfA", 0]
[Sz_Win32ApiFcn_xformvec3: B$ "xformvec3", 0]
[Sz_Win32ApiFcn_XRegThunkEntry: B$ "XRegThunkEntry", 0]

______________________________________________________________________________________________________________________

[Win32Functions:
"ADVANCEDSETUPDIALOG
ADsBuildEnumerator
ADsEnumerateNext
ADsFreeEnumerator
ADsGetLastError
ADsGetObject
ADsOpenObject
ADsSetLastError
AMGetErrorTextA
AMGetWideString
AMovieDllRegisterServer
AMovieDllRegisterServer2
AMovieDllUnregisterServer
AMovieSetupRegisterFilter
AMovieSetupRegisterFilter2
AMovieSetupRegisterServer
AMovieSetupUnregisterServer
AVIBuildFilterA
AVIClearClipboard
AVIFileAddRef
AVIFileCreateStreamA
AVIFileEndRecord
AVIFileExit
AVIFileGetStream
AVIFileInfoA
AVIFileInit
AVIFileOpenA
AVIFileReadData
AVIFileRelease
AVIFileWriteData
AVIGetFromClipboard
AVIMakeCompressedStream
AVIMakeFileFromStreams
AVIMakeStreamFromClipboard
AVIPutFileOnClipboard
AVISaveOptions
AVISaveOptionsFree
AVISaveVA
AVIStreamAddRef
AVIStreamBeginStreaming
AVIStreamCreate
AVIStreamEndStreaming
AVIStreamFindSample
AVIStreamGetFrame
AVIStreamGetFrameClose
AVIStreamGetFrameOpen
AVIStreamInfoA
AVIStreamLength
AVIStreamOpenFromFileA
AVIStreamRead
AVIStreamReadData
AVIStreamReadFormat
AVIStreamRelease
AVIStreamSampleToTime
AVIStreamSetFormat
AVIStreamStart
AVIStreamTimeToSample
AVIStreamWrite
AVIStreamWriteData
AbortDoc
AbortPath
AbortPrinter
AbortRun
AbortSystemShutdownA
AcceptEx
AccessCheck
AccessCheckAndAuditAlarmA
AccessCheckByType
AccessCheckByTypeAndAuditAlarmA
AccessCheckByTypeResultList
AccessCheckByTypeResultListAndAuditAlarmA
AccessNtmsLibraryDoor
AccessibleChildren
AccessibleObjectFromEvent
AccessibleObjectFromPoint
AccessibleObjectFromWindow
AcquireSCMLock
AcsLan
ActivateKeyboardLayout
AddAccessAllowedAce
AddAccessAllowedAceEx
AddAccessAllowedObjectAce
AddAccessDeniedAce
AddAccessDeniedAceEx
AddAccessDeniedObjectAce
AddAce
AddAtomA
AddAuditAccessAce
AddAuditAccessAceEx
AddAuditAccessObjectAce
AddClusterResourceDependency
AddClusterResourceNode
AddConsoleAliasA
AddFontMemResourceEx
AddFontResourceA
AddFontResourceExA
AddFormA
AddInksetInterval
AddJobA
AddMIMEFileTypesPS
AddMiniIconToList
AddMonitorA
AddPenDataHRC
AddPenInputHRC
AddPerMachineConnectionA
AddPointsPenData
AddPortA
AddPortExA
AddPrintProcessorA
AddPrintProvidorA
AddPrinterA
AddPrinterConnectionA
AddPrinterConnectionUI
AddPrinterDriverA
AddPrinterDriverExA
AddTagToGroupOrderListEntry
AddWordsHWL
AdjustTokenGroups
AdjustTokenPrivileges
AdjustWindowRect
AdjustWindowRectEx
AdsBuildVarArrayInt
AdsBuildVarArrayStr
AdsEncodeBinaryData
AdsFreeAdsValues
AdsTypeToPropVariant
AdvancedDocumentPropertiesA
AdvancedSetupDialog
AllocADsMem
AllocADsStr
AllocConsole
AllocateAndInitializeSid
AllocateLocallyUniqueId
AllocateMemory
AllocateNtmsMedia
AllocateZeroedMemory
AlphaBlend
AmpFactorToDB
AngleArc
AnimatePalette
AnimateWindow
AnyPopup
AppCleanup
AppendMenuA
AppendStringToMultiSz
Arc
ArcTo
AreAllAccessesGranted
AreAnyAccessesGranted
AreFileApisANSI
Arith_Close
Arith_Decode_Bits
Arith_Init
ArrangeIconicWindows
AssertFail
AssignProcessToJobObject
AssociateColorProfileWithDeviceA
AttachThreadInput
BSTR_UserFree
BSTR_UserMarshal
BSTR_UserSize
BSTR_UserUnmarshal
BackupEventLogA
BackupRead
BackupSeek
BackupWrite
BaseAttachCompleteThunk
Beep
BeginDeferWindowPos
BeginPaint
BeginPath
BeginUpdateResourceA
BindAsyncMoniker
BindIFilterFromStorage
BindIFilterFromStream
BindImage
BindImageEx
BindMoniker
BitBlt
BlockInput
BoundingRectFromPoints
BringWindowToTop
BroadcastSystemMessageA
BstrFromVector
BuildCommDCBA
BuildCommDCBAndTimeoutsA
BuildDisplayTable
BuildExplicitAccessWithNameA
BuildImpersonateExplicitAccessWithNameA
BuildImpersonateTrusteeA
BuildSecurityDescriptorA
BuildTrusteeWithNameA
BuildTrusteeWithSidA
CElapsed
CIBuildQueryNode
CIBuildQueryTree
CICreateCommand
CIMakeICommand
CIRestrictionToFullTree
CITextToFullTree
CITextToSelectTree
CLIENT_ALLOC
CLIENT_FREE
CLIPFORMAT_UserFree
CLIPFORMAT_UserMarshal
CLIPFORMAT_UserSize
CLIPFORMAT_UserUnmarshal
CLSIDFromProgID
CLSIDFromString
CSUMCompute
CStdStubBuffer_AddRef
CStdStubBuffer_Connect
CStdStubBuffer_CountRefs
CStdStubBuffer_DebugServerQueryInterface
CStdStubBuffer_DebugServerRelease
CStdStubBuffer_Disconnect
CStdStubBuffer_Invoke
CStdStubBuffer_IsIIDSupported
CStdStubBuffer_QueryInterface
CallMsgFilterA
CallNamedPipeA
CallNextHookEx
CallWindowProcA
Callback12
Callback16
Callback20
Callback24
Callback28
Callback32
Callback36
Callback4
Callback40
Callback44
Callback48
Callback52
Callback56
Callback60
Callback64
Callback8
CanResourceBeDependent
CancelDC
CancelIo
CancelNtmsLibraryRequest
CancelNtmsOperatorRequest
CancelOverlappedAccess
CancelWaitableTimer
CaptureAndConvertAnsiArg
CaptureStringArg
CascadeChildWindows
CascadeWindows
CbOfEncoded
CchOfEncoding
CenterDialog
CenterWindowRelativeToParent
CertAddCRLContextToStore
CertAddCTLContextToStore
CertAddCertificateContextToStore
CertAddEncodedCRLToStore
CertAddEncodedCTLToStore
CertAddEncodedCertificateToStore
CertAddEncodedCertificateToSystemStoreA
CertAddEnhancedKeyUsageIdentifier
CertAddSerializedElementToStore
CertAlgIdToOID
CertCloseStore
CertCompareCertificate
CertCompareCertificateName
CertCompareIntegerBlob
CertComparePublicKeyInfo
CertCreateCRLContext
CertCreateCTLContext
CertCreateCertificateContext
CertDeleteCRLFromStore
CertDeleteCTLFromStore
CertDeleteCertificateFromStore
CertDuplicateCRLContext
CertDuplicateCTLContext
CertDuplicateCertificateContext
CertDuplicateStore
CertEnumCRLContextProperties
CertEnumCTLContextProperties
CertEnumCTLsInStore
CertEnumCertificateContextProperties
CertEnumCertificatesInStore
CertFindAttribute
CertFindCTLInStore
CertFindCertificateInStore
CertFindExtension
CertFindRDNAttr
CertFindSubjectInCTL
CertFreeCRLContext
CertFreeCTLContext
CertFreeCertificateContext
CertGetCRLContextProperty
CertGetCRLFromStore
CertGetCTLContextProperty
CertGetCertificateContextProperty
CertGetEnhancedKeyUsage
CertGetIntendedKeyUsage
CertGetIssuerCertificateFromStore
CertGetSubjectCertificateFromStore
CertIsRDNAttrsInCertificateName
CertNameToStrA
CertOIDToAlgId
CertOpenStore
CertOpenSystemStoreA
CertRDNValueToStrA
CertRemoveEnhancedKeyUsageIdentifier
CertSaveStore
CertSerializeCRLStoreElement
CertSerializeCTLStoreElement
CertSerializeCertificateStoreElement
CertSetCRLContextProperty
CertSetCTLContextProperty
CertSetCertificateContextProperty
CertSetEnhancedKeyUsage
CertStrToNameA
CertVerifyCRLRevocation
CertVerifyCRLTimeValidity
CertVerifyCTLUsage
CertVerifyRevocation
CertVerifySubjectCertificateContext
CertVerifyTimeValidity
CertVerifyValidityNesting
ChangeClipboardChain
ChangeClusterResourceGroup
ChangeDisplaySettingsA
ChangeDisplaySettingsExA
ChangeIdleRoutine
ChangeMenuA
ChangeServiceConfig2A
ChangeServiceConfigA
ChangeSupervisorPassword
CharLowerA
CharLowerBuffA
CharNextA
CharNextExA
CharPrevA
CharPrevExA
CharToOemA
CharToOemBuffA
CharUpperA
CharUpperBuffA
CharacterToSymbol
CheckBitmapBits
CheckColors
CheckColorsInGamut
CheckDlgButton
CheckEscapesA
CheckMenuItem
CheckMenuRadioItem
CheckRadioButton
CheckSumMappedFile
ChildWindowFromPoint
ChildWindowFromPointEx
ChooseColorA
ChooseFontA
ChoosePixelFormat
Chord
ChrCmpIA
CleanNtmsDrive
CleanUp
ClearCommBreak
ClearCommError
ClearCustData
ClearEventLogA
ClientToScreen
ClipCursor
CloseClipboard
CloseCluster
CloseClusterGroup
CloseClusterNetInterface
CloseClusterNetwork
CloseClusterNode
CloseClusterNotifyPort
CloseClusterResource
CloseColorProfile
CloseConsoleHandle
CloseDesktop
CloseDriver
CloseEnhMetaFile
CloseEventLog
CloseFigure
CloseHandle
CloseIMsgSession
CloseMetaFile
CloseNtmsNotification
CloseNtmsSession
ClosePrinter
CloseProfileUserMapping
CloseRaw
CloseServiceHandle
CloseWindow
CloseWindowStation
ClusWorkerCheckTerminate
ClusWorkerCreate
ClusWorkerStart
ClusWorkerTerminate
ClusterCloseEnum
ClusterEnum
ClusterGroupCloseEnum
ClusterGroupControl
ClusterGroupEnum
ClusterGroupOpenEnum
ClusterNetInterfaceControl
ClusterNetworkCloseEnum
ClusterNetworkControl
ClusterNetworkEnum
ClusterNetworkOpenEnum
ClusterNodeCloseEnum
ClusterNodeControl
ClusterNodeEnum
ClusterNodeOpenEnum
ClusterOpenEnum
ClusterRegCloseKey
ClusterRegCreateKey
ClusterRegDeleteKey
ClusterRegDeleteValue
ClusterRegEnumKey
ClusterRegEnumValue
ClusterRegGetKeySecurity
ClusterRegOpenKey
ClusterRegQueryInfoKey
ClusterRegQueryValue
ClusterRegSetKeySecurity
ClusterRegSetValue
ClusterResourceCloseEnum
ClusterResourceControl
ClusterResourceEnum
ClusterResourceOpenEnum
ClusterResourceTypeControl
ClusterSplClose
ClusterSplIsAlive
ClusterSplOpen
CmdBatNotification
CoAddRefServerProcess
CoBuildVersion
CoCancelCall
CoCopyProxy
CoCreateFreeThreadedMarshaler
CoCreateGuid
CoCreateInstance
CoCreateInstanceEx
CoDisconnectObject
CoDosDateTimeToFileTime
CoFileTimeNow
CoFileTimeToDosDateTime
CoFreeAllLibraries
CoFreeLibrary
CoFreeUnusedLibraries
CoGetCallContext
CoGetCallerTID
CoGetCancelObject
CoGetClassAccess
CoGetClassInfo
CoGetClassObject
CoGetClassObjectFromURL
CoGetCurrentLogicalThreadId
CoGetCurrentProcess
CoGetInstanceFromFile
CoGetInstanceFromIStorage
CoGetInterfaceAndReleaseStream
CoGetMalloc
CoGetMarshalSizeMax
CoGetObject
CoGetPSClsid
CoGetPublishedAppInfo
CoGetStandardMarshal
CoGetState
CoGetStaticMarshal
CoGetStaticObjectPacket
CoGetStdMarshalEx
CoGetTIDFromIPID
CoGetTreatAsClass
CoImpersonateClient
CoInitialize
CoInitializeEx
CoInitializeSecurity
CoInstall
CoInternetCombineUrl
CoInternetCompareUrl
CoInternetCreateSecurityManager
CoInternetCreateZoneManager
CoInternetGetProtocolFlags
CoInternetGetSecurityUrl
CoInternetGetSession
CoInternetParseUrl
CoInternetQueryInfo
CoIsHandlerConnected
CoIsOle1Class
CoLoadLibrary
CoLockObjectExternal
CoMarshalHresult
CoMarshalInterThreadInterfaceInStream
CoMarshalInterface
CoQueryAuthenticationServices
CoQueryClientBlanket
CoQueryProxyBlanket
CoQueryReleaseObject
CoRegisterChannelHook
CoRegisterClassObject
CoRegisterMallocSpy
CoRegisterMessageFilter
CoRegisterPSClsid
CoRegisterSurrogate
CoReleaseMarshalData
CoReleaseServerProcess
CoResumeClassObjects
CoRevertToSelf
CoRevokeClassObject
CoRevokeMallocSpy
CoSetCancelObject
CoSetProxyBlanket
CoSetState
CoSuspendClassObjects
CoSwitchCallContext
CoTaskMemAlloc
CoTaskMemFree
CoTaskMemRealloc
CoTestCancel
CoTreatAsClass
CoUninitialize
CoUnmarshalHresult
CoUnmarshalInterface
ColorCorrectPalette
ColorMatchToTarget
CombineRgn
CombineTransform
CommConfigDialogA
CommDlgExtendedError
CommitUrlCacheEntryA
CompareFileTime
CompareStringA
ComponentFromIndex
CompressPenData
ConcatenatePaths
ConfigHREC
ConfigurePortA
ConnectNamedPipe
ConnectToPrinterDlg
ConsoleMenuControl
ContainsPalette
ContinueDebugEvent
ControlService
ConvertAccessToSecurityDescriptorA
ConvertAnsiDevModeToUnicodeDevmode
ConvertDefaultLocale
ConvertSecurityDescriptorToAccessA
ConvertSecurityDescriptorToAccessNamedA
ConvertThreadToFiber
ConvertToAutoInheritPrivateObjectSecurity
ConvertUnicodeDevModeToAnsiDevmode
CopyAcceleratorTableA
CopyBindInfo
CopyEnhMetaFileA
CopyFileA
CopyFileExA
CopyIcon
CopyImage
CopyLZFile
CopyMetaFileA
CopyPdb
CopyRect
CopySid
CopyStgMedium
CorrectWriting
CountClipboardFormats
CreateAcceleratorTableA
CreateAntiMoniker
CreateAsyncBindCtx
CreateAsyncBindCtxEx
CreateAudioMediaType
CreateBindCtx
CreateBindProtocol
CreateBitmap
CreateBitmapIndirect
CreateBrushIndirect
CreateCIPalette
CreateCaret
CreateClassMoniker
CreateClusterGroup
CreateClusterNotifyPort
CreateClusterResource
CreateClusterResourceType
CreateColorSpaceA
CreateColorTransformA
CreateCompatibleBitmap
CreateCompatibleDC
CreateCompatibleHRC
CreateConsoleScreenBuffer
CreateCursor
CreateDCA
CreateDIBPatternBrush
CreateDIBPatternBrushPt
CreateDIBSection
CreateDIBitmap
CreateDataAdviseHolder
CreateDataCache
CreateDesktopA
CreateDeviceLinkProfile
CreateDialogIndirectParamA
CreateDialogParamA
CreateDirectoryA
CreateDirectoryExA
CreateDiscardableBitmap
CreateDispTypeInfo
CreateEditableStream
CreateEllipticRgn
CreateEllipticRgnIndirect
CreateEnhMetaFileA
CreateErrorInfo
CreateEventA
CreateFiber
CreateFileA
CreateFileMappingA
CreateFileMoniker
CreateFileU
CreateFontA
CreateFontIndirectA
CreateFontIndirectExA
CreateFormatEnumerator
CreateGenericComposite
CreateHWL
CreateHalftonePalette
CreateHardLinkA
CreateHatchBrush
CreateICA
CreateILockBytesOnHGlobal
CreateIProp
CreateIcon
CreateIconFromResource
CreateIconFromResourceEx
CreateIconIndirect
CreateInkset
CreateInksetHRCRESULT
CreateIoCompletionPort
CreateItemMoniker
CreateJobObjectA
CreateMDIWindowA
CreateMailslotA
CreateMappedBitmap
CreateMemoryAllocator
CreateMenu
CreateMetaFileA
CreateMultiProfileTransform
CreateMutexA
CreateNamedPipeA
CreateNtmsMediaPoolA
CreateOleAdviseHolder
CreatePalette
CreatePatternBrush
CreatePen
CreatePenDataEx
CreatePenDataHRC
CreatePenDataRegion
CreatePenIndirect
CreatePipe
CreatePointerMoniker
CreatePolyPolygonRgn
CreatePolygonRgn
CreatePopupMenu
CreatePosPassThru
CreatePrinterIC
CreatePrivateObjectSecurity
CreatePrivateObjectSecurityEx
CreateProcessA
CreateProcessAsUserA
CreateProfileFromLogColorSpaceA
CreatePropertySheetPageA
CreateRGBPalette
CreateRectRgn
CreateRectRgnIndirect
CreateRemoteThread
CreateRestrictedToken
CreateRoundRectRgn
CreateScalableFontResourceA
CreateSemaphoreA
CreateServiceA
CreateSocketPort
CreateSolidBrush
CreateStatusWindowA
CreateStdAccessibleObject
CreateStdDispaôch
CreateStdProgressIndicator
CreateStreamOnHGlobal
CreateTable
CreateTapePartition
CreateTestList
CreateThread
CreateToolbar
CreateToolbarEx
CreateToolhelp32Snapshot
CreateTypeLib
CreateTypeLib2
CreateURLMoniker
CreateUpDownControl
CreateUrlCacheContainerA
CreateUrlCacheEntryA
CreateUrlCacheGroup
CreateVirtualBuffer
CreateWaitableTimerA
CreateWindowExA
CreateWindowStationA
CryptAcquireContextA
CryptAcquireContextU
CryptContextAddRef
CryptCreateHash
CryptDecodeMessage
CryptDecodeObject
CryptDecrypt
CryptDecryptAndVerifyMessageSignature
CryptDecryptMessage
CryptDeriveKey
CryptDestroyHash
CryptDestroyKey
CryptDuplicateHash
CryptDuplicateKey
CryptEncodeObject
CryptEncrypt
CryptEncryptMessage
CryptEnumOIDFunction
CryptEnumProviderTypesA
CryptEnumProvidersA
CryptExportKey
CryptExportPublicKeyInfo
CryptExportPublicKeyInfoEx
CryptFormatObject
CryptFreeOIDFunctionAddress
CryptGenKey
CryptGenRandom
CryptGetDefaultOIDDllList
CryptGetDefaultOIDFunctionAddress
CryptGetDefaultProviderA
CryptGetHashParam
CryptGetKeyParam
CryptGetMessageCertificates
CryptGetMessageSignerCount
CryptGetOIDFunctionAddress
CryptGetOIDFunctionValue
CryptGetProvParam
CryptGetUserKey
CryptHashCertificate
CryptHashData
CryptHashMessage
CryptHashPublicKeyInfo
CryptHashSessionKey
CryptHashToBeSigned
CryptImportKey
CryptImportPublicKeyInfo
CryptImportPublicKeyInfoEx
CryptInitOIDFunctionSet
CryptInstallOIDFunctionAddress
CryptLoadSip
CryptMsgCalculateEncodedLength
CryptMsgClose
CryptMsgControl
CryptMsgCountersign
CryptMsgCountersignEncoded
CryptMsgEncodeAndSignCTL
CryptMsgGetAndVerifySigner
CryptMsgGetParam
CryptMsgOpenToDecode
CryptMsgOpenToEncode
CryptMsgSignCTL
CryptMsgUpdate
CryptMsgVerifyCountersignatureEncoded
CryptRegisterDefaultOIDFunction
CryptRegisterOIDFunction
CryptReleaseContext
CryptSIPRetrieveSubjectGuid
CryptSetHashParam
CryptSetKeyParam
CryptSetOIDFunctionValue
CryptSetProvParam
CryptSetProviderA
CryptSetProviderExA
CryptSetProviderU
CryptSignAndEncodeCertificate
CryptSignAndEncryptMessage
CryptSignCertificate
CryptSignHashA
CryptSignHashU
CryptSignMessage
CryptSignMessageWithKey
CryptUnregisterDefaultOIDFunction
CryptUnregisterOIDFunction
CryptVerifyCertificateSignature
CryptVerifyDetachedMessageHash
CryptVerifyDetachedMessageSignature
CryptVerifyMessageHash
CryptVerifyMessageSignature
CryptVerifyMessageSignatureWithKey
CryptVerifySignatureA
CryptVerifySignatureU
CursorLibTransact
D3DRMColorGetAlpha
D3DRMColorGetBlue
D3DRMColorGetGreen
D3DRMColorGetRed
D3DRMCreateColorRGBA
D3DRMMatrixFromQuaternion
D3DRMQuaternionFromRotation
D3DRMQuaternionMultiply
D3DRMQuaternionSlerp
D3DRMVectorAdd
D3DRMVectorCrossProduct
D3DRMVectorDotProduct
D3DRMVectorModulus
D3DRMVectorNormalize
D3DRMVectorRandom
D3DRMVectorReflect
D3DRMVectorRotate
D3DRMVectorScale
D3DRMVectorSubtract
DBToAmpFactor
DComp_Close
DComp_DecompressBlock
DComp_Init
DComp_Reset
DComp_Ring_Close
DComp_Ring_Init
DComp_Ring_Load
DComp_Ring_Reset
DDHAL32_VidMemAlloc
DDHAL32_VidMemFree
DDInternalLock
DDInternalUnlock
DDMGetPhonebookInfo
DEVICECAPABILITIES
DEVICEMODE
DLLInit
DPtoLP
DPtoTP
DSoundHelp
DceErrorInqTextA
DdeAbandonTransaction
DdeAccessData
DdeAddData
DdeClientTransaction
DdeCmpStringHandles
DdeConnect
DdeConnectList
DdeCreateDataHandle
DdeCreateStringHandleA
DdeDisconnect
DdeDisconnectList
DdeEnableCallback
DdeFreeDataHandle
DdeFreeStringHandle
DdeGetData
DdeGetLastError
DdeGetQualityOfService
DdeImpersonateClient
DdeInitializeA
DdeKeepStringHandle
DdeNameService
DdePostAdvise
DdeQueryConvInfo
DdeQueryNextServer
DdeQueryStringA
DdeReconnect
DdeSetQualityOfService
DdeSetUserHandle
DdeUnaccessData
DdeUninitialize
DeallocateNtmsMedia
DebugActiveProcess
DebugBreak
DecommissionNtmsMedia
DecryptFileA
DefDlgProcA
DefDriverProc
DefFrameProcA
DefMDIChildProcA
DefScreenSaverProc
DefWindowProcA
DefaultHandleExpose
DefaultHandleReshape
DeferWindowPos
DefineDosDeviceA
DeinitMapiUtil
DelayPaletteRealization
DelayedMove
DeleteAce
DeleteAtom
DeleteClusterGroup
DeleteClusterResource
DeleteClusterResourceType
DeleteColorSpace
DeleteColorTransform
DeleteCriticalSection
DeleteDC
DeleteEnhMetaFile
DeleteFiber
DeleteFileA
DeleteFormA
DeleteIE3Cache
DeleteMenu
DeleteMetaFile
DeleteMonitorA
DeleteNtmsLibrary
DeleteNtmsMedia
DeleteNtmsMediaPool
DeleteObject
DeletePerMachineConnectionA
DeletePortA
DeletePrintProcessorA
DeletePrintProvidorA
DeletePrinter
DeletePrinterConnectionA
DeletePrinterDataA
DeletePrinterDataExA
DeletePrinterDriverA
DeletePrinterDriverExA
DeletePrinterIC
DeletePrinterKeyA
DeleteService
DeleteSocketPort
DeleteUrlCacheContainerA
DeleteUrlCacheEntry
DeleteUrlCacheGroup
DelimStringToMultiSz
DeregisterEventSource
DeregisterIdleRoutine
DescribePixelFormat
DestroyAcceleratorTable
DestroyCaret
DestroyCursor
DestroyHRC
DestroyHRCRESULT
DestroyHWL
DestroyIcon
DestroyInkset
DestroyMenu
DestroyPenData
DestroyPrivateObjectSecurity
DestroyPropertySheetPage
DestroyTextFileReadBuffer
DestroyThisWindow
DestroyWindow
DevQueryPrint
DevQueryPrintEx
DeviceCapabilitiesA
DeviceCapabilitiesExA
DeviceIoControl
DeviceMode
DevicePropertySheets
DialogBoxIndirectParamA
DialogBoxParamA
DibNumColors
Direct3DRMCreate
DirectDrawCreate
DirectDrawCreateClipper
DirectDrawCreateFromDevice
DirectDrawCreateFromDeviceEx
DirectDrawEnumerateA
DirectInputCreateA
DirectPlayCreate
DirectPlayEnumerateA
DirectPlayLobbyCreateA
DirectSoundCaptureCreate
DirectSoundCaptureEnumerateA
DirectSoundCreate
DirectSoundEnumerateA
DirectXDeviceDriverSetupA
DirectXLoadString
DirectXRegisterApplicationA
DirectXSetupA
DirectXSetupCallback
DirectXSetupGetVersion
DirectXSetupIsJapan
DirectXSetupIsJapanNec
DirectXSetupSetCallback
DirectXUnRegisterApplication
DisableNtmsObject
DisableThreadLibraryCalls
DisassociateColorProfileFromDeviceA
DisconnectNamedPipe
DismountNtmsDrive
DismountNtmsMedia
DispCallFunc
DispGetIDsOfNames
DispGetParam
DispInvoke
DispatchMessageA
DlcCallDriver
DlgDirListA
DlgDirListComboBoxA
DlgDirSelectComboBoxExA
DlgDirSelectExA
DllCanUnloadNow
DllDebugObjectRPCHook
DllEntryPoint
DllGetClassObject
DllInitialize
DoChangePw
DoConfigBox
DoDefaultPenInput
DoDragDrop
DoEnvironmentSubstA
DoInstallActionWithParams
DoPasswordCheck
DoSaverPreview
DoScreenSave
DocumentEvent
DocumentPropertiesA
DocumentPropertySheets
DoesUserHavePrivilege
DosDateTimeToFileTime
DosDateTimeToVariantTime
DragAcceptFiles
DragDetect
DragFinish
DragObject
DragQueryFileA
DragQueryPoint
DrawAnimatedRects
DrawBitmap
DrawCaption
DrawDibBegin
DrawDibChangePalette
DrawDibClose
DrawDibDraw
DrawDibEnd
DrawDibGetBuffer
DrawDibGetPalette
DrawDibOpen
DrawDibProfileDisplay
DrawDibRealize
DrawDibSetPalette
DrawDibStart
DrawDibStop
DrawDibTime
DrawEdge
DrawEscape
DrawFocusRect
DrawFrame
DrawFrameControl
DrawIcon
DrawIconEx
DrawInsert
DrawMenuBar
DrawPenDataEx
DrawStateA
DrawStatusTextA
DrawTextA
DrawTextExA
DriverCallback
DrvGetModuleHandle
DsGetDcClose
DsGetDcNameA
DsGetDcNext
DsGetDcOpen
DsGetSiteNameA
DsValidateSubnetNameA
DummyEntry
DuplicateConsoleHandle
DuplicateHandle
DuplicateIcon
DuplicatePenData
DuplicateString
DuplicateToken
DuplicateTokenEx
EXTDEVICEMODE
EditStreamClone
EditStreamCopy
EditStreamCut
EditStreamPaste
EditStreamSetInfoA
EditStreamSetNameA
EditWndProc
EjectNtmsCleaner
EjectNtmsMedia
ElfBackupEventLogFileA
ElfChangeNotify
ElfClearEventLogFileA
ElfCloseEventLog
ElfDeregisterEventSource
ElfNumberOfRecords
ElfOldestRecord
ElfOpenBackupEventLogA
ElfOpenEventLogA
ElfReadEventLogA
ElfRegisterEventSourceA
ElfReportEventA
EliminateSubKey
Ellipse
EmptyClipboard
EnableEUDC
EnableGestureSetHRC
EnableHookObject
EnableIdleRoutine
EnableMenuItem
EnableNtmsObject
EnablePrivilege
EnableScrollBar
EnableSystemDictionaryHRC
EnableWindow
EncodeID
EncryptFileA
EndDeferWindowPos
EndDialog
EndDoc
EndDocPrinter
EndMenu
EndPage
EndPagePrinter
EndPaint
EndPath
EndPenInputHRC
EndUpdateResourceA
EnterCriticalSection
EnumCalendarInfoA
EnumCalendarInfoExA
EnumChildWindows
EnumClipboardFormats
EnumColorProfilesA
EnumDateFormatsA
EnumDateFormatsExA
EnumDependentServicesA
EnumDesktopWindows
EnumDesktopsA
EnumDisplayMonitors
EnumDisplaySettingsA
EnumDisplaySettingsExA
EnumEnhMetaFile
EnumFontFamiliesA
EnumFontFamiliesExA
EnumFontsA
EnumFormsA
EnumICMProfilesA
EnumJobsA
EnumMetaFile
EnumMonitorsA
EnumObjects
EnumPerMachineConnectionsA
EnumPortsA
EnumPrintProcessorDatatypesA
EnumPrintProcessorsA
EnumPrinterDataA
EnumPrinterDataExA
EnumPrinterDriversA
EnumPrinterKeyA
EnumPrinterPropertySheets
EnumPrintersA
EnumPropsA
EnumPropsExA
EnumProtocolsA
EnumResourceLanguagesA
EnumResourceNamesA
EnumResourceTypesA
EnumServicesStatusA
EnumSystemCodePagesA
EnumSystemLocalesA
EnumThreadWindows
EnumTimeFormatsA
EnumWindowStationsA
EnumWindows
EnumerateLoadedModules
EnumerateMonitors
EnumerateNtmsObject
EqualPrefixSid
EqualRect
EqualRgn
EqualSid
EraseTape
ErfSetCodes
Escape
EscapeCommFunction
EvictClusterNode
ExcludeClipRect
ExcludeUpdateRgn
ExitProcess
ExitThread
ExitVDM
ExitWindowsEx
ExpandEnvironmentStringsA
ExportNtmsDatabase
ExpungeConsoleCommandHistoryA
ExtCreatePen
ExtCreateRegion
ExtDeviceMode
ExtEscape
ExtFloodFill
ExtSelectClipRgn
ExtTextOutA
ExtendVirtualBuffer
ExtensionPropSheetPageProc
Extract
ExtractAssociatedIconA
ExtractAssociatedIconExA
ExtractIconA
ExtractIconExA
ExtractIconResInfoA
ExtractPenDataPoints
ExtractPenDataStrokes
FAbortCheck
FBadColumnSet
FBadEntryList
FBadProp
FBadPropTag
FBadRestriction
FBadRglpNameID
FBadRglpszA
FBadRow
FBadRowSet
FBadSortOrderSet
FBinFromHex
FDIGetDataBlock
FDIGetFile
FDIReadCFDATAEntry
FDIReadCFFILEEntry
FDIReadPSZ
FDecodeID
FEqualNames
FORWARD_FUNCTION
FPropCompareProp
FPropContainsProp
FPropExists
FailClusterResource
FatalAppExitA
FatalExit
FileExists
FileTimeToDosDateTime
FileTimeToLocalFileTime
FileTimeToSystemTime
FillConsoleOutputAttribute
FillConsoleOutputCharacterA
FillPath
FillRect
FillRgbPaletteEntries
FillRgn
FindAtomA
FindBestPixelFormat
FindClose
FindCloseChangeNotification
FindClosePrinterChangeNotification
FindCloseUrlCache
FindDebugInfoFile
FindExactPixelFormat
FindExeDlgProc
FindExecutableA
FindExecutableImage
FindFileDir
FindFirstChangeNotificationA
FindFirstFileA
FindFirstFileExA
FindFirstFreeAce
FindFirstPrinterChangeNotification
FindFirstUrlCacheContainerA
FindFirstUrlCacheEntryA
FindFirstUrlCacheEntryExA
FindMediaType
FindMediaTypeClass
FindMimeFromData
FindNextChangeNotification
FindNextFileA
FindNextPrinterChangeNotification
FindNextUrlCacheContainerA
FindNextUrlCacheEntryA
FindNextUrlCacheEntryExA
FindPixelFormat
FindResourceA
FindResourceExA
FindTextA
FindWindowA
FindWindowExA
FixBrushOrgEx
FlashWindow
FlatSB_EnableScrollBar
FlatSB_GetScrollInfo
FlatSB_GetScrollPos
FlatSB_GetScrollProp
FlatSB_GetScrollRange
FlatSB_SetScrollInfo
FlatSB_SetScrollPos
FlatSB_SetScrollProp
FlatSB_SetScrollRange
FlatSB_ShowScrollBar
FlattenPath
FloodFill
FlushConsoleInputBuffer
FlushFileBuffers
FlushInstructionCache
FlushPalette
FlushViewOfFile
FmtIdToPropStgName
FoldStringA
ForceRedraw
FormatCharDlgProc
FormatMessageA
FrameRect
FrameRgn
FreeADsMem
FreeADsStr
FreeBSTR
FreeConsole
FreeDDElParam
FreeEnvironmentStringsA
FreeIconList
FreeLibrary
FreeLibraryAndExitThread
FreeMemory
FreePadrlist
FreePrinterNotifyInfo
FreePropVariantArray
FreeProws
FreeResource
FreeSid
FreeStringArray
FreeUrlCacheSpaceA
FreeVirtualBuffer
FtAdcFt
FtAddFt
FtDivFtBogus
FtMulDw
FtMulDwDw
FtNegFt
FtSubFt
FtgRegisterIdleRoutine
FtpCreateDirectoryA
FtpDeleteFileA
FtpFindFirstFileA
FtpGetCurrentDirectoryA
FtpGetFileA
FtpOpenFileA
FtpPutFileA
FtpRemoveDirectoryA
FtpRenameFileA
FtpSetCurrentDirectoryA
FwBindFwInterfaceToAdapter
FwConnectionRequestFailed
FwCreateInterface
FwDeleteInterface
FwDisableFwInterface
FwEnableFwInterface
FwGetInterface
FwGetNotificationResult
FwGetStaticNetbiosNames
FwNotifyConnectionRequest
FwSetInterface
FwSetStaticNetbiosNames
FwStart
FwStop
FwUnbindFwInterfaceFromAdapter
FwUpdateRouteTable
GdiComment
GdiDeleteSpoolFileHandle
GdiEndDocEMF
GdiEndPageEMF
GdiFlush
GdiGetBatchLimit
GdiGetDC
GdiGetDevmodeForPage
GdiGetPageCount
GdiGetPageHandle
GdiGetSpoolFileHandle
GdiPlayDCScript
GdiPlayEMF
GdiPlayJournal
GdiPlayPageEMF
GdiPlayPrivatePageEMF
GdiPlayScript
GdiResetDCEMF
GdiSetBatchLimit
GdiStartDocEMF
GdiStartPageEMF
GenerateConsoleCtrlEvent
GenerateCopyFilePaths
GetACP
GetAcceptExSockaddrs
GetAccessPermissionsForObjectA
GetAce
GetAclInformation
GetActiveObject
GetActiveWindow
GetAddressByNameA
GetAlphabetHRC
GetAlphabetPriorityHRC
GetAltMonthNames
GetAltTabInfoA
GetAlternateWordsHRCRESULT
GetAncestor
GetArcDirection
GetAspectRatioFilterEx
GetAsyncKeyState
GetAtomNameA
GetAttribIMsgOnIStg
GetAuditedPermissionsFromAclA
GetAutoTests
GetBinaryTypeA
GetBitCount
GetBitmapBits
GetBitmapDimensionEx
GetBitmapFormatSize
GetBitmapPalette
GetBitmapSize
GetBitmapSubtype
GetBkColor
GetBkMode
GetBoundsRect
GetBoxMappingHRCRESULT
GetBoxResultsHRC
GetBrushOrgEx
GetCMMInfo
GetCPInfo
GetCPInfoExA
GetCapture
GetCaretBlinkTime
GetCaretPos
GetCharABCWidthsA
GetCharABCWidthsFloatA
GetCharABCWidthsI
GetCharWidth32A
GetCharWidthA
GetCharWidthFloatA
GetCharWidthI
GetCharacterPlacementA
GetClassFile
GetClassFileOrMime
GetClassInfoA
GetClassInfoExA
GetClassLongA
GetClassNameA
GetClassURL
GetClassWord
GetClientRect
GetClipBox
GetClipCursor
GetClipRgn
GetClipboardData
GetClipboardFormatNameA
GetClipboardOwner
GetClipboardSequenceNumber
GetClipboardViewer
GetClusterGroupKey
GetClusterGroupState
GetClusterInformation
GetClusterKey
GetClusterNetInterface
GetClusterNetInterfaceKey
GetClusterNetInterfaceState
GetClusterNetworkId
GetClusterNetworkKey
GetClusterNetworkState
GetClusterNodeId
GetClusterNodeKey
GetClusterNodeState
GetClusterNotify
GetClusterQuorumResource
GetClusterResourceKey
GetClusterResourceNetworkName
GetClusterResourceState
GetClusterResourceTypeKey
GetColorAdjustment
GetColorDirectoryA
GetColorProfileElement
GetColorProfileElementTag
GetColorProfileFromHandle
GetColorProfileHeader
GetColorSpace
GetComboBoxInfo
GetCommConfig
GetCommMask
GetCommModemStatus
GetCommProperties
GetCommState
GetCommTimeouts
GetCommandLineA
GetCompressedFileSizeA
GetComputerNameA
GetConsoleAliasA
GetConsoleAliasExesA
GetConsoleAliasExesLengthA
GetConsoleAliasesA
GetConsoleAliasesLengthA
GetConsoleCP
GetConsoleCommandHistoryA
GetConsoleCommandHistoryLengthA
GetConsoleCursorInfo
GetConsoleDisplayMode
GetConsoleFontInfo
GetConsoleFontSize
GetConsoleHardwareState
GetConsoleInputExeNameA
GetConsoleInputWaitHandle
GetConsoleKeyboardLayoutNameA
GetConsoleMode
GetConsoleOutputCP
GetConsoleScreenBufferInfo
GetConsoleTitleA
GetConsoleWindow
GetConvertStg
GetCount
GetCountColorProfileElements
GetCurrencyFormatA
GetCurrentConsoleFont
GetCurrentDirectoryA
GetCurrentHwProfileA
GetCurrentObject
GetCurrentPositionEx
GetCurrentProcess
GetCurrentProcessId
GetCurrentThread
GetCurrentThreadId
GetCursor
GetCursorInfo
GetCursorPos
GetDC
GetDCBrushColor
GetDCEx
GetDCOrgEx
GetDCPenColor
GetDIBColorTable
GetDIBits
GetDateFormatA
GetDefaultCommConfigA
GetDefaultPrinterA
GetDesktopWindow
GetDeviceCaps
GetDeviceGammaRamp
GetDevicePowerState
GetDialogBaseUnits
GetDiskFreeSpaceA
GetDiskFreeSpaceExA
GetDlgCtrlID
GetDlgItem
GetDlgItemInt
GetDlgItemTextA
GetDocumentBitStg
GetDoubleClickTime
GetDriveTypeA
GetDriverModuleHandle
GetEffectiveClientRect
GetEffectiveRightsFromAclA
GetElapsedTime
GetEnhMetaFileA
GetEnhMetaFileBits
GetEnhMetaFileDescriptionA
GetEnhMetaFileHeader
GetEnhMetaFilePaletteEntries
GetEnhMetaFilePixelFormat
GetEnvironmentStringsA
GetEnvironmentVariableA
GetErrorInfo
GetExitCodeProcess
GetExitCodeThread
GetExpandedNameA
GetExplicitEntriesFromAclA
GetFileAttributesA
GetFileAttributesExA
GetFileInformationByHandle
GetFileSecurityA
GetFileSize
GetFileTime
GetFileTitleA
GetFileType
GetFileVersionInfoA
GetFileVersionInfoSizeA
GetFilters
GetFocus
GetFontAssocStatus
GetFontData
GetFontLanguageInfo
GetFontUnicodeRanges
GetForegroundWindow
GetFormA
GetFullPathNameA
GetGUIThreadInfo
GetGlyphIndicesA
GetGlyphOutlineA
GetGraphicsMode
GetGuiResources
GetGuideHRC
GetHGlobalFromILockBytes
GetHGlobalFromStream
GetHRECFromHRC
GetHandleInformation
GetHookInterface
GetHotspotsHRCRESULT
GetICMProfileA
GetIconInfo
GetImageConfigInformation
GetImageUnusedHeaderBytes
GetIniNameUsage
GetInksetInterval
GetInksetIntervalCount
GetInputDesktop
GetInputState
GetInterface
GetInternationalHRC
GetJobA
GetKBCodePage
GetKernelObjectSecurity
GetKerningPairsA
GetKeyNameTextA
GetKeyState
GetKeyboardLayout
GetKeyboardLayoutList
GetKeyboardLayoutNameA
GetKeyboardState
GetKeyboardType
GetLargestConsoleWindowSize
GetLastActivePopup
GetLastError
GetLastInputInfo
GetLengthSid
GetListBoxInfo
GetLocalTime
GetLocaleInfoA
GetLogColorSpaceA
GetLogFile
GetLogicalDriveStringsA
GetLogicalDrives
GetLongPathNameA
GetMailslotInfo
GetMapMode
GetMaxResultsHRC
GetMenu
GetMenuBarInfo
GetMenuCheckMarkDimensions
GetMenuContextHelpId
GetMenuDefaultItem
GetMenuInfo
GetMenuItemCount
GetMenuItemID
GetMenuItemInfoA
GetMenuItemRect
GetMenuPosFromID
GetMenuState
GetMenuStringA
GetMessageA
GetMessageExtraInfo
GetMessagePos
GetMessageTime
GetMetaFileA
GetMetaFileBitsEx
GetMetaRgn
GetMiterLimit
GetModuleFileNameA
GetModuleHandleA
GetMonitorInfoA
GetMouseMovePoints
GetMultipleTrusteeA
GetMultipleTrusteeOperationA
GetNameByTypeA
GetNamedPipeHandleStateA
GetNamedPipeInfo
GetNamedSecurityInfoA
GetNamedSecurityInfoExA
GetNearestColor
GetNearestPaletteIndex
GetNewInfName
GetNextDlgGroupItem
GetNextDlgTabItem
GetNextVDMCommand
GetNtmsMediaPoolNameA
GetNtmsObjectAttributeA
GetNtmsObjectInformationA
GetNtmsObjectSecurity
GetNumberFormatA
GetNumberOfConsoleFonts
GetNumberOfConsoleInputEvents
GetNumberOfConsoleMouseButtons
GetNumberOfEventLogRecords
GetOEMCP
GetObjectA
GetObjectType
GetOldestEventLogRecord
GetOpenCardNameA
GetOpenClipboardWindow
GetOpenFileNameA
GetOpenFileNamePreviewA
GetOutlineTextMetricsA
GetOverlappedAccessResults
GetOverlappedResult
GetPS2ColorRenderingDictionary
GetPS2ColorRenderingIntent
GetPS2ColorSpaceArray
GetPaletteEntries
GetParent
GetPath
GetPenAppFlags
GetPenAsyncState
GetPenDataAttributes
GetPenDataInfo
GetPenInput
GetPenMiscInfo
GetPixel
GetPixelFormat
GetPointsFromPenData
GetPolyFillMode
GetPrintProcessorDirectoryA
GetPrinterA
GetPrinterDataA
GetPrinterDataExA
GetPrinterDriverA
GetPrinterDriverDirectoryA
GetPrinterHTMLViewA
GetPrinterWebInformation
GetPriorityClass
GetPriorityClipboardFormat
GetPrivateObjectSecurity
GetPrivateProfileIntA
GetPrivateProfileSectionA
GetPrivateProfileSectionNamesA
GetPrivateProfileStringA
GetPrivateProfileStructA
GetProcAddress
GetProcessAffinityMask
GetProcessHeap
GetProcessHeaps
GetProcessPriorityBoost
GetProcessShutdownParameters
GetProcessTimes
GetProcessVersion
GetProcessWindowStation
GetProcessWorkingSetSize
GetProfileIntA
GetProfileSectionA
GetProfileStringA
GetPropA
GetQueueStatus
GetQueuedCompletionStatus
GetRCString
GetROP2
GetRandomRgn
GetRasDialOutProtocols
GetRasterizerCaps
GetRecordInfoFromGuids
GetRecordInfoFromTypeInfo
GetRegionData
GetRegistrySysColors
GetRelAbs
GetResultsHRC
GetRgnBox
GetRoleTextA
GetRunningObjectTable
GetSaveFileNameA
GetSaveFileNamePreviewA
GetScrollBarInfo
GetScrollInfo
GetScrollPos
GetScrollRange
GetSecurityDescriptorControl
GetSecurityDescriptorDacl
GetSecurityDescriptorGroup
GetSecurityDescriptorLength
GetSecurityDescriptorOwner
GetSecurityDescriptorSacl
GetSecurityInfo
GetSecurityInfoExA
GetServiceA
GetServiceDisplayNameA
GetServiceKeyNameA
GetSetFileTimestamp
GetSetLastRunInfo
GetShellWindow
GetShortPathNameA
GetSidIdentifierAuthority
GetSidLengthRequired
GetSidSubAuthority
GetSidSubAuthorityCount
GetSoftwareUpdateInfo
GetStandardColorSpaceProfileA
GetStartupInfoA
GetStateTextA
GetStdHandle
GetStockObject
GetStretchBltMode
GetStringTypeA
GetStringTypeExA
GetStrokeAttributes
GetStrokeTableAttributes
GetSubMenu
GetSubtypeName
GetSurfaceFromDC
GetSymbolCountHRCRESULT
GetSymbolsHRCRESULT
GetSysColor
GetSysColorBrush
GetSystemDefaultLCID
GetSystemDefaultLangID
GetSystemDirectoryA
GetSystemInfo
GetSystemMenu
GetSystemMetrics
GetSystemPaletteEntries
GetSystemPaletteUse
GetSystemPowerStatus
GetSystemTime
GetSystemTimeAdjustment
GetSystemTimeAsFileTime
GetTabbedTextExtentA
GetTapeParameters
GetTapePosition
GetTapeStatus
GetTempFileNameA
GetTempPathA
GetTestCases
GetTestGroups
GetTextAlign
GetTextCharacterExtra
GetTextCharset
GetTextCharsetInfo
GetTextColor
GetTextExtentExPointA
GetTextExtentExPointI
GetTextExtentPoint32A
GetTextExtentPointA
GetTextExtentPointI
GetTextFaceA
GetTextMetricsA
GetTheFunctionPtr
GetThreadContext
GetThreadDesktop
GetThreadLocale
GetThreadPriority
GetThreadPriorityBoost
GetThreadSelectorEntry
GetThreadTimes
GetTickCount
GetTimeFormatA
GetTimeZoneInformation
GetTimestampForLoadedLibrary
GetTitleBarInfo
GetTnefStreamCodepage
GetTokenInformation
GetTopWindow
GetTrueColorType
GetTrusteeNameA
GetTrusteeTypeA
GetTypeByNameA
GetUpdateRect
GetUpdateRgn
GetUrlCacheConfigInfoA
GetUrlCacheEntryInfoA
GetUrlCacheEntryInfoExA
GetUrlCacheHeaderData
GetUserDefaultLCID
GetUserDefaultLangID
GetUserNameA
GetUserObjectInformationA
GetUserObjectSecurity
GetVDMCurrentDirectories
GetVersion
GetVersionExA
GetVersionInfoFromImage
GetVersionPenWin
GetViewportExtEx
GetViewportOrgEx
GetVolumeInformationA
GetWinMetaFileBits
GetWindow
GetWindowContextHelpId
GetWindowDC
GetWindowExtEx
GetWindowInfo
GetWindowLongA
GetWindowModuleFileNameA
GetWindowOrgEx
GetWindowPlacement
GetWindowRect
GetWindowRgn
GetWindowTextA
GetWindowTextLengthA
GetWindowThreadProcessId
GetWindowWord
GetWindowsDirectoryA
GetWordlistCoercionHRC
GetWordlistHRC
GetWorldTransform
GlmfBeginGlsBlock
GlmfCloseMetaFile
GlmfEndGlsBlock
GlmfEndPlayback
GlmfInitPlayback
GlmfPlayGlsRecord
GlobalAddAtomA
GlobalAlloc
GlobalCompact
GlobalDeleteAtom
GlobalFindAtomA
GlobalFix
GlobalFlags
GlobalFree
GlobalGetAtomNameA
GlobalHandle
GlobalLock
GlobalMemoryStatus
GlobalMemoryStatusVlm
GlobalMutexClear
GlobalMutexRequest
GlobalReAlloc
GlobalSize
GlobalUnWire
GlobalUnfix
GlobalUnlock
GlobalWire
GopherCreateLocatorA
GopherFindFirstFileA
GopherGetAttributeA
GopherGetLocatorTypeA
GopherOpenFileA
GrabStaticEntries
GradientFill
GrayStringA
HACCEL_UserFree
HACCEL_UserMarshal
HACCEL_UserSize
HACCEL_UserUnmarshal
HBITMAP_UserFree
HBITMAP_UserMarshal
HBITMAP_UserSize
HBITMAP_UserUnmarshal
HBRUSH_UserFree
HBRUSH_UserMarshal
HBRUSH_UserSize
HBRUSH_UserUnmarshal
HENHMETAFILE_UserFree
HENHMETAFILE_UserMarshal
HENHMETAFILE_UserSize
HENHMETAFILE_UserUnmarshal
HGLOBAL_UserFree
HGLOBAL_UserMarshal
HGLOBAL_UserSize
HGLOBAL_UserUnmarshal
HMENU_UserFree
HMENU_UserMarshal
HMENU_UserSize
HMENU_UserUnmarshal
HMETAFILEPICT_UserFree
HMETAFILEPICT_UserMarshal
HMETAFILEPICT_UserSize
HMETAFILEPICT_UserUnmarshal
HMETAFILE_UserFree
HMETAFILE_UserMarshal
HMETAFILE_UserSize
HMETAFILE_UserUnmarshal
HPALETTE_UserFree
HPALETTE_UserMarshal
HPALETTE_UserSize
HPALETTE_UserUnmarshal
HWND_UserFree
HWND_UserMarshal
HWND_UserSize
HWND_UserUnmarshal
HashData
Heap32First
Heap32ListFirst
Heap32ListNext
Heap32Next
HeapAlloc
HeapCompact
HeapCreate
HeapDestroy
HeapExtend
HeapFree
HeapLock
HeapReAlloc
HeapSize
HeapSummary
HeapUnlock
HeapUsage
HeapValidate
HeapVidMemAllocAligned
HeapWalk
HexFromBin
HideCaret
HiliteMenuItem
HitTestPenData
HkOleRegisterObject
HlinkClone
HlinkCreateBrowseContext
HlinkCreateExtensionServices
HlinkCreateFromData
HlinkCreateFromMoniker
HlinkCreateFromString
HlinkCreateShortcut
HlinkCreateShortcutFromMoniker
HlinkCreateShortcutFromString
HlinkGetSpecialReference
HlinkGetValueFromParams
HlinkGoBack
HlinkGoForward
HlinkIsShortcut
HlinkNavigate
HlinkNavigateMoniker
HlinkNavigateString
HlinkNavigateToStringReference
HlinkOnNavigate
HlinkOnRenameDocument
HlinkParseDisplayName
HlinkPreprocessMoniker
HlinkQueryCreateFromData
HlinkResolveMonikerForData
HlinkResolveShortcut
HlinkResolveShortcutToMoniker
HlinkResolveShortcutToString
HlinkResolveStringForData
HlinkSetSpecialReference
HlinkSimpleNavigateToMoniker
HlinkSimpleNavigateToString
HlinkTranslateURL
HlinkUpdateStackItem
HogMachine
HrAddColumns
HrAddColumnsEx
HrAllocAdviseSink
HrComposeEID
HrComposeMsgID
HrDecomposeEID
HrDecomposeMsgID
HrDispatchNotifications
HrEntryIDFromSz
HrGetOneProp
HrIStorageFromStream
HrQueryAllRows
HrSetOneProp
HrSzFromEntryID
HrThisThreadAdviseSink
HrValidateIPMSubtree
HrValidateParameters
HttpAddRequestHeadersA
HttpEndRequestA
HttpOpenRequestA
HttpQueryInfoA
HttpSendRequestA
HttpSendRequestExA
HuftBuild
ICClose
ICCompressorChoose
ICCompressorFree
ICGetDisplayFormat
ICGetInfo
ICImageCompress
ICImageDecompress
ICInfo
ICInstall
ICLocate
ICMThunk32
ICOpen
ICOpenFunction
ICRemove
ICSendMessage
ICSeqCompressFrame
ICSeqCompressFrameEnd
ICSeqCompressFrameStart
IF_CALLBACK_FN
IIDFromString
IMPGetIMEA
IMPQueryIMEA
IMPSetIMEA
IUnknown_AddRef_Proxy
IUnknown_QueryInterface_Proxy
IUnknown_Release_Proxy
I_BrowserDebugCall
I_BrowserDebugTrace
I_BrowserQueryEmulatedDomains
I_BrowserQueryOtherDomains
I_BrowserQueryStatistics
I_BrowserResetNetlogonState
I_BrowserResetStatistics
I_BrowserServerEnum
I_BrowserSetNetlogonState
I_CryptAllocTls
I_CryptDetachTls
I_CryptGetOssGlobal
I_CryptGetTls
I_CryptInstallOssGlobal
I_CryptSetTls
I_GetDefaultEntrySyntax
I_MprSaveConn
I_NetAccountDeltas
I_NetAccountSync
I_NetDatabaseDeltas
I_NetDatabaseRedo
I_NetDatabaseSync
I_NetDatabaseSync2
I_NetDfsCreateExitPoint
I_NetDfsCreateLocalPartition
I_NetDfsDeleteExitPoint
I_NetDfsDeleteLocalPartition
I_NetDfsFixLocalVolume
I_NetDfsGetFtServers
I_NetDfsGetVersion
I_NetDfsIsThisADomainName
I_NetDfsModifyPrefix
I_NetDfsSetLocalVolumeState
I_NetDfsSetServerInfo
I_NetGetDCList
I_NetListCanonicalize
I_NetListTraverse
I_NetLogonControl
I_NetLogonControl2
I_NetLogonGetDomainInfo
I_NetLogonSamLogoff
I_NetLogonSamLogon
I_NetLogonUasLogoff
I_NetLogonUasLogon
I_NetNameCanonicalize
I_NetNameCompare
I_NetNameValidate
I_NetPathCanonicalize
I_NetPathCompare
I_NetPathType
I_NetServerAuthenticate
I_NetServerAuthenticate2
I_NetServerAuthenticate3
I_NetServerPasswordSet
I_NetServerPasswordSet2
I_NetServerReqChallenge
I_NetServerSetServiceBits
I_NetServerSetServiceBitsEx
I_NetlogonComputeClientDigest
I_NetlogonComputeServerDigest
I_NetlogonGetTrustRid
I_RpcAbortAsyncCall
I_RpcAllocate
I_RpcAsyncAbortCall
I_RpcAsyncSendReceive
I_RpcAsyncSetHandle
I_RpcBindingCopy
I_RpcBindingInqDynamicEndpointA
I_RpcBindingInqTransportType
I_RpcBindingIsClientLocal
I_RpcBindingSetAsync
I_RpcClearMutex
I_RpcConnectionInqSockBuffSize
I_RpcConnectionSetSockBuffSize
I_RpcDeleteMutex
I_RpcFree
I_RpcFreeBuffer
I_RpcFreePipeBuffer
I_RpcGetAssociationContext
I_RpcGetBuffer
I_RpcGetCurrentCallHandle
I_RpcGetServerContextList
I_RpcGetThreadWindowHandle
I_RpcIfInqTransferSyntaxes
I_RpcMapWin32Status
I_RpcMonitorAssociation
I_RpcNsBindingSetEntryNameA
I_RpcNsGetBuffer
I_RpcNsRaiseException
I_RpcNsSendReceive
I_RpcParseSecurity
I_RpcPauseExecution
I_RpcReBindBuffer
I_RpcReallocPipeBuffer
I_RpcReceive
I_RpcRequestMutex
I_RpcSend
I_RpcSendReceive
I_RpcServerAllocateIpPort
I_RpcServerInqTransportType
I_RpcServerRegisterForwardFunction
I_RpcServerStartListening
I_RpcServerStopListening
I_RpcSetAsyncHandle
I_RpcSetServerContextList
I_RpcSetWMsgEndpoint
I_RpcSsDontSerializeContext
I_RpcStopMonitorAssociation
I_RpcTransConnectionAllocatePacket
I_RpcTransConnectionFreePacket
I_RpcTransConnectionReallocPacket
I_RpcTransDatagramAllocate
I_RpcTransDatagramAllocate2
I_RpcTransDatagramFree
I_RpcTransGetReadEvent
I_RpcTransGetWriteEvent
I_RpcTransIoCancelled
I_RpcTransPingServer
I_RpcTransProtectThread
I_RpcTransServerAllocatePacket
I_RpcTransServerFreePacket
I_RpcTransServerNewConnection
I_RpcTransServerReallocPacket
I_RpcTransUnprotectThread
I_RpcWindowProc
I_ScSetServiceBitsA
I_UuidCreate
ImageAddCertificate
ImageDirectoryEntryToData
ImageEnumerateCertificates
ImageGetCertificateData
ImageGetCertificateHeader
ImageGetDigestStream
ImageList_Add
ImageList_AddIcon
ImageList_AddMasked
ImageList_BeginDrag
ImageList_Copy
ImageList_Create
ImageList_Destroy
ImageList_DragEnter
ImageList_DragLeave
ImageList_DragMove
ImageList_DragShowNolock
ImageList_Draw
ImageList_DrawEx
ImageList_DrawIndirect
ImageList_Duplicate
ImageList_EndDrag
ImageList_GetBkColor
ImageList_GetDragImage
ImageList_GetIcon
ImageList_GetIconSize
ImageList_GetImageCount
ImageList_GetImageInfo
ImageList_GetImageRect
ImageList_LoadImageA
ImageList_Merge
ImageList_Read
ImageList_Remove
ImageList_Replace
ImageList_ReplaceIcon
ImageList_SetBkColor
ImageList_SetDragCursorImage
ImageList_SetFilter
ImageList_SetIconSize
ImageList_SetImageCount
ImageList_SetOverlayImage
ImageList_Write
ImageLoad
ImageNtHeader
ImageRemoveCertificate
ImageRvaToSection
ImageRvaToVa
ImageUnload
ImagehlpApiVersion
ImagehlpApiVersionEx
ImmAssociateContext
ImmAssociateContextEx
ImmConfigureIMEA
ImmCreateContext
ImmCreateIMCC
ImmCreateSoftKeyboard
ImmDestroyContext
ImmDestroyIMCC
ImmDestroySoftKeyboard
ImmDisableIME
ImmEnumRegisterWordA
ImmEscapeA
ImmGenerateMessage
ImmGetCandidateListA
ImmGetCandidateListCountA
ImmGetCandidateWindow
ImmGetCompositionFontA
ImmGetCompositionStringA
ImmGetCompositionWindow
ImmGetContext
ImmGetConversionListA
ImmGetConversionStatus
ImmGetDefaultIMEWnd
ImmGetDescriptionA
ImmGetGuideLineA
ImmGetHotKey
ImmGetIMCCLockCount
ImmGetIMCCSize
ImmGetIMCLockCount
ImmGetIMEFileNameA
ImmGetImeMenuItemsA
ImmGetOpenStatus
ImmGetProperty
ImmGetRegisterWordStyleA
ImmGetStatusWindowPos
ImmGetVirtualKey
ImmInstallIMEA
ImmIsIME
ImmIsUIMessageA
ImmLockIMC
ImmLockIMCC
ImmNotifyIME
ImmReSizeIMCC
ImmRegisterWordA
ImmReleaseContext
ImmRequestMessageA
ImmSetCandidateWindow
ImmSetCompositionFontA
ImmSetCompositionStringA
ImmSetCompositionWindow
ImmSetConversionStatus
ImmSetHotKey
ImmSetOpenStatus
ImmSetStatusWindowPos
ImmShowSoftKeyboard
ImmSimulateHotKey
ImmUnlockIMC
ImmUnlockIMCC
ImmUnregisterWordA
ImpersonateDdeClientWindow
ImpersonateLoggedOnUser
ImpersonateNamedPipeClient
ImpersonateSelf
ImportNtmsDatabase
InSendMessage
InSendMessageEx
IncrementUrlCacheHeaderData
InetIsOffline
InfIsFromOemLocation
InflateBlock
InflateCodes
InflateDynamic
InflateFixed
InflateRect
InflateStored
InitAtomTable
InitCommonControls
InitCommonControlsEx
InitFixed
InitFolder
InitRealScreenSave
InitializeAcl
InitializeCriticalSection
InitializeCriticalSectionAndSpinCount
InitializeDll
InitializeFlatSB
InitializePrintMonitor
InitializePrintProvidor
InitializeSecurityDescriptor
InitializeSid
InitiateSystemShutdownA
InjectNtmsCleaner
InjectNtmsMedia
InsertMenuA
InsertMenuItemA
InsertPenData
InsertPenDataPoints
InsertPenDataStroke
InstallColorProfileA
InstallFilterHook
InstallHinfSectionA
InstallRecognizer
InstallStop
InterlockedCompareExchange
InterlockedDecrement
InterlockedExchange
InterlockedExchangeAdd
InterlockedIncrement
InternalExtractIconListA
Internal_Literal
Internal_Match
InternetAttemptConnect
InternetAutodial
InternetAutodialCallback
InternetAutodialHangup
InternetCanonicalizeUrlA
InternetCheckConnectionA
InternetCloseHandle
InternetCombineUrlA
InternetConfirmZoneCrossing
InternetConnectA
InternetCrackUrlA
InternetCreateUrlA
InternetDebugGetLocalTime
InternetDial
InternetErrorDlg
InternetFindNextFileA
InternetGetCertByURL
InternetGetConnectedState
InternetGetCookieA
InternetGetLastResponseInfoA
InternetGoOnline
InternetHangUp
InternetLockRequestFile
InternetOpenA
InternetOpenUrlA
InternetQueryDataAvailable
InternetQueryOptionA
InternetReadFile
InternetReadFileExA
InternetSetCookieA
InternetSetDialState
InternetSetFilePointer
InternetSetOptionA
InternetSetOptionExA
InternetSetStatusCallback
InternetShowSecurityInfoByURL
InternetTimeFromSystemTime
InternetTimeToSystemTime
InternetUnlockRequestFile
InternetWriteFile
InternetWriteFileExA
IntersectClipRect
IntersectRect
IntlStrEqWorkerA
IntroDialogProc
InvalidateConsoleDIBits
InvalidateRect
InvalidateRgn
InventoryNtmsLibrary
InvertRect
InvertRgn
IpxAdjustIoCompletionParams
IpxCreateAdapterConfigurationPort
IpxDeleteAdapterConfigurationPort
IpxGetOverlappedResult
IpxGetQueuedAdapterConfigurationStatus
IpxGetQueuedCompletionStatus
IpxPostQueuedCompletionStatus
IpxRecvPacket
IpxSendPacket
IpxWanCreateAdapterConfigurationPort
IpxWanQueryInactivityTimer
IpxWanSetAdapterConfiguration
IsAccelerator
IsAsyncMoniker
IsBadBoundedStringPtr
IsBadCodePtr
IsBadHugeReadPtr
IsBadHugeWritePtr
IsBadReadPtr
IsBadStringPtrA
IsBadWritePtr
IsCharAlphaA
IsCharAlphaNumericA
IsCharLowerA
IsCharUpperA
IsChicago
IsChild
IsClipboardFormatAvailable
IsColorProfileTagPresent
IsColorProfileValid
IsDBCSLeadByte
IsDBCSLeadByteEx
IsDebuggerPresent
IsDialogMessageA
IsDlgButtonChecked
IsEqualGUID
IsHostInProxyBypassList
IsIconic
IsLoggingEnabledA
IsMenu
IsPenEvent
IsPixelFormatValid
IsProcessorFeaturePresent
IsRectEmpty
IsTextUnicode
IsTokenRestricted
IsUserAdmin
IsValidAcl
IsValidCodePage
IsValidIid
IsValidInterface
IsValidLocale
IsValidPtrIn
IsValidPtrOut
IsValidSecurityDescriptor
IsValidSid
IsValidURL
IsWindow
IsWindowEnabled
IsWindowUnicode
IsWindowVisible
IsZoomed
K32Thk1632Epilog
K32Thk1632Prolog
KeyDown
KillSystemTimer
KillTimer
LBItemFromPt
LCMapStringA
LHashValOfNameSysA
LPSAFEARRAY_Marshal
LPSAFEARRAY_Size
LPSAFEARRAY_Unmarshal
LPSAFEARRAY_UserFree
LPSAFEARRAY_UserMarshal
LPSAFEARRAY_UserSize
LPSAFEARRAY_UserUnmarshal
LPropCompareProp
LPtoDP
LSEnumProviders
LSFreeHandle
LSGetMessage
LSInstall
LSLicenseUnitsGet
LSLicenseUnitsSet
LSQuery
LSRelease
LSRequest
LSUpdate
LZClose
LZCopy
LZDone
LZInit
LZOpenFileA
LZRead
LZSeek
LZStart
LateAllocateSurfaceMem
LaunchWizard
LdapDllInit
LeaveCriticalSection
LibMain
LineDDA
LineTo
LoadAcceleratorsA
LoadAlterBitmap
LoadBitmapA
LoadCursorA
LoadCursorFromFileA
LoadIFilter
LoadIconA
LoadImageA
LoadKeyboardLayoutA
LoadLibraryA
LoadLibraryExA
LoadMenuA
LoadMenuIndirectA
LoadModule
LoadPerfCounterTextStringsA
LoadPrinterDriver
LoadPwdDLL
LoadRegTypeLib
LoadResource
LoadStringA
LoadTypeLib
LoadTypeLibEx
LoadUrlCacheContent
LocalAlloc
LocalCompact
LocalFileTimeToFileTime
LocalFlags
LocalFree
LocalHandle
LocalLock
LocalReAlloc
LocalShrink
LocalSize
LocalUnlock
LocateCatalogsA
LockFile
LockFileEx
LockResource
LockServiceDatabase
LockWindowUpdate
LockWorkStation
LogErrorA
LogEventA
LoginCabinet
LogonUserA
LookUpStringInTable
LookupAccountNameA
LookupAccountSidA
LookupIconIdFromDirectory
LookupIconIdFromDirectoryEx
LookupPrivilegeDisplayNameA
LookupPrivilegeNameA
LookupPrivilegeValueA
LookupSecurityDescriptorPartsA
LpValFindProp
LresultFromObject
LsaAddAccountRights
LsaAddPrivilegesToAccount
LsaClearAuditLog
LsaClose
LsaCreateAccount
LsaCreateSecret
LsaCreateTrustedDomain
LsaCreateTrustedDomainEx
LsaDelete
LsaDeleteTrustedDomain
LsaEnumerateAccountRights
LsaEnumerateAccounts
LsaEnumerateAccountsWithUserRight
LsaEnumeratePrivileges
LsaEnumeratePrivilegesOfAccount
LsaEnumerateTrustedDomains
LsaEnumerateTrustedDomainsEx
LsaFreeMemory
LsaGetQuotasForAccount
LsaGetSystemAccessAccount
LsaGetUserName
LsaICLookupNames
LsaICLookupSids
LsaIGetTrustedDomainAuthInfoBlobs
LsaISetTrustedDomainAuthInfoBlobs
LsaLookupNames
LsaLookupPrivilegeDisplayName
LsaLookupPrivilegeName
LsaLookupPrivilegeValue
LsaLookupSids
LsaNtStatusToWinError
LsaOpenAccount
LsaOpenPolicy
LsaOpenSecret
LsaOpenTrustedDomain
LsaQueryDomainInformationPolicy
LsaQueryInfoTrustedDomain
LsaQueryInformationPolicy
LsaQueryLocalInformationPolicy
LsaQuerySecret
LsaQuerySecurityObject
LsaQueryTrustedDomainInfo
LsaQueryTrustedDomainInfoByName
LsaRemoveAccountRights
LsaRemovePrivilegesFromAccount
LsaRetrievePrivateData
LsaSetDomainInformationPolicy
LsaSetInformationPolicy
LsaSetInformationTrustedDomain
LsaSetLocalInformationPolicy
LsaSetQuotasForAccount
LsaSetSecret
LsaSetSecurityObject
LsaSetSystemAccessAccount
LsaSetTrustedDomainInfoByName
LsaSetTrustedDomainInformation
LsaStorePrivateData
Lz_Bump
Lz_Close
Lz_Init
Lz_NextToken
MAPIAdminProfiles
MAPIAllocateBuffer
MAPIAllocateMore
MAPIDeinitIdle
MAPIFreeBuffer
MAPIGetDefaultMalloc
MAPIInitIdle
MAPIInitialize
MAPILogonEx
MAPIOpenFormMgr
MAPIOpenLocalFormContainer
MAPIUninitialize
MDICreateDecompressionGlobal
MDIDecompressGlobal
MDIDestroyDecompressionGlobal
MDIResetDecompressionGlobal
MIDL_user_allocate
MIDL_wchar_strcpy
MIDL_wchar_strlen
MIMEAssociationDialogA
MMCFreeNotifyHandle
MMCIsMTNodeValid
MMCPropPageCallback
MMCPropertyChangeNotify
MNLS_MultiByteToWideChar
MNLS_WideCharToMultiByte
MQBeginTransaction
MQCloseCursor
MQCloseQueue
MQCreateCursor
MQCreateInternalCert
MQCreateQueue
MQDeleteInternalCert
MQDeleteQueue
MQFreeMemory
MQFreeSecurityContext
MQGetInternalCert
MQGetInternalCertificate
MQGetMachineProperties
MQGetQueueProperties
MQGetQueueSecurity
MQGetSecurityContext
MQGetUserCerts
MQHandleToFormatName
MQInstanceToFormatName
MQLocateBegin
MQLocateEnd
MQLocateNext
MQOpenQueue
MQPathNameToFormatName
MQPurgeQueue
MQReceiveMessage
MQRegisterUserCert
MQRemoveUserCert
MQSendMessage
MQSetQueueProperties
MQSetQueueSecurity
MTSCreateActivity
MakeAbsoluteSD
MakeDragList
MakeSelfRelativeSD
MakeSureDirectoryPathExists
ManageGroups
ManageSources
ManageTests
MapAndLoad
MapDebugInformation
MapDialogRect
MapFileAndCheckSumA
MapGenericMask
MapLS
MapSL
MapSLFix
MapStorageSCode
MapViewOfFile
MapViewOfFileEx
MapViewOfFileVlm
MapVirtualKeyA
MapVirtualKeyExA
MapWindowPoints
MarkImageAsRunFromSwap
MaskBlt
MemoryInitialize
MenuHelp
MenuItemFromPoint
MesBufferHandleReset
MesDecodeBufferHandleCreate
MesDecodeIncrementalHandleCreate
MesEncodeDynBufferHandleCreate
MesEncodeFixedBufferHandleCreate
MesEncodeIncrementalHandleCreate
MesHandleFree
MesIncrementalHandleReset
MesInqProcEncodingId
MessageBeep
MessageBoxA
MessageBoxExA
MessageBoxIndirectA
MetricScalePenData
MigrateAllDrivers
MigrateMidiUser
MigrateSoundEvents
MigrateWinsockConfiguration
MkParseDisplayName
MkParseDisplayNameEx
ModifyMenuA
ModifyWorldTransform
Module32First
Module32Next
MonikerCommonPrefixWith
MonikerRelativePathTo
MonitorFromPoint
MonitorFromRect
MonitorFromWindow
MountNtmsMedia
MouseDown
MouseLoc
MouseUp
MoveClusterGroup
MoveFileA
MoveFileExA
MoveFileWithProgressA
MoveToEx
MoveToNtmsMediaPool
MoveWindow
MprAdminBufferFree
MprAdminConnectionClearStats
MprAdminConnectionEnum
MprAdminConnectionGetInfo
MprAdminGetErrorString
MprAdminGetPDCServer
MprAdminInterfaceConnect
MprAdminInterfaceCreate
MprAdminInterfaceDelete
MprAdminInterfaceDisconnect
MprAdminInterfaceEnum
MprAdminInterfaceGetCredentials
MprAdminInterfaceGetHandle
MprAdminInterfaceGetInfo
MprAdminInterfaceQueryUpdateResult
MprAdminInterfaceSetCredentials
MprAdminInterfaceSetInfo
MprAdminInterfaceTransportAdd
MprAdminInterfaceTransportGetInfo
MprAdminInterfaceTransportRemove
MprAdminInterfaceTransportSetInfo
MprAdminInterfaceUpdatePhonebookInfo
MprAdminInterfaceUpdateRoutes
MprAdminIsServiceRunning
MprAdminMIBBufferFree
MprAdminMIBEntryCreate
MprAdminMIBEntryDelete
MprAdminMIBEntryGet
MprAdminMIBEntryGetFirst
MprAdminMIBEntryGetNext
MprAdminMIBEntrySet
MprAdminMIBServerConnect
MprAdminMIBServerDisconnect
MprAdminPortClearStats
MprAdminPortDisconnect
MprAdminPortEnum
MprAdminPortGetInfo
MprAdminPortReset
MprAdminServerConnect
MprAdminServerDisconnect
MprAdminServerGetInfo
MprAdminTransportGetInfo
MprAdminTransportSetInfo
MprAdminUserGetInfo
MprAdminUserSetInfo
MprConfigBufferFree
MprConfigInterfaceCreate
MprConfigInterfaceDelete
MprConfigInterfaceEnum
MprConfigInterfaceGetHandle
MprConfigInterfaceGetInfo
MprConfigInterfaceSetInfo
MprConfigInterfaceTransportAdd
MprConfigInterfaceTransportEnum
MprConfigInterfaceTransportGetHandle
MprConfigInterfaceTransportGetInfo
MprConfigInterfaceTransportRemove
MprConfigInterfaceTransportSetInfo
MprConfigServerBackup
MprConfigServerConnect
MprConfigServerDisconnect
MprConfigServerGetInfo
MprConfigServerRestore
MprConfigTransportCreate
MprConfigTransportDelete
MprConfigTransportEnum
MprConfigTransportGetHandle
MprConfigTransportGetInfo
MprConfigTransportSetInfo
MprInfoBlockAdd
MprInfoBlockFind
MprInfoBlockRemove
MprInfoBlockSet
MprInfoCreate
MprInfoDelete
MprInfoDuplicate
MprInfoRemoveAll
MprSetupProtocolEnum
MprSetupProtocolFree
MsgWaitForMultipleObjects
MsgWaitForMultipleObjectsEx
Msr_Control
Msr_Dump
Msr_DumpStats
Msr_Init
Msr_Integer
Msr_Note
Msr_Register
Msr_Reset
Msr_Start
Msr_Stop
Msr_Terminate
MulDiv
MultiByteToUnicode
MultiByteToWideChar
MultiSzFromSearchControl
MultinetGetConnectionPerformanceA
MultinetGetErrorTextA
MyFree
MyGetFileTitle
MyMalloc
MyRealloc
NDRCContextBinding
NDRCContextMarshall
NDRCContextUnmarshall
NDRSContextMarshall
NDRSContextMarshallEx
NDRSContextUnmarshall
NDRSContextUnmarshallEx
NDRcopy
NDdeGetErrorStringA
NDdeGetShareSecurityA
NDdeGetTrustedShareA
NDdeIsValidAppTopicListA
NDdeIsValidShareNameA
NDdeSetShareSecurityA
NDdeSetTrustedShareA
NDdeShareAddA
NDdeShareDelA
NDdeShareEnumA
NDdeShareGetInfoA
NDdeShareSetInfoA
NDdeSpecialCommandA
NDdeTrustedShareEnumA
NFMDestroyContext
NFMInitializeContext
NFM_Decompress
NFM_Prepare
NPLoadNameSpaces
NdrAllocate
NdrAsyncServerCall
NdrAsyncStubCall
NdrByteCountPointerBufferSize
NdrByteCountPointerFree
NdrByteCountPointerMarshall
NdrByteCountPointerUnmarshall
NdrCStdStubBuffer2_Release
NdrCStdStubBuffer_Release
NdrClearOutParameters
NdrClientContextMarshall
NdrClientContextUnmarshall
NdrClientInitialize
NdrClientInitializeNew
NdrComplexArrayBufferSize
NdrComplexArrayFree
NdrComplexArrayMarshall
NdrComplexArrayMemorySize
NdrComplexArrayUnmarshall
NdrComplexStructBufferSize
NdrComplexStructFree
NdrComplexStructMarshall
NdrComplexStructMemorySize
NdrComplexStructUnmarshall
NdrConformantArrayBufferSize
NdrConformantArrayFree
NdrConformantArrayMarshall
NdrConformantArrayMemorySize
NdrConformantArrayUnmarshall
NdrConformantStringBufferSize
NdrConformantStringMarshall
NdrConformantStringMemorySize
NdrConformantStringUnmarshall
NdrConformantStructBufferSize
NdrConformantStructFree
NdrConformantStructMarshall
NdrConformantStructMemorySize
NdrConformantStructUnmarshall
NdrConformantVaryingArrayBufferSize
NdrConformantVaryingArrayFree
NdrConformantVaryingArrayMarshall
NdrConformantVaryingArrayMemorySize
NdrConformantVaryingArrayUnmarshall
NdrConformantVaryingStructBufferSize
NdrConformantVaryingStructFree
NdrConformantVaryingStructMarshall
NdrConformantVaryingStructMemorySize
NdrConformantVaryingStructUnmarshall
NdrContextHandleSize
NdrConvert
NdrConvert2
NdrDllCanUnloadNow
NdrDllGetClassObject
NdrDllRegisterProxy
NdrDllUnregisterProxy
NdrEncapsulatedUnionBufferSize
NdrEncapsulatedUnionFree
NdrEncapsulatedUnionMarshall
NdrEncapsulatedUnionMemorySize
NdrEncapsulatedUnionUnmarshall
NdrFixedArrayBufferSize
NdrFixedArrayFree
NdrFixedArrayMarshall
NdrFixedArrayMemorySize
NdrFixedArrayUnmarshall
NdrFreeBuffer
NdrFullPointerFree
NdrFullPointerInsertRefId
NdrFullPointerQueryPointer
NdrFullPointerQueryRefId
NdrFullPointerXlatFree
NdrFullPointerXlatInit
NdrGetBuffer
NdrGetDcomProtocolVersion
NdrGetPartialBuffer
NdrGetPipeBuffer
NdrHardStructBufferSize
NdrHardStructFree
NdrHardStructMarshall
NdrHardStructMemorySize
NdrHardStructUnmarshall
NdrInterfacePointerBufferSize
NdrInterfacePointerFree
NdrInterfacePointerMarshall
NdrInterfacePointerMemorySize
NdrInterfacePointerUnmarshall
NdrIsAppDoneWithPipes
NdrMapCommAndFaultStatus
NdrMarkNextActivePipe
NdrMesSimpleTypeAlignSize
NdrMesSimpleTypeDecode
NdrMesSimpleTypeEncode
NdrMesTypeAlignSize
NdrMesTypeDecode
NdrMesTypeEncode
NdrNonConformantStringBufferSize
NdrNonConformantStringMarshall
NdrNonConformantStringMemorySize
NdrNonConformantStringUnmarshall
NdrNonEncapsulatedUnionBufferSize
NdrNonEncapsulatedUnionFree
NdrNonEncapsulatedUnionMarshall
NdrNonEncapsulatedUnionMemorySize
NdrNonEncapsulatedUnionUnmarshall
NdrNsGetBuffer
NdrNsSendReceive
NdrOleAllocate
NdrOleFree
NdrPipePull
NdrPipePush
NdrPipeSendReceive
NdrPipesDone
NdrPipesInitialize
NdrPointerBufferSize
NdrPointerFree
NdrPointerMarshall
NdrPointerMemorySize
NdrPointerUnmarshall
NdrProxyErrorHandler
NdrProxyFreeBuffer
NdrProxyGetBuffer
NdrProxyInitialize
NdrProxySendReceive
NdrRpcSmClientAllocate
NdrRpcSmClientFree
NdrRpcSmSetClientToOsf
NdrRpcSsDefaultAllocate
NdrRpcSsDefaultFree
NdrRpcSsDisableAllocate
NdrRpcSsEnableAllocate
NdrSendReceive
NdrServerCall
NdrServerCall2
NdrServerContextMarshall
NdrServerContextUnmarshall
NdrServerInitialize
NdrServerInitializeMarshall
NdrServerInitializeNew
NdrServerInitializePartial
NdrServerInitializeUnmarshall
NdrServerMarshall
NdrServerUnmarshall
NdrSimpleStructBufferSize
NdrSimpleStructFree
NdrSimpleStructMarshall
NdrSimpleStructMemorySize
NdrSimpleStructUnmarshall
NdrSimpleTypeMarshall
NdrSimpleTypeUnmarshall
NdrStubCall
NdrStubCall2
NdrStubForwardingFunction
NdrStubGetBuffer
NdrStubInitialize
NdrStubInitializeMarshall
NdrUserMarshalBufferSize
NdrUserMarshalFree
NdrUserMarshalMarshall
NdrUserMarshalMemorySize
NdrUserMarshalSimpleTypeConvert
NdrUserMarshalUnmarshall
NdrVaryingArrayBufferSize
NdrVaryingArrayFree
NdrVaryingArrayMarshall
NdrVaryingArrayMemorySize
NdrVaryingArrayUnmarshall
NdrXmitOrRepAsBufferSize
NdrXmitOrRepAsFree
NdrXmitOrRepAsMarshall
NdrXmitOrRepAsMemorySize
NdrXmitOrRepAsUnmarshall
NdrpSetRpcSsDefaults
NetAccessAdd
NetAccessCheck
NetAccessDel
NetAccessEnum
NetAccessGetInfo
NetAccessGetUserPerms
NetAccessSetInfo
NetAlertRaise
NetAlertRaiseEx
NetApiBufferAllocate
NetApiBufferFree
NetApiBufferReallocate
NetApiBufferSize
NetAuditClear
NetAuditRead
NetAuditWrite
NetBrowserStatisticsGet
NetConfigGet
NetConfigGetAll
NetConfigSet
NetConnectionEnum
NetDfsAdd
NetDfsEnum
NetDfsGetInfo
NetDfsManagerGetConfigInfo
NetDfsMove
NetDfsRemove
NetDfsRename
NetDfsSetInfo
NetEnumerateTrustedDomains
NetErrorLogClear
NetErrorLogRead
NetErrorLogWrite
NetFileClose
NetFileClose2
NetFileEnum
NetFileGetInfo
NetGetAnyDCName
NetGetDCName
NetGetDisplayInformationIndex
NetGroupAdd
NetGroupAddUser
NetGroupDel
NetGroupDelUser
NetGroupEnum
NetGroupGetInfo
NetGroupGetUsers
NetGroupSetInfo
NetGroupSetUsers
NetLocalGroupAdd
NetLocalGroupAddMember
NetLocalGroupAddMembers
NetLocalGroupDel
NetLocalGroupDelMember
NetLocalGroupDelMembers
NetLocalGroupEnum
NetLocalGroupGetInfo
NetLocalGroupGetMembers
NetLocalGroupSetInfo
NetLocalGroupSetMembers
NetLogonSetServiceBits
NetMessageBufferSend
NetMessageNameAdd
NetMessageNameDel
NetMessageNameEnum
NetMessageNameGetInfo
NetQueryDisplayInformation
NetRemoteComputerSupports
NetRemoteTOD
NetReplExportDirAdd
NetReplExportDirDel
NetReplExportDirEnum
NetReplExportDirGetInfo
NetReplExportDirLock
NetReplExportDirSetInfo
NetReplExportDirUnlock
NetReplGetInfo
NetReplImportDirAdd
NetReplImportDirDel
NetReplImportDirEnum
NetReplImportDirGetInfo
NetReplImportDirLock
NetReplImportDirUnlock
NetReplSetInfo
NetScheduleJobAdd
NetScheduleJobDel
NetScheduleJobEnum
NetScheduleJobGetInfo
NetSecurityGetInfo
NetServerComputerNameAdd
NetServerComputerNameDel
NetServerDiskEnum
NetServerEnum
NetServerEnumEx
NetServerGetInfo
NetServerSetInfo
NetServerTransportAdd
NetServerTransportAddEx
NetServerTransportDel
NetServerTransportEnum
NetServiceControl
NetServiceEnum
NetServiceGetInfo
NetServiceInstall
NetSessionDel
NetSessionEnum
NetSessionGetInfo
NetShareAdd
NetShareCheck
NetShareDel
NetShareDelSticky
NetShareEnum
NetShareEnumSticky
NetShareGetInfo
NetShareSetInfo
NetStatisticsGet
NetUseAdd
NetUseDel
NetUseEnum
NetUseGetInfo
NetUserAdd
NetUserChangePassword
NetUserDel
NetUserEnum
NetUserGetGroups
NetUserGetInfo
NetUserGetLocalGroups
NetUserModalsGet
NetUserModalsSet
NetUserSetGroups
NetUserSetInfo
NetWkstaGetInfo
NetWkstaSetInfo
NetWkstaTransportAdd
NetWkstaTransportDel
NetWkstaTransportEnum
NetWkstaUserEnum
NetWkstaUserGetInfo
NetWkstaUserSetInfo
NetapipBufferAllocate
Netbios
NetpAccessCheck
NetpAccessCheckAndAudit
NetpAllocConfigName
NetpAllocStrFromStr
NetpAllocStrFromWStr
NetpAllocTStrFromString
NetpAllocWStrFromStr
NetpAllocWStrFromWStr
NetpApiStatusToNtStatus
NetpAssertFailed
NetpCloseConfigData
NetpCopyStringToBuffer
NetpCreateSecurityObject
NetpDbgDisplayServerInfo
NetpDeleteSecurityObject
NetpGetComputerName
NetpGetConfigBool
NetpGetConfigDword
NetpGetConfigTStrArray
NetpGetConfigValue
NetpGetDomainName
NetpGetFileSecurity
NetpGetPrivilege
NetpHexDump
NetpInitOemString
NetpIsRemote
NetpIsUncComputerNameValid
NetpLocalTimeZoneOffset
NetpLogonPutUnicodeString
NetpNetBiosAddName
NetpNetBiosCall
NetpNetBiosDelName
NetpNetBiosGetAdapterNumbers
NetpNetBiosHangup
NetpNetBiosReceive
NetpNetBiosReset
NetpNetBiosSend
NetpNetBiosStatusToApiStatus
NetpNtStatusToApiStatus
NetpOpenConfigData
NetpPackString
NetpReleasePrivilege
NetpSetConfigBool
NetpSetConfigDword
NetpSetConfigTStrArray
NetpSetFileSecurity
NetpSmbCheck
NetpStringToNetBiosName
NetpTStrArrayEntryCount
NetpwNameCanonicalize
NetpwNameCompare
NetpwNameValidate
NetpwPathCanonicalize
NetpwPathCompare
NetpwPathType
NlBindingAddServerToCache
NlBindingRemoveServerFromCache
NotfDeliverNotification
NotifyBootConfigStatus
NotifyCallbackData
NotifyChangeEventLog
NotifyWinEvent
NtAcsLan
OACreateTypeLib2
OBJECT_INQ_FN
OaBuildVersion
ObjectCloseAuditAlarmA
ObjectDeleteAuditAlarmA
ObjectFromLresult
ObjectOpenAuditAlarmA
ObjectPrivilegeAuditAlarmA
ObtainUserAgentString
OemKeyScan
OemToCharA
OemToCharBuffA
OfflineClusterGroup
OfflineClusterResource
OffsetClipRgn
OffsetPenData
OffsetRect
OffsetRgn
OffsetViewportOrgEx
OffsetWindowOrgEx
OleBuildVersion
OleConvertIStorageToOLESTREAM
OleConvertIStorageToOLESTREAMEx
OleConvertOLESTREAMToIStorage
OleConvertOLESTREAMToIStorageEx
OleCreate
OleCreateDefaultHandler
OleCreateEmbeddingHelper
OleCreateEx
OleCreateFontIndirect
OleCreateFromData
OleCreateFromDataEx
OleCreateFromFile
OleCreateFromFileEx
OleCreateLink
OleCreateLinkEx
OleCreateLinkFromData
OleCreateLinkFromDataEx
OleCreateLinkToFile
OleCreateLinkToFileEx
OleCreateMenuDescriptor
OleCreatePictureIndirect
OleCreatePropertyFrame
OleCreatePropertyFrameIndirect
OleCreateStaticFromData
OleDestroyMenuDescriptor
OleDoAutoConvert
OleDraw
OleDuplicateData
OleFlushClipboard
OleGetAutoConvert
OleGetClipboard
OleGetIconOfClass
OleGetIconOfFile
OleIconToCursor
OleInitialize
OleIsCurrentClipboard
OleIsRunning
OleLoad
OleLoadFromStream
OleLoadPicture
OleLoadPictureEx
OleLoadPictureFile
OleLoadPictureFileEx
OleLoadPicturePath
OleLockRunning
OleMetafilePictFromIconAndLabel
OleNoteObjectVisible
OleQueryCreateFromData
OleQueryLinkFromData
OleRegEnumFormatEtc
OleRegEnumVerbs
OleRegGetMiscStatus
OleRegGetUserType
OleRun
OleSave
OleSavePictureFile
OleSaveToStream
OleSaveToStreamEx
OleSetAutoConvert
OleSetClipboard
OleSetContainedObject
OleSetMenuDescriptor
OleTranslateAccelerator
OleTranslateColor
OleUIAddVerbMenu
OleUIAddVerbMenuA
OleUIBusy
OleUIBusyA
OleUICanConvertOrActivateAs
OleUIChangeIcon
OleUIChangeIconA
OleUIChangeSourceA
OleUIConvert
OleUIConvertA
OleUIEditLinks
OleUIEditLinksA
OleUIInsertObject
OleUIInsertObjectA
OleUIObjectPropertiesA
OleUIPasteSpecial
OleUIPasteSpecialA
OleUIUpdateLinks
OleUIUpdateLinksA
OleUninitialize
OnlineClusterGroup
OnlineClusterResource
OpenAndMapFileForRead
OpenBackupEventLogA
OpenClipboard
OpenCluster
OpenClusterGroup
OpenClusterNetInterface
OpenClusterNetwork
OpenClusterNode
OpenClusterResource
OpenColorProfileA
OpenDesktopA
OpenDriver
OpenEventA
OpenEventLogA
OpenFile
OpenFileMappingA
OpenIMsgOnIStg
OpenIMsgSession
OpenIcon
OpenInputDesktop
OpenJobObjectA
OpenMutexA
OpenNtmsNotification
OpenNtmsSessionA
OpenOrCreateStream
OpenPrinterA
OpenProcess
OpenProcessToken
OpenProfileUserMapping
OpenRawA
OpenSCManagerA
OpenSemaphoreA
OpenServiceA
OpenStream
OpenStreamOnFile
OpenThreadToken
OpenTnefStream
OpenTnefStreamEx
OpenWaitableTimerA
OpenWindowStationA
OssX509SpcIndirectDataContentDecode
OssX509SpcIndirectDataContentEncode
OutOfMemory
OutputDebugStringA
PackDDElParam
PageSetupDlgA
PaintDesktop
PaintRgn
ParseX509EncodedCertificateForListBoxEntry
PatBlt
PathAddBackslashA
PathAddExtensionA
PathAppendA
PathBuildRootA
PathCanonicalizeA
PathCombineA
PathCommonPrefixA
PathCompactPathA
PathCompactPathExA
PathCreateFromUrlA
PathFileExistsA
PathFindExtensionA
PathFindFileNameA
PathFindNextComponentA
PathFindOnPathA
PathGetArgsA
PathGetCharTypeA
PathGetDriveNumberA
PathIsContentTypeA
PathIsDirectoryA
PathIsFileSpecA
PathIsPrefixA
PathIsRelativeA
PathIsRootA
PathIsSameRootA
PathIsSystemFolderA
PathIsUNCA
PathIsUNCServerA
PathIsUNCServerShareA
PathIsURLA
PathMakePrettyA
PathMakeSystemFolderA
PathMatchSpecA
PathParseIconLocationA
PathQuoteSpacesA
PathRelativePathToA
PathRemoveArgsA
PathRemoveBackslashA
PathRemoveBlanksA
PathRemoveExtensionA
PathRemoveFileSpecA
PathRenameExtensionA
PathSearchAndQualifyA
PathSetDlgItemPathA
PathSkipRootA
PathStripPathA
PathStripToRootA
PathToRegion
PathUnmakeSystemFolderA
PathUnquoteSpacesA
PauseClusterNode
PdhAddCounterA
PdhBrowseCountersA
PdhCalculateCounterFromRawValue
PdhCloseLog
PdhCloseQuery
PdhCollectQueryData
PdhCollectQueryDataEx
PdhComputeCounterStatistics
PdhConnectMachineA
PdhDecodeWmiPathA
PdhEncodeWmiPathA
PdhEnumMachinesA
PdhEnumObjectItemsA
PdhEnumObjectsA
PdhExpandCounterPathA
PdhFormatFromRawValue
PdhGetCounterInfoA
PdhGetCounterTimeBase
PdhGetDataSourceTimeRangeA
PdhGetDefaultPerfCounterA
PdhGetDefaultPerfObjectA
PdhGetDllVersion
PdhGetFormattedCounterArrayA
PdhGetFormattedCounterValue
PdhGetLogFileSize
PdhGetRawCounterArrayA
PdhGetRawCounterValue
PdhIsRealTimeQuery
PdhLogServiceCommandA
PdhLogServiceControlA
PdhLookupPerfIndexByNameA
PdhLookupPerfNameByIndexA
PdhMakeCounterPathA
PdhOpenLogA
PdhOpenQueryA
PdhParseCounterPathA
PdhParseInstanceNameA
PdhReadRawLogRecord
PdhRemoveCounter
PdhSelectDataSourceA
PdhSetCounterScaleFactor
PdhSetQueryTimeRange
PdhUpdateLogA
PdhValidatePathA
PdhVbAddCounter
PdhVbCreateCounterPathList
PdhVbGetCounterPathElements
PdhVbGetCounterPathFromList
PdhVbGetDoubleCounterValue
PdhVbGetOneCounterPath
PdhVbIsGoodStatus
PdhVbOpenQuery
PeekConsoleInputA
PeekMessageA
PeekNamedPipe
PeekPenInput
PenDataFromBuffer
PenDataToBuffer
Pie
PixelFormatDescriptorFromDc
PlayEnhMetaFile
PlayEnhMetaFileRecord
PlayGdiScriptOnPrinterIC
PlayMetaFile
PlayMetaFileRecord
PlaySoundA
PlgBlt
PolyBezier
PolyBezierTo
PolyDraw
PolyPatBlt
PolyPolygon
PolyPolyline
PolyTextOutA
Polygon
Polyline
PolylineTo
PostComponentError
PostMessageA
PostODBCComponentError
PostODBCError
PostQueuedCompletionStatus
PostQuitMessage
PostThreadMessageA
PpropFindProp
PrepareTape
PrintDlgA
PrinterMessageBoxA
PrinterProperties
PrivilegeCheck
PrivilegedServiceAuditAlarmA
Process32First
Process32Next
ProcessHRC
ProgIDFromCLSID
PropCopyMore
PropStgNameToFmtId
PropSysAllocString
PropSysFreeString
PropVariantClear
PropVariantCopy
PropVariantToAdsType
PropertySheetA
PtInRect
PtInRegion
PtVisible
PulseEvent
PurgeComm
QueryDosDeviceA
QueryInformationJobObject
QueryMultiSzValueToArray
QueryPathOfRegTypeLib
QueryPerformanceCounter
QueryPerformanceFrequency
QueryRecoveryAgentsA
QueryRegistryValue
QueryRemoteFonts
QueryServiceConfig2A
QueryServiceConfigA
QueryServiceLockStatusA
QueryServiceObjectSecurity
QueryServiceStatus
QuerySpoolMode
QueryWin31IniFilesMappedToRegistry
QueryWindows31FilesMigration
QueueUserAPC
QueueWorkItem
ROUTINE
RTFSync
RaiseException
RasAdminCompressPhoneNumber
RasAdminDLLInit
RasAdminFreeBuffer
RasAdminGetErrorString
RasAdminGetUserAccountServer
RasAdminGetUserParms
RasAdminPortClearStatistics
RasAdminPortDisconnect
RasAdminPortEnum
RasAdminPortGetInfo
RasAdminServerGetInfo
RasAdminSetUserParms
RasAdminUserGetInfo
RasAdminUserSetInfo
RasAutodialAddressToNetwork
RasAutodialDisableDlgA
RasAutodialEntryToNetwork
RasAutodialQueryDlgA
RasConnectionNotificationA
RasCreatePhonebookEntryA
RasDeleteEntryA
RasDialA
RasDialDlgA
RasDialWow
RasEditPhonebookEntryA
RasEntryDlgA
RasEnumAutodialAddressesA
RasEnumConnectionsA
RasEnumConnectionsWow
RasEnumDevicesA
RasEnumEntriesA
RasEnumEntriesWow
RasGetAutodialAddressA
RasGetAutodialEnableA
RasGetAutodialParamA
RasGetConnectResponse
RasGetConnectStatusA
RasGetConnectStatusWow
RasGetCountryInfoA
RasGetCredentialsA
RasGetEntryDialParamsA
RasGetEntryPropertiesA
RasGetErrorStringA
RasGetErrorStringWow
RasGetHport
RasGetProjectionInfoA
RasGetSubEntryHandleA
RasGetSubEntryPropertiesA
RasHangUpA
RasHangUpWow
RasIsRouterConnection
RasMonitorDlgA
RasPhonebookDlgA
RasRenameEntryA
RasSetAutodialAddressA
RasSetAutodialEnableA
RasSetAutodialParamA
RasSetCredentialsA
RasSetEntryDialParamsA
RasSetEntryPropertiesA
RasSetOldPassword
RasSetSubEntryPropertiesA
RasValidateEntryNameA
RatingAccessDeniedDialog
RatingAccessDeniedDialog2
RatingAddPropertyPages
RatingCheckUserAccess
RatingEnable
RatingEnabledQuery
RatingFreeDetails
RatingInit
RatingObtainCancel
RatingObtainQuery
RatingSetupUI
RawImageClose
RawImageGetData
RawImageGetRow
ReBaseImage
ReadAsciiOrUnicodeTextFile
ReadClassStg
ReadClassStm
ReadConsoleA
ReadConsoleInputA
ReadConsoleInputExA
ReadConsoleOutputA
ReadConsoleOutputAttribute
ReadConsoleOutputCharacterA
ReadEventLogA
ReadFile
ReadFileEx
ReadFileScatter
ReadFileVlm
ReadFmtUserTypeStg
ReadHWL
ReadInt
ReadOleStg
ReadPrinter
ReadProcessMemory
ReadProcessMemoryVlm
ReadRaw
ReadStringStream
ReadUrlCacheEntryStream
RealChildWindowFromPoint
RealGetWindowClassA
RealScreenSaverProc
RealShellExecuteA
RealShellExecuteExA
RealizePalette
RealizePaletteNow
ReallocADsMem
ReallocADsStr
RectInRegion
RectVisible
Rectangle
RedisplayPenData
RedrawWindow
RefreshInstalledTestList
RegCloseKey
RegConnectRegistryA
RegCreateKeyA
RegCreateKeyExA
RegCreateKeyExU
RegDeleteKeyA
RegDeleteValueA
RegDeleteValueU
RegEnumKeyA
RegEnumKeyExA
RegEnumValueA
RegEnumValueU
RegFlushKey
RegGetKeySecurity
RegLoadKeyA
RegNotifyChangeKeyValue
RegOpenKeyA
RegOpenKeyExA
RegOverridePredefKey
RegQueryInfoKeyA
RegQueryInfoKeyU
RegQueryMultipleValuesA
RegQueryValueA
RegQueryValueExA
RegQueryValueExU
RegReplaceKeyA
RegRestoreKeyA
RegSaveKeyA
RegSetKeySecurity
RegSetValueA
RegSetValueExA
RegSetValueExU
RegUnLoadKeyA
RegenerateUserEnvironment
RegisterActiveObject
RegisterAllServers
RegisterBindStatusCallback
RegisterCMMA
RegisterClassA
RegisterClassExA
RegisterClipboardFormatA
RegisterClusterNotify
RegisterConsoleVDM
RegisterDeviceNotificationA
RegisterDialogClasses
RegisterDragDrop
RegisterEventSourceA
RegisterFormatEnumerator
RegisterHotKey
RegisterMediaTypeClass
RegisterMediaTypes
RegisterServiceCtrlHandlerA
RegisterTypeLib
RegisterWaitForInputIdle
RegisterWindowMessageA
RegisterWowBaseHandlers
RegisterWowExec
RegistryDelnode
ReleaseBindInfo
ReleaseCapture
ReleaseDC
ReleaseMutex
ReleaseNtmsCleanerSlot
ReleaseSemaphore
ReleaseStaticEntries
ReleaseStgMedium
RemoveClusterResourceDependency
RemoveClusterResourceNode
RemoveDirectoryA
RemoveFontMemResourceEx
RemoveFontResourceA
RemoveFontResourceExA
RemoveMenu
RemovePenDataStrokes
RemovePrivateCvSymbolic
RemovePrivateCvSymbolicEx
RemovePropA
RemoveRelocations
Remove_Symbol
ReplaceTextA
ReplyMessage
ReportEventA
RequestWakeupLatency
ResUtilAddUnknownProperties
ResUtilDoIoctl
ResUtilDupParameterBlock
ResUtilDupString
ResUtilEnumPrivateProperties
ResUtilEnumProperties
ResUtilEnumResources
ResUtilFindDwordProperty
ResUtilFindSzProperty
ResUtilFreeParameterBlock
ResUtilGetAllProperties
ResUtilGetBinaryProperty
ResUtilGetBinaryValue
ResUtilGetDwordProperty
ResUtilGetDwordValue
ResUtilGetEnvironmentWithNetName
ResUtilGetMultiSzProperty
ResUtilGetPrivateProperties
ResUtilGetProperties
ResUtilGetPropertiesToParameterBlock
ResUtilGetProperty
ResUtilGetPropertySize
ResUtilGetResourceDependency
ResUtilGetResourceNameDependency
ResUtilGetSzProperty
ResUtilGetSzValue
ResUtilIsPathValid
ResUtilOpenDriver
ResUtilPropertyListFromParameterBlock
ResUtilResourceTypesEqual
ResUtilResourcesEqual
ResUtilSetBinaryValue
ResUtilSetDwordValue
ResUtilSetExpandSzValue
ResUtilSetMultiSzValue
ResUtilSetPrivatePropertyList
ResUtilSetPropertyParameterBlock
ResUtilSetPropertyTable
ResUtilSetSzValue
ResUtilStartResourceService
ResUtilStopResourceService
ResUtilStopService
ResUtilVerifyPrivatePropertyList
ResUtilVerifyPropertyTable
ResUtilVerifyResourceService
ResUtilVerifyService
ReserveNtmsCleanerSlot
ResetDCA
ResetEvent
ResetForRunList
ResetPrinterA
ResizePalette
ResizePenData
RestoreConnectionA0
RestoreDC
ResumeClusterNode
ResumeThread
RetreiveFileSecurity
RetrieveServiceConfig
RetrieveUrlCacheEntryFileA
RetrieveUrlCacheEntryStreamA
ReuseDDElParam
RevertToSelf 
RevokeActiveObject
RevokeBindStatusCallback
RevokeDragDrop
RevokeFormatEnumerator
Ring_Literal
Ring_Match
RoundRect
RouterAssert
RouterEntryDlgA
RouterGetErrorStringA
RouterLogDeregisterA
RouterLogEventA
RouterLogEventDataA
RouterLogEventStringA
RouterLogRegisterA
RpcAbortAsyncCall
RpcAsyncAbortCall
RpcAsyncCancelCall
RpcAsyncCompleteCall
RpcAsyncGetCallStatus
RpcAsyncInitializeHandle
RpcAsyncRegisterInfo
RpcBindingCopy
RpcBindingFree
RpcBindingFromStringBindingA
RpcBindingInqAuthClientA
RpcBindingInqAuthInfoA
RpcBindingInqAuthInfoExA
RpcBindingInqObject
RpcBindingInqOption
RpcBindingReset
RpcBindingServerFromClient
RpcBindingSetAuthInfoA
RpcBindingSetAuthInfoExA
RpcBindingSetObject
RpcBindingSetOption
RpcBindingToStringBindingA
RpcBindingVectorFree
RpcCancelAsyncCall
RpcCancelThread
RpcCompleteAsyncCall
RpcEpRegisterA
RpcEpRegisterNoReplaceA
RpcEpResolveBinding
RpcEpUnregister
RpcGetAsyncCallStatus
RpcIfIdVectorFree
RpcIfInqId
RpcImpersonateClient
RpcInitializeAsyncHandle
RpcMgmtBindingInqParameter
RpcMgmtBindingSetParameter
RpcMgmtEnableIdleCleanup
RpcMgmtEpEltInqBegin
RpcMgmtEpEltInqDone
RpcMgmtEpEltInqNextA
RpcMgmtEpUnregister
RpcMgmtInqComTimeout
RpcMgmtInqDefaultProtectLevel
RpcMgmtInqIfIds
RpcMgmtInqParameter
RpcMgmtInqServerPrincNameA
RpcMgmtInqStats
RpcMgmtIsServerListening
RpcMgmtSetAuthorizationFn
RpcMgmtSetCancelTimeout
RpcMgmtSetComTimeout
RpcMgmtSetParameter
RpcMgmtSetServerStackSize
RpcMgmtStatsVectorFree
RpcMgmtStopServerListening
RpcMgmtWaitServerListen
RpcNetworkInqProtseqsA
RpcNetworkIsProtseqValidA
RpcNsBindingExportA
RpcNsBindingImportBeginA
RpcNsBindingImportDone
RpcNsBindingImportNext
RpcNsBindingInqEntryNameA
RpcNsBindingLookupBeginA
RpcNsBindingLookupDone
RpcNsBindingLookupNext
RpcNsBindingSelect
RpcNsBindingUnexportA
RpcNsEntryExpandNameA
RpcNsEntryObjectInqBeginA
RpcNsEntryObjectInqDone
RpcNsEntryObjectInqNext
RpcNsGroupDeleteA
RpcNsGroupMbrAddA
RpcNsGroupMbrInqBeginA
RpcNsGroupMbrInqDone
RpcNsGroupMbrInqNextA
RpcNsGroupMbrRemoveA
RpcNsMgmtBindingUnexportA
RpcNsMgmtEntryCreateA
RpcNsMgmtEntryDeleteA
RpcNsMgmtEntryInqIfIdsA
RpcNsMgmtHandleSetExpAge
RpcNsMgmtInqExpAge
RpcNsMgmtSetExpAge
RpcNsProfileDeleteA
RpcNsProfileEltAddA
RpcNsProfileEltInqBeginA
RpcNsProfileEltInqDone
RpcNsProfileEltInqNextA
RpcNsProfileEltRemoveA
RpcObjectInqType
RpcObjectSetInqFn
RpcObjectSetType
RpcProtseqVectorFreeA
RpcRaiseException
RpcRegisterAsyncInfo
RpcRevertToSelf
RpcRevertToSelfEx
RpcServerInqBindings
RpcServerInqDefaultPrincNameA
RpcServerInqIf
RpcServerListen
RpcServerRegisterAuthInfoA
RpcServerRegisterIf
RpcServerRegisterIfEx
RpcServerTestCancel
RpcServerUnregisterIf
RpcServerUseAllProtseqs
RpcServerUseAllProtseqsEx
RpcServerUseAllProtseqsIf
RpcServerUseAllProtseqsIfEx
RpcServerUseProtseqA
RpcServerUseProtseqEpA
RpcServerUseProtseqEpExA
RpcServerUseProtseqExA
RpcServerUseProtseqIfA
RpcServerUseProtseqIfExA
RpcSmAllocate
RpcSmClientFree
RpcSmDestroyClientContext
RpcSmDisableAllocate
RpcSmEnableAllocate
RpcSmFree
RpcSmGetThreadHandle
RpcSmSetClientAllocFree
RpcSmSetThreadHandle
RpcSmSwapClientAllocFree
RpcSsAllocate
RpcSsDestroyClientContext
RpcSsDisableAllocate
RpcSsDontSerializeContext
RpcSsEnableAllocate
RpcSsFree
RpcSsGetThreadHandle
RpcSsSetClientAllocFree
RpcSsSetThreadHandle
RpcSsSwapClientAllocFree
RpcStringBindingComposeA
RpcStringBindingParseA
RpcStringFreeA
RpcTestCancel
RtlFillMemory
RtlMoveMemory
RtlUnwind
RtlZeroMemory
Rtl_Free
Rtl_Malloc
RtmAddRoute
RtmBlockConvertRoutesToStatic
RtmBlockDeleteRoutes
RtmBlockSetRouteEnable
RtmCloseEnumerationHandle
RtmCreateEnumerationHandle
RtmCreateRouteTable
RtmDeleteRoute
RtmDeleteRouteTable
RtmDequeueRouteChangeMessage
RtmDeregisterClient
RtmEnumerateGetNextRoute
RtmGetFirstRoute
RtmGetNetworkCount
RtmGetNextRoute
RtmGetRouteAge
RtmIsRoute
RtmRegisterClient
RunAutoTest
RunOnceUrlCache
RxNetAccessAdd
RxNetAccessDel
RxNetAccessEnum
RxNetAccessGetInfo
RxNetAccessGetUserPerms
RxNetAccessSetInfo
RxNetServerEnum
RxNetUserPasswordSet
SCardAddReaderToGroupA
SCardBeginTransaction
SCardCancel
SCardConnectA
SCardControl
SCardDisconnect
SCardDlgExtendedError
SCardEndTransaction
SCardEstablishContext
SCardForgetCardTypeA
SCardForgetReaderA
SCardForgetReaderGroupA
SCardFreeMemory
SCardGetAttrib
SCardGetProviderIdA
SCardGetStatusChangeA
SCardIntroduceCardTypeA
SCardIntroduceReaderA
SCardIntroduceReaderGroupA
SCardListCardsA
SCardListInterfacesA
SCardListReaderGroupsA
SCardListReadersA
SCardLocateCardsA
SCardReconnect
SCardReleaseContext
SCardRemoveReaderFromGroupA
SCardSetAttrib
SCardState
SCardStatusA
SCardTransmit
SHAddToRecentDocs
SHAppBarMessage
SHBrowseForFolderA
SHChangeNotify
SHCreateShellPalette
SHDeleteEmptyKeyA
SHDeleteKeyA
SHDeleteOrphanKeyA
SHDeleteValueA
SHEmptyRecycleBinA
SHEnumKeyExA
SHEnumValueA
SHFileOperationA
SHFormatDrive
SHFreeNameMappings
SHGetDataFromIDListA
SHGetDesktopFolder
SHGetDiskFreeSpaceA
SHGetFileInfoA
SHGetInstanceExplorer
SHGetInverseCMAP
SHGetMalloc
SHGetNewLinkInfo
SHGetPathFromIDListA
SHGetSettings
SHGetSpecialFolderLocation
SHGetSpecialFolderPathA
SHGetValueA
SHInvokePrinterCommandA
SHIsLowMemoryMachine
SHLoadInProc
SHOpenRegStreamA
SHQueryInfoKeyA
SHQueryRecycleBinA
SHQueryValueExA
SHRegCloseUSKey
SHRegCreateUSKeyA
SHRegDeleteEmptyUSKeyA
SHRegDeleteUSValueA
SHRegEnumUSKeyA
SHRegEnumUSValueA
SHRegGetBoolUSValueA
SHRegGetUSValueA
SHRegOpenUSKeyA
SHRegQueryInfoUSKeyA
SHRegQueryUSValueA
SHRegSetUSValueA
SHRegWriteUSValueA
SHSetValueA
SHUpdateRecycleBinIcon
SNB_UserFree
SNB_UserMarshal
SNB_UserSize
SNB_UserUnmarshal
SQLAllocConnect
SQLAllocEnv
SQLAllocHandle
SQLAllocHandleStd
SQLAllocStmt
SQLBindCol
SQLBindParam
SQLBindParameter
SQLBrowseConnectA
SQLBulkOperations
SQLCancel
SQLCloseCursor
SQLColAttributeA
SQLColAttributesA
SQLColumnPrivilegesA
SQLColumnsA
SQLConfigDataSource
SQLConfigDriver
SQLConnectA
SQLCopyDesc
SQLCreateDataSource
SQLDataSourcesA
SQLDescribeColA
SQLDescribeParam
SQLDisconnect
SQLDriverConnectA
SQLDriversA
SQLEndTran
SQLErrorA
SQLExecDirectA
SQLExecute
SQLExtendedFetch
SQLFetch
SQLFetchScroll
SQLForeignKeysA
SQLFreeConnect
SQLFreeEnv
SQLFreeHandle
SQLFreeStmt
SQLGetAvailableDrivers
SQLGetConfigMode
SQLGetConnectAttrA
SQLGetConnectOptionA
SQLGetCursorNameA
SQLGetData
SQLGetDescFieldA
SQLGetDescRecA
SQLGetDiagFieldA
SQLGetDiagRecA
SQLGetEnvAttr
SQLGetFunctions
SQLGetInfoA
SQLGetInstalledDrivers
SQLGetPrivateProfileString
SQLGetStmtAttrA
SQLGetStmtOption
SQLGetTranslator
SQLGetTypeInfoA
SQLInstallDriver
SQLInstallDriverEx
SQLInstallDriverManager
SQLInstallODBC
SQLInstallTranslator
SQLInstallTranslatorEx
SQLInstallerError
SQLManageDataSources
SQLMoreResults
SQLNativeSqlA
SQLNumParams
SQLNumResultCols
SQLParamData
SQLParamOptions
SQLPostInstallerError
SQLPrepareA
SQLPrimaryKeysA
SQLProcedureColumnsA
SQLProceduresA
SQLPutData
SQLReadFileDSN
SQLRemoveDSNFromIni
SQLRemoveDefaultDataSource
SQLRemoveDriver
SQLRemoveDriverManager
SQLRemoveTranslator
SQLRowCount
SQLSetConfigMode
SQLSetConnectAttrA
SQLSetConnectOptionA
SQLSetCursorNameA
SQLSetDescFieldA
SQLSetDescRec
SQLSetEnvAttr
SQLSetParam
SQLSetPos
SQLSetScrollOptions
SQLSetStmtAttrA
SQLSetStmtOption
SQLSpecialColumnsA
SQLStatisticsA
SQLTablePrivilegesA
SQLTablesA
SQLTransact
SQLValidDSN
SQLWriteDSNToIni
SQLWriteFileDSN
SQLWritePrivateProfileString
STGMEDIUM_UserFree
STGMEDIUM_UserMarshal
STGMEDIUM_UserSize
STGMEDIUM_UserUnmarshal
SafeArrayAccessData
SafeArrayAllocData
SafeArrayAllocDescriptor
SafeArrayAllocDescriptorEx
SafeArrayCopy
SafeArrayCopyData
SafeArrayCreate
SafeArrayCreateEx
SafeArrayCreateVector
SafeArrayCreateVectorEx
SafeArrayDestroy
SafeArrayDestroyData
SafeArrayDestroyDescriptor
SafeArrayGetDim
SafeArrayGetElement
SafeArrayGetElemsize
SafeArrayGetIID
SafeArrayGetLBound
SafeArrayGetRecordInfo
SafeArrayGetUBound
SafeArrayGetVartype
SafeArrayLock
SafeArrayPtrOfIndex
SafeArrayPutElement
SafeArrayRedim
SafeArraySetIID
SafeArraySetRecordInfo
SafeArrayUnaccessData
SafeArrayUnlock
SatisfyNtmsOperatorRequest
SaveDC
ScBinFromHexBounded
ScCopyNotifications
ScCopyProps
ScCountNotifications
ScCountProps
ScCreateConversationIndex
ScDupPropset
ScGenerateMuid
ScInitMapiUtil
ScLocalPathFromUNC
ScRelocNotifications
ScRelocProps
ScUNCFromLocalPath
ScaleViewportExtEx
ScaleWindowExtEx
ScheduleJob
ScreenSaverChangePassword
ScreenSaverConfigureDialog
ScreenSaverProc
ScreenToClient
ScrollChildren
ScrollConsoleScreenBufferA
ScrollDC
ScrollWindow
ScrollWindowEx
SearchForInfFile
SearchPathA
SearchStatusCode
SearchTreeForFile
SeekFolder
SeekPrinter
SelectBrushLocal
SelectCMM
SelectClipPath
SelectClipRgn
SelectFontLocal
SelectObject
SelectPalette
SendDlgItemMessageA
SendDriverMessage
SendIMEMessageExA
SendInput
SendMessageA
SendMessageCallbackA
SendMessageTimeoutA
SendNotifyMessageA
ServiceHandler
ServiceMain
SetAbortProc
SetAclInformation
SetActiveWindow
SetAllocFailCount
SetAlphabetHRC
SetAlphabetPriorityHRC
SetArcDirection
SetArrayToMultiSzValue
SetAttribIMsgOnIStg
SetBitmapBits
SetBitmapDimensionEx
SetBkColor
SetBkMode
SetBoundsRect
SetBoxAlphabetHRC
SetBrushOrgEx
SetCapture
SetCaretBlinkTime
SetCaretPos
SetClassLongA
SetClassWord
SetClipboardData
SetClipboardViewer
SetClusterGroupName
SetClusterGroupNodeList
SetClusterName
SetClusterNetworkName
SetClusterNetworkPriorityOrder
SetClusterQuorumResource
SetClusterResourceName
SetColorAdjustment
SetColorProfileElement
SetColorProfileElementReference
SetColorProfileElementSize
SetColorProfileHeader
SetColorSpace
SetCommBreak
SetCommConfig
SetCommMask
SetCommState
SetCommTimeouts
SetComputerNameA
SetConsoleActiveScreenBuffer
SetConsoleCP
SetConsoleCommandHistoryMode
SetConsoleCtrlHandler
SetConsoleCursor
SetConsoleCursorInfo
SetConsoleCursorPosition
SetConsoleDisplayMode
SetConsoleFont
SetConsoleHardwareState
SetConsoleIcon
SetConsoleInputExeNameA
SetConsoleKeyShortcuts
SetConsoleMaximumWindowSize
SetConsoleMenuClose
SetConsoleMode
SetConsoleNumberOfCommandsA
SetConsoleOutputCP
SetConsolePalette
SetConsoleScreenBufferSize
SetConsoleTextAttribute
SetConsoleTitleA
SetConsoleWindowInfo
SetConvertStg
SetCriticalSectionSpinCount
SetCurrentDirectoryA
SetCursor
SetCursorPos
SetDCBrushColor
SetDCPenColor
SetDIBColorTable
SetDIBits
SetDIBitsToDevice
SetDebugErrorLevel
SetDecompressionType
SetDefaultCommConfigA
SetDefaultPrinterA
SetDeskWallpaper
SetDeviceGammaRamp
SetDlgItemInt
SetDlgItemTextA
SetDocumentBitStg
SetDoubleClickTime
SetEndOfFile
SetEnhMetaFileBits
SetEntriesInAccessListA
SetEntriesInAclA
SetEntriesInAuditListA
SetEnvironmentVariableA
SetErrorInfo
SetErrorMode
SetEvent
SetFileApisToANSI
SetFileApisToOEM
SetFileAttributesA
SetFilePointer
SetFileSecurityA
SetFileTime
SetFilters
SetFocus
SetFontEnumeration
SetForegroundWindow
SetFormA
SetGraphicsMode
SetGuideHRC
SetHandleCount
SetHandleInformation
SetICMMode
SetICMProfileA
SetImageConfigInformation
SetInformationJobObject
SetInternationalHRC
SetIoCompletionProc
SetJobA
SetKernelObjectSecurity
SetKeyboardState
SetLastConsoleEventActive
SetLastError
SetLastErrorEx
SetLocalTime
SetLocaleInfoA
SetMagicColors
SetMailslotInfo
SetMapMode
SetMapperFlags
SetMaxResultsHRC
SetMenu
SetMenuContextHelpId
SetMenuDefaultItem
SetMenuInfo
SetMenuItemBitmaps
SetMenuItemInfoA
SetMessageExtraInfo
SetMessageQueue
SetMetaFileBitsEx
SetMetaRgn
SetMiterLimit
SetNamedPipeHandleState
SetNamedSecurityInfoA
SetNamedSecurityInfoExA
SetNtmsMediaComplete
SetNtmsObjectAttributeA
SetNtmsObjectInformationA
SetNtmsObjectSecurity
SetPaletteEntries
SetParent
SetPenAppFlags
SetPenMiscInfo
SetPixel
SetPixelFormat
SetPixelV
SetPolyFillMode
SetPortA
SetPrinterA
SetPrinterDataA
SetPrinterDataExA
SetPrinterHTMLViewA
SetPriorityClass
SetPrivateObjectSecurity
SetPrivateObjectSecurityEx
SetProcessAffinityMask
SetProcessPriorityBoost
SetProcessShutdownParameters
SetProcessWindowStation
SetProcessWorkingSetSize
SetPropA
SetROP2
SetRect
SetRectEmpty
SetRectRgn
SetRelAbs
SetResultsHookHREC
SetScrollInfo
SetScrollPos
SetScrollRange
SetSecurityDescriptorControl
SetSecurityDescriptorDacl
SetSecurityDescriptorGroup
SetSecurityDescriptorOwner
SetSecurityDescriptorSacl
SetSecurityInfo
SetSecurityInfoExA
SetServiceA
SetServiceBits
SetServiceObjectSecurity
SetServiceStatus
SetShellWindow
SetSoftwareUpdateAdvertisementState
SetStandardColorSpaceProfileA
SetStdHandle
SetStretchBltMode
SetStrokeAttributes
SetStrokeTableAttributes
SetSysColors
SetSystemCursor
SetSystemMenu
SetSystemPaletteUse
SetSystemPowerState
SetSystemTime
SetSystemTimeAdjustment
SetSystemTimer
SetTapeParameters
SetTapePosition
SetTextAlign
SetTextCharacterExtra
SetTextColor
SetTextJustification
SetThreadAffinityMask
SetThreadContext
SetThreadDesktop
SetThreadExecutionState
SetThreadIdealProcessor
SetThreadLocale
SetThreadPriority
SetThreadPriorityBoost
SetThreadToken
SetTimeZoneInformation
SetTimer
SetTokenInformation
SetUnhandledExceptionFilter
SetUrlCacheConfigInfoA
SetUrlCacheEntryGroup
SetUrlCacheEntryInfoA
SetUrlCacheHeaderData
SetUserObjectInformationA
SetUserObjectSecurity
SetVDMCurrentDirectories
SetViewportExtEx
SetViewportOrgEx
SetVolumeLabelA
SetWaitableTimer
SetWinEventHook
SetWinMetaFileBits
SetWindowContextHelpId
SetWindowExtEx
SetWindowLongA
SetWindowOrgEx
SetWindowPlacement
SetWindowPos
SetWindowRgn
SetWindowTextA
SetWindowWord
SetWindowsHookA
SetWindowsHookExA
SetWordlistCoercionHRC
SetWordlistHRC
SetWorldTransform
SetupAddInstallSectionToDiskSpaceListA
SetupAddSectionToDiskSpaceListA
SetupAddToDiskSpaceListA
SetupAddToSourceListA
SetupAdjustDiskSpaceListA
SetupCancelTemporarySourceList
SetupCloseFileQueue
SetupCloseInfFile
SetupCloseLog
SetupColorMatchingA
SetupComm
SetupCommitFileQueueA
SetupCopyErrorA
SetupCopyOEMInfA
SetupCreateDiskSpaceListA
SetupDecompressOrCopyFileA
SetupDefaultQueueCallbackA
SetupDeleteErrorA
SetupDestroyDiskSpaceList
SetupDiAskForOEMDisk
SetupDiBuildClassInfoList
SetupDiBuildClassInfoListExA
SetupDiBuildDriverInfoList
SetupDiCallClassInstaller
SetupDiCancelDriverInfoSearch
SetupDiChangeState
SetupDiClassGuidsFromNameA
SetupDiClassGuidsFromNameExA
SetupDiClassNameFromGuidA
SetupDiClassNameFromGuidExA
SetupDiCreateDevRegKeyA
SetupDiCreateDeviceInfoA
SetupDiCreateDeviceInfoList
SetupDiCreateDeviceInfoListExA
SetupDiCreateDeviceInterfaceA
SetupDiCreateDeviceInterfaceRegKeyA
SetupDiDeleteDevRegKey
SetupDiDeleteDeviceInfo
SetupDiDeleteDeviceInterfaceData
SetupDiDeleteDeviceInterfaceRegKey
SetupDiDestroyClassImageList
SetupDiDestroyDeviceInfoList
SetupDiDestroyDriverInfoList
SetupDiDrawMiniIcon
SetupDiEnumDeviceInfo
SetupDiEnumDeviceInterfaces
SetupDiEnumDriverInfoA
SetupDiGetActualSectionToInstallA
SetupDiGetClassBitmapIndex
SetupDiGetClassDescriptionA
SetupDiGetClassDescriptionExA
SetupDiGetClassDevPropertySheetsA
SetupDiGetClassDevsA
SetupDiGetClassDevsExA
SetupDiGetClassImageIndex
SetupDiGetClassImageList
SetupDiGetClassImageListExA
SetupDiGetClassInstallParamsA
SetupDiGetDeviceInfoListClass
SetupDiGetDeviceInfoListDetailA
SetupDiGetDeviceInstallParamsA
SetupDiGetDeviceInstanceIdA
SetupDiGetDeviceInterfaceAlias
SetupDiGetDeviceInterfaceDetailA
SetupDiGetDeviceRegistryPropertyA
SetupDiGetDriverInfoDetailA
SetupDiGetDriverInstallParamsA
SetupDiGetHwProfileFriendlyNameA
SetupDiGetHwProfileFriendlyNameExA
SetupDiGetHwProfileList
SetupDiGetHwProfileListExA
SetupDiGetINFClassA
SetupDiGetSelectedDevice
SetupDiGetSelectedDriverA
SetupDiGetWizardPage
SetupDiInstallClassA
SetupDiInstallClassExA
SetupDiInstallDevice
SetupDiInstallDeviceInterfaces
SetupDiInstallDriverFiles
SetupDiLoadClassIcon
SetupDiMoveDuplicateDevice
SetupDiOpenClassRegKey
SetupDiOpenClassRegKeyExA
SetupDiOpenDevRegKey
SetupDiOpenDeviceInfoA
SetupDiOpenDeviceInterfaceA
SetupDiOpenDeviceInterfaceRegKey
SetupDiRegisterCoDeviceInstallers
SetupDiRegisterDeviceInfo
SetupDiRemoveDevice
SetupDiRemoveDeviceInterface
SetupDiSelectBestCompatDrv
SetupDiSelectDevice
SetupDiSelectOEMDrv
SetupDiSetClassInstallParamsA
SetupDiSetDeviceInstallParamsA
SetupDiSetDeviceRegistryPropertyA
SetupDiSetDriverInstallParamsA
SetupDiSetSelectedDevice
SetupDiSetSelectedDriverA
SetupDiUnremoveDevice
SetupDuplicateDiskSpaceListA
SetupFileInfo
SetupFindFirstLineA
SetupFindNextLine
SetupFindNextMatchLineA
SetupFreeSourceListA
SetupGetBinaryField
SetupGetFieldCount
SetupGetFileCompressionInfoA
SetupGetInfFileListA
SetupGetInfInformationA
SetupGetInfSections
SetupGetIntField
SetupGetLineByIndexA
SetupGetLineCountA
SetupGetLineTextA
SetupGetMultiSzFieldA
SetupGetSourceFileLocationA
SetupGetSourceFileSizeA
SetupGetSourceInfoA
SetupGetStringFieldA
SetupGetTargetPathA
SetupInitDefaultQueueCallback
SetupInitDefaultQueueCallbackEx
SetupInitializeFileLogA
SetupInstallFileA
SetupInstallFileExA
SetupInstallFilesFromInfSectionA
SetupInstallFromInfSectionA
SetupInstallServicesFromInfSectionA
SetupInstallServicesFromInfSectionExA
SetupIterateCabinetA
SetupLogErrorA
SetupLogFileA
SetupOpenAppendInfFileA
SetupOpenFileQueue
SetupOpenInfFileA
SetupOpenLog
SetupOpenMasterInf
SetupPromptForDiskA
SetupPromptReboot
SetupQueryDrivesInDiskSpaceListA
SetupQueryFileLogA
SetupQueryInfFileInformationA
SetupQueryInfVersionInformationA
SetupQuerySourceListA
SetupQuerySpaceRequiredOnDriveA
SetupQueueCopyA
SetupQueueCopySectionA
SetupQueueDefaultCopyA
SetupQueueDeleteA
SetupQueueDeleteSectionA
SetupQueueRenameA
SetupQueueRenameSectionA
SetupRemoveFileLogEntryA
SetupRemoveFromDiskSpaceListA
SetupRemoveFromSourceListA
SetupRemoveInstallSectionFromDiskSpaceListA
SetupRemoveSectionFromDiskSpaceListA
SetupRenameErrorA
SetupScanFileQueueA
SetupSetDirectoryIdA
SetupSetDirectoryIdExA
SetupSetPlatformPathOverrideA
SetupSetSourceListA
SetupTermDefaultQueueCallback
SetupTerminateFileLog
SheChangeDirA
SheChangeDirExA
SheFullPathA
SheGetCurDrive
SheGetDirA
SheRemoveQuotesA
SheSetCurDrive
SheShortenPathA
ShellAboutA
ShellExecuteA
ShellExecuteExA
ShellHookProc
Shell_NotifyIconA
ShouldDeviceBeExcluded
ShowCaret
ShowClientAuthCerts
ShowConsoleCursor
ShowCursor
ShowHideMenuCtl
ShowOwnedPopups
ShowScrollBar
ShowSecurityInfo
ShowWindow
ShowWindowAsync
ShowX509EncodedCertificate
SignalObjectAndWait
SizeofResource
Sleep
SleepEx
SnmpCleanup
SnmpClose
SnmpContextToStr
SnmpCountVbl
SnmpCreatePdu
SnmpCreateSession
SnmpCreateVbl
SnmpDecodeMsg
SnmpDeleteVb
SnmpDuplicatePdu
SnmpDuplicateVbl
SnmpEncodeMsg
SnmpEntityToStr
SnmpFreeContext
SnmpFreeDescriptor
SnmpFreeEntity
SnmpFreePdu
SnmpFreeVbl
SnmpGetLastError
SnmpGetPduData
SnmpGetRetransmitMode
SnmpGetRetry
SnmpGetTimeout
SnmpGetTranslateMode
SnmpGetVb
SnmpListen
SnmpMgrClose
SnmpMgrGetTrap
SnmpMgrGetTrapEx
SnmpMgrMIB2Disk
SnmpMgrOidToStr
SnmpMgrOpen
SnmpMgrRequest
SnmpMgrStrToOid
SnmpMgrTrapListen
SnmpOidCompare
SnmpOidCopy
SnmpOidToStr
SnmpOpen
SnmpRecvMsg
SnmpRegister
SnmpSendMsg
SnmpSetPduData
SnmpSetPort
SnmpSetRetransmitMode
SnmpSetRetry
SnmpSetTimeout
SnmpSetTranslateMode
SnmpSetVb
SnmpStartup
SnmpStrToContext
SnmpStrToEntity
SnmpStrToOid
SnmpSvcAddrIsIpx
SnmpSvcAddrToSocket
SnmpSvcGetEnterpriseOID
SnmpSvcGetUptime
SnmpSvcInitUptime
SnmpSvcSetLogLevel
SnmpSvcSetLogType
SnmpUtilAsnAnyCpy
SnmpUtilAsnAnyFree
SnmpUtilIdsToA
SnmpUtilMemAlloc
SnmpUtilMemFree
SnmpUtilMemReAlloc
SnmpUtilOctetsCmp
SnmpUtilOctetsCpy
SnmpUtilOctetsFree
SnmpUtilOctetsNCmp
SnmpUtilOidAppend
SnmpUtilOidCmp
SnmpUtilOidCpy
SnmpUtilOidFree
SnmpUtilOidNCmp
SnmpUtilOidToA
SnmpUtilPrintAsnAny
SnmpUtilPrintOid
SnmpUtilVarBindCpy
SnmpUtilVarBindFree
SnmpUtilVarBindListCpy
SnmpUtilVarBindListFree
SplitSymbols
SpoolerCopyFileEvent
SpoolerInit
SpoolerPrinterEvent
StackWalk
StampFileSecurity
StartDocA
StartDocDlgA
StartDocPrinterA
StartInking
StartPage
StartPagePrinter
StartPenInput
StartServiceA
StartServiceCtrlDispatcherA
StgCreateDocfile
StgCreateDocfileOnILockBytes
StgCreatePropSetStg
StgCreatePropStg
StgCreateStorageEx
StgGetIFillLockBytesOnFile
StgGetIFillLockBytesOnILockBytes
StgIsStorageFile
StgIsStorageILockBytes
StgOpenAsyncDocfileOnIFillLockBytes
StgOpenLayoutDocfile
StgOpenPropStg
StgOpenStorage
StgOpenStorageEx
StgOpenStorageOnILockBytes
StgSetTimes
StopInking
StopPenInput
StrCSpnA
StrCSpnIA
StrChrA
StrChrIA
StrCmpNA
StrCmpNIA
StrCpyNA
StrDupA
StrFormatByteSizeA
StrFromTimeIntervalA
StrIsIntlEqualA
StrNCatA
StrNCmpA
StrNCmpIA
StrNCpyA
StrPBrkA
StrRChrA
StrRChrIA
StrRStrA
StrRStrIA
StrSpnA
StrStrA
StrStrIA
StrToIntA
StrToIntExA
StrTrimA
StretchBlt
StretchDIB
StretchDIBits
StringFromCLSID
StringFromGUID2
StringFromIID
StringTableAddString
StringTableAddStringEx
StringTableDestroy
StringTableDuplicate
StringTableEnum
StringTableGetExtraData
StringTableInitialize
StringTableInitializeEx
StringTableLookUpString
StringTableLookUpStringEx
StringTableSetExtraData
StringTableStringFromId
StringTableTrim
StrokeAndFillPath
StrokePath
SubmitNtmsOperatorRequestA
SubtractRect
SuspendThread
SwapBuffers
SwapMouseButton
SwapNtmsMedia
SwapPlong
SwapPword
SwitchDesktop
SwitchToFiber
SwitchToNewCab
SwitchToThread
SymCleanup
SymEnumerateModules
SymEnumerateSymbols
SymFunctionTableAccess
SymGetLineFromAddr
SymGetLineFromName
SymGetLineNext
SymGetLinePrev
SymGetModuleBase
SymGetModuleInfo
SymGetOptions
SymGetSearchPath
SymGetSymFromAddr
SymGetSymFromName
SymGetSymNext
SymGetSymPrev
SymInitialize
SymLoadModule
SymMatchFileName
SymRegisterCallback
SymSetOptions
SymSetSearchPath
SymUnDName
SymUnloadModule
SymbolToCharacter
SynchronizeWindows31FilesAndWindowsNTRegistry
SysAllocString
SysAllocStringByteLen
SysAllocStringLen
SysFreeString
SysReAllocString
SysReAllocStringLen
SysStringByteLen
SysStringLen
SystemFunction001
SystemFunction002
SystemFunction003
SystemFunction004
SystemFunction005
SystemFunction006
SystemFunction007
SystemFunction008
SystemFunction009
SystemFunction010
SystemFunction011
SystemFunction012
SystemFunction013
SystemFunction014
SystemFunction015
SystemFunction016
SystemFunction017
SystemFunction018
SystemFunction019
SystemFunction020
SystemFunction021
SystemFunction022
SystemFunction023
SystemFunction024
SystemFunction025
SystemFunction026
SystemFunction027
SystemFunction028
SystemFunction029
SystemFunction030
SystemFunction031
SystemFunction032
SystemFunction033
SystemParametersInfoA
SystemTimeToFileTime
SystemTimeToTzSpecificLocalTime
SystemTimeToVariantTime
SzFindCh
SzFindLastCh
SzFindSz
TPtoDP
TabbedTextOutA
TakeOwnershipOfFile
TargetPoints
TerminateJobObject
TerminateProcess
TerminateThread
TestProc
TextOutA
Thread32First
Thread32Next
ThunkConnect32
TileChildWindows
TileWindows
TlsAlloc
TlsFree
TlsGetValue
TlsSetValue
ToAscii
ToAsciiEx
ToUnicode
ToUnicodeEx
Toolhelp32ReadProcessMemory
TouchFileTimes
TowerConstruct
TowerExplode
TraceDeregisterA
TraceDeregisterExA
TraceDumpExA
TraceGetConsoleA
TracePutsExA
TraceRegisterExA
TraceVprintfExA
TrackMouseEvent
TrackPopupMenu
TrackPopupMenuEx
TrainHREC
TransactNamedPipe
TranslateAcceleratorA
TranslateBitmapBits
TranslateCharsetInfo
TranslateColors
TranslateMDISysAccel
TranslateMessage
TranslateURLA
TransmitCommChar
TransmitFile
TransparentBlt
TrimPenData
TrimVirtualBuffer
TrusteeAccessToObjectA
TryEnterCriticalSection
UFromSz
UNKOBJ_COFree
UNKOBJ_Free
UNKOBJ_FreeRows
UNKOBJ_ScAllocate
UNKOBJ_ScAllocateMore
UNKOBJ_ScCOAllocate
UNKOBJ_ScCOReallocate
UNKOBJ_ScSzFromIdsAlloc
URLAssociationDialogA
URLDownloadA
URLDownloadToCacheFileA
URLDownloadToFileA
URLOpenBlockingStreamA
URLOpenPullStreamA
URLOpenStreamA
UlAddRef
UlFromSzHex
UlPropSize
UlRelease
UnDecorateSymbolName
UnMapAndLoad
UnMapLS
UnMapSLFixArray
UnRegisterTypeLib
UnhandledExceptionFilter
UnhookResultsHookHREC
UnhookWinEvent
UnhookWindowsHook
UnhookWindowsHookEx
UnicodeToMultiByte
UninitializeFlatSB
UninstallColorProfileA
UninstallRecognizer
UnionRect
UnloadKeyboardLayout
UnloadPerfCounterTextStringsA
UnloadPwdDLL
UnlockFile
UnlockFileEx
UnlockServiceDatabase
UnlockUrlCacheEntryFile
UnlockUrlCacheEntryStream
UnmapAndCloseFile
UnmapDebugInformation
UnmapViewOfFile
UnmapViewOfFileVlm
UnpackDDElParam
UnrealizeObject
UnregisterCMMA
UnregisterClassA
UnregisterDeviceNotification
UnregisterHotKey
UpdateClassStoreSettings
UpdateColors
UpdateDCOMSettings
UpdateDebugInfoFile
UpdateDebugInfoFileEx
UpdateICMRegKeyA
UpdateNtmsOmidInfo
UpdateResourceA
UpdateStaticMapping
UpdateUrlCacheContentPath
UpdateWindow
UrlApplySchemeA
UrlCanonicalizeA
UrlCombineA
UrlCompareA
UrlCreateFromPathA
UrlEscapeA
UrlGetLocationA
UrlGetPartA
UrlHashA
UrlIsA
UrlIsNoHistoryA
UrlIsOpaqueA
UrlMkBuildVersion
UrlMkGetSessionOption
UrlMkSetSessionOption
UrlUnescapeA
UserBSTR_free_inst
UserBSTR_free_local
UserBSTR_from_local
UserBSTR_to_local
UserEXCEPINFO_free_inst
UserEXCEPINFO_free_local
UserEXCEPINFO_from_local
UserEXCEPINFO_to_local
UserHWND_free_inst
UserHWND_free_local
UserHWND_from_local
UserHWND_to_local
UserHandleGrantAccess
UserMSG_free_inst
UserMSG_free_local
UserMSG_from_local
UserMSG_to_local
UserVARIANT_free_inst
UserVARIANT_free_local
UserVARIANT_from_local
UserVARIANT_to_local
UtConvertDvtd16toDvtd32
UtConvertDvtd32toDvtd16
UtGetDvtd16Info
UtGetDvtd32Info
UuidCompare
UuidCreate
UuidCreateNil
UuidEqual
UuidFromStringA
UuidHash
UuidIsNil
UuidToStringA
VARIANT_UserFree
VARIANT_UserMarshal
VARIANT_UserSize
VARIANT_UserUnmarshal
VDMBreakThread
VDMConsoleOperation
VDMEnumTaskWOWEx
VDMGetAddrExpression
VDMGetContext
VDMGetDbgFlags
VDMGetModuleSelector
VDMGetPointer
VDMGetSegmentInfo
VDMGetSegtablePointer
VDMGetSelectorModule
VDMGetSymbol
VDMGetThreadContext
VDMGetThreadSelectorEntry
VDMGlobalFirst
VDMGlobalNext
VDMIsModuleLoaded
VDMModuleFirst
VDMModuleNext
VDMOperationStarted
VDMProcessException
VDMSetContext
VDMSetDbgFlags
VDMSetThreadContext
VFreeErrors
VRetrieveDriverErrorsRowCol
ValidateErrorQueue
ValidateRect
ValidateRgn
VarAbs
VarAdd
VarAnd
VarBoolFromCy
VarBoolFromDate
VarBoolFromDec
VarBoolFromDisp
VarBoolFromI1
VarBoolFromI2
VarBoolFromI4
VarBoolFromR4
VarBoolFromR8
VarBoolFromStr
VarBoolFromUI1
VarBoolFromUI2
VarBoolFromUI4
VarBstrCat
VarBstrCmp
VarBstrFromBool
VarBstrFromCy
VarBstrFromDate
VarBstrFromDec
VarBstrFromDisp
VarBstrFromI1
VarBstrFromI2
VarBstrFromI4
VarBstrFromR4
VarBstrFromR8
VarBstrFromUI1
VarBstrFromUI2
VarBstrFromUI4
VarCat
VarCmp
VarCyAbs
VarCyAdd
VarCyCmp
VarCyCmpR8
VarCyFix
VarCyFromBool
VarCyFromDate
VarCyFromDec
VarCyFromDisp
VarCyFromI1
VarCyFromI2
VarCyFromI4
VarCyFromR4
VarCyFromR8
VarCyFromStr
VarCyFromUI1
VarCyFromUI2
VarCyFromUI4
VarCyInt
VarCyMul
VarCyMulI4
VarCyNeg
VarCyRound
VarCySub
VarDateFromBool
VarDateFromCy
VarDateFromDec
VarDateFromDisp
VarDateFromI1
VarDateFromI2
VarDateFromI4
VarDateFromR4
VarDateFromR8
VarDateFromStr
VarDateFromUI1
VarDateFromUI2
VarDateFromUI4
VarDateFromUdate
VarDecAbs
VarDecAdd
VarDecCmp
VarDecCmpR8
VarDecDiv
VarDecFix
VarDecFromBool
VarDecFromCy
VarDecFromDate
VarDecFromDisp
VarDecFromI1
VarDecFromI2
VarDecFromI4
VarDecFromR4
VarDecFromR8
VarDecFromStr
VarDecFromUI1
VarDecFromUI2
VarDecFromUI4
VarDecInt
VarDecMul
VarDecNeg
VarDecRound
VarDecSub
VarDiv
VarEqv
VarFix
VarFormat
VarFormatCurrency
VarFormatDateTime
VarFormatFromTokens
VarFormatNumber
VarFormatPercent
VarI1FromBool
VarI1FromCy
VarI1FromDate
VarI1FromDec
VarI1FromDisp
VarI1FromI2
VarI1FromI4
VarI1FromR4
VarI1FromR8
VarI1FromStr
VarI1FromUI1
VarI1FromUI2
VarI1FromUI4
VarI2FromBool
VarI2FromCy
VarI2FromDate
VarI2FromDec
VarI2FromDisp
VarI2FromI1
VarI2FromI4
VarI2FromR4
VarI2FromR8
VarI2FromStr
VarI2FromUI1
VarI2FromUI2
VarI2FromUI4
VarI4FromBool
VarI4FromCy
VarI4FromDate
VarI4FromDec
VarI4FromDisp
VarI4FromI1
VarI4FromI2
VarI4FromR4
VarI4FromR8
VarI4FromStr
VarI4FromUI1
VarI4FromUI2
VarI4FromUI4
VarIdiv
VarImp
VarInt
VarMod
VarMonthName
VarMul
VarNeg
VarNot
VarNumFromParseNum
VarOr
VarParseNumFromStr
VarPow
VarR4CmpR8
VarR4FromBool
VarR4FromCy
VarR4FromDate
VarR4FromDec
VarR4FromDisp
VarR4FromI1
VarR4FromI2
VarR4FromI4
VarR4FromR8
VarR4FromStr
VarR4FromUI1
VarR4FromUI2
VarR4FromUI4
VarR8FromBool
VarR8FromCy
VarR8FromDate
VarR8FromDec
VarR8FromDisp
VarR8FromI1
VarR8FromI2
VarR8FromI4
VarR8FromR4
VarR8FromStr
VarR8FromUI1
VarR8FromUI2
VarR8FromUI4
VarR8Pow
VarR8Round
VarRound
VarSub
VarTokenizeFormatString
VarUI1FromBool
VarUI1FromCy
VarUI1FromDate
VarUI1FromDec
VarUI1FromDisp
VarUI1FromI1
VarUI1FromI2
VarUI1FromI4
VarUI1FromR4
VarUI1FromR8
VarUI1FromStr
VarUI1FromUI2
VarUI1FromUI4
VarUI2FromBool
VarUI2FromCy
VarUI2FromDate
VarUI2FromDec
VarUI2FromDisp
VarUI2FromI1
VarUI2FromI2
VarUI2FromI4
VarUI2FromR4
VarUI2FromR8
VarUI2FromStr
VarUI2FromUI1
VarUI2FromUI4
VarUI4FromBool
VarUI4FromCy
VarUI4FromDate
VarUI4FromDec
VarUI4FromDisp
VarUI4FromI1
VarUI4FromI2
VarUI4FromI4
VarUI4FromR4
VarUI4FromR8
VarUI4FromStr
VarUI4FromUI1
VarUI4FromUI2
VarUdateFromDate
VarWeekdayName
VarXor
VariantChangeType
VariantChangeTypeEx
VariantClear
VariantCopy
VariantCopyInd
VariantInit
VariantTimeToDosDateTime
VariantTimeToSystemTime
VectorFromBstr
VerFindFileA
VerInstallFileA
VerLanguageNameA
VerQueryValueA
VerQueryValueIndexA
VerifyConsoleIoHandle
VerifySupervisorPassword
VerifyTestCaseCount
VidMemAlloc
VidMemAmountFree
VidMemFini
VidMemFree
VidMemInit
VidMemLargestFree
VideoForWindowsVersion
VirtualAlloc
VirtualAllocEx
VirtualAllocVlm
VirtualBufferExceptionHandler
VirtualFree
VirtualFreeEx
VirtualFreeVlm
VirtualLock
VirtualProtect
VirtualProtectEx
VirtualProtectVlm
VirtualQuery
VirtualQueryEx
VirtualQueryVlm
VirtualUnlock
VkKeyScanA
VkKeyScanExA
WEP
WINNLSEnableIME
WINNLSGetEnableStatus
WINNLSGetIMEHotkey
WNetAddConnection2A
WNetAddConnection3A
WNetAddConnectionA
WNetCancelConnection2A
WNetCancelConnectionA
WNetClearConnections
WNetCloseEnum
WNetConnectionDialog
WNetConnectionDialog1A
WNetConnectionDialog2
WNetDirectoryNotifyA
WNetDisconnectDialog
WNetDisconnectDialog1A
WNetDisconnectDialog2
WNetEnumResourceA
WNetFMXEditPerm
WNetFMXGetPermCaps
WNetFMXGetPermHelp
WNetFormatNetworkNameA
WNetGetConnection2A
WNetGetConnection3A
WNetGetConnectionA
WNetGetDirectoryTypeA
WNetGetLastErrorA
WNetGetNetworkInformationA
WNetGetPropertyTextA
WNetGetProviderNameA
WNetGetProviderTypeA
WNetGetResourceInformationA
WNetGetResourceParentA
WNetGetSearchDialog
WNetGetUniversalNameA
WNetGetUserA
WNetLogonNotify
WNetOpenEnumA
WNetPasswordChangeNotify
WNetPropertyDialogA
WNetSetConnectionA
WNetSetLastErrorA
WNetSupportGlobalEnum
WNetUseConnectionA
WOW32DriverCallback
WOW32ResolveMultiMediaHandle
WOWAppExit
WOWCallback16
WOWCallback16Ex
WOWDirectedYield16
WOWGetDescriptor
WOWGetVDMPointer
WOWGetVDMPointerFix
WOWGetVDMPointerUnfix
WOWGlobalAlloc16
WOWGlobalAllocLock16
WOWGlobalFree16
WOWGlobalLock16
WOWGlobalLockSize16
WOWGlobalUnlock16
WOWGlobalUnlockFree16
WOWHandle16
WOWHandle32
WOWShellExecute
WOWYield16
WPUCompleteOverlappedRequest
WSAAccept
WSAAddressToStringA
WSAAsyncGetHostByAddr
WSAAsyncGetHostByName
WSAAsyncGetProtoByName
WSAAsyncGetProtoByNumber
WSAAsyncGetServByName
WSAAsyncGetServByPort
WSAAsyncSelect
WSACancelAsyncRequest
WSACancelBlockingCall
WSACleanup
WSACloseEvent
WSAConnect
WSACreateEvent
WSADuplicateSocketA
WSAEnumNameSpaceProvidersA
WSAEnumNetworkEvents
WSAEnumProtocolsA
WSAEventSelect
WSAGetLastError
WSAGetOverlappedResult
WSAGetQOSByName
WSAGetServiceClassInfoA
WSAGetServiceClassNameByClassIdA
WSAHtonl
WSAHtons
WSAInstallServiceClassA
WSAIoctl
WSAIsBlocking
WSAJoinLeaf
WSALookupServiceBeginA
WSALookupServiceEnd
WSALookupServiceNextA
WSANtohl
WSANtohs
WSAProviderConfigChange
WSARecv
WSARecvDisconnect
WSARecvEx
WSARecvFrom
WSARemoveServiceClass
WSAResetEvent
WSASend
WSASendDisconnect
WSASendTo
WSASetBlockingHook
WSASetEvent
WSASetLastError
WSASetServiceA
WSASocketA
WSAStartup
WSAStringToAddressA
WSAUnhookBlockingHook
WSAWaitForMultipleEvents
WSCDeinstallProvider
WSCEnableNSProvider
WSCEnumProtocols
WSCGetProviderPath
WSCInstallNameSpace
WSCInstallProvider
WSCUnInstallNameSpace
WSCWriteProviderOrder
WaitCommEvent
WaitForDebugEvent
WaitForInputIdle
WaitForMultipleObjects
WaitForMultipleObjectsEx
WaitForNtmsNotification
WaitForNtmsOperatorRequest
WaitForPrinterChange
WaitForSingleObject
WaitForSingleObjectEx
WaitMessage
WaitNamedPipeA
WantArrows
WideCharToMultiByte
WidenPath
WinExec
WinHelpA
WinLoadTrustProvider
WinMain
WinMainN
WinSubmitCertificate
WinTrustProviderClientInitialize
WinVerifyTrust
WindowFromAccessibleObject
WindowFromDC
WindowFromPoint
WpBindToSiteA
WpCreateSiteA
WpDeleteSiteA
WpDoesSiteExistA
WpEnumProvidersA
WpGetErrorStringA
WpListSitesA
WpPostA
WrapCompressedRTFStream
WrapProgress
WrapStoreEntryID
WriteBSTR
WriteClassStg
WriteClassStm
WriteConsoleA
WriteConsoleInputA
WriteConsoleInputVDMA
WriteConsoleOutputA
WriteConsoleOutputAttribute
WriteConsoleOutputCharacterA
WriteFile
WriteFileEx
WriteFileGather
WriteFileVlm
WriteFmtUserTypeStg
WriteHWL
WriteHitLogging
WriteInt
WriteOleStg
WritePrinter
WritePrivateProfileSectionA
WritePrivateProfileStringA
WritePrivateProfileStructA
WriteProcessMemory
WriteProcessMemoryVlm
WriteProfileSectionA
WriteProfileStringA
WriteRaw
WriteStringStream
WriteTapemark
XRegThunkEntry
_TrackMouseEvent
__CPPValidateParameters
__ValidateParameters
__WSAFDIsSet
_hread
_hwrite
_lclose
_lcreat
_llseek
_lopen
_lread
_lwrite
accept
acmDriverAddA
acmDriverClose
acmDriverDetailsA
acmDriverEnum
acmDriverID
acmDriverMessage
acmDriverOpen
acmDriverPriority
acmDriverRemove
acmFilterChooseA
acmFilterDetailsA
acmFilterEnumA
acmFilterTagDetailsA
acmFilterTagEnumA
acmFormatChooseA
acmFormatDetailsA
acmFormatEnumA
acmFormatSuggest
acmFormatTagDetailsA
acmFormatTagEnumA
acmGetVersion
acmMessage32
acmMetrics
acmStreamClose
acmStreamConvert
acmStreamMessage
acmStreamOpen
acmStreamPrepareHeader
acmStreamReset
acmStreamSize
acmStreamUnprepareHeader
add3
atoui
aux32Message
auxCloseWindow
auxCreateFont
auxDIBImageLoadA
auxDrawStrA
auxExposeFunc
auxGetColorMapSize
auxGetDevCapsA
auxGetDisplayMode
auxGetDisplayModeID
auxGetDisplayModePolicy
auxGetHDC
auxGetHGLRC
auxGetHWND
auxGetMouseLoc
auxGetNumDevs
auxGetVolume
auxIdleFunc
auxInitDisplayMode
auxInitDisplayModeID
auxInitDisplayModePolicy
auxInitPosition
auxInitWindowA
auxKeyFunc
auxMainLoop
auxMouseFunc
auxOutMessage
auxQuit
auxRGBImageLoadA
auxReshapeFunc
auxSetFogRamp
auxSetGreyRamp
auxSetOneColor
auxSetRGBMap
auxSetVolume
auxSolidBox
auxSolidCone
auxSolidCube
auxSolidCylinder
auxSolidDodecahedron
auxSolidIcosahedron
auxSolidOctahedron
auxSolidSphere
auxSolidTeapot
auxSolidTetrahedron
auxSolidTorus
auxSwapBuffers
auxWireBox
auxWireCone
auxWireCube
auxWireCylinder
auxWireDodecahedron
auxWireIcosahedron
auxWireOctahedron
auxWireSphere
auxWireTeapot
auxWireTetrahedron
auxWireTorus
bind
capCreateCaptureWindowA
capGetDriverDescriptionA
char_array_from_ndr
char_from_ndr
closesocket
compareParams
connect
copy3
copymat3
crossprod
data_from_ndr
data_into_ndr
data_size_ndr
diff3
dist3
dn_expand
doCabinetInfoNotify
dodecahedron
dot3
double_array_from_ndr
double_from_ndr
doughnut
drawbox
drawtriangle
dwLBSubclass
dwOKSubclass
enum_from_ndr
error
findList
float_array_from_ndr
float_from_ndr
gdiPlaySpoolStream
gethostbyaddr
gethostbyname
gethostname
getmsg
getnetbyname
getpeername
getprotobyname
getprotobynumber
getservbyname
getservbyport
getsockname
getsockopt
glAccum
glAlphaFunc
glAreTexturesResident
glArrayElement
glBegin
glBindTexture
glBitmap
glBlendFunc
glCallList
glCallLists
glClear
glClearAccum
glClearColor
glClearDepth
glClearIndex
glClearStencil
glClipPlane
glColor3b
glColor3bv
glColor3d
glColor3dv
glColor3f
glColor3fv
glColor3i
glColor3iv
glColor3s
glColor3sv
glColor3ub
glColor3ubv
glColor3ui
glColor3uiv
glColor3us
glColor3usv
glColor4b
glColor4bv
glColor4d
glColor4dv
glColor4f
glColor4fv
glColor4i
glColor4iv
glColor4s
glColor4sv
glColor4ub
glColor4ubv
glColor4ui
glColor4uiv
glColor4us
glColor4usv
glColorMask
glColorMaterial
glColorPointer
glCopyPixels
glCopyTexImage1D
glCopyTexImage2D
glCopyTexSubImage1D
glCopyTexSubImage2D
glCullFace
glDebugEntry
glDeleteLists
glDeleteTextures
glDepthFunc
glDepthMask
glDepthRange
glDisable
glDisableClientState
glDrawArrays
glDrawBuffer
glDrawElements
glDrawPixels
glEdgeFlag
glEdgeFlagPointer
glEdgeFlagv
glEnable
glEnableClientState
glEnd
glEndList
glEvalCoord1d
glEvalCoord1dv
glEvalCoord1f
glEvalCoord1fv
glEvalCoord2d
glEvalCoord2dv
glEvalCoord2f
glEvalCoord2fv
glEvalMesh1
glEvalMesh2
glEvalPoint1
glEvalPoint2
glFeedbackBuffer
glFinish
glFlush
glFogf
glFogfv
glFogi
glFogiv
glFrontFace
glFrustum
glGenLists
glGenTextures
glGetBooleanv
glGetClipPlane
glGetDoublev
glGetError
glGetFloatv
glGetIntegerv
glGetLightfv
glGetLightiv
glGetMapdv
glGetMapfv
glGetMapiv
glGetMaterialfv
glGetMaterialiv
glGetPixelMapfv
glGetPixelMapuiv
glGetPixelMapusv
glGetPointerv
glGetPolygonStipple
glGetString
glGetTexEnvfv
glGetTexEnviv
glGetTexGendv
glGetTexGenfv
glGetTexGeniv
glGetTexImage
glGetTexLevelParameterfv
glGetTexLevelParameteriv
glGetTexParameterfv
glGetTexParameteriv
glHint
glIndexMask
glIndexPointer
glIndexd
glIndexdv
glIndexf
glIndexfv
glIndexi
glIndexiv
glIndexs
glIndexsv
glIndexub
glIndexubv
glInitNames
glInterleavedArrays
glIsEnabled
glIsList
glIsTexture
glLightModelf
glLightModelfv
glLightModeli
glLightModeliv
glLightf
glLightfv
glLighti
glLightiv
glLineStipple
glLineWidth
glListBase
glLoadIdentity
glLoadMatrixd
glLoadMatrixf
glLoadName
glLogicOp
glMap1d
glMap1f
glMap2d
glMap2f
glMapGrid1d
glMapGrid1f
glMapGrid2d
glMapGrid2f
glMaterialf
glMaterialfv
glMateriali
glMaterialiv
glMatrixMode
glMultMatrixd
glMultMatrixf
glNewList
glNormal3b
glNormal3bv
glNormal3d
glNormal3dv
glNormal3f
glNormal3fv
glNormal3i
glNormal3iv
glNormal3s
glNormal3sv
glNormalPointer
glOrtho
glPassThrough
glPixelMapfv
glPixelMapuiv
glPixelMapusv
glPixelStoref
glPixelStorei
glPixelTransferf
glPixelTransferi
glPixelZoom
glPointSize
glPolygonMode
glPolygonOffset
glPolygonStipple
glPopAttrib
glPopClientAttrib
glPopMatrix
glPopName
glPrioritizeTextures
glPushAttrib
glPushClientAttrib
glPushMatrix
glPushName
glRasterPos2d
glRasterPos2dv
glRasterPos2f
glRasterPos2fv
glRasterPos2i
glRasterPos2iv
glRasterPos2s
glRasterPos2sv
glRasterPos3d
glRasterPos3dv
glRasterPos3f
glRasterPos3fv
glRasterPos3i
glRasterPos3iv
glRasterPos3s
glRasterPos3sv
glRasterPos4d
glRasterPos4dv
glRasterPos4f
glRasterPos4fv
glRasterPos4i
glRasterPos4iv
glRasterPos4s
glRasterPos4sv
glReadBuffer
glReadPixels
glRectd
glRectdv
glRectf
glRectfv
glRecti
glRectiv
glRects
glRectsv
glRenderMode
glRotated
glRotatef
glScaled
glScalef
glScissor
glSelectBuffer
glShadeModel
glStencilFunc
glStencilMask
glStencilOp
glTexCoord1d
glTexCoord1dv
glTexCoord1f
glTexCoord1fv
glTexCoord1i
glTexCoord1iv
glTexCoord1s
glTexCoord1sv
glTexCoord2d
glTexCoord2dv
glTexCoord2f
glTexCoord2fv
glTexCoord2i
glTexCoord2iv
glTexCoord2s
glTexCoord2sv
glTexCoord3d
glTexCoord3dv
glTexCoord3f
glTexCoord3fv
glTexCoord3i
glTexCoord3iv
glTexCoord3s
glTexCoord3sv
glTexCoord4d
glTexCoord4dv
glTexCoord4f
glTexCoord4fv
glTexCoord4i
glTexCoord4iv
glTexCoord4s
glTexCoord4sv
glTexCoordPointer
glTexEnvf
glTexEnvfv
glTexEnvi
glTexEnviv
glTexGend
glTexGendv
glTexGenf
glTexGenfv
glTexGeni
glTexGeniv
glTexImage1D
glTexImage2D
glTexParameterf
glTexParameterfv
glTexParameteri
glTexParameteriv
glTexSubImage1D
glTexSubImage2D
glTranslated
glTranslatef
glVertex2d
glVertex2dv
glVertex2f
glVertex2fv
glVertex2i
glVertex2iv
glVertex2s
glVertex2sv
glVertex3d
glVertex3dv
glVertex3f
glVertex3fv
glVertex3i
glVertex3iv
glVertex3s
glVertex3sv
glVertex4d
glVertex4dv
glVertex4f
glVertex4fv
glVertex4i
glVertex4iv
glVertex4s
glVertex4sv
glVertexPointer
glViewport
gluBeginCurve
gluBeginPolygon
gluBeginSurface
gluBeginTrim
gluBuild1DMipmaps
gluBuild2DMipmaps
gluCylinder
gluDeleteNurbsRenderer
gluDeleteQuadric
gluDeleteTess
gluDisk
gluEndCurve
gluEndPolygon
gluEndSurface
gluEndTrim
gluErrorString
gluErrorUnicodeStringEXT
gluGetNurbsProperty
gluGetString
gluGetTessProperty
gluLoadSamplingMatrices
gluLookAt
gluNewNurbsRenderer
gluNewQuadric
gluNewTess
gluNextContour
gluNurbsCallback
gluNurbsCurve
gluNurbsProperty
gluNurbsSurface
gluOrtho2D
gluPartialDisk
gluPerspective
gluPickMatrix
gluProject
gluPwlCurve
gluQuadricCallback
gluQuadricDrawStyle
gluQuadricNormals
gluQuadricOrientation
gluQuadricTexture
gluScaleImage
gluSphere
gluTessBeginContour
gluTessBeginPolygon
gluTessCallback
gluTessEndContour
gluTessEndPolygon
gluTessNormal
gluTessProperty
gluTessVertex
gluUnProject
htonl
htons
icosahedron
identifymat3
inet_addr
inet_network
inet_ntoa
initdodec
ioctlsocket
joy32Message
joyConfigChanged
joyGetDevCapsA
joyGetNumDevs
joyGetPos
joyGetPosEx
joyGetThreshold
joyReleaseCapture
joySetCapture
joySetThreshold
keybd_event
length3
lineAccept
lineAddProviderA
lineAddToConference
lineAgentSpecific
lineAnswer
lineBlindTransferA
lineClose
lineCompleteCall
lineCompleteTransfer
lineConfigDialogA
lineConfigDialogEditA
lineConfigProvider
lineDeallocateCall
lineDevSpecific
lineDevSpecificFeature
lineDialA
lineDrop
lineForwardA
lineGatherDigitsA
lineGenerateDigitsA
lineGenerateTone
lineGetAddressCapsA
lineGetAddressIDA
lineGetAddressStatusA
lineGetAgentActivityListA
lineGetAgentCapsA
lineGetAgentGroupListA
lineGetAgentStatusA
lineGetAppPriorityA
lineGetCallInfoA
lineGetCallStatus
lineGetConfRelatedCalls
lineGetCountryA
lineGetDevCapsA
lineGetDevConfigA
lineGetIDA
lineGetIconA
lineGetLineDevStatusA
lineGetMessage
lineGetNewCalls
lineGetNumRings
lineGetProviderListA
lineGetRequestA
lineGetStatusMessages
lineGetTranslateCapsA
lineHandoffA
lineHold
lineInitialize
lineInitializeExA
lineMakeCallA
lineMonitorDigits
lineMonitorMedia
lineMonitorTones
lineNegotiateAPIVersion
lineNegotiateExtVersion
lineOpenA
lineParkA
linePickupA
linePrepareAddToConferenceA
lineProxyMessage
lineProxyResponse
lineRedirectA
lineRegisterRequestRecipient
lineReleaseUserUserInfo
lineRemoveFromConference
lineRemoveProvider
lineSecureCall
lineSendUserUserInfo
lineSetAgentActivity
lineSetAgentGroup
lineSetAgentState
lineSetAppPriorityA
lineSetAppSpecific
lineSetCallData
lineSetCallParams
lineSetCallPrivilege
lineSetCallQualityOfService
lineSetCallTreatment
lineSetCurrentLocation
lineSetDevConfigA
lineSetLineDevStatus
lineSetMediaControl
lineSetMediaMode
lineSetNumRings
lineSetStatusMessages
lineSetTerminal
lineSetTollListA
lineSetupConferenceA
lineSetupTransferA
lineShutdown
lineSwapHold
lineTranslateAddressA
lineTranslateDialogA
lineUncompleteCall
lineUnhold
lineUnparkA
listen
long_array_from_ndr
long_from_ndr
long_from_ndr_temp
lstrcatA
lstrcmpA
lstrcmpiA
lstrcpyA
lstrcpynA
lstrlenA
m_popmatrix
m_pushmatrix
m_scale
m_translate
m_xformpt
m_xformptonly
makeModelPtr
mci32Message
mciDriverNotify
mciDriverYield
mciExecute
mciFreeCommandResource
mciGetCreatorTask
mciGetDeviceIDA
mciGetDeviceIDFromElementIDA
mciGetDriverData
mciGetErrorStringA
mciGetYieldProc
mciLoadCommandResource
mciSendCommandA
mciSendStringA
mciSetDriverData
mciSetYieldProc
memmoveInternal
mid32Message
midiConnect
midiDisconnect
midiInAddBuffer
midiInClose
midiInGetDevCapsA
midiInGetErrorTextA
midiInGetID
midiInGetNumDevs
midiInMessage
midiInOpen
midiInPrepareHeader
midiInReset
midiInStart
midiInStop
midiInUnprepareHeader
midiOutCacheDrumPatches
midiOutCachePatches
midiOutClose
midiOutGetDevCapsA
midiOutGetErrorTextA
midiOutGetID
midiOutGetNumDevs
midiOutGetVolume
midiOutLongMsg
midiOutMessage
midiOutOpen
midiOutPrepareHeader
midiOutReset
midiOutSetVolume
midiOutShortMsg
midiOutUnprepareHeader
midiStreamClose
midiStreamOpen
midiStreamOut
midiStreamPause
midiStreamPosition
midiStreamProperty
midiStreamRestart
midiStreamStop
midl_allocate
mixerClose
mixerGetControlDetailsA
mixerGetDevCapsA
mixerGetID
mixerGetLineControlsA
mixerGetLineInfoA
mixerGetNumDevs
mixerMessage
mixerOpen
mixerSetControlDetails
mmDrvInstall
mmGetCurrentTask
mmTaskBlock
mmTaskCreate
mmTaskSignal
mmTaskYield
mmioAdvance
mmioAscend
mmioClose
mmioCreateChunk
mmioDescend
mmioFlush
mmioGetInfo
mmioInstallIOProcA
mmioOpenA
mmioRead
mmioRenameA
mmioSeek
mmioSendMessage
mmioSetBuffer
mmioSetInfo
mmioStringToFOURCCA
mmioWrite
mmsystemGetVersion
mod32Message
mouse_event
mxd32Message
normalize
ntohl
ntohs
octahedron
pSetupDiGetDeviceInfoContext
pSetupDiSetDeviceInfoContext
pSetupDirectoryIdToPath
pSetupGetField
pSetupGetOsLoaderDriveAndPath
pSetupGetVersionDatum
pSetupGuidFromString
pSetupIsGuidNull
pSetupMakeSurePathExists
pSetupSetSystemSourcePath
pSetupStringFromGuid
pentagon
perpnorm
phoneClose
phoneConfigDialogA
phoneDevSpecific
phoneGetButtonInfoA
phoneGetData
phoneGetDevCapsA
phoneGetDisplay
phoneGetGain
phoneGetHookSwitch
phoneGetIDA
phoneGetIconA
phoneGetLamp
phoneGetMessage
phoneGetRing
phoneGetStatusA
phoneGetStatusMessages
phoneGetVolume
phoneInitialize
phoneInitializeExA
phoneNegotiateAPIVersion
phoneNegotiateExtVersion
phoneOpen
phoneSetButtonInfoA
phoneSetData
phoneSetDisplay
phoneSetGain
phoneSetHookSwitch
phoneSetLamp
phoneSetRing
phoneSetStatusMessages
phoneSetVolume
phoneShutdown
poll
putmsg
rcmd
recorditem
recv
recvfrom
rexec
rresvport
s_ioctl
s_open
s_perror
samepoint
scalarmult
select
send
sendto
serverTrapThread
seterrorfunc
sethostname
setsockopt
short_array_from_ndr
short_from_ndr
short_from_ndr_temp
shutdown
sndPlaySoundA
socket
solidTeapot
sqlite3_aggregate_context
sqlite3_aggregate_count
sqlite3_bind_blob
sqlite3_bind_double
sqlite3_bind_int
sqlite3_bind_int64
sqlite3_bind_null
sqlite3_bind_text
sqlite3_bind_text16
sqlite3_busy_handler
sqlite3_busy_timeout
sqlite3_close
sqlite3_column_blob
sqlite3_column_bytes
sqlite3_column_bytes16
sqlite3_column_count
sqlite3_column_decltype
sqlite3_column_decltype16
sqlite3_column_double
sqlite3_column_int
sqlite3_column_int64
sqlite3_column_name
sqlite3_column_name16
sqlite3_column_text
sqlite3_column_text16
sqlite3_column_type
sqlite3_complete
sqlite3_complete16
sqlite3_create_function
sqlite3_create_function16
sqlite3_errcode
sqlite3_errmsg
sqlite3_errmsg16
sqlite3_finalize
sqlite3_free
sqlite3_interrupt
sqlite3_last_insert_rowid
sqlite3_mprintf
sqlite3_open
sqlite3_open16
sqlite3_prepare
sqlite3_prepare16
sqlite3_reset
sqlite3_result_blob
sqlite3_result_double
sqlite3_result_error
sqlite3_result_error16
sqlite3_result_int
sqlite3_result_int64
sqlite3_result_null
sqlite3_result_text
sqlite3_result_text16
sqlite3_result_value
sqlite3_set_authorizer
sqlite3_step
sqlite3_user_data
sqlite3_value_blob
sqlite3_value_bytes
sqlite3_value_bytes16
sqlite3_value_double
sqlite3_value_int
sqlite3_value_int64
sqlite3_value_text
sqlite3_value_text16
sqlite3_value_type
sqlite3_vmprintf
subdivide
tapiGetLocationInfoA
tapiPlaySound
tapiRequestDrop
tapiRequestMakeCallA
tapiRequestMediaCallA
tetrahedron
tid32Message
timeBeginPeriod
timeEndPeriod
timeGetDevCaps
timeGetSystemTime
timeGetTime
timeKillEvent
timeSetEvent
tkCloseWindow
tkCreateBitmapFont
tkCreateFilledFont
tkCreateOutlineFont
tkCreateStrokeFont
tkDIBImageLoad
tkDisplayFunc
tkDrawStr
tkErrorPopups
tkExec
tkExposeFunc
tkGetColorMapSize
tkGetDisplayMode
tkGetDisplayModeID
tkGetDisplayModePolicy
tkGetHDC
tkGetHRC
tkGetHWND
tkGetMouseLoc
tkIdleFunc
tkInitDisplayMode
tkInitDisplayModeID
tkInitDisplayModePolicy
tkInitPosition
tkInitWindow
tkKeyDownFunc
tkMouseDownFunc
tkMouseMoveFunc
tkMouseUpFunc
tkQuit
tkRGBImageLoad
tkReshapeFunc
tkSetFogRamp
tkSetGreyRamp
tkSetOneColor
tkSetRGBMap
tkSwapBuffers
tkWndProc
tree_into_ndr
tree_peek_ndr
tree_size_ndr
videoThunk32
waveInAddBuffer
waveInClose
waveInGetDevCapsA
waveInGetErrorTextA
waveInGetID
waveInGetNumDevs
waveInGetPosition
waveInMessage
waveInOpen
waveInPrepareHeader
waveInReset
waveInStart
waveInStop
waveInUnprepareHeader
waveOutBreakLoop
waveOutClose
waveOutGetDevCapsA
waveOutGetErrorTextA
waveOutGetID
waveOutGetNumDevs
waveOutGetPitch
waveOutGetPlaybackRate
waveOutGetPosition
waveOutGetVolume
waveOutMessage
waveOutOpen
waveOutPause
waveOutPrepareHeader
waveOutReset
waveOutRestart
waveOutSetPitch
waveOutSetPlaybackRate
waveOutSetVolume
waveOutUnprepareHeader
waveOutWrite
wglChoosePixelFormat
wglCopyContext
wglCreateContext
wglCreateLayerContext
wglDeleteContext
wglDescribeLayerPlane
wglDescribePixelFormat
wglGetCurrentContext
wglGetCurrentDC
wglGetDefaultProcAddress
wglGetLayerPaletteEntries
wglGetPixelFormat
wglGetProcAddress
wglMakeCurrent
wglRealizeLayerPalette
wglSetLayerPaletteEntries
wglSetPixelFormat
wglShareLists
wglSwapBuffers
wglSwapLayerBuffers
wglSwapMultipleBuffers
wglUseFontBitmapsA
wglUseFontOutlinesA
wid32Message
winmmSetDebugLevel
wireTeapot
wod32Message
wvsprintfA
xformvec3
", EndOfFunctionsList: 0]
____________________________________________________________________________________________
____________________________________________________________________________________________

[OneApiInfo: ? #2000] [ApiComment: 0    ApiCommentMax: 0]
[NotYetApiInfo: "
 Not yet. Under developement.
 
 Only the usual Functions are available, actually.", 0]

; In: edx = start of possible Api call (DLL or Function)
; see EquatesCompletion   GetFullStatementlenght    SearchEndOfLine

Proc WinApiFirstPass:
    Arguments @ApiNameStart
    Uses ecx, edx, esi, edi

    mov edx D@ApiNameStart
    dec edx | mov esi edx

    While B$esi-1 <> '.'
        inc esi
        If B$esi = "'"
            ExitP
        Else_If B$esi = '"'
            ExitP
        End_If
    End_While

    mov edi Win32Functions, ecx 0

    .While edi < EndOfFunctionsList
        mov al B$esi+ecx

        ..If al > B$edi+ecx
            While B$edi <> LF | inc edi | End_While | inc edi | mov ecx 0

        ..Else_If al < B$edi+ecx
            ExitP

        ..Else
            inc ecx
            .If B$edi+ecx = CR
              ; Name in List shorter than Source one:
                add edi ecx | add edi 2 | mov ecx 0
            .Else
                If B$esi+ecx+1 = '"'
                    call SearchInFunctionsFile
                    call 'RosMem.VMemFree' D$Win32ApiList | mov D$Win32ApiList 0
                Else_If B$esi+ecx+1 = "'"
                    call SearchInFunctionsFile
                    call 'RosMem.VMemFree' D$Win32ApiList | mov D$Win32ApiList 0
                End_If
            .End_If

        ..End_If
    .End_While

EndP

; see EquatesCompletion
Proc SearchInFunctionsFile:

    mov edx esi
    call OpenApiFunctionsFile CfgData.EquatesName, Win32ApiList, ApiFileSize
    On eax = &FALSE, ExitP
    ;On B$ApiFileOK = &FALSE, ExitP;ret
    call EncodeFunctionFile D$Win32ApiList, D$ApiFileSize

;DirectSearchInFunctionsFile:
    mov edi D$Win32ApiList

L1: mov esi edx, ecx D$ApiFileSize | sub ecx edi | add ecx D$Win32ApiList

    mov al '.' | repne scasb
    repe cmpsb
    ...If B$esi-1 = "'"
L2:     ..If B$edi-1 = '('
            sub edi 2
            While B$edi <> CR
               dec edi
            End_While
            mov esi edi, edi OneApiInfo, ecx 800
            movsw
            mov eax 'call' | stosd |  mov ax " '" | stosw
L5:         lodsb
            .If al = '('
                mov al "'" | stosb
                If B$esi <> CR
                    mov al 0 | stosb | jmp L8>>
                End_If
                mov al ','
            .End_If
            stosb | cmp al LF | jne L5<

          ; Compute the Max Pos of Comments, for aligned presentation:
            push esi
                mov D$ApiComment 0, D$ApiCommentMax 0
                While B$esi <> ')'
                    lodsb | inc D$ApiComment
                    If al = ';'
                        mov eax D$ApiCommentMax
                        On D$ApiComment > eax, move D$ApiCommentMax D$ApiComment
                    Else_If al = LF
                        mov D$ApiComment 0
                    End_If
                End_While
            pop esi

            mov eax '    ' | stosd | mov D$ApiComment 0 | add D$ApiCommentMax 8
L5:         lodsb | stosb | inc D$ApiComment
            If al = LF
                mov eax '    ' | stosd | mov D$ApiComment 0
            Else_If al = ';'
                dec edi
                mov ecx D$ApiCommentMax | sub ecx D$ApiComment
                mov al ' ' | rep stosb
                mov al ';' | stosb
            End_If
            cmp al ')' | jne L5<
            mov B$edi 0, B$edi-1 ' '
L8:         call 'USER32.DialogBoxParamA' D$hInstance 1000  &NULL ShowApiInfo &NULL
            ExitP
            ;ret
        ..End_If
    ...Else_If B$esi-1 = '"'
        jmp L2<<
    ...Else_If B$esi-1 = 'A'
L3:     On B$esi = "'", jmp L2<<
        On B$esi = '"', jmp L2<<
    ...Else_If B$esi-1 = 'W'
        jmp L3<
    ...End_If
    mov al ')' | repne scasb | cmp B$edi 0 | je L9>
    add esi 2                                          ; +2 for CR/LF
        jmp L1<<
L9:;ret
EndP

[ApiFileSize: ?]
; see EquatesCompletion
[FunctionsApiFileName: B$ "Functions.api", 0]

Proc OpenApiFunctionsFile:  ; Like 'OpenStructureFile'
    Arguments @Input, @pOutputMem, @pFileSize
    Structure @ApiFileNamePath &MAX_PATH, @pFileNameStartDis 0

    call 'RosMem.FastZeroMem' D@ApiFileNamePath, &MAX_PATH
    call AppendFileNameToPath D@Input, D@ApiFileNamePath, FunctionsApiFileName
    call IsFileFound D@ApiFileNamePath
    If eax <> 0
        call 'FastCRT.ReadOpenedFile' &NULL, D@ApiFileNamePath, D@pOutputMem, D@pFileSize, 0
    Else
        call Help D$hwnd, CfgData.B_U_AsmName, IncludeFilesHelp, RosAsmHlpMessage
        xor eax eax
    End_If

EndP

____________________________________________________________________________________________
____________________________________________________________________________________________

[IDD_API_FUNCTIONS_LIST 30000]

Proc ViewApiList:

    call OpenApiFunctionsFile CfgData.EquatesName, Win32ApiList, ApiFileSize
    If eax = &TRUE
        call EncodeFunctionFile D$Win32ApiList, D$ApiFileSize
        call 'USER32.DialogBoxParamA' D$hInstance, IDD_API_FUNCTIONS_LIST, &NULL, ApiChoice, &NULL
    End_If

EndP
____________________________________________________________________________________________

[ShowApiDialogHandle: ?]

Proc ApiChoice:
    Arguments @Adressee, @Message, @wParam, @lParam

    pushad

    .If D@Message = &WM_COMMAND
         If D@wParam = &IDCANCEL
            mov D$ShowApiDialogHandle 0
            call 'RosMem.VMemFree' D$Win32ApiList | mov D$Win32ApiList 0
            call 'User32.EndDialog' D@Adressee, 0
         End_If

        shr D@wParam 16
        If D@wParam = &CBN_SELCHANGE
            call ViewOneApiInfos
        End_If

    .Else_If D@Message = &WM_INITDIALOG

        move D$ShowApiDialogHandle D@Adressee
        call 'USER32.SetClassLongA' D@Adressee, &GCL_HICON, D$wc.hIcon

        call InitApiList D$ShowApiDialogHandle, Win32FunctionsNew, D$Win32FcnsCnt

    .Else_If D@Message = &WM_CTLCOLOREDIT
        If B$FirstCTLCOLOREDIT = &TRUE
            call 'USER32.SendMessageA' D@lParam, &EM_SETSEL, 0, 0
            mov B$FirstCTLCOLOREDIT &FALSE
        End_If
        call 'GDI32.SetBkColor' D@wParam D$CfgData.DialogsBackColor
        popad | mov eax D$DialogsBackGroundBrushHandle | ExitP;jmp L9>

    .Else
        popad | mov eax &FALSE | ExitP;jmp L9>

    .End_If

    popad | mov eax &TRUE

L9:

EndP
____________________________________________________________________________________________

[IDC_API_LIST_COMBOBOX 10]
[IDC_API_LIST_EDIT 11]

Proc InitApiList:
    Arguments @hDlg, @pFcnList, @FcnCount
    Local @CurPos, @iCounter
    Uses esi, ecx, edx

    mov eax D@FcnCount | mov D@FcnCount eax
    mov esi D@pFcnList
    Do
        mov eax D$esi
        call 'USER32.SendDlgItemMessageA' D@hDlg, IDC_API_LIST_COMBOBOX, &CB_ADDSTRING, 0, eax
        add esi 4
        dec D@FcnCount
    Repeat_Until_Zero

EndP
____________________________________________________________________________________________

[ApiItem: ? #10]

ViewOneApiInfos:
    call 'USER32.SendDlgItemMessageA' D$ShowApiDialogHandle IDC_API_LIST_COMBOBOX &CB_GETCURSEL  0 0
    call 'USER32.SendDlgItemMessageA' D$ShowApiDialogHandle IDC_API_LIST_COMBOBOX &CB_GETLBTEXT eax ApiItem
    mov edx ApiItem
    mov edi D$Win32ApiList

L1: mov esi ApiItem, ecx D$ApiFileSize | sub ecx edi | add ecx D$Win32ApiList
    On ecx = 0, jmp L9>> ;ret

    mov al '.' | repne scasb | On ecx = 0, ret

    repe cmpsb
    ...If ecx = 0
        ret
    ...Else_If B$esi-1 = 0
L2:     ..If B$edi-1 = '('
            sub edi 2
            While B$edi <> CR
               dec edi
            End_While
            mov esi edi, edi OneApiInfo, ecx 800
            movsw
            mov eax 'call' | stosd |  mov ax " '" | stosw
L5:         lodsb
            .If al = '('
                mov al "'" | stosb
                If B$esi <> CR
                    mov al 0 | stosb | jmp L8>>
                End_If
                mov al ','
            .End_If
            stosb | cmp al LF | jne L5<

; Compute the Max Pos of Comments, for aligned presentation:
            push esi
                mov D$ApiComment 0, D$ApiCommentMax 0
                While B$esi <> ')'
                    lodsb | inc D$ApiComment
                    If al = ';'
                        mov eax D$ApiCommentMax
                        On D$ApiComment > eax, move D$ApiCommentMax D$ApiComment
                    Else_If al = LF
                        mov D$ApiComment 0
                    End_If
                End_While
            pop esi

            mov eax '    ' | stosd | mov D$ApiComment 0 | add D$ApiCommentMax 8
L5:         lodsb | stosb | inc D$ApiComment
            If al = LF
                mov eax '    ' | stosd | mov D$ApiComment 0
            Else_If al = ';'
                dec edi
                mov ecx D$ApiCommentMax | sub ecx D$ApiComment
                mov al ' ' | rep stosb
                mov al ';' | stosb
            End_If
            cmp al ')' | jne L5<
            mov B$edi 0, B$edi-1 ' '
L8:         call 'USER32.SendDlgItemMessageA' D$ShowApiDialogHandle, IDC_API_LIST_EDIT, &WM_SETTEXT, 0, OneApiInfo
            ret
        ..End_If

    ...Else_If B$esi-1 = 'A'
L3:     On B$esi = 0, jmp L2<<

    ...Else_If B$esi-1 = 'W'
        jmp L3<
    ...End_If
    mov al ')' | repne scasb | On B$edi = 0, jmp L9>
    On ecx = 0, jmp L9> ;ret
    add edi 2 | jmp L1<<                                       ; +2 for CR/LF

L9: call 'USER32.SendDlgItemMessageA' D$ShowApiDialogHandle, IDC_API_LIST_EDIT, &WM_SETTEXT, 0, NotYetApiInfo
ret

____________________________________________________________________________________________
____________________________________________________________________________________________

[API_CNV_TYPE_BASIC 0] ; Basic dll name, such as kernel32, gdi32 etc etc
[API_CNV_TYPE_CALLBACK 1] ; call back or unkonwn name, marked as 'xxxx'
[API_CNV_TYPE_DUAL_VERSIONS 2] ; we can have 2 versions of the Api. For NT or 95 etc.
[API_CNV_TYPE_UNKNOWN 3] ; An error or the function does not have any api or callback token marked on the functions.api

[ApiDataFcn:
 ApiDataFcn.DataStart: D$ 0
 ApiDataFcn.DataSize: D$ 0
 ApiDataFcn.DllName: D$ 0
 ApiDataFcn.DllNameSize: D$ 0
 ApiDataFcn.Type: D$ 0
 ApiDataFcn.FunctionName: D$ 0
 ApiDataFcn.FunctionNameSize: D$ 0
 ApiDataFcn.ContentData: D$ 0 ; all other info relies here. Parameters, comments etc
 ApiDataFcn.ContentDataSize: D$ 0]

[ApiDataFcn.DataStartDis 0
 ApiDataFcn.DataSizeDis 4
 ApiDataFcn.DllNameDis 8
 ApiDataFcn.DllNameSizeDis 12
 ApiDataFcn.TypeDis 16
 ApiDataFcn.FunctionNameDis 20
 ApiDataFcn.FunctionNameSizeDis 24
 ApiDataFcn.ContentDataDis 28
 ApiDataFcn.ContentDataSizeDis 32]

[Size_Of_ApiDataFcn 36]

Proc EncodeFunctionFile:
    Arguments @ApiFunctionFile, @ApiFcnFileSize
    Local @ArrayCount, @lpMem, @Output, @EndFile, @pArrayMem, @pCurStart, @pCurLineEnd,
          @pCleanedMem, @CleanedSize, @hCleanedMem
    Uses ebx, esi

    lea eax D@pCleanedMem
    lea ecx D@CleanedSize
    call CleanFcnFile D@ApiFunctionFile, D@ApiFcnFileSize, eax, ecx
    mov D@hCleanedMem eax
    mov esi eax

    ; 1st thing is calculate the total amount of paragraphs in the file
    call CountParagraphsinFcnFile D@hCleanedMem, D@CleanedSize
    mov D@ArrayCount eax
;    call ReplaceTabsWithSpacesinFcnFile D@ApiFunctionFile, D@ApiFcnFileSize, 9, ' '
;ExitP
    mov eax esi | add eax D@CleanedSize | mov D@EndFile eax
    mov eax D@ArrayCount | imul eax Size_Of_ApiDataFcn
    mov D@lpMem 0 | lea ebx D@lpMem
    call 'RosMem.VMemAlloc' ebx, eax
    mov edi eax | mov D@pArrayMem eax

    call GetFcnApiDllFuncNames esi, D@EndFile, edi
    call GetApiDataContent
ExitP
    .Do
        call GetFcnApiDllFuncNames esi, D@EndFile, edi
        ;search end of content
;        mov D$edi+ApiDataFcn.DataStartDis esi
;        mov D@pCurStart esi
;        call SearchEndOfLine esi, D@EndFile
;        mov esi eax | inc esi
    .Loop_Until eax = 0


EndP
____________________________________________________________________________________________

Proc CountParagraphsinFcnFile:
    Arguments @ApiFunctionFile, @ApiFcnFileSize
    Local @EndFile, @iCount
    Uses esi

    mov esi D@ApiFunctionFile
    mov eax esi | add eax D@ApiFcnFileSize | mov D@EndFile eax
    mov D@iCount 0
    Do
        call SearchEndOfLine esi, D@EndFile
        inc D@iCount
        mov esi eax | add esi 2
    Loop_Until eax = 0
    mov eax D@iCount

EndP

____________________________________________________________________________________________

Proc ReplaceTabsWithSpacesinFcnFile:
    Arguments @ApiFunctionFile, @ApiFcnFileSize, @ChatToFind, @CharToReplace
    Local @EndFile, @iCount, @CurSize, @pChar
    Uses esi, ecx, ebx

    mov esi D@ApiFunctionFile
    mov eax esi | add eax D@ApiFcnFileSize | mov D@EndFile eax
    mov eax D@ApiFcnFileSize | mov D@CurSize eax
    lea ecx D@pChar | mov D@pChar 0 | mov eax D@ChatToFind | mov B$ecx al
    mov ebx D@CharToReplace
    mov D@iCount 0
    Do
        mov eax D@EndFile | sub eax esi
        lea ecx D@pChar
        call 'FastCRT.SIMD_BinaryScan' esi, eax, ecx, 1
        mov esi eax
        Test_If_Not_Zero eax
            mov B$esi bl
        Test_End
        inc esi
    Loop_Until eax = 0


EndP
____________________________________________________________________________________________

Proc CleanFcnFile:
    Arguments @Input, @InpuSize, @pOutput, @pOutputSize
    Local @StartOutput, @SrcEnd
    Uses esi, edi

    call ReplaceTabsWithSpacesinFcnFile D@Input, D@InpuSize, 9, ' '

    call 'RosMem.VMemAlloc' D@pOutput, D@InpuSize
    mov D@StartOutput eax
    mov edi eax

    mov eax D@Input | mov esi eax  | add eax D@InpuSize | mov D@SrcEnd eax
    If B$esi = ' '
        call SkipSpaces esi, D@SrcEnd
        add esi eax
    End_If

    mov esi D@Input
    .Do
        .If B$esi = ' '
            call SkipSpaces esi, D@SrcEnd
            add esi eax
            If_Or B$edi-1 = LF, B$edi-1 = '('
                movsb
            Else_if B$edi-1 = '*'
                movsb
            Else
                mov B$edi ' ' | inc edi
            End_If
        .Else_If W$esi = CRLF
            If W$edi-2 <> CRLF
                movsw
            Else
                add esi 2
            End_If
        .Else
            movsb
        .End_If
    .Loop_Until B$esi = 0

    mov esi D@pOutputSize
    mov eax edi | sub eax D@StartOutput | mov D$esi eax
    mov eax D@StartOutput

EndP
____________________________________________________________________________________________

Proc GetFcnApiDllFuncNames:
    Arguments @InputPos, @FileEnd, @OutputStruct
    Local @pCurStart, @pChar, @DataSize
    Uses edi, esi, ecx

    mov D$edi+ApiDataFcn.DataStartDis esi
    mov D@pCurStart esi

    mov eax D@FileEnd | sub eax esi | mov D@DataSize eax
    lea ecx D@pChar | mov B$ecx '.'
    ;call 'FastCRT.SIMD_BinaryScan' D@pCurStart, eax, ecx, 1
    call SIMD_BinaryScan D@pCurStart, eax, ecx, 1
    If eax <> 0
        mov B$eax 0
        mov ecx eax | sub ecx D@pCurStart | mov D$edi+ApiDataFcn.DllNameSizeDis ecx
        mov D$edi+ApiDataFcn.DllNameDis esi
    End_If
    inc eax | mov D@pCurStart eax

    mov D$edi+ApiDataFcn.FunctionNameDis eax
    lea ecx D@pChar | mov B$ecx '('
    call 'FastCRT.SIMD_BinaryScan' D@pCurStart, D@DataSize, ecx, 1
    mov ecx eax | sub ecx D@pCurStart | mov D$edi+ApiDataFcn.FunctionNameSizeDis ecx

    ; Identify the type of dlls
    ..If D$edi+ApiDataFcn.DllNameDis <> 0
        mov esi D$edi+ApiDataFcn.DllNameDis
        mov D$edi+ApiDataFcn.TypeDis API_CNV_TYPE_BASIC
        .If D$esi = 'xxxx'
            mov D$edi+ApiDataFcn.TypeDis API_CNV_TYPE_CALLBACK
        .Else
            lea ecx D@pChar | mov B$ecx ' '
            ;call 'FastCRT.SIMD_BinaryScan' D$edi+ApiDataFcn.DllNameDis, D$edi+ApiDataFcn.DllNameSizeDis, ecx, 1
            call SIMD_BinaryScan D$edi+ApiDataFcn.DllNameDis, D$edi+ApiDataFcn.DllNameSizeDis, ecx, 1
            If eax <> 0
                mov D$edi+ApiDataFcn.TypeDis API_CNV_TYPE_DUAL_VERSIONS
            End_If
        .End_If
    ..Else
        mov D$edi+ApiDataFcn.TypeDis API_CNV_TYPE_UNKNOWN
    ..End_If

    call SearchEndOfLine D@pCurStart, D@FileEnd
    add eax 2 ; skip CRLF

EndP

Proc GetApiDataContent:

EndP




;;
        SIMD_BinaryScan
            This function performs a binary search for a chunk of data (pSearchPattern) within another larger dataset (pDataBuffer).
            It uses SSE2 instructions for optimization and speed, especially with large data sets.
            The function can be used to find data from any size, including strings (case sensitive) on a big text

        Parameters:

            pDataBuffer (in):       Pointer to the start of the larger dataset in which the search is performed.
                                    This is the buffer in which you are searching.
            DataSize (in):          The size (in bytes) of the Data. The size must be bigger or equal to 16 bytes.
            pSearchPattern (in):    Pointer to the start of the Search Pattern (the data chunk to search for within the DataSet).
                                    This is the smaller data chunk you are searching for.
            PatternSize (in):       The size (in bytes) of the SearchPattern.


        Return Value:

            Success: If the Pattern is found, the function returns a pointer to the starting position of the matching chunk in the Dataset.
            Failure: Returns 0 (&NULL) if the Pattern is not found in the Dataset.

        Remarks:
            Main Function Flow:

            1 - Initialize First and Last Byte of the Pattern:
                The first and last bytes of the Pattern are expanded into SSE registers xmm2 and xmm3 for comparison against blocks of the DataSet.

            2 - Loop through Dataset Blocks:
                Each block of 16 bytes from the Dataset is loaded into xmm0 and xmm1 to compare the first and last bytes with the corresponding bytes of the pattern.
                SSE2 instructions (pcmpeqb, pand, pmovmskb) are used to generate masks and compare these blocks efficiently.

            3 - Check for Match:
                If matching bits are found, the position of the first matching byte is retrieved, and a detailed byte-by-byte comparison is done with
                SIMD_ComparePattern to confirm the match.
                If no match is found, the loop continues with the next block of data in the Dataset.

            4 - Handle Remainder:
                If the Dataset's size is not a multiple of 16, any remaining bytes are handled separately at the end of the Dataset.

            5 - Return Result:
                If the pattern is found, the function returns the position of the match; otherwise, it returns 0 (no match).

        Example of usage:
        
        [haystack: B$ "This is a simples string to search within. While trying to find sinp from sinples string", 0]
        [needle: B$ "search wi", 0]

            call 'FastCRT.StrLen' haystack
            mov ebx eax
            call 'FastCRT.StrLen' needle

            call SIMD_BinaryScan haystack, ebx, needle, eax
;;
[GET_FIRST_BIT_SET | bsf eax #1]
[SSE2_EXPAND_BYTE | movd #1 #2 | punpcklbw #1 #1 | punpcklwd #1 #1 | pshufd #1 #1 0]
[SSE2_EXPAND_BYTE_FAST | imul #2 #2 01010101 | movd #1 #2 | pshufd #1 #1 SSE_FILL_DWORDS]
[CLEAR_LEFTMOST_SET16 | mov ax #1 | add #1 0-1 | and #1 ax]
[GET_LAST_BIT_SET | bsr eax #1]

Proc SIMD_BinaryScan::
    Arguments @pDataBuffer, @DataSize, @pSearchPattern, @PatternSize
    Local @BitPos, @StringEnd, @MaxPos
    Structure @XmmPreserve 80, @XMMReg0Dis 0, @XMMReg1Dis 16, @XMMReg2Dis 32, @XMMReg3Dis 48, @XMMReg4Dis 64
    Uses esi, ebx, edx, edi

    xor eax eax
    mov esi D@DataSize
    On esi < D@PatternSize, ExitP ; security. Pattern size cannot be smaller than data size

    ; save the contents xmm registers to avoid altering them
    lea eax D@XMMReg0Dis | movdqu X$eax XMM0
    lea eax D@XMMReg1Dis | movdqu X$eax XMM1
    lea eax D@XMMReg2Dis | movdqu X$eax XMM2
    lea eax D@XMMReg3Dis | movdqu X$eax XMM3

    ; 1st get pointer to the string/data to be found
    mov esi D@pSearchPattern
    ; get the 1st char of the
    movzx eax B$esi | SSE2_EXPAND_BYTE_FAST xmm2 eax ; xmm2 = extended 1st byte of the string xmm2 = Var_First

    mov eax esi | add eax D@PatternSize
    movzx eax B$eax-1 | SSE2_EXPAND_BYTE_FAST xmm3 eax ; xmm3 = extended last byte of the string xmm3 = Var_Last

    mov esi D@pDataBuffer | mov eax esi; | add eax D@DataSize
    If D@DataSize > 16
        add eax D@DataSize
        sub eax 16
    Else
        add eax 16
    End_If
    ;mov eax esi | add eax D@DataSize
    mov D@StringEnd eax
    ..Do
        movups XMM0 X$esi; xmm0 = Var_BlockFirst.
        mov eax D@PatternSize
        movups XMM1 X$esi+eax-1; xmm1 = Var_BlockLast.

        ; we need to create a mask formed by the comparition of the last bytes.
        ; Var_EqFirst = comparition between Var_First and Var_BlockFirst. The result is stored in xmm0
        pcmpeqb xmm0 xmm2   ; compare Var_First with previous Var_BlockFirst = Var_EqFirst

        ; Var_EqLast = comparition between Var_Last and Var_BlockLast. The result is stored in xmm1
        pcmpeqb xmm1 xmm3   ; compare Var_Last with previous Var_BlockLast = Var_EqLast

        pand xmm1 xmm0      ; Now we simply need to and those masks (Var_EqFirst and Var_EqLast). We store in xmm1 to preserve xmm0 to reuse below
        pmovmskb ebx XMM1   ; And finally create that mask and copy it onto eax. Maximum value = 0FFFF
        .Test_If_Not_Zero ebx
            Do
                ; get first bit_set
                GET_FIRST_BIT_SET ebx | mov D@BitPos eax
                lea edi D$esi+eax
                call SIMD_ComparePattern edi, D@pSearchPattern, D@PatternSize
                cmp eax 0 | jnz L2>>

                ;bsr ax bx | btr bx ax | jc L1< ; in practise, the carry flag will be settled only when ebx (bx) is not zero. So, the loop will works whenever ebx <> 0
                ; clear leftmost bit_set
                CLEAR_LEFTMOST_SET16 bx
            Repeat_Until_Zero
            ; now we store the last known bitpos where the string was not matched,
            ; and add it to the string size to get the next position to search
            mov eax D@BitPos | add eax D@PatternSize
        .Test_Else
            pmovmskb eax xmm0 ; And finally create that mask and copy it onto eax. Maximum value = 0FFFF
            Test_If_Not_Zero eax
                ; get last bit_set
                GET_LAST_BIT_SET eax
                inc eax ; The last pair of bits didn´ matched. Therefore, we need to increase only by 1 to do to the next position
            Test_Else
                mov eax 16
            Test_End
        .Test_End
        add esi eax
    ..Loop_Until esi > D@StringEnd

    ; Now handle remainder
    .If D@PatternSize <= 16
        mov esi D@StringEnd
        movups XMM0 X$esi; xmm0 = Var_BlockFirst.
        ; we need to create a mask formed by the comparition of the last bytes.
        ; Var_EqFirst = comparition between Var_First and Var_BlockFirst. The result is stored in xmm0
        pcmpeqb xmm0 xmm2; compare Var_First with previous Var_BlockFirst = Var_EqFirst
        pmovmskb ebx XMM0 ; Create that mask and copy it onto eax. Maximum value = 0FFFF
        .Test_If_Not_Zero ebx
            mov eax 16 | sub eax D@PatternSize | mov D@MaxPos eax
            Do
                ; get first bit_set
                GET_FIRST_BIT_SET ebx; | mov D@BitPos eax
                cmp eax D@MaxPos | jnbe L1> ; exit if data is not below or equal (So, jump if bigger than ...)
                lea edi D$esi+eax
                call SIMD_ComparePattern edi, D@pSearchPattern, D@PatternSize
                cmp eax 0 | jnz L2>
                 ; clear leftmost bit_set
                CLEAR_LEFTMOST_SET16 bx
            Repeat_Until_Zero
        .Test_End
    .End_If
L1:

    xor eax eax

L2:

    lea esi D@XMMReg0Dis | movdqu XMM0 X$esi
    lea edi D@XMMReg1Dis | movdqu XMM1 X$edi
    lea esi D@XMMReg2Dis | movdqu XMM2 X$esi
    lea edi D@XMMReg3Dis | movdqu XMM3 X$edi

EndP

_________________________________________________________________________________________________________________________________________________

;;
    SIMD_ComparePattern

    This function, performs a detailed byte-by-byte comparison of two buffers. It is called once a potential
    match is found by the SSE2 block comparison.

    Parameters:

        pBuffer1 (in):  Pointer to the block in the haystack (loaded in esi).
        pBuffer2 (in):  Pointer to the needle (loaded in edi).
        length (in):    Length (in bytes) of the buffers to be compared.

    Return Value:

        Success: Returns the pointer to pBuffer1 if the contents match exactly.
        Failure: Returns 0 if the contents do not match.

    Remarks:
        This function is an adaptation of memcmp_SSE2, but to be used only inside SIMD_BinaryScan.
        It is also developed for speed, for this reason it don't preserve the registers (except esi)
        that are being used in SIMD_BinaryScan.

;;

Proc SIMD_ComparePattern:
    Arguments @pBuffer1, @pBuffer2, @Lenght
    Local @Reminder
    Uses esi; No need to preserve edi and others registers too since this function is used only inside SIMD_BinaryScan.

    ; Step1 - Check if the lenght is zeroed. If lenght is 0, jump over the whole function
    mov edx D@Lenght
    mov esi D@pBuffer1
    mov edi D@pBuffer2
    and edx 0-16 | mov eax edx | xor edx D@Lenght ; When 0 means lenght is divisible by 16 and we have no remainders, jmp over to the main function

    ; Step2
    .Test_If_Not_Zero eax ; edx = 0 ? no remainders exit
        mov D@Reminder edx
        ; We are working with multiples of 16 bytes, therefore, we can get rid of using shr eax 4 and directly subtract 16 bytes on each loop
        ; On this way we get a bit more of speed while keeping performance. Interesting is that add eax 0-16 seems a bit faster then sub eax 16
        .Do
            movdqu xmm0 X$esi
            movdqu xmm1 X$edi
            pcmpeqd xmm0 xmm1
            movmskps edx xmm0
            If edx <> 0F
                xor eax eax | jmp L4>>
            End_If
            add esi 16
            add edi 16
            add eax 0-16 ; subtract by 16 bytes. Faster then sub
        .Repeat_Until_Zero
        mov edx D@Reminder
    .Test_End

    .Test_If_Not_Zero edx

        ; Now becomes the trick. Here we will calculate the remainders of our previous routine stored in edx
        ; So, assuming our initial value was 43, we now have only 11 as remainder, which is 2 Dwords (8 bytes) + 3 bytes
        ; So we have 2 main blocks to check. One containing only the dwords checking. So, a value whose range is 0 to 12 (multiple of 4 only, so, 0, 4, 8, 12
        ; and other related to the final bytes (3), whose values are a maximum of 3, so 0, 1, 2, 3
        ; We will store the Dwords computation in dl and the Byte computation in dh
        ; This way is faster then we use shr eax 2 or something to divide the dword by 4 and later compute the other byte remainders

        mov dh dl
        and dl 0-4 ; dl = our Dword computation. So, values multiples of 4 only, on a maximum of 12
        xor dh dl ; dh = our byte computation. So, values are multples of 1 only, on a maximum of 3
        Test_If_Not_Zero dl
            ; If dl = 0, so if we have no dwords remainder, jmp over to compute the byte remainders
            mov eax D$esi | cmp eax D$edi | jz L1> | xor eax eax | jmp L4> | L1: | add esi 4 | add edi 4 | add dl 0-4 | jz L2>
            mov eax D$esi | cmp eax D$edi | jz L1> | xor eax eax | jmp L4> | L1: | add esi 4 | add edi 4 | add dl 0-4 | jz L2>
            mov eax D$esi | cmp eax D$edi | jz L1> | xor eax eax | jmp L4> | L1: | add esi 4 | add edi 4
        Test_End
        L2:

        ; check if we have no byte remainders
        Test_If_Not_Zero dh ; dh = our byte computation. So, values are multples of 1 only, on a maximum of 3
            mov eax 0 ; surprisinly a bit faster then xor eax eax
            mov dl B$esi | cmp dl B$edi | jnz L4> | dec dh | jz L2>
            mov dl B$esi+1 | cmp dl B$edi+1 | jnz L4> | dec dh | jz L2>
            mov dl B$esi+2 | cmp dl B$edi+2 | jnz L4>
            L2:
        Test_End
    .Test_End
    mov eax D@pBuffer1
L4:

EndP





























