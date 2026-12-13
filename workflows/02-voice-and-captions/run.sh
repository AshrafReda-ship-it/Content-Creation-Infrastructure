#!/usr/bin/env bash
# قالب 2: نص -> صوت + ترجمة
# الاستخدام: bash workflows/02-voice-and-captions/run.sh script.txt
set -euo pipefail

TXT="${1:?الاستخدام: bash workflows/02-voice-and-captions/run.sh script.txt}"
VOICE="${VOICE:-ar-EG-SalmaNeural}"
MODEL="${WHISPER_MODEL:-small}"
OUT_DIR="${OUT_DIR:-out}"

[ -f "$TXT" ] || { echo "مفيش ملف نصي: $TXT" >&2; exit 1; }
mkdir -p "$OUT_DIR"

echo "== 1/2 توليد الصوت =="
python3 Audio/tts_edge.py "$TXT" "$OUT_DIR/voice.mp3" --voice "$VOICE"

echo "== 2/2 توليد الترجمة =="
python3 Audio/transcribe.py "$OUT_DIR/voice.mp3" "$OUT_DIR/captions" --model "$MODEL"

echo
echo "تم. الملفات:"
echo "  $OUT_DIR/voice.mp3"
echo "  $OUT_DIR/captions.srt"
echo "الخطوة الجاية: راجع الـ SRT، وبعدها bash workflows/03-full-short/run.sh project.json"
