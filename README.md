# rofi-wallpaper-kde

Rofi-based wallpaper switcher for KDE Plasma. Shows a searchable list with thumbnail previews and applies the selection via `plasma-apply-wallpaperimage`.

![rofi wallpaper switcher]()

## Dependencies

| Package | Repo |
|---------|------|
| `rofi` (wayland fork) | AUR: `rofi-wayland` |
| `imagemagick` | official |
| `plasma-workspace` | official (provides `plasma-apply-wallpaperimage`) |

Font used in theme: `JetBrainsMono Nerd Font` — swap in `wallpaper.rasi` if needed.

## Install

```fish
git clone https://github.com/yourusername/rofi-wallpaper-kde
cd rofi-wallpaper-kde
./install.fish
```

The installer skips `colors.rasi` if you already have one — swap out the color tokens in `wallpaper.rasi` to match your own theme.

## Usage

```fish
~/.config/scripts/wallpaper-switcher.fish
```

Point the script's `WALLPAPER_DIR` at your wallpaper folder. Thumbnails are generated on first launch and cached at `~/.cache/wallpaper-thumbs/`.

Bind it to a key in KDE Settings → Shortcuts → Custom Shortcuts.

## How it works

1. Generates missing thumbnails in parallel (300×200, cached)
2. Opens rofi with filenames + thumbnail icons
3. Applies selection with `plasma-apply-wallpaperimage`
4. Updates `~/.config/rofi/current_wallpaper` symlink — used as the left panel background in the theme

## Theme

`wallpaper.rasi` imports `colors.rasi` for tokens. The left panel shows your current wallpaper; the right panel lists available wallpapers with previews.

To change thumbnail display size, edit `element-icon { size: 100px; }` in `wallpaper.rasi`.
