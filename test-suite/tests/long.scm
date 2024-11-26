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


(define-module (tests long)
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


(define-class <g-golf-gi-tests-long> (<test-case>))


;;;
;;; long
;;;

#!
(gi-import-constant (g-irepository-find-by-name "GLib" "MAXLONG"))
$13 = platform dependent
$14 = "MAXLONG"

(gi-import-constant (g-irepository-find-by-name "GLib" "MINLONG"))
$15 = platform dependent
$16 = "MINLONG"
!#


(define %max-long
  #;(gi-import-constant (g-irepository-find-by-name "GLib" "MAXSIZE"))
  (case (sizeof ssize_t)
    ((8)
     9223372036854775807)
    ((4)
     2147483647)
    (else (error "what machine is this?"))))

(define %min-long
  #;(gi-import-constant (g-irepository-find-by-name "GLib" "MINSSIZE"))
  (case (sizeof ssize_t)
    ((8)
     -9223372036854775808)
    ((4)
     -2147483648)
    (else (error "what machine is this?"))))


(define-method (test-long-return-max (self <g-golf-gi-tests-long>))
  (assert-numeric-= %max-long
                    (gi-marshalling-tests-long-return-max)
                    0))

(define-method (test-long-return-min (self <g-golf-gi-tests-long>))
  (assert-numeric-= %min-long
                    (gi-marshalling-tests-long-return-min)
                    0))

(define-method (test-long-in-max (self <g-golf-gi-tests-long>))
  (assert (gi-marshalling-tests-long-in-max %max-long)))

(define-method (test-long-in-min (self <g-golf-gi-tests-long>))
  (assert (gi-marshalling-tests-long-in-min %min-long)))

(define-method (test-long-out-max (self <g-golf-gi-tests-long>))
  (assert-numeric-= %max-long
                    (gi-marshalling-tests-long-out-max)
                    0))

(define-method (test-long-out-min (self <g-golf-gi-tests-long>))
  (assert-numeric-= %min-long
                    (gi-marshalling-tests-long-out-min)
                    0))

(define-method (test-long-out-uninitialized (self <g-golf-gi-tests-long>))
  (receive (r-val out-arg)
      (assert (gi-marshalling-tests-long-out-uninitialized))
    (assert-false r-val)
    (assert-numeric-= 0
                      out-arg
                      0)))

(define-method (test-long-inout-max-min (self <g-golf-gi-tests-long>))
  (assert-numeric-= %min-long
                    (gi-marshalling-tests-long-inout-max-min %max-long)
                    0))

(define-method (test-long-inout-min-max (self <g-golf-gi-tests-long>))
  (assert-numeric-= %max-long
                    (gi-marshalling-tests-long-inout-min-max %min-long)
                    0))


(exit-with-summary (run-all-defined-test-cases))

