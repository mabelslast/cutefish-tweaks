#!/usr/bin/env bash
# Puts Cutefish's original terminal back and removes the patched build.
set -euo pipefail

if [ -L /usr/bin/cutefish-terminal ]; then
    sudo rm /usr/bin/cutefish-terminal
fi
if dpkg-divert --list /usr/bin/cutefish-terminal | grep -q .; then
    sudo dpkg-divert --local --rename --remove /usr/bin/cutefish-terminal
fi
sudo rm -f /usr/local/bin/cutefish-terminal
sudo rm -rf /usr/local/share/cutefish-terminal

echo "Done. Close every terminal window (or run: pkill -x cutefish-termin) and open Terminal again."
