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


(define-module (tests utf8)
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


(define-class <g-golf-gi-tests-utf8> (<test-case>))


;;;
;;; utf8
;;;

(define %const-utf8 "const ♥ utf8")


(define-method (test-utf8-none-return (self <g-golf-gi-tests-utf8>))
  (assert (gi-marshalling-tests-utf8-none-return)))

(define-method (test-utf8-full-return (self <g-golf-gi-tests-utf8>))
  (assert (gi-marshalling-tests-utf8-full-return)))

(define-method (test-utf8-none-in (self <g-golf-gi-tests-utf8>))
  (assert (gi-marshalling-tests-utf8-none-in %const-utf8)))

(define-method (test-utf8-as-uint8array-in (self <g-golf-gi-tests-utf8>))
  ;; array length args are automatically filled in by g-golf
  (assert (gi-marshalling-tests-utf8-as-uint8array-in %const-utf8)))

(define-method (test-utf8-none-out (self <g-golf-gi-tests-utf8>))
  (assert (gi-marshalling-tests-utf8-none-out)))

(define-method (test-utf8-full-out (self <g-golf-gi-tests-utf8>))
  (assert (gi-marshalling-tests-utf8-full-out)))

(define-method (test-utf8-dangling-out (self <g-golf-gi-tests-utf8>))
  (assert (gi-marshalling-tests-utf8-dangling-out)))

(define-method (test-utf8-none-inout (self <g-golf-gi-tests-utf8>))
  (assert (gi-marshalling-tests-utf8-none-inout %const-utf8)))

(define-method (test-utf8-full-inout (self <g-golf-gi-tests-utf8>))
  (assert (gi-marshalling-tests-utf8-full-inout %const-utf8)))


(exit-with-summary (run-all-defined-test-cases))
