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


(define-module (tests gtype)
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


(define-class <g-golf-gi-tests-gtype> (<test-case>))


;;;
;;; gtype
;;;

(define %g-type-none 4)
(define %g-type-string 64)
(define %g-type-int 24)

(define-method (test-gtype-return (self <g-golf-gi-tests-gtype>))
  (assert-numeric-= %g-type-none
                    (gi-marshalling-tests-gtype-return)
                    0))

(define-method (test-gtype-string-return (self <g-golf-gi-tests-gtype>))
  (assert-numeric-= %g-type-string
                    (gi-marshalling-tests-gtype-string-return)
                    0))

(define-method (test-gtype-in (self <g-golf-gi-tests-gtype>))
  (assert (gi-marshalling-tests-gtype-in %g-type-none)))

(define-method (test-gtype-string-in (self <g-golf-gi-tests-gtype>))
  (assert (gi-marshalling-tests-gtype-string-in %g-type-string)))

(define-method (test-gtype-out (self <g-golf-gi-tests-gtype>))
  (assert-numeric-= %g-type-none
                    (gi-marshalling-tests-gtype-out)
                    0))

(define-method (test-gtype-string-out (self <g-golf-gi-tests-gtype>))
  (assert-numeric-= %g-type-string
                    (gi-marshalling-tests-gtype-string-out)
                    0))

(define-method (test-gtype-out-uninitialized (self <g-golf-gi-tests-gtype>))
  (receive (r-val out-arg)
      (assert (gi-marshalling-tests-gtype-out-uninitialized))
    (assert-false r-val)
    (assert-numeric-= 0
                      out-arg
                      0)))

(define-method (test-gtype-inout (self <g-golf-gi-tests-gtype>))
  (assert-numeric-= %g-type-int
                    (gi-marshalling-tests-gtype-inout %g-type-none)
                    0))


(exit-with-summary (run-all-defined-test-cases))

