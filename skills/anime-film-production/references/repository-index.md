# Anime Film Production: Repository Index

تم إجراء تدقيق أولي عن بُعد عبر GitHub في 2026-12-10. هذا التدقيق يثبت وجود المستودعات وقراءة README وبعض مسارات المصدر فقط؛ لا يثبت تنزيلها محلياً أو تثبيت اعتمادياتها أو نجاح الرندر.

| Repository | Confirmed purpose and facts | License / caution | Next checks |
|---|---|---|---|
| [noroi-iwai](https://github.com/ChetasLua/noroi-iwai) | فيلم fan anime مدته 114 ثانية ضمن عالم Jujutsu Kaisen. يوجد `tools/film.py` و`tools/events.py` و`audio/voice.mjs` و`audio/band.mjs`. README يطلب Node 24+ وبيئة micromamba/Python 3.12. | لا توجد رخصة معلنة في بيانات GitHub؛ الشخصيات والعالم مملوكان لأصحاب الحقوق. | تحقق من كامل خيارات CLI. المصدر الذي تمت قراءته يبيّن `--jobs` و`--only` و`--assemble` و`--crf`. راجع واجهة voice الفعلية قبل تمرير `--all 4`. |
| [don-film](https://github.com/ChetasLua/don-film) | فيلم fan anime مدته 106 ثوانٍ ضمن عالم One Piece. README يذكر Python/OpenCV/Cairo/Numba وNode 24+، وأوامر توليد اللقطات والصوت والتجميع. | لا توجد رخصة معلنة؛ غير تجاري بحسب README، والشخصيات والعالم لأصحاب الحقوق. | تحقق من وجود كل سكربت وخياراته في HEAD الحالي، ثم اختبر لقطة واحدة. |
| [go-satori](https://github.com/ChetasLua/go-satori) | فيلم fan anime مدته 118 ثانية ضمن عالم Dragon Ball. README يشرح توليد الصور/الأحداث/الصوت وتجميع MP4. | لا توجد رخصة معلنة؛ الشخصيات والعالم لأصحاب الحقوق. | افحص `tools/still.py` و`tools/film.py` و`tools/events.py` وواجهات audio قبل التشغيل. |
| [agent-demos](https://github.com/RezAIT00/agent-demos) | مجموعة prompts ومخرجات لوكلاء البرمجة؛ يوجد المسار الذي ذكره المستخدم `prompts/worlds-within-worlds` بالفعل. README يعرض أيضاً أمثلة أنمي ومشاهد مؤثرة. بعض العروض تعمل من المتصفح دون build محلي. | لا توجد رخصة معلنة في بيانات GitHub؛ لا تفترض حق إعادة استخدام ملفات prompts أو المخرجات. | اقرأ README وprompt المحدد وافحص أصوله واعتماديات العرض قبل التشغيل أو النسخ. |
| [blender-film-making](https://github.com/manfye/blender-film-making) | مجموعة مهارات لصناعة أفلام قصيرة عبر Python وBlender headless وCycles وFFmpeg. README يذكر Blender 4.2+ وFFmpeg، وثلاث مهارات موجودة فعلياً تحت `.claude/skills/`: `start-blender-film`, `blender-film-making`, `blender-film`. | MIT License حسب بيانات GitHub. | راجع كل SKILL.md والسكربتات قبل نقل/تثبيت المهارات. لا تفترض أن `npx skills add` هو مدير المهارات المناسب قبل فحص CLI. |

## نتائج تدقيق مهمة
- أوامر المستخدم ليست كتلة تنفيذ مضمونة. على سبيل المثال، `noroi-iwai/tools/film.py` الحالي يعلن `--jobs`, `--only`, `--assemble`, `--crf`، ويشغّل `tools/render.py` داخلياً. كما أن ترويسة `audio/voice.mjs` تصف التشغيل الافتراضي و`--lead`، لذلك يجب فحص parser أسفل الملف قبل استخدام `--all 4`.
- مستودعات noroi-iwai وdon-film وgo-satori هي أعمال fan مرتبطة بعوالم أنمي محمية. لا تستخدم شخصياتها أو شعاراتها أو أصولها في فيلم تجاري أو تنسخ الكود منها إلا بعد التحقق من الإذن والرخصة. الأفضل استخدام هندسة الإنتاج العامة فقط مع قصة وشخصيات وأصول أصلية.
- لا تنسخ مستودعات upstream كاملة إلى هذا المشروع. افحصها في مساحة معزولة واحترم الرخصة.
- لا تدّعِ نجاح clone أو install أو render بناءً على قراءة GitHub فقط. سجل SHA للنسخة، وقت التدقيق، الرخصة، المتطلبات، نتائج الاختبار وأدلة الإخراج لكل مشروع.
- عند تعذر الشبكة أو الأدوات، سجلها كخطوة غير منفذة ولا تحولها إلى نجاح افتراضي.
