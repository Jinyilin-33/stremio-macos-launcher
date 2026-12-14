#!/bin/zsh
set -e
base=${0:A:h}
cd "${STREMIO_WEB_BUILD:-$base/stremio-web/build}"
label=local.stremio.web.0056f20
if ! launchctl list "$label" >/dev/null 2>&1; then
  if lsof -nP -iTCP:8080 -sTCP:LISTEN; then
    echo "端口 8080 已占用"
    exit 1
  fi
  cache="${TMPDIR%/}/$label"
  mkdir -p "$cache"
  cp -Rp . "$cache/"
  launchctl submit -l "$label" -- /usr/bin/python3 -m http.server 8080 --bind 127.0.0.1 --directory "$cache"
fi
bin=/Applications/StremioService.app/Contents/MacOS
if ! launchctl list local.stremio.runtime.021 >/dev/null 2>&1; then
  cp "$base/local.cjs" "$TMPDIR/stremio021.cjs"
  launchctl submit -l local.stremio.runtime.021 -- "$bin/stremio-runtime" -r "$TMPDIR/stremio021.cjs" "$bin/server.js"
fi
for i in {1..30}; do
  if curl -fsS http://127.0.0.1:11470/settings >/dev/null 2>&1 && curl -fsS http://127.0.0.1:8080/ 2>/dev/null | grep -qi stremio; then
    [[ "$1" == --quiet ]] || open http://127.0.0.1:8080/
    exit 0
  fi
  sleep 0.3
done
echo "启动失败"
exit 1
