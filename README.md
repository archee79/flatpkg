# flatpkg

A lightweight, cross-distro Bash CLI wrapper & interactive TUI menu for **Flathub** and Linux system maintenance.

## Features
- **Interactive Fuzzy Search & Install (`fzf`):** Search Flathub apps by name or description and install with a single keystroke.
- **Cross-Distro Setup:** Automatically detects `apt`, `dnf`, `pacman`, `zypper`, `xbps`, or `apk` to install `flatpak` if missing, and prompts to configure the Flathub remote (`--user` or `--system`).
- **Full System Cleanup (`flatpkg clean`):** Prunes unused Flatpak runtimes, repairs local Flatpak repos, checks for orphaned `~/.var/app` user data, and cleans native distro package caches.
- **Desktop Menu Integration:** Includes an interactive `flatpkg menu` mode and `.desktop` launcher for XFCE Whisker Menu and other desktop environments.

## Installation

```bash
git clone https://github.com/archee79/flatpkg.git
git branch -M main
git push -u origin main
cd flatpkg
./install.sh
```

*(Optional)* Install `fzf` for interactive fuzzy selection menus:
```bash
sudo apt install fzf   # Debian / Ubuntu
sudo dnf install fzf   # Fedora
sudo pacman -S fzf     # Arch
```

## Usage

| Command | Alias | Description |
| :--- | :--- | :--- |
| `flatpkg menu` | `m` | Launch the interactive TUI menu |
| `flatpkg install <query>` | `i` | Search Flathub and install an app |
| `flatpkg remove [query]` | `r` | Uninstall an installed Flatpak app |
| `flatpkg search <query>` | `s` | Search Flathub packages |
| `flatpkg update` | `u` | Update all Flatpak apps & prune unused runtimes |
| `flatpkg clean` | `c` | Clean unused Flatpaks, orphan data & distro cache |
| `flatpkg list` | `l` | List all installed Flatpak applications |
| `flatpkg info <app_id>` | — | Show remote details for an app |
| `flatpkg remote` | — | Add/verify the Flathub remote repository |

## Uninstall

```bash
./uninstall.sh
```
