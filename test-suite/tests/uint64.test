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


(define-module (tests uint64)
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


(define-class <g-golf-gi-tests-uint64> (<test-case>))


;;;
;;; uint64
;;;

#!
(gi-import-constant (g-irepository-find-by-name "GLib" "MAXUINT64"))
$13 = 18446744073709551615
$14 = "MAXUINT64"
!#


(define %max-uint64
  (gi-import-constant (g-irepository-find-by-name "GLib" "MAXUINT64")))


(define-method (test-uint64-return (self <g-golf-gi-tests-uint64>))
  (assert-numeric-= %max-uint64
                    (gi-marshalling-tests-uint64-return)
                    0))

(define-method (test-uint64-in (self <g-golf-gi-tests-uint64>))
  (assert (gi-marshalling-tests-uint64-in %max-uint64)))

(define-method (test-uint64-out (self <g-golf-gi-tests-uint64>))
  (assert-numeric-= %max-uint64
                    (gi-marshalling-tests-uint64-out)
                    0))

(define-method (test-uint64-out-uninitialized (self <g-golf-gi-tests-uint64>))
  (receive (r-val out-arg)
      (assert (gi-marshalling-tests-uint64-out-uninitialized))
    (assert-false r-val)
    (assert-numeric-= 0
                      out-arg
                      0)))

(define-method (test-uint64-inout (self <g-golf-gi-tests-uint64>))
  (assert-numeric-= 0
                    (gi-marshalling-tests-uint64-inout %max-uint64)
                    0))


(exit-with-summary (run-all-defined-test-cases))

