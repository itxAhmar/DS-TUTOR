#!/usr/bin/env bash
cd "$(dirname "$0")"
echo "Starting DS TUTOR locally (offline, no internet needed)..."
if command -v python3 >/dev/null 2>&1; then
  (sleep 1; xdg-open http://127.0.0.1:8765/index.html >/dev/null 2>&1 || open http://127.0.0.1:8765/index.html >/dev/null 2>&1) &
  python3 -m http.server 8765
else
  xdg-open index.html || open index.html
fi
