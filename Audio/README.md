# Audio — الصوت

كل حاجة هنا مجانية ومفتوحة المصدر: من النص لصوت، ومن صوت لنص، وتنظيف الصوت.

## الملفات

| الملف | بيعمل إيه | الأمر |
| --- | --- | --- |
| `tts_edge.py` | نص → صوت عربي طبيعي (مصري) | `python Audio/tts_edge.py script.txt out/voice.mp3` |
| `tts_piper.sh` | نص → صوت بدون إنترنت على جهازك | `bash Audio/tts_piper.sh script.txt out/voice.wav` |
| `transcribe.py` | صوت → نص + ملف ترجمة SRT | `python Audio/transcribe.py out/voice.mp3 out/captions` |
| `clean_voice.sh` | تنظيف التسجيل من الضوضاء وضبط المستوى | `bash Audio/clean_voice.sh raw.m4a out/clean.wav` |

## الأصوات العربية المتاحة

**edge-tts** (أحسن جودة، محتاج إنترنت وقت التوليد بس، ومجاني):

| الصوت | النوع |
| --- | --- |
| `ar-EG-SalmaNeural` | بنت، مصري |
| `ar-EG-ShakirNeural` | ولد، مصري |
| `ar-SA-ZariyahNeural` | بنت، سعودي |
| `ar-SA-HamedNeural` | ولد، سعودي |

تشوف القائمة الكاملة: `edge-tts --list-voices | grep ar-`

**Piper** (بيشتغل بدون إنترنت): الصوت العربي المتاح `ar_JO-kareem` (medium). نزّله من صفحة موديلات Piper وحطه في `Audio/models/`.

## اختيار حجم موديل التفريغ

| الحجم | الوقت على المعالج | الجودة في العربي |
| --- | --- | --- |
| `tiny` | أسرع حاجة | ضعيف جدًا، للتجربة بس |
| `small` | متوسط | مقبول، وده الافتراضي عندنا |
| `medium` | أبطأ | أحسن حاجة عمليًا للعربي |
| `large-v3` | أبطأ بكتير | الأفضل، ومحتاج جهاز قوي |

القاعدة: العربي محتاج `small` على الأقل. لو النص طلع غلط، جرّب `medium` قبل أي حاجة تانية.

## الترتيب الصح

1. اكتب السكريبت في ملف نصي، جملة في كل سطر.
2. ولّد الصوت (`tts_edge.py`).
3. لو هتسجّل بصوتك أنت: سجّل، وبعدين `clean_voice.sh`.
4. ولّد الترجمة من الصوت (`transcribe.py`) — الترجمة من الصوت المسموع أدق من الترجمة من النص المكتوب.
5. راجع الـ SRT بالعين قبل ما تحرقه على الفيديو.

## الأدوات والتراخيص

- edge-tts — GPL-3.0
- Piper — GPL-3.0
- faster-whisper — MIT
- FFmpeg — LGPL/GPL
- DeepFilterNet — MIT / Apache-2.0 (اختياري، لتنظيف أقوى)
