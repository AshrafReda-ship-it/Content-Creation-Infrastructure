#!/usr/bin/env bash
# قطع الصمت والوقفات تلقائيًا باستخدام auto-editor (Unlicense)
# الاستخدام: bash Video_Automation/auto_cut.sh raw.mp4 out/cut.mp4
set -euo pipefail

IN="${1:?الاستخدام: auto_cut.sh raw.mp4 out/cut.mp4}"
OUT="${2:?الاستخدام: auto_cut.sh raw.mp4 out/cut.mp4}"

command -v auto-editor >/dev/null 2>&1 || {
  echo "محتاج تثبيت auto-editor: pip install auto-editor" >&2
  exit 1
}

mkdir -p "$(dirname "$OUT")"
# margin: نسيب هامش صغير حوالين الكلام عشان القطع ما يبقاش مفاجئ
auto-editor "$IN" --output "$OUT" --margin 0.2sec
echo "تم: $OUT"
