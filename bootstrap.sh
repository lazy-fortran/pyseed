#!/bin/sh
# Py2, into build/ARCH. Until Py1 exists, CPython runs Py2 first, and then Py2 translates itself. It needs a shell with the usual tools, python3,
# and git unless fortseed is here.
#   sh bootstrap.sh            for this processor
#   sh bootstrap.sh riscv64    or aarch64, x86_64: for another one, with qemu-user
set -eu
cd "$(dirname "$0")"
# fortseed stands in a folder here, as in the archive of a release, where FORTSEED says, or is fetched at the commit in fpm.toml
fortseed=${FORTSEED:-fortseed}
if [ ! -d "$fortseed" ]; then
  fortseed=build/dependencies/fortseed
  revision=$(sed -n 's/^fortseed = .*rev = "\([0-9a-f]*\)".*/\1/p' fpm.toml)
  if [ "$(git -C $fortseed rev-parse HEAD 2> /dev/null)" != "$revision" ]; then
    git init -q $fortseed
    git -C $fortseed fetch -q --depth 1 https://github.com/lazy-fortran/fortseed "$revision"
    git -C $fortseed -c advice.detachedHead=false checkout -qf FETCH_HEAD
  fi
fi
. "$fortseed/language.sh"
by_python() { python3 -B "$2" < "$2" > "${1%.new}.a2"; assemble "$1" "${1%.new}.a2" "$fortseed/runtime.a2"; }
build py2 by_python py2.py host.py
