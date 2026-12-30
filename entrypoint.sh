#!/bin/sh
# Original by ifeng - https://t.me/HiaiFeng
set -eu
echo "UUID: "
echo "${UUID}"
# echo "${UUID:-}" | grep -Eq '^[0-9a-fA-F]{8}(-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}$' || { echo "ERROR: set a valid UUID"; exit 1; }
# [ "$UUID" != "de04add9-5c68-8bab-950c-08cd5320df18" ] || { echo "ERROR: this UUID is public, create a new one"; exit 1; }
# for p in "$VMESS_WSPATH" "$VLESS_WSPATH" "$XHTTP_PATH"; do
#   echo "$p" | grep -Eq '^/[A-Za-z0-9_-]+$' || { echo "ERROR: invalid path: $p"; exit 1; }
# done

sed -i "s#__UUID__#$UUID#g;s#__VMESS_WSPATH__#$VMESS_WSPATH#g;s#__VLESS_WSPATH__#$VLESS_WSPATH#g;s#__XHTTP_PATH__#$XHTTP_PATH#g" /etc/xray/config.json
sed -i "s#__VMESS_WSPATH__#$VMESS_WSPATH#g;s#__VLESS_WSPATH__#$VLESS_WSPATH#g;s#__XHTTP_PATH__#$XHTTP_PATH#g" /etc/nginx/nginx.conf

xray run -test -c /etc/xray/config.json
nginx -t
exec "$@"
