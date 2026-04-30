#!/usr/bin/env fish
# deps: rofi, plasma-apply-wallpaperimage (plasma-workspace), imagemagick

set -x LC_ALL en_US.UTF-8
set WALLPAPER_DIR $HOME/Pictures/wallpapers
set CURRENT_LINK $HOME/.config/rofi/current_wallpaper
set THUMB_DIR $HOME/.cache/wallpaper-thumbs

mkdir -p $THUMB_DIR

# Init symlink on first run so imagebox has something to show
if not test -L $CURRENT_LINK
    set first (find $WALLPAPER_DIR -maxdepth 1 -type f | grep -iE '\.(jpg|jpeg|png|webp)$' | sort | head -1)
    if test -n "$first"
        ln -sf $first $CURRENT_LINK
    end
end

# Generate missing thumbnails in parallel, then wait before opening rofi
for wallpaper in (find $WALLPAPER_DIR -maxdepth 1 -type f | grep -iE '\.(jpg|jpeg|png|webp)$' | sort)
    set name (basename $wallpaper)
    set thumb $THUMB_DIR/$name.thumb.png
    if not test -f $thumb
        convert "$wallpaper" -thumbnail 300x200^ -gravity center -extent 300x200 "$thumb" 2>/dev/null &
    end
end
wait

# Build rofi input with icon paths
set tmp (mktemp)
for wallpaper in (find $WALLPAPER_DIR -maxdepth 1 -type f | grep -iE '\.(jpg|jpeg|png|webp)$' | sort)
    set name (basename $wallpaper)
    set thumb $THUMB_DIR/$name.thumb.png
    printf "%s\0icon\x1f%s\n" $name $thumb >> $tmp
end

set choice (cat $tmp | rofi -dmenu -p "Wallpaper" -theme ~/.config/rofi/wallpaper.rasi -show-icons)
rm -f $tmp

if test -n "$choice"
    set full_path $WALLPAPER_DIR/$choice
    plasma-apply-wallpaperimage $full_path
    ln -sf $full_path $CURRENT_LINK
end
