/*
TEST_OUTPUT:
---
fail_compilation/issue20071.d(15): Error: function `issue20071.Inner!().opEquals` has no `return` statement, but is expected to return a value of type `bool`
fail_compilation/issue20071.d(20): Error: template instance `issue20071.Inner!()` error instantiating
fail_compilation/issue20071.d(24):        instantiated from here: `Outer!()`
fail_compilation/issue20071.d(29):        instantiated from here: `use!()`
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
