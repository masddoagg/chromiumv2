#!/usr/bin/env bash
set -e

echo "🚀 Starting Xvfb + Fluxbox + KasmVNC + Chromium..."

pkill -f Xvfb || true
pkill -f kasmvncserver || true

# Use faster 1024x576x16 display
Xvfb :1 -screen 0 1024x576x16 +extension RANDR &
sleep 1

fluxbox &

kasmvncserver --port 6901 --no-ssl --display :1 --depth 16 --geometry 1024x576 &
sleep 2

chromium-browser   --no-sandbox   --disable-dev-shm-usage   --disable-extensions   --disable-gpu-compositing   --window-size=1024,576   "about:blank" &

echo ""
echo "✅ KasmVNC is running on port 6901."
echo "👉 Open the forwarded port 6901 in Codespaces to access Chromium."
echo ""
sleep infinity
