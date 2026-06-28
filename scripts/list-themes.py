#!/usr/bin/env python3
"""
List available themes from src/themes/.
Usage: python3 scripts/list-themes.py
"""

import sys
from pathlib import Path

try:
    import yaml
    SRC = Path(__file__).resolve().parent.parent / "src"
    current = yaml.safe_load((SRC / "theme.yml").read_text())["theme"]
except Exception:
    current = None

themes_dir = Path(__file__).resolve().parent.parent / "src" / "themes"
themes = sorted(d.name for d in themes_dir.iterdir() if d.is_dir())

if not themes:
    print("No themes found in src/themes/.")
    sys.exit(0)

print("Available themes (src/themes/):\n")
for name in themes:
    marker = " ◀ current" if name == current else ""
    print(f"  {name}{marker}")

print(f"\n{len(themes)} theme(s). Set 'theme:' in src/theme.yml to switch.")
