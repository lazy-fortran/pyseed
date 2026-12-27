# Fetches fortseed at a fixed commit and uses its rules. Until Py1 exists, CPython runs Py2 first.
#   make -j4 test                 ARCH=riscv64 or ARCH=aarch64 for another processor, with qemu-user
FORTSEED_COMMIT := 89612c86b7dcaa684a7391e1d76b49ea1ac65b15
FORTSEED ?= build/fortseed-$(FORTSEED_COMMIT)
STAGE := py2
SOURCES := py2.py
SUFFIX := py
include $(FORTSEED)/stage.mk

build/fortseed-$(FORTSEED_COMMIT)/stage.mk:
	@mkdir -p $(@D)
	git -C $(@D) init -q
	git -C $(@D) fetch -q --depth 1 https://github.com/lazy-fortran/fortseed $(FORTSEED_COMMIT)
	git -C $(@D) -c advice.detachedHead=false checkout -q FETCH_HEAD

build/host: py2.py host.py
	@mkdir -p build
	printf '#!/bin/sh\nexec python3 -B py2.py\n' > $@
	chmod +x $@
