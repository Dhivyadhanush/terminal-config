# Amethyst window-throw shortcuts

[Amethyst](https://github.com/ianyh/Amethyst) is a tiling window manager for
macOS. It keeps its settings in `NSUserDefaults`, so this folder holds the
authoritative copy of the shortcuts we care about, plus a script to apply them.

## Apply

```bash
./amethyst/apply.sh
```

The script quits and relaunches Amethyst so the new bindings take effect.
`install-macos.sh` runs it automatically when Amethyst is installed.

## Shortcuts

| Shortcut | Action |
|---|---|
| `Ctrl+Opt+↑` | Send focused window to the **external** display (above) |
| `Ctrl+Opt+↓` | Send focused window to the **built-in** display (below) |

These are global macOS hotkeys, so they work while a terminal or any other app
has focus. Native fullscreen windows (green traffic-light) cannot be moved
between displays by macOS.

## Why screen-1 = external

Amethyst sorts screens left-to-right by x position (`ScreenManager` is
`Comparable` by `origin.x`). With the external monitor at `x = -267` and the
built-in at `x = 0`, the external display is **screen-1** and the built-in is
**screen-2**.

## Changing a shortcut

Edit `apply.sh` and run it. Value format matches Amethyst's stored JSON string:

```json
{"carbonModifiers":6144,"carbonKeyCode":126}
```

- Carbon modifiers: `Cmd=256`, `Shift=512`, `Opt=2048`, `Ctrl=4096` (add them).
- Common key codes: `Up=126`, `Down=125`, `Left=123`, `Right=124`.
