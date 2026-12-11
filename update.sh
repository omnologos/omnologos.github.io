#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
git rev-parse --show-toplevel >/dev/null
find . -name .git -prune -o -name .DS_Store -type f -exec rm -f {} +
 git status --short
 git diff --check
 git add -A
 git diff --cached --check
 git diff --cached --stat
 if git diff --cached --quiet; then echo 'No changes'; exit 0; fi
 read -r -p 'Commit and push these changes? [y/N] ' answer
 [[ "$answer" == y || "$answer" == Y ]] || exit 0
 git commit -m "${1:-Update personal website}"
 git push
