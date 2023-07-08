## Welcome

Welcome to the checkedc-llvm-project wiki!.  Checked C extends C with checking to prevent low-level programming errors and improve type-safety of C code. 
 It adds checking for null pointer dereferences and out-of-bounds memory accesses and generic types for replacing uses of void ointers.  This repo contains a fork of clang that supports Checked C.

- For directions on how to use the Checked C clang compiler, see the [Checked C clang user manual](https://github.com/checkedc/checkedc-llvm-project/wiki/Checked-C-clang-user-manual).
- For directions on how to build the compiler, see [Setup and Build directions](https://github.com/checkedc/checkedc-llvm-project/blob/master/clang/docs/checkedc/Setup-and-Build.md).
- For directions on testing the compiler after you have built it, see [Testing](https://github.com/checkedc/checkedc-llvm-project/blob/master/clang/docs/checkedc/Testing.md).
- The [Implementation Notes](https://github.com/secure-sw-dev/checkedc/wiki/Implementation-roadmap-and-status) describe the implementation of Checked C
   in LLVM\clang.

## Compiler development status

We are implementing a subset of the Checked C extension that can be used to add bounds
checking to real-world C programs.   The implementation roadmap and status are 
[here](https://github.com/checkedc/checkedc-llvm-project/wiki/Implementation-roadmap-and-status).

## Build status

Automated builds are currently not available.
