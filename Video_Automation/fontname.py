#!/usr/bin/env python3
"""يطبع اسم عائلة الخط (family name) من ملف TTF/OTF.

ليه محتاجينه: أدوات الترجمة بتتعرف على الخط باسم عائلته (زي Cairo أو Tajawal)،
مش باسم الملف (Cairo-Bold.ttf). لو الاسم غلط، الترجمة بتطلع بخط افتراضي أو مربعات.

الاستخدام:
    python Video_Automation/fontname.py assets/fonts/Cairo-Bold.ttf
"""
import struct
import sys
from pathlib import Path


def read_family(path: Path):
    data = path.read_bytes()
    if len(data) < 12:
        return None
    num_tables = struct.unpack(">H", data[4:6])[0]
    name_offset = None
    for i in range(num_tables):
        entry = 12 + i * 16
        if data[entry:entry + 4] == b"name":
            name_offset = struct.unpack(">I", data[entry + 8:entry + 12])[0]
            break
    if name_offset is None:
        return None

    count, string_offset = struct.unpack(">HH", data[name_offset + 2:name_offset + 6])
    found = {}
    for i in range(count):
        rec = name_offset + 6 + i * 12
        platform, encoding, language, name_id, length, offset = struct.unpack(
            ">HHHHHH", data[rec:rec + 12]
        )
        if name_id not in (1, 16):
            continue
        start = name_offset + string_offset + offset
        raw = data[start:start + length]
        try:
            text = raw.decode("utf-16-be") if platform == 3 else raw.decode("latin-1")
        except UnicodeDecodeError:
            continue
        if text.strip():
            found.setdefault(name_id, text.strip())
    return found.get(1) or found.get(16)


def main():
    if len(sys.argv) < 2:
        sys.exit("الاستخدام: python Video_Automation/fontname.py path/to/font.ttf")
    path = Path(sys.argv[1])
    if not path.exists():
        sys.exit("مفيش خط بالمسار ده: %s" % path)
    family = read_family(path)
    if not family:
        sys.exit("مش عارف أقرا اسم الخط من الملف")
    print(family)


if __name__ == "__main__":
    main()
