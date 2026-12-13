#!/usr/bin/env bash
# قالب 3: شورت كامل من project.json
# الاستخدام: bash workflows/03-full-short/run.sh project.json
#
# ملاحظة مهمة: لو الصوت اللي في المشروع صوت آلي (TTS) اتعمل بوضع التجربة،
# السكربت بيرفض يبني الفيديو، لأن الصوت الآلي مينفعش يتنشر على القناة.
# لو بتجرّب بس: ALLOW_TEST_VOICE=1 bash workflows/03-full-short/run.sh project.json
set -euo pipefail

PROJECT="${1:?الاستخدام: bash workflows/03-full-short/run.sh project.json}"
[ -f "$PROJECT" ] || { echo "مفيش ملف إعدادات: $PROJECT" >&2; exit 1; }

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
[ -f "$AUDIO" ] || { echo "مفيش صوت بالمسار ده: $AUDIO" >&2; exit 1; }

# حارس الصوت الآلي: علامة بيسيبها قالب الصوت في وضع التجربة
MARKER="$(dirname "$AUDIO")/TEST_VOICE.txt"
if [ -f "$MARKER" ] && [ "${ALLOW_TEST_VOICE:-0}" != "1" ]; then
  cat >&2 <<'MSG'
======================================================
مش هبني الفيديو ده.

الصوت اللي في المشروع صوت آلي (TTS) اتعمل بوضع التجربة،
والصوت الآلي مينفعش يتنشر على القناة.

الصح: سجّل الصوت الحقيقي، وبعدها:
    bash workflows/02-voice-and-captions/run.sh recording.m4a

ولو بتجرّب الشكل بس ومش هتنشر، قول كده صريح:
    ALLOW_TEST_VOICE=1 bash workflows/03-full-short/run.sh project.json
======================================================
MSG
  exit 1
fi

if [ -f "$MARKER" ]; then
  echo "تحذير: الفيديو ده بصوت آلي (تجربة). مينفعش يتنشر."
fi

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

OUTPUT="${OUTPUT:-out/short.mp4}"
SECONDS_PER_IMAGE="${SECONDS_PER_IMAGE:-4}"
FONT="${FONT:-assets/fonts/Cairo-Bold.ttf}"

echo "الصوت: $AUDIO"
echo "الصور: $IMAGES_DIR"
echo "الترجمة: $CAPTIONS"
echo "الناتج: $OUTPUT"

FONT_FILE="$FONT" bash Video_Automation/make_short.sh "$AUDIO" "$IMAGES_DIR" "$CAPTIONS" "$OUTPUT" "$SECONDS_PER_IMAGE"

echo
echo "خلص. الفيديو: $OUTPUT"
echo "راجعه بالعين قبل النشر، وبعدها انشره بنفسك من التطبيق أو من استوديو المنصة."
