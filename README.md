# Caelestia Keybind Cheatsheet

A keybind overlay for [Caelestia](https://github.com/danth/caelestia) that styles
itself to match your wallpaper's color scheme.

## Features

- Reads colors from Caelestia's Material 3 scheme and applies them to the overlay.
- Lists the Hyprland keybinds, grouped by category.
- Installs with a single script.
- Follows Caelestia's color scheme when it changes.

## What it shows

- Apps: terminal, browser, editor, file explorer.
- Windows: close, fullscreen, pin, move, resize, float.
- Workspaces: switch, move windows, navigate.
- Media: play and pause, volume, brightness.
- Utilities: screenshots, screen recording, clipboard, emoji picker.
- System: lock, session menu, system monitor, panels.

Colors adapt to the current wallpaper's scheme.

## Installation

### Prerequisites

- [Caelestia](https://github.com/danth/caelestia), installed and configured.
- `rofi` (rofi-wayland recommended).
- `jq`.

On Arch Linux:

```bash
sudo pacman -S rofi jq
```

### Install

```bash
cd ~
git clone https://github.com/geo2x/caelestia-keybind-cheatsheet.git
cd caelestia-keybind-cheatsheet
chmod +x install.sh
./install.sh
```

The installer copies the files to `~/.config/caelestia/keybind-cheatsheet/`, adds
the keybind to `~/.config/caelestia/hypr-user.conf`, and reloads Hyprland.

## Usage

Press `Super + /` to show the cheatsheet. Press `Escape` or `Super + /` again to
dismiss it.

## Customization

### Colors

The overlay reads Caelestia's scheme from
`~/.local/state/caelestia/scheme.json`:

- Background: `base` / `surface`
- Text: `onSurface` / `text`
- Accents: `error` and `tertiary`
- Highlights: `yellow` / `peach`

To change the theme, edit `themes/caelestia.rasi` or the color loading in
`keybind-cheatsheet.sh`.

### Font

The default is DejaVu Serif Bold. Change it in `themes/caelestia.rasi`:

```rasi
font: "Your Preferred Font 11";
```

### Content

Edit the `generate_content()` function in `keybind-cheatsheet.sh` to change the
keybinds shown.

## File structure

```
caelestia-keybind-cheatsheet/
├── keybind-cheatsheet.sh       # main display script
├── install.sh                  # install script
├── uninstall.sh                # uninstall script
├── scripts/
│   └── parse-keybinds.sh       # keybind parser
└── themes/
    └── caelestia.rasi          # rofi theme template
```

## Uninstall

```bash
cd ~/caelestia-keybind-cheatsheet
chmod +x uninstall.sh
./uninstall.sh
```

This removes the installed files and the keybind from your config.

## Contributing

Bug reports, feature suggestions, pull requests, and custom themes are welcome.

## Credits

- [Caelestia](https://github.com/danth/caelestia) by danth, the dynamic theming system this integrates with.
- [Hyprland](https://hyprland.org), the compositor.

## License

MIT. Copyright (c) 2026 [geo2x](https://github.com/geo2x).
