# Audio — التعليق الصوتي والتفريغ وتحسين الصوت

## الأدوات

| الأداة | الرخصة | الوظيفة |
|---|---|---|
| [Piper](https://github.com/OHF-Voice/piper1-gpl) | GPL-3.0 | التعليق الصوتي الأساسي. فيه أصوات عربية (`ar_JO`). |
| [Kokoro](https://github.com/hexgrad/kokoro) | Apache-2.0 | تعليق صوتي خفيف بجودة عالية. |
| [Bark](https://github.com/suno-ai/bark) | MIT | تعليق فيه تعبيرات وضحك ومؤثرات. |
| [sherpa-onnx](https://github.com/k2-fsa/sherpa-onnx) | Apache-2.0 | تفريغ + تعليق + كشف متحدثين أوفلاين. |
| [Whisper](https://github.com/openai/whisper) | MIT | التفريغ الأصلي. |
| [faster-whisper](https://github.com/SYSTRAN/faster-whisper) | MIT | التفريغ اللي بنستخدمه: أسرع ٤ مرات على CPU. |
| [whisper.cpp](https://github.com/ggml-org/whisper.cpp) | MIT | تفريغ بدون بايثون. |
| [VoiceFixer](https://github.com/haoheliu/voicefixer) | MIT | ترميم تسجيل وحش. |
| [DeepFilterNet](https://github.com/Rikorose/DeepFilterNet) | MIT / Apache-2.0 | إزالة ضوضاء الخلفية. |
| [pyannote-audio](https://github.com/pyannote/pyannote-audio) | MIT | مين بيتكلم وإمتى. |

## التنصيب

```bash
python -m pip install piper-tts faster-whisper
python -m piper.download_voices ar_JO-kareem-medium
```

## الاستخدام

```bash
# تعليق صوتي من سكريبت
bash templates/03_tts_piper.sh work/script.txt

# تفريغ + SRT
python templates/04_transcribe.py work/voice.wav
```

## ملاحظات
- الأصوات العربية في Piper: `ar_JO-kareem-low` و `ar_JO-kareem-medium`. الـ medium أنضف.
- faster-whisper بحجم `small` كافي للعربي، و`medium` أدق بس أبطأ.
- لو التسجيل فيه ضوضاء، شغّل DeepFilterNet قبله — النتيجة بتفرق في التفريغ.
