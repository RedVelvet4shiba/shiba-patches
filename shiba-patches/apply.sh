#!/bin/bash
set -e

P=$(dirname "$(readlink -f "$0")")/patches
T=$(readlink -f "${1:-.}")

cd "$P"

for d in $(find . -name "*.patch" -printf "%h\n" | sed 's|^\./||' | sort -u); do
    for p in "$d"/*.patch; do
        # Apply all patches via git!
        git -C "$T/$d" apply --whitespace=nowarn "$P/$p"
        echo "$d: $(basename "$p")"
    done
done
