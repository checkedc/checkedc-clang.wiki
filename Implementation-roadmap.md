Our goal is to give programmers a compiler that they can use to try out the Checked C extension on their code.   We want to let programmers write reliable and secure C code where uninitialized data accesses, null pointer dereferences, out-of-bounds memory accesses, and pointer arithmetic overflow are detected or prevented.  By detected, we mean detected at runtime.  By prevented, we mean showing that checked code is free of these errors.  This is assuming that unchecked code does not misbehave and that checked code does memory allocation and type-casting properly.  We want to let programmers convert existing code incrementally in a backward compatible fashion to be checked: the checked code should continue to interoperate with unchecked code and  it should require no or minimal data layout changes.

If you are familiar with C, you will know this is a big challenge.  Each one of these kinds of errors needs language extensions or language requirements to address them.  That leads to compiler implementation work.  If we tried to do the implementation all at once, it would be a long time before a compiler is ready.  It would also mean that there would be a good chance that some of the language design choices turn out not be the best choices because we would not have had along the way.

We are taking an iterative implementation approach instead.  Our initial goal is to implement a subset of the Checked C extension that we hope programmers will find useful.  We will than expand the parts of the extension that are implemented and the extension design and implementation based on feedback and experience.

Here is what is in the initial subset:
* New `ptr` and `array_ptr` pointer types, and new `checked' array types.
* Struct members with bounds.
* Inline bounds declarations.
* Bounds-safe interface annotations.
* New cast operators
* Checked blocks, including a top-level pragma (these ensure that code is only using checked pointers and arrays.)
* Bundled blocks
* A `dynamic_check` operator (for cases where the limits of static checking are reached).




