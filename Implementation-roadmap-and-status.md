# An iterative approach

Our goal is to give programmers a compiler they can use to try out the Checked C extension.  We want to let programmers write reliable and secure C code where uninitialized data accesses, null pointer dereferences, out-of-bounds memory accesses, and pointer arithmetic overflow are detected or prevented.  By detected, we mean detected at runtime.  By prevented, we mean showing that checked code is free of these errors.  This is assuming that unchecked code does not misbehave and that checked code does memory allocation and type-casting properly.  We want to let programmers convert existing code incrementally in a backward compatible fashion to be checked: the checked code should continue to interoperate with unchecked code and  it should require no or minimal data layout changes.

If you are familiar with C, you will know this is a big challenge.  Each one of these kinds of errors needs language extensions or language requirements to address them.  That leads to compiler implementation work.  If we tried to do the implementation all at once, it would be a long time before a compiler is ready.   We would also not have the opportunity to gather feedback from programmers to improve the language extension design..

We are taking an iterative implementation approach instead.  Our initial goal is to implement a subset of the Checked C extension that we hope programmers will find useful.  We will than expand the parts of the extension that are implemented and improve the extension design and implementation based on feedback and experience.  

# Language subset 

The language features are divided into features in the version 1 subset and features not in the subset.

|Version 1 language features|
|---------------------------|
|`ptr` type                 |
|`array_ptr` type           |
|`checked` array type       |
|In-line bounds declarations |
|Relative alignment for bounds declarations|
|Bounds-safe interfaces      |
|Function types with bounds-safe interfaces
|Checking of redeclarations  |
|Checked blocks and pragmas for checked blocks|
|Bundled blocks|
|Dynamic check operator      |
|Expression bounds inference | 
|Insertion of bounds checks  |
|Insertion of null checks    |
|New cast operators          |
|Null-terminated arrays      |
|Checking correctness of bounds declarations|
|Restrict taking addresses of variables used in bounds     |
|Restrict taking addresses of members used in member bounds| 

Checked blocks and the top-level pragma for checked blocks ensure that code is only using checked pointer arrays.  The `dynamic_check` operator is for cases where the limits of static checking in Checked C have been reached

|Post-Version 1 language features|
|--------------------------------|
|Ensuring initialization of heap-allocated data or stack-allocated arrays.|
|Checking initialization of local variables in a flow-sensitive fashion.|
|Nullable pointers.|
|Where clauses|
|Flow-sensitive bounds declarations.|
|Pointers directly to array_ptrs (this leads to issues with aliasing).|
|Checked for undefined order of evaluation issues.|


# Work streams for Version 1 Implementation

The compiler implementation work is divided into several somewhat-dependent work streams.  We plan to complete them in 
roughly the order below.   In that order, they provide an increasing amount of value to programmers seeking to write secure and reliable C code:

|Name          |Description|Value|
|--------------|-----------|------|
|Syntax|Parsing and typechecking of Version 1 language features| Ptr values cannot be misused.|
| | |Better documentation of code.|
| | |Allows researchers to determine extent of code changes needed|
|Dynamic checking|Null checks and bounds checks implemented|Guards against out-of-bounds memory access (provided bounds declarations are correct)|
| | | Allows researchers to assess initial runtime cost|
|Static checking|Check bounds declarations are valid|Ensures bounds declarations are correct.|

The work for each work stream includes more than just implementing features in the compiler.  For a feature to be useful, it has to work reliably and correctly in all the various contexts in which it might be used.  This means writing tests for
the feature, as well as modifying benchmarks and real-world code to use the feature as part of testing.   It is our
experience that testing and converting code is taking about twice as long as implementing compiler features.

# Status

## Syntax work stream

This work stream covers parsing and typechecking new language features, as well as some additional semantic analysis.
For a list of work items, see the [Syntax work stream milestone](https://github.com/Microsoft/checkedc-clang/milestone/5).

|Language feature|Status|
|-------|------|
|New `ptr` and `array_ptr` pointer types, and new `checked` array types.|Complete|
|Checked null-terminated pointers.|Complete|
|Struct members with bounds.|Complete|
|Inline bounds declarations.|Complete|
|Parsing relative alignment clauses|Complete|
|Bounds-safe interface annotations.|Complete|
|New cast operators.|Complete|
|Checked blocks, including a top-level pragma|Complete|
|Bundled blocks.|Not started|
|A `dynamic_check` operator.|Complete|
|Checking redeclarations|Complete|

## Runtime checking work stream

For a list of work items, see the [runtime checking work stream milestone](https://github.com/Microsoft/checkedc-clang/milestone/11).

|Language feature|Status|
|----------------|------|
|Insertion of null checks at memory accesses|Complete|
|Insertion of null checks for pointer arithmetic|Not started|
|Infer bounds for simple expressions|In-progress: still need to handle current_expr_value, compound literals, and a few corner cases|
|Handle side-effects that affect bounds|Not started|
|Insertion of bounds checks|Complete except for expressions that need bounds inference|
|Dynamic_bounds_cast operator checks|Complete|
|Checking pointer arithmetic for overflow|Not started - not clear if it should be postponed for now}

|Additional features|Status|
|-------------------|------|
|Test checking implementation by modifying existing code|In-progress|
|Automated testing, including running modified programs|Complete|

## Static checking work stream

This work stream involves checking the correctness of bounds declarations and checking that
static requirements on cast operations are met.

This work will be done in four stages:
- Simple static checking: this will rely in checking that normalized bounds expressions are syntactically equivalent,
as well checking equivalence of bounds expression using facts about equality of variables and expressions.  For a list of work items, see the [simple static checking milestone](https://github.com/Microsoft/checkedc-clang/milestone/3).
- Widening of bounds for null-terminated pointers.  When the last element in a null-terminated array is determined to be non-null at runtime, the bounds for the pointer to the array can be widened.  This work is to implement a dataflow analysis that statically widens bounds for pointers to null-terminated arrays based on program control and dataflow. Checking structures: this will extend simple static checking to lvalue expressions with structure types that have member bounds declaration. The lvalue expressions include variables and dereference expressions.  For a list of work items, see the [structure static checking](https://github.com/Microsoft/checkedc-clang/milestone/2).
- Subrange: extend static checking to allow narrowing of bounds ranges by taking into account relational properties of variables and expressions.   



