# إزاي القطع بتشتغل مع بعضها

كل قالب في مجلد `workflows` بياخد مخرج اللي قبله. تقدر تشغّل قالب واحد بس، أو السلسلة كلها.

```
موضوع خام
   │  Scripts  (فكرة + سكريبت + هوك)
   ▼
سكريبت نهائي (نص)
   │  Audio  (TTS أو تسجيل صوتك)
   ▼
صوت + ملف SRT
   │  Visuals  (صور / أغلفة / إزالة خلفية)
   ▼
Video_Automation  (دمج + ترجمة محروقة + إخراج)
   ▼
فيديو جاهز للنشر (1080×1920)
```

## القوالب

| القالب | المدخل | المخرج | الأمر |
| --- | --- | --- | --- |
| `01-idea-and-script` | موضوع أو سؤال | سكريبت كامل + ٣ هوكس | ملفات في `workflows/01-idea-and-script/out` |
| `02-voice-and-captions` | ملف نص | `voice.mp3` + `captions.srt` | `bash workflows/02-voice-and-captions/run.sh script.txt` |
| `03-full-short` | صوت + صور | `short.mp4` | `bash workflows/03-full-short/run.sh project.json` |
| `04-batch` | ملف قائمة حلقات | فيديو لكل حلقة | `bash workflows/04-batch/run.sh batch.txt` |

## قاعدة الترتيب

متعملش خطوة قبل ما تتأكد إن مخرج اللي قبلها سليم. الصوت الرديء بيفضل رديء مهما عملت في المونتاج، والسكريبت الضعيف مابيتصلحش بصوت حلو.
