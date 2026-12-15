#!/usr/bin/env python3
"""تفريغ صوتي وتوليد SRT + VTT + TXT بتوقيتات (faster-whisper).

الاستخدام: python templates/04_transcribe.py work/voice.wav [ar]
المتغيرات: WHISPER_SIZE = tiny | base | small | medium  (افتراضي small)
"""
import os
import pathlib
import sys

from faster_whisper import WhisperModel


def ts(seconds: float, sep: str = ",") -> str:
    h, rem = divmod(int(seconds), 3600)
    m, s = divmod(rem, 60)
    ms = int(round((seconds - int(seconds)) * 1000))
    return f"{h:02d}:{m:02d}:{s:02d}{sep}{ms:03d}"


def main() -> int:
    if len(sys.argv) < 2:
        print("الاستخدام: python templates/04_transcribe.py <ملف-صوت> [كود-اللغة مثل ar]")
        return 1

    audio = sys.argv[1]
    language = sys.argv[2] if len(sys.argv) > 2 else None
    size = os.environ.get("WHISPER_SIZE", "small")

    model = WhisperModel(size, device="cpu", compute_type="int8")
    segments, info = model.transcribe(audio, language=language, vad_filter=True, word_timestamps=True)

    stem = pathlib.Path(audio).with_suffix("")
    srt_lines, vtt_lines, txt_lines = [], ["WEBVTT", ""], []
    for i, seg in enumerate(segments, start=1):
        text = seg.text.strip()
        srt_lines += [str(i), f"{ts(seg.start)} --> {ts(seg.end)}", text, ""]
        vtt_lines += [f"{ts(seg.start, '.')} --> {ts(seg.end, '.')}", text, ""]
        txt_lines.append(text)

    pathlib.Path(f"{stem}.srt").write_text("\n".join(srt_lines), encoding="utf-8")
    pathlib.Path(f"{stem}.vtt").write_text("\n".join(vtt_lines), encoding="utf-8")
    pathlib.Path(f"{stem}.txt").write_text("\n".join(txt_lines), encoding="utf-8")

    print(f"اللغة: {info.language} (ثقة {info.language_probability:.0%})")
    print(f"تم: {stem}.srt / .vtt / .txt — {len(txt_lines)} مقطع")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
