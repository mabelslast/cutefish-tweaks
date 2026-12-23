#!/usr/bin/env bash
# Builds cutefish-compositor with the menu bar auto-hide patch and makes
# Cutefish use it from the next login. Run from this folder: ./install.sh
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PATCH="$HERE/cutefish-compositor-menubar-autohide.patch"
SRC="${SRC:-$HOME/src/cutefish-compositor}"

echo "==> Installing build dependencies"
sudo apt update
sudo apt install -y git cmake pkg-config build-essential gettext \
    libegl-dev libgbm-dev libgles-dev libdrm-dev libinput-dev libseat-dev libudev-dev \
    libharfbuzz-dev libfreetype-dev libfontconfig-dev libicu-dev \
    libwayland-dev wayland-protocols libxkbcommon-dev libpam0g-dev \
    libpipewire-0.3-dev libspa-0.2-dev libsystemd-dev \
    libxcb1-dev libxcb-composite0-dev libxcb-xfixes0-dev libxcb-shape0-dev libxcb-sync-dev libxcb-render0-dev

echo "==> Getting the compositor source in $SRC"
if [ -d "$SRC/.git" ]; then
    git -C "$SRC" checkout -- .
    git -C "$SRC" pull --ff-only
else
    git clone https://github.com/cutefishos/cutefish-compositor "$SRC"
fi

echo "==> Applying the patch"
git -C "$SRC" apply "$PATCH"

echo "==> Building (this takes a while)"
cmake -S "$SRC" -B "$SRC/build" -DCMAKE_INSTALL_PREFIX=/usr -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF
make -C "$SRC/build" -j"$(nproc)" cutefish-compositor

echo "==> Installing the compositor to /usr/local/bin"
sudo install -m 755 "$SRC/build/cutefish-compositor" /usr/local/bin/cutefish-compositor

echo "==> Pointing /usr/bin/cutefish-compositor at the new build"
if ! dpkg-divert --list /usr/bin/cutefish-compositor | grep -q .; then
    sudo dpkg-divert --local --rename --add /usr/bin/cutefish-compositor
fi
sudo ln -sf /usr/local/bin/cutefish-compositor /usr/bin/cutefish-compositor

echo "==> Turning the menu bar auto-hide on"
"$HERE/menubar-autohide.sh" on

echo
echo "Done. Log out and back in to start the new compositor."
echo "If the desktop doesn't come back, see 'If the desktop doesn't start' in README.md."
