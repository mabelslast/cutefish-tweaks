# zsh

zsh as the default shell, with Oh My Zsh, command suggestions from history
(zsh-autosuggestions) and nvm for Node.

## Quick setup

```bash
./setup.sh
```

Then log out and back in. The script can be run again safely.

## By hand

### 1. zsh and Oh My Zsh

```bash
sudo apt install zsh
chsh -s "$(command -v zsh)"
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

The Oh My Zsh installer replaces `~/.zshrc` and keeps the old one as
`~/.zshrc.pre-oh-my-zsh`. Anything you had added there needs adding again.

### 2. zsh-autosuggestions

Shows a faded suggestion from your history as you type; → accepts it.

```bash
git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
```

In `~/.zshrc`:

```bash
plugins=(git zsh-autosuggestions)
```

Optional: zsh-syntax-highlighting colours commands green or red before you
press Enter. Clone it the same way from
`https://github.com/zsh-users/zsh-syntax-highlighting` and add it **last** in
`plugins=(...)`.

### 3. nvm (Node)

nvm is installed in `~/.config/nvm`. Install it from
[nvm's instructions](https://github.com/nvm-sh/nvm#installing-and-updating),
then make sure `~/.zshrc` loads it:

```bash
# nvm (Node)
export NVM_DIR="$HOME/.config/nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
```

Without these lines, `npm` and `node` work in bash but zsh says
`command not found`. Leave out bash's `bash_completion` line; zsh doesn't
need it.

### 4. Reload

```bash
source ~/.zshrc
npm -v
```
