#!/usr/bin/env bash
# Puts Cutefish's original compositor back. Takes effect at the next login.
# Works from a text console (Ctrl+Alt+F3) when the desktop won't start.
set -euo pipefail

if [ -L /usr/bin/cutefish-compositor ]; then
    sudo rm /usr/bin/cutefish-compositor
fi
if dpkg-divert --list /usr/bin/cutefish-compositor | grep -q .; then
    sudo dpkg-divert --local --rename --remove /usr/bin/cutefish-compositor
fi
sudo rm -f /usr/local/bin/cutefish-compositor

echo "Done. Log out and back in (or reboot) to use Cutefish's own compositor."
