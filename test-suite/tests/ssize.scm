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


(define-module (tests ssize)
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


(define-class <g-golf-gi-tests-ssize> (<test-case>))


;;;
;;; ssize
;;;

#!
(gi-import-constant (g-irepository-find-by-name "GLib" "MAXSIZE"))
$13 = platform dependent
$14 = "MAXSIZE"

(gi-import-constant (g-irepository-find-by-name "GLib" "MINSIZE"))
$15 =  platform dependent
$16 = "MINSIZE"
!#


(define %max-ssize
  #;(gi-import-constant (g-irepository-find-by-name "GLib" "MAXSIZE"))
  (case (sizeof ssize_t)
    ((8)
     9223372036854775807)
    ((4)
     2147483647)
    (else (error "what machine is this?"))))

(define %min-ssize
  #;(gi-import-constant (g-irepository-find-by-name "GLib" "MINSSIZE"))
  (case (sizeof ssize_t)
    ((8)
     -9223372036854775808)
    ((4)
     -2147483648)
    (else (error "what machine is this?"))))


(define-method (test-ssize-return-max (self <g-golf-gi-tests-ssize>))
  (assert-numeric-= %max-ssize
                    (gi-marshalling-tests-ssize-return-max)
                    0))

(define-method (test-ssize-return-min (self <g-golf-gi-tests-ssize>))
  (assert-numeric-= %min-ssize
                    (gi-marshalling-tests-ssize-return-min)
                    0))

(define-method (test-ssize-in-max (self <g-golf-gi-tests-ssize>))
  (assert (gi-marshalling-tests-ssize-in-max %max-ssize)))

(define-method (test-ssize-in-min (self <g-golf-gi-tests-ssize>))
  (assert (gi-marshalling-tests-ssize-in-min %min-ssize)))

(define-method (test-ssize-out-max (self <g-golf-gi-tests-ssize>))
  (assert-numeric-= %max-ssize
                    (gi-marshalling-tests-ssize-out-max)
                    0))

(define-method (test-ssize-out-min (self <g-golf-gi-tests-ssize>))
  (assert-numeric-= %min-ssize
                    (gi-marshalling-tests-ssize-out-min)
                    0))

(define-method (test-ssize-out-uninitialized (self <g-golf-gi-tests-ssize>))
  (receive (r-val out-arg)
      (assert (gi-marshalling-tests-ssize-out-uninitialized))
    (assert-false r-val)
    (assert-numeric-= 0
                      out-arg
                      0)))

(define-method (test-ssize-inout-max-min (self <g-golf-gi-tests-ssize>))
  (assert-numeric-= %min-ssize
                    (gi-marshalling-tests-ssize-inout-max-min %max-ssize)
                    0))

(define-method (test-ssize-inout-min-max (self <g-golf-gi-tests-ssize>))
  (assert-numeric-= %max-ssize
                    (gi-marshalling-tests-ssize-inout-min-max %min-ssize)
                    0))


(exit-with-summary (run-all-defined-test-cases))

