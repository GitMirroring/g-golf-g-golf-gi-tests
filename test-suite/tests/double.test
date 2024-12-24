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


(define-module (tests double)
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


(define-class <g-golf-gi-tests-double> (<test-case>))


;;;
;;; double
;;;

#!
(gi-import-constant (g-irepository-find-by-name "GLib" "MAXDOUBLE"))
$13 = 1.7976931348623157e308
$14 = "MAXDOUBLE"

(gi-import-constant (g-irepository-find-by-name "GLib" "MINDOUBLE"))
$15 = 2.2250738585072014e-308
$16 = "MINDOUBLE"
!#


(define %max-double
  #;(gi-import-constant (g-irepository-find-by-name "GLib" "MAXDOUBLE"))
  1.7976931348623157e308)

(define %min-double
  #;(gi-import-constant (g-irepository-find-by-name "GLib" "MAXDOUBLE"))
  2.2250738585072014e-308)


(define-method (test-double-return (self <g-golf-gi-tests-double>))
  (assert-numeric-= %max-double
                    (gi-marshalling-tests-double-return)
                    0))

(define-method (test-double-in (self <g-golf-gi-tests-double>))
  (assert (gi-marshalling-tests-double-in %max-double)))

(define-method (test-double-out (self <g-golf-gi-tests-double>))
  (assert-numeric-= %max-double
                    (gi-marshalling-tests-double-out)
                    0))

(define-method (test-double-noncanonical-nan-out (self <g-golf-gi-tests-double>))
  (assert-numeric-= +nan.0
                    (gi-marshalling-tests-double-noncanonical-nan-out)
                    0))

(define-method (test-double-out-uninitialized (self <g-golf-gi-tests-double>))
  (receive (r-val out-arg)
      (assert (gi-marshalling-tests-double-out-uninitialized))
    (assert-false r-val)
    (assert-numeric-= 0
                      out-arg
                      0)))

(define-method (test-double-inout (self <g-golf-gi-tests-double>))
  (assert-numeric-= %min-double
                    (gi-marshalling-tests-double-inout %max-double)
                    0))


(exit-with-summary (run-all-defined-test-cases))

