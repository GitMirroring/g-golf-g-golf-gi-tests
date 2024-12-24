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


(define-module (tests short)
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


(define-class <g-golf-gi-tests-short> (<test-case>))


;;;
;;; short
;;;

#!
(gi-import-constant (g-irepository-find-by-name "GLib" "MAXSHORT"))
$13 = 32767
$14 = "MAXSHORT"

(gi-import-constant (g-irepository-find-by-name "GLib" "MINSHORT"))
$15 = -32768
$16 = "MINSHORT"
!#


(define %max-short
  #;(gi-import-constant (g-irepository-find-by-name "GLib" "MAXSHORT"))
  32767)

(define %min-short
  #;(gi-import-constant (g-irepository-find-by-name "GLib" "MINSHORT"))
  -32768)


(define-method (test-short-return-max (self <g-golf-gi-tests-short>))
  (assert-numeric-= %max-short
                    (gi-marshalling-tests-short-return-max)
                    0))

(define-method (test-short-return-min (self <g-golf-gi-tests-short>))
  (assert-numeric-= %min-short
                    (gi-marshalling-tests-short-return-min)
                    0))

(define-method (test-short-in-max (self <g-golf-gi-tests-short>))
  (assert (gi-marshalling-tests-short-in-max %max-short)))

(define-method (test-short-in-min (self <g-golf-gi-tests-short>))
  (assert (gi-marshalling-tests-short-in-min %min-short)))

(define-method (test-short-out-max (self <g-golf-gi-tests-short>))
  (assert-numeric-= %max-short
                    (gi-marshalling-tests-short-out-max)
                    0))

(define-method (test-short-out-min (self <g-golf-gi-tests-short>))
  (assert-numeric-= %min-short
                    (gi-marshalling-tests-short-out-min)
                    0))

(define-method (test-short-out-uninitialized (self <g-golf-gi-tests-short>))
  (receive (r-val out-arg)
      (assert (gi-marshalling-tests-short-out-uninitialized))
    (assert-false r-val)
    (assert-numeric-= 0
                      out-arg
                      0)))

(define-method (test-short-inout-max-min (self <g-golf-gi-tests-short>))
  (assert-numeric-= %min-short
                    (gi-marshalling-tests-short-inout-max-min %max-short)
                    0))

(define-method (test-short-inout-min-max (self <g-golf-gi-tests-short>))
  (assert-numeric-= %max-short
                    (gi-marshalling-tests-short-inout-min-max %min-short)
                    0))


(exit-with-summary (run-all-defined-test-cases))

