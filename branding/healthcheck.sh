#!/bin/sh
set -eu

# ROOT_URL may include a subpath (for example https://example.com/forge/).
root=${FORGEJO__server__ROOT_URL:-}
authority_and_path=${root#*://}
case "$authority_and_path" in
  */*) path=/${authority_and_path#*/} ;;
  *) path= ;;
esac
path=${path%/}
port=${FORGEJO__server__HTTP_PORT:-3000}
exec curl --fail --silent --show-error --max-time 5 "http://127.0.0.1:${port}${path}/api/healthz" -o /dev/null
