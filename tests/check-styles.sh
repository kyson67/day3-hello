#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
FILE="$SCRIPT_DIR/../index.html"

required_patterns=(
  ':root'
  '.container'
  '.hero'
  '.curriculum-table'
  '.faq-item'
  '.mobile-sticky-cta'
  '@media (max-width: 768px)'
)

for pattern in "${required_patterns[@]}"; do
  if ! grep -qF -- "$pattern" "$FILE"; then
    echo "FAIL: missing style pattern -> $pattern"
    exit 1
  fi
done

echo "PASS: style requirements satisfied"