#!/usr/bin/env bash
set -euo pipefail

FILE_PATH="${1:-index.html}"

if [[ ! -f "$FILE_PATH" ]]; then
  echo "[FAIL] File not found: $FILE_PATH"
  exit 1
fi

required_patterns=(
  'id="hero"'
  'id="program-overview"'
  'id="curriculum"'
  'id="operation"'
  'id="faq"'
  'id="final-cta"'
  '카카오로 도입 상담하기'
)

status=0

for pattern in "${required_patterns[@]}"; do
  if grep -qF -- "$pattern" "$FILE_PATH"; then
    echo "[PASS] Found pattern: $pattern"
  else
    echo "[FAIL] Missing pattern: $pattern"
    status=1
  fi
done

if [ $status -ne 0 ]; then
  echo "Structure test failed."
  exit 1
fi

echo "Structure test passed."
