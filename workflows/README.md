# القوالب الجاهزة

كل قالب بياخد مخرج اللي قبله. تقدر تشتغل بالترتيب، أو تشغّل اللي محتاجه بس.

| # | القالب | المدخل | المخرج |
| --- | --- | --- | --- |
| ١ | `01-idea-and-script` | موضوع خام | ورقة حلقة + سكريبت |
| ٢ | `02-voice-and-captions` | تسجيل صوتي (أو نص للتجربة) | صوت نضيف + SRT |
| ٣ | `03-full-short` | project.json | شورت جاهز |
| ٤ | `04-batch` | قائمة مشاريع | فيديو لكل حلقة |

## السلسلة الكاملة في ٣ أوامر

```bash
bash workflows/01-idea-and-script/run.sh "موضوع الحلقة"
bash workflows/02-voice-and-captions/run.sh recording.m4a
bash workflows/03-full-short/run.sh Scripts/templates/project.json
```
