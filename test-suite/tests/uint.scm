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


(define-module (tests uint)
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


(define-class <g-golf-gi-tests-uint> (<test-case>))


;;;
;;; uint
;;;

#!
(gi-import-constant (g-irepository-find-by-name "GLib" "MAXUINT"))
$13 = 4294967295
$14 = "MAXUINT"
!#


(define %max-uint
  #;(gi-import-constant (g-irepository-find-by-name "GLib" "MAXUINT"))
  4294967295)


(define-method (test-uint-return (self <g-golf-gi-tests-uint>))
  (assert-numeric-= %max-uint
                    (gi-marshalling-tests-uint-return)
                    0))

(define-method (test-uint-in (self <g-golf-gi-tests-uint>))
  (assert (gi-marshalling-tests-uint-in %max-uint)))

(define-method (test-uint-out (self <g-golf-gi-tests-uint>))
  (assert-numeric-= %max-uint
                    (gi-marshalling-tests-uint-out)
                    0))

(define-method (test-uint-out-uninitialized (self <g-golf-gi-tests-uint>))
  (receive (r-val out-arg)
      (assert (gi-marshalling-tests-uint-out-uninitialized))
    (assert-false r-val)
    (assert-numeric-= 0
                      out-arg
                      0)))

(define-method (test-uint-inout (self <g-golf-gi-tests-uint>))
  (assert-numeric-= 0
                    (gi-marshalling-tests-uint-inout %max-uint)
                    0))


(exit-with-summary (run-all-defined-test-cases))

