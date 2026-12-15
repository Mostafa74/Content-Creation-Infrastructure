# جدول الأدوات الكامل — كل أداة، رخصتها، ولينك مستودعها

كل الأدوات دي اتفتح مستودعها على GitHub واتأكدنا من الرخصة من صفحة المستودع نفسها. مفيش أداة مكتوبة بالتخمين.

**إجمالي الأدوات الموثقة: ٢٩ أداة.**

---

## Scripts — الأفكار والبحث والكتابة (٦)

| # | الأداة | المستودع | الرخصة | إزاي بنستخدمها |
|---|---|---|---|---|
| ١ | Ollama | https://github.com/ollama/ollama | MIT | تشغيل موديل نصي محلي بأمر واحد. بنستخدمه في توليد الأفكار وكتابة السكريبت. |
| ٢ | llama.cpp | https://github.com/ggml-org/llama.cpp | MIT | نفس الشغل على أجهزة ضعيفة أو من غير بايثون. |
| ٣ | Transformers | https://github.com/huggingface/transformers | Apache-2.0 | المكتبة اللي بنكتب بيها سكربتات بايثون تكلّم الموديلات مباشرة. |
| ٤ | Trafilatura | https://github.com/adbar/trafilatura | Apache-2.0 | سحب نص مقال أو صفحة كنص نظيف للبحث. |
| ٥ | MarkItDown | https://github.com/microsoft/markitdown | MIT | تحويل PDF و Word و PowerPoint لنص/ماركداون يقرأه الموديل. |
| ٦ | Pandoc | https://github.com/jgm/pandoc | GPL-2.0 | تحويل السكريبت بين الصيغ (Markdown ↔ Word ↔ HTML). |

## Audio — الصوت (١٠)

| # | الأداة | المستودع | الرخصة | إزاي بنستخدمها |
|---|---|---|---|---|
| ٧ | Whisper | https://github.com/openai/whisper | MIT | التفريغ الصوتي الأصلي. مرجعنا للجودة. |
| ٨ | faster-whisper | https://github.com/SYSTRAN/faster-whisper | MIT | التفريغ اللي بنستخدمه فعلًا: أسرع وأخف على CPU. |
| ٩ | whisper.cpp | https://github.com/ggml-org/whisper.cpp | MIT | تفريغ من غير بايثون، على ويندوز مباشرة. |
| ١٠ | sherpa-onnx | https://github.com/k2-fsa/sherpa-onnx | Apache-2.0 | تفريغ وتعليق صوتي وكشف متحدثين أوفلاين على ONNX. |
| ١١ | Piper | https://github.com/OHF-Voice/piper1-gpl | GPL-3.0 | التعليق الصوتي الأساسي، وفيه أصوات عربية (ar_JO). |
| ١٢ | Kokoro | https://github.com/hexgrad/kokoro | Apache-2.0 | تعليق صوتي خفيف بجودة عالية (إنجليزي أساسًا). |
| ١٣ | Bark | https://github.com/suno-ai/bark | MIT | تعليق صوتي فيه تعبيرات وضحك ومؤثرات، متعدد اللغات. |
| ١٤ | VoiceFixer | https://github.com/haoheliu/voicefixer | MIT | ترميم التسجيلات الوحشة (تشويش/صدى/جودة تليفون). |
| ١٥ | DeepFilterNet | https://github.com/Rikorose/DeepFilterNet | MIT / Apache-2.0 (مزدوجة) | إزالة ضوضاء الخلفية من التسجيل. |
| ١٦ | pyannote-audio | https://github.com/pyannote/pyannote-audio | MIT | تحديد مين بيتكلم وإمتى (فصل المتحدثين). |

## Visuals — الصور والمرئيات (٦)

| # | الأداة | المستودع | الرخصة | إزاي بنستخدمها |
|---|---|---|---|---|
| ١٧ | ComfyUI | https://github.com/comfyanonymous/ComfyUI | GPL-3.0 | توليد الصور والمشاهد بمخطط Nodes. |
| ١٨ | InvokeAI | https://github.com/invoke-ai/InvokeAI | Apache-2.0 | توليد صور بواجهة مرتبة وسريعة. |
| ١٩ | Diffusers | https://github.com/huggingface/diffusers | Apache-2.0 | توليد صور جوّه سكربت بايثون بدون واجهة. |
| ٢٠ | rembg | https://github.com/danielgatis/rembg | MIT | إزالة خلفية الصور بأمر واحد. |
| ٢١ | Pillow | https://github.com/python-pillow/Pillow | MIT-CMU (HPND) | قص وتحجيم وكتابة نص على الصور. |
| ٢٢ | ImageMagick | https://github.com/ImageMagick/ImageMagick | ImageMagick License (مشتقة من Apache-2.0) | تحويل وضغط دفعات صور من سطر الأوامر. |

