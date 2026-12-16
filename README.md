# bagatelle--osx-cmd-windmove

A *bagatelle* is a short, light piece of music, often a variation on
someone else's tune. This repo is one: my tuning of tools that already
exist, here Emacs's macOS port (the Cmd key), [windmove] and
[repeat-mode]. The part of the name after `--` says which tools it
touches. It is not an official repo of any of them, and it does not
re-implement them.

## The tools

- **Emacs on macOS (the ns port)**. The build of GNU Emacs that runs as a
  native Mac app. It lets you choose which Emacs modifier each Mac key
  sends: `ns-command-modifier` for Cmd, `ns-option-modifier` for Option.
  When Cmd is Super, Emacs binds the usual Mac shortcuts on it (`s-c`
  copy, `s-v` paste, `s-s` save, and so on). See [Emacs and macOS].
- **[windmove]**. Ships with Emacs. Its commands select the window to the
  left, right, top or bottom of the current one, or swap buffers with it.
  It binds no key under `C-x` by default.
- **[repeat-mode]**. Ships with Emacs. After a command that belongs to a
  "repeat map", you can press the last key alone to run it again, without
  the prefix.
- **Dictation tools**, such as [VoiceInk] and [Wispr Flow]. They turn
  speech into text and put it in the current app by sending a synthetic
  Cmd+V.

## What this tunes

