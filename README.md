# Leaf OS website

The download page for **Leaf OS**, a whole operating system in one HTML file. It's a static site made for [Vercel](https://vercel.com).

## What's inside

| Path | What it is |
| --- | --- |
| `index.html` | The home page: features, screenshots, trailer, FAQ and downloads |
| `assets/style.css` | All the styles |
| `assets/img/` | Logo, icons and screenshots |
| `parts/leaf-os.part1`, `parts/leaf-os.part2` | Leaf OS split in two halves (GitHub's website only takes files under 25 MB) |
| `build.sh` | Vercel runs it to join the halves into `download/leaf-os.html` and put the site in `public/` |
| `404.html` | The "page not found" page |
| `vercel.json` | Vercel settings: clean URLs, `/play` and download headers |
| `robots.txt` | Lets search engines in, asks AI training crawlers to stay out |

## Links on the site

- `/download/leaf-os.html` downloads the file as `leaf-os-v5.12.html`.
- `/play` opens the same file in the browser, so Leaf OS runs straight from the website.

## Put it online

1. Create a GitHub repository and upload all these files, keeping the folders.
2. On [vercel.com](https://vercel.com), choose **Add New → Project** and import the repository.
3. Keep the default settings. `vercel.json` already tells Vercel to run `sh build.sh` and publish the `public` folder.
4. Press **Deploy**. Every time you push to GitHub, Vercel publishes the new version.

## Release a new Leaf OS version

1. Split the new build into two halves under 25 MB each and replace `parts/leaf-os.part1` and `parts/leaf-os.part2`.
   On Mac or Linux: `split -n 2 leaf-os-v5.13.html part && mv partaa parts/leaf-os.part1 && mv partab parts/leaf-os.part2`
2. Update the version number and size in `index.html`, and the file name in `vercel.json`.
3. Commit and push.

---

© 2026 the Leaf OS team. All rights reserved.
