#!/usr/bin/env bash
# خط الإنتاج الكامل: موضوع → سكريبت → تعليق صوتي → ترجمة → فيديو.
#
# الاستخدام:
#   bash templates/08_full_pipeline.sh "الموضوع"
#   bash templates/08_full_pipeline.sh "الموضوع" work/images     (بصور جاهزة)
#
# بيعمل كل حاجة محليًا: Ollama + Piper + faster-whisper + FFmpeg.
set -euo pipefail

TOPIC="${1:?الاستخدام: bash templates/08_full_pipeline.sh \"الموضوع\" [مجلد-الصور]}"
IMAGES_DIR="${2:-}"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

echo "== ١/٤ سكريبت =="
python templates/02_ideas_and_script.py "$TOPIC"

VOICE_TXT="$(ls -t work/*-voice.txt | head -n1)"
echo "السكريبت: $VOICE_TXT"

echo "== ٢/٤ تعليق صوتي =="
bash templates/03_tts_piper.sh "$VOICE_TXT"
WAV="$(ls -t work/*-voice.wav | head -n1)"
echo "الصوت: $WAV"

echo "== ٣/٤ تفريغ وترجمة =="
python templates/04_transcribe.py "$WAV" ar
SRT="${WAV%.*}.srt"

echo "== ٤/٤ فيديو =="
if [ -n "$IMAGES_DIR" ] && [ -d "$IMAGES_DIR" ]; then
  bash templates/07_images_to_video.sh "$IMAGES_DIR" "$WAV"
  VIDEO="$(ls -t work/*-video.mp4 | head -n1)"
else
  echo "مفيش صور — بعمل فيديو مسودة بخلفية سادة (الصق الصور في المشاهد بعدين)."
  VIDEO="work/draft-$(date +%Y%m%d-%H%M).mp4"
  DUR=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$WAV")
  ffmpeg -y -f lavfi -i "color=c=0x0B0E1D:s=1080x1920:d=${DUR}:r=30" -i "$WAV" \
    -c:v libx264 -preset veryfast -crf 23 -pix_fmt yuv420p -c:a aac -b:a 192k \
    -shortest -movflags +faststart "$VIDEO"
fi

echo "== حرق الترجمة =="
bash templates/05_burn_subtitles.sh "$VIDEO" "$SRT"

echo
echo "خلص. المخرجات في مجلد work/:"
ls -1t work | head -8
