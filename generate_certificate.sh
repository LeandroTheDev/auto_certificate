#!/bin/sh
if [ "$(id -u)" -ne 0 ]; then
    echo "Root is required to run this script."
    exit 1
fi

if command -v certbot >/dev/null 2>&1; then
    echo "certbot available!"
else
    echo "Missing certbot package."
    exit 1
fi

domain="$(cat "$PWD/domain.txt")"
email="$(cat "$PWD/email.txt")"

if [ -z "$domain" ]; then
  echo "ERROR: domain is empty"
  exit 1
fi

if [ -z "$email" ]; then
  echo "ERROR: email is empty"
  exit 1
fi

certbot certonly \
  --manual \
  --preferred-challenges dns \
  -d "$domain" \
  --email "$email" \
  --agree-tos \
  --manual-auth-hook "$(pwd)/auth.sh" \
  --manual-cleanup-hook "$(pwd)/cleanup.sh" \
  --non-interactive