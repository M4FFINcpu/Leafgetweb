#!/bin/sh
# Vercel runs this before publishing. It builds the site in "public" and joins the
# two halves of Leaf OS back into one file (GitHub's website only takes files under 25 MB).
# It works whether the files were uploaded in their folders or all loose at the top.
set -e
rm -rf public
mkdir -p public/download public/assets/img

find_file() { # print the first match for a file name anywhere in the repository
  find . -path ./public -prune -o -path ./.git -prune -o -type f -name "$1" -print | head -n 1
}

for f in index.html 404.html robots.txt favicon-32.png; do
  p=$(find_file "$f"); [ -n "$p" ] && cp "$p" public/ || echo "warning: $f not found"
done

p=$(find_file style.css); if [ -n "$p" ]; then cp "$p" public/assets/style.css; else echo "error: style.css not found"; exit 1; fi

for f in logo.svg icon-192.png icon-512.png desktop.jpg og.jpg leaf-strike.jpg leaf-armor.jpg graph.jpg elements.jpg events.jpg timetable.jpg; do
  p=$(find_file "$f"); [ -n "$p" ] && cp "$p" public/assets/img/ || echo "warning: picture $f not found"
done

p1=$(find_file leaf-os.part1); p2=$(find_file leaf-os.part2)
if [ -z "$p1" ] || [ -z "$p2" ]; then echo "error: leaf-os.part1 and leaf-os.part2 must both be in the repository"; exit 1; fi
cat "$p1" "$p2" > public/download/leaf-os.html
echo "Leaf OS joined: $(wc -c < public/download/leaf-os.html) bytes"
