#!/usr/bin/env bash
set -euo pipefail

FILE="$(cd "$(dirname "$0")" && pwd)/../index.html"

required_patterns=(
  '<html lang="ko">'
  'name="viewport"'
  'aria-expanded="false"'
  'role="status"'
  'id="final-cta"'
)

for pattern in "${required_patterns[@]}"; do
  if ! grep -qF -- "$pattern" "$FILE"; then
    echo "FAIL: missing accessibility pattern -> $pattern"
    exit 1
  fi
done

echo "PASS: accessibility requirements satisfied"
