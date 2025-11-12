#!/bin/sh
TOKEN_FILE="$PWD/duckdns_token.txt"
token="$(cat "$TOKEN_FILE")"

echo "CLEANUP DOMAIN: $CERTBOT_DOMAIN"
echo "REMOVING TXT: $CERTBOT_VALIDATION"
echo "TOKEN: $token"

curl "https://www.duckdns.org/update?domains=$CERTBOT_DOMAIN&token=$token&txt="