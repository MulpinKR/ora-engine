#!/bin/bash

# ora-engine - i3wm rice installer
# Orange-themed modern i3wm setup

set -e

echo "========================================"
echo "   ora-engine - i3wm Rice Installer"
echo "========================================"
echo ""

# Colors
ORANGE='\033[0;33m'
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

# Check if running as root
if [[ $EUID -eq 0 ]]; then
   echo -e "${RED}This script should not be run as root${NC}"
   exit 1
fi

# Detect distro
if [ -f /etc/os-release ]; then
    . /etc/os-release
    DISTRO=$ID
else
    echo -e "${RED}Cannot detect distribution${NC}"
    exit 1
fi

echo -e "${ORANGE}Detected distribution: $DISTRO${NC}"
echo ""

# Required packages
PACKAGES="i3-wm i3status dunst rofi picom feh alacritty kitty thunar pcmanfm firefox chromium flameshot brightnessctl pulseaudio pulseaudio-alsa pavucontrol xorg-server xorg-xinit"

# Distro-specific package names
case $DISTRO in
    arch|manjaro|endeavouros)
        INSTALL_CMD="sudo pacman -S --needed"
        FONT_PKG="ttf-jetbrains-mono-nerd"
        ;;
    ubuntu|debian|pop|mint)
        INSTALL_CMD="sudo apt install -y"
        FONT_PKG="fonts-jetbrains-mono-nerd"
        PACKAGES="i3-wm i3status dunst rofi picom feh alacritty thunar nautilus firefox chromium flameshot brightnessctl pulseaudio pavucontrol xorg"
        ;;
    fedora)
        INSTALL_CMD="sudo dnf install -y"
        FONT_PKG="jetbrains-mono-nerd-fonts"
        ;;
    *)
        echo -e "${RED}Unsupported distribution: $DISTRO${NC}"
        echo "Please install packages manually and re-run this script"
        exit 1
        ;;
esac

echo -e "${GREEN}Step 1: Installing required packages...${NC}"
echo "The following packages will be installed:"
echo "  $PACKAGES"
echo ""
read -p "Continue? (y/n) " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    exit 1
fi

$INSTALL_CMD $PACKAGES || echo -e "${ORANGE}Some packages may have failed to install${NC}"

# Install Nerd Font
echo ""
echo -e "${GREEN}Step 2: Installing JetBrainsMono Nerd Font...${NC}"
$INSTALL_CMD $FONT_PKG 2>/dev/null || {
    echo "Font package not found in repos, downloading manually..."
    mkdir -p ~/.local/share/fonts
    cd /tmp
    wget -q https://github.com/ryanoasis/nerd-fonts/releases/download/v3.0.2/JetBrainsMono.zip
    unzip -q JetBrainsMono.zip -d ~/.local/share/fonts/JetBrainsMono
    fc-cache -fv
    rm JetBrainsMono.zip
}

# Backup existing configs
echo ""
echo -e "${GREEN}Step 3: Backing up existing configurations...${NC}"
BACKUP_DIR="$HOME/.config/ora-engine-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP_DIR"

for dir in i3 i3status dunst rofi picom; do
    if [ -d "$HOME/.config/$dir" ]; then
        cp -r "$HOME/.config/$dir" "$BACKUP_DIR/"
        echo "  Backed up $dir"
    fi
done

if [ -f "$HOME/.Xresources" ]; then
    cp "$HOME/.Xresources" "$BACKUP_DIR/"
    echo "  Backed up .Xresources"
fi

echo -e "${GREEN}Backup saved to: $BACKUP_DIR${NC}"

# Install configurations
echo ""
echo -e "${GREEN}Step 4: Installing ora-engine configurations...${NC}"

# Create config directories
mkdir -p "$HOME/.config/i3"
mkdir -p "$HOME/.config/i3status"
mkdir -p "$HOME/.config/dunst"
mkdir -p "$HOME/.config/rofi"
mkdir -p "$HOME/.config/rofi/shared"
mkdir -p "$HOME/.config/picom"

# Copy configs
cp configs/config "$HOME/.config/i3/config"
cp configs/i3status.conf "$HOME/.config/i3/i3status.conf"
cp configs/i3status-wrapper.sh "$HOME/.config/i3/i3status-wrapper.sh"
cp configs/i3lock_blur.sh "$HOME/.config/i3/i3lock_blur.sh"
cp configs/setkb.sh "$HOME/.config/i3/setkb.sh"
cp configs/switch-kb.sh "$HOME/.config/i3/switch-kb.sh"
cp configs/dunstrc "$HOME/.config/dunst/dunstrc"
cp configs/theme.rasi "$HOME/.config/rofi/theme.rasi"
cp configs/config.rasi "$HOME/.config/rofi/config.rasi"
cp configs/picom.conf "$HOME/.config/picom/picom.conf"
cp configs/.Xresources "$HOME/.Xresources"

# Copy additional rofi files if they exist
[ -f configs/clip.rasi ] && cp configs/clip.rasi "$HOME/.config/rofi/"
[ -f configs/confirm.rasi ] && cp configs/confirm.rasi "$HOME/.config/rofi/"
[ -f configs/music.rasi ] && cp configs/music.rasi "$HOME/.config/rofi/"
[ -f configs/powermenu.rasi ] && cp configs/powermenu.rasi "$HOME/.config/rofi/"
[ -f configs/record.rasi ] && cp configs/record.rasi "$HOME/.config/rofi/"
[ -f configs/screenshot.rasi ] && cp configs/screenshot.rasi "$HOME/.config/rofi/"

# Make scripts executable
chmod +x "$HOME/.config/i3/i3status-wrapper.sh"
chmod +x "$HOME/.config/i3/i3lock_blur.sh"
chmod +x "$HOME/.config/i3/setkb.sh"
chmod +x "$HOME/.config/i3/switch-kb.sh"

# Install wallpaper
echo ""
echo -e "${GREEN}Step 5: Installing wallpaper...${NC}"
mkdir -p "$HOME/Pictures"
if [ -f wallpapers/xauu0dlxool51.jpg ]; then
    cp wallpapers/xauu0dlxool51.jpg "$HOME/Pictures/"
    echo "  Wallpaper installed to ~/Pictures/"
else
    echo -e "${ORANGE}  No wallpaper found, using solid color${NC}"
fi

# Update xrdb
xrdb -merge "$HOME/.Xresources" 2>/dev/null || true

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}   ora-engine installation complete!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo "To start i3wm, you can:"
echo "  1. Log out and select i3 from your display manager"
echo "  2. Or run: startx"
echo ""
echo "Key bindings:"
echo "  Mod+Return    - Open terminal"
echo "  Mod+d         - App launcher (rofi)"
echo "  Mod+Shift+q   - Close window"
echo "  Mod+1-0       - Switch workspaces"
echo "  Mod+Shift+x   - Lock screen"
echo ""
echo -e "${ORANGE}Please reboot or restart X for all changes to take effect.${NC}"
echo ""