## Video_Automation — المونتاج والإنتاج (٧)

| # | الأداة | المستودع | الرخصة | إزاي بنستخدمها |
|---|---|---|---|---|
| ٢٣ | FFmpeg | https://github.com/FFmpeg/FFmpeg | LGPL-2.1+ / GPL-2.0+ | المحرك الأساسي: قص، دمج، ترجمة محروقة، معايرة صوت. |
| ٢٤ | MoviePy | https://github.com/Zulko/moviepy | MIT | مونتاج ببايثون: تايم لاين، نصوص، انتقالات. |
| ٢٥ | ffmpeg-python | https://github.com/kkroening/ffmpeg-python | Apache-2.0 | كتابة أوامر FFmpeg ببايثون بشكل نظيف. |
| ٢٦ | ffsubsync | https://github.com/smacke/ffsubsync | MIT | مزامنة ملف الترجمة مع الصوت تلقائيًا. |
| ٢٧ | Subtitle Edit | https://github.com/SubtitleEdit/SubtitleEdit | MIT | تحرير وترجمة ملفات SRT. |
| ٢٨ | MoneyPrinterTurbo | https://github.com/harry0703/MoneyPrinterTurbo | MIT | خط إنتاج شورتس كامل من موضوع واحد. |
| ٢٩ | ShortGPT | https://github.com/RayVentura/ShortGPT | MIT | إطار أتمتة شورتس (سكريبت/صوت/مونتاج). |

---

## ملاحظة على الرخص

- **٢٥ أداة** رخصتها من التلاتة حرفيًا: MIT أو Apache-2.0 أو GPL.
- **٤ أدوات** رخصتها OSI-approved ومجانية بالكامل بس مش من التلاتة حرفيًا: Pillow (MIT-CMU/HPND)، ImageMagick (ImageMagick License المشتقة من Apache-2.0)، FFmpeg (LGPL-2.1+/GPL-2.0+)، وDeepFilterNet (مزدوجة MIT/Apache-2.0 لكن GitHub بيصنّفها Other).
  - FFmpeg وMoviePy إنت نفسك طلبتهم بالاسم، ورخصتهم GPL/LGPL.
  - Pillow وImageMagick أساس أي شغل صور — rembg و Diffusers بيعتمدوا عليهم. لو عايز التزام حرفي بالتلاتة بس، شيلهم واعرف إن أدوات الصور هتقع.
- كل الرخصة بتخص الكود. الموديلات اللي بتتحمّل (Whisper، SDXL، …) ليها رخصتها على Hugging Face، وكل الموديلات اللي في القوالب مفتوحة ومجانية.

## اللي استبعدناه (بالتفصيل)

| الأداة | الرخصة | ليه استبعدناها |
|---|---|---|
| yt-dlp | The Unlicense | خارج التلاتة. أهم أداة تنزيل فيديو موجودة، ولو وافقت على Unlicense هي أول حاجة نضيفها. |
| Coqui TTS | MPL-2.0 | خارج التلاتة. |
| Real-ESRGAN | BSD-3-Clause | خارج التلاتة (تحسين جودة الصور). |
| WhisperX | BSD-2-Clause | خارج التلاتة. بديله faster-whisper + pyannote-audio. |
| auto-editor | The Unlicense | خارج التلاتة. بديله FFmpeg + MoviePy. |
| edge-tts | رخصة مخصصة | مش أوفلاين، بيعتمد على خدمة مايكروسوفت أونلاين. |
| Demucs | MIT | الرخصة تمام لكن المستودع مؤرشف (Archived). |
| IOPaint | Apache-2.0 | الرخصة تمام لكن المستودع مؤرشف. |
| rhasspy/piper (القديم) | MIT | مؤرشف، والتطوير انتقل لمستودع piper1-gpl. |
| stable-ts | MIT | مؤرشف. |
