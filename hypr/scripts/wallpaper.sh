#! /bin/bash

echo 0 > $HOME/.cache/current_wallpaper_index

if pgrep -x "swww-daemon" > /dev/null ; then
	echo "" > /dev/null
else
	echo "Starting hyprpaper"
	(swww-daemon &) > /dev/null
fi


sleep 1 > /dev/null

swww img "$HOME/.config/hypr/assets/wallpapers/wallpaper0.jpg" &
