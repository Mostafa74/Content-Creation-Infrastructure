#!/usr/bin/env bash
# مجموعة صور + تعليق صوتي → فيديو عمودي 1080×1920.
# الاستخدام: bash templates/07_images_to_video.sh work/images work/voice.wav [ثواني-لكل-صورة]
set -euo pipefail

IMAGES_DIR="${1:?الاستخدام: bash templates/07_images_to_video.sh <مجلد-صور> <ملف-صوت> [ثواني]}"
AUDIO="${2:?محتاج ملف الصوت}"
SECONDS_PER_IMAGE="${3:-4}"

mkdir -p work
LIST="work/concat-list.txt"
: > "$LIST"

shopt -s nullglob
FILES=("$IMAGES_DIR"/*.{png,jpg,jpeg,webp})
shopt -u nullglob

if [ ${#FILES[@]} -eq 0 ]; then
  echo "مفيش صور في: $IMAGES_DIR" >&2
  exit 1
fi

for f in "${FILES[@]}"; do
  abs="$(cd "$(dirname "$f")" && pwd)/$(basename "$f")"
  echo "file '$abs'" >> "$LIST"
  echo "duration $SECONDS_PER_IMAGE" >> "$LIST"
done
# ffmpeg بيحتاج آخر ملف مكرر مرة تانية
LAST="$(cd "$(dirname "${FILES[-1]}")" && pwd)/$(basename "${FILES[-1]}")"
echo "file '$LAST'" >> "$LIST"

SILENT="work/silent.mp4"
OUT="work/$(date +%Y%m%d-%H%M)-video.mp4"

ffmpeg -y -f concat -safe 0 -i "$LIST" \
  -vf "scale=1080:1920:force_original_aspect_ratio=decrease,pad=1080:1920:(ow-iw)/2:(oh-ih)/2,format=yuv420p" \
  -r 30 -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p "$SILENT"

ffmpeg -y -i "$SILENT" -i "$AUDIO" \
  -c:v copy -c:a aac -b:a 192k -shortest -movflags +faststart "$OUT"

echo "تم: $OUT"
