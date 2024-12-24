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


(define-module (tests genum)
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


(define-class <g-golf-gi-tests-genum> (<test-case>))


;;;
;;; genum
;;;

(define-method (test-genum-returnv (self <g-golf-gi-tests-genum>))
  (assert-equal (gi-marshalling-tests-genum-returnv)
                'value3))

(define-method (test-genum-in (self <g-golf-gi-tests-genum>))
  (assert (gi-marshalling-tests-genum-in 'value3)))

(define-method (test-genum-out (self <g-golf-gi-tests-genum>))
  (assert-equal (gi-marshalling-tests-genum-out)
                'value3))

(define-method (test-genum-out-uninitialized (self <g-golf-gi-tests-genum>))
  (receive (r-val out-arg)
      (assert (gi-marshalling-tests-genum-out-uninitialized))
    (assert-false r-val)
    ;; C sets the arg-out value to 0, which is a valid genum value -
    ;; 'value1 in this example.
    (assert-equal out-arg 'value1)))

(define-method (test-genum-inout (self <g-golf-gi-tests-genum>))
  (assert-equal (gi-marshalling-tests-genum-inout 'value3)
                'value1))


(exit-with-summary (run-all-defined-test-cases))
