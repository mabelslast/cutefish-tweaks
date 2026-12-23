# Cutefish Tweaks

My patches and settings for [Cutefish](https://github.com/cutefishos), so a fresh
install can be set up the same way again.

Tested on Cutefish 1.0 nightly (Debian 13, Wayland).

## Patches

| Patch | What it adds |
|---|---|
| [terminal-clipboard](patches/terminal-clipboard/) | Copy on Select and Right-Click Paste switches in Cutefish Terminal |
| [menubar-autohide](patches/menubar-autohide/) | The menu bar hides while a window is maximized and comes back at the top edge, like the Dock's Smart hide |

Each patch folder has its own README with the steps, plus `install.sh` and
`uninstall.sh`.

## Configs

| Config | What it does |
|---|---|
| [desktop](configs/desktop/) | Genie minimize effect; where Cutefish keeps its settings |
| [scrolling](configs/scrolling/) | Smaller scroll steps: Cutefish's hidden `scrollSpeed`, Zed, Helium and VMware settings |
| [zsh](configs/zsh/) | zsh, Oh My Zsh, zsh-autosuggestions and nvm, with a setup script |
| [zed](configs/zed/) | Zed settings: hidden files in the file panel, scroll sensitivity, theme |
| [vmware](configs/vmware/) | Only for Cutefish in a VMware VM: VMware Tools, 3D acceleration, Zed without Vulkan |

## Docs

- [Feature requests](docs/feature-requests.md) – things Cutefish can't do yet, drafted as issues to post upstream

## New install checklist

1. [desktop](configs/desktop/): turn on the Genie effect
2. [zsh](configs/zsh/): `./setup.sh`, install nvm, log out and in
3. [zed](configs/zed/): copy `settings.json`
4. [terminal-clipboard](patches/terminal-clipboard/): `./install.sh`
5. [menubar-autohide](patches/menubar-autohide/): `./install.sh` (snapshot first in a VM)
6. [scrolling](configs/scrolling/): only if the wheel feels jumpy
7. [vmware](configs/vmware/): only inside a VM

## Layout

```
patches/<name>/   one folder per patch: the .patch file, README, install.sh, uninstall.sh
configs/<name>/   one folder per topic: README with the settings, plus any scripts
docs/             notes and drafts
```
