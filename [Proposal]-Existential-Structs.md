[Proposal] Existential Structs
==============================

This design doc describes a proposal to add existential types to CheckedC (specifically, existentially-quantified structs). The goal of existential structs is to make certain idioms (e.g. callbacks) that currently require unsafe `void *` casts in C, safe in CheckedC.

## Example 1: Abstract Sets

We start by showing an example of how existential structs can be used to keep implementation details hidden from the user of an ADT. Specifically, we implement a set of ints where the representation type remains abstract.

### Creating Existentials (Packing)
Creating an existential struct is a three-step process.

1) Define a corresponding generic struct.
```C
struct IntSet _For_any(T) {
  T *rep;
  void (*add)(T *rep, int x);
  void (*rem)(T *rep, int x);
  int (*find)(T *rep, int x);
}
```
The definition above says that an `IntSet` is anything with an underlying representation type `T` (about which we know nothing), together with a field `rep` of type `T *` and operations to manipulate the representation.

2) Define an instance of the generic type. The created instance is referred to as the _witness_ for the existential.
Notice that so far we have only used generic structs: the existential struct is introduced in step 3 below.
```C
// A set of ints represented as a linked list.
struct List {
  int head;
  struct List *tail;
};

int find(struct List **elems, int x) {
  struct List *curr = *elems;
  while (curr) {
    if (curr->head == x) return 1;
    curr = curr->tail;
  }
  return 0;
}

void add(struct List **elems, int x) {
  if (find(elems, x)) return;
  struct List *node = malloc(sizeof(struct List));
  node->head = x;
  node->tail = *elems;
  *elems = node;
}

struct IntSet<struct List *> listSet;
listSet.rep = 0;
listSet.find = find;
listSet.add = add;
listSet.rem = rem;
```

3) Invoke a _pack_ builtin function that _hides_ the type of the witness, giving the now-packed witness an existential type.
```C
struct _Exists<IntSet<_> > set = pack(listSet);
```

Notice that the inner type of `set` is `IntSet<_>` and not `IntSet<struct List *>` like listSet.
In this case, we say the type argument to `IntSet` is _abstract_.
This is the core feature of existential types: keeping the representation type hidden.

Pack is a language-builtin, not a true function, so its implementation requires compiler support.

### Using Existentials (Unpacking)
Once we have a value of type `_Exists<IntSet<_> >`, how do we use it?

First, note that we _cannot_ access any of `set`'s fields directly:
```C
struct List **elems = set.rep; // error: 'elems' is an existential struct, so you need to unpack it before accessing its fields
set.add(set.rep, 42); // error: 'elems' is an existential struct, so you need to unpack it before accessing its fields
```

We can still copy `set`, pass it to functions, etc. (we just can't look "inside" of it):
```C
_Exists<struct IntSet<_> > set2 = set; // allowed
void setOp(_Exists<struct IntSet<_> > setArg) {}
setOp(set); // allowed
```

To access the set's fields, we first need to _unpack_ it.

## Type of `pack` and `unpack`
The type of `pack` cannot be written down with CheckedC types, but `pack` takes a value of type `C<a1, ..., a_n, a_{n+1}, ..., a_m>` where `a_1, ... a_n` are all abstract (i.e. `_`) and `a_{n+1}, ..., a_m` are not abstract.
