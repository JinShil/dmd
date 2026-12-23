/*
TEST_OUTPUT:
---
fail_compilation/issue20071.d(18): Error: function `issue20071.Inner!().opEquals` has no `return` statement, but is expected to return a value of type `bool`
fail_compilation/issue20071.d(23): Error: template instance `issue20071.Inner!()` error instantiating
fail_compilation/issue20071.d(27):        instantiated from here: `Outer!()`
fail_compilation/issue20071.d(32):        instantiated from here: `use!()`
fail_compilation/issue20071.d(36): Error: return value `""` of type `string` does not match return type `bool`, and cannot be implicitly converted
fail_compilation/issue20071.d(35): Error: template instance `issue20071.B!()` error instantiating
fail_compilation/issue20071.d(44):        instantiated from here: `A!()`
---
*/

// https://github.com/dlang/dmd/issues/20071

struct Inner()
{
    bool opEquals(Inner) {}
}

struct Outer()
{
    Inner!() field;
    bool test() { return field == field; }
}

void use()() { Outer!() value; }

void main()
{
    static assert(!__traits(compiles, use()));
    use();
}

struct A() { B!()* b; }
struct B() { A!()* a; bool f() { return ""; } }

void useCycle()() { A!() a; }

void testCycle()
{
    static assert(!__traits(compiles, useCycle()));
    // A stale instance would hide the return type error in B.f.
    A!() a;
}
