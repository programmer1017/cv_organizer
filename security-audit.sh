#!/usr/bin/env bash
set -euo pipefail

echo "=== Firewall ==="
if command -v ufw >/dev/null 2>&1; then
  ufw status verbose
else
  echo "UFW is not installed"
fi

echo
echo "=== Listening network ports ==="
ss -lntup

echo
echo "=== Failed SSH logins (latest) ==="
if [[ -r /var/log/auth.log ]]; then
  grep -i "failed password" /var/log/auth.log | tail -n 20 || true
else
  echo "/var/log/auth.log is unavailable"
fi

echo
echo "=== Package updates ==="
if command -v apt >/dev/null 2>&1; then
  apt-get -s upgrade | sed -n '1,40p'
fi
