#!/usr/bin/env bash
# Copies the release covers from the old website (aarogdag.net) into the
# images/ folder and updates all pages to use them.
# Run it once, from this folder, in Terminal:   bash get-covers.sh
# Then upload the new images/ folder and the changed .html files to GitHub.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p images
while read -r slug url; do
  [ -z "${slug:-}" ] && continue
  out="images/$slug.jpg"
  if [ ! -s "$out" ]; then
    curl -fsSL "$url" -o "$out" || { rm -f "$out"; echo "FAILED $slug"; continue; }
  fi
  html_url=${url//&/&amp;}
  URL="$html_url" NEW="images/$slug.jpg" perl -pi -e 's/\Q$ENV{URL}\E/$ENV{NEW}/g' index.html
  for f in releases/*/index.html; do
    URL="$html_url" NEW="../../images/$slug.jpg" perl -pi -e 's/\Q$ENV{URL}\E/$ENV{NEW}/g' "$f"
  done
  echo "done   $slug"
done <<'LIST'
jeux-d-eau https://impro.usercontent.one/appid/oneComWsb/domain/aarogdag.net/media/aarogdag.net/onewebmedia/JEUXDEAU_Artwork_VINYL.jpg?etag=%2252f49-68d15379%22&sourceContentType=image%2Fjpeg&ignoreAspectRatio&resize=500%2B500&quality=85
spirit https://impro.usercontent.one/appid/oneComWsb/domain/aarogdag.net/media/aarogdag.net/onewebmedia/Artwork_VINYL.jpg?etag=%221d84d-67b25393%22&sourceContentType=image%2Fjpeg&ignoreAspectRatio&resize=500%2B500&quality=85
a-major https://impro.usercontent.one/appid/oneComWsb/domain/aarogdag.net/media/aarogdag.net/onewebmedia/DSCF1525.JPG?etag=%221eb7db-67345dc5%22&sourceContentType=image%2Fjpeg&ignoreAspectRatio&resize=500%2B500&quality=85
blomsten-pladsen https://impro.usercontent.one/appid/oneComWsb/domain/aarogdag.net/media/aarogdag.net/onewebmedia/Blomsten%3APladsen_Cover_Front.jpeg?etag=%22a7dc9-65f83f4e%22&sourceContentType=image%2Fjpeg&ignoreAspectRatio&resize=500%2B500&quality=85
fantasia-live https://impro.usercontent.one/appid/oneComWsb/domain/aarogdag.net/media/aarogdag.net/onewebmedia/DSCF1528.JPG?etag=%2217e22a-6734677b%22&sourceContentType=image%2Fjpeg&ignoreAspectRatio&resize=500%2B500&quality=85
sange-fra-i-dag https://impro.usercontent.one/appid/oneComWsb/domain/aarogdag.net/media/aarogdag.net/onewebmedia/telefonSFID.jpg?etag=%224e072-6375f029%22&sourceContentType=image%2Fjpeg&ignoreAspectRatio&resize=500%2B500&quality=85
organism https://impro.usercontent.one/appid/oneComWsb/domain/aarogdag.net/media/aarogdag.net/onewebmedia/CCC_finis_print%20kopi.jpg?etag=%221f6fa-6226132c%22&sourceContentType=image%2Fjpeg
flexidisc https://impro.usercontent.one/appid/oneComWsb/domain/aarogdag.net/media/aarogdag.net/onewebmedia/flexi.jpg?etag=%221144ce-62208f95%22&sourceContentType=image%2Fjpeg&ignoreAspectRatio&resize=500%2B500&extract=0%2B0%2B500%2B500&quality=85
fragment-94 https://impro.usercontent.one/appid/oneComWsb/domain/aarogdag.net/media/aarogdag.net/onewebmedia/vinyl.jpg?etag=%2249f4d2-617913d5%22&sourceContentType=image%2Fjpeg&ignoreAspectRatio&resize=500%2B500&extract=0%2B0%2B500%2B500&quality=85
tifold https://impro.usercontent.one/appid/oneComWsb/domain/aarogdag.net/media/aarogdag.net/onewebmedia/_DSC6126.jpg?etag=%222ee1f3-60e32126%22&sourceContentType=image%2Fjpeg&ignoreAspectRatio&resize=500%2B500&quality=85
12-instrumenter-til-henning https://impro.usercontent.one/appid/oneComWsb/domain/aarogdag.net/media/aarogdag.net/onewebmedia/12cover.jpg?etag=%226f5e8-5f3ce5e2%22&sourceContentType=image%2Fjpeg&ignoreAspectRatio&resize=500%2B500&quality=85
kredsbevaegelsen https://impro.usercontent.one/appid/oneComWsb/domain/aarogdag.net/media/aarogdag.net/onewebmedia/A_side.jpg?etag=%225dfd0a-5df1525e%22&sourceContentType=image%2Fjpeg&ignoreAspectRatio&resize=500%2B500&extract=0%2B0%2B500%2B500&quality=85
blunder https://impro.usercontent.one/appid/oneComWsb/domain/aarogdag.net/media/aarogdag.net/onewebmedia/_DSC6133.jpg?etag=%22302f8c-60e32109%22&sourceContentType=image%2Fjpeg&ignoreAspectRatio&resize=500%2B500&quality=85
at-synge-verden https://impro.usercontent.one/appid/oneComWsb/domain/aarogdag.net/media/aarogdag.net/onewebmedia/_DSC6136.jpg?etag=%222b05dc-60e320f2%22&sourceContentType=image%2Fjpeg&ignoreAspectRatio&resize=500%2B500&quality=85
son-ash https://impro.usercontent.one/appid/oneComWsb/domain/aarogdag.net/media/aarogdag.net/onewebmedia/_DSC6128.jpg?etag=%22306888-60e320db%22&sourceContentType=image%2Fjpeg&ignoreAspectRatio&resize=500%2B500&quality=85
LIST
