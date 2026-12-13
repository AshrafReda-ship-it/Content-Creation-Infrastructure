# Video_Automation — تجميع الفيديو

## الملفات

| الملف | بيعمل إيه | الأمر |
| --- | --- | --- |
| `make_short.sh` | صور + صوت + ترجمة → شورت ١٠٨٠×١٩٢٠ بترجمة محروقة | `bash Video_Automation/make_short.sh out/voice.mp3 images out/captions.srt out/short.mp4` |
| `burn_subtitles.sh` | يحرق ترجمة على فيديو موجود | `bash Video_Automation/burn_subtitles.sh in.mp4 out/captions.srt out/final.mp4` |
| `auto_cut.sh` | يقطع الصمت والوقفات تلقائيًا | `bash Video_Automation/auto_cut.sh raw.mp4 out/cut.mp4` |
| `srt_shift.py` | يقدّم أو يأخر الترجمة كلها بثواني | `python Video_Automation/srt_shift.py out/captions.srt -0.4 out/captions2.srt` |
| `make_short_moviepy.py` | نفس فكرة الشورت لكن بـ MoviePy (لو عايز تعديل أعمق) | `python Video_Automation/make_short_moviepy.py Scripts/templates/project.json` |

## الأدوات

- **FFmpeg** (LGPL/GPL): المحرك الأساسي. كل الأوامر هنا بتستخدمه.
- **MoviePy** (MIT): مونتاج بالكود لما FFmpeg لوحده يبقى صعب.
- **auto-editor** (Unlicense): يقطع الوقت الميت.
- **whisperX** (BSD-2): SRT بتوقيت دقيق لكل كلمة (من `Audio/transcribe.py` أو whisperX مباشرة).

## إعدادات الشورت الافتراضية

| الإعداد | القيمة |
| --- | --- |
| المقاس | 1080×1920 (٩:١٦) |
| المعدل | 30 إطار/ثانية |
| الفيديو | H.264 / yuv420p (يتقبل على كل المنصات) |
| الصوت | AAC 192k |
| الترجمة | وسط أسفل الشاشة، خط عربي واضح، حدود سوداء |

## حاجات لازم تتظبط قبل التشغيل

1. خط عربي في `assets/fonts` (اسم الملف لازم يطابق اللي في الأمر، افتراضيًا `Cairo-Bold.ttf`).
2. مسارات من غير مسافات غريبة أو رموز، عشان FFmpeg ما يتلخبطش.
3. الصور تكون بنفس الاتجاه (طولي ٩:١٦ أحسن حاجة).

## أوامر مفيدة

```bash
# تعرف مدة الصوت بالثواني
ffprobe -v error -show_entries format=duration -of csv=p=0 out/voice.mp3

# تصغر حجم الفيديو من غير ما تخسر جودة ملحوظة
ffmpeg -i in.mp4 -vcodec libx264 -crf 23 -preset medium out.mp4

# تسرّع الصوت شوية بدون تغيير الطبقة
ffmpeg -i voice.mp3 -filter:a "atempo=1.08" voice_fast.mp3
```