- **Dictation pastes as yank.** A dictation tool's Cmd+V must reach Emacs
  as `s-v` (yank). With Cmd as Meta it arrives as `M-v` (scroll down) and
  the dictated text is lost. So Cmd is Super, and Option stays Meta. The
  package does not set this for you: see [Install](#install).
- **Cmd keys you can live with.** With Cmd as Super, Emacs's own `s-q`
  quits Emacs and `s-w` deletes the frame. Both were too easy to hit, so
  they are unbound. `s-Z` redoes, next to `s-z` undo. `M-s-<left>` and
  `M-s-<right>` go to the previous and next buffer.
- **windmove under `C-x w`, with repeat.** `C-x w <arrow>` selects the
  window in that direction, `C-x w S-<arrow>` swaps buffers with it. Then
  keep tapping arrows, with or without Shift, to go on: one prefix for
  the whole trip.
- **Text scale with repeat.** `C-c -` and `C-c =` make the text smaller
  and larger. Then keep tapping `-` or `=`.
- **repeat-mode is on.** The package turns it on when it loads, since the
  two points above need it.

## Tuning single packages

Trackpad scrolling, when the package loads:

- `pixel-scroll-precision-mode` is on: the trackpad scrolls by pixels,
  not by lines.
- `mouse-wheel-progressive-speed` is nil: the scroll speed does not grow
  with the swipe speed.
- `C-<wheel-up>` and `C-<wheel-down>` are unbound: a stray Control while
  scrolling no longer zooms the text.

## Requirements

- Emacs 29.1 or newer. It is meant for the macOS port (ns), but loads
  anywhere: the other keys and the scrolling work on every port.
- Nothing else. windmove, repeat-mode, mwheel and pixel-scroll ship with
  Emacs.

## Install

This is my own setup:

```elisp
(use-package bagatelle--osx-cmd-windmove
  :vc (:url "https://github.com/gmarceau/emacs-bagatelle--osx-cmd-windmove"
       :rev :newest)
  :demand t
  :custom
  (ns-command-modifier 'super)
  (mouse-wheel-scroll-amount '(1 ((shift) . 1)))
  (scroll-conservatively 101))
```

Loading the package sets everything up. There is no mode to turn on.

The three `:custom` lines are user options that the package leaves
alone. Keep the ones you want:

- `ns-command-modifier` to `super`: Cmd+key reaches Emacs as `s-<key>`.
  This is already the default in GNU Emacs's ns port. The line matters if
  your config or a starter kit made Cmd something else. Without
  use-package, the one line to copy is:

  ```elisp
  (setopt ns-command-modifier 'super)
  ```

- `mouse-wheel-scroll-amount`: an ordinary mouse wheel scrolls one line
  per notch, with Shift too. This value also drops Emacs's default
  Control+wheel zoom from the list.
- `scroll-conservatively` to 101: when point leaves the window, Emacs
  scrolls just enough to show it and does not recenter.

## Commands and keys

With Cmd as Super, Cmd+key is `s-<key>`. The bindings are Emacs's own
macOS defaults, except those marked "this package".

| Key | Command | Key | Command |
|---|---|---|---|
| `s-z` | undo | `s-Z` | undo-redo (this package) |
| `s-x` | kill-region | `s-c` | copy region (ns-copy-including-secondary) |
| `s-v` | yank | `s-a` | mark-whole-buffer |
| `s-s` | save-buffer | `s-S` | save as (panel) |
| `s-o` | open file (panel) | `s-f` / `s-F` | isearch forward / backward |
| `s-g` / `s-d` | isearch repeat forward / backward | `s-e` | isearch-yank-kill |
| `s-l` | goto-line | `s-j` | exchange-point-and-mark |
| `s-k` / `s-&` | kill-current-buffer | `s-^` | kill-some-buffers |
| `s-n` | make-frame | `s-m` | iconify-frame |
| `s-h` / `s-H` | hide Emacs / hide others | `` s-` `` / `s-~` | other-frame / previous frame |
| `s-'` | next-window-any-frame | `s-,` | customize |
| `s-0`, `s-=`, `s-+`, `s--` | text-scale-adjust | `s-t` | menu-set-font |
| `s-u` | revert-buffer | `s-p` | ns-print-buffer |
| `s-D` | dired | `s-L` | shell-command |
| `s-\|` | shell-command-on-region | `s-?` | info |
| `s-:` | ispell | `s-E` | edit-abbrevs |
| `s-M` | manual-entry | `s-C` | color panel |
| `s-y` | ns-paste-secondary | `C-s-SPC` | character palette |
| `s-q` / `s-w` | unbound (this package) | `M-s-<left>/<right>` | previous/next buffer (this package) |

Other keys from this package:

| Key | Command |
|---|---|
| `C-x w <arrow>` | windmove: select the window in that direction (arrows repeat) |
| `C-x w S-<arrow>` | windmove: swap buffers with the window in that direction (arrows repeat) |
| `C-c -` / `C-c =` | text-scale-decrease / text-scale-increase (`-` and `=` repeat) |
| `C-x <down>` | bury-buffer |
| `C-<wheel-up>` / `C-<wheel-down>` | unbound |

The windmove keys are in the map `gm/bagatelle-macos-windmove-map`. The
package copies them into the map under `C-x w` (Emacs's
`window-prefix-map`). Emacs 30 and 31 bind no arrow key directly under
`C-x w`, so nothing is shadowed. Emacs 31 does use arrows one level down,
after a letter (`C-x w f <arrow>` flips the layout, `C-x w r <arrow>`
rotates it, `C-x w o <arrow>` rotates the windows); those keep working.
(Checked by listing `window-prefix-map` on Emacs 31.1, and in the Emacs 30
sources.)

`gm/bagatelle-macos-text-scale-repeat-map` repeats `text-scale-decrease`
and `text-scale-increase` wherever you bind them, not only on `C-c -` and
`C-c =`.

If your config replaces the whole `C-c` prefix with a map of your own
after this package loads, bind `-` and `=` in that map too.

## Left to your own config

- `ns-command-modifier`: it is your keyboard, so the package does not
  change modifiers. `ns-option-modifier` too, if you want Option to be
  something other than Meta.
- `mouse-wheel-scroll-amount`, `scroll-conservatively` and other scrolling
  options. [Install](#install) shows my values.

## Tests

Seven ERT tests. They run alone:

```sh
emacs -Q --batch -L . -l bagatelle--osx-cmd-windmove-test.el -f ert-run-tests-batch-and-exit
```

## License

GPL-3.0-or-later. See [LICENSE](LICENSE).

[Emacs and macOS]: https://www.gnu.org/software/emacs/manual/html_node/emacs/Mac-OS-_002f-GNUstep.html
[windmove]: https://www.gnu.org/software/emacs/manual/html_node/emacs/Window-Convenience.html
[repeat-mode]: https://www.gnu.org/software/emacs/manual/html_node/emacs/Repeating.html
[VoiceInk]: https://github.com/Beingpax/VoiceInk
[Wispr Flow]: https://wisprflow.ai
