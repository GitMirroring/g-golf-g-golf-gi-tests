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


(define-module (tests int)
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


(define-class <g-golf-gi-tests-int> (<test-case>))


;;;
;;; int
;;;

#!
(gi-import-constant (g-irepository-find-by-name "GLib" "MAXINT"))
$13 = 2147483647
$14 = "MAXINT"

(gi-import-constant (g-irepository-find-by-name "GLib" "MININT"))
$15 = -2147483648
$16 = "MININT"
!#


(define %max-int
  #;(gi-import-constant (g-irepository-find-by-name "GLib" "MAXINT"))
  2147483647)

(define %min-int
  #;(gi-import-constant (g-irepository-find-by-name "GLib" "MININT"))
  -2147483648)


(define-method (test-int-return-max (self <g-golf-gi-tests-int>))
  (assert-numeric-= %max-int
                    (gi-marshalling-tests-int-return-max)
                    0))

(define-method (test-int-return-min (self <g-golf-gi-tests-int>))
  (assert-numeric-= %min-int
                    (gi-marshalling-tests-int-return-min)
                    0))

(define-method (test-int-in-max (self <g-golf-gi-tests-int>))
  (assert (gi-marshalling-tests-int-in-max %max-int)))

(define-method (test-int-in-min (self <g-golf-gi-tests-int>))
  (assert (gi-marshalling-tests-int-in-min %min-int)))

(define-method (test-int-out-max (self <g-golf-gi-tests-int>))
  (assert-numeric-= %max-int
                    (gi-marshalling-tests-int-out-max)
                    0))

(define-method (test-int-out-min (self <g-golf-gi-tests-int>))
  (assert-numeric-= %min-int
                    (gi-marshalling-tests-int-out-min)
                    0))

(define-method (test-int-out-uninitialized (self <g-golf-gi-tests-int>))
  (receive (r-val out-arg)
      (assert (gi-marshalling-tests-int-out-uninitialized))
    (assert-false r-val)
    (assert-numeric-= 0
                      out-arg
                      0)))

(define-method (test-int-inout-max-min (self <g-golf-gi-tests-int>))
  (assert-numeric-= %min-int
                    (gi-marshalling-tests-int-inout-max-min %max-int)
                    0))

(define-method (test-int-inout-min-max (self <g-golf-gi-tests-int>))
  (assert-numeric-= %max-int
                    (gi-marshalling-tests-int-inout-min-max %min-int)
                    0))


(exit-with-summary (run-all-defined-test-cases))

