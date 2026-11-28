#!/usr/bin/env bash
# Compose a garment reference sheet from pre-cropped tiles. ffmpeg only, no Python deps.
set -euo pipefail

usage() {
  cat <<'EOF'
build_sheet.sh - compose a reference sheet with ffmpeg

  build_sheet.sh OUT.jpg WIDTHxHEIGHT BG_HEX TILE [TILE ...]

  TILE    path:x:y:w:h
          Image is scaled to COVER w x h, centre-cropped to exactly w x h,
          then placed with its top-left corner at (x, y) on the canvas.
  BG_HEX  canvas colour, no leading '#'  (EFEAE2 = warm neutral, recommended)

Example:
  build_sheet.sh details.jpg 2570x1660 EFEAE2 \
      collar.jpg:60:60:1200:900 \
      cuff.jpg:1310:60:1200:900
EOF
}

[ $# -lt 4 ] && { usage; exit 1; }
out=$1; size=$2; bg=$3; shift 3

inputs=(-f lavfi -i "color=c=0x${bg}:s=${size}")
filter=""; chain="[0:v]"; i=1
for tile in "$@"; do
  IFS=: read -r path x y w h <<<"$tile"
  [ -f "$path" ] || { echo "build_sheet.sh: missing tile '$path'" >&2; exit 1; }
  inputs+=(-i "$path")
  filter+="[${i}:v]scale=${w}:${h}:force_original_aspect_ratio=increase,crop=${w}:${h}[t${i}];"
  filter+="${chain}[t${i}]overlay=${x}:${y}[s${i}];"
  chain="[s${i}]"; i=$((i+1))
done
filter=${filter%;}

ffmpeg -y -loglevel error "${inputs[@]}" -filter_complex "$filter" \
  -map "[s$((i-1))]" -frames:v 1 -q:v 2 "$out"
echo "wrote $out ($size)"
