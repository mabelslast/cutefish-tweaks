#!/usr/bin/env bash
# Sets up zsh with Oh My Zsh, zsh-autosuggestions and nvm.
# Safe to run again: each step is skipped if it's already done.
set -euo pipefail

ZSHRC="$HOME/.zshrc"
OMZ="$HOME/.oh-my-zsh"
CUSTOM="${ZSH_CUSTOM:-$OMZ/custom}"

echo "==> Installing zsh, git and curl"
sudo apt update
sudo apt install -y zsh git curl

if [ ! -d "$OMZ" ]; then
    echo "==> Installing Oh My Zsh (your current ~/.zshrc is kept as ~/.zshrc.pre-oh-my-zsh)"
    RUNZSH=no CHSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

if [ ! -d "$CUSTOM/plugins/zsh-autosuggestions" ]; then
    echo "==> Installing zsh-autosuggestions"
    git clone https://github.com/zsh-users/zsh-autosuggestions "$CUSTOM/plugins/zsh-autosuggestions"
fi

if ! grep -q 'zsh-autosuggestions' "$ZSHRC"; then
    echo "==> Turning on zsh-autosuggestions"
    sed -i 's/^plugins=(\(.*\))/plugins=(\1 zsh-autosuggestions)/' "$ZSHRC"
fi

if ! grep -q 'NVM_DIR' "$ZSHRC"; then
    echo "==> Loading nvm in zsh"
    cat >> "$ZSHRC" <<'EOF'

# nvm (Node)
export NVM_DIR="$HOME/.config/nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
EOF
fi

if [ "$(getent passwd "$USER" | cut -d: -f7)" != "$(command -v zsh)" ]; then
    echo "==> Making zsh your default shell"
    chsh -s "$(command -v zsh)"
fi

echo
echo "Done. Log out and back in to start using zsh."
[ -s "$HOME/.config/nvm/nvm.sh" ] || echo "nvm isn't installed yet: see README.md, then open a new terminal."
