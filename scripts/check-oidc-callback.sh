#!/usr/bin/env bash
set -euo pipefail

HOST="${1:-}"
if [[ -z "$HOST" ]]; then
  echo "Használat: bash scripts/check-oidc-callback.sh <hostname>"
  exit 1
fi

CALLBACK_URL="https://${HOST}/login/callback"
echo "=== OIDC Callback Check: ${CALLBACK_URL} ==="
curl -sS -I -L --max-redirs 5 "$CALLBACK_URL" | sed -n '1,20p'
