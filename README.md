# 🗡️ Caelestia Keybind Cheatsheet

A **Berserk-themed** keybind overlay for [Caelestia](https://github.com/danth/caelestia) - dynamically styled to match your wallpaper's color scheme.

![Brand of Sacrifice](assets/brand-of-sacrifice.txt)

## ✨ Features

- **🎨 Dynamic Color Integration** - Automatically reads and applies colors from Caelestia's Material 3 scheme
- **⚔️ Berserk Aesthetic** - Dark background, blood-red accents, dramatic worn feel with the Brand of Sacrifice
- **📋 Comprehensive Keybinds** - Shows all important Hyprland keybinds organized by category
- **🚀 Easy Installation** - One-command install script
- **🔄 Auto-Updates** - Follows Caelestia's color scheme changes automatically

## 📸 Preview

The cheatsheet displays:
- **Apps** - Terminal, Browser, Editor, File Explorer, etc.
- **Windows** - Close, Fullscreen, Pin, Move, Resize, Float
- **Workspaces** - Switch, Move windows, Navigate
- **Media** - Play/Pause, Volume, Brightness controls
- **Utilities** - Screenshots, Screen recording, Clipboard, Emoji picker
- **System** - Lock, Session menu, System monitor, Panels

All with **blood-red keybind highlights** and **golden category headers** that adapt to your current wallpaper's color scheme!

## 📦 Installation

### Prerequisites

- [Caelestia](https://github.com/danth/caelestia) installed and configured
- `rofi` (rofi-wayland recommended)
- `jq` (JSON processor)

On Arch Linux:
```bash
sudo pacman -S rofi jq
```

### Install

1. Clone this repository:
```bash
cd ~
git clone https://github.com/YOUR-USERNAME/caelestia-keybind-cheatsheet.git
```

2. Run the installation script:
```bash
cd caelestia-keybind-cheatsheet
chmod +x install.sh
./install.sh
```

3. That's it! The installer will:
   - Copy files to `~/.config/caelestia/keybind-cheatsheet/`
   - Add the keybind to `~/.config/caelestia/hypr-user.conf`
   - Reload your Hyprland configuration

## 🎮 Usage

Press **`Super + /`** (the **?** key) to show the cheatsheet.

Press **`Escape`** or **`Super + /`** again to dismiss it.

## 🎨 Customization

### Colors

The cheatsheet automatically uses colors from Caelestia's dynamic scheme (`~/.local/state/caelestia/scheme.json`):

- **Background**: `base` / `surface`
- **Text**: `onSurface` / `text`
- **Accents**: `error` (blood red) and `tertiary` (amber/gold)
- **Highlights**: `yellow` / `peach`

If you want to customize the theme, edit `themes/berserk.rasi` or the color loading in `keybind-cheatsheet.sh`.

### Font

Default font is **DejaVu Serif Bold** for that gothic Berserk feel. Change it in `themes/berserk.rasi`:

```rasi
font: "Your Preferred Font 11";
```

### Content

To modify the displayed keybinds, edit the `generate_content()` function in `keybind-cheatsheet.sh`.

## 🗂️ File Structure

```
caelestia-keybind-cheatsheet/
├── keybind-cheatsheet.sh       # Main display script
├── install.sh                  # Installation script
├── uninstall.sh                # Uninstallation script
├── README.md                   # This file
├── assets/
│   └── brand-of-sacrifice.txt  # ASCII Brand of Sacrifice
├── scripts/
│   └── parse-keybinds.sh       # Keybind parser (future use)
└── themes/
    └── berserk.rasi            # Rofi theme template
```

## 🔧 Uninstall

```bash
cd ~/caelestia-keybind-cheatsheet
chmod +x uninstall.sh
./uninstall.sh
```

This removes all installed files and the keybind from your config.

## 🤝 Contributing

Contributions are welcome! Feel free to:
- Report bugs
- Suggest features
- Submit pull requests
- Share your custom themes

## 📜 License

MIT License - feel free to use, modify, and distribute.

## 🙏 Credits

- **Caelestia** by [danth](https://github.com/danth) - The beautiful dynamic theming system this integrates with
- **Berserk** by Kentaro Miura - Inspiration for the aesthetic
- **Hyprland** - The compositor that makes this all possible

---

Made with ⚔️ for the Caelestia community
