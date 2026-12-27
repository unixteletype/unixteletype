set -eu
test -s "$1/index.html"
grep -Fq 'rel="canonical" href="https://www.unixteletype.xyz/"' "$1/index.html"
grep -Fxq 'Sitemap: https://www.unixteletype.xyz/sitemap.xml' "$1/robots.txt"
grep -Fq '<loc>https://www.unixteletype.xyz/</loc>' "$1/sitemap.xml"
