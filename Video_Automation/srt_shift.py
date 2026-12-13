#!/usr/bin/env python3
"""يقدّم أو يأخر ملف ترجمة SRT كله بثواني.

الاستخدام:
    python Video_Automation/srt_shift.py out/captions.srt -0.4 out/captions_fixed.srt
    python Video_Automation/srt_shift.py out/captions.srt 1.2 out/captions_fixed.srt
"""
import re
import sys
from pathlib import Path

TIME_RE = re.compile(r"(\d{2}):(\d{2}):(\d{2}),(\d{3})")


def to_ms(match: re.Match) -> int:
    h, m, s, ms = (int(g) for g in match.groups())
    return ((h * 60 + m) * 60 + s) * 1000 + ms


def to_stamp(total_ms: int) -> str:
    total_ms = max(0, total_ms)
    h, rest = divmod(total_ms, 3_600_000)
    m, rest = divmod(rest, 60_000)
    s, ms = divmod(rest, 1000)
    return f"{h:02d}:{m:02d}:{s:02d},{ms:03d}"


def shift_line(line: str, delta_ms: int) -> str:
    def replace(match: re.Match) -> str:
        return to_stamp(to_ms(match) + delta_ms)

    return TIME_RE.sub(replace, line)


def main() -> None:
    if len(sys.argv) < 4:
        sys.exit("الاستخدام: python srt_shift.py captions.srt -0.4 out.srt")

    src = Path(sys.argv[1])
    seconds = float(sys.argv[2])
    dst = Path(sys.argv[3])
    if not src.exists():
        sys.exit(f"مفيش ملف بالمسار ده: {src}")

    delta_ms = int(round(seconds * 1000))
    out_lines = []
    for line in src.read_text(encoding="utf-8").splitlines():
        out_lines.append(shift_line(line, delta_ms) if "-->" in line else line)

    dst.parent.mkdir(parents=True, exist_ok=True)
    dst.write_text("\n".join(out_lines) + "\n", encoding="utf-8")
    print(f"تم: {dst} (إزاحة {seconds:+.2f} ثانية)")


if __name__ == "__main__":
    main()
