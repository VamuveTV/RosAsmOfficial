TITLE LinuxStruct_DevOnly


;;

    For development and study only

references: https://www.baeldung.com/linux/executable-and-linkable-format-file
https://www.baeldung.com/linux/compile-32-bit-binary-on-64-bit-os
https://raw.githubusercontent.com/bata24/gef/dev/gef.py
https://git.ustc.edu.cn/cwzsquare/gef/-/blob/dev/gef.py
https://ghidra.re/ghidra_docs/api/ghidra/app/util/bin/format/pe/Constants.html
https://linuxhint.com/understanding_elf_file_format/
https://pt.wikipedia.org/wiki/Executable_and_Linkable_Format
https://en.wikipedia.org/wiki/Executable_and_Linkable_Format
https://www.opensourceforu.com/2020/02/understanding-elf-the-executable-and-linkable-format/
https://www.ics.uci.edu/~aburtsev/238P/hw/hw3-elf/hw3-elf.html
https://www.linkedin.com/pulse/dissection-executable-linkable-format-arturo-victoria-rincon
https://medium.com/@ajmewal/basics-of-elf-executable-and-linkable-format-file-88a516877356
http://www.skyfree.org/linux/references/ELF_Format.pdf
http://refspecs.freestandards.org/elf/elfspec_ppc.pdf
http://refspecs.linuxfoundation.org/ELF/ppc64/PPC-elf64abi.html 
https://refspecs.linuxbase.org/elf/gabi4+/ch5.pheader.html
https://docs.oracle.com/cd/E19120-01/open.solaris/819-0690/chapter6-43405/index.html
https://llvm.org/doxygen/namespacellvm_1_1ELF.html
https://llvm.org/doxygen/BinaryFormat_2ELF_8h_source.html
https://opensource.apple.com/source/cxxfilt/cxxfilt-7/cxxfilt/include/elf/alpha.h.auto.html
https://sites.uclouvain.be/SystInfo/usr/include/elf.h.html

calculating nase address
https://stackoverflow.com/questions/18296276/base-address-of-elf
https://unix.stackexchange.com/questions/669237/how-to-tell-whether-the-p-vaddr-in-elf-program-header-is-the-real-memory-address

elf viewer
http://www.sunshine2k.de/coding/javascript/onlineelfviewer/onlineelfviewer.html

