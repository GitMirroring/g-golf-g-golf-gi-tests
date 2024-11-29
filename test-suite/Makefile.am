
####
#### Copyright (C) 2024
#### Free Software Foundation, Inc.

#### This file is part of GNU G-Golf

#### GNU G-Golf is free software; you can redistribute it and/or modify
#### it under the terms of the GNU Lesser General Public License as
#### published by the Free Software Foundation; either version 3 of the
#### License, or (at your option) any later version.

#### GNU G-Golf is distributed in the hope that it will be useful, but
#### WITHOUT ANY WARRANTY; without even the implied warranty of
#### MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
#### Lesser General Public License for more details.

#### You should have received a copy of the GNU Lesser General Public
#### License along with GNU G-Golf.  If not, see
#### <https://www.gnu.org/licenses/lgpl.html>.
####


TESTS = \
	tests/boolean.scm		\
	tests/int8.scm			\
	tests/uint8.scm			\
	tests/int16.scm			\
	tests/uint16.scm		\
	tests/int32.scm			\
	tests/uint32.scm		\
	tests/int64.scm			\
	tests/uint64.scm		\
	tests/short.scm			\
	tests/ushort.scm		\
	tests/int.scm			\
	tests/uint.scm			\
	tests/long.scm			\
	tests/ulong.scm			\
	tests/ssize.scm			\
	tests/size.scm			\
	tests/float.scm			\
	tests/double.scm		\
	tests/gtype.scm			\
	tests/utf8.scm			\
	tests/enum.scm			\
	tests/genum.scm			\
	tests/boxed.scm			\
	tests/boxed-opaque.scm

###
### Skipped tests
###

## time_t, off_t, dev_t, gid_t, socklen_t, uid_t


TEST_EXTENSIONS = .scm

TESTS_ENVIRONMENT = \
	$(GUILE) -L $(abs_top_builddir)/test-suite	\
		 --no-auto-compile
