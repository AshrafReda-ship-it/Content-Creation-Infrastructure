# مثال كامل — من نص لصوت وكابشن

## ١) ملف النص

`script.txt`:

```
الكتاب الخارجي مش دايماً أفضل حاجة.
الطفل محتاج يفهم الدرس الأول، وبعدها يحل.
جرّب مع ابنك خمس دقايق فهم قبل أي كتاب.
```

## ٢) الأمر

```bash
bash workflows/02-voice-and-captions/run.sh script.txt
```

## ٣) اللي بيطلع

```
out/voice.mp3       ← الصوت (بصوت ar-EG-SalmaNeural)
out/captions.srt    ← الترجمة متزامنة مع الصوت
out/captions.txt    ← النص اللي اتسمع فعلًا
```

## ٤) شكل الـ SRT

```
1
00:00:00,000 --> 00:00:03,000
الكتاب الخارجي مش دايماً أفضل حاجة

2
00:00:04,000 --> 00:00:08,000
الطفل محتاج يفهم الدرس الأول وبعدها يحل
```

## ٥) لو الترجمة متأخرة

```bash
python Video_Automation/srt_shift.py out/captions.srt -0.4 out/captions_fixed.srt
```

## ملاحظة مهمة

لو النص طلع غلط، غيّر موديل التفريغ:

```bash
WHISPER_MODEL=medium bash workflows/02-voice-and-captions/run.sh script.txt
```

## ولو هتسجّل بصوتك أنت

```bash
bash Audio/clean_voice.sh raw.m4a out/clean.wav
python Audio/transcribe.py out/clean.wav out/captions
```
