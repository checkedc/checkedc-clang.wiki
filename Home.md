## Welcome

Welcome to the Secure Software Development Project checkedc-llvm-project wiki!. The SSDP fork of Checked C is extending C with checking to detect or prevent common programming errors such as null pointer dereferences or out-of-bounds memory accesses.  This repo contains a version of clang that is being modified to support Checked C.

This wiki contains information specific to the SSDP fork of the Checked C clang implementation.  For information on the SSDP fork of the Checked C extension, see the [SSDP Checked C wiki](https://github.com/secure-sw-dev/checkedc/wiki).

- For directions on how to use the SSDP fork of the Checked C clang compiler, see the [SSDP Checked C clang user manual](https://github.com/secure-sw-dev/checkedc-llvm-project/wiki/Checked-C-clang-user-manual).
- For directions on how to build the SSDP fork of the Checked C clang compiler, see [Setup and Build directions](https://github.com/secure-sw-dev/checkedc-llvm-project/blob/master/clang/docs/checkedc/Setup-and-Build.md).
- For directions on testing the compiler after you have built it, see [Testing](https://github.com/secure-sw-dev/checkedc-llvm-project/blob/master/clang/docs/checkedc/Testing.md).
- The [Implementation Notes](https://github.com/secure-sw-dev/checkedc-llvm-project/wiki/Implementation-roadmap-and-status) describe the implementation of Checked C
   in LLVM\clang.

## Compiler development status

We are implementing a subset of the Checked C extension that can be used to add bounds
checking to real-world C programs.   The implementation roadmap and status are 
[here](https://github.com/secure-sw-dev/checkedc-llvm-project/wiki/Implementation-roadmap-and-status).

## Build status

Automated builds are currently not available.
