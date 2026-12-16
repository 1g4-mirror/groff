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

# Regression-test Savannah #69053 (2/2).

input='.
.ce 1
This is centered.
This is not.
.rj 1
This is right-aligned.
This is aligned to the left.
.'

# Expected output (something like this):
#...
#<p align="center">This is centered.</p>
#<p>This is not.</p>
#<p align="right">This is right-aligned.</p>
#<p>This is aligned to the left.</p>
#...
#

output=$(printf '%s\n' "$input" | "$groff" -T html)
printf '%s\n' "$output"
printf '%s\n' "$output" | tr '\n' ' ' |
    grep -q ' <p align="center">.*centered.</p>  *<p>This is not.</p>'\
'  *<p align="right">.*right-aligned.</p>  *<p>.*left.</p>'

# vim:set autoindent expandtab shiftwidth=4 tabstop=4 textwidth=72:
