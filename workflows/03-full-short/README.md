# قالب ٣: شورت كامل

**المدخل:** صوت + مجلد صور + ترجمة.
**المخرج:** فيديو ١٠٨٠×١٩٢٠ بترجمة محروقة، جاهز للنشر.

## التشغيل

```bash
bash workflows/03-full-short/run.sh project.json
```

ملف `project.json` بيوصف الحلقة:

```json
{
  "title": "عنوان الحلقة",
  "audio": "out/voice.mp3",
  "captions": "out/captions.srt",
  "images": ["images/01.jpg", "images/02.jpg"],
  "seconds_per_image": 4,
  "output": "out/short.mp4",
  "font": "assets/fonts/Cairo-Bold.ttf"
}
```

ابدأ من القالب الجاهز: `Scripts/templates/project.json`.

## حارس الصوت الآلي

لو الصوت اللي في المشروع اتعمل بوضع التجربة (TTS)، السكربت بيرفض يبني الفيديو، لأن الصوت الآلي مينفعش يتنشر. للتجربة الشكلية بس:

```bash
ALLOW_TEST_VOICE=1 bash workflows/03-full-short/run.sh project.json
```

## موسيقى خلفية اختيارية

```bash
MUSIC=assets/music/bed.mp3 MUSIC_VOLUME=0.1 bash workflows/03-full-short/run.sh project.json
```

الموسيقى لازم تكون مرخّصة للاستخدام (Creative Commons أو ملكك). ممنوع موسيقى مش مرخّصة.

## مراجعة قبل النشر

- [ ] الترجمة مقروءة على الموبايل (مش صغيرة ولا مقطوعة)
- [ ] الصور ملهاش حقوق على حد
- [ ] الصوت مفهوم من أول ثانية
- [ ] مفيش كلام فيه ادعاء طبي أو مالي قاطع
- [ ] الفيديو طوله أقل من ٦٠ ثانية (أو ٣ دقايق لو ريلز أطول)
