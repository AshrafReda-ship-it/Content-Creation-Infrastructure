#!/usr/bin/env bash
# قالب 1: من موضوع لورقة حلقة جاهزة
# الاستخدام: bash workflows/01-idea-and-script/run.sh "الموضوع"
set -euo pipefail

TOPIC="${1:?الاستخدام: bash workflows/01-idea-and-script/run.sh \"الموضوع\"}"
DIR="workflows/01-idea-and-script/out"
mkdir -p "$DIR"
OUT="$DIR/episode.md"
TODAY="$(date +%Y-%m-%d)"

cat > "$OUT" <<CONTENT
# ورقة حلقة — $TOPIC

- **التاريخ:** $TODAY
- **الموضوع الخام:** $TOPIC
- **الجمهور بالتحديد:** 
- **الوعد في سطر واحد:** 
- **المصدر / الدليل:** 
- **الهوك:** 

## السكريبت

\`\`\`
الهوك (0-3 ثواني):
...

المشكلة (3-10):
...

الحل (10-35):
1.
2.
3.

القفل (35-45):
...
\`\`\`

## الخطوة الجاية

1. املأ الخانات الفاضية فوق.
2. شغّل \`Scripts/prompts/01-idea.md\` أو \`02-script-short.md\`.
3. لما السكريبت يخلص: \`bash workflows/02-voice-and-captions/run.sh $OUT\`
CONTENT

echo "تم: $OUT"
echo "الخطوة الجاية: املأ الورقة، وبعدين شغّل قالب الصوت والترجمة."
