# Fetches fortseed at a fixed commit and uses its rules. Until Py1 exists, CPython runs Py2 first.
#   make -j4 test                 ARCH=riscv64 or ARCH=aarch64 for another processor, with qemu-user
FORTSEED_COMMIT := 26e8f61a768097996fe94612adc010698dc2f32d
FORTSEED ?= build/fortseed
STAGE := py2
SOURCES := py2.py
SUFFIX := py
include $(FORTSEED)/stage.mk

build/fortseed/stage.mk:
	@mkdir -p build/fortseed
	git -C build/fortseed init -q
	git -C build/fortseed fetch -q --depth 1 https://github.com/lazy-fortran/fortseed $(FORTSEED_COMMIT)
	git -C build/fortseed -c advice.detachedHead=false checkout -q FETCH_HEAD

build/host: py2.py host.py
	@mkdir -p build
	printf '#!/bin/sh\nexec python3 -B py2.py\n' > $@
	chmod +x $@
