<<<<<<< HEAD
# RosAsm: The Lightweight Win32 Assembly Development Studio (Official page)

   A high-speed, no-nonsense assembler with integrated tools for pure low-level coding.

   RosAsm is a 32-bit-focused assembler and development studio designed for programmers who demand full control without bloat. It combines a lightning-fast assembler with built-in tools (debugger, linker, resource editor) in a streamlined environment, optimized for Win32 (Windows 95–XP) and ReactOS compatibility.

   ## Key Features
   - **Pure Assembly, Zero Fluff**: No forced high-level language (HLL) syntax (e.g., no mandatory `PROC`/`STRUC`). Define your own abstractions with powerful macros like `..If_And` and `Loop_Until_Zero`.
   - **Blazing Compilation**: Builds a 1MB PE file in ~3 seconds on a K6/300.
   - **All-in-One Workflow**: Edit, assemble, and debug without external tools.
   - **Optimized for Tight Code**: Prioritizes specific, efficient code over generic reuse.
   - **Self-Hosting**: Over 3MB of open-source codebase written in RosAsm itself.
   - **SSE2 Support**: Includes optimized functions like `memmove` and `Memcpy` for high-performance memory operations.
   - **FPU Enhancements**: Advanced handling of subnormal numbers, NaN, and infinities in the debugger and disassembler (as of v2.055b).

   ## Getting Started
   1. Clone the repository:
      ```bash
      git clone https://github.com/VamuveTV/RosAsmOfficial.git
      ```
   2. Assemble `.asm` files using RosAsm.
   3. Link with C code in Visual Studio 2022 (use `/arch:SSE2 /Od /Oy-` for `__stdcall` compatibility).

   ### Example Usage
   ```asm
   [Input3: B$ "Hello, SSE2 memmove test!",0]
   [Output: B$ 0 #256]
   Main:
       mov edi Output
       mov esi Input3
       call memmove edi, esi, 21


## Community and support


Join the discussion and get support on the official forums:
[MASM32 Forum](https://masm32.com/board/index.php?topic=7696.0)
[RosAsm Tapatalk Forum](https://www.tapatalk.com/groups/rosasm/index.php)


## Contributing

Submit pull requests or issues to improve RosAsm. For major changes, please discuss on the forums first.

## License

GPL (To be added)

## Acknowledgments

Thanks to contributors like Raymond, JJ, Betov, and AW for their work on FPU enhancements and bug fixes (v2.055b).
=======
# RosAsmOfficial
>>>>>>> 978c9fec8cc40ee3c8f4f082b78e4d92cef3db5b
