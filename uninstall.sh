#!/usr/bin/env bash
set -euo pipefail

rm -f "$HOME/.local/bin/flatpkg"
rm -f "$HOME/.local/share/applications/flatpkg.desktop"
command -v update-desktop-database &> /dev/null && update-desktop-database "$HOME/.local/share/applications"

echo "==> Uninstalled flatpkg and removed desktop entry."
