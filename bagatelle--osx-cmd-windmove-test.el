;;; bagatelle--osx-cmd-windmove-test.el --- Tests for bagatelle--osx-cmd-windmove -*- lexical-binding: t; -*-

;; Copyright (C) 2026 Guillaume Marceau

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

;; Run with:
;;   emacs -Q --batch -L . -l bagatelle--osx-cmd-windmove-test.el -f ert-run-tests-batch-and-exit

;;; Code:

(require 'ert)
(require 'bagatelle--osx-cmd-windmove)

(ert-deftest gm/bagatelle-macos-test/global-keys ()
  (should (eq (keymap-lookup nil "s-Z") #'undo-redo))
  (should (null (keymap-lookup nil "s-q")))
  (should (null (keymap-lookup nil "s-w")))
  (should (eq (keymap-lookup nil "M-s-<left>") #'previous-buffer))
  (should (eq (keymap-lookup nil "M-s-<right>") #'next-buffer))
  (should (eq (keymap-lookup nil "C-x <down>") #'bury-buffer))
  (should (null (keymap-lookup nil "C-<wheel-up>")))
  (should (null (keymap-lookup nil "C-<wheel-down>"))))

(ert-deftest gm/bagatelle-macos-test/windmove-under-C-x-w ()
  "Arrows swap buffers, Shift-arrows select the window."
  (should (eq (keymap-lookup nil "C-x w <left>") #'windmove-swap-states-left))
  (should (eq (keymap-lookup nil "C-x w <right>") #'windmove-swap-states-right))
  (should (eq (keymap-lookup nil "C-x w <up>") #'windmove-swap-states-up))
  (should (eq (keymap-lookup nil "C-x w <down>") #'windmove-swap-states-down))
  (should (eq (keymap-lookup nil "C-x w S-<left>") #'windmove-left))
  (should (eq (keymap-lookup nil "C-x w S-<right>") #'windmove-right))
  (should (eq (keymap-lookup nil "C-x w S-<up>") #'windmove-up))
  (should (eq (keymap-lookup nil "C-x w S-<down>") #'windmove-down)))

(ert-deftest gm/bagatelle-macos-test/emacs-own-C-x-w-keys-kept ()
  "Adding the arrows leaves Emacs's own C-x w keys alone."
  (should (eq (keymap-lookup nil "C-x w 2") #'split-root-window-below))
  (should (eq (keymap-lookup nil "C-x w 3") #'split-root-window-right)))

(ert-deftest gm/bagatelle-macos-test/repeat-maps ()
  (dolist (command '(windmove-left windmove-right windmove-up windmove-down
                     windmove-swap-states-left windmove-swap-states-right
                     windmove-swap-states-up windmove-swap-states-down))
    (should (eq (get command 'repeat-map) 'gm/bagatelle-macos-windmove-map)))
  (dolist (command '(text-scale-decrease text-scale-increase))
    (should (eq (get command 'repeat-map)
                'gm/bagatelle-macos-text-scale-repeat-map))))

(ert-deftest gm/bagatelle-macos-test/text-scale-keys ()
  (should (eq (keymap-lookup nil "C-c -") #'text-scale-decrease))
  (should (eq (keymap-lookup nil "C-c =") #'text-scale-increase)))

(ert-deftest gm/bagatelle-macos-test/repeat-mode-on ()
  "The repeat maps need `repeat-mode', so loading turns it on."
  (should repeat-mode))

(ert-deftest gm/bagatelle-macos-test/trackpad-scrolling ()
  (should (null mouse-wheel-progressive-speed))
  (should pixel-scroll-precision-mode))

(provide 'bagatelle--osx-cmd-windmove-test)

;;; bagatelle--osx-cmd-windmove-test.el ends here
