#!/usr/bin/env python3
"""نص -> صوت عربي باستخدام edge-tts (مجاني ومفتوح المصدر).

الاستخدام:
    python Audio/tts_edge.py script.txt out/voice.mp3
    python Audio/tts_edge.py script.txt out/voice.mp3 --voice ar-EG-ShakirNeural
    python Audio/tts_edge.py script.txt out/voice.mp3 --srt out/captions.srt
"""
import argparse
import asyncio
import sys
from pathlib import Path

try:
    import edge_tts
except ImportError:
    sys.exit("محتاج تثبيت edge-tts الأول: pip install edge-tts")


async def run(text: str, out_path: Path, voice: str, rate: str, srt_path: Path | None) -> None:
    out_path.parent.mkdir(parents=True, exist_ok=True)
    communicate = edge_tts.Communicate(text, voice, rate=rate)
    submaker = None
    if srt_path is not None:
        try:
            from edge_tts import SubMaker
            submaker = SubMaker()
        except ImportError:
            print("تنبيه: نسخة edge-tts دي مش بتدعم توليد SRT. الصوت هيتعمل لوحده.", file=sys.stderr)

    with open(out_path, "wb") as audio_file:
        async for chunk in communicate.stream():
            if chunk["type"] == "audio":
                audio_file.write(chunk["data"])
            elif submaker is not None and chunk["type"] in ("WordBoundary", "SentenceBoundary"):
                submaker.feed(chunk)

    if submaker is not None and srt_path is not None:
        srt_path.parent.mkdir(parents=True, exist_ok=True)
        srt_path.write_text(submaker.get_srt(), encoding="utf-8")
        print(f"اتكتب ملف الترجمة: {srt_path}")

    print(f"تم الصوت: {out_path}")


def main() -> None:
    parser = argparse.ArgumentParser(description="تحويل نص عربي إلى صوت بـ edge-tts")
    parser.add_argument("text_file", help="ملف النص (UTF-8)، جملة في كل سطر")
    parser.add_argument("output", help="ملف الصوت الناتج، مثال out/voice.mp3")
    parser.add_argument("--voice", default="ar-EG-SalmaNeural", help="اسم الصوت (افتراضي: ar-EG-SalmaNeural)")
    parser.add_argument("--rate", default="+0%", help="سرعة الكلام، مثال +10%% أو -5%%")
    parser.add_argument("--srt", default=None, help="مسار ملف SRT اختياري")
    args = parser.parse_args()

    text_file = Path(args.text_file)
    if not text_file.exists():
        sys.exit(f"مفيش ملف بالمسار ده: {text_file}")

    text = text_file.read_text(encoding="utf-8").strip()
    if not text:
        sys.exit("الملف فاضي.")

    asyncio.run(
        run(
            text=text,
            out_path=Path(args.output),
            voice=args.voice,
            rate=args.rate,
            srt_path=Path(args.srt) if args.srt else None,
        )
    )


if __name__ == "__main__":
    main()
