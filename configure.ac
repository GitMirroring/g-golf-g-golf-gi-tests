dnl -*- Autoconf -*-
dnl
dnl   configuration script for GNU G-Golf
dnl   Process this file with autoconf to produce configure.
dnl

define(G_GOLF_CONFIGURE_COPYRIGHT,[[

Copyright (C) 2024
Free Software Foundation, Inc.

This file is part of GNU G-Golf

GNU G-Golf is free software; you can redistribute it and/or modify
it under the terms of the GNU Lesser General Public License as
published by the Free Software Foundation; either version 3 of the
License, or (at your option) any later version.

GNU G-Golf is distributed in the hope that it will be useful, but
WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
Lesser General Public License for more details.

You should have received a copy of the GNU Lesser General Public
License along with GNU G-Golf.  If not, see
<https://www.gnu.org/licenses/lgpl.html>.

]])

AC_PREREQ(2.69)

AC_INIT(
  [g-golf-gi-tests],
  [0.1.0],
  [bug-g-golf@gnu.org])

AC_CONFIG_AUX_DIR([build-aux])
AC_CONFIG_MACRO_DIR([m4])
dnl Use `serial-tests' so the output `check-guile' is not hidden
dnl (`parallel-tests' is the default in Automake 1.13.)
dnl `serial-tests' was introduced in Automake 1.12.
AM_INIT_AUTOMAKE([1.14 gnu tar-ustar -Wall -Werror -Wno-portability -Wno-syntax \
  color-tests serial-tests foreign])
AM_MAINTAINER_MODE([enable])
AM_SILENT_RULES([yes])

AC_PROG_CC
dnl LT_INIT([disable-static])

AC_COPYRIGHT(G_GOLF_CONFIGURE_COPYRIGHT)


GUILE_PKG([3.0 2.2 2.0])
GUILE_PROGS([2.0.14])
GUILE3_PROGS([3.0.7])
GUILE_SITE_DIR
GUILE_GLOBAL_SITE_DIR
GUILE_FLAGS
PKG_INSTALLDIR


dnl This argument is passed to guild; it ensures cross-compiling uses
dnl the right target.
if test -n "$host_alias"; then
   AC_SUBST([GUILE_TARGET], [--target=$host_alias])
fi

PKG_CHECK_MODULES(GOBJECT_INTROSPECTION, gobject-introspection-1.0 >= 1.72.0)
AC_SUBST(GOBJECT_INTROSPECTION_CFLAGS)
AC_SUBST(GOBJECT_INTROSPECTION_LIBS)

# imposed by the gobject-introspection dependency
PKG_CHECK_MODULES(GLIB, glib-2.0 >= 2.73.0)
AC_SUBST(GLIB_CFLAGS)
AC_SUBST(GLIB_LIBS)

# imposed by the glib dependency
PKG_CHECK_MODULES(GOBJECT, gobject-2.0 >= 2.73.0)
AC_SUBST(GOBJECT_CFLAGS)
AC_SUBST(GOBJECT_LIBS)


PKG_CHECK_MODULES(FFI, libffi >= 3.3.0)
PKG_CHECK_MODULES(G_GOLF, g-golf-1.0 >= 0.8.0-rc9)


dnl AC_CONFIG_FILES(
dnl   [pre-inst-env],
dnl   [chmod +x pre-inst-env])

AC_CONFIG_FILES([
  Makefile
  test-suite/Makefile
])

AC_OUTPUT

