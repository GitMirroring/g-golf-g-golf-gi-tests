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


(define-module (tests ushort)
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


(define-class <g-golf-gi-tests-ushort> (<test-case>))


;;;
;;; ushort
;;;

#!
(gi-import-constant (g-irepository-find-by-name "GLib" "MAXUSHORT"))
$13 = 65535
$14 = "MAXUSHORT"
!#


(define %max-ushort
  #;(gi-import-constant (g-irepository-find-by-name "GLib" "MAXUSHORT"))
  65535)


(define-method (test-ushort-return (self <g-golf-gi-tests-ushort>))
  (assert-numeric-= %max-ushort
                    (gi-marshalling-tests-ushort-return)
                    0))

(define-method (test-ushort-in (self <g-golf-gi-tests-ushort>))
  (assert (gi-marshalling-tests-ushort-in %max-ushort)))

(define-method (test-ushort-out (self <g-golf-gi-tests-ushort>))
  (assert-numeric-= %max-ushort
                    (gi-marshalling-tests-ushort-out)
                    0))

(define-method (test-ushort-out-uninitialized (self <g-golf-gi-tests-ushort>))
  (receive (r-val out-arg)
      (assert (gi-marshalling-tests-ushort-out-uninitialized))
    (assert-false r-val)
    (assert-numeric-= 0
                      out-arg
                      0)))

(define-method (test-ushort-inout (self <g-golf-gi-tests-ushort>))
  (assert-numeric-= 0
                    (gi-marshalling-tests-ushort-inout %max-ushort)
                    0))


(exit-with-summary (run-all-defined-test-cases))

