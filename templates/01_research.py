#!/usr/bin/env python3
"""سحب نص صفحة أو مقال وحفظه كنص نظيف للبحث.

الاستخدام: python templates/01_research.py "https://example.com/article"
"""
import datetime
import pathlib
import sys

import trafilatura


def main() -> int:
    if len(sys.argv) < 2:
        print('الاستخدام: python templates/01_research.py "الرابط"')
        return 1
    url = sys.argv[1]

    downloaded = trafilatura.fetch_url(url)
    if not downloaded:
        print("مش قادر أفتح الرابط. تأكد إنه شغال ومش محتاج تسجيل دخول.")
        return 2

    text = trafilatura.extract(downloaded, include_comments=False, include_tables=True)
    if not text:
        print("الصفحة ملهاش نص مقروء (ممكن تكون فيديو أو صور بس).")
        return 3

    out = pathlib.Path("work") / f"research-{datetime.datetime.now():%Y%m%d-%H%M}.txt"
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(text, encoding="utf-8")
    print(f"تم: {out} — {len(text.split())} كلمة")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
