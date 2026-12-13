#!/usr/bin/env bash
# images/ の原本（高解像度 PNG）から、README などで表示する軽量版を images/web/ に作る。
# 透過 PNG のまま、縮小して 256 色に減色する（見た目はほぼ変わらず、サイズは約 1/10〜1/30）。
#
# 使い方: tools/make-web-images.sh
#   images/logo.png            → images/web/logo.png            （幅 1280px）
#   images/nonchan-*.png ほか  → images/web/<同じ名前>.png        （幅 400px）
#
# 必要なもの: ffmpeg
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
src="$root/images"
dst="$src/web"
command -v ffmpeg >/dev/null || { echo "ffmpeg が必要です" >&2; exit 1; }
mkdir -p "$dst"

shrink() {  # shrink <入力> <出力> <幅>
  ffmpeg -loglevel error -y -i "$1" \
    -vf "scale=$3:-1:flags=lanczos,split[a][b];[a]palettegen=reserve_transparent=1:max_colors=256[p];[b][p]paletteuse=dither=sierra2_4a" \
    "$2"
}

shopt -s nullglob
for f in "$src"/*.png; do
  name="$(basename "$f")"
  case "$name" in
    logo.png) width=1280 ;;   # README の表示幅 640px の2倍（高精細ディスプレイ用）
    *)        width=400 ;;    # イラストは表示幅 150〜200px 程度
  esac
  shrink "$f" "$dst/$name" "$width"
  printf '%6s KB -> %5s KB  %s\n' "$(( $(stat -c %s "$f") / 1024 ))" "$(( $(stat -c %s "$dst/$name") / 1024 ))" "$name"
done
