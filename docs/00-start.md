# البداية من الصفر

الملف ده لكل حاجة تتحمل مرة واحدة بس على الجهاز. بعد كده كل شغلنا يبقى أوامر قصيرة.

## 1) تنزيل المستودع

افتح صفحة المستودع على GitHub، اضغط الزرار الأخضر **Code**، واختار **Download ZIP**. فك الضغط في مكان ثابت على جهازك، مثلًا `C:\work\Content-Creation-Infrastructure`.

لو عندك Git متسطّب وتفضّل الأوامر:

```bash
git clone https://github.com/<اسم-حسابك>/Content-Creation-Infrastructure.git
```

## 2) تثبيت بايثون

نزّل Python 3.11 أو أحدث من python.org وثبّته. على ويندوز مهم جدًا تعلّم على **Add python.exe to PATH** في أول شاشة تثبيت.

للتأكد إنه اتسطّب:

```bash
python --version
```

## 3) تثبيت FFmpeg

FFmpeg هو المحرك الأساسي لكل حاجة صوت وفيديو.

- **ويندوز:** نزّل نسخة من ffmpeg.org، فك الضغط، وضيف مجلد `bin` لمتغير `PATH`.
- **ماك:** `brew install ffmpeg`
- **لينكس:** `sudo apt install ffmpeg`

للتأكد:

```bash
ffmpeg -version
```

## 4) تثبيت مكتبات بايثون

من جوه مجلد المستودع:

```bash
python -m venv .venv
```

تشغيل البيئة (ويندوز):

```bash
.venv\Scripts\activate
```

تشغيل البيئة (ماك / لينكس):

```bash
source .venv/bin/activate
```

بعدها:

```bash
pip install -r requirements.txt
```

كل المكتبات دي مجانية ومفتوحة المصدر. مفيش أي حاجة بتدفع فيها.

## 5) الخطوط العربية

نزّل خط عربي حر (مجاني) وحطه في `assets/fonts`، مثل **Cairo** أو **Noto Naskh Arabic**. التفاصيل في [`assets/fonts/README.md`](../assets/fonts/README.md).

## 6) أول تجربة

اعمل ملف نصي صغير `test.txt` فيه جملة عربية، وبعدين:

```bash
python Audio/tts_edge.py test.txt out/test.mp3
```

لو طلع ملف صوت، يبقى كل حاجة تمام. لو ظهر خطأ، اقرا آخر سطر في الرسالة، وهو اللي بيقول المشكلة بالظبط.
