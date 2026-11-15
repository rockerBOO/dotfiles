# rgb-sleep

Fades your PC's RGB lighting out when the monitor turns off and brings it back
when the monitor turns on (or at sunrise). Built on the OpenRGB CLI and SDK;
Python standard library only.

## How it works

- `openrgb-server.service` runs `openrgb --server`, which detects the hardware
  once so later `openrgb` calls take ~0.04 s instead of ~9 s.
- `rgb-sleep.service` watches `/sys/class/drm/card1-DP-3/status` once a second.
- Monitor off: devices fade over 30 s (colors streamed over the OpenRGB SDK);
  devices with a `fade` table switch once to that firmware effect instead
  (the keyboard breathes). At 30 s the `sleep` scene is applied.
- Monitor back on, or sunrise in New York City: the `day` scene is applied.

## Scenes

`~/.config/rgb-sleep/scenes.toml` holds the `day` and `sleep` scenes. Device
names are exactly as printed by `openrgb -l`. Each device takes `mode`
(required), `color` (`"RRGGBB"`), `brightness`, `speed`, `zone`, and optionally
`fade = { mode = ..., color = ... }`. Use `direct` (or `custom` on the
keyboard) in `day` so fades are smooth. The file is re-read on every change, so
edits need no restart. Preview a scene with:

    rgb-sleep apply day

## Install

    ./install.sh

Installs the script to `~/.local/bin/rgb-sleep`, both user units, and
`scenes.example.toml` as the scenes file if none exists, then (re)starts the
services. No root needed.

One-time hardware setup: OpenRGB cannot detect how many LEDs are on the
motherboard's addressable headers, so tell it (the case lights stay dark
otherwise; OpenRGB remembers this in `~/.config/OpenRGB/Configuration.json`):

    openrgb -d 5 -z 2 -sz 30 -d 5 -z 3 -sz 30

## Logs

    journalctl --user -u rgb-sleep -f

## Options

    rgb-sleep --help

`--connector`, `--delay` (fade seconds, default 30), `--interval`, `--lat`,
`--lon`, `--scenes`, `--dry-run`.

## Uninstall

    systemctl --user disable --now rgb-sleep openrgb-server
    rm ~/.local/bin/rgb-sleep ~/.config/systemd/user/rgb-sleep.service \
       ~/.config/systemd/user/openrgb-server.service
    systemctl --user daemon-reload

## Tests

    python3 -m unittest -v test_rgb_sleep
