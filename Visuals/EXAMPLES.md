# مثال كامل — غلاف وشخصية بدون خلفية

## ١) غلاف

```bash
python Visuals/thumbnail.py --text "٣ حاجات أهم من الكتاب الخارجي" --out out/cover.png
```

النتيجة: صورة ١٠٨٠×١٩٢٠، خلفية غامقة، والنص في النص بالظبط، الحروف متصلة ومرتبة من اليمين للشمال.

## ٢) غلاف على صورة

```bash
python Visuals/thumbnail.py --text "ابنك فاهم ولا بيحفظ؟" --out out/cover2.png --bg images/child.jpg --y 0.35
```

`--y 0.35` بيحط النص في التلت الأعلى بدل النص.

## ٣) صورة بخلفية شفافة

```bash
python Visuals/remove_bg.py images/child.jpg out/child.png
```

## ٤) مقاسات جاهزة

```bash
# شورت أو ريل
python Visuals/thumbnail.py --text "العنوان" --out out/cover.png --size 1080x1920

# بوست مربع
python Visuals/thumbnail.py --text "العنوان" --out out/square.png --size 1080x1080

# غلاف يوتيوب عادي
python Visuals/thumbnail.py --text "العنوان" --out out/wide.png --size 1280x720 --font-size 72
```

## ملاحظة

لو ظهرت رسالة "مفيش خط"، يبقى محتاج تحط خط عربي في `assets/fonts`. شوف `assets/fonts/README.md`.
