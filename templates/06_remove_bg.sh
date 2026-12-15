#!/usr/bin/env bash
# إزالة خلفية صورة أو مجلد صور باستخدام rembg.
# الاستخدام: bash templates/06_remove_bg.sh work/cover.png
#            bash templates/06_remove_bg.sh work/images/        (مجلد كامل)
set -euo pipefail

TARGET="${1:?الاستخدام: bash templates/06_remove_bg.sh <صورة-أو-مجلد>}"

if [ -d "$TARGET" ]; then
  OUT_DIR="${TARGET%/}-nobg"
  mkdir -p "$OUT_DIR"
  rembg p "$TARGET" "$OUT_DIR"
  echo "تم: $OUT_DIR"
else
  OUT="${TARGET%.*}-nobg.png"
  rembg i "$TARGET" "$OUT"
  echo "تم: $OUT"
fi
