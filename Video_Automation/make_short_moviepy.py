#!/usr/bin/env python3
"""شورت من صور + صوت + ترجمة باستخدام MoviePy (MIT).

الاستخدام:
    python Video_Automation/make_short_moviepy.py Scripts/templates/project.json

بيحتاج moviepy: pip install "moviepy>=2.0"
الملف بيدعم الإصدارين 1.x و 2.x من MoviePy.
"""
import json
import sys
from pathlib import Path

try:
    try:
        from moviepy import AudioFileClip, ImageClip, CompositeVideoClip, TextClip, concatenate_videoclips
    except ImportError:  # الإصدار القديم
        from moviepy.editor import (
            AudioFileClip,
            ImageClip,
            CompositeVideoClip,
            TextClip,
            concatenate_videoclips,
        )
except ImportError:
    sys.exit('محتاج تثبيت MoviePy: pip install "moviepy>=2.0"')


def main() -> None:
    if len(sys.argv) < 2:
        sys.exit("الاستخدام: python Video_Automation/make_short_moviepy.py project.json")

    config_path = Path(sys.argv[1])
    if not config_path.exists():
        sys.exit(f"مفيش ملف إعدادات بالمسار ده: {config_path}")

    config = json.loads(config_path.read_text(encoding="utf-8"))

    audio_path = Path(config["audio"])
    if not audio_path.exists():
        sys.exit(f"مفيش صوت بالمسار ده: {audio_path}")

    images = [Path(p) for p in config.get("images", [])]
    missing = [str(p) for p in images if not p.exists()]
    if missing:
        sys.exit("صور ناقصة: " + ", ".join(missing))

    per_image = float(config.get("seconds_per_image", 4))
    audio = AudioFileClip(str(audio_path))
    total = audio.duration

    clips = []
    for index, image in enumerate(images):
        clip = ImageClip(str(image)).with_duration(per_image)
        clip = clip.resized(height=1920)
        if clip.w > 1080:
            clip = clip.cropped(x_center=clip.w / 2, width=1080)
        clips.append(clip)
        if sum(c.duration for c in clips) >= total:
            break

    video = concatenate_videoclips(clips, method="compose").with_duration(total)
    video = video.with_audio(audio)

    out_path = Path(config.get("output", "out/short.mp4"))
    out_path.parent.mkdir(parents=True, exist_ok=True)
    video.write_videofile(str(out_path), fps=30, codec="libx264", audio_codec="aac")
    print(f"تم: {out_path}")
    print("لو عايز ترجمة محروقة، استخدم بعد كده: bash Video_Automation/burn_subtitles.sh")


if __name__ == "__main__":
    main()
