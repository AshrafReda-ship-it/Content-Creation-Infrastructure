#!/usr/bin/env python3
"""صوت -> نص عربي + ملف ترجمة SRT باستخدام faster-whisper (MIT).

الاستخدام:
    python Audio/transcribe.py out/voice.mp3 out/captions
    python Audio/transcribe.py out/voice.mp3 out/captions --model medium

بيطلع ملفين: out/captions.txt و out/captions.srt
"""
import argparse
import sys
from pathlib import Path

try:
    from faster_whisper import WhisperModel
except ImportError:
    sys.exit("محتاج تثبيت faster-whisper الأول: pip install faster-whisper")


def srt_time(seconds: float) -> str:
    ms = int(round(seconds * 1000))
    h, ms = divmod(ms, 3_600_000)
    m, ms = divmod(ms, 60_000)
    s, ms = divmod(ms, 1000)
    return f"{h:02d}:{m:02d}:{s:02d},{ms:03d}"


def main() -> None:
    parser = argparse.ArgumentParser(description="تفريغ صوت عربي إلى نص و SRT")
    parser.add_argument("audio", help="ملف الصوت أو الفيديو")
    parser.add_argument("out_prefix", help="بادئة ملفات الخروج، مثال out/captions")
    parser.add_argument("--model", default="small", help="حجم الموديل: tiny / base / small / medium / large-v3")
    parser.add_argument("--language", default="ar", help="كود اللغة (افتراضي ar)")
    args = parser.parse_args()

    audio = Path(args.audio)
    if not audio.exists():
        sys.exit(f"مفيش ملف بالمسار ده: {audio}")

    # int8 على المعالج أسرع وأخف، ومش بيحتاج كارت رسومات
    model = WhisperModel(args.model, device="auto", compute_type="int8")
    segments, info = model.transcribe(
        str(audio),
        language=args.language,
        vad_filter=True,
        beam_size=5,
    )

    prefix = Path(args.out_prefix)
    prefix.parent.mkdir(parents=True, exist_ok=True)

    lines = []
    srt_blocks = []
    for index, seg in enumerate(segments, start=1):
        text = seg.text.strip()
        if not text:
            continue
        lines.append(text)
        srt_blocks.append(
            f"{index}\n{srt_time(seg.start)} --> {srt_time(seg.end)}\n{text}\n"
        )

    prefix.with_suffix(".txt").write_text("\n".join(lines) + "\n", encoding="utf-8")
    prefix.with_suffix(".srt").write_text("\n".join(srt_blocks), encoding="utf-8")

    print(f"اللغة المكتشفة: {info.language} (ثقة {info.language_probability:.0%})")
    print(f"تم النص: {prefix.with_suffix('.txt')}")
    print(f"تم الترجمة: {prefix.with_suffix('.srt')}")


if __name__ == "__main__":
    main()
