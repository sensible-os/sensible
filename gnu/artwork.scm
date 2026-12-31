;;; GNU Guix --- Functional package management for GNU
;;; Copyright © 2014-2015, 2018-2019, 2025 Ludovic Courtès <ludo@gnu.org>
;;; Copyright © 2017 Leo Famulari <leo@famulari.name>
;;;
;;; This file is part of GNU Guix.
;;;
;;; GNU Guix is free software; you can redistribute it and/or modify it
;;; under the terms of the GNU General Public License as published by
;;; the Free Software Foundation; either version 3 of the License, or (at
;;; your option) any later version.
;;;
;;; GNU Guix is distributed in the hope that it will be useful, but
;;; WITHOUT ANY WARRANTY; without even the implied warranty of
;;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;;; GNU General Public License for more details.
;;;
;;; You should have received a copy of the GNU General Public License
;;; along with GNU Guix.  If not, see <http://www.gnu.org/licenses/>.

;;; Commentary:
;;;
;;; Common place for the definition of the Guix artwork repository.
;;;
;;; Code:

(define-module (gnu artwork)
  #:use-module (guix packages)
  #:use-module (guix git-download)
  #:export (%artwork-repository))

(define %artwork-repository
  (let ((commit "50320d5b91ece67d4be94da7bbae7f7a07f9af44"))
    (origin
      (method git-fetch)
      (uri (git-reference
             (url "https://github.com/sensible-os/artwork")
             (commit commit)))
      (file-name (string-append "guix-artwork-" commit "-checkout"))
      (sha256
       (base32
        "0pyfl5093f6rldbishjj6m8asvq0xc0ma9wn6pzb59bhc7af0yq4")))))

;;; artwork.scm ends here
