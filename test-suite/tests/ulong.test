;; -*- mode: scheme; coding: utf-8 -*-

;;;;
;;;; Copyright (C) 2024
;;;; Free Software Foundation, Inc.

;;;; This file is part of GNU G-Golf

;;;; GNU G-Golf is free software; you can redistribute it and/or modify
;;;; it under the terms of the GNU Lesser General Public License as
;;;; published by the Free Software Foundation; either version 3 of the
;;;; License, or (at your option) any later version.

;;;; GNU G-Golf is distributed in the hope that it will be useful, but
;;;; WITHOUT ANY WARRANTY; without even the implied warranty of
;;;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
;;;; Lesser General Public License for more details.

;;;; You should have received a copy of the GNU Lesser General Public
;;;; License along with GNU G-Golf.  If not, see
;;;; <https://www.gnu.org/licenses/lgpl.html>.
;;;;

;;; Commentary:

;;; Code:


(define-module (tests ulong)
  #:use-module (ice-9 receive)
  #:use-module (oop goops)
  #:use-module (unit-test)
  #:use-module (g-golf)

  #:duplicates (merge-generics
		replace
		warn-override-core
		warn
		last))


(eval-when (expand load eval)
  (gi-import "GIMarshallingTests"))


(define-class <g-golf-gi-tests-ulong> (<test-case>))


;;;
;;; ulong
;;;

#!
(gi-import-constant (g-irepository-find-by-name "GLib" "MAXULONG"))
$13 = 18446744073709551615
$14 = "MAXULONG"
!#


(define %max-ulong
  #;(gi-import-constant (g-irepository-find-by-name "GLib" "MAXULONG"))
  18446744073709551615)


(define-method (test-ulong-return (self <g-golf-gi-tests-ulong>))
  (assert-numeric-= %max-ulong
                    (gi-marshalling-tests-ulong-return)
                    0))

(define-method (test-ulong-in (self <g-golf-gi-tests-ulong>))
  (assert (gi-marshalling-tests-ulong-in %max-ulong)))

(define-method (test-ulong-out (self <g-golf-gi-tests-ulong>))
  (assert-numeric-= %max-ulong
                    (gi-marshalling-tests-ulong-out)
                    0))

(define-method (test-ulong-out-uninitialized (self <g-golf-gi-tests-ulong>))
  (receive (r-val out-arg)
      (assert (gi-marshalling-tests-ulong-out-uninitialized))
    (assert-false r-val)
    (assert-numeric-= 0
                      out-arg
                      0)))

(define-method (test-ulong-inout (self <g-golf-gi-tests-ulong>))
  (assert-numeric-= 0
                    (gi-marshalling-tests-ulong-inout %max-ulong)
                    0))


(exit-with-summary (run-all-defined-test-cases))

