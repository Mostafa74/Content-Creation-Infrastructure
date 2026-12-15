# Scripts — الأفكار والبحث والكتابة

## الأدوات

| الأداة | الرخصة | الوظيفة |
|---|---|---|
| [Ollama](https://github.com/ollama/ollama) | MIT | موديل نصي محلي بأمر واحد. ده اللي بيكتب الأفكار والسكريبت. |
| [llama.cpp](https://github.com/ggml-org/llama.cpp) | MIT | نفس الشغل بأداء أخف على أجهزة ضعيفة. |
| [Transformers](https://github.com/huggingface/transformers) | Apache-2.0 | مكتبة بايثون للموديلات. |
| [Trafilatura](https://github.com/adbar/trafilatura) | Apache-2.0 | سحب نص المقالات من غير إعلانات. |
| [MarkItDown](https://github.com/microsoft/markitdown) | MIT | تحويل PDF/Word/PowerPoint لنص نظيف. |
| [Pandoc](https://github.com/jgm/pandoc) | GPL-2.0 | تحويل بين صيغ المستندات. |

## التنصيب

```bash
# موديل نصي محلي
ollama pull qwen3:8b        # أو qwen3:4b لو الجهاز تقيل

# مكاتب بايثون
python -m pip install trafilatura markitdown
```

## الاستخدام

```bash
# ١) سحب بحث من صفحة
python templates/01_research.py "https://example.com/article"

# ٢) أفكار + سكريبت
python templates/02_ideas_and_script.py "قصة صلاح الدين في حطين"

# ٣) تحويل PDF لنص يقرأه الموديل
markitdown "ملف.pdf" > work/doc.txt
```

## قاعدة الشغل هنا
- نداء واحد للموديل لكل مهمة: أفكار وسكريبت في نفس الجلسة، عشان توفير الوقت.
- مفيش أي خدمة مدفوعة. لو الموديل المحلي مش شغال، بنصلّحه — مش بنروح لـ API مدفوع.
