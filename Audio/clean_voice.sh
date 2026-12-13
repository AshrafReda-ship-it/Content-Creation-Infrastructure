#!/usr/bin/env bash
# تنظيف تسجيل صوتي: قص الترددات الزايدة + تقليل ضوضاء + ضبط المستوى.
# الاستخدام: bash Audio/clean_voice.sh raw.m4a out/clean.wav
set -euo pipefail

IN="${1:?الاستخدام: bash Audio/clean_voice.sh raw.m4a out/clean.wav}"
OUT="${2:?الاستخدام: bash Audio/clean_voice.sh raw.m4a out/clean.wav}"

mkdir -p "$(dirname "$OUT")"

# highpass/lowpass: يشيل الدمدمة والهسهسة
# afftdn: يقلل ضوضاء الخلفية
# loudnorm: يوحد المستوى لمعيار النشر (-16 LUFS مناسب للسوشيال)
ffmpeg -y -i "$IN" \
  -af "highpass=f=85,lowpass=f=12000,afftdn=nf=-25,loudnorm=I=-16:TP=-1.5:LRA=11" \
  -ar 48000 -ac 1 "$OUT"

echo "تم التنظيف: $OUT"
echo "لو لسه فيه ضوضاء، جرّب DeepFilterNet (MIT/Apache-2.0) وهو أقوى:"
echo "  deepFilter --input-noisy-dir ./raw --output-dir ./out"
