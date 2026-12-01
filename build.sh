#!/bin/sh
# Vercel runs this before publishing: it copies the site into "public"
# and joins the two halves of Leaf OS back into one file
# (GitHub's website only accepts uploads under 25 MB, and Leaf OS is bigger).
set -e
rm -rf public
mkdir -p public/download
cp index.html 404.html robots.txt favicon-32.png public/
cp -r assets public/
cat parts/leaf-os.part1 parts/leaf-os.part2 > public/download/leaf-os.html
echo "Leaf OS joined: $(wc -c < public/download/leaf-os.html) bytes"
