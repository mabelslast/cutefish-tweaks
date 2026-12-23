# Running Cutefish in VMware

Only needed when Cutefish runs as a VMware Workstation guest. Tested with
VMware Workstation Pro 25H2.

## 1. VMware Tools

```bash
sudo apt install open-vm-tools open-vm-tools-desktop
sudo reboot
```

Gives automatic screen resizing, host/guest copy-paste and drag-and-drop.
Check with `systemctl status open-vm-tools`. If copy-paste still doesn't work,
allow it in **VM → Settings → Options → Guest Isolation**.

## 2. 3D acceleration

Cutefish's compositor needs it for its effects (blur, Genie, and so on).

1. Shut the VM down.
2. **VM → Settings → Display → Accelerate 3D graphics**.
3. Optional: **VM → Manage → Change Hardware Compatibility** to the newest
   version (hardware version 22 in 25H2). Take a snapshot first; this can't be
   undone.

Check:

```bash
sudo apt install mesa-utils
glxinfo -B | grep -i renderer   # should say SVGA3D, not llvmpipe
```

VMware gives Linux guests OpenGL only, no Vulkan.

## 3. Smoother scrolling

Add to the VM's `.vmx` file on the host, with the VM shut down:

```
mouse.vusb.enable = "TRUE"
mouse.vusb.useBasicMouse = "FALSE"
```

See [`../scrolling/`](../scrolling/) for the rest.

## 4. Zed without the "Unsupported GPU" warning

With no Vulkan, Zed uses software rendering. It works for normal editing; this
stops the warning on every start.

For the dock and Launchpad icon (Zed installed through Homebrew puts its
launcher in `~/.local/share/applications`):

```bash
f=~/.local/share/applications/dev.zed.Zed.desktop
[ -f "$f" ] || cp /usr/share/applications/dev.zed.Zed.desktop "$f"
cp "$f" "$f.bak"
sed -i 's|^Exec=|Exec=env ZED_ALLOW_EMULATED_GPU=1 |' "$f"
grep ^Exec "$f"
```

For the terminal, in `~/.zshrc` (or `~/.bashrc`):

```bash
export ZED_ALLOW_EMULATED_GPU=1
```

If a Zed update brings the warning back, run the `sed` line again.

For full speed, run Zed on the host and open the VM's files with Zed's remote
development over SSH.
