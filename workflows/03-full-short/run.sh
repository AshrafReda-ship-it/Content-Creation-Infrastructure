#!/usr/bin/env bash
# قالب 3: شورت كامل من project.json
# الاستخدام: bash workflows/03-full-short/run.sh project.json
set -euo pipefail

PROJECT="${1:?الاستخدام: bash workflows/03-full-short/run.sh project.json}"
[ -f "$PROJECT" ] || { echo "مفيش ملف إعدادات: $PROJECT" >&2; exit 1; }

# نقرا الإعدادات بـ بايثون (مفيش احتياج لـ jq)
read_value() {
  python3 - "$PROJECT" "$1" <<'PY'
import json, sys
config = json.load(open(sys.argv[1], encoding="utf-8"))
value = config.get(sys.argv[2], "")
print(value)
PY
}

AUDIO="$(read_value audio)"
CAPTIONS="$(read_value captions)"
OUTPUT="$(read_value output)"
SECONDS_PER_IMAGE="$(read_value seconds_per_image)"
FONT="$(read_value font)"

[ -n "$AUDIO" ] || { echo "الملف مش فيه audio" >&2; exit 1; }
[ -n "$CAPTIONS" ] || { echo "الملف مش فيه captions" >&2; exit 1; }
OUTPUT="${OUTPUT:-out/short.mp4}"
SECONDS_PER_IMAGE="${SECONDS_PER_IMAGE:-4}"
FONT="${FONT:-assets/fonts/Cairo-Bold.ttf}"

# مجلد الصور: ناخد أب أول صورة، ولو مفيش صور نستخدم images/
IMAGES_DIR="images"
FIRST_IMAGE="$(python3 - "$PROJECT" <<'PY'
import json, sys, os
config = json.load(open(sys.argv[1], encoding="utf-8"))
images = config.get("images") or []
print(os.path.dirname(images[0]) if images else "")
PY
)"
[ -n "$FIRST_IMAGE" ] && IMAGES_DIR="$FIRST_IMAGE"

echo "الصوت: $AUDIO"
echo "الصور: $IMAGES_DIR"
echo "الترجمة: $CAPTIONS"
echo "الناتج: $OUTPUT"

FONT_FILE="$FONT" bash Video_Automation/make_short.sh "$AUDIO" "$IMAGES_DIR" "$CAPTIONS" "$OUTPUT" "$SECONDS_PER_IMAGE"

echo
echo "خلص. الفيديو: $OUTPUT"
echo "راجعه بالعين قبل النشر، وبعدها انشره بنفسك من التطبيق أو من استوديو المنصة."
