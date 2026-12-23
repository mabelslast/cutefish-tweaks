# Desktop

## Genie minimize effect

Windows pour into their Dock icon when minimized, like macOS.

**Settings → Dock & Desktop → Minimize effect → Genie effect**

It takes effect straight away. The choice is saved as `MinimizeEffect` under
`[Dock]` in `~/.config/cutefish/shell.conf` (`0` is Scale).

Set it in Settings rather than by editing the file: Cutefish saves its own
copy of the settings when you log out and overwrites a hand edit.

## Where Cutefish keeps its settings

| File | What's in it |
|---|---|
| `~/.config/cutefish/shell.conf` | Dock, Launchpad, menu bar, notifications, screenshots |
| `~/.config/cutefish/compositor.conf` | Mouse and other input settings |
| `~/.config/cutefish/terminal.conf` | Terminal |

To look for settings that Settings doesn't show, search the program for their
names, for example:

```bash
strings "$(command -v cutefish-compositor)" | grep -E '^Dock/' | sort -u
```
