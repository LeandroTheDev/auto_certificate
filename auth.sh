#!/bin/sh
token="$(cat "$PWD/duckdns_token.txt")"

echo "DOMAIN: $CERTBOT_DOMAIN"
echo "TXT: $CERTBOT_VALIDATION"
echo "TOKEN: $token"

curl "https://www.duckdns.org/update?domains=$CERTBOT_DOMAIN&token=$token&txt=$CERTBOT_VALIDATION"