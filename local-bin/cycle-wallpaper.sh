#!/usr/bin/env bash
WALL_DIR="$HOME/Pictures/wallpapers"
CACHE="$HOME/.cache/current-wallpaper"
mapfile -t WALLS < <(find "$WALL_DIR" -maxdepth 1 -type f \( -name "0*.jpg" -o -name "0*.png" \) | sort)
CURRENT=$(readlink -f "$CACHE" 2>/dev/null || true)
NEXT="${WALLS[0]}"
for i in "${!WALLS[@]}"; do
  if [[ "${WALLS[$i]}" == "$CURRENT" ]]; then
    NEXT="${WALLS[$(( (i + 1) % ${#WALLS[@]} ))]}"
    break
  fi
done
ln -sf "$NEXT" "$CACHE"
feh --bg-fill "$NEXT"
notify-send -u low "Wallpaper" "$(basename "$NEXT")"
