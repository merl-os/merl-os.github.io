#!/usr/bin/env bash
# Puts in static/img the pictures taken by scripts/shots.sh, with the size and the format of the site.
#
#   scripts/images.sh <folder>
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
for folder in "$1"/{en,es}-{light,dark}; do
  name="$(basename "${folder}")"
  mkdir -p "${ROOT}/static/img/${name%-*}"
  for picture in "${folder}"/*.png; do
    # Twice the width at which they are seen is enough for any screen.
    echo "${picture}" "${ROOT}/static/img/${name%-*}/$(basename "${picture}" .png)-${name#*-}.webp"
  done
done | xargs -P 8 -n 2 sh -c 'magick "$1" -resize "1920x>" -quality 84 -define webp:method=6 "$2"' _
# What is seen when somebody shares the address: the desktop over its own wallpaper, out of focus so that they are told apart.
for language in en es; do
  magick "${ROOT}/static/img/wallpaper.webp" -resize 1200x630^ -gravity center -extent 1200x630 -blur 0x14 \
    \( "${ROOT}/static/img/${language}/desktop-light.webp" -resize 1000x \( +clone -background black -shadow 45x14+0+8 \) +swap -background none -layers merge +repage \) \
    -gravity center -composite -strip -quality 88 "${ROOT}/static/img/${language}/card.jpg"
done
du -sh "${ROOT}/static/img"
