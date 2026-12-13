# مثال كامل — من تسجيل صوتي لصوت نضيف وكابشن

## ١) عندك تسجيل

سجّلت التعليق بموبايلك، وطلع ملف `recording.m4a`.

## ٢) الأمر

```bash
bash workflows/02-voice-and-captions/run.sh recording.m4a
```

## ٣) اللي بيطلع

```
out/voice.wav       ← الصوت بعد التنظيف وضبط المستوى
out/captions.srt    ← الترجمة متزامنة مع الكلام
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

## ٦) لو النص طلع ضعيف

```bash
WHISPER_MODEL=medium bash workflows/02-voice-and-captions/run.sh recording.m4a
```

## وللتجربة بس: من غير ما تسجّل

لو عايز تشوف طول الفيديو وإيقاع الكابشن قبل التسجيل:

```bash
bash workflows/02-voice-and-captions/run.sh script.txt --test-voice
```

ده بيطلع صوت آلي. القالب بيحذّرك، وقالب الفيديو بيرفض يبني الشورت بعدها إلا لو قلت له صريح إنك بتجرّب. الصوت الآلي مينفعش يتنشر على القناة.
