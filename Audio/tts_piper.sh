#!/usr/bin/env bash
# نص -> صوت بدون إنترنت باستخدام Piper (GPL-3.0)
# الاستخدام: bash Audio/tts_piper.sh script.txt out/voice.wav
set -euo pipefail

TEXT_FILE="${1:?الاستخدام: bash Audio/tts_piper.sh script.txt out/voice.wav}"
OUT="${2:?الاستخدام: bash Audio/tts_piper.sh script.txt out/voice.wav}"
MODEL="${PIPER_MODEL:-Audio/models/ar_JO-kareem-medium.onnx}"

if [ ! -f "$MODEL" ]; then
  echo "مفيش موديل صوت في: $MODEL" >&2
  echo "نزّل ar_JO-kareem-medium.onnx (وملف .onnx.json اللي جنبه) من صفحة موديلات Piper وحطهم في Audio/models/" >&2
  exit 1
fi

mkdir -p "$(dirname "$OUT")"
piper -m "$MODEL" -f "$OUT" < "$TEXT_FILE"
echo "تم الصوت: $OUT"
