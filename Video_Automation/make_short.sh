#!/usr/bin/env bash
# صور + صوت + ترجمة -> شورت 1080x1920 بترجمة محروقة
# الاستخدام: bash Video_Automation/make_short.sh out/voice.mp3 images out/captions.srt out/short.mp4 [ثواني لكل صورة]
set -euo pipefail

AUDIO="${1:?الاستخدام: make_short.sh voice.mp3 مجلد_الصور captions.srt out.mp4 [ثواني_لكل_صورة]}"
IMAGES_DIR="${2:?مجلد الصور مطلوب}"
SRT="${3:?ملف الترجمة مطلوب}"
OUT="${4:?مسار الفيديو الناتج مطلوب}"
PER_IMAGE="${5:-4}"
FONT_FILE="${FONT_FILE:-assets/fonts/Cairo-Bold.ttf}"
MUSIC="${MUSIC:-}"
MUSIC_VOLUME="${MUSIC_VOLUME:-0.12}"

[ -f "$AUDIO" ] || { echo "مفيش صوت: $AUDIO" >&2; exit 1; }
[ -f "$SRT" ] || { echo "مفيش ترجمة: $SRT" >&2; exit 1; }
[ -d "$IMAGES_DIR" ] || { echo "مفيش مجلد صور: $IMAGES_DIR" >&2; exit 1; }
[ -f "$FONT_FILE" ] || { echo "مفيش خط عربي: $FONT_FILE (شوف assets/fonts/README.md)" >&2; exit 1; }

mkdir -p "$(dirname "$OUT")" out/tmp

# مدة الصوت بالثواني
DURATION=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$AUDIO")
COUNT=$(awk -v d="$DURATION" -v p="$PER_IMAGE" 'BEGIN { c = d / p; c = int(c) + (c > int(c) ? 1 : 0); print (c < 1 ? 1 : c) }')

# نجمع أسماء الصور
mapfile -t FILES < <(find "$IMAGES_DIR" -maxdepth 1 -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \) | sort)
[ "${#FILES[@]}" -gt 0 ] || { echo "مفيش صور في: $IMAGES_DIR" >&2; exit 1; }

# نعمل ملف concat بمدد متساوية، وبنلف على الصور لو الصوت أطول
LIST="out/tmp/concat.txt"
: > "$LIST"
for ((i = 0; i < COUNT; i++)); do
  img="${FILES[$((i % ${#FILES[@]}))]}"
  echo "file '$(cd "$(dirname "$img")" && pwd)/$(basename "$img")'" >> "$LIST"
  echo "duration $PER_IMAGE" >> "$LIST"
done
# آخر صورة لازم تتكرر مرة بدون duration في نهاية ملف concat
echo "file '$(cd "$(dirname "${FILES[0]}")" && pwd)/$(basename "${FILES[0]}")'" >> "$LIST"

FONTS_DIR="$(cd "$(dirname "$FONT_FILE")" && pwd)"
FONT_NAME="$(python3 Video_Automation/fontname.py "$FONT_FILE" 2>/dev/null || basename "${FONT_FILE%.*}")"

FILTER="scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,subtitles=${SRT}:fontsdir=${FONTS_DIR}:force_style='FontName=${FONT_NAME},FontSize=26,BorderStyle=1,Outline=2,Shadow=0,Alignment=2,MarginV=80'"

if [ -n "$MUSIC" ] && [ -f "$MUSIC" ]; then
  ffmpeg -y \
    -f concat -safe 0 -i "$LIST" \
    -i "$AUDIO" \
    -i "$MUSIC" \
    -filter_complex "[0:v]${FILTER}[v];[1:a]volume=1.0[a1];[2:a]volume=${MUSIC_VOLUME}[a2];[a1][a2]amix=inputs=2:duration=first[a]" \
    -map "[v]" -map "[a]" \
    -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p -r 30 \
    -c:a aac -b:a 192k -shortest "$OUT"
else
  ffmpeg -y \
    -f concat -safe 0 -i "$LIST" \
    -i "$AUDIO" \
    -vf "$FILTER" \
    -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p -r 30 \
    -c:a aac -b:a 192k -shortest "$OUT"
fi

echo "تم الفيديو: $OUT"
ffprobe -v error -show_entries format=duration:stream=width,height -of default=noprint_wrappers=1 "$OUT"
