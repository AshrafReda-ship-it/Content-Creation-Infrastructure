#!/usr/bin/env python3
"""إزالة خلفية صورة باستخدام rembg (MIT).

الاستخدام:
    python Visuals/remove_bg.py in.jpg out.png
"""
import sys
from pathlib import Path

try:
    from rembg import remove
    from PIL import Image
except ImportError:
    sys.exit("محتاج تثبيت المكتبات: pip install rembg pillow")


def main() -> None:
    if len(sys.argv) < 3:
        sys.exit("الاستخدام: python Visuals/remove_bg.py in.jpg out.png")

    src = Path(sys.argv[1])
    dst = Path(sys.argv[2])
    if not src.exists():
        sys.exit(f"مفيش ملف بالمسار ده: {src}")

    dst.parent.mkdir(parents=True, exist_ok=True)
    image = Image.open(src).convert("RGBA")
    result = remove(image)
    result.save(dst)
    print(f"تم: {dst}")


if __name__ == "__main__":
    main()
