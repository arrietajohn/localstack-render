#!/bin/sh
set -e

LISTEN_PORT="${PORT:-10000}"
export GATEWAY_LISTEN="0.0.0.0:${LISTEN_PORT}"

if [ -n "${RENDER_EXTERNAL_HOSTNAME:-}" ]; then
  export LOCALSTACK_HOST="${RENDER_EXTERNAL_HOSTNAME}:443"
fi

exec /usr/local/bin/docker-entrypoint.sh "$@"
