#!/usr/bin/env fish
set WALLPAPER_DIR "/home/aurumboy/Fondos"
set NUEVO_FONDO (find "$WALLPAPER_DIR" -type f \( -name "*.jpg" -o -name "*.png" -o -name "*.jpeg" \) | shuf -n 1)

if test -n "$NUEFO_FONDO"; or test -n "$NUEVO_FONDO"
    awww img "$NUEVO_FONDO" --transition-type grow --transition-pos center --transition-fps 60 --transition-duration 1.5
end
