# ora-engine

A modern, orange-themed i3wm rice setup for Linux.

## Features

- **Modern dark theme** with orange accents (#fe8019)
- **Gaps and transparency** with picom compositor
- **Rofi app launcher** with custom orange theme
- **Dunst notification daemon** with matching colors
- **i3status bar** with system information
- **Multi-language keyboard** support (US, RU, UA)
- **Wallpaper support** with feh

## Screenshots

*Sorry i dont have screenshots bc i forgot that and delete i3wm*

## Requirements

- i3-wm
- i3status
- dunst
- rofi
- picom
- feh
- alacritty or kitty
- JetBrainsMono Nerd Font
- Xorg

## Installation

1. Clone this repository:
```bash
git clone https://github.com/yourusername/ora-engine.git
cd ora-engine
```

2. Run the installer:
```bash
chmod +x install.sh
./install.sh
```

3. Log out and log back in with i3wm session, or run `startx`

## Key Bindings

| Keybinding | Action |
|-----------|--------|
| `Mod+Return` | Open terminal |
| `Mod+d` | App launcher (rofi) |
| `Mod+Shift+d` | Window switcher |
| `Mod+e` | File manager |
| `Mod+b` | Browser |
| `Mod+1-0` | Switch workspaces |
| `Mod+Shift+1-0` | Move window to workspace |
| `Mod+Shift+q` | Close window |
| `Mod+f` | Fullscreen toggle |
| `Mod+Shift+x` | Lock screen |
| `Mod+Print` | Screenshot (flameshot gui) |
| `Mod+Space` | Switch keyboard layout |

## Customization

All configuration files are located in the `configs/` directory:

- `configs/config` - i3wm main config
- `configs/i3status.conf` - Status bar config
- `configs/dunstrc` - Notification config
- `configs/theme.rasi` - Rofi theme
- `configs/picom.conf` - Compositor config

## License

MIT License - feel free to modify and distribute!

## Credits

Created by [yourusername]