[IMAGE_ELF_HEADER:
 IMAGE_ELF_HEADER.e_magic: B$ 07F 'ELF' ; 4 bytes: 07F + chars E L F . &ELF_MAGIC 07F454C46 (Same as &ELFMAG, but reversed ?)
 IMAGE_ELF_HEADER.e_class: B$ 0 ; 1 = 32 bits (&ELFCLASS32 / &ELF_32_BITS), 2 = 64 bits (&ELFCLASS64 / &ELF_64_BITS) This is waht defines to be 32 or 64 bits
 IMAGE_ELF_HEADER.e_data: B$ 0 ; 1 = Little endian (&ELFDATA2LSB / &ELF_LITTLE_ENDIAN), 2 = Big endian (&ELFDATA2MSB / &ELF_BIG_ENDIAN).. Little endian ios typically as in PE for windows
 IMAGE_ELF_HEADER.e_version1: B$ 0 ; set to 1 (&EV_CURRENT). The current elf version 
 IMAGE_ELF_HEADER.e_OSABI: B$ 0 ; Identifies the target operating system. Typically, this flag is settled as 0 (&OSABI_SYSTEMV), but it can use the following equates:
                                ; &OSABI_SYSTEMV     0 ;  UNIX System V ABI. Same as &ELFOSABI_NONE and &ELFOSABI_SYSV and &ELFOSABI_SYSTEMV
                                ; &OSABI_HPUX        1 ;  Hewlett-Packard HP-UX . Same as &ELFOSABI_HPUX
                                ; &OSABI_NETBSD      2 ;  NetBSD. Same as &ELFOSABI_NETBSD
                                ; &OSABI_LINUX       3 ;  GNU Linux. Same as &ELFOSABI_LINUX
                                ; &OSABI_HURD        4 ;  GNU Hurd. Same as &ELFOSABI_HURD
                                ; &OSABI_86OPEN      5 ;  86Open Common IA32 ABI. Same as &ELFOSABI_86OPEN
                                ; &OSABI_SOLARIS     6 ;  Sun Solaris. Same as &ELFOSABI_SOLARIS
                                ; &OSABI_AIX         7 ;  IBM AIX . Same as &ELFOSABI_AIX
                                ; &OSABI_IRIX        8 ;  SGI Irix. Same as &ELFOSABI_IRIX
                                ; &OSABI_FREEBSD     9 ;  FreeBSD. Same as &ELFOSABI_FREEBSD
                                ; &OSABI_TRU64       0A ;  Compaq TRU64 UNIX. Same as &ELFOSABI_TRU64
                                ; &OSABI_MODESTO     0B ;  Novell Modesto. Same as &ELFOSABI_MODESTO
                                ; &OSABI_OPENBSD     0C ;  OpenBSD. Same as &ELFOSABI_OPENBSD
                                ; &OSABI_OPENVMS     0D ;  OpenVMS. Same as &ELFOSABI_OPENVMS
                                ; &OSABI_NSK         0E ;  Hewlett-Packard Non-Stop Kernel. Same as &ELFOSABI_NSK
                                ; &OSABI_AROS        0F ;  Amiga Research OS. Same as &ELFOSABI_AROS
                                ; &OSABI_FENIXOS     010 ;  The FenixOS highly scalable multi-core OS. Same as &ELFOSABI_FENIXOS
                                ; &OSABI_CLOUDABI    011 ;  Nuxi CloudABI. Same as &ELFOSABI_CLOUDABI
                                ; &OSABI_OPENVOS     012 ;  Stratus Technologies OpenVOS. Same as &ELFOSABI_OPENVOS
                                ; &OSABI_ARM_AEABI   040 ;  ARM EABI. Same as &ELFOSABI_ARM_AEABI
                                ; &OSABI_ARM         061 ;  ARM. Same as &ELFOSABI_ARM
                                ; &OSABI_STANDALONE  0FF ;  Standalone (embedded) application. Same as &ELFOSABI_STANDALONE
 IMAGE_ELF_HEADER.e_OSABIversion: B$ 0  ; Further specifies the ABI version. Its interpretation depends on the target ABI.
                                        ; Linux kernel (after at least 2.6) has no definition of it, so it is ignored for statically-linked executables.
                                        ; In that case, offset and size of EI_PAD are 8. 
                                        ; glibc 2.12+ in case e_ident[EI_OSABI] == 3 treats this field as ABI version of the dynamic linker:
                                        ; it defines a list of dynamic linker's features, treats e_ident[EI_ABIVERSION] as a feature level
                                        ; requested by the shared object (executable or dynamic library) and refuses to load it if an unknown feature
                                        ; is requested, i.e. e_ident[EI_ABIVERSION] is greater than the largest known feature.
 IMAGE_ELF_HEADER.e_pad: B$ 0 #7    ;   Reserved padding bytes. Currently unused. Should be filled with zeros and ignored when read.
 IMAGE_ELF_HEADER.e_type: W$ 0      ; Identifies object file type. It can be one of the following equates:
                                    ; 0 &ET_NONE Unknown.
                                    ; 01 &ET_REL Relocatable file.
                                    ; 02 &ET_EXEC Executable file.
                                    ; 03 &ET_DYN Shared object.
                                    ; 04 &ET_CORE Core file.
                                    ; 0FE00 &ET_LOOS Reserved inclusive range. Operating system specific.
                                    ; 0FEFF &ET_HIOS
                                    ; 0FF00 &ET_LOPROC Reserved inclusive range. Processor specific.
                                    ; 0FFFF &ET_HIPROC
 IMAGE_ELF_HEADER.e_machine: W$ 0   ; Specifies target instruction set architecture. It can be one of the following equates:
                                    ; &EM_386 03 ; Intel 80386
                                    ; &EM_56800EX 0C8 ; Freescale 56800EX Digital Signal Controller (DSC)
                                    ; &EM_68HC05 048 ; Motorola MC68HC05 Microcontroller
                                    ; &EM_68HC08 047 ; Motorola MC68HC08 Microcontroller
                                    ; &EM_68HC11 046 ; Motorola MC68HC11 Microcontroller
                                    ; &EM_68HC12 035 ; Motorola M68HC12
                                    ; &EM_68HC16 045 ; Motorola MC68HC16 Microcontroller
                                    ; &EM_68K 04 ; Motorola m68k family
                                    ; &EM_78KOR 0C7 ; Renesas 78KOR family
                                    ; &EM_8051 0A5 ; Intel 8051 and variants
                                    ; &EM_860 07 ; Intel 80860
                                    ; &EM_88K 05 ; Motorola m88k family
                                    ; &EM_960 013 ; Intel 80960
                                    ; &EM_AARCH64 0B7 ; ARM 64-bit architecture (AARCH64)
                                    ; &EM_ALPHA 029 ; Digital Alpha
                                    ; &EM_ALPHA_UNOFFICIAL 09026 ; Digital Alpha (unofficial)
                                    ; &EM_ALTERA_NIOS2 071 ; Altera Nios II soft-core processor
                                    ; &EM_AMDGPU 0E0 ; AMD GPU architecture
                                    ; &EM_ARC 02D ; Argonaut RISC Core, Argonaut Technologies Inc.
                                    ; &EM_ARC_COMPACT 05D ; ARC International ARCompact processor (old spelling/synonym: EM_ARC_A5)
                                    ; &EM_ARC_COMPACT2 0C3 ; Synopsys ARCompact V2
                                    ; &EM_ARCA 06D ; Arca RISC Microprocessor
                                    ; &EM_ARM 028 ; ARM 32-bit architecture (AARCH32)
                                    ; &EM_AVR 053 ; Atmel AVR 8-bit microcontroller
                                    ; &EM_AVR_UNOFFICIAL 01057 ; AVR (unofficial)
                                    ; &EM_AVR32 0B9 ; Atmel Corporation 32-bit microprocessor family
                                    ; &EM_AVR32_UNOFFICIAL 018AD ; Atmel AVR32 (unofficial)
                                    ; &EM_BA1 0C9 ; Beyond BA1 CPU architecture
                                    ; &EM_BA2 0CA ; Beyond BA2 CPU architecture
                                    ; &EM_BLACKFIN 06A ; Analog Devices Blackfin (DSP) processor
                                    ; &EM_BPF 0F7 ; Linux BPF -- in-kernel virtual machine
                                    ; &EM_C166 074 ; Infineon C16x/XC16x processor
                                    ; &EM_C166_UNOFFICIAL 04688 ; Infineon C166 (unofficial)
                                    ; &EM_CDP 0D7 ; Paneve CDP architecture family
                                    ; &EM_CE 077 ; Freescale Communication Engine RISC core
                                    ; &EM_CLOUDSHIELD 0C0 ; CloudShield architecture family
                                    ; &EM_COGE 0D8 ; Cognitive Smart Memory Processor
                                    ; &EM_COLDFIRE 034 ; Motorola ColdFire
                                    ; &EM_COOL 0D9 ; Bluechip Systems CoolEngine
                                    ; &EM_COREA_1ST 0C1 ; KIPO-KAIST Core-A 1st generation processor family
                                    ; &EM_COREA_2ND 0C2 ; KIPO-KAIST Core-A 2nd generation processor family
                                    ; &EM_CR 067 ; National Semiconductor CompactRISC microprocessor
                                    ; &EM_CR16 0B1 ; National Semiconductor CompactRISC CR16 16-bit microprocessor
                                    ; &EM_CRAYNV2 0AC ; Cray Inc. NV2 vector architecture
                                    ; &EM_CRIS 04C ; Axis Communications 32-bit embedded processor
                                    ; &EM_CRX 072 ; National Semiconductor CompactRISC CRX microprocessor
                                    ; &EM_CSR_KALIMBA 0DB ; CSR Kalimba architecture family
                                    ; &EM_CUDA 0BE ; NVIDIA CUDA architecture
                                    ; &EM_CYPRESS_M8C 0A1 ; Cypress M8C microprocessor
                                    ; &EM_D10V 055 ; Mitsubishi D10V
                                    ; &EM_D10V_UNOFFICIAL 07650 ; Cygnus D10V (unofficial)
                                    ; &EM_D30V 056 ; Mitsubishi D30V
                                    ; &EM_D30V_UNOFFICIAL 07676 ; Cygnus D30V (unofficial)
                                    ; &EM_DLX_UNOFFICIAL 05AA5 ; DLX (unofficial)
                                    ; &EM_DSP24 088 ; New Japan Radio (NJR) 24-bit DSP Processor
                                    ; &EM_DSPIC30F 076 ; Microchip Technology dsPIC30F Digital Signal Controller
                                    ; &EM_DXP 070 ; Icera Semiconductor Inc. Deep Execution Processor
                                    ; &EM_ECOG1 0A8 ; Cyan Technology eCOG1X family
                                    ; &EM_ECOG16 0B0 ; Cyan Technology eCOG16 family
                                    ; &EM_ECOG1X 0A8 ; Cyan Technology eCOG1X family
                                    ; &EM_ECOG2 086 ; Cyan Technology eCOG2 microprocessor
                                    ; &EM_EPIPHANY_UNOFFICIAL 01223 ; Adapteva Epiphany (unofficial)
                                    ; &EM_ETPU 0B2 ; Freescale Extended Time Processing Unit
                                    ; &EM_EXCESS 06F ; eXcess: 16/32/64-bit configurable embedded CPU
                                    ; &EM_F2MC16 068 ; Fujitsu F2MC16
                                    ; &EM_FAKE_ALPHA 029 ; Same as EM_ALPHA
                                    ; &EM_FIREPATH 04E ; Element 14 64-bit DSP Processor
                                    ; &EM_FR20 025 ; Fujitsu FR20
                                    ; &EM_FR30 054 ; Fujitsu FR30
                                    ; &EM_FR30_UNOFFICIAL 03330 ; FR30 (unofficial)
                                    ; &EM_FRV_UNOFFICIAL 05441 ; Cygnus FR-V (unofficial)
                                    ; &EM_FT32 0DE ; FTDI Chip FT32 high performance 32-bit RISC architecture
                                    ; &EM_FX66 042 ; Siemens FX66 microcontroller
                                    ; &EM_H8_300 02E ; Hitachi H8/300
                                    ; &EM_H8_300H 02F ; Hitachi H8/300H
                                    ; &EM_H8_500 031 ; Hitachi H8/500
                                    ; &EM_H8S 030 ; Hitachi H8S
                                    ; &EM_HUANY 051 ; Harvard University machine-independent object files
                                    ; &EM_IA_64 032 ; Intel IA-64 processor architecture
                                    ; &EM_IAMCU 06 ; Intel MCU
                                    ; &EM_INTEL205 0CD ; Reserved by Intel
                                    ; &EM_INTEL206 0CE ; Reserved by Intel
                                    ; &EM_INTEL207 0CF ; Reserved by Intel
                                    ; &EM_INTEL208 0D0 ; Reserved by Intel
                                    ; &EM_INTEL209 0D1 ; Reserved by Intel
                                    ; &EM_IP2K 065 ; Ubicom IP2xxx microcontroller family
                                    ; &EM_IP2K_UNOFFICIAL 08217 ; Ubicom IP2xxx (unofficial)
                                    ; &EM_IQ2000_UNOFFICIAL 0FEBA ; Vitesse IQ2000 (unofficial)
                                    ; &EM_JAVELIN 04D ; Infineon Technologies 32-bit embedded processor
                                    ; &EM_K10M 0B5 ; Intel K10M
                                    ; &EM_KM32 0D2 ; KM211 KM32 32-bit processor
                                    ; &EM_KMX16 0D4 ; KM211 KMX16 16-bit processor
                                    ; &EM_KMX32 0D3 ; KM211 KMX32 32-bit processor
                                    ; &EM_KMX8 0D5 ; KM211 KMX8 8-bit processor
                                    ; &EM_KVARC 0D6 ; KM211 KVARC processor
                                    ; &EM_L10M 0B4 ; Intel L10M
                                    ; &EM_LANAI 0F4 ; Lanai 32-bit processor
                                    ; &EM_LATTICEMICO32 08A ; RISC processor for Lattice FPGA architecture
                                    ; &EM_LOONGARCH 0102 ; LoongArch
                                    ; &EM_M16C 075 ; Renesas M16C series microprocessors
                                    ; &EM_M32 01 ; AT&T WE 32100
                                    ; &EM_M32C 078 ; Renesas M32C series microprocessors
                                    ; &EM_M32C_UNOFFICIAL 0FEB0 ; Renesas M32C (unofficial)
                                    ; &EM_M32R 058 ; Mitsubishi M32R
                                    ; &EM_M32R_UNOFFICIAL 09041 ; Cygnus M32R (unofficial)
                                    ; &EM_MANIK 0AB ; M2000 Reconfigurable RISC Microprocessor
                                    ; &EM_MAX 066 ; MAX Processor
                                    ; &EM_MAXQ30 0A9 ; Dallas Semiconductor MAXQ30 Core Micro-controllers
                                    ; &EM_MCHP_PIC 0CC ; Microchip 8-bit PIC(r) family
                                    ; &EM_MCST_ELBRUS 0AF ; MCST Elbrus general purpose hardware architecture
                                    ; &EM_ME16 03B ; Toyota ME16 processor
                                    ; &EM_MEP_UNOFFICIAL 0F00D ; Toshiba MeP (unofficial)
                                    ; &EM_METAG 0AE ; Imagination Technologies META processor architecture
                                    ; &EM_MICROBLAZE 0BD ; Xilinx MicroBlaze 32-bit RISC soft processor core
                                    ; &EM_MICROBLAZE_UNOFFICIAL 0BAAB ; Old MicroBlaze (unofficial)
                                    ; &EM_MIPS 08 ; MIPS R3000 big-endian
                                    ; &EM_MIPS_RS3_LE 0A ; MIPS RS3000 Little-endian
                                    ; &EM_MIPS_X 033 ; Stanford MIPS-X
                                    ; &EM_MMA 036 ; Fujitsu MMA Multimedia Accelerator
                                    ; &EM_MMDSP_PLUS 0A0 ; STMicroelectronics 64bit VLIW Data Signal Processor
                                    ; &EM_MMIX 050 ; Donald Knuth's educational 64-bit processor
                                    ; &EM_MN10200 05A ; Matsushita MN10200
                                    ; &EM_MN10200_UNOFFICIAL 0DEAD ; Cygnus MN10200 (unofficial)
                                    ; &EM_MN10300 059 ; Matsushita MN10300
                                    ; &EM_MN10300_UNOFFICIAL 0BEEF ; Cygnus MN10300 (unofficial)
                                    ; &EM_MOXIE 0DF ; Moxie processor family
                                    ; &EM_MOXIE_UNOFFICIAL 0FEED ; Moxie (unofficial)
                                    ; &EM_MSP430 069 ; Texas Instruments embedded microcontroller msp430
                                    ; &EM_MSP430_UNOFFICIAL 01059 ; MSP430 (unofficial)
                                    ; &EM_MT_UNOFFICIAL 02530 ; Morpho MT (unofficial)
                                    ; &EM_NCPU 038 ; Sony nCPU embedded RISC processor
                                    ; &EM_NDR1 039 ; Denso NDR1 microprocessor
                                    ; &EM_NDS32 0A7 ; Andes Technology compact code size embedded RISC processor family
                                    ; &EM_NIOS_UNOFFICIAL 0FEBB ; NIOS (unofficial)
                                    ; &EM_NONE 0 ; No machine
                                    ; &EM_NORC 0DA ; Nanoradio Optimized RISC
                                    ; &EM_NS32K 061 ; National Semiconductor 32000 series
                                    ; &EM_NUM 05F ; Same as EM_VIDEOCORE
                                    ; &EM_OPEN8 0C4 ; Open8 8-bit RISC soft processor core
                                    ; &EM_OPENRISC 05C ; OpenRISC 32-bit embedded processor
                                    ; &EM_OPENRISC_OLD 03426 ; OpenRISC (obsolete)
                                    ; &EM_OPENRISC_OLD2 08472 ; OpenRISC (obsolete)
                                    ; &EM_PARISC 0F ; Hewlett-Packard PA-RISC
                                    ; &EM_PCP 037 ; Siemens PCP
                                    ; &EM_PDP10 040 ; Digital Equipment Corp. PDP-10
                                    ; &EM_PDP11 041 ; Digital Equipment Corp. PDP-11
                                    ; &EM_PDSP 03F ; Sony DSP Processor
                                    ; &EM_PJ 05B ; picoJava
                                    ; &EM_PPC 014 ; PowerPC
                                    ; &EM_PPC_UNOFFICIAL 09025 ; Cygnus PowerPC (unofficial)
                                    ; &EM_PPC64 015 ; 64-bit PowerPC
                                    ; &EM_PRISM 052 ; SiTera Prism
                                    ; &EM_QDSP6 0A4 ; QUALCOMM DSP6 Processor
                                    ; &EM_R32C 0A2 ; Renesas R32C series microprocessors
                                    ; &EM_RCE 027 ; Motorola RCE
                                    ; &EM_RH32 026 ; TRW RH-32
                                    ; &EM_RISCV 0F3 ; RISC-V
                                    ; &EM_RL78 0C5 ; Renesas RL78 family
                                    ; &EM_RS08 084 ; Freescale RS08 embedded processor
                                    ; &EM_RX 0AD ; Renesas RX family
                                    ; &EM_S370 09 ; IBM System/370 Processor
                                    ; &EM_S390 016 ; IBM System/390 Processor
                                    ; &EM_S390_OLD 0A390 ; IBM S/390 (obsolete)
                                    ; &EM_SCORE7 087 ; Sunplus S+core7 RISC processor
                                    ; &EM_SE_C17 08B ; Seiko Epson C17 family
                                    ; &EM_SE_C33 06B ; S1C33 Family of Seiko Epson processors
                                    ; &EM_SEP 06C ; Sharp embedded microprocessor
                                    ; &EM_SH 02A ; Hitachi SH
                                    ; &EM_SHARC 085 ; Analog Devices SHARC family of 32-bit DSP processors
                                    ; &EM_SLE9X 0B3 ; Infineon Technologies SLE9X core
                                    ; &EM_SNP1K 063 ; Trebia SNP 1000 processor
                                    ; &EM_SPARC 02 ; SUN SPARC
                                    ; &EM_SPARC32PLUS 012 ; Enhanced instruction set SPARC
                                    ; &EM_SPARCV9 02B ; SPARC Version 9
                                    ; &EM_SPU 017 ; IBM SPU/SPC
                                    ; &EM_ST100 03C ; STMicroelectronics ST100 processor
                                    ; &EM_ST19 04A ; STMicroelectronics ST19 8-bit microcontroller
                                    ; &EM_ST200 064 ; STMicroelectronics ST200 microcontroller
                                    ; &EM_ST7 044 ; STMicroelectronics ST7 8-bit microcontroller
                                    ; &EM_ST9PLUS 043 ; STMicroelectronics ST9+ 8/16 bit microcontroller
                                    ; &EM_STARCORE 03A ; Motorola Star*Core processor
                                    ; &EM_STM8 0BA ; STMicroeletronics STM8 8-bit microcontroller
                                    ; &EM_STXP7X 0A6 ; STMicroelectronics STxP7x family of configurable and extensible RISC processors
                                    ; &EM_SVX 049 ; Silicon Graphics SVx
                                    ; &EM_TI_ARP32 08F ; Texas Instruments Application Specific RISC Processor, 32bit fetch
                                    ; &EM_TI_C2000 08D ; The Texas Instruments TMS320C2000 DSP family
                                    ; &EM_TI_C5500 08E ; The Texas Instruments TMS320C55x DSP family
                                    ; &EM_TI_C6000 08C ; The Texas Instruments TMS320C6000 DSP family
                                    ; &EM_TI_PRU 090 ; Texas Instruments Programmable Realtime Unit
                                    ; &EM_TILE64 0BB ; Tilera TILE64 multicore architecture family
                                    ; &EM_TILEGX 0BF ; Tilera TILE-Gx multicore architecture family
                                    ; &EM_TILEPRO 0BC ; Tilera TILEPro multicore architecture family
                                    ; &EM_TINYJ 03D ; Advanced Logic Corp. TinyJ embedded processor family
                                    ; &EM_TMM_GPP 060 ; Thompson Multimedia General Purpose Processor
                                    ; &EM_TPC 062 ; Tenor Network TPC processor
                                    ; &EM_TRICORE 02C ; Siemens TriCore embedded processor
                                    ; &EM_TRIMEDIA 0A3 ; NXP Semiconductors TriMedia architecture family
                                    ; &EM_TSK3000 083 ; Altium TSK3000 core
                                    ; &EM_UNICORE 06E ; Microprocessor series from PKU-Unity Ltd. and MPRC of Peking University
                                    ; &EM_V800 024 ; NEC V800
                                    ; &EM_V850 057 ; NEC v850
                                    ; &EM_V850_UNOFFICIAL 09080 ; Cygnus V859 (unofficial)
                                    ; &EM_VAX 04B ; Digital VAX
                                    ; &EM_VIDEOCORE 05F ; Alphamosaic VideoCore processor. Same as EM_NUM
                                    ; &EM_VIDEOCORE3 089 ; Broadcom VideoCore III processor
                                    ; &EM_VIDEOCORE5 0C6 ; Broadcom VideoCore V processor
                                    ; &EM_VISIUM 0DD ; Controls and Data Services VISIUMcore processor
                                    ; &EM_VPP500 011 ; Fujitsu VPP500
                                    ; &EM_X86_64 03E ; AMD x86-64 architecture
                                    ; &EM_XCORE 0CB ; XMOS xCORE processor family
                                    ; &EM_XGATE 073 ; Motorola XGATE embedded processor
                                    ; &EM_XIMO16 0AA ; New Japan Radio (NJR) 16-bit DSP Processor
                                    ; &EM_XSTORMY_UNOFFICIAL 0AD45 ; xstormy16 (unofficial)
                                    ; &EM_XTENSA 05E ; Tensilica Xtensa Architecture
                                    ; &EM_XTENSA_UNOFFICIAL 0ABC7 ; Old Xtensa (unofficial)
                                    ; &EM_Z80 0DC ; Zilog Z80
                                    ; &EM_ZSP 04F ; LSI Logic 16-bit DSP Processor
 IMAGE_ELF_HEADER.e_version: D$ 0   ; Set to 1 (&EV_CURRENT) for original version of ELF. But it can be one of the following equates:
                                    ; &EV_NONE 0 ; Invalid ELF version
                                    ; &EV_CURRENT 1 ; Current version
                                    ; &EV_NUM 2
 IMAGE_ELF_HEADER.e_entry: D$ 0     ; This is the memory address of the entry point from where the process starts executing. This field is either 32 or 64 bits long,
                                    ; depending on the format defined in IMAGE_ELF_HEADER.e_class member. If the file doesn't have an associated entry point, then this holds zero.
 IMAGE_ELF_HEADER.e_phoff: D$ 0     ; Points to the start of the program header table. It usually follows the file header immediately following this one,
                                    ; making the offset 0x34 or 0x40 for 32- and 64-bit ELF executables, respectively. This is a file offset relative to the start of IMAGE_ELF_HEADER
 IMAGE_ELF_HEADER.e_shoff: D$ 0     ; Points to the start of the section header table. 
 IMAGE_ELF_HEADER.e_flags: D$ 0     ; Processor-specific flags. This member is presently zero for x86. Interpretation of this field depends on the target architecture at e_machine.

                                    ; The SPARC flags are listed in the following table (for e_machine = &EM_SPARC, &EM_SPARC32PLUS, &EM_SPARCV9).
                                    ; &EF_SPARC_EXT_MASK    0ffff00     Vendor Extension mask
                                    ; &EF_SPARC_32PLUS      0100        Generic V8+ features
                                    ; &EF_SPARC_SUN_US1     0200        Sun UltraSPARC 1 Extensions
                                    ; &EF_SPARC_HAL_R1      0400        HAL R1 Extensions
                                    ; &EF_SPARC_SUN_US3     0800        Sun UltraSPARC 3 Extensions
                                    ; &EF_SPARCV9_MM        03          Mask for Memory Model
                                    ; &EF_SPARCV9_TSO       0           Total Store Ordering
                                    ; &EF_SPARCV9_PSO       01          Partial Store Ordering
                                    ; &EF_SPARCV9_RMO       02          Relaxed Memory Ordering


 IMAGE_ELF_HEADER.e_ehsize: W$ 0    ; Contains the size of this header, normally 64 Bytes for 64-bit and 52 Bytes for 32-bit format. 
 IMAGE_ELF_HEADER.e_phentsize: W$ 0 ; Contains the size of a program header table entry. All entries are the same size.
 IMAGE_ELF_HEADER.e_phnum: W$ 0     ; Contains the number of entries in the program header table. An array of IMAGE_PROGRAM_HEADER structures
 IMAGE_ELF_HEADER.e_shentsize: W$ 0 ; Contains the size of a section header table entry. 
 IMAGE_ELF_HEADER.e_shnum: W$ 0     ; Contains the number of entries in the section header table. 
 IMAGE_ELF_HEADER.e_shstrndx: W$ 0  ; Contains index of the section header table entry that contains the section names. 
 ]

