#!/usr/bin/env bash
# Start a local HTTP server on localhost for testing
# Usage: ./run.sh [directory] [port]
#   directory: directory to serve (default: . ; e.g. dist)
#   port:      port to listen on (default: 8000)
set -euo pipefail

ROOT="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
cd "$ROOT"

TARGET="${1:-.}"
PORT="${2:-8000}"

echo "▶ Serving $TARGET at http://localhost:$PORT"
npx http-server "$TARGET" -a 127.0.0.1 -p "$PORT" -c-1