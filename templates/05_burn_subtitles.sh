#!/usr/bin/env bash
# حرق الترجمة على الفيديو + معايرة الصوت لمعيار النشر.
# الاستخدام: bash templates/05_burn_subtitles.sh work/draft.mp4 work/voice.srt [اسم-الخط]
set -euo pipefail

VIDEO="${1:?الاستخدام: bash templates/05_burn_subtitles.sh <فيديو> <ملف-srt> [اسم-الخط]}"
SRT="${2:?محتاج ملف الترجمة .srt}"
FONT="${3:-Arial}"
OUT="${VIDEO%.*}-subs.mp4"

STYLE="FontName=${FONT},FontSize=22,PrimaryColour=&H00FFFFFF,OutlineColour=&H00000000,BorderStyle=1,Outline=2,Shadow=0,Alignment=2,MarginV=80"

ffmpeg -y -i "$VIDEO" \
  -vf "subtitles='${SRT}':force_style='${STYLE}'" \
  -af "loudnorm=I=-16:TP=-1.5:LRA=11" \
  -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p \
  -c:a aac -b:a 192k -movflags +faststart \
  "$OUT"

echo "تم: $OUT"