;;


[IMAGE_ELF_HEADER.e_magicDis 0
 IMAGE_ELF_HEADER.e_classDis 4
 IMAGE_ELF_HEADER.e_dataDis 5
 IMAGE_ELF_HEADER.e_version1Dis 6
 IMAGE_ELF_HEADER.e_OSABIDis 7
 IMAGE_ELF_HEADER.e_OSABIversionDis 8
 IMAGE_ELF_HEADER.e_padDis 9
 IMAGE_ELF_HEADER.e_typeDis 16
 IMAGE_ELF_HEADER.e_machineDis 18
 IMAGE_ELF_HEADER.e_versionDis 20
 IMAGE_ELF_HEADER.e_entryDis 24
 IMAGE_ELF_HEADER.e_phoffDis 28
 IMAGE_ELF_HEADER.e_shoffDis 32
 IMAGE_ELF_HEADER.e_flagsDis 36
 IMAGE_ELF_HEADER.e_ehsizeDis 40
 IMAGE_ELF_HEADER.e_phentsizeDis 42
 IMAGE_ELF_HEADER.e_phnumDis 44
 IMAGE_ELF_HEADER.e_shentsizeDis 46
 IMAGE_ELF_HEADER.e_shnumDis 48
 IMAGE_ELF_HEADER.e_shstrndxDis 50]

