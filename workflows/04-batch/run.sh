#!/usr/bin/env bash
# قالب 4: تشغيل مجموعة حلقات
# الاستخدام: bash workflows/04-batch/run.sh batch.txt
set -euo pipefail

LIST="${1:?الاستخدام: bash workflows/04-batch/run.sh batch.txt}"
[ -f "$LIST" ] || { echo "مفيش ملف قائمة: $LIST" >&2; exit 1; }

DONE=0
FAILED=0
FAILED_LIST=""

while IFS= read -r line; do
  project="$(echo "$line" | sed 's/[[:space:]]*$//')"
  [ -z "$project" ] && continue
  case "$project" in \#*) continue ;; esac

  echo "======================================"
  echo ">> $project"
  if bash workflows/03-full-short/run.sh "$project"; then
    DONE=$((DONE + 1))
  else
    FAILED=$((FAILED + 1))
    FAILED_LIST="$FAILED_LIST\n  - $project"
  fi
done < "$LIST"

echo "======================================"
echo "خلص: $DONE نجحت، $FAILED فشلت"
if [ "$FAILED" -gt 0 ]; then
  printf "الحلقات اللي فشلت:%b\n" "$FAILED_LIST"
  exit 1
fi
