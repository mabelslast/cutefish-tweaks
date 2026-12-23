# Menu bar auto-hide over maximized windows

A patch for [cutefish-compositor](https://github.com/cutefishos/cutefish-compositor)
that makes the top menu bar behave like the Dock's **Smart hide**:

- While a window is maximized, the menu bar slides away and the window takes
  the full screen height.
- Move the pointer to the top edge of the screen and the bar slides back in,
  over the window.
- Move the pointer away and it hides again after a short delay (200 ms).
- With no maximized window, the bar stays as it always was.
- An open menu or panel from the bar keeps it shown.

It's off until `MenuBar/AutoHide` is set; `install.sh` turns it on.

Tested to compile against cutefish-compositor commit `c40fd8a`
(22 December 2026) and cutefish-toolkit at the same date.

## ⚠️ Before you start

The compositor runs the whole desktop: windows, Dock, menu bar and lock
screen. If the patched build doesn't start, you get no desktop until you put
the original back. So:

- **In a VM, take a snapshot first.** That's the easiest way back.
- Know how to reach a text console: **Ctrl+Alt+F3**. In VMware, press
  **Ctrl+Alt+Space**, let go of Space, then press **F3** while still holding
  Ctrl+Alt. See [If the desktop doesn't start](#if-the-desktop-doesnt-start).
- Update first (`sudo apt update && sudo apt upgrade`), so the compositor's data
  files from your Cutefish package match the source you build.

## How it works

The compositor already slides the menu bar away over fullscreen windows and
brings it back from a 5-pixel strip at the top edge. The Dock's Smart hide uses
the same code. The patch:

1. Lets the menu bar ("Panel") auto-hide when a window is maximized, not only
   fullscreen (`src/wm/dock_layout_manager.cpp`).
2. Gives the menu bar's 32 pixels to maximized windows while it's on
   (`src/wm/work_area.*`, `src/wm/window_manager.*`).
3. Reads `AutoHide` from the `[MenuBar]` section of
   `~/.config/cutefish/shell.conf`, the file the Dock settings live in, and
   follows changes to it straight away (`src/wm/dock_preferences.cpp`).

## Quick install

```bash
./install.sh
```

Then log out and back in. The build takes a while.

## Manual install

### 1. Build dependencies

```bash
sudo apt update && sudo apt upgrade
sudo apt install git cmake pkg-config build-essential gettext \
    libegl-dev libgbm-dev libgles-dev libdrm-dev libinput-dev libseat-dev libudev-dev \
    libharfbuzz-dev libfreetype-dev libfontconfig-dev libicu-dev \
    libwayland-dev wayland-protocols libxkbcommon-dev libpam0g-dev \
    libpipewire-0.3-dev libspa-0.2-dev libsystemd-dev \
    libxcb1-dev libxcb-composite0-dev libxcb-xfixes0-dev libxcb-shape0-dev libxcb-sync-dev libxcb-render0-dev
```

The Cutefish toolkit and framework headers come with the `cutefish-toolkit`
and `cutefish-framework` packages already installed.

### 2. Source and patch

```bash
git clone https://github.com/cutefishos/cutefish-compositor ~/src/cutefish-compositor
cd ~/src/cutefish-compositor
git apply /path/to/cutefish-tweaks/patches/menubar-autohide/cutefish-compositor-menubar-autohide.patch
git diff --stat   # should list 7 changed files under src/wm
```

### 3. Build

```bash
cmake -B build -DCMAKE_INSTALL_PREFIX=/usr -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF
make -C build -j$(nproc) cutefish-compositor
```

Only the compositor program is built and installed; its data files stay the
ones from your Cutefish package.

### 4. Install

```bash
sudo install -m 755 build/cutefish-compositor /usr/local/bin/cutefish-compositor
sudo dpkg-divert --local --rename --add /usr/bin/cutefish-compositor
sudo ln -s /usr/local/bin/cutefish-compositor /usr/bin/cutefish-compositor
```

`dpkg-divert` moves the original to `/usr/bin/cutefish-compositor.distrib`, and
apt updates install there instead of over your build.

### 5. Turn it on

```bash
./menubar-autohide.sh on
```

or add this to `~/.config/cutefish/shell.conf`:

```ini
[MenuBar]
AutoHide=true
```

Log out and back in to start the new compositor. After that, turning it on
or off with `./menubar-autohide.sh on|off` works straight away.

## Check it's running

```bash
ls -l /proc/$(pgrep -n cutefish-compos)/exe   # should end in /usr/local/bin/cutefish-compositor
```

Maximize a window: the menu bar slides up and the window grows to the top.
Touch the top edge: the bar slides back.

## If the desktop doesn't start

1. Go to a text console: **Ctrl+Alt+F3** (in VMware: Ctrl+Alt+Space, let go of
   Space, then F3 while still holding Ctrl+Alt).
2. Log in with your user name and password.
3. Put the original compositor back:
   ```bash
   cd ~/dev/configs/cutefish-tweaks/patches/menubar-autohide   # wherever the repo is
   ./uninstall.sh
   sudo reboot
   ```
   or, without the repo:
   ```bash
   sudo rm /usr/bin/cutefish-compositor
   sudo dpkg-divert --local --rename --remove /usr/bin/cutefish-compositor
   sudo reboot
   ```

In a VM, restoring the snapshot does the same.

## After a Cutefish update

Updates to the compositor package install to
`/usr/bin/cutefish-compositor.distrib` and leave your build alone. Your build
then gets older than the rest of Cutefish; to catch up, run `./install.sh`
again and log out and in.

If the patch no longer applies, upstream has changed the same code and the
patch needs updating.

## Uninstall

```bash
./uninstall.sh
```

Then log out and back in. `MenuBar/AutoHide` can stay in `shell.conf`; the
original compositor ignores it.

## Licence

cutefish-compositor is BSD-3-Clause by Reion Wong (see [LICENSE](LICENSE));
the patched files that follow Chromium's code keep Chromium's notice. This
patch is under the same terms.
