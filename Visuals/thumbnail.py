#!/usr/bin/env python3
"""غلاف بنص عربي مظبوط باستخدام Pillow (MIT-CMU).

الاستخدام:
    python Visuals/thumbnail.py --text "٣ حاجات أهم من الكتاب الخارجي" --out out/cover.png
    python Visuals/thumbnail.py --text "..." --out out/cover.png --bg images/photo.jpg --size 1080x1920

ليه السكربت بيعمل تخطيط الكلمات بنفسه؟
لأن Pillow بيرسم الحروف العربية متصلة صح، لكنه بيرص الكلمات من الشمال لليمين.
السكربت بيرص الكلمات من اليمين للشمال بنفسه، وكل كلمة بتترسم بمحرك Pillow
عشان الحروف تفضل متصلة. النتيجة: نص عربي صح بدون أي مكتبة تشكيل خارجية.
"""
import argparse
import re
import sys
from pathlib import Path

try:
    from PIL import Image, ImageDraw, ImageFont
except ImportError:
    sys.exit("محتاج تثبيت Pillow: pip install pillow")

ARABIC_RE = re.compile(r"[\u0600-\u06FF\u0750-\u077F\uFB50-\uFDFF\uFE70-\uFEFF]")


def is_rtl_token(token: str) -> bool:
    return bool(ARABIC_RE.search(token))


def token_width(draw, token: str, font, stroke: int) -> int:
    direction = "rtl" if is_rtl_token(token) else "ltr"
    bbox = draw.textbbox((0, 0), token, font=font, stroke_width=stroke, direction=direction)
    return bbox[2] - bbox[0]


def layout_lines(draw, text: str, font, max_width: int, stroke: int, space: int) -> list[list[str]]:
    lines: list[list[str]] = []
    current: list[str] = []
    current_width = 0
    for token in text.split():
        width = token_width(draw, token, font, stroke)
        extra = width if not current else width + space
        if current and current_width + extra > max_width:
            lines.append(current)
            current = [token]
            current_width = width
        else:
            current.append(token)
            current_width += extra
    if current:
        lines.append(current)
    return lines


def main() -> None:
    parser = argparse.ArgumentParser(description="توليد غلاف بنص عربي")
    parser.add_argument("--text", required=True, help="النص اللي على الغلاف")
    parser.add_argument("--out", required=True, help="مسار الصورة الناتجة")
    parser.add_argument("--bg", default=None, help="صورة خلفية اختيارية")
    parser.add_argument("--size", default="1080x1920", help="المقاس، افتراضي 1080x1920")
    parser.add_argument("--font", default="assets/fonts/Cairo-Bold.ttf", help="مسار الخط العربي")
    parser.add_argument("--font-size", type=int, default=96)
    parser.add_argument("--color", default="white", help="لون النص")
    parser.add_argument("--outline", default="black", help="لون حدود الحروف")
    parser.add_argument("--stroke", type=int, default=6, help="سمك الحدود")
    parser.add_argument("--y", type=float, default=0.5, help="مكان النص رأسيًا: 0 فوق، 1 تحت")
    args = parser.parse_args()

    width, height = (int(x) for x in args.size.lower().split("x"))
    margin = int(width * 0.07)

    if args.bg:
        bg_path = Path(args.bg)
        if not bg_path.exists():
            sys.exit(f"مفيش صورة خلفية بالمسار ده: {bg_path}")
        canvas = Image.open(bg_path).convert("RGB").resize((width, height))
        canvas = canvas.point(lambda v: int(v * 0.55))
    else:
        canvas = Image.new("RGB", (width, height), (18, 18, 24))

    font_path = Path(args.font)
    if not font_path.exists():
        sys.exit(f"مفيش خط بالمسار ده: {font_path}\nنزّل خط عربي حر وحطه في assets/fonts/")

    font = ImageFont.truetype(str(font_path), args.font_size)
    draw = ImageDraw.Draw(canvas)

    space = int(args.font_size * 0.28)
    lines = layout_lines(draw, args.text.strip(), font, width - 2 * margin, args.stroke, space)

    line_height = int(args.font_size * 1.4)
    y = int(height * args.y - (line_height * len(lines)) / 2)

    for line in lines:
        widths = [token_width(draw, token, font, args.stroke) for token in line]
        line_width = sum(widths) + space * (len(line) - 1)
        x_right = int((width + line_width) / 2)
        for token in line:
            direction = "rtl" if is_rtl_token(token) else "ltr"
            bbox = draw.textbbox((0, 0), token, font=font, stroke_width=args.stroke, direction=direction)
            token_w = bbox[2] - bbox[0]
            x = x_right - token_w - bbox[0]
            draw.text(
                (x, y),
                token,
                font=font,
                fill=args.color,
                stroke_width=args.stroke,
                stroke_fill=args.outline,
                direction=direction,
            )
            x_right = x + bbox[0] - space
        y += line_height

    out_path = Path(args.out)
    out_path.parent.mkdir(parents=True, exist_ok=True)
    canvas.save(out_path)
    print(f"تم الغلاف: {out_path}")


if __name__ == "__main__":
    main()
