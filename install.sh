#!/usr/bin/env bash
set -euo pipefail

BIN_DIR="$HOME/.local/bin"
APP_DIR="$HOME/.local/share/applications"

mkdir -p "$BIN_DIR" "$APP_DIR"

cp flatpkg "$BIN_DIR/flatpkg"
chmod +x "$BIN_DIR/flatpkg"

# Use xfce4-terminal with geometry if available, otherwise fall back to standard Terminal=true
if command -v xfce4-terminal &> /dev/null; then
    EXEC_LINE="xfce4-terminal --title=\"Flatpkg Manager\" --geometry=90x28 -e '$BIN_DIR/flatpkg menu'"
    TERM_FLAG="false"
else
    EXEC_LINE="$BIN_DIR/flatpkg menu"
    TERM_FLAG="true"
fi

cat > "$APP_DIR/flatpkg.desktop" <<DESKTOP
[Desktop Entry]
Version=1.0
Type=Application
Name=Flatpkg Manager
Comment=CLI Package Manager for Flathub & System Maintenance
Exec=$EXEC_LINE
Icon=system-software-install
Terminal=$TERM_FLAG
Categories=System;PackageManager;Settings;
Keywords=flatpak;flathub;packages;install;clean;
StartupNotify=false
DESKTOP

chmod +x "$APP_DIR/flatpkg.desktop"
command -v update-desktop-database &> /dev/null && update-desktop-database "$APP_DIR"

echo "==> Installed flatpkg to $BIN_DIR/flatpkg"
echo "==> Added desktop entry to $APP_DIR/flatpkg.desktop"
if [[ ":$PATH:" != *":$BIN_DIR:"* ]]; then
    echo "Note: Add 'export PATH=\"\$HOME/.local/bin:\$PATH\"' to your ~/.bashrc or ~/.zshrc."
fi
