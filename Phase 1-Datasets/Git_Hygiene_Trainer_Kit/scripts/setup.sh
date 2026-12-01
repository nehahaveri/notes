#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
KIT_DIR="$(dirname "$SCRIPT_DIR")"
LAB_DIR="${1:-git-section3-lab}"
if [ -e "$LAB_DIR" ]; then
  echo "ERROR: '$LAB_DIR' already exists. Choose another name or location." >&2
  exit 1
fi
command -v git >/dev/null || { echo 'Git is required.' >&2; exit 1; }
mkdir -p "$LAB_DIR"
cp "$KIT_DIR/starter/README.md" "$LAB_DIR/README.md"
cd "$LAB_DIR"
git init -q
git config user.name 'Git Demo Trainer'
git config user.email 'git-demo@example.invalid'
git add README.md
git commit -qm 'Add project README'
printf 'Ready: %s\n' "$(pwd)"
git status --short
git log --oneline -1
