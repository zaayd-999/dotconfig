#! /bin/bash

WALLPAPER_DIR="$HOME/.config/hypr/assets/wallpapers"
INDEX_FILE="$HOME/.cache/current_wallpaper_index"

if pgrep "swww-daemon" > /dev/null; then
	echo "" > /dev/null
else
	echo "Starting swww-daemon"
	(swww-daemon &) > /dev/null
fi

declare -a wallpapers

current_index=0

for file in $WALLPAPER_DIR/*
do
	if [ -f $file ]; then
		case $file in
		*.jpg | *.png | *.jpeg)
			wallpapers[$current_index]=$(basename $file)
			current_index=$(($current_index + 1))
		;;
		*)
			echo "Not the format" >> /dev/null
			;;
		esac
	fi
done	

total=${#wallpapers[@]}

current_wallpaper=$(cat "$INDEX_FILE")

current_wallpaper=$(( $(($current_wallpaper + 1 )) % $total ))

swww img "$HOME/.config/hypr/assets/wallpapers/${wallpapers[$current_wallpaper]}" \
	--transition-type fade

echo $current_wallpaper > $INDEX_FILE

