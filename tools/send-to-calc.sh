#!/usr/bin/env bash
# Send MA506 Practice Set 5 Key .tns to a connected TI-Nspire (Linux)
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TNS="$ROOT/notes/MA506_PracticeSet5_Key.tns"
SENDER_CANDIDATES=(
  "$ROOT/build/send_tns"
  "$ROOT/send_tns"
  "$(command -v nspire-send-tns || true)"
)
REMOTE="${REMOTE:-/MA506_PracticeSet5_Key.tns}"

if [[ ! -f "$TNS" ]]; then
  echo "Missing $TNS" >&2
  echo "Run: make notes   (requires luna)" >&2
  exit 1
fi

if ! lsusb | grep -qi '0451'; then
  echo "No Texas Instruments USB device found." >&2
  echo "Power ON the calculator, plug USB, leave it on Home/My Docs." >&2
  lsusb
  exit 2
fi

echo "Found TI USB device:"
lsusb | grep -i '0451'

SENDER=""
for c in "${SENDER_CANDIDATES[@]}"; do
  if [[ -n "$c" && -x "$c" ]]; then
    SENDER="$c"
    break
  fi
done

if [[ -n "$SENDER" ]]; then
  echo "Sending via libnspire ($SENDER)..."
  "$SENDER" "$TNS" "$REMOTE"
  echo "Check My Documents for MA506_PracticeSet5_Key.tns"
  exit 0
fi

if command -v tilp >/dev/null; then
  echo "Sending via tilp..."
  export CALC="${CALC:-nspire}"
  export CABLE="${CABLE:-Direct}"
  tilp --silent "$TNS" || tilp "$TNS"
  exit 0
fi

echo "No sender available. Build one with: make deps && make" >&2
exit 3
