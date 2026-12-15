#!/usr/bin/env bash
# تعليق صوتي من ملف نصي باستخدام Piper (محلي، مجاني، بدون إنترنت بعد تحميل الصوت).
# الاستخدام: bash templates/03_tts_piper.sh work/script.txt [اسم-الصوت]
#            اسم الصوت الافتراضي: ar_JO-kareem-medium
set -euo pipefail

SCRIPT_FILE="${1:?الاستخدام: bash templates/03_tts_piper.sh <ملف-نص> [اسم-الصوت]}"
VOICE="${2:-ar_JO-kareem-medium}"

if [ ! -f "$SCRIPT_FILE" ]; then
  echo "الملف مش موجود: $SCRIPT_FILE" >&2
  exit 1
fi

mkdir -p work
OUT="work/$(date +%Y%m%d-%H%M)-voice.wav"

# piper بيقرأ النص من stdin ويكتب WAV
python -m piper -m "$VOICE" -f "$OUT" < "$SCRIPT_FILE"

echo "تم: $OUT"
echo "لو الأمر رفض العلم ده، شوف الخيارات المتاحة: python -m piper --help"
