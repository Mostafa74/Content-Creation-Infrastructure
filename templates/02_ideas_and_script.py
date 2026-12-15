#!/usr/bin/env python3
"""أفكار + سكريبت كامل من موديل محلي (Ollama).

الاستخدام:
  python templates/02_ideas_and_script.py "الموضوع"
  python templates/02_ideas_and_script.py "الموضوع" work/research-20260101-1200.txt

المتغيرات:
  OLLAMA_MODEL  اسم الموديل (افتراضي qwen3:8b)
"""
import datetime
import json
import os
import pathlib
import sys
import urllib.error
import urllib.request

API = "http://localhost:11434/api/generate"
MODEL = os.environ.get("OLLAMA_MODEL", "qwen3:8b")


def ask(prompt: str) -> str:
    payload = json.dumps({"model": MODEL, "prompt": prompt, "stream": False}).encode("utf-8")
    req = urllib.request.Request(API, data=payload, headers={"Content-Type": "application/json"})
    try:
        with urllib.request.urlopen(req, timeout=900) as resp:
            return json.loads(resp.read())["response"].strip()
    except urllib.error.URLError:
        raise SystemExit("Ollama مش شغال. افتح Ollama وشغّل: ollama pull " + MODEL)


def main() -> int:
    if len(sys.argv) < 2:
        print('الاستخدام: python templates/02_ideas_and_script.py "الموضوع" [ملف-بحث]')
        return 1

    topic = sys.argv[1]
    research = ""
    if len(sys.argv) > 2 and pathlib.Path(sys.argv[2]).exists():
        research = pathlib.Path(sys.argv[2]).read_text(encoding="utf-8")[:6000]

    stamp = f"{datetime.datetime.now():%Y%m%d-%H%M}"
    out = pathlib.Path("work")
    out.mkdir(parents=True, exist_ok=True)

    ideas_prompt = f"""أنت كاتب محتوى عربي محترف بيكتب لفيديوهات قصيرة.
الموضوع: {topic}
{f"معلومات من البحث:{chr(10)}{research}" if research else ""}

اكتب ١٠ أفكار فيديو قصير (أقل من ٦٠ ثانية) عن الموضوع ده.
لكل فكرة: عنوان قوي في سطر، وتحته سطر واحد يشرح الفكرة.
اكتب بالعربي المبسط، ورقّم الأفكار من ١ لـ ١٠. من غير مقدمات."""

    ideas = ask(ideas_prompt)
    (out / f"{stamp}-ideas.md").write_text(ideas, encoding="utf-8")
    print(f"تم: work/{stamp}-ideas.md")

    script_prompt = f"""أنت كاتب سكريبتات فيديو قصير بالعربي.
الموضوع: {topic}
الأفكار المتاحة:
{ideas}

اختار أقوى فكرة واكتب السكريبت الكامل بتاعها:
- مدة ٤٥ لـ ٦٠ ثانية (حوالي ١٢٠ لـ ١٥٠ كلمة).
- مقسّم مشاهد: [مشهد ١] [مشهد ٢] ...
- لكل مشهد: التعليق الصوتي + وصف الصورة أو اللقطة المطلوبة.
- جملة افتتاحية بتشد في أول ٣ ثواني، ونهاية فيها سؤال أو دعوة للمتابعة.
اكتب السكريبت بس، من غير شرح."""

    script = ask(script_prompt)
    (out / f"{stamp}-script.md").write_text(script, encoding="utf-8")
    print(f"تم: work/{stamp}-script.md")

    # ملف نصي نضيف للتعليق الصوتي (من غير عناوين المشاهد)
    voice_lines = [
        line.split("]", 1)[1].strip() if line.startswith("[") and "]" in line else line.strip()
        for line in script.splitlines()
        if line.strip() and not line.strip().startswith(("التعليق", "الصورة", "-"))
    ]
    voice_text = "\n".join(voice_lines)
    (out / f"{stamp}-voice.txt").write_text(voice_text, encoding="utf-8")
    print(f"تم: work/{stamp}-voice.txt (جاهز للتعليق الصوتي)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
