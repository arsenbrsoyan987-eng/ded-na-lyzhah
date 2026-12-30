#!/bin/sh
# Публикация сайта на Vercel: https://ded-na-lyzhah.vercel.app
# Vercel CLI не работает с путём, содержащим кириллицу, поэтому деплоится копия в /tmp.
set -e
SRC="$(cd "$(dirname "$0")/.." && pwd)"
TMP=/tmp/ded-site
rm -rf "$TMP" && mkdir -p "$TMP"
cp "$SRC/index.html" "$SRC/styles.css" "$SRC/script.js" "$TMP/"
cp -R "$SRC/img" "$TMP/"
cd "$TMP"
npx --yes vercel deploy --prod --yes --project ded-na-lyzhah
