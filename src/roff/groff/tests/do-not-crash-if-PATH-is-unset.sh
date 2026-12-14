#!/bin/sh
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

# Regression-test Savannah #69039.
env -i "$groff" --version

# We could fail for other reasons, like device and/or font description
# files being unavailable.  Only dying by fatal signal delivery is a
# reliable indicator of the defect.
test $? -le 127 && exit 0

# vim:set autoindent expandtab shiftwidth=4 tabstop=4 textwidth=72:
