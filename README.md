# Cutefish Tweaks

My patches and settings for [Cutefish](https://github.com/cutefishos), so a fresh
install can be set up the same way again.

Tested on Cutefish 1.0 nightly (Debian 13, Wayland).

## Patches

| Patch | What it adds |
|---|---|
| [terminal-clipboard](patches/terminal-clipboard/) | Copy on Select and Right-Click Paste switches in Cutefish Terminal |

Each patch folder has its own README with the steps, plus `install.sh` and
`uninstall.sh`.

## Configs

| Config | What it does |
|---|---|
| [scrolling](configs/scrolling/) | Smaller scroll steps: Cutefish's hidden `scrollSpeed`, Zed, Helium and VMware settings |

## Layout

```
patches/<name>/   one folder per patch: the .patch file, README, install.sh, uninstall.sh
configs/<name>/   one folder per topic: README with the settings, plus any scripts
```
