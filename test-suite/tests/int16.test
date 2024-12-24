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


(define-module (tests int16)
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


(define-class <g-golf-gi-tests-int16> (<test-case>))


;;;
;;; int16
;;;

#!
(gi-import-constant (g-irepository-find-by-name "GLib" "MAXINT16"))
$13 = 32767
$14 = "MAXINT16"

(gi-import-constant (g-irepository-find-by-name "GLib" "MININT16"))
$15 = -32768
$16 = "MININT16"
!#

(define %max-int16
  (gi-import-constant (g-irepository-find-by-name "GLib" "MAXINT16")))

(define %min-int16
  (gi-import-constant (g-irepository-find-by-name "GLib" "MININT16")))

(define-method (test-int16-return-max (self <g-golf-gi-tests-int16>))
  (assert-numeric-= %max-int16
                    (gi-marshalling-tests-int16-return-max)
                    0))

(define-method (test-int16-return-min (self <g-golf-gi-tests-int16>))
  (assert-numeric-= %min-int16
                    (gi-marshalling-tests-int16-return-min)
                    0))

(define-method (test-int16-in-max (self <g-golf-gi-tests-int16>))
  (assert (gi-marshalling-tests-int16-in-max %max-int16)))

(define-method (test-int16-in-min (self <g-golf-gi-tests-int16>))
  (assert (gi-marshalling-tests-int16-in-min %min-int16)))

(define-method (test-int16-out-max (self <g-golf-gi-tests-int16>))
  (assert-numeric-= %max-int16
                    (gi-marshalling-tests-int16-out-max)
                    0))

(define-method (test-int16-out-min (self <g-golf-gi-tests-int16>))
  (assert-numeric-= %min-int16
                    (gi-marshalling-tests-int16-out-min)
                    0))

(define-method (test-int16-out-uninitialized (self <g-golf-gi-tests-int16>))
  (receive (r-val out-arg)
      (assert (gi-marshalling-tests-int16-out-uninitialized))
    (assert-false r-val)
    (assert-numeric-= 0
                      out-arg
                      0)))

(define-method (test-int16-inout-max-min (self <g-golf-gi-tests-int16>))
  (assert-numeric-= %min-int16
                    (gi-marshalling-tests-int16-inout-max-min %max-int16)
                    0))

(define-method (test-int16-inout-min-max (self <g-golf-gi-tests-int16>))
  (assert-numeric-= %max-int16
                    (gi-marshalling-tests-int16-inout-min-max %min-int16)
                    0))


(exit-with-summary (run-all-defined-test-cases))

