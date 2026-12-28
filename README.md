# pyseed

A Python compiler that builds itself from a few bytes, without C.

| Step | Written in | Translates | State |
|---|---|---|---|
| [fortseed](https://github.com/lazy-fortran/fortseed): seed, A1, A2, F0 | bytes, assembly | the Fortran of F0 | runs on three processors |
| Py1 | Fortran of F0 | the Python of `py2.py` | after C1 and G1 |
| Py2, [py2.py](py2.py) | Python with types, 8,100 tokens | a subset of Python, itself | runs, translates itself |
| Py3 … | Python | more of Python | open |
| PyPy, downloaded, or a compiler of our own | Python | Python | to be decided |

CPython is written in C. [PyPy](https://doc.pypy.org/en/latest/build.html) is a Python in Python, but its translator is written in Python 2 and
[writes C](https://rpython.readthedocs.io/en/latest/translation.html).

## Py2

It knows `int`, `bool`, `bytes` as an argument, lists and byte arrays of constant length, functions with types, `if`, `while` and `for` over a range. It is stricter than Python: a variable without a value is rejected, an
index outside of its list and an `int` with more than 32 bits stop the program. It has no classes, dictionaries, growing lists or exceptions.

## The two ways to all of Python

| | PyPy | our own compiler |
|---|---|---|
| to write | a Python 2 that runs the translator, a back end that writes A2 instead of C | a compiler and the types of Python with their library |
| result | complete and fast | small, grows by need |
| cost | the translation takes 20 minutes on a fast computer with 64 bits and at least 6 GB of memory | the library modules that CPython has in C |

## Run it

```sh
make -j4 test                 # for this computer: x86-64, ARM64 (aarch64) or RISC-V (riscv64)
make -j4 test ARCH=riscv64    # for another processor, with qemu-user
```

The Makefile downloads [fortseed](https://github.com/lazy-fortran/fortseed) at a fixed commit. CPython builds Py2 until Py1 exists. Py2 then translates itself and has to write the same bytes. `tests/`
holds programs whose output comes from the usual compiler (`NAME.expected`), and programs that must be rejected or stopped.

## Plan

1. Py1 in the Fortran of F0, for exactly the Python of `py2.py`.
2. The next files: texts, growing lists, classes, dictionaries, exceptions, integers of any length, real numbers.
3. Decide between PyPy and our own compiler when these run, with a test of the translator of PyPy.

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
