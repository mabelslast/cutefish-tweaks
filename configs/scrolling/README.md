# Smoother scrolling

Settings that make mouse-wheel scrolling move in smaller, less jumpy steps.
Parts 1–3 apply anywhere; part 4 is only for Cutefish running in a VMware VM.

## 1. Cutefish scroll speed (hidden setting)

Cutefish's compositor reads a `scrollSpeed` value that Settings doesn't show
yet. It lives in the `[Mouse]` section of `~/.config/cutefish/compositor.conf`.
`1` is normal; lower numbers mean shorter jumps per wheel step.

```bash
./set-scroll-speed.sh        # sets 0.3
./set-scroll-speed.sh 0.5    # or any value
```

Or by hand, under `[Mouse]`:

```ini
[Mouse]
naturalScroll=false
scrollSpeed=0.3
pointerAcceleration=0.6666666666666666
```

Scroll to test; if nothing changes, log out and back in. 0.2–0.5 is a good
range. The setting survives logging out.

On real hardware with a touchpad, scrolling is already smooth, so you may want
a higher value there, or none at all.

## 2. Zed

In Zed's settings (Ctrl+,), at the top level:

```json
"scroll_sensitivity": 0.5,
```

## 3. Helium (and other Chromium browsers)

Open `chrome://flags/#smooth-scrolling`, set **Smooth Scrolling** to
**Enabled**, and restart the browser. Pages then glide between wheel steps.

## 4. VMware only: USB mouse mode

VMware's default mouse sends whole wheel steps. Its USB mouse mode gives finer
scrolling. Shut the VM down, open its `.vmx` file on the host, and add:

```
mouse.vusb.enable = "TRUE"
mouse.vusb.useBasicMouse = "FALSE"
```

Start the VM again. To undo, delete the two lines.
