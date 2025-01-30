
####
#### Copyright (C) 2024 - 2025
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
	tests/boolean.test		\
	tests/int8.test			\
	tests/uint8.test		\
	tests/int16.test		\
	tests/uint16.test		\
	tests/int32.test		\
	tests/uint32.test		\
	tests/int64.test		\
	tests/uint64.test		\
	tests/short.test		\
	tests/ushort.test		\
	tests/int.test			\
	tests/uint.test			\
	tests/long.test			\
	tests/ulong.test		\
	tests/ssize.test		\
	tests/size.test			\
	tests/float.test		\
	tests/double.test		\
	tests/gtype.test		\
	tests/utf8.test			\
	tests/array.test		\
	tests/gstrv.test		\
	tests/glist.test		\
	tests/gslist.test		\
	tests/gclosure.test		\
	tests/callback.test		\
	tests/genum.test		\
	tests/enum.test			\
	tests/flags.test		\
	tests/simple-struct.test	\
	tests/pointer-struct.test	\
	tests/boxed.test		\
	tests/boxed-opaque.test		\
	tests/union.test		\
	tests/gerror.test		\
	tests/param-spec.test


###
### Skipped tests
###

## time_t, off_t, dev_t, gid_t, socklen_t, uid_t
## gi_marshalling_tests_array_gvalue*
## gi_marshalling_tests_array_gvariant*
## gi_marshalling_tests_ghashtable_*
## gi_marshalling_tests_gvalue_*
## gi_marshalling_tests_return_gvalue_*
## gi_marshalling_tests_structured_union_*
## gi_marshalling_tests_structured_object_*
## gi_marshalling_tests_structured_interface_*
## gi_marshalling_tests_overrides_struct_*
## gi_marshalling_tests_overrides_object_*
## gi_marshalling_tests_properties_object_*
## gi_marshalling_tests_signals_object_*


TEST_EXTENSIONS = .test

TESTS_ENVIRONMENT = \
	$(GUILE) -L $(abs_top_builddir)/test-suite	\
		 --no-auto-compile
