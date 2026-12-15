# التنصيب على ويندوز — خطوة بخطوة

الجهاز: لابتوب HP ويندوز، من غير كارت شاشة مخصص. كل اللي تحت بيشتغل على CPU.

## ١. البرامج الأساسية (٤ برامج)

| البرنامج | من فين | ليه |
|---|---|---|
| Python 3.11 | https://www.python.org/downloads/ | كل الأدوات اللي ببايثون. **مهم: علّم على "Add Python to PATH"** وقت التنصيب. |
| Git for Windows | https://git-scm.com/download/win | عشان تستخدم Git Bash وتنزّل التحديثات. |
| FFmpeg | https://ffmpeg.org/download.html (build ويندوز) | المحرك الأساسي للفيديو. فك الضغط وحط مجلد `bin` في PATH. |
| Ollama | https://ollama.com/download/windows | الموديل المحلي اللي بيكتب الأفكار والسكريبتات. |

## ٢. التأكد إن كل حاجة تمام

افتح **Git Bash** في مجلد المستودع واكتب:

```bash
bash templates/00_env_check.sh
```

## ٣. مكاتب بايثون

```bash
python -m pip install --upgrade pip
python -m pip install -r templates/requirements.txt
```

## ٤. موديل نصي (مرة واحدة)

```bash
ollama pull qwen3:8b
```

لو الجهاز تقيل، استخدم موديل أصغر: `ollama pull qwen3:4b` أو `llama3.2:3b`.

## ٥. صوت عربي (مرة واحدة)

Piper بيحمّل الأصوات من Hugging Face:

```bash
python -m piper.download_voices ar_JO-kareem-medium
```

## ٦. أول فيديو كامل

```bash
bash templates/08_full_pipeline.sh "فكرة الفيديو"
```

المخرجات بتتكتب في مجلد `work/` بتاريخ اليوم.

## ملاحظات
- مساحة القرص: الموديلات بتاخد من ٢ لـ ٨ جيجا. سيب ١٥ جيجا فاضية على الأقل.
- الرام: ٨ جيجا كافية للموديلات الصغيرة و faster-whisper بحجم `small`.
- لو ظهر خطأ "command not found" بعد التنصيب: اقفل Git Bash وافتحه تاني عشان يقرأ PATH الجديد.
