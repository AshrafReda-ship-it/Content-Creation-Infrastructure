# كتالوج الأدوات

كل أداة هنا اتفحصت في ديسمبر 2026: المشروع شغّال، مش Archived، وآخر تحديث قريب. الأرقام (النجوم وآخر تحديث) للاسترشاد بس، بتتغير مع الوقت.

## Scripts — الأفكار والسكريبتات

| الأداة | الوظيفة | الترخيص | الحالة |
| --- | --- | --- | --- |
| [Ollama](https://github.com/ollama/ollama) | تشغيل موديلات نصية على جهازك: أفكار، عناوين، تحسين سكريبت | MIT | ١٩٠ ألف نجمة، تحديث يومي |
| [llama.cpp](https://github.com/ggml-org/llama.cpp) | نفس الفكرة على أجهزة ضعيفة بدون كارت رسومات قوي | MIT | نشط جدًا |
| قوالب برومبت جاهزة | في `Scripts/prompts` | — | بتاعتنا |

ملاحظة: لو الجهاز ضعيف، كتابة السكريبت بتحصل بالعقل والبحث مش بالموديل. القوالب في `Scripts/prompts` كفاية لوحدها.

## Audio — الصوت

| الأداة | الوظيفة | الترخيص | الحالة |
| --- | --- | --- | --- |
| [edge-tts](https://github.com/rany2/edge-tts) | تحويل النص لصوت عربي (مصري: `ar-EG-SalmaNeural`، `ar-EG-ShakirNeural`) بجودة عالية | GPL-3.0 | نشط، تحديث ديسمبر 2026 |
| [Piper](https://github.com/OHF-Voice/piper1-gpl) | TTS محلي بدون إنترنت، صوت عربي `ar_JO-kareem` | GPL-3.0 | نشط، تحديث ديسمبر 2026 |
| [openai/whisper](https://github.com/openai/whisper) | تفريغ الصوت لنص (يدعم العربية) | MIT | مستقر، آخر تحديث ٢٠٢٦ |
| [faster-whisper](https://github.com/SYSTRAN/faster-whisper) | نفس Whisper لكن أسرع ٤ مرات وأخف على الذاكرة | MIT | نشط |
| [whisper.cpp](https://github.com/ggml-org/whisper.cpp) | نسخة C++ تعمل على أجهزة ضعيفة جدًا | MIT | نشط، تحديث ديسمبر 2026 |
| [whisperX](https://github.com/m-bain/whisperX) | تفريغ + توقيت لكل كلمة + فصل المتحدثين | BSD-2 | نشط |
| [DeepFilterNet](https://github.com/Rikorose/DeepFilterNet) | تنظيف الصوت من ضوضاء الميكروفون والرنة | MIT / Apache-2.0 | نشط |
| [RNNoise](https://github.com/xiph/rnnoise) | إزالة ضوضاء خفيفة وسريعة جدًا | BSD-3 | مستقر (تحديثات قليلة، مش مهجور) |
| [python-audio-separator](https://github.com/nomadkaraoke/python-audio-separator) | فصل الكلام عن الموسيقى والخلفية | MIT | نشط |
| [FFmpeg](https://github.com/FFmpeg/FFmpeg) | تطبيع مستوى الصوت، قص، تحويل صيغ | LGPL / GPL | نشط، تحديث يومي |

## Visuals — الصور

| الأداة | الوظيفة | الترخيص | الحالة |
| --- | --- | --- | --- |
| [rembg](https://github.com/danielgatis/rembg) | إزالة خلفية الصور بضغطة أمر | MIT | نشط، تحديث ديسمبر 2026 |
| [backgroundremover](https://github.com/nadermx/backgroundremover) | إزالة الخلفية من صور وفيديو | MIT | نشط |
| [Pillow](https://github.com/python-pillow/Pillow) | قص، تحجيم، كتابة نص عربي على الصور، تجهيز الغلاف | MIT-CMU | نشط |
| [OpenCV](https://github.com/opencv/opencv) | معالجة صور وفيديو، كشف الوجوه والحدود | Apache-2.0 | نشط |
| [python-arabic-reshaper](https://github.com/mpcabd/python-arabic-reshaper) | تشكيل الحروف العربية في الصور (بديل لو محتاجه) | MIT | نشط |
| [ComfyUI](https://github.com/Comfy-Org/ComfyUI) | توليد صور بالذكاء الاصطناعي (يحتاج كارت رسومات) | GPL-3.0 | نشط جدًا، ١٥١ ألف نجمة |
| [Stable Diffusion WebUI](https://github.com/AUTOMATIC1111/stable-diffusion-webui) | واجهة جاهزة لتوليد الصور | AGPL-3.0 | مستقر |
| [Fooocus](https://github.com/lllyasviel/Fooocus) | أبسط واجهة لتوليد الصور، إعدادات أقل | GPL-3.0 | مستقر |
| [diffusers](https://github.com/huggingface/diffusers) | مكتبة بايثون لتوليد الصور جوه الكود | Apache-2.0 | نشط، تحديث ديسمبر 2026 |
| [Real-ESRGAN](https://github.com/xinntao/Real-ESRGAN) | تكبير الصور القديمة أو الصغيرة | BSD-3 | اختياري، آخر تحديث ٢٠٢٤ |
| [Noto Arabic](https://github.com/notofonts/arabic) | خطوط عربية حرة للاستخدام التجاري | OFL-1.1 | نشط |

## Video_Automation — الفيديو

| الأداة | الوظيفة | الترخيص | الحالة |
| --- | --- | --- | --- |
| [FFmpeg](https://github.com/FFmpeg/FFmpeg) | الأساس: دمج صور وصوت، حرق الترجمة، تسريع، تحويل | LGPL / GPL | نشط |
| [MoviePy](https://github.com/Zulko/moviepy) | مونتاج بالكود: نص، مقاطع، مؤثرات بسيطة | MIT | نشط |
| [auto-editor](https://github.com/WyattBlue/auto-editor) | يقطع الصمت والوقفات تلقائيًا | Unlicense | نشط، تحديث ديسمبر 2026 |
| [whisperX](https://github.com/m-bain/whisperX) | توليد ملف SRT بتوقيت دقيق | BSD-2 | نشط |

## أدوات استبعدناها (وليه)

| الأداة | السبب |
| --- | --- |
| Coqui TTS | المشروع اتأرشف (Archived) ومش بيتحدّث |
| stable-ts | المشروع اتأرشف |
| Demucs | المشروع اتأرشف، البديل `python-audio-separator` |
| Kokoro | جودة عالية لكن مفيش صوت عربي |
| Remotion | ترخيصه مش مجاني للشركات |
| أي أداة "Free tier" | بتخلص وتتحول لمدفوعة، ومش مفتوحة المصدر |

## إزاي نضيف أداة جديدة

1. تكون مفتوحة المصدر بترخيص من القائمة المسموحة.
2. تكون شغالة: آخر تحديث أقل من سنة، ومش Archived.
3. تتحط في الجدول بالترخيص والحالة.
4. تتجرب على جهازك بأمر واحد واضح قبل ما تعتمد عليها.
