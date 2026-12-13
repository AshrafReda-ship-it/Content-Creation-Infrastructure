#!/usr/bin/env bash
# حرق ترجمة على فيديو موجود
# الاستخدام: bash Video_Automation/burn_subtitles.sh in.mp4 out/captions.srt out/final.mp4
set -euo pipefail

IN="${1:?الاستخدام: burn_subtitles.sh in.mp4 captions.srt out.mp4}"
SRT="${2:?ملف الترجمة مطلوب}"
OUT="${3:?مسار الفيديو الناتج مطلوب}"
FONT_FILE="${FONT_FILE:-assets/fonts/Cairo-Bold.ttf}"

[ -f "$IN" ] || { echo "مفيش فيديو: $IN" >&2; exit 1; }
[ -f "$SRT" ] || { echo "مفيش ترجمة: $SRT" >&2; exit 1; }
[ -f "$FONT_FILE" ] || { echo "مفيش خط عربي: $FONT_FILE" >&2; exit 1; }

mkdir -p "$(dirname "$OUT")"
FONTS_DIR="$(cd "$(dirname "$FONT_FILE")" && pwd)"
FONT_NAME="$(python3 Video_Automation/fontname.py "$FONT_FILE" 2>/dev/null || basename "${FONT_FILE%.*}")"

ffmpeg -y -i "$IN" \
  -vf "subtitles=${SRT}:fontsdir=${FONTS_DIR}:force_style='FontName=${FONT_NAME},FontSize=26,BorderStyle=1,Outline=2,Shadow=0,Alignment=2,MarginV=80'" \
  -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p -c:a copy "$OUT"

echo "تم: $OUT"
