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


(define-module (tests boxed)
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


(define-class <g-golf-gi-tests-boxed-struct> (<test-case>))


;;;
;;; boxed-struct
;;;

(define-method (test-boxed-struct-new (self <g-golf-gi-tests-boxed-struct>))
  (let ((r-val '(0 #f ())))
    (assert-equal (gi-marshalling-tests-boxed-struct-new)
                  r-val)))

(define-method (test-boxed-struct-returnv (self <g-golf-gi-tests-boxed-struct>))
  (let ((r-val '(42 "hello" ("0" "1" "2"))))
    (assert-equal (gi-marshalling-tests-boxed-struct-returnv)
                  r-val)))

(define-method (test-boxed-struct-inv (self <g-golf-gi-tests-boxed-struct>))
  (let ((arg-in
         (assert (gi-marshalling-tests-boxed-struct-returnv))))
    (assert (gi-marshalling-tests-boxed-struct-inv arg-in))))

(define-method (test-boxed-struct-out (self <g-golf-gi-tests-boxed-struct>))
  (let ((arg-out '(42 #f ())))
    (assert-equal (gi-marshalling-tests-boxed-struct-out)
                  arg-out)))

(define-method (test-boxed-struct-out-uninitialized (self <g-golf-gi-tests-boxed-struct>))
  (receive (r-val out-arg)
      (assert (gi-marshalling-tests-boxed-struct-out-uninitialized))
    (assert-false r-val)
    (assert-false out-arg)))

(define-method (test-boxed-struct-inout (self <g-golf-gi-tests-boxed-struct>))
  (let ((out-arg '(0 #f ()))
        (arg-in
         (assert (gi-marshalling-tests-boxed-struct-returnv))))
    (assert-equal (gi-marshalling-tests-boxed-struct-inout arg-in)
                  out-arg)))


(exit-with-summary (run-all-defined-test-cases))
