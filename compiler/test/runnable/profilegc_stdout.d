/*
REQUIRED_ARGS: -profile=gc
RUN_OUTPUT:
---
bytes allocated, allocations, type, function, file:line
             96	              1	ubyte profilegc_stdout.main runnable/profilegc_stdout.d:32
             64	              2	void[] profilegc_stdout.C.this runnable/profilegc_stdout.d:22
             32	              2	const(C) profilegc_stdout.main runnable/profilegc_stdout.d:34
             16	              1	S profilegc_stdout.main runnable/profilegc_stdout.d:35
             16	              1	int* profilegc_stdout.main runnable/profilegc_stdout.d:36
---
*/

import core.runtime;

// https://github.com/dlang/dmd/issues/23695
class C
{
    this()
    {
        import core.memory : GC;
        GC.malloc(32);
    }
}

struct S {}

void main()
{
    profilegc_setlogfilename("");

    ubyte[] arr = new ubyte[64];
    foreach (i; 0 .. 2)
        auto c = new const C();
    auto s = new S();
    auto p = new int*;
}
