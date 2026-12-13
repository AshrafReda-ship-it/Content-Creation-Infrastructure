#!/usr/bin/env bash
# قالب 2: الصوت والكابشن
#
# المسار الطبيعي (اللي بيتنشر): عندك تسجيل صوتي جاهز
#   bash workflows/02-voice-and-captions/run.sh recording.m4a
#   بيعمل: تنظيف الصوت + ترجمة متزامنة
#
# للتجربة فقط (صوت آلي، مش للنشر): عندك ملف نص
#   bash workflows/02-voice-and-captions/run.sh script.txt --test-voice
#
# الصوت الآلي (TTS) بيستخدم بس عشان تجرب الشغل من غير ما تسجّل. أي فيديو بيتنشر
# لازم يكون بصوت حقيقي مسجّل.
set -euo pipefail

INPUT="${1:?الاستخدام: bash workflows/02-voice-and-captions/run.sh recording.m4a   أو   script.txt --test-voice}"
MODE="${2:-}"
OUT_DIR="${OUT_DIR:-out}"
VOICE="${VOICE:-ar-EG-SalmaNeural}"
MODEL="${WHISPER_MODEL:-small}"

[ -f "$INPUT" ] || { echo "مفيش ملف بالمسار ده: $INPUT" >&2; exit 1; }
mkdir -p "$OUT_DIR"

case "$INPUT" in
  *.m4a|*.mp3|*.wav|*.aac|*.ogg|*.opus|*.flac)
    echo "== المسار الطبيعي: تسجيل صوتي حقيقي =="
    echo "1/2 تنظيف الصوت"
    bash Audio/clean_voice.sh "$INPUT" "$OUT_DIR/voice.wav"
    echo "2/2 الترجمة"
    python3 Audio/transcribe.py "$OUT_DIR/voice.wav" "$OUT_DIR/captions" --model "$MODEL"
    rm -f "$OUT_DIR/TEST_VOICE.txt"
    echo
    echo "تم. الملفات:"
    echo "  $OUT_DIR/voice.wav"
    echo "  $OUT_DIR/captions.srt"
    echo "الخطوة الجاية: راجع الـ SRT، وبعدها bash workflows/03-full-short/run.sh project.json"
    ;;

  *)
    if [ "$MODE" != "--test-voice" ]; then
      cat >&2 <<'MSG'
الملف ده نص، مش تسجيل صوتي.

الصوت اللي بيتنشر لازم يكون صوت حقيقي مسجّل. الصوت الآلي (TTS) للتجربة بس.

لو بتجرّب النظام من غير ما تسجّل، أضف --test-voice:
    bash workflows/02-voice-and-captions/run.sh script.txt --test-voice

ولو عندك تسجيل جاهز، مرّره هو:
    bash workflows/02-voice-and-captions/run.sh recording.m4a
MSG
      exit 1
    fi

    echo "======================================================"
    echo "وضع التجربة: صوت آلي (TTS)"
    echo "الصوت ده للتجربة فقط، ومينفعش يتنشر على القناة."
    echo "======================================================"
    python3 Audio/tts_edge.py "$INPUT" "$OUT_DIR/voice.mp3" --voice "$VOICE"
    python3 Audio/transcribe.py "$OUT_DIR/voice.mp3" "$OUT_DIR/captions" --model "$MODEL"
    echo "TEST" > "$OUT_DIR/TEST_VOICE.txt"

    echo
    echo "تم (نسخة تجربة). الملفات:"
    echo "  $OUT_DIR/voice.mp3   ← صوت آلي، مش للنشر"
    echo "  $OUT_DIR/captions.srt"
    echo
    echo "قالب الفيديو هيرفض يبني النسخة دي للنشر إلا لو قلت له صريح إنها تجربة."
    ;;
esac
