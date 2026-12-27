set -eu
package="$1"
test -x "$package/bin/site"
domain="$2"
port="$3"
tmp=$(mktemp -d)
cp -R "$package/lib/site/." "$tmp/"
chmod -R u+w "$tmp"
HOSTNAME=127.0.0.1 PORT="$port" SITE_RUNTIME_DIR="$tmp" "$package/bin/site" >"$tmp/server.log" 2>&1 &
pid=$!
trap 'kill "$pid" 2>/dev/null || true; wait "$pid" 2>/dev/null || true' EXIT
base="http://127.0.0.1:$port"
for i in $(seq 1 80); do
  kill -0 "$pid" 2>/dev/null && curl -fsS "$base/api/health" >"$tmp/health" 2>/dev/null && break
  kill -0 "$pid" 2>/dev/null || { cat "$tmp/server.log"; exit 1; }
  sleep 0.25
done
grep -Fq '"status":"ok"' "$tmp/health"
grep -Fq "\"site\":\"$domain\"" "$tmp/health"
curl -fsS "$base/" >"$tmp/index"
grep -Fq "rel=\"canonical\" href=\"https://www.$domain\"" "$tmp/index" || grep -Fq "rel=\"canonical\" href=\"https://www.$domain/\"" "$tmp/index"
curl -fsS "$base/robots.txt" | grep -Fxq "Sitemap: https://www.$domain/sitemap.xml"
curl -fsS "$base/sitemap.xml" | grep -Fq "<loc>https://www.$domain/</loc>"
asset=$(grep -oE '/_next/static/[^" ]+\.js' "$tmp/index" | head -1)
test -n "$asset"
curl -fsS "$base$asset" -o /dev/null
test "$(curl -s -o /dev/null -w '%{http_code}' "$base/not-found-smoke")" = 404
