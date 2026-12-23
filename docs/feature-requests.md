# Feature requests for Cutefish

Things Cutefish can't do yet, with no hidden setting for them. Drafts to post as
separate issues on the [cutefishos](https://github.com/cutefishos) GitHub. Search
the existing issues first; if one exists, add a 👍 and your version details.

Update the version numbers before posting (`apt list --installed | grep cutefish`).

---

## Dock: click a focused app's icon to minimize it

**Status:** not posted

Clicking the Dock icon of the app that's in focus should minimize its window,
and clicking again should restore it. This is how the taskbar works on Windows
and in many Linux docks. For apps with several windows, minimizing the window
in focus would be enough. This could be a Dock & Desktop setting, turned off by
default if you prefer.

**Environment:** Cutefish 1.0 nightly on Debian 13, cutefish-compositor
`1.0~git20261216073406.7ca4003`, Wayland.

---

## Menu bar: auto-hide when a window is maximized

**Status:** done as a patch in
[`patches/menubar-autohide`](../patches/menubar-autohide/); could be sent as a
pull request to
[cutefishos/cutefish-compositor](https://github.com/cutefishos/cutefish-compositor),
with a switch in Settings → Menu Bar added on top.

An option on the Menu Bar settings page to hide the top bar while a window is
maximized, and show it again when the pointer touches the top edge. This would
work like the Dock's Smart hide mode and give maximized windows the full screen
height.

**Environment:** Cutefish 1.0 nightly on Debian 13, cutefish-compositor
`1.0~git20261216073406.7ca4003`, Wayland.

---

## Mouse: scroll speed in Settings

**Status:** not posted

The compositor already reads `scrollSpeed` from the `[Mouse]` section of
`~/.config/cutefish/compositor.conf`, but Settings → Mouse has no control for
it. A slider next to Pointer speed would make it easy to find. In a VM, where
the wheel moves in coarse steps, a lower value makes scrolling much smoother.

**Environment:** Cutefish 1.0 nightly on Debian 13, cutefish-compositor
`1.0~git20261216073406.7ca4003`, Wayland.

---

## Terminal: copy on select and right-click paste

**Status:** done as a patch in
[`patches/terminal-clipboard`](../patches/terminal-clipboard/); could be sent as
a pull request to [cutefishos/terminal](https://github.com/cutefishos/terminal)
instead of an issue.
