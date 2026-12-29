#!/usr/bin/env bash
set -euo pipefail

DOMAIN="${1:-}"

if [[ -z "$DOMAIN" ]]; then
  echo "Usage: sudo $0 example.com" >&2
  exit 1
fi

if ! command -v certbot >/dev/null 2>&1; then
  echo "Certbot is not installed." >&2
  exit 1
fi

certbot --nginx -d "$DOMAIN" -d "www.${DOMAIN}" --redirect --agree-tos --non-interactive
