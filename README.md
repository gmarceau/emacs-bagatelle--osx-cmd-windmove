# emacs-bagatelle--osx-cmd-windmove

A *bagatelle* is a short, light piece of music, often a variation on
someone else's tune. This repo is one: my tuning of tools that already
exist, here Emacs's macOS port (the Cmd key), [windmove] and
[repeat-mode]. The part of the name after `--` says which tools it
touches. It is not an official repo of any of them, and it does not
re-implement them.

What it does, in short:

- Cmd works as Super: `s-Z` redoes, `s-q` and `s-w` no longer quit Emacs or
  close the frame, `M-s-<left>` / `M-s-<right>` go to the previous / next
  buffer.
- `C-x w <arrow>` moves to the window in that direction, `C-x w S-<arrow>`
  swaps buffers with it. Keep tapping arrows to go on.
- After a text-scale command, keep tapping `-` or `=` to scale further.
- Smooth trackpad scrolling, with no accidental zoom.

## Requirements

- Emacs 29.1 or newer. It is meant for the macOS port (ns), but loads
  anywhere: the other keys and the scrolling work on every port.
- Nothing else. windmove, repeat-mode, mwheel and pixel-scroll ship with
  Emacs.

## Install

```elisp
(use-package bagatelle-macos
  :vc (:url "https://github.com/gmarceau/emacs-bagatelle--osx-cmd-windmove"
       :rev :newest)
  :demand t
  :config
  (repeat-mode 1))
```

Loading the package sets everything up. There is no mode to turn on.
The arrows repeat only when `repeat-mode` is on, which is why the snippet
turns it on.

## Cmd as Super

The package does not change your modifier keys. To make Cmd+key reach Emacs
as `s-<key>`, add this line to your own config, or set it with
`M-x customize-option RET ns-command-modifier`:

```elisp
(setopt ns-command-modifier 'super)
```

Why: dictation tools such as VoiceInk and Wispr Flow paste with a synthetic
Cmd+V. It must reach Emacs as `s-v` (yank). With Cmd as Meta it arrives as
`M-v` (scroll down) and the dictated text is lost. Option stays Meta.

## Keys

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
| `s-q` / `s-w` | unbound (this package): quit Emacs and delete-frame were too easy to hit | `M-s-<left>/<right>` | previous/next buffer (this package) |

Other keys from this package:

| Key | Command |
|---|---|
| `C-x w <arrow>` | windmove: select the window in that direction (arrows repeat) |
| `C-x w S-<arrow>` | windmove: swap buffers with the window in that direction (arrows repeat) |
| `C-x <down>` | bury-buffer |
| `C-<wheel-up>` / `C-<wheel-down>` | unbound: a trackpad pinch or a stray Control no longer zooms the text |

The windmove keys are in the map `gm/bagatelle-macos-windmove-map`. The
package copies them into the map under `C-x w` (Emacs's
`window-prefix-map`). Emacs 30 and 31 bind no arrow key directly under
`C-x w`, so nothing is shadowed. Emacs 31 does use arrows one level down,
after a letter (`C-x w f <arrow>` flips the layout, `C-x w r <arrow>`
rotates it, `C-x w o <arrow>` rotates the windows); those keep working.
(Checked by listing `window-prefix-map` on Emacs 31.1, and in the Emacs 30
sources.)

### Text scale

`gm/bagatelle-macos-text-scale-repeat-map` repeats `text-scale-decrease` and
`text-scale-increase`. The package binds no key to them: bind the ones you
like, then keep tapping `-` or `=`. For example:

```elisp
(keymap-global-set "C-c -" #'text-scale-decrease)
(keymap-global-set "C-c =" #'text-scale-increase)
```

## Scrolling

On load the package turns on `pixel-scroll-precision-mode` (pixel-smooth
trackpad scrolling) and sets `mouse-wheel-progressive-speed` to nil (the
scroll speed does not grow with the swipe speed).

## Left to your own config

- `ns-command-modifier` (see above), and `ns-option-modifier` if you want
  Option to be something other than Meta.
- `repeat-mode`.
- Keys for `text-scale-decrease` / `text-scale-increase`.
- `mouse-wheel-scroll-amount`, `scroll-conservatively` and other scrolling
  options.

## Tests

```sh
emacs -Q --batch -L . -l bagatelle-macos-test.el -f ert-run-tests-batch-and-exit
```

## License

GPL-3.0-or-later. See [LICENSE](LICENSE).

[windmove]: https://www.gnu.org/software/emacs/manual/html_node/emacs/Window-Convenience.html
[repeat-mode]: https://www.gnu.org/software/emacs/manual/html_node/emacs/Repeating.html
