# Cutefish Terminal: Copy on Select and Right-Click Paste

A patch for [Cutefish Terminal](https://github.com/cutefishos/terminal) that adds two
switches to its Settings, under **Behaviour**:

- **Copy on Select** – text you select with the mouse goes to the clipboard, so
  Ctrl+V pastes it anywhere.
- **Right Click Copies and Pastes** – a right click copies the selection if there
  is one, otherwise it pastes. This is how Windows Terminal and PuTTY work. While
  it's on, right click no longer opens the menu; everything in it is still in the
  window's menu bar.

Both are off until you turn them on.

Tested on Cutefish 1.0 nightly (Debian 13, Wayland), terminal source at commit
`ac49a4d` (21 December 2026).

## Quick install

```bash
git clone https://github.com/mabelslast/cutefish-tweaks
cd cutefish-tweaks/patches/terminal-clipboard
./install.sh
```

Then close every terminal window (or run `pkill -x cutefish-termin`), open
Terminal again, and switch on the two options in its Settings.

The script does the manual steps below.

## Manual install

### 1. Install the build dependencies

```bash
sudo apt update && sudo apt upgrade
sudo apt install git cmake pkg-config build-essential libpcre2-dev libxkbcommon-dev cutefish-ghostty-vt-dev
```

There is no `cutefish-toolkit-dev` package: the headers come with the
`cutefish-toolkit` package that Cutefish already has installed.

### 2. Get the terminal source and apply the patch

```bash
git clone https://github.com/cutefishos/terminal ~/src/cutefish-terminal
cd ~/src/cutefish-terminal
git apply /path/to/cutefish-tweaks/patches/terminal-clipboard/cutefish-terminal-clipboard.patch
git diff --stat   # should list 6 changed files
```

### 3. Build and install to /usr/local

```bash
mkdir -p build && cd build
cmake -DCMAKE_INSTALL_PREFIX=/usr/local -DBUILD_TESTING=OFF ..
make -j$(nproc)
sudo make install
sudo rm -f /usr/local/share/applications/cutefish-terminal.desktop   # avoids a second Terminal icon
```

### 4. Make Cutefish start the new build

Cutefish starts `/usr/bin/cutefish-terminal` directly, so it would keep running
the original. Move the original aside with `dpkg-divert` (apt updates respect
this) and link the new build in its place:

```bash
sudo dpkg-divert --local --rename --add /usr/bin/cutefish-terminal
sudo ln -s /usr/local/bin/cutefish-terminal /usr/bin/cutefish-terminal
```

### 5. Restart the terminal and turn the options on

All terminal windows share one process, so close every one of them first:

```bash
pkill -x cutefish-termin
```

Open Terminal again and check it is the new build:

```bash
ls -l /proc/$(pgrep -n cutefish-termin)/exe   # should end in /usr/local/bin/cutefish-terminal
```

Open the terminal's Settings and switch on **Copy on Select** and
**Right Click Copies and Pastes**.

## After a Cutefish update

Updates to the terminal package install to `/usr/bin/cutefish-terminal.distrib`
and leave your build alone. To pick up the new version with the patch, run
`./install.sh` again, or by hand:

```bash
cd ~/src/cutefish-terminal
git stash && git pull && git stash pop
cd build && make -j$(nproc) && sudo make install
```

If the patch no longer applies, upstream has changed the same lines; the patch
will need updating.

## Uninstall

```bash
./uninstall.sh
```

or by hand:

```bash
sudo rm /usr/bin/cutefish-terminal
sudo dpkg-divert --local --rename --remove /usr/bin/cutefish-terminal
sudo rm -f /usr/local/bin/cutefish-terminal
sudo rm -rf /usr/local/share/cutefish-terminal
```

## Troubleshooting

- **The new switches don't show in Settings** – an old terminal process is still
  running. Close every terminal window or run `pkill -x cutefish-termin`, then
  check with the `ls -l /proc/...` command in step 5.
- **`Unable to locate package cutefish-toolkit-dev`** – leave it out; see step 1.
- **Build errors** – run `sudo apt update && sudo apt upgrade` first. The terminal
  source tracks the latest Cutefish toolkit, so an older installed toolkit can
  fail to compile.

## License

The terminal is MIT licensed by Reion Wong; this patch is under the same terms.