[Size_Of_IMAGE_ELF_HEADER 52]

;;

The program header table tells the system how to create a process image. It is found at file offset e_phoff, and consists of e_phnum entries,
each with size e_phentsize. The layout is slightly different in 32-bit ELF vs 64-bit ELF, because the p_flags are in a different structure
location for alignment reasons. This is somewhat a equivalent as IMAGE_NT_HEADERS. wE IL NAME IT AS IMAGE_PROGRAM_HEADER for 32 Bits
and IMAGE_PROGRAM_HEADER64 for 64 Bits
Each entry is structured as: 

// Program header for ELF32.
struct Elf32_Phdr {
  Elf32_Word p_type;   // Type of segment
  Elf32_Off p_offset;  // File offset where segment is located, in bytes
  Elf32_Addr p_vaddr;  // Virtual address of beginning of segment
  Elf32_Addr p_paddr;  // Physical address of beginning of segment (OS-specific)
  Elf32_Word p_filesz; // Num. of bytes in file image of segment (may be zero)
  Elf32_Word p_memsz;  // Num. of bytes in mem image of segment (may be zero)
  Elf32_Word p_flags;  // Segment flags
  Elf32_Word p_align;  // Segment alignment constraint
};
 
 
[IMAGE_ELF_PROGRAM_HEADER:
 IMAGE_ELF_PROGRAM_HEADER.p_type: D$ 0      ; Identifies the type of the segment. It can be one of the following equates:
                                        ; &PT_AARCH64_MEMTAG_MTE    070000002 MTE memory tag segment type
                                        ; &PT_ARM_ARCHEXT           070000000 Platform architecture compatibility info. ARM program header types.
                                        ; &PT_ARM_EXIDX             070000001 ARM program header types. These all contain stack unwind tables.
                                        ; &PT_ARM_UNWIND            070000001 ARM program header types. These all contain stack unwind tables.
                                        ; &PT_DYNAMIC       02          Dynamic linking information.
                                        ; &PT_GNU_EH_FRAME  06474e550   GCC .eh_frame_hdr segment. x86-64 program header types. These all contain stack unwind tables
                                        ; &PT_GNU_PROPERTY  06474E553   note.gnu.property notes sections. x86-64 program header types. These all contain stack unwind tables.
                                        ; &PT_GNU_RELRO     06474e552   Read-only after relocation. x86-64 program header types. These all contain stack unwind tables.
                                        ; &PT_GNU_STACK     06474e551   Indicates stack executability. x86-64 program header types. These all contain stack unwind tables.
                                        ; &PT_HIOS          06FFFFFFF   End of OS-specific Same as &PT_HISUNW. Highest operating system-specific pt entry type.
                                        ; &PT_HIPROC        07FFFFFFF   End of processor-specific. Highest processor-specific program hdr entry type.
                                        ; &PT_HISUNW        06fffffff 
                                        ; &PT_HP_CORE_COMM  060000004
                                        ; &PT_HP_CORE_KERNEL 060000003
                                        ; &PT_HP_CORE_LOADABLE  060000006
                                        ; &PT_HP_CORE_MMF       060000009
                                        ; &PT_HP_CORE_NONE      060000001
                                        ; &PT_HP_CORE_PROC      060000005
                                        ; &PT_HP_CORE_SHM       060000008
                                        ; &PT_HP_CORE_STACK     060000007
                                        ; &PT_HP_CORE_VERSION   060000002
                                        ; &PT_HP_FASTBIND       060000011
                                        ; &PT_HP_HSL_ANNOT      060000013
                                        ; &PT_HP_OPT_ANNOT      060000012
                                        ; &PT_HP_PARALLEL       060000010
                                        ; &PT_HP_STACK          060000014
                                        ; &PT_HP_TLS            060000000
                                        ; &PT_IA_64_ARCHEXT     070000000
                                        ; &PT_IA_64_UNWIND      070000001
                                        ; &PT_INTERP        03          Interpreter information.
                                        ; &PT_LOAD          01          Loadable program segment
                                        ; &PT_LOOS          060000000   Reserved inclusive range. Operating system specific. Start of OS-specific. Lowest operating system-specific pt entry type.
                                        ; &PT_LOPROC        070000000   Start of processor-specific Reserved inclusive range. Processor specific. Lowest processor-specific program hdr entry type.
                                        ; &PT_LOSUNW        06ffffffa
                                        ; &PT_MIPS_ABIFLAGS 070000003   Abiflags segment. MIPS program header types.
                                        ; &PT_MIPS_OPTIONS  070000002   Options segment. MIPS program header types.
                                        ; &PT_MIPS_REGINFO  070000000   Register usage information. MIPS program header types.
                                        ; &PT_MIPS_RTPROC   070000001   Runtime procedure table. MIPS program header types.
                                        ; &PT_NOTE          04          Auxiliary information.
                                        ; &PT_NULL          0           Program header table entry unused.
                                        ; &PT_NUM           8           Number of defined types
                                        ; &PT_OPENBSD_BOOTDATA  065A41BE6 Section for boot arguments. x86-64 program header types. These all contain stack unwind tables.
                                        ; &PT_OPENBSD_MUTABLE   065A3DBE5 Like bss, but not immutable. x86-64 program header types. These all contain stack unwind tables.
                                        ; &PT_OPENBSD_NOBTCFI   065A3DBE8 Do not enforce branch target CFI. x86-64 program header types. These all contain stack unwind tables.
                                        ; &PT_OPENBSD_RANDOMIZE 065A3DBE6 Fill with random data. x86-64 program header types. These all contain stack unwind tables.
                                        ; &PT_OPENBSD_WXNEEDED  065A3DBE7 Program does W^X violations. x86-64 program header types. These all contain stack unwind tables.
                                        ; &PT_PARISC_ARCHEXT 070000000
                                        ; &PT_PARISC_UNWIND 070000001
                                        ; &PT_PHDR          06          Segment containing program header table itself.
                                        ; &PT_RISCV_ATTRIBUTES 070000003 RISCV program header types
                                        ; &PT_SHLIB         05          Reserved.
                                        ; &PT_SUNW_EH_FRAME 06474E550   x86-64 program header types. These all contain stack unwind tables.
                                        ; &PT_SUNW_UNWIND   06464E550   x86-64 program header types. These all contain stack unwind tables.
                                        ; &PT_SUNWBSS       06ffffffa   Sun Specific segment
                                        ; &PT_SUNWSTACK     06ffffffb   Stack segment
                                        ; &PT_TLS           07          Thread-Local Storage template.
 IMAGE_ELF_PROGRAM_HEADER.p_offset: D$ 0    ; Offset of the segment in the file image. 
 IMAGE_ELF_PROGRAM_HEADER.p_vaddr: D$ 0     ; Virtual address of the segment in memory. 
 IMAGE_ELF_PROGRAM_HEADER.p_paddr: D$ 0     ; On systems where physical address is relevant, reserved for segment's physical address. 
 IMAGE_ELF_PROGRAM_HEADER.p_filesz: D$ 0    ; Size in bytes of the segment in the file image. May be 0. 
 IMAGE_ELF_PROGRAM_HEADER.p_memsz: D$ 0     ; Size in bytes of the segment in memory. May be 0. 
 IMAGE_ELF_PROGRAM_HEADER.p_flags: D$ 0     ; Segment-dependent flags (position for 32-bit structure). See above p_flags field for flag definitions. 
                                        ; The flags are processor specific and can be a combinations of the following (for each processor, of course)

                                        ; For intelx86-64:
                                        ; 01 &PF_X  Executable segment. 
                                        ; 02 &PF_W  Writeable segment. 
                                        ; 04 &PF_R  Readable segment. 
                                        ; &PF_MASKOS 0FF00000 OS Specific
                                        ; &PF_MASKPROC 0F0000000 processor specific
                                        
                                        ; For HP:
                                        ; &PF_HP_PAGE_SIZE 0100000
                                        ; &PF_HP_FAR_SHARED 0200000
                                        ; &PF_HP_NEAR_SHARED 0400000
                                        ; &PF_HP_CODE 01000000
                                        ; &PF_HP_MODIFY 02000000
                                        ; &PF_HP_LAZYSWAP 04000000
                                        ; &PF_HP_SBP 08000000
                                        
                                        ; For Risc:
                                        ; &PF_PARISC_SBP 08000000
                                        
                                        ; For Arm:
                                        ; Note PF_ARM_ENTRY is set in a program header if that program segment contains the entry point virtual address. The meaning is
                                        ; unspecified if PF_ARM_ENTRY is set in more than one program header, or PF_ARM_ENTRY is set in no program header and more
                                        ; than one segment contains the entry point address.
                                        ; Note Flag settings encode an assertion about the executable segment by its producer. A consumer should grant the least
                                        ; access consistent with the segment's requirements. Note In general, an ARM and Thumb executable segment must also be
                                        ; readable. A limited PC-relative addressing range virtually mandates that instructions and literal data are interleaved in a segment.

                                        ; &PF_ARM_SB 010000000 Segment contains the location addressed by the static base.
                                        ; &PF_ARM_PI 020000000 Segment is position-independent.
                                        ; &PF_ARM_ABS 040000000 Segment must be loaded at its base address.
                                        
                                        ; For IA64:
                                        ; &PF_IA_64_NORECOV 080000000
                                        
                                        ; For Mips:
                                        ; &PF_MIPS_LOCAL 010000000


 IMAGE_ELF_PROGRAM_HEADER.p_align: D$ 0     ; 0 and 1 specify no alignment. Otherwise should be a positive, integral power of 2, with p_vaddr equating p_offset modulus p_align. 
;;


[IMAGE_ELF_PROGRAM_HEADER.p_typeDis 0
 IMAGE_ELF_PROGRAM_HEADER.p_offsetDis 4
 IMAGE_ELF_PROGRAM_HEADER.p_vaddrDis 8
 IMAGE_ELF_PROGRAM_HEADER.p_paddrDis 12
 IMAGE_ELF_PROGRAM_HEADER.p_fileszDis 16
 IMAGE_ELF_PROGRAM_HEADER.p_memszDis 20
 IMAGE_ELF_PROGRAM_HEADER.p_flagsDis 24
 IMAGE_ELF_PROGRAM_HEADER.p_alignDis 28]

[Size_Of_IMAGE_ELF_PROGRAM_HEADER 32]


;;

[IMAGE_ELF_SECTION_HEADER:
 IMAGE_ELF_SECTION_HEADER.sh_name: D$ 0 ; An offset to a string in the .shstrtab section that represents the name of this section. 
 IMAGE_ELF_SECTION_HEADER.sh_type: D$ 0 ; Identifies the type of this header. It can be one of the following equates:
                                            ; General usage
                                            &SHT_NULL 0 Section header table entry unused
                                            &SHT_PROGBITS 01 Program data
                                            &SHT_SYMTAB 02 Symbol table
                                            &SHT_STRTAB 03 String table
                                            &SHT_RELA 04 Relocation entries with addends
                                            &SHT_HASH 05 Symbol hash table
                                            &SHT_DYNAMIC 06 Dynamic linking information
                                            &SHT_NOTE 07 Notes
                                            &SHT_NOBITS 08 Program space with no data (bss)
                                            &SHT_REL 09 Relocation entries, no addends
                                            &SHT_SHLIB 0A Reserved
                                            &SHT_DYNSYM 0B Dynamic linker symbol table
                                            &SHT_INIT_ARRAY 0E Array of constructors
                                            &SHT_FINI_ARRAY 0F Array of destructors
                                            &SHT_PREINIT_ARRAY 010 Array of pre-constructors
                                            &SHT_GROUP 011 Section group
                                            &SHT_SYMTAB_SHNDX 012 Extended section indices
                                            &SHT_NUM 013 Number of defined types.

                                            &SHT_LOOS 060000000 Start OS-specific.
                                            
                                            ; processor specific

                                            ; Alpha
                                            &SHT_ALPHA_DEBUG 070000001      ; Section contains some sort of debugging information. The exact format is unspecified.
                                                                            ; It's probably ECOFF symbols.
                                            &SHT_ALPHA_REGINFO 070000002    ; Section contains register usage information
                                            
                                            
                                            &SHT_CHECKSUM 06FFFFFF8 ; Checksum for DSO content.
                                            
                                            ; Gnu
                                            &SHT_GNU_ATTRIBUTES 06ffffff5 ; Object attributes.
                                            &SHT_GNU_HASH 06ffffff6 ;GNU-style hash table.
                                            &SHT_GNU_LIBLIST 06FFFFFF7 ; Prelink library list
                                            &SHT_GNU_VERDEF 06FFFFFFD  ; Version definition section
                                            &SHT_GNU_VERNEED 06FFFFFFE  ; Version needs section.
                                            &SHT_GNU_VERSYM 06FFFFFFF   ; Version symbol table.
                                            
                                            &SHT_HIOS 06FFFFFFF     ; End OS-specific type
                                            &SHT_LOPROC 070000000   ; Start of processor-specific
                                            &SHT_HIPROC 07FFFFFFF   ; End of processor-specific
                                            &SHT_LOUSER 080000000   ; Start of application-specific
                                            &SHT_HIUSER 08FFFFFFF   ; End of application-specific
                                            &SHT_IA_64_EXT 070000000
                                            &SHT_IA_64_UNWIND 070000001

                                           
                                            ; Sun
                                            &SHT_LOSUNW 06FFFFFFA   ; Sun-specific low bound.
                                            &SHT_SUNW_COMDAT 06FFFFFFB
                                            &SHT_SUNW_MOVE 06FFFFFFA
                                            &SHT_SUNW_SYMINFO 06FFFFFFC
                                            &SHT_HISUNW 06FFFFFFF   ; Sun-specific high bound.

                                            ; Mips
                                            &SHT_MIPS_AUXSYM 070000016
                                            &SHT_MIPS_CONFLICT 070000002
                                            &SHT_MIPS_CONTENT 07000000C
                                            &SHT_MIPS_DEBUG 070000005
                                            &SHT_MIPS_DELTACLASS 07000001D
                                            &SHT_MIPS_DELTADECL 07000001F
                                            &SHT_MIPS_DELTAINST 07000001C
                                            &SHT_MIPS_DELTASYM 07000001B
                                            &SHT_MIPS_DENSE 070000013
                                            &SHT_MIPS_DWARF 07000001E
                                            &SHT_MIPS_EH_REGION 070000027
                                            &SHT_MIPS_EVENTS 070000021
                                            &SHT_MIPS_EXTSYM 070000012
                                            &SHT_MIPS_FDESC 070000011
                                            &SHT_MIPS_GPTAB 070000003
                                            &SHT_MIPS_IFACE 07000000B
                                            &SHT_MIPS_LIBLIST 070000000
                                            &SHT_MIPS_LINE 070000019
                                            &SHT_MIPS_LOCSTR 070000018
                                            &SHT_MIPS_LOCSYM 070000015
                                            &SHT_MIPS_MSYM 070000001
                                            &SHT_MIPS_OPTIONS 07000000D
                                            &SHT_MIPS_OPTSYM 070000017
                                            &SHT_MIPS_PACKAGE 070000007
                                            &SHT_MIPS_PACKSYM 070000008
                                            &SHT_MIPS_PDESC 070000014
                                            &SHT_MIPS_PDR_EXCEPTION 070000029
                                            &SHT_MIPS_PIXIE 070000023
                                            &SHT_MIPS_REGINFO 070000006
                                            &SHT_MIPS_RELD 070000009
                                            &SHT_MIPS_RFDESC 07000001A
                                            &SHT_MIPS_SHDR 070000010
                                            &SHT_MIPS_SYMBOL_LIB 070000020
                                            &SHT_MIPS_TRANSLATE 070000022
                                            &SHT_MIPS_UCODE 070000004
                                            &SHT_MIPS_WHIRL 070000026
                                            &SHT_MIPS_XLATE 070000024
                                            &SHT_MIPS_XLATE_DEBUG 070000025
                                            &SHT_MIPS_XLATE_OLD 070000028

                                            ; Risc
                                            &SHT_PARISC_DOC 070000002
                                            &SHT_PARISC_EXT 070000000
                                            &SHT_PARISC_UNWIND 070000001
                                            &SHT_PREINIT_ARRAY 010
    
    IMAGE_ELF_SECTION_HEADER.sh_flags: D$ 0 ; Identifies the attributes of the section. It can be one a combination of the following equates:
                                            &SHF_WRITE 01 Writable
                                            &SHF_ALLOC 02 Occupies memory during execution
                                            &SHF_EXECINSTR 04 Executable
                                            &SHF_MERGE 010 Might be merged
                                            &SHF_STRINGS 020 Contains null-terminated strings
                                            &SHF_INFO_LINK 040 'sh_info' contains SHT index
                                            &SHF_LINK_ORDER 080 Preserve order after combining
                                            &SHF_OS_NONCONFORMING 0100 Non-standard OS specific handling required
                                            &SHF_GROUP 0200 Section is member of a group
                                            &SHF_TLS 0400 Section hold thread-local data
                                            &SHF_MASKOS 0FF00000 OS-specific
                                            &SHF_MASKPROC 0F0000000 Processor-specific
                                            &SHF_ORDERED 04000000 Special ordering requirement (Solaris)
                                            &SHF_EXCLUDE 08000000 Section is excluded unless referenced or allocated (Solaris)

                                            ; Also it can use processor specific equates
                                            &SHF_ALPHA_GPREL 010000000
                                            
                                            &SHF_ARM_COMDEF 080000000
                                            &SHF_ARM_ENTRYSECT 010000000
                                            
                                            &SHF_IA_64_NORECOV 020000000
                                            &SHF_IA_64_SHORT 010000000
                                            
                                            &SHF_MIPS_ADDR 040000000
                                            &SHF_MIPS_GPREL 010000000
                                            &SHF_MIPS_LOCAL 04000000
                                            &SHF_MIPS_MERGE 020000000
                                            &SHF_MIPS_NAMES 02000000
                                            &SHF_MIPS_NODUPE 01000000
                                            &SHF_MIPS_NOSTRIP 08000000
                                            &SHF_MIPS_STRINGS 080000000
                                            
                                            &SHF_PARISC_HUGE 040000000
                                            &SHF_PARISC_SBP 080000000
                                            &SHF_PARISC_SHORT 020000000

    IMAGE_ELF_SECTION_HEADER.sh_addr: D$ 0 ; Virtual address of the section in memory, for sections that are loaded. 
    IMAGE_ELF_SECTION_HEADER.sh_offset: D$ 0 ; Offset of the section in the file image.
    IMAGE_ELF_SECTION_HEADER.sh_size: D$ 0 ; Size in bytes of the section in the file image. May be 0.
    IMAGE_ELF_SECTION_HEADER.sh_link: D$ 0 ; Contains the section index of an associated section. This field is used for several purposes, depending on the type of section.
    IMAGE_ELF_SECTION_HEADER.sh_info: D$ 0 ; Contains extra information about the section. This field is used for several purposes, depending on the type of section.
    IMAGE_ELF_SECTION_HEADER.sh_addralign: D$ 0 ; Contains the required alignment of the section. This field must be a power of two.
    IMAGE_ELF_SECTION_HEADER.sh_entsize: D$ 0 ; Contains the size, in bytes, of each entry, for sections that contain fixed-size entries. Otherwise, this field contains zero.
;;


[IMAGE_ELF_SECTION_HEADER.sh_nameDis 0
 IMAGE_ELF_SECTION_HEADER.sh_typeDis 4
 IMAGE_ELF_SECTION_HEADER.sh_flagsDis 8
 IMAGE_ELF_SECTION_HEADER.sh_addrDis 12
 IMAGE_ELF_SECTION_HEADER.sh_offsetDis 16
 IMAGE_ELF_SECTION_HEADER.sh_sizeDis 20
 IMAGE_ELF_SECTION_HEADER.sh_linkDis 24
 IMAGE_ELF_SECTION_HEADER.sh_infoDis 28
 IMAGE_ELF_SECTION_HEADER.sh_addralignDis 32
 IMAGE_ELF_SECTION_HEADER.sh_entsizeDis 36]

[Size_Of_IMAGE_ELF_SECTION_HEADER 40]
















































































































































































































































































































































































































































































































































































































































































































































































































































