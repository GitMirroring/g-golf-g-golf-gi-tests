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


(define-module (tests boolean)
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


(define-class <g-golf-gi-tests-boolean> (<test-case>))


;;;
;;; boolean
;;;

(define-method (test-boolean-in-false (self <g-golf-gi-tests-boolean>))
  (assert (gi-marshalling-tests-boolean-in-false #f)))

(define-method (test-boolean-in-true (self <g-golf-gi-tests-boolean>))
  (assert (gi-marshalling-tests-boolean-in-true #t)))

(define-method (test-boolean-inout-false-true (self <g-golf-gi-tests-boolean>))
  (assert-true (gi-marshalling-tests-boolean-inout-false-true #f)))

(define-method (test-boolean-inout-true-false (self <g-golf-gi-tests-boolean>))
  (assert-false (gi-marshalling-tests-boolean-inout-true-false #t)))

(define-method (test-boolean-out-false (self <g-golf-gi-tests-boolean>))
  (assert-false (gi-marshalling-tests-boolean-out-false)))

(define-method (test-boolean-out-true (self <g-golf-gi-tests-boolean>))
  (assert-true (gi-marshalling-tests-boolean-out-true)))

(define-method (test-boolean-out-uninitialized (self <g-golf-gi-tests-boolean>))
  (receive (r-val out-arg)
      (assert (gi-marshalling-tests-boolean-out-uninitialized))
    (assert-false r-val)
    (assert-false out-arg)))

(define-method (test-boolean-return-false (self <g-golf-gi-tests-boolean>))
  (assert-false (gi-marshalling-tests-boolean-return-false)))

(define-method (test-boolean-return-true (self <g-golf-gi-tests-boolean>))
  (assert-true (gi-marshalling-tests-boolean-return-true)))


(exit-with-summary (run-all-defined-test-cases))

