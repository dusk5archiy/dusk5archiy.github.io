#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PORT="${1:-8080}"

echo "==> Serving docs/ at http://localhost:$PORT"
echo "    Press Ctrl+C to stop."
python3 -m http.server "$PORT" --directory "$ROOT/docs"
