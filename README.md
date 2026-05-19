# Material Hyprland Dotfiles

A modular and dynamic Hyprland rice powered by Material You theming using Matugen.

This setup features:

* Dynamic wallpaper-based theming
* Modular Hyprland configuration
* Themed Waybar, Rofi, SwayNC, Wlogout and Hyprlock
* Wallpaper picker with previews
* Hypridle auto-lock and suspend
* Fish shell + Kitty terminal
* GTK/Qt consistency
* Fully scriptable wallpaper/theme pipeline

---

# Preview

> Add screenshots inside the `screenshots/` folder and reference them here.

```md
![Desktop](screenshots/desktop.png)
![Rofi](screenshots/rofi.png)
![Lockscreen](screenshots/lockscreen.png)
```

---

# Features

* Dynamic Material You theming via Matugen
* Wallpaper-driven recoloring
* Modular Hyprland configuration
* Dynamic Rofi wallpaper previews
* Blur/transparency across the desktop
* Fully themed lockscreen/logout menu
* Idle suspend and auto-lock
* GTK + Qt consistency
* Pywal + Matugen hybrid theming

---

# Components

| Component        | Software        |
| ---------------- | --------------- |
| WM               | Hyprland        |
| Bar              | Waybar          |
| Launcher         | Rofi            |
| Notifications    | SwayNC          |
| Logout Menu      | Wlogout         |
| Lockscreen       | Hyprlock        |
| Idle Daemon      | Hypridle        |
| Terminal         | Kitty           |
| Shell            | Fish            |
| Theming          | Matugen + Pywal |
| Wallpaper Daemon | Swww            |

---

# Directory Structure

```bash
dotfiles
├── .config
│   ├── fish
│   ├── hypr
│   ├── kitty
│   ├── matugen
│   ├── rofi
│   ├── swaync
│   ├── waybar
│   └── wlogout
│
├── .local
│   └── bin
│       ├── walset
│       └── walset-backend
│
├── wallpapers
├── screenshots
├── install.sh
├── packages.txt
└── README.md
```

---

# Installation

## Clone Repository

```bash
git clone https://github.com/YOUR_USERNAME/YOUR_REPO.git ~/dotfiles
cd ~/dotfiles
```

---

## Run Installer

```bash
chmod +x install.sh
./install.sh
```

The installer will:

* Install required packages
* Setup yay
* Enable Flatpak + Flathub
* Backup existing configs
* Symlink dotfiles
* Install wallpapers
* Setup GTK icons/cursors

---

# Wallpapers

Wallpapers are stored in:

```bash
~/Pictures/Wallpapers
```

The included wallpaper switcher:

* previews wallpapers in Rofi
* dynamically recolors the system
* updates Waybar/Rofi/SwayNC/Wlogout/Hyprlock

---

# Keybinds

| Keybind        | Action            |
| -------------- | ----------------- |
| SUPER + Return | Open terminal     |
| SUPER + D      | App launcher      |
| SUPER + V      | Clipboard history |
| SUPER + Escape | Wlogout           |
| Print          | Screenshot        |

> Full keybinds are available in:

```bash
.config/hypr/modules/keybinds.conf
```

---

# Theming Pipeline

```text
Wallpaper
    ↓
walset
    ↓
Matugen + Pywal
    ↓
Generated colors
    ↓
Waybar / Rofi / SwayNC / Wlogout / Hyprlock
```

---

# Fonts

This setup uses:

```text
JetBrainsMono Nerd Font
```

---

# Dependencies

Primary packages are listed in:

```bash
packages.txt
```

---

# Credits

* Hyprland
* Matugen
* Pywal
* Adi1090x Rofi Themes
* Papirus Icons
* Bibata Cursor Theme

---

# License

This repository is licensed under the MIT License.
