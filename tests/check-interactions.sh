#!/usr/bin/env bash
set -euo pipefail

FILE="$(cd "$(dirname "$0")" && pwd)/../index.html"

required_patterns=(
  'const KAKAO_CHANNEL_URL'
  'function handleCtaClick'
  'function toggleFaqItem'
  'data-role="kakao-cta"'
  'data-faq-question'
  'data-faq-answer'
  '채널 준비 중입니다'
)

for pattern in "${required_patterns[@]}"; do
  if ! grep -qF "$pattern" "$FILE"; then
    echo "FAIL: missing interaction pattern -> $pattern"
    exit 1
  fi
done

echo "PASS: interaction requirements satisfied"
