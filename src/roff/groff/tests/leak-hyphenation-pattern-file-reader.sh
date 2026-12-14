#!/bin/sh
#
# Copyright 2026 G. Branden Robinson
#
# This file is part of groff, the GNU roff typesetting system.
#
# groff is free software; you can redistribute it and/or modify it under
# the terms of the GNU General Public License as published by the Free
# Software Foundation, either version 3 of the License, or
# (at your option) any later version.
#
# groff is distributed in the hope that it will be useful, but WITHOUT
# ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
# FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public License
# for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program. If not, see <http://www.gnu.org/licenses/>.

groff="${abs_top_builddir:-.}/test-groff"
addftinfo="${abs_top_builddir:-.}/addftinfo" # see below

# Locate directory containing our test artifacts.
artifacts_dir=

for buildroot in . .. ../..
do
    d=$buildroot/src/roff/groff/tests/artifacts
    if [ -d "$d" ]
    then
        artifacts_dir=$d
        break
    fi
done

# If we can't find it, we can't test.
if [ -z "$artifacts_dir" ]
then
    echo "cannot find test artifact directory; skipping" >&2
    exit 77 # skip
fi

# LLVM developers assert that "LSan on Android is broken"; their
# disablement of it breaks our LSan-based tests.  We detect this
# sabotage by seeing if a groff executable thought to be leak-free
# (in one execution trace) fails.
#
# https://github.com/llvm/llvm-project/commit/a32910588b1ef65c5d411121375b1a03d99e3ba2
if ! "$addftinfo" --help
then
    echo "LeakSanitizer not supported; skipping" >&2
    exit 77 # skip
fi

export ASAN_OPTIONS=detect_leaks=1
export LSAN_OPTIONS=suppressions="$artifacts_dir"/groff.lsan

input='.
.hpfa clobberific-hyphen.en
.'

output=$(printf '%s\n' "$input" | "$groff" -M "$artifacts_dir" -T ascii)

# vim:set autoindent expandtab shiftwidth=4 tabstop=4 textwidth=72:
