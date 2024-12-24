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


(define-module (tests int32)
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


(define-class <g-golf-gi-tests-int32> (<test-case>))


;;;
;;; int32
;;;

#!
(gi-import-constant (g-irepository-find-by-name "GLib" "MAXINT32"))
$13 = 2147483647
$14 = "MAXINT32"

(gi-import-constant (g-irepository-find-by-name "GLib" "MININT32"))
$15 = -2147483648
$16 = "MININT32"
!#


(define %max-int32
  (gi-import-constant (g-irepository-find-by-name "GLib" "MAXINT32")))

(define %min-int32
  (gi-import-constant (g-irepository-find-by-name "GLib" "MININT32")))


(define-method (test-int32-return-max (self <g-golf-gi-tests-int32>))
  (assert-numeric-= %max-int32
                    (gi-marshalling-tests-int32-return-max)
                    0))

(define-method (test-int32-return-min (self <g-golf-gi-tests-int32>))
  (assert-numeric-= %min-int32
                    (gi-marshalling-tests-int32-return-min)
                    0))

(define-method (test-int32-in-max (self <g-golf-gi-tests-int32>))
  (assert (gi-marshalling-tests-int32-in-max %max-int32)))

(define-method (test-int32-in-min (self <g-golf-gi-tests-int32>))
  (assert (gi-marshalling-tests-int32-in-min %min-int32)))

(define-method (test-int32-out-max (self <g-golf-gi-tests-int32>))
  (assert-numeric-= %max-int32
                    (gi-marshalling-tests-int32-out-max)
                    0))

(define-method (test-int32-out-min (self <g-golf-gi-tests-int32>))
  (assert-numeric-= %min-int32
                    (gi-marshalling-tests-int32-out-min)
                    0))

(define-method (test-int32-out-uninitialized (self <g-golf-gi-tests-int32>))
  (receive (r-val out-arg)
      (assert (gi-marshalling-tests-int32-out-uninitialized))
    (assert-false r-val)
    (assert-numeric-= 0
                      out-arg
                      0)))

(define-method (test-int32-inout-max-min (self <g-golf-gi-tests-int32>))
  (assert-numeric-= %min-int32
                    (gi-marshalling-tests-int32-inout-max-min %max-int32)
                    0))

(define-method (test-int32-inout-min-max (self <g-golf-gi-tests-int32>))
  (assert-numeric-= %max-int32
                    (gi-marshalling-tests-int32-inout-min-max %min-int32)
                    0))


(exit-with-summary (run-all-defined-test-cases))

