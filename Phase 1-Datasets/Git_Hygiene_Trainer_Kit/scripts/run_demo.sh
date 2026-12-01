#!/usr/bin/env bash
set -euo pipefail
LAB_DIR="${1:-git-section3-lab}"
cd "$LAB_DIR"
test -d .git && test -f README.md || { echo 'Initialize lab first with setup.sh' >&2; exit 1; }
if [ -e .gitignore ]; then echo '.gitignore already exists; use a fresh lab.' >&2; exit 1; fi
if [ -n "$(git status --porcelain)" ]; then echo 'Working tree must start clean.' >&2; exit 1; fi
printf '\nSTEP 1: Create ignore rules and temporary files\n'
cat > .gitignore <<'EOG'
.env
*.log
__pycache__/
EOG
touch .env app.log
mkdir -p __pycache__
touch __pycache__/cache.pyc
printf '\nSTEP 2: Check ignored files\n'
git status --short --ignored
printf '\nSTEP 3: Commit ignore rules\n'
git add .gitignore
git commit -m 'Add Git ignore rules'
git log --oneline -3
printf '\nSTEP 4: Commit deliberate mistake\n'
echo 'mistaken line' >> README.md
git add README.md
git commit -m 'Add mistaken README line'
git log --oneline -3
printf '\nSTEP 5: Revert the mistaken commit\n'
git revert --no-edit HEAD
git log --oneline -4
printf '\nSTEP 6: Verify the state\n'
git status
git log --oneline -5
printf '\nTEST RESULTS\n'
test "$(git log --format=%s -1)" = 'Revert "Add mistaken README line"'
! grep -q '^mistaken line$' README.md
test -z "$(git status --porcelain)"
test "$(git check-ignore .env)" = '.env'
test "$(git check-ignore app.log)" = 'app.log'
test "$(git check-ignore __pycache__/cache.pyc)" = '__pycache__/cache.pyc'
test "$(git log --format=%s)" != ''
echo 'PASS: Revert preserved commit history, restored README, ignored samples and left a clean tracked working tree.'
