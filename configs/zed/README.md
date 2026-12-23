# Zed

My Zed settings: [`settings.json`](settings.json).

## Install

```bash
mkdir -p ~/.config/zed
cp ~/.config/zed/settings.json ~/.config/zed/settings.json.bak 2>/dev/null || true
cp settings.json ~/.config/zed/settings.json
```

Or open Zed's settings (Ctrl+,) and paste the parts you want.

## What the settings do

| Setting | Why |
|---|---|
| `project_panel.hide_hidden: false` | Shows dot files such as `.env.local` and `.gitignore` in the file panel |
| `project_panel.hide_gitignore: false` | Shows gitignored files (greyed out) instead of hiding them |
| `scroll_sensitivity: 0.5` | Half-size scroll steps, smoother with a mouse wheel |
| `vim_mode`, `base_keymap: VSCode` | Vim editing with VS Code shortcuts |
| `theme`, `icon_theme`, font sizes | Appearance |

`.git` never shows in the file panel; that's normal.

A Next.js project has `.env.local` and `.env.example`, not a plain `.env`.

## In a VM only: "Unsupported GPU" warning

Zed draws with Vulkan. VMware gives Linux guests OpenGL but no Vulkan, so Zed
falls back to software rendering (llvmpipe) and warns on every start. On real
hardware this isn't needed. See [`../vmware/`](../vmware/) for turning the
warning off.
