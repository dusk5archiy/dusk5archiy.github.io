#!/usr/bin/env bash
set -euo pipefail

echo "==> Installing system dependencies..."
sudo apt-get update -qq
sudo apt-get install -y jekyll ruby-jekyll-feed ruby-jekyll-seo-tag

echo "==> Checking Typst..."
if ! command -v typst &>/dev/null; then
  echo "    Typst not found. Installing via snap..."
  sudo snap install typst
else
  echo "    Typst already installed: $(typst --version 2>/dev/null || echo 'ok')"
fi

echo "==> Done. Run scripts/build.sh to build the site."
