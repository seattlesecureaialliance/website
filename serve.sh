#!/usr/bin/env bash
set -euo pipefail

export PORT="${PORT:-8787}"
export HOST="${HOST:-127.0.0.1}"
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

NODE_BIN="$(command -v node || true)"
if [ -z "$NODE_BIN" ]; then
  NODE_BIN="$(ls -1 "${HOME}/.nvm/versions/node/"*/bin/node 2>/dev/null | sort -V | tail -n 1 || true)"
fi

if [ -z "$NODE_BIN" ] || [ ! -x "$NODE_BIN" ]; then
  echo "Node.js binary not found in PATH or ~/.nvm/versions/node" >&2
  exit 1
fi

export PATH="$(dirname "$NODE_BIN"):$PATH"
cd "$DIR"
exec "$NODE_BIN" ./node_modules/.bin/wrangler dev --port "$PORT" --ip "$HOST" --show-interactive-dev-session=false
