#!/usr/bin/env bash
# فحص البيئة: بيتأكد إن كل البرامج والمكاتب متسطّبة قبل ما نبدأ أي مشروع.
set -uo pipefail

echo "== فحص الأدوات الأساسية =="
check() {
  if command -v "$1" >/dev/null 2>&1; then
    printf '[تمام] %-8s → %s\n' "$1" "$("$1" --version 2>&1 | head -n1)"
  else
    printf '[ناقص] %-8s — ثبّته من docs/SETUP_WINDOWS.md\n' "$1"
  fi
}
check python
check ffmpeg
check ffprobe
check git
check ollama

echo
echo "== فحص مكاتب بايثون =="
python - <<'PY'
import importlib.util
mods = ["faster_whisper", "trafilatura", "piper", "rembg", "PIL", "moviepy"]
for m in mods:
    print(("[تمام] " if importlib.util.find_spec(m) else "[ناقص] ") + "python: " + m)
PY

echo
echo "لو فيه أي [ناقص] فوق، شوف docs/SETUP_WINDOWS.md — الخطوات كلها مكتوبة."
