# مثال كامل — شورت جاهز في أمر واحد

## ١) ملف المشروع

`project.json`:

```json
{
  "title": "الكتاب الخارجي",
  "audio": "out/voice.mp3",
  "captions": "out/captions.srt",
  "images": ["images/01.jpg", "images/02.jpg", "images/03.jpg"],
  "seconds_per_image": 3,
  "output": "out/short.mp4",
  "font": "assets/fonts/Cairo-Bold.ttf"
}
```

## ٢) الأمر

```bash
bash workflows/03-full-short/run.sh project.json
```

## ٣) اللي بيطلع

```
out/short.mp4 — 1080×1920، H.264، 30 إطار/ثانية، ترجمة محروقة وسط أسفل الشاشة
```

المدة بتتحدد تلقائيًا من طول الصوت. لو الصوت أطول من الصور، الصور بتتكرر.

## ٤) موسيقى خلفية

```bash
MUSIC=assets/music/bed.mp3 MUSIC_VOLUME=0.1 bash workflows/03-full-short/run.sh project.json
```

## ٥) أوامر قطع الترجمة والقص

```bash
# الترجمة متأخرة نص ثانية
python Video_Automation/srt_shift.py out/captions.srt -0.5 out/captions_fixed.srt

# قص الصمت من تسجيل طويل
bash Video_Automation/auto_cut.sh raw.mp4 out/cut.mp4
```

## ٦) مراجعة أخيرة

افتح الفيديو على الموبايل قبل النشر. لو الكابشن صغير أو مقطوع، كبّر الخط:

```bash
# في ملف make_short.sh: غيّر FontSize=22 لقيمة أكبر
```
