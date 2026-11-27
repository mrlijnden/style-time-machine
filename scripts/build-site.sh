#!/usr/bin/env bash
# Builds the static gallery site into dist/ (gallery page + each skill's demo).
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
out="$root/dist"
rm -rf "$out"
mkdir -p "$out/examples"

{
  printf '<!doctype html>\n<html lang="en">\n<head>\n<meta charset="utf-8">\n'
  printf '<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">\n'
  printf '<style>body{margin:0}img{max-width:100%%}[hidden]{display:none!important}</style>\n'
  printf '</head>\n<body>\n'
  cat "$root/gallery/index.html"
  printf '\n</body>\n</html>\n'
} > "$out/index.html"

for dir in "$root"/skills/ui-style-*/; do
  slug="$(basename "$dir")"
  slug="${slug#ui-style-}"
  mkdir -p "$out/examples/$slug"
  cp "$dir/example.html" "$dir/tokens.css" "$dir/components.css" "$out/examples/$slug/"
  if [ -f "$dir/specimen.html" ]; then cp "$dir/specimen.html" "$out/examples/$slug/"; fi
done

echo "Built $out"
