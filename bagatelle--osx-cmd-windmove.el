;;; bagatelle--osx-cmd-windmove.el --- macOS Cmd keys, windmove and text-scale repeat maps, trackpad scrolling -*- lexical-binding: t; -*-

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
;; - C-x w <arrow> swaps buffers with the window in that direction and
;;   C-x w S-<arrow> selects that window (windmove).  Keep tapping
;;   arrows to go on.
;; - C-c - and C-c = make the text smaller and larger.  Keep tapping
;;   - or = to scale further.
;; - `repeat-mode' is turned on: the two points above need it.
;; - C-x <down> runs `bury-buffer'.
;; - C-<wheel-up> / C-<wheel-down> are unbound, so a stray Control
;;   while scrolling does not zoom the text.
;; - Trackpad scrolling: `pixel-scroll-precision-mode' on, and
;;   `mouse-wheel-progressive-speed' off.
;;
;; This file does not set `ns-command-modifier': it is a user option.
;; See the README.

;;; Code:

(require 'windmove)
(require 'mwheel)
(require 'pixel-scroll)
(require 'repeat)

;;;; Trackpad scrolling

;; About the two forms below.  They come before the key section so
;; that loading mwheel or turning the mode on cannot bring back the
;; C-<wheel-up> / C-<wheel-down> bindings that the key section removes.
(setq mouse-wheel-progressive-speed nil)
(pixel-scroll-precision-mode 1)

;;;; Repeat maps

(defvar-keymap gm/bagatelle-macos-text-scale-repeat-map
  :doc "After C-c - or C-c =, tapping - or = alone scales the text again.
Without it, each step would need the full C-c prefix."
  :repeat t
  "-" #'text-scale-decrease
  "=" #'text-scale-increase)

(defvar-keymap gm/bagatelle-macos-windmove-map
  :doc "After C-x w <arrow> or C-x w S-<arrow>, tapping arrows goes on.
<arrow> swaps buffers with the window in that direction, S-<arrow>
selects that window.  The keys are copied under C-x w, so crossing
several windows takes one prefix, not one per step."
  :repeat t
  "<left>" #'windmove-swap-states-left
  "<right>" #'windmove-swap-states-right
  "<up>" #'windmove-swap-states-up
  "<down>" #'windmove-swap-states-down
  "S-<left>" #'windmove-left
  "S-<right>" #'windmove-right
  "S-<up>" #'windmove-up
  "S-<down>" #'windmove-down)

(defun gm/bagatelle-macos--bind-windmove-under-C-x-w ()
  "Make C-x w <arrow> and C-x w S-<arrow> run the windmove commands.
The keys of `gm/bagatelle-macos-windmove-map' are copied into the
keymap bound to C-x w (`window-prefix-map' by default), next to
Emacs's own window commands.  Emacs 30 and 31 bind no arrow directly
under C-x w, so nothing is replaced."
  (let ((window-map (keymap-lookup nil "C-x w")))
    (when (keymapp window-map)
      (map-keymap (lambda (event command)
                    (define-key window-map (vector event) command))
                  gm/bagatelle-macos-windmove-map))))

;;;; Keys, bound when this file loads

;; Cmd (Super) keys: the five forms below.
(keymap-global-set "s-Z" #'undo-redo)
(keymap-global-unset "s-q")
(keymap-global-unset "s-w")
(keymap-global-set "M-s-<left>" #'previous-buffer)
(keymap-global-set "M-s-<right>" #'next-buffer)

(keymap-global-set "C-x <down>" #'bury-buffer)
(keymap-global-unset "C-<wheel-up>")
(keymap-global-unset "C-<wheel-down>")

(keymap-global-set "C-c -" #'text-scale-decrease)
(keymap-global-set "C-c =" #'text-scale-increase)
(gm/bagatelle-macos--bind-windmove-under-C-x-w)

;; The two repeat maps above do nothing unless `repeat-mode' is on.
(repeat-mode 1)

(provide 'bagatelle--osx-cmd-windmove)

;;; bagatelle--osx-cmd-windmove.el ends here
