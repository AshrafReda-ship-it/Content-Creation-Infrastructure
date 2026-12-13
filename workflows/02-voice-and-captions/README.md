# قالب ٢: من نص لصوت + ترجمة

**المدخل:** ملف نصي فيه السكريبت (جملة في كل سطر).
**المخرج:** `out/voice.mp3` و `out/captions.srt`.

## التشغيل

```bash
bash workflows/02-voice-and-captions/run.sh script.txt
```

أو بصوت تاني:

```bash
VOICE=ar-EG-ShakirNeural bash workflows/02-voice-and-captions/run.sh script.txt
```

## اللي بيحصل

1. `edge-tts` بيحوّل النص لصوت مصري طبيعي (مجاني).
2. `faster-whisper` بيفرّغ الصوت نفسه ويطلع SRT متزامن مع الكلام الفعلي.

السبب إننا بنفرّغ الصوت بدل ما نستخدم النص الأصلي: الصوت فيه وقفات ومدّ، والترجمة المتزامنة مع الصوت بتبان أحسن بكتير.

## قبل ما تكمل

- افتح الـ SRT وراجع الأخطاء (أسماء، أرقام، كلمات عامية).
- لو الترجمة متأخرة أو مقدّمة: `python Video_Automation/srt_shift.py out/captions.srt -0.3 out/captions2.srt`
- لو هتسجّل بصوتك أنت بدل الـ TTS: سجّل، ونضّف بـ `bash Audio/clean_voice.sh raw.m4a out/clean.wav`، وبعدها شغّل `python Audio/transcribe.py out/clean.wav out/captions`.
