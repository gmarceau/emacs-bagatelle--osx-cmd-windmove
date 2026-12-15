;;; bagatelle-macos.el --- macOS Cmd keys, windmove and text-scale repeat maps, trackpad scrolling -*- lexical-binding: t; -*-

;; Copyright (C) 2026 Guillaume Marceau

;; Author: Guillaume Marceau
;; URL: https://github.com/gmarceau/emacs-bagatelle--osx-cmd-windmove
;; Version: 0.1.0
;; Package-Requires: ((emacs "29.1"))
;; Keywords: convenience, frames, mouse

;; This program is free software; you can redistribute it and/or modify
;; it under the terms of the GNU General Public License as published by
;; the Free Software Foundation, either version 3 of the License, or
;; (at your option) any later version.

;; This program is distributed in the hope that it will be useful,
;; but WITHOUT ANY WARRANTY; without even the implied warranty of
;; MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
;; GNU General Public License for more details.

;; You should have received a copy of the GNU General Public License
;; along with this program.  If not, see <https://www.gnu.org/licenses/>.

;;; Commentary:

;; Small key and scrolling tweaks for Emacs on macOS (the ns port).
;; Loading this file sets them up; there is no mode to turn on.
;;
;; - Cmd keys (with `ns-command-modifier' set to `super'):
;;   s-Z runs `undo-redo'; s-q and s-w are unbound (quit Emacs and
;;   delete-frame were too easy to hit); M-s-<left> / M-s-<right> go to
;;   the previous / next buffer.
;; - C-x w <arrow> selects the window in that direction and
;;   C-x w S-<arrow> swaps buffers with it (windmove).  With
;;   `repeat-mode' on, keep tapping arrows to go on.
;; - After `text-scale-decrease' or `text-scale-increase', keep tapping
;;   - or = to scale further (`repeat-mode').
;; - C-x <down> runs `bury-buffer'.
;; - C-<wheel-up> / C-<wheel-down> are unbound, so a trackpad pinch or
;;   a stray Control does not zoom the text.
;; - Trackpad scrolling: `pixel-scroll-precision-mode' on, and
;;   `mouse-wheel-progressive-speed' off.
;;
;; This file does not set `ns-command-modifier': it is a user option.
;; See the README.

;;; Code:

(require 'windmove)
(require 'mwheel)
(require 'pixel-scroll)

;;;; Trackpad scrolling

;; First, so that loading mwheel or turning this mode on cannot bring
;; back the C-<wheel-up> / C-<wheel-down> bindings removed below.
(setq mouse-wheel-progressive-speed nil)
(pixel-scroll-precision-mode 1)

;;;; Cmd (Super) keys and other global keys

(keymap-global-set "s-Z" #'undo-redo)
(keymap-global-unset "s-q")
(keymap-global-unset "s-w")
(keymap-global-set "M-s-<left>" #'previous-buffer)
(keymap-global-set "M-s-<right>" #'next-buffer)
(keymap-global-set "C-x <down>" #'bury-buffer)
(keymap-global-unset "C-<wheel-up>")
(keymap-global-unset "C-<wheel-down>")

;;;; Repeat maps

(defvar-keymap gm/bagatelle-macos-text-scale-repeat-map
  :doc "Keep tapping - or = after a text-scale command (`repeat-mode')."
  :repeat t
  "-" #'text-scale-decrease
  "=" #'text-scale-increase)

(defvar-keymap gm/bagatelle-macos-windmove-map
  :doc "Windmove keys, added under C-x w.
Arrows select the window in that direction, S-<arrow> swaps buffers
with it.  With `repeat-mode' on, keep tapping arrows to go on."
  :repeat t
  "<left>" #'windmove-left
  "<right>" #'windmove-right
  "<up>" #'windmove-up
  "<down>" #'windmove-down
  "S-<left>" #'windmove-swap-states-left
  "S-<right>" #'windmove-swap-states-right
  "S-<up>" #'windmove-swap-states-up
  "S-<down>" #'windmove-swap-states-down)

;; Copy the arrows into the C-x w prefix map (`window-prefix-map' by
;; default).  Emacs 30 and 31 bind no arrow directly under C-x w.
(let ((window-map (keymap-lookup nil "C-x w")))
  (when (keymapp window-map)
    (map-keymap (lambda (event command)
                  (define-key window-map (vector event) command))
                gm/bagatelle-macos-windmove-map)))

(provide 'bagatelle-macos)

;;; bagatelle-macos.el ends here
