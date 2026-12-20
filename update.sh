#!/bin/bash
# 웹 시험판 최신본을 가져와 커밋 · push (GitHub Pages가 1~2분 뒤 반영)
# 사용: bash update.sh "메모(선택)"
set -e
cd "$(dirname "$0")"
SRC="P:/Work/00.PSM_MD/02. 프로젝트 (Projects)/ProjectPSM/재조립 기획 (Rebuild)/재미시험_솔밭_v2/index.html"
cp "$SRC" solbat-v2/index.html
git add -A
if git diff --cached --quiet; then echo "바뀐 것 없음"; exit 0; fi
git commit -q -m "솔밭 v2 갱신 $(date +%m-%d_%H:%M) ${1:-}"
git push -q origin main
echo "올림: https://cheekygom.github.io/PSM_GameTEST/solbat-v2/"
