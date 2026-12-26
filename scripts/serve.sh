#!/usr/bin/env bash
# Serve site/ at http://localhost:8000. Pass a port to use a different one.
set -euo pipefail

port="${1:-8000}"
site="$(cd "$(dirname "${BASH_SOURCE[0]}")/../site" && pwd)"

echo "Serving http://localhost:$port (Ctrl+C to stop)"
exec docker run --rm \
  -p "127.0.0.1:$port:80" \
  -v "$site:/usr/share/nginx/html:ro" \
  nginx:alpine
