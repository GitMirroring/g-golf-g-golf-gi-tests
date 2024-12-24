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


(define-module (tests float)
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


(define-class <g-golf-gi-tests-float> (<test-case>))


;;;
;;; float
;;;

#!
(gi-import-constant (g-irepository-find-by-name "GLib" "MAXFLOAT"))
$13 = 3.4028234663852886e38
$14 = "MAXFLOAT"

(gi-import-constant (g-irepository-find-by-name "GLib" "MINFLOAT"))
$15 = 1.1754943508222875e-38
$16 = "MINFLOAT"
!#


(define %max-float
  #;(gi-import-constant (g-irepository-find-by-name "GLib" "MAXFLOAT"))
  3.4028234663852886e38)

(define %min-float
  #;(gi-import-constant (g-irepository-find-by-name "GLib" "MAXFLOAT"))
  1.1754943508222875e-38)


(define-method (test-float-return (self <g-golf-gi-tests-float>))
  (assert-numeric-= %max-float
                    (gi-marshalling-tests-float-return)
                    0))

(define-method (test-float-in (self <g-golf-gi-tests-float>))
  (assert (gi-marshalling-tests-float-in %max-float)))

(define-method (test-float-out (self <g-golf-gi-tests-float>))
  (assert-numeric-= %max-float
                    (gi-marshalling-tests-float-out)
                    0))

(define-method (test-float-noncanonical-nan-out (self <g-golf-gi-tests-float>))
  (assert-numeric-= +nan.0
                    (gi-marshalling-tests-float-noncanonical-nan-out)
                    0))

(define-method (test-float-out-uninitialized (self <g-golf-gi-tests-float>))
  (receive (r-val out-arg)
      (assert (gi-marshalling-tests-float-out-uninitialized))
    (assert-false r-val)
    (assert-numeric-= 0
                      out-arg
                      0)))

(define-method (test-float-inout (self <g-golf-gi-tests-float>))
  (assert-numeric-= %min-float
                    (gi-marshalling-tests-float-inout %max-float)
                    0))


(exit-with-summary (run-all-defined-test-cases))

