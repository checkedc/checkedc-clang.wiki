## Welcome

Welcome to the checkedc-clang wiki! Checked C is extending C with checking to detect or prevent common programming errors such as null pointer dereferences or out-of-bounds memory accesses.  This repo contains a version of clang that is being modified to support Checked C.

This wiki contains information specific to the Checked C clang implementation.  For information on the Checked C extension, see the [Checked C wiki](https://github.com/Microsoft/checkedc/wiki).

- Compiler installers are available on the [checked-clang releases page](https://github.com/Microsoft/checkedc-clang/releases).
- For directions on how to use the Checked C clang compiler, see the [Checked C clang user manual](https://github.com/Microsoft/checkedc-clang/wiki/Checked-C-clang-user-manual).
- For directions on how to build the Checked C clang compiler, see [Setup and Build directions](https://github.com/microsoft/checkedc-clang/blob/master/clang/docs/checkedc/Setup-and-Build.md).
- For directions on testing the compiler after you have built it, see [Testing](https://github.com/Microsoft/checkedc-clang/blob/master/clang/docs/checkedc/Testing.md).
- The [Implementation Notes](https://github.com/Microsoft/checkedc-clang/wiki/Implementation-roadmap-and-status) describe the implementation of Checked C
   in LLVM\clang.

## Compiler development status

We are implementing a subset of the Checked C extension that can be used to add bounds
checking to real-world C programs.   The implementation roadmap and status are 
[here](https://github.com/Microsoft/checkedc-clang/wiki/Implementation-roadmap-and-status).

## Build status

|Configuration|Testing|Status|
|--------|---------------|-------|
|Debug X86 Windows| Checked C and clang regression tests|![Debug X86 Windows status](https://msresearch.visualstudio.com/_apis/public/build/definitions/f6454e27-a46c-49d9-8453-29d89d53d2f9/211/badge)|
|Debug X64 Windows| Checked C and clang regression tests| ![Debug X64 Windows status](https://msresearch.visualstudio.com/_apis/public/build/definitions/f6454e27-a46c-49d9-8453-29d89d53d2f9/205/badge)|
|Debug X64 Linux  | Checked C and clang regression tests| ![Debug X64 Linux status](https://msresearch.visualstudio.com/_apis/public/build/definitions/f6454e27-a46c-49d9-8453-29d89d53d2f9/217/badge)|
|Release X64 Linux| Checked C, clang, and LLVM nightly tests|![Release X64 Linux status](https://msresearch.visualstudio.com/_apis/public/build/definitions/f6454e27-a46c-49d9-8453-29d89d53d2f9/238/badge)

## Contributions

We welcome contributions to the checkedc-clang repository, and/or any of the supporting tools in the repository!
Please follow the guidelines below while submitting PRs:
- Please submit multiple small PRs rather than one massive PR because small PRs are easier to review than larger ones.
- Before submitting a PR, please ensure that it passes all build and test requirements both both in Linux and Windows.
- Suppose you have a PR that contains changes to the compiler and to a tool, please place the changes to the compiler and the changes to the tool in two separate PRs.

From our side, we assure you that we will not squash-merge your PRs in a way that erases your commit history.
