#!/usr/bin/env fish
# Installs rofi-wallpaper-kde files to their expected locations

set SCRIPT_DIR (dirname (realpath (status filename)))

set ROFI_DIR $HOME/.config/rofi
set SCRIPTS_DIR $HOME/.config/scripts

mkdir -p $ROFI_DIR $SCRIPTS_DIR

cp $SCRIPT_DIR/wallpaper.rasi $ROFI_DIR/wallpaper.rasi

# Only copy colors.rasi if one doesn't already exist
if not test -f $ROFI_DIR/colors.rasi
    cp $SCRIPT_DIR/colors.rasi $ROFI_DIR/colors.rasi
    echo "Installed colors.rasi — swap out tokens to match your theme"
else
    echo "Skipped colors.rasi — already exists"
end

cp $SCRIPT_DIR/wallpaper-switcher.fish $SCRIPTS_DIR/wallpaper-switcher.fish
chmod +x $SCRIPTS_DIR/wallpaper-switcher.fish

mkdir -p $HOME/.cache/wallpaper-thumbs

echo "Done. Run: ~/.config/scripts/wallpaper-switcher.fish"
