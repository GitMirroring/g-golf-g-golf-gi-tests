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


(define-module (tests enum)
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


(define-class <g-golf-gi-tests-enum> (<test-case>))


;;;
;;; enum
;;;

(define-method (test-enum-returnv (self <g-golf-gi-tests-enum>))
  (assert-equal (gi-marshalling-tests-enum-returnv)
                'value3))

(define-method (test-enum-in (self <g-golf-gi-tests-enum>))
  (assert (gi-marshalling-tests-enum-in 'value3)))

(define-method (test-enum-out (self <g-golf-gi-tests-enum>))
  (assert-equal (gi-marshalling-tests-enum-out)
                'value3))

(define-method (test-enum-out-uninitialized (self <g-golf-gi-tests-enum>))
  (receive (r-val out-arg)
      (assert (gi-marshalling-tests-enum-out-uninitialized))
    (assert-false r-val)
    ;; C sets the arg-out value to 0, which is a valid enum value -
    ;; 'value1 in this example.
    (assert-equal out-arg 'value1)))

(define-method (test-enum-inout (self <g-golf-gi-tests-enum>))
  (assert-equal (gi-marshalling-tests-enum-inout 'value3)
                'value1))


(exit-with-summary (run-all-defined-test-cases))
