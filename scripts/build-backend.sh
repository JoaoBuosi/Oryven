#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
PYTHON="$ROOT/.venv/bin/python"
if [ ! -x "$PYTHON" ]; then PYTHON="python3"; fi
"$PYTHON" -m pip install pyinstaller
rm -rf "$ROOT/backend-dist"
"$PYTHON" -m PyInstaller --noconfirm --clean --onefile   --name oryven-backend   --paths "$ROOT/backend"   "$ROOT/scripts/backend_entry.py"   --collect-submodules oryven   --distpath "$ROOT/backend-dist"   --workpath "$ROOT/build/pyinstaller"   --specpath "$ROOT/build"
test -x "$ROOT/backend-dist/oryven-backend"
echo "Backend criado em $ROOT/backend-dist/oryven-backend"
