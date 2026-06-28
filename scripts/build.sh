#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"

echo "==> Generating..."
python3 "$ROOT/scripts/generate.py"

echo "==> Building Jekyll site..."
GEM_PATH="$HOME/.local/share/gem/ruby/3.3.0:$(ruby -e 'puts Gem.path.join(":")')" \
  jekyll build --source "$ROOT/tmp" --config "$ROOT/tmp/_config.yml"

echo "==> Done. Site is in docs/"
