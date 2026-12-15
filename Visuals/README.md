# Visuals — الصور والمرئيات

## الأدوات

| الأداة | الرخصة | الوظيفة |
|---|---|---|
| [ComfyUI](https://github.com/comfyanonymous/ComfyUI) | GPL-3.0 | توليد صور وفيديو بمخطط Nodes. الأمرن والأقوى. |
| [InvokeAI](https://github.com/invoke-ai/InvokeAI) | Apache-2.0 | توليد صور بواجهة مرتبة. |
| [Diffusers](https://github.com/huggingface/diffusers) | Apache-2.0 | توليد صور من داخل سكربت بايثون. |
| [rembg](https://github.com/danielgatis/rembg) | MIT | إزالة الخلفية. |
| [Pillow](https://github.com/python-pillow/Pillow) | MIT-CMU (HPND) | قص وتحجيم وكتابة نص. |
| [ImageMagick](https://github.com/ImageMagick/ImageMagick) | ImageMagick License | معالجة دفعات صور من سطر الأوامر. |

## التنصيب

```bash
python -m pip install rembg Pillow
```

## الاستخدام

```bash
# إزالة خلفية صورة أو مجلد
bash templates/06_remove_bg.sh work/cover.png

# تحويل وضغط دفعة صور
magick mogrify -resize 1080x1080^ -gravity center -extent 1080x1080 -quality 88 work/img/*.jpg
```

## ملاحظات
- ComfyUI محتاج كارت شاشة لجودة عالية؛ على CPU بيشتغل بس بطيء. لو الجهاز من غير كارت، الأسرع إنك تستخدم InvokeAI بموديل خفيف أو تجهّز الصور من أدوات تانية.
- كل موديلات الصور مفتوحة ومجانية، بس راجع رخصة الموديل نفسه على Hugging Face قبل الاستخدام التجاري.
