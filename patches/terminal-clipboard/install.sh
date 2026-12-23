#!/usr/bin/env bash
# Builds Cutefish Terminal with the clipboard patch and makes Cutefish use it.
# Run from this repository's folder: ./install.sh
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PATCH="$HERE/cutefish-terminal-clipboard.patch"
SRC="${SRC:-$HOME/src/cutefish-terminal}"

echo "==> Installing build dependencies"
sudo apt update
sudo apt install -y git cmake pkg-config build-essential libpcre2-dev libxkbcommon-dev cutefish-ghostty-vt-dev

echo "==> Getting the terminal source in $SRC"
if [ -d "$SRC/.git" ]; then
    git -C "$SRC" checkout -- .
    git -C "$SRC" pull --ff-only
else
    git clone https://github.com/cutefishos/terminal "$SRC"
fi

echo "==> Applying the patch"
git -C "$SRC" apply "$PATCH"

echo "==> Building"
mkdir -p "$SRC/build"
cmake -S "$SRC" -B "$SRC/build" -DCMAKE_INSTALL_PREFIX=/usr/local -DBUILD_TESTING=OFF
make -C "$SRC/build" -j"$(nproc)"

echo "==> Installing to /usr/local"
sudo make -C "$SRC/build" install
# The duplicate launcher; Cutefish's own one is kept.
sudo rm -f /usr/local/share/applications/cutefish-terminal.desktop

echo "==> Pointing /usr/bin/cutefish-terminal at the new build"
if ! dpkg-divert --list /usr/bin/cutefish-terminal | grep -q .; then
    sudo dpkg-divert --local --rename --add /usr/bin/cutefish-terminal
fi
sudo ln -sf /usr/local/bin/cutefish-terminal /usr/bin/cutefish-terminal

echo
echo "Done. Close every terminal window (or run: pkill -x cutefish-termin),"
echo "open Terminal again, and turn on the two switches under Behaviour in its Settings."
