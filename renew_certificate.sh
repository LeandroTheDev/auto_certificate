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

certbot renew \
  --manual \
  --preferred-challenges dns \
  --manual-auth-hook "$(pwd)/auth.sh" \
  --manual-cleanup-hook "$(pwd)/cleanup.sh"
