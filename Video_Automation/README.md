# Video_Automation — المونتاج البرمجي والترجمة والإنتاج

## الأدوات

| الأداة | الرخصة | الوظيفة |
|---|---|---|
| [FFmpeg](https://github.com/FFmpeg/FFmpeg) | LGPL-2.1+ / GPL-2.0+ | المحرك الأساسي: قص، دمج، ترجمة محروقة، معايرة صوت. |
| [MoviePy](https://github.com/Zulko/moviepy) | MIT | مونتاج ببايثون. |
| [ffmpeg-python](https://github.com/kkroening/ffmpeg-python) | Apache-2.0 | أوامر FFmpeg ببايثون. |
| [ffsubsync](https://github.com/smacke/ffsubsync) | MIT | مزامنة الترجمة مع الصوت. |
| [Subtitle Edit](https://github.com/SubtitleEdit/SubtitleEdit) | MIT | تحرير وترجمة SRT. |
| [MoneyPrinterTurbo](https://github.com/harry0703/MoneyPrinterTurbo) | MIT | خط إنتاج شورتس كامل. |
| [ShortGPT](https://github.com/RayVentura/ShortGPT) | MIT | أتمتة شورتس. |

## التنصيب

```bash
# FFmpeg: نزّل build ويندوز وحط مجلد bin في PATH
python -m pip install moviepy ffmpeg-python
```

## الاستخدام

```bash
# صور + تعليق صوتي → فيديو 1080×1920
bash templates/07_images_to_video.sh work/images work/voice.wav

# حرق الترجمة + معايرة الصوت
bash templates/05_burn_subtitles.sh work/draft.mp4 work/voice.srt
```

## إعداداتنا الثابتة
- الشورتس: 1080×1920، 30 إطار، H.264 + AAC، `+faststart`.
- الصوت: معايرة `loudnorm=I=-16:TP=-1.5:LRA=11` (معيار يوتيوب).
- الترجمة: SRT منفصل + نسخة محروقة للشورتس.
