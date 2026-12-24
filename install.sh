
#!/usr/bin/env bash
set -e
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p ~/.config ~/.local/bin ~/Pictures/wallpapers ~/.cache
cp -r "$DIR/config/"* ~/.config/
cp -r "$DIR/local-bin/"* ~/.local/bin/
chmod +x ~/.local/bin/cycle-wallpaper.sh ~/.config/polybar/launch.sh
cp -r "$DIR/wallpapers/"* ~/Pictures/wallpapers/
ln -sf ~/Pictures/wallpapers/02-city-rainy-night.png ~/.cache/current-wallpaper

echo "Dotfiles restored! Run 'DISPLAY=:1 i3-msg restart' to apply."
