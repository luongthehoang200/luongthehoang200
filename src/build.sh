#!/bin/bash
# Renders each block in cards.html to assets/<id>.png at 2x. Needs Google Chrome (macOS path).
set -euo pipefail
cd "$(dirname "$0")"
chrome="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
profile=$(mktemp -d); trap 'rm -rf "$profile"' EXIT
shot() {
  "$chrome" --headless=new --user-data-dir="$profile" --hide-scrollbars --force-device-scale-factor=2 \
    --default-background-color=00000000 --virtual-time-budget=8000 --window-size="$2" \
    --screenshot="$PWD/../assets/$1.png" "file://$PWD/cards.html#$1" 2>/dev/null
}
shot banner 1200,560
shot stats 1200,150
for id in ledgerline streamwarden fhub bearcharts gatekeeper llmprobe; do shot "$id" 415,262; done
shot link-portfolio 150,44
shot link-linkedin 140,44
shot link-bearcharts 200,44
shot link-u2dpn 180,44
