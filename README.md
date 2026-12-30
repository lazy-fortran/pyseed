# pyseed

A Python compiler that builds itself from a few bytes, without C.

| Step | Written in | Translates | State |
|---|---|---|---|
| [fortseed](https://github.com/lazy-fortran/fortseed): seed, A1, A2, F0 | bytes, assembly | the Fortran of F0 | runs on three processors |
| Py1 | Fortran of F0 | the Python of `py2.py` | next |
| Py2, [py2.py](py2.py) | Python with types, 8,100 tokens | a subset of Python, itself | runs, translates itself |
| Py3, the command `python` | the Python of Py2 | all of Python | planned |

CPython is written in C. [PyPy](https://doc.pypy.org/en/latest/build.html) is a Python in Python, but its translator is written in Python 2 and
[writes C](https://rpython.readthedocs.io/en/latest/translation.html).

## Py2

It knows `int`, `bool`, `bytes` as an argument, lists and byte arrays of constant length, functions with types, `if`, `while` and `for` over a range. It is stricter than Python: a variable without a value is rejected, an
index outside of its list and an `int` with more than 32 bits stop the program. It has no classes, dictionaries, growing lists or exceptions.

## All of Python

The aim is a complete `python` of our own, written in the Python of Py2.

| Other way | Reason against it |
|---|---|
| CPython | written in C. [cseed](https://github.com/lazy-fortran/cseed#lua-python-and-other-programs-in-c) builds it with `sh bootstrap.sh python` |
| PyPy | its translator needs Python 2 and writes C |
| RustPython | would need Rust in the place of C |

The part of the standard library that is written in Python is downloaded from CPython with a fixed hash and keeps the licence of the Python Software Foundation. The modules that CPython has in C are written here.

## Run it

```sh
sh bootstrap.sh            # Py2 for this computer: x86-64, ARM64 (aarch64) or RISC-V (riscv64), into build/x86_64
sh bootstrap.sh riscv64    # for another processor, with qemu-user
fo test                    # tests this processor and all others that qemu-user runs here
```

`bootstrap.sh` downloads [fortseed](https://github.com/lazy-fortran/fortseed) at the commit in `fpm.toml`. CPython builds Py2 until Py1 exists. Py2 then translates itself and has to write the same bytes. `tests/`
holds programs whose output comes from the usual compiler (`NAME.expected`), and programs that must be rejected or stopped. The tests are written in Fortran and run with [fo](https://github.com/lazy-fortran/fo) or fpm.

## Plan

1. Py1 in the Fortran of F0, for exactly the Python of `py2.py`.
2. Py2 learns what an interpreter needs: memory, real numbers and calls of the system, as L2 of [luaseed](https://github.com/lazy-fortran/luaseed) has them.
3. Py3, the command `python`: texts, growing lists, dictionaries, classes, exceptions, generators, integers of any length, real numbers, modules.
4. The modules that CPython has in C, then the tests of CPython, which are downloaded too.
5. One file for each operating system and a list `steps` for FortOS.

The [plan for all languages](https://github.com/lazy-fortran/fortseed/blob/main/docs/plan.md) puts this last, after Lua, C, Pascal and Ada.

Rules that all languages share: [fortseed](https://github.com/lazy-fortran/fortseed#rules-for-all-of-them).

Licensed under [MIT](LICENSE-MIT) or [Apache 2.0](LICENSE-APACHE), under which contributions to Python are made, as you like (`MIT OR Apache-2.0`). MIT applies unless you choose the other one.

Python is a trademark of the Python Software Foundation. This project is independent of the owner and not endorsed by it.

## Origin

Everything here was written for this project, by Christopher Albert with the help of AI programs. No code was copied or translated from another compiler. [Origin, prior art and licences](https://github.com/lazy-fortran/fortseed/blob/main/docs/origin.md) names the projects that built compilers from a few bytes before, above all [stage0](https://github.com/oriansj/stage0-posix), [GNU Mes](https://www.gnu.org/software/mes/) and [live-bootstrap](https://github.com/fosslinux/live-bootstrap), and the ideas that come from them.

## No warranty, no liability

This applies whichever licence you choose, and in addition to its own terms:

- Everything here is provided free of charge and as it is, without warranty of any kind, whether express or implied. That includes fitness for a purpose, freedom from errors, security and the rights of others.
- As far as the law permits, the authors and contributors are not liable for any damage, direct or indirect, that arises from this software, from its use, from programs made with it, or from the fact that it
  cannot be used. That includes lost data, lost profit, interrupted work, damaged devices and gaps in security.
- Nobody is obliged to give support, corrections or updates.
- You use it at your own risk and check yourself whether it suits your purpose. It is not made for uses where an error could endanger people, property or the environment.
