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


(define-module (tests boxed-opaque)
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
  (gi-import "GIMarshallingTests")
  (let ((gi-struct
         (gi-cache-ref 'boxed 'gi-marshalling-tests-boxed-struct)))
    (set! (!is-opaque? gi-struct) #t)))


(define-class <g-golf-gi-tests-boxed-struct-opaque> (<test-case>))


;;;
;;; boxed-struct opaque
;;;

(define-method (test-boxed-struct-opaque-new (self <g-golf-gi-tests-boxed-struct-opaque>))
  (assert (gi-marshalling-tests-boxed-struct-new)))

(define-method (test-boxed-struct-opaque-returnv (self <g-golf-gi-tests-boxed-struct-opaque>))
  (assert (gi-marshalling-tests-boxed-struct-returnv)))

(define-method (test-boxed-struct-opaque-inv (self <g-golf-gi-tests-boxed-struct-opaque>))
  (let ((arg-in
         (assert (gi-marshalling-tests-boxed-struct-returnv))))
    (assert (gi-marshalling-tests-boxed-struct-inv arg-in))))

(define-method (test-boxed-struct-opaque-out (self <g-golf-gi-tests-boxed-struct-opaque>))
  (assert (gi-marshalling-tests-boxed-struct-out)))

(define-method (test-boxed-struct-opaque-out-uninitialized (self <g-golf-gi-tests-boxed-struct-opaque>))
  (receive (r-val out-arg)
      (assert (gi-marshalling-tests-boxed-struct-out-uninitialized))
    (assert-false r-val)
    (assert-false out-arg)))

(define-method (test-boxed-struct-opaque-inout (self <g-golf-gi-tests-boxed-struct-opaque>))
  (let ((arg-in
         (assert (gi-marshalling-tests-boxed-struct-returnv))))
    (assert (gi-marshalling-tests-boxed-struct-inout arg-in))))


(exit-with-summary (run-all-defined-test-cases))
