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


(define-module (tests size)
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


(define-class <g-golf-gi-tests-size> (<test-case>))


;;;
;;; size
;;;

#!
(gi-import-constant (g-irepository-find-by-name "GLib" "MAXSIZE"))
$13 = platform dependent
$14 = "MAXSIZE"

(gi-import-constant (g-irepository-find-by-name "GLib" "MINSIZE"))
$15 = platform dependent
$16 = "MINSIZE"
!#


(define %max-size
  #;(gi-import-constant (g-irepository-find-by-name "GLib" "MAXSIZE"))
  (case (sizeof size_t)
    ((8)
     18446744073709551615)
    ((4)
     4294967295)
    (else (error "what machine is this?"))))


(define-method (test-size-return (self <g-golf-gi-tests-size>))
  (assert-numeric-= %max-size
                    (gi-marshalling-tests-size-return)
                    0))

(define-method (test-size-in (self <g-golf-gi-tests-size>))
  (assert (gi-marshalling-tests-size-in %max-size)))

(define-method (test-size-out (self <g-golf-gi-tests-size>))
  (assert-numeric-= %max-size
                    (gi-marshalling-tests-size-out)
                    0))

(define-method (test-size-out-uninitialized (self <g-golf-gi-tests-size>))
  (receive (r-val out-arg)
      (assert (gi-marshalling-tests-size-out-uninitialized))
    (assert-false r-val)
    (assert-numeric-= 0
                      out-arg
                      0)))

(define-method (test-size-inout (self <g-golf-gi-tests-size>))
  (assert-numeric-= 0
                    (gi-marshalling-tests-size-inout %max-size)
                    0))


(exit-with-summary (run-all-defined-test-cases))

