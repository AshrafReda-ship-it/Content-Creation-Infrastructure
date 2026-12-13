# قالب ٤: دفعة حلقات مرة واحدة

**المدخل:** ملف `batch.txt` فيه مسار ملف إعدادات (`project.json`) في كل سطر.
**المخرج:** فيديو لكل حلقة في مكانه.

## التشغيل

```bash
bash workflows/04-batch/run.sh batch.txt
```

مثال `batch.txt`:

```
projects/episode-01.json
projects/episode-02.json
projects/episode-03.json
```

## ليه الدفعة مفيدة

- بتشغّل الجهاز مرة واحدة وتخلص كل الحلقات.
- أي حلقة تفشل، السكربت بيكمّل الباقي وبيقولك آخر الخطأ في الآخر.
- مفيش إعادة تشغيل من الأول: كل حلقة بتشتغل لوحدها.

## تنظيم المشاريع

```
projects/
  episode-01.json
  episode-02.json
  images/episode-01/01.jpg
  images/episode-02/01.jpg
out/
  episode-01.mp4
  episode-02.mp4
```
