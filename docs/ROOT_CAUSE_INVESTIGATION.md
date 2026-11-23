# خطة التحقيق في اختلاف قياس النص وعرضه

**المستودع:** `Xhdkxnnd/exam-editor-pro`  
**Pull Request:** [#27 — Diagnostic: isolate direct RenderParagraph and TextPainter parity](https://github.com/Xhdkxnnd/exam-editor-pro/pull/27)  
**فرع التحقيق:** `phase-2/textpainter-parity-isolation`  
**آخر تحديث:** 2026-11-22 — بعد نجاح CI Run #705

## هدف التحقيق

تحديد السبب الجذري لاختلاف التفاف الكلمات ومواضع علامات الترقيم بين قياس النص في `QuestionLayout.measureHeight()` وبين العرض الفعلي بواسطة `RenderParagraph`.

هذه خطة تحقيق للوصول إلى السبب، وليست مجرد قائمة اختبارات. لا يُعتمد أي عامل بوصفه السبب إلا بعد عزله وإثبات أن تصحيحه يزيل الاختلاف.

## قواعد التحقيق

1. العمل داخل PR #27 وفرع التحقيق ما لم يُتفق صراحةً على غير ذلك.
2. عدم تعديل كود الإنتاج أثناء مرحلة التشخيص.
3. عدم دمج PR قبل ظهور الأدلة وتحديد السبب ومراجعة النتائج.
4. التمييز بين الاختبار الذي أُعدّ والاختبار الذي نُفّذ واجتاز فعلاً.
5. لا يُغلق أي طور إلا بعد استيفاء شروط إغلاقه.
6. قد نضيف حالات اختبار إذا كشفت النتائج عن عامل جديد.

## المراحل الثماني

### المرحلة 1 — سلامة أدوات التحقيق والاختبارات

**الغرض:** التأكد من أن الاختبار التشخيصي والبنية وبيئة CI تعمل، حتى تكون النتائج اللاحقة موثوقة.

الفحوص:
- سلامة صياغة Dart.
- نجاح `flutter analyze` دون أخطاء أو ملاحظات تمنع اجتياز CI.
- تنفيذ مجموعة الاختبارات التشخيصية فعلياً.
- التحقق من إعداد التطبيق والثيم والخطوط والقيود المستخدمة في الاختبار.
- التأكد من التقاط `RenderParagraph` الصحيح ومن أن القياسات مأخوذة من عنصر العرض المقصود.

**شرط الإغلاق:** نجاح Analyze وتشغيل الاختبارات التشخيصية، مع التأكد من أن القياسات تُلتقط من العناصر الصحيحة.

**التقدم الحالي:**
- أُنشئ اختبار المقارنة التشخيصي.
- اكتُشف خطأ قوس إغلاق في الاختبار وأُصلح في commit `ba4658d6df62769d3a9fcf50015f075537410524`.
- CI على هذا commit: فشل في خطوة Analyze بسبب 21 ملاحظة lint من نوع `prefer_interpolation_to_compose_strings` في ملف الاختبار. لم تُنفّذ خطوة Test ولا بناء APK لأنها تخطّت بعد فشل Analyze.
- لذلك لم تُغلق المرحلة بعد، ولم تُستخرج نتائج المقارنة الفعلية.

### المرحلة 2 — مطابقة القياس مع العرض الفعلي

**الغرض:** تحديد ما إذا كان الاختلاف ناتجاً من إعدادات القياس الحالية أو من طريقة العرض.

المقارنة بين ثلاث طبقات:
1. `RenderParagraph` الفعلي بوصفه مرجع العرض.
2. `TextPainter` أُعيد بناؤه بإعدادات `RenderParagraph` نفسها، بوصفه تحققاً من صلاحية المقارنة.
3. `TextPainter` المستخدم حالياً في `QuestionLayout.measureHeight()`.

المقاييس:
- عدد الأسطر.
- ارتفاعات الأسطر وحدودها.
- مواضع الكلمات وعلامات الترقيم.
- حدود النص ومواقع الالتفاف.

**شرط الإغلاق:** إثبات تطابق المقارن المرجعي المعاد بناؤه مع العرض الفعلي أولاً؛ ثم توثيق فروق القياس الحالي بدقة. لا يُستنتج سبب من مقارنة غير مرجعية.

**التقدم الحالي:** أُعدّت بنية المقارنة في الاختبار، لكن لم تُحلّل نتائج الإحداثيات بعد.

### المرحلة 3 — تحليل التفاف الكلمات وعلامات الترقيم

**الغرض:** تحديد موضع ظهور الفرق وطبيعته.

الحالات المستهدفة:
- الكلمات العربية والإنجليزية والمختلطة.
- انتقال الكلمات بين الأسطر.
- الفواصل العربية والإنجليزية، والنقاط، والنقطتان، والفاصلة المنقوطة.
- الأقواس وعلامات الاقتباس.
- الاستفهام والتعجب.
- النسب والأرقام والرموز.
- المسافات قبل العلامات وبعدها وعند نهاية السطر.

**شرط الإغلاق:** وجود تقرير يحدد العناصر التي اختلف موضعها، واتجاه الفرق، والحالات التي يتكرر فيها.

**التقدم الحالي:** حُدد نطاق الكلمات والعلامات المطلوب فحصها، لكن لم يبدأ تحليل النتائج الفعلية.

### المرحلة 4 — فحص الخطوط وإعدادات النص

**الغرض:** اختبار ما إذا كانت خصائص الخط أو وراثة الثيم تسبب اختلاف القياس.

العوامل:
- `fontFamily` والخط الفعلي المستخدم.
- وراثة `ThemeData` و`TextTheme`.
- `fontSize` و`fontWeight` و`fontStyle`.
- `letterSpacing` و`wordSpacing` إن استُخدما.
- `height`.
- `TextScaler`.
- `StrutStyle`.
- `TextHeightBehavior`.

**شرط الإغلاق:** اختبار كل عامل مؤثر بصورة معزولة وتوثيق أثره على الفروق.

**الحالة:** لم يبدأ الفحص.

### المرحلة 5 — فحص الأبعاد والمساحات والقيود

**الغرض:** استبعاد أخطاء العرض المتاح والقيود الهندسية.

العوامل:
- عرض الحاوية الفعلي.
- `Padding` و`Margin`.
- `BoxConstraints` وقيود `minWidth/maxWidth).
- عرض الشاشة وكثافة العرض.
- حجم النص.
- قيود الارتفاع وعدد الأسطر.
- أي اختلاف بين العرض الذي يصل إلى القياس والعرض الذي يصل إلى عنصر العرض.

**شرط الإغلاق:** إثبات ما إذا كانت القيود والمساحات متطابقة في القياس والعرض، وتحديد أثر أي فرق.

**الحالة:** لم يبدأ الفحص.

### المرحلة 6 — فحص اتجاه النص العربي والمختلط

**الغرض:** التحقق من تأثير خوارزمية الاتجاه ثنائي اللغة والتشكيل البصري للنص.

الحالات:
- RTL خالص.
- LTR خالص.
- عربي مع إنجليزي.
- أرقام داخل نص عربي.
- أقواس تحيط بنص إنجليزي.
- علامات ترقيم بين مقاطع مختلفة الاتجاه.
- كلمات لاتينية في بداية السطر أو نهايته.
- النسب والرموز.
- علامات الترقيم عند التفاف السطر.

**شرط الإغلاق:** إعادة إنتاج أي اختلاف متعلق بالاتجاه وعزله عن عوامل الخط والعرض الأخرى.

**الحالة:** لم يبدأ الفحص.

### المرحلة 7 — عزل السبب الجذري وإثباته

**الغرض:** تحديد الجاني، لا مجرد رصد ارتباط محتمل.

المنهج:
1. إعادة إنتاج المشكلة بأقل نص وحالة ممكنة.
2. تغيير عامل واحد في كل مرة.
3. مقارنة النتائج قبل التغيير وبعده.
4. اختبار العامل منفرداً.
5. إعادة العامل إلى حالته السابقة للتحقق من عودة الاختلاف عند الاقتضاء.
6. تحديد أقل تعديل إنتاجي يعالج السبب.

**شرط الإغلاق:** دليل قابل للتكرار يثبت أن عاملاً محدداً أو مجموعة عوامل محددة هي السبب الجذري.

**الحالة:** لم تبدأ.

### المرحلة 8 — التحقق النهائي واختبارات الانحدار

**الغرض:** التأكد من أن الإصلاح يعالج السبب ولا يسبب خللاً جديداً.

الفحوص:
- إعادة جميع اختبارات التشخيص.
- إعادة حالات T05-02 وT05-03 على أحجام الخطوط والعروض المعتمدة.
- تغطية النص العربي والإنجليزي والمختلط وعلامات الترقيم.
- مقارنة عدد الأسطر والارتفاعات والإحداثيات.
- التأكد من عدم تضرر الأسئلة والحالات الأخرى.
- تشغيل مجموعة الاختبارات الكاملة وCI.
- مراجعة التغييرات قبل اتخاذ قرار الدمج.

**شرط الإغلاق:** نجاح الاختبارات ذات الصلة وCI، وتوثيق عدم وجود انحدار، ومراجعة النتائج قبل أي دمج.

**الحالة:** لم تبدأ.

## سجل الاختبار التشخيصي الحالي

الاختبار:
`test/engine_poc/question_layout_word_punctuation_offset_parity_test.dart`

مصفوفة الحالات المقصودة:
- النصان: T05-02 وT05-03.
- حجما الخط: 15 و18.
- العرضان: 441 و437.
- المجموع: 8 حالات اختبار (2 × 2 × 2).

المقارنة تشمل العرض الفعلي، ومرجع `TextPainter` المعاد بناؤه من خصائص العرض، والقياس الحالي.

**نتائج CI Run #705:** في الحالات الثماني لمصفوفة الاختبار، أظهرت سجلات فحص مواضع الكلمات والترقيم 57 probe إجمالاً: T05-02 = 28 وT05-03 = 29. كان `currentDiffs` مساوياً لعدد probes في كل حالة (28/28 أو 29/29)، بينما كان `exactDiffs=0` في الحالات الثماني. أي إن مسار القياس الحالي اختلف هندسياً عن `RenderParagraph` في جميع probes المسجلة، بينما تطابق المرجع المعاد بناؤه من إعدادات العرض معه. هذه نتيجة تشخيصية أولية؛ يلزم تحليل الإحداثيات التفصيلية لتوصيف اتجاه الفروق وسببها، ولا تثبت وحدها السبب الجذري.

## لوحة التقدم الحالية

| المرحلة | الحالة |
|---|---|
| 1. سلامة أدوات التحقيق والاختبارات | **مغلقة** — Analyze ناجح، 59 اختباراً ناجحاً، Build ورفع APK ناجحان؛ تحقق التقاط RenderParagraph الصحيح |
| 2. مطابقة القياس والعرض | قيد التحليل — المرجع المطابق يطابق العرض؛ القياس الحالي مختلف في 57/57 probes |
| 3. التفاف الكلمات والترقيم | قيد التحليل — نتائج probes متاحة؛ توصيف الإحداثيات واتجاه الفروق لم يكتمل |
| 4. الخطوط وإعدادات النص | لم تبدأ |
| 5. الأبعاد والمساحات والقيود | لم تبدأ |
| 6. اتجاه النص العربي والمختلط | لم تبدأ |
| 7. عزل السبب الجذري وإثباته | لم تبدأ |
| 8. التحقق النهائي واختبارات الانحدار | لم تبدأ |

**عدد المراحل المغلقة بالكامل: 1 من 8.** المرحلة الأولى أُغلقت بعد اجتياز شرطها في CI Run #705. لا يُحتسب إعداد الاختبارات أو ظهور نتيجة جزئية إغلاقاً للمراحل الأخرى؛ ولا تُغلق أي مرحلة إلا بعد استيفاء شرطها المحدد.

## آخر دليل CI مسجل

- Workflow run: [#705 / 45025737177](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45025737177)
- Branch: `phase-2/textpainter-parity-isolation`
- Commit: `529af572ab0bbeb043c5c61ec556f3ec4768ea15`
- Analyze: نجح — `No issues found!`.
- Test: نجح — `59 tests passed`.
- Release APK: نجح `assembleRelease`.
- Artifact: `professional-exam-editor-apk`، الحجم 33,640,929 bytes، SHA-256: `40e5c567bb83a2b122526cb9061a20284cb1f4c062e8cfdc98b01850e532cbe9`.
- نتائج offset probes: T05-02 = 28/28 current diffs و0 exact diffs؛ T05-03 = 29/29 current diffs و0 exact diffs؛ وتكرر ذلك في الحالات الثماني.
- Job log verified: Analyze، Test، Build، ورفع artifact جميعها اكتملت بنجاح.

## الخطوة التالية

المرحلة الأولى مغلقة. نواصل داخل PR #27 دون تعديل كود الإنتاج أو دمج الفرع: تحليل سجلات الإحداثيات التفصيلية للـ57 probes، وتحديد طبيعة اختلاف مواضع الكلمات وعلامات الترقيم بين القياس الحالي والعرض الفعلي. لا يُعلن السبب الجذري قبل عزل العامل وإثباته.

## تحليل إحداثيات Run #705 — تصنيف أولي للخطوتين 3 و4 (2026-11-22)

تمت إعادة قراءة سجلات Job #137218250005 واستخراج سجلات offset وربطها بحالات الاختبار الثماني. كل fixture يحتوي 28 أو 29 probe، وقد تكررت probes نفسها عبر أحجام الخطوط والعروض الثمانية؛ لذلك توجد 57 probe فريدة و228 نتيجة probe عبر المصفوفة (28×4 + 29×4).

### تعريف التصنيفات الكمية
- فرق رأسي: اختلاف حدّي أعلى/أسفل TextBox الحالي عن RenderParagraph.
- فرق أفقي: اختلاف الحد الأيسر أو الأيمن بمقدار يتجاوز 0.01 نقطة.
- انتقال سطر محتمل: فرق رأسي في الحد الأعلى يتجاوز 10 نقاط (نصف تباعد السطر تقريباً في هذه الحالات). هذا مؤشر هندسي على انتقال العنصر لسطر مختلف، وليس حكماً سببياً نهائياً.
- تحديد متعدد الصناديق: تحديد كلمة/مقطع ينتج أكثر من TextBox بسبب المقاطع ثنائية الاتجاه؛ لا يُعد خطأ بحد ذاته.
- اختلاف عدد الصناديق: عدد الصناديق في القياس الحالي لا يساوي عددها في العرض.

### جدول التصنيف حسب الحالة

| Fixture | Font | Width | Probes | Vertical diffs | Horizontal diffs | Candidate line shifts | Multi-box selections | Box-count mismatches |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| T05-02 | 15 | 441 | 28 | 28 | 12 | 0 | 1 | 0 |
| T05-02 | 15 | 437 | 28 | 28 | 12 | 0 | 1 | 0 |
| T05-02 | 18 | 441 | 28 | 28 | 11 | 0 | 1 | 0 |
| T05-02 | 18 | 437 | 28 | 28 | 11 | 0 | 1 | 0 |
| T05-03 | 15 | 441 | 29 | 29 | 12 | 0 | 6 | 0 |
| T05-03 | 15 | 437 | 29 | 29 | 20 | 6 | 6 | 0 |
| T05-03 | 18 | 441 | 29 | 29 | 19 | 0 | 6 | 0 |
| T05-03 | 18 | 437 | 29 | 29 | 19 | 0 | 6 | 0 |
| **Total** | — | — | **228** | **228** | **116** | **6** | **28** | **0** |

> إجمالي النتائج عبر الحالات الأربع لكل fixture هو 112 لـT05-02 و116 لـT05-03، أي 228 نتيجة عبر المصفوفة كاملة. أعداد الفروق الرأسية/الأفقية متداخلة وليست فئات منفصلة قابلة للجمع.

### ملاحظات مستخلصة
1. ظهر فرق رأسي في جميع نتائج الـ228 probe؛ لذلك الانحراف الرأسي ثابت الوجود في مصفوفة الاختبار.
2. ظهر فرق أفقي في 116 من 228 نتيجة. يتركز في المقاطع اللاتينية والمختلطة وعلامات الترقيم، مع فروق أقل أو معدومة في كثير من الكلمات العربية الخالصة.
3. ظهرت ست حالات انتقال سطر محتمل في حالة واحدة فقط: T05-03، حجم 15، عرض 437. العناصر هي: الكلمة «ثم»، والمقطع bien."، والكلمة «مع»، والكلمة «النسبة»، وعلامتا النقطة والاقتباس عند الإزاحتين 55 و56. فرق الموضع الرأسي يقارب تباعد سطر واحد، مع تغير أفقي كبير.
4. ظهرت 28 عملية تحديد متعددة الصناديق عبر المصفوفة (1 في كل حالة T05-02 و6 في كل حالة T05-03). عدد الصناديق في القياس الحالي يساوي عددها في RenderParagraph في جميع الحالات؛ لم يُرصد اختلاف في عدد الصناديق.
5. عدد probes الخاصة بعلامات الترقيم هو 3 في T05-02 و11 في T05-03 لكل حالة. الفروق الرأسية موجودة في جميعها؛ والفروق الأفقية في 46 من أصل 56 نتيجة ترقيم عبر الحالات الثماني.
6. في كل حالة ظل exactDiffs=0؛ أي إن TextPainter المعاد بناؤه من إعدادات RenderParagraph يطابق العرض، بينما القياس الحالي لا يطابقه.

### حدود الاستنتاج والخطوة التالية
هذا تصنيف هندسي للسجلات، وليس إثباتاً للسبب الجذري. لا يثبت وحده أن الخط أو letterSpacing أو اتجاه النص هو السبب. كما أن تعدد TextBoxes لا يعني وجود خلل في bidi. الخطوة التالية هي بناء جدول فروق كمي أدق لكل probe (Δtop/Δbottom/Δleft/Δright) ومقارنة النمط بين الكلمات العربية واللاتينية وعلامات الترقيم، ثم فحص سجلات إعدادات RenderParagraph وTextPainter وربط الانحراف بالمتغيرات المرشحة. لا تعديل على كود الإنتاج ولا دمج للـPR.

المصدر: CI Run #705، Job #137218250005، commit الاختبار 529af572ab0bbeb043c5c61ec556f3ec4768ea15.
## Detailed per-probe coordinate delta table — Run #705 (2026-11-22)

The raw CI offset records were parsed into a machine-readable table: [offset_probe_deltas_run705.csv](offset_probe_deltas_run705.csv). It contains **228 probe-results** across the eight fixture/font/width combinations and **262 box-level rows** because multi-box selections are retained as separate ordered rows (box_index 1..N). No multi-box range was collapsed into a bounding rectangle.

For each corresponding box, deltas are calculated as current measurement painter minus RenderParagraph:
- Δtop = current.top − render.top
- Δbottom = current.bottom − render.bottom
- Δleft = current.left − render.left
- Δright = current.right − render.right

| Script class | Probe-results |
|---|---:|
| Arabic | 108 |
| Latin | 56 |
| punctuation | 56 |
| other | 8 |

The parser found 228/228 probe records and 262/262 corresponding box pairs; no parse failures or box-count mismatches. The six previously flagged candidate line reassignments remain confined to T05-03, font 15, width 437. Their large horizontal deltas are retained literally in the CSV; they must be interpreted as changed line/visual-position assignment, not as ordinary small glyph-boundary drift. Logged coordinates are rounded to one decimal place, so the deltas cannot support precision finer than the source log.

**Interpretation limit:** this table quantifies the displacement but does not identify its cause. The current-vs-render delta is not itself evidence that a particular font, spacing, directionality, or constraint setting is responsible. PR #27 remains draft/open/unmerged; no production code was changed.

Source: Run #705 / Job #137218250005, test commit `529af572ab0bbeb043c5c61ec556f3ec4768ea15`.

## Source-to-diagnostic configuration correlation — controlled screen prepared (2026-11-22)

Read-only inspection of the current diagnostic branch confirms two measurement/render configuration discrepancies in the production question path:

1. **Font family:** `lib/app/exam_editor_app.dart` declares `fontFamily: 'Arial'` in both light and dark `ThemeData`. The question widget in `_elementContent()` supplies a `TextStyle` without `fontFamily`, so its `Text` inherits the ambient theme family. In contrast, `QuestionLayout.measureHeight()` constructs a standalone `TextPainter` with a `TextSpan` style specifying size, height, weight, and style, but no `fontFamily`. This is a verified configuration mismatch in the production source path and is consistent with the omission in the Run #705 manual-painter diagnostic. It remains a candidate contributor until a controlled CI comparison shows its effect.

2. **Available width:** the question element is positioned at width `_questionWidth = 475`. Its parent `Container` applies horizontal padding `5 * scale` on both sides, and the question widget applies another `14 * scale` on both sides. At the diagnostic page scale of 1, the actual text width is therefore 475 − 10 − 28 = **437**. `_measureQuestionHeight()` instead passes `_questionWidth - 34 = 441` to `QuestionLayout.measureHeight()`. This is a verified 4-unit width mismatch. Run #705's eight-case matrix varied width, but used the same width for the rendered widget and manual painter in each case; it did not model this production 441-measure / 437-render pairing.

### Next controlled diagnostic

Added `test/engine_poc/question_layout_config_factorial_test.dart` on the diagnostic branch (commit `440cb2509bad36adde441c317855e0be65cf51a0`). It holds the rendered paragraph at width 437 with the app's Arial theme and screens a 2×2 factorial matrix:

- Font family omitted vs explicitly set to Arial.
- Painter width 441 vs 437.

The four variants are: (A) no font family / 441, matching the current measurement configuration; (B) Arial / 441, isolating font family; (C) no font family / 437, isolating width; and (D) Arial / 437, matching both render inputs. The live RenderParagraph reconstruction is retained as a positive control. The test reports line count, height delta, and per-probe selection-box differences for T05-02/T05-03 at font sizes 15/18. It changes no production source.

**Execution status:** the test file is committed and verified on the PR head, but no CI run for commit `440cb2509bad36adde441c317855e0be65cf51a0` is currently visible in the Actions run list. The available GitHub integration exposes workflow reads and reruns, but no workflow-dispatch operation; rerunning Run #705 would execute its old commit and would not validate this test. Therefore the factorial results are **pending CI**, not evaluated.

### Current inference

Font-family inheritance and available text width are both confirmed source-level mismatches. Neither is yet proven to be the root cause of the observed punctuation displacement, and their individual or combined effects have not yet been measured. Do not modify `QuestionLayout` or any production file until the factorial test has run and its numerical output has been reviewed.

Production source remains unchanged. PR #27 remains draft/open/unmerged.


---

## تحديث التحقيق — 2026-11-22 (يتقدم على الحالات السابقة أعلاه)

هذا القسم هو أحدث سجل للحالة، ويُقرأ مع المراحل الثماني وقواعد عدم تعديل الإنتاج الواردة أعلاه.

### الأدلة المنفذة

1. **اختبار العوامل (Run #716):** نجح CI على commit `57b8b65c2f161cb14308955f1e317bc434008ef4` في [Run #716](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45046029139). مقارنة Arial/بدون Arial لم تُظهر أثراً واضحاً مستقلاً للخط في المصفوفة المنفذة. تقليل العرض من 441 إلى 437 حسّن التطابق جزئياً لكنه لم يزل جميع الفروق؛ لذلك لا يُعلن الخط ولا العرض منفرداً سبباً جذرياً من هذه النتيجة.
2. **اختبار العرض المنفرد (Run #719):** نجح CI في [Run #719](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45048548573)، مع نجاح Analyze وTest وBuild ورفع APK (71 اختباراً ناجحاً). اختبار `question_layout_width_only_isolation_test.dart` أظهر عند 437 تطابقاً هندسياً في الحالات T05-02 وT05-03 عند حجمي الخط 15 و18: صفر فروق أفقية ورأسية وشكلية، وصفر في maxDx/maxDy. بقيت فروق عند العروض الأكبر. هذه نتيجة لاختبار العزل المحدد، وليست وحدها إثباتاً نهائياً لمسار الإنتاج الكامل.
3. **تتبّع مصدر العرض:** تمت مراجعة `exam_editor_page.dart` وتحديد الحسابين:
   - عرض السؤال الأساسي: 475.
   - مسار القياس يخصم 34، فيمرر 441 إلى `QuestionLayout.measureHeight()`.
   - مسار العرض يخصم 10 من الحشو الخارجي (5 + 5) و28 من الحشو الداخلي (14 + 14)، فيتبقى 437 لـ`RenderParagraph`.
   - الفجوة الحسابية بين العرضين = 4 وحدات.
   هذا يثبت وجود عدم تطابق في مصدر العرض بين مسار القياس ومسار العرض، لكنه لا يثبت أن هذا وحده يفسر كل فروق الكلمات والترقيم أو الانحراف الرأسي.
4. **اختبار تتبع المصدر الجديد:** أُضيف `test/engine_poc/question_layout_width_provenance_test.dart` على فرع التحقيق. commit الإنشاء `405367116efec7b9fd335e6d122ba33fd096c5ad`، ثم تصحيح حساب العرض في `032cdc5bf33ec43e722494bdd68a955d7ff9f4ee`. الاختبار يعيد بناء سلسلة Widgets المماثلة للإنتاج، ويلتقط `RenderParagraph.constraints.maxWidth`، ويتحقق من 441 للقياس و437 للعرض، ويقارن المرشحين 441 و437 مع positive control مأخوذ من خصائص العرض. لا يغير أي ملف إنتاج.

### حالة التشغيل الأحدث

- [CI Run #720](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45050333340)
- الفرع: `phase-2/textpainter-parity-isolation`
- commit: `032cdc5bf33ec43e722494bdd68a955d7ff9f4ee`
- الحدث: `workflow_dispatch`
- الحالة عند آخر فحص: `in_progress`.
- خطوة إعداد Flutter كانت قيد التنفيذ؛ لم تبدأ بعد خطوات Analyze وTest وBuild APK. لذلك نتائج اختبار provenance **معلّقة** ولا يجوز وصف الاختبار بأنه ناجح أو فاشل بعد.

### تحديث لوحة المراحل الثماني

| المرحلة | الحالة المحدثة |
|---|---|
| 1. سلامة أدوات التحقيق والاختبارات | مغلقة سابقاً وفق دليل CI المسجل |
| 2. مطابقة القياس والعرض | قيد التحليل؛ ثبت فرق العرض 441 مقابل 437، واختبار provenance ينتظر نتيجة CI |
| 3. تحليل التفاف الكلمات وعلامات الترقيم | قيد التحليل؛ اختبار العرض المنفرد أعطى تطابقاً عند 437 في fixtures المحددة، لكن تحليل كل الفروق ومسار الإنتاج لم يُغلق |
| 4. الخطوط وإعدادات النص | لم تبدأ كمرحلة مستقلة؛ المقارنة السابقة لا تثبت الخط سبباً |
| 5. الأبعاد والمساحات والقيود | دليل مصدر قوي على فجوة 4 وحدات؛ ينتظر اختبار provenance التنفيذ والتقييم |
| 6. اتجاه النص العربي والمختلط | لم تبدأ |
| 7. عزل السبب الجذري وإثباته | لم تبدأ؛ لا يوجد سبب جذري معتمد |
| 8. التحقق النهائي واختبارات الانحدار | لم تبدأ |

**المحصلة:** المرحلة الأولى فقط مغلقة بالكامل. المرحلتان 2 و3 و5 قيد التحقيق/التحليل، ولا يُحتسب اكتشاف الفجوة الهندسية إغلاقاً لأي منها.

### الإجراء التالي

انتظار اكتمال Run #720، ثم فحص Analyze وTest وسجلات `production-width-candidate` لكل من T05-02 وT05-03 وحجمي الخط 15 و18. يجب التحقق من positive control، وقيود العرض الفعلية 437، ومدخل القياس 441، وثبات التكرار، ومقارنة فروق 441 مقابل 437. إذا أزال 437 الفروق في الاختبار الإنتاجي المحاكى، يعاد اختبار العامل منفرداً قبل أي استنتاج سببي. إذا بقيت فروق، يستمر التحقيق في العوامل الأخرى.

**القيود لا تزال نافذة:** لا تعديل لكود الإنتاج، لا دمج إلى `main`، ولا إعلان سبب جذري قبل إعادة الاختبار المنفرد والحصول على دليل قابل للتكرار. PR #27 يبقى مفتوحاً وغير مدموج.


## Run #720 completed — 2026-11-22

- CI [Run #720](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45050333340) completed with conclusion **success** on `phase-2/textpainter-parity-isolation`, head `032cdc5bf33ec43e722494bdd68a955d7ff9f4ee`.
- Analyze, Test, Build APK and Upload APK all passed; test log reports **75 tests passed**.
- The production-width provenance test passed its assertions, including the RenderParagraph-derived positive control and repeatability of the two candidate Painter runs. It confirms `renderConstraint=437`, `measurementArgument=441`, `gap=4` for all four fixture/font-size combinations.
- Candidate comparison (441 -> 437) in the production-mirroring test:
  - T05-02 / 15: horizontal diffs 29 -> 14; vertical diffs remain 29; maxDx 10.250 -> 6.250; maxDy 1.688 unchanged.
  - T05-02 / 18: horizontal diffs 29 -> 13; vertical diffs remain 29; maxDx 9.500 -> 5.500; maxDy 2.025 unchanged.
  - T05-03 / 15: horizontal diffs 36 -> 32; vertical diffs remain 36; maxDx 416.250 -> 420.250; maxDy 20.313 unchanged. This large horizontal maximum is associated with a mixed-direction/reflow probe and should not be interpreted as a simple 4-unit shift.
  - T05-03 / 18: horizontal diffs 37 -> 32; vertical diffs remain 37; maxDx 7.000 -> 3.000; maxDy 2.025 unchanged.
  - Line counts and measured height deltas remained unchanged for all four cases; shapeDiffs=0.
- **Interpretation:** reducing the candidate width to 437 improves some horizontal measurements, but does not produce parity in this production-mirroring test. The remaining vertical differences and residual horizontal differences mean width mismatch alone is not sufficient to explain the observed discrepancy.
- Inspection of the same test's RenderParagraph log shows effective inherited style attributes including Arial and letterSpacing 0.3, while the production-like TextPainter is constructed from a standalone TextSpan style that explicitly sets fontSize, height 1.45, weight and style but does not explicitly reproduce all inherited Theme/Text defaults. This is a concrete next isolation lead, not a proven cause. Do not assume that adding Arial alone resolves it; prior factorial evidence did not show a clear independent Arial effect.

### Revised next experiment

Keep the width fixed at 437 and use the effective RenderParagraph TextStyle as the reference. Add one-factor-at-a-time comparisons for inherited text attributes (beginning with letterSpacing and any other effective style fields confirmed by the RenderParagraph log), preserving direction, alignment, scaler, locale, strut, width basis and height behavior. Validate a positive control against RenderParagraph, then change one style factor per candidate and repeat each candidate to confirm deterministic output. Do not modify production code or declare a root cause until an isolated factor removes the residual differences and that factor passes a separate repeat test.

The root cause remains **UNCONFIRMED**. No production files changed and no merge to `main` occurred.


## Fixed-width inherited TextStyle isolation prepared — 2026-11-22

- Diagnostic test added: `test/engine_poc/question_layout_inherited_style_isolation_test.dart`.
- Test commit chain: `bd36ad72ad67e3962f4ac90ad27b6fa86b14f80d` (test added), followed by `03ad85f1af852eefac2767032d16b2a8cb3f14a1` and `a90101c52a38dbce5f29a1ead0919e4115737043` (probe-regex correction).
- Fixed candidate width: **437** for every style candidate; no 441-width candidate is included in this next style-isolation experiment.
- Fixtures/font sizes: T05-02 and T05-03, at 15 and 18.
- One-factor candidates: baseline with no inherited style field; `fontFamily` only; `letterSpacing` only; `textBaseline` only; `leadingDistribution` only.
- The test logs the effective RenderParagraph style, checks an exact-config positive control against RenderParagraph, compares word/punctuation selection boxes and line/height deltas, and repeats each candidate twice to verify deterministic geometry.
- Production source remains unchanged. PR #27 remains open and unmerged; `main` is untouched.

### Execution status

**Prepared, not yet executed in CI.** Run #720 tested commit `032cdc5bf33ec43e722494bdd68a955d7ff9f4ee`, which predates this diagnostic file; its 75 passing tests do not validate the new style-isolation test. No newer workflow run is currently available for commit `a90101c52a38dbce5f29a1ead0919e4115737043`. The new test must be run through Flutter CI before interpreting any candidate metrics.

### Next action

Dispatch Flutter CI for the current PR head `a90101c52a38dbce5f29a1ead0919e4115737043`. After completion, inspect Analyze and Test logs, then compare the five candidates across all four fixture/font combinations. If a single property reduces or removes the residual differences, run a separate confirmatory test with that property alone and repeat it before drawing any causal conclusion. If none does, continue to the next inherited style property found in the effective RenderParagraph style. Root cause remains **UNCONFIRMED**.


### Run #721 — analyzer caught a test-harness invocation error

- [Run #721](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45052277021) ran on the expected branch head `71db853d1fc4977023c6ae982b1962612b062868` and failed at **Analyze**.
- The analyzer reported two related argument errors at line 256 of the new diagnostic test: the second `_painter` call still passed the removed `fontSize` positional argument.
- This is a diagnostic-test source error, not evidence about text layout. Test execution, Build APK and artifact upload were skipped; no candidate geometry was measured.
- Corrected the duplicate invocation so both repeatability instances use the same `_painter(value, entry.value)` signature. Fix commit: `17bce727473815dfbf71cc7bb7899e8bf79e6c24`.
- Next: rerun Flutter CI on the corrected head. Do not interpret Run #721 as a style-isolation result. Root cause remains **UNCONFIRMED**; production remains untouched and no merge to `main`.


## Run #722 — fixed-width inherited TextStyle isolation results (2026-11-22)

- [CI Run #722](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45053564261) completed with conclusion **success** on `phase-2/textpainter-parity-isolation`, tested head `7c494ead3f4066f020658b2876029588774acc2a`.
- Analyze, Test, Build APK and Upload APK all passed; **79 tests passed**.
- The corrected style-isolation diagnostic executed all four fixture/font combinations. The RenderParagraph-derived positive control passed for every probe, and each candidate's two independently constructed TextPainters passed the repeatability assertions (0.001 tolerance).
- Actual effective RenderParagraph style logged by the test: `fontFamily=Arial`, `letterSpacing=0.25`, `textBaseline=alphabetic`, `leadingDistribution=even`, `height=1.45`; fixed render width = 437.
- The test candidate metrics are:

| Fixture / font | Candidate | Probe diffs | Horizontal diffs | Vertical diffs | Shape diffs | maxDx | maxDy |
|---|---|---:|---:|---:|---:|---:|---:|
| T05-02 / 15 | baseline | 28/28 | 14 | 29 | 0 | 6.250 | 1.688 |
| T05-02 / 15 | fontFamily only | 28/28 | 14 | 29 | 0 | 6.250 | 1.688 |
| T05-02 / 15 | letterSpacing only | 28/28 | 0 | 29 | 0 | 0.000 | 1.688 |
| T05-02 / 15 | textBaseline only | 28/28 | 14 | 29 | 0 | 6.250 | 1.688 |
| T05-02 / 15 | leadingDistribution only | 28/28 | 14 | 29 | 0 | 6.250 | 1.688 |
| T05-02 / 18 | baseline | 28/28 | 13 | 29 | 0 | 5.500 | 2.025 |
| T05-02 / 18 | fontFamily only | 28/28 | 13 | 29 | 0 | 5.500 | 2.025 |
| T05-02 / 18 | letterSpacing only | 28/28 | 0 | 29 | 0 | 0.000 | 2.025 |
| T05-02 / 18 | textBaseline only | 28/28 | 13 | 29 | 0 | 5.500 | 2.025 |
| T05-02 / 18 | leadingDistribution only | 12/28 | 13 | 0 | 0 | 5.500 | 0.000 |
| T05-03 / 15 | baseline | 29/29 | 32 | 36 | 0 | 420.250 | 20.313 |
| T05-03 / 15 | fontFamily only | 29/29 | 32 | 36 | 0 | 420.250 | 20.313 |
| T05-03 / 15 | letterSpacing only | 29/29 | 0 | 36 | 0 | 0.000 | 1.688 |
| T05-03 / 15 | textBaseline only | 29/29 | 32 | 36 | 0 | 420.250 | 20.313 |
| T05-03 / 15 | leadingDistribution only | 26/29 | 32 | 7 | 0 | 420.250 | 22.000 |
| T05-03 / 18 | baseline | 29/29 | 32 | 37 | 0 | 3.000 | 2.025 |
| T05-03 / 18 | fontFamily only | 29/29 | 32 | 37 | 0 | 3.000 | 2.025 |
| T05-03 / 18 | letterSpacing only | 29/29 | 0 | 37 | 0 | 0.000 | 2.025 |
| T05-03 / 18 | textBaseline only | 29/29 | 32 | 37 | 0 | 3.000 | 2.025 |
| T05-03 / 18 | leadingDistribution only | 25/29 | 32 | 0 | 0 | 3.000 | 0.000 |

- Line counts and height deltas were unchanged across candidates in each fixture/font case (`lineDelta=0`, `heightDelta=0.000`). Shape differences were zero throughout.
- **Interpretation (strictly scoped):**
  1. `letterSpacing` is a strong horizontal-parity factor in this harness: setting the effective value (0.25) alone removed all counted horizontal box-edge differences in all four cases. It did **not** remove vertical differences or all probe-level differences.
  2. `leadingDistribution` (effective value `even`) removed counted vertical differences in the two font-18 cases, but not T05-02/font-15; T05-03/font-15 retained 7 vertical differences and showed a larger maxDy (22.000). It is therefore not a universal explanation.
  3. `fontFamily=Arial` and `textBaseline=alphabetic` produced metrics identical to baseline in all four cases.
  4. No candidate achieved full geometry parity. In particular, `probeDiffs` remain nonzero for every candidate. The T05-03/font-15 large maxDx (420.250) persists in candidates other than letterSpacing-only and warrants probe-level inspection; do not interpret it as a simple uniform displacement.
- **Disposition:** this run validates the corrected diagnostic harness and provides evidence that inherited letter spacing explains the measured horizontal component in these fixtures. It does not prove that letter spacing is the sole cause of the production defect, and the vertical/probe residuals remain unresolved. No root cause is accepted.
- Eight-stage status: Stage 1 remains closed; Stage 4 is now actively being investigated but remains open; Stages 2 and 3 remain open because full parity has not been achieved; Stage 7 remains open and root cause is **UNCONFIRMED**. Stages 5 and 6 remain as previously recorded; Stage 8 has not started.
- **Next controlled experiment:** preserve width 437 and all other settings; test the effective `letterSpacing=0.25` alone in a separate production-mirroring/confirmatory case and repeat it. Separately investigate the residual vertical differences, including `leadingDistribution`, without combining factors prematurely. Inspect the T05-03/font-15 probe responsible for the extreme horizontal delta. Do not change production code or merge.
- Restrictions remain: no production source changes, no merge to `main`, PR #27 remains open/unmerged.


## Confirmatory production-mirroring test prepared — letterSpacing only (2026-11-22)

- Added `test/engine_poc/question_layout_letter_spacing_confirmation_test.dart` in commit `a69f40e3ef0e3d9e1ad796da3be02dfeb2f60bc7`; corrected its package import in commit `5f2d958944e75c5cf74aee635743542121c08602`.
- This is a diagnostic-only test. It reconstructs the production question widget width chain (475 element width minus 10 outer padding and 28 question padding = **437 RenderParagraph width**) and uses the same Arabic RTL/right-aligned question text style as the production question path.
- The baseline painter mirrors the actual `QuestionLayout.measureHeight` TextPainter configuration. The sole candidate change is explicit `letterSpacing=0.25`, sourced from the effective `RenderParagraph` style. No font family, baseline, leading distribution, line height, direction, alignment, strut, scaler, locale, or width factor is varied.
- Fixtures/font sizes: T05-02 and T05-03 at 15 and 18. For every case, the test checks the exact RenderParagraph-derived positive control, verifies the production helper's returned height against the reconstructed baseline painter, and repeats both baseline and candidate geometry independently.
- Horizontal and vertical box-edge differences, shape/probe differences, maxDx/maxDy, line counts and height changes are reported separately. Vertical differences are measured as residuals only; no vertical style property is changed in this experiment.
- CI has **not yet validated** this new test. Await a pull-request CI run for the corrected test head, then inspect Analyze/Test logs and every `letter-spacing-baseline` and `letter-spacing-candidate` record.
- Interpretation remains pending. Even if horizontal diffs reach zero again, that establishes only repeatable horizontal parity in these production-mirroring fixtures; vertical and probe residuals must be assessed separately. No root cause is declared.
- Restrictions: no production source changes, no merge to `main`; PR #27 remains open and unmerged.


## 22. Input-provenance experiment prepared before letterSpacing confirmation (2026-11-22)

The next experiment was deliberately redirected to answer the prior question first: are the inputs used by `QuestionLayout.measureHeight` the same as the effective inputs used by the live `RenderParagraph`, or do equal inputs still produce different layout?

- Added `test/engine_poc/question_layout_input_provenance_test.dart` on the investigation branch. Initial diagnostic commit `e780627f87d0f001a04240878457b600c2d69bc9`; width-provenance correction commit `9ed685166b4f62533cbb1f472a86aa1da545fe5f`.
- The test covers T05-02 and T05-03 at font sizes 15 and 18. It preserves the distinct production widths: the actual helper call uses `_questionWidth - 34` = 441 (for a 475-wide question), while the RenderParagraph receives 475 - 10 outer padding - 28 inner padding = 437. The helper is called with 441; the live render positive control uses 437.
- It records exact source/render text equality, UTF-16 lengths and Unicode code points; compares the production TextStyle against the effective root TextStyle exposed by `RenderParagraph`; records render constraints, direction, alignment, scaler, maxLines, locale, strut, text width basis and text-height behavior.
- It constructs a baseline painter using the current `QuestionLayout.measureHeight` configuration and a positive-control painter from the live RenderParagraph inputs. It reports line counts, height values and per-word/punctuation geometry deltas (horizontal and vertical separately).
- The RenderParagraph-derived painter must match the live render geometry before the production-vs-render comparison is interpreted. Text/style input mismatches are recorded, not force-corrected or treated as proof of causality.
- No candidate style mutation is made: specifically, this experiment does **not** add or vary `letterSpacing`, `leadingDistribution`, font family, or any other text property.
- **CI validation is pending.** No workflow run is currently associated with commit `e780627f87d0f001a04240878457b600c2d69bc9`. The test has been authored and committed, but has not yet been executed in CI.
- Decision gate: if text/style/configuration/width inputs differ, isolate the differing input(s) before investigating Flutter layout behavior. If the observable inputs match and the positive control still reproduces RenderParagraph, investigate differences in the TextPainter/RenderParagraph layout paths and any unobserved configuration. If the positive control fails, the comparison harness is invalid and no inference is allowed.
- The separate `letterSpacing=0.25` confirmation test remains on hold until this provenance test has passed and its logs have been reviewed.

Stage status is unchanged: Stage 1 closed; Stages 2 and 3 remain open; Stage 4 is active but open; Stage 7 remains open with root cause **UNCONFIRMED**. No production source changes. No merge to `main`. PR #27 remains open and unmerged.


## 23. Run #723 analyzer failure and diagnostic-only lint correction (2026-11-22)

- [Run #723](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45055309831) ran on the earlier branch head `7c51a24c7eaa456c6b41b1edcb69ba6f28d0bede`; it predates the input-provenance diagnostic and does not validate it.
- Flutter setup, Android scaffold, dependency resolution all succeeded. Analyze failed because the existing `question_layout_letter_spacing_confirmation_test.dart` emitted `prefer_interpolation_to_compose_strings` info-level lints, which the workflow treats as blocking. Test, APK build and upload were skipped. No letterSpacing candidate result was produced.
- Added a file-level ignore for that specific lint to the diagnostic-only letterSpacing test, and the same narrow ignore to the new input-provenance test to prevent the same test-harness-only issue. No production source was changed.
- The corrected input-provenance test head is now `4fe848b09bca08611fdb425298bb93276f486bd4`. CI validation remains pending for this head.
- Run #723 is a test-harness lint failure only; it provides no evidence for or against either input mismatch or Flutter layout-path behavior.
- The letterSpacing confirmation remains on hold. First run and review the input-provenance test, with measurement width 441 and render width 437 kept distinct.

Root cause remains **UNCONFIRMED**. No production source changes. No merge to `main`. PR #27 remains open and unmerged.


## نتائج Input Provenance — CI Run #724 (2026-11-22)

- Run: [#724 / 45056275413](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45056275413)
- Branch: `phase-2/textpainter-parity-isolation`
- Tested head: `e57fb006a4fdf649bb99b8ad28b3c1d8ba48d1f0` (المطلوب تماماً).
- Analyze وTest وBuild APK وUpload APK: جميعها ناجحة؛ `87 tests passed`.

### صلاحية المقارنة المرجعية

اختبار `question_layout_input_provenance_test.dart` اجتاز الحالات الأربع T05-02/T05-03 عند fontSize 15 و18. لم يفشل أي assertion للـpositive control:
- النص المصدر والنص في RenderParagraph متطابقان حرفياً في الحالات الأربع.
- إعادة بناء TextPainter من مدخلات RenderParagraph الفعلية أعطت الارتفاع نفسه تماماً، وطابقت صناديق الكلمات/الترقيم هندسياً ضمن tolerance الاختبار (0.02).
- لذلك المقارنة صالحة في هذه الحالات، وليست نتيجة مقارنة بين مرجع غير مطابق.

### اختلافات المدخلات المرصودة

1. **العرض مختلف فعلياً:** القياس الإنتاجي يمرر 441px (`_questionWidth - 34`)، بينما RenderParagraph يستقبل 437px من شجرة العرض (475 - 10 - 28). لا يجوز افتراض أن القياس والرسم يستخدمان 437px معاً.
2. **TextStyle مختلف:** نمط القياس هو `TextStyle(inherit: true, size, weight, style, height: 1.4)`، بينما النمط الفعلي في RenderParagraph محسوم بالثيم ويتضمن `fontFamily=Arial` و`letterSpacing=0.3` و`textBaseline=alphabetic` و`leadingDistribution=even` وخصائص اللون/الزخرفة. قيمة `styleMatches=false` في الحالات الأربع.
3. **Locale مختلف:** سجل RenderParagraph `locale=en_US`، بينما TextPainter الخاص بالقياس لا يمرر locale (null). ظهر `differentInputFields=TextStyle,locale` في الحالات الأربع.
4. النص، الاتجاه RTL، والمحاذاة right متطابقة. إعدادات RenderParagraph المسجلة الأخرى: لا text scaling، maxLines=null، strutStyle=null، textWidthBasis=parent، textHeightBehavior=null.

### نتائج القياس مقابل العرض

| Fixture | Font | Measurement / Render width | Lines (measurement / render-input painter) | Helper / production painter / render height | Probe diffs | Horizontal / vertical box diffs | maxDx / maxDy |
|---|---:|---:|---:|---:|---:|---:|---:|
| T05-02 | 15 | 441 / 437 | 6 / 6 | 144 / 132 / 132 | 28/28 | 29 / 29 | 10.250 / 1.688 |
| T05-02 | 18 | 441 / 437 | 7 / 7 | 194 / 182 / 182 | 28/28 | 29 / 29 | 9.500 / 2.025 |
| T05-03 | 15 | 441 / 437 | 5 / 5 | 122 / 110 / 110 | 29/29 | 36 / 36 | 416.250 / 20.313 |
| T05-03 | 18 | 441 / 437 | 5 / 5 | 142 / 130 / 130 | 29/29 | 37 / 37 | 7.000 / 2.025 |

- لم يظهر اختلاف في عدد صناديق TextBox (`shapeDiffs=0`).
- helper `QuestionLayout.measureHeight` أعلى من ارتفاع TextPainter الإنتاجي بمقدار ثابت 12px في الحالات الأربع؛ لا يُفسّر هذا وحده فروق الإحداثيات.
- تطابق عدد الأسطر لا يعني تطابق مواضع الكلمات أو الصناديق.
- فرق T05-03/font15 الكبير (maxDx 416.25 وmaxDy 20.313) يستلزم تفسيراً على مستوى المقاطع/الأسطر، ولا يجوز اعتباره انجرافاً عادياً في حدود الحروف.

### الاستنتاج وحدود الدليل

**ثبت أن القياس والرسم لا يستقبلان المدخلات نفسها** (العرض، TextStyle المحسوم، وlocale)، كما ثبتت صلاحية positive control. هذا يحسم سؤال مصدر المدخلات الذي طلبه المستخدم، ويمنع القفز مباشرة إلى تفسير أن Flutter يوزع المدخلات المتطابقة بطريقة مختلفة.

لكن هذه الاختلافات لم تُختبر سببياً كلٌ على حدة بعد؛ لذلك لا نعلن أيّاً منها سبباً جذرياً منفرداً أو مشتركاً. لا تعديل إنتاجي، لا دمج إلى main، وسبب المشكلة الجذري ما زال **UNCONFIRMED**. تجربة letterSpacing التأكيدية تبقى مؤجلة حتى وضع خطة عزل للمدخلات المرصودة.

الخطوة التالية: تصميم تجارب تشخيصية مستقلة لعوامل اختلاف المدخلات (عرض القياس 441/437، TextStyle الفعلي مقابل نمط القياس، locale null مقابل en_US)، مع تثبيت بقية العوامل والتحقق من positive control في كل حالة. لا تغيير إنتاجي قبل نتائج العزل.


### ملحق توضيحي: تجربة عزل العرض داخل Run #724

تتضمن سجلات التشغيل أيضاً اختبار `width-only` الذي يثبت مدخلات RenderParagraph الأخرى ويغيّر عرض TextPainter وحده بين 441 و440 و439 و438 و437:
- عند 441px بقيت فروق أفقية في الحالات الأربع.
- عند 437px اختفت جميع الفروق الأفقية والرأسية في الحالات الأربع: `horizontalDiffs=0`, `verticalDiffs=0`, `shapeDiffs=0`, و`maxDx=maxDy=0`.
- لم يتغير عدد الأسطر أو ارتفاع TextPainter خلال هذا الاختبار.

هذا دليل سببي قوي على أن فرق العرض 441 مقابل 437 يفسر اختلاف هندسة الصناديق في تجربة العزل عندما تكون بقية مدخلات النص مطابقة لمدخلات RenderParagraph. لكنه لا يثبت أن العرض هو العامل الوحيد في مسار الإنتاج؛ لأن اختبار input provenance أظهر أيضاً اختلاف TextStyle وlocale، كما أن تجربة width-only تستخدم مدخلات نمط RenderParagraph لا نمط القياس الإنتاجي. لذلك يجب عزل TextStyle وlocale بشكل مستقل قبل حسم كامل السبب الجذري.


## إعداد عزل TextStyle وLocale عند عرض ثابت 437px — 2026-11-22

أُضيف الاختبار التشخيصي:
`test/engine_poc/question_layout_style_locale_isolation_test.dart`

Commit إنشاء الاختبار: `ce6132a7699323505ab8fc50d61006c7f67eee85`.
Commit تصحيح Regex لاستخراج الكلمات: `62eb74984942289354442f7e65e0b498d549732e`.

### تصميم التجربة

- العرض ثابت عند 437px في جميع الـpainters، وهو عرض RenderParagraph الفعلي الذي تحققت مطابقته في تجربة width-only.
- الحالات: T05-02 وT05-03 × fontSize 15 و18.
- TextStyle baseline هو النمط المستخدم في القياس (`fontSize`, `height`, `fontWeight`, `fontStyle`).
- TextStyle candidate هو `render.text.style` الفعلي الملتقط من RenderParagraph.
- Locale baseline هو null كما في مسار القياس، وLocale candidate هو `render.locale` الفعلي (المتوقع en_US).

### التجارب المفصولة

A. **TextStyle وحده:** مقارنة measurement style مع RenderParagraph style مع تثبيت Locale على قيمة RenderParagraph في الطرفين.

B. **Locale وحده:** مقارنة null مع RenderParagraph locale مع تثبيت TextStyle على measurement style في الطرفين.

C. **التفاعل:** مصفوفة 2×2 تجمع (measurement/render TextStyle) مع (null/render Locale)، بعد تسجيل نتيجتي A وB منفصلتين.

### ضوابط الصلاحية

- positive control يعيد بناء TextPainter من RenderParagraph style وlocale وإعدادات الفقرة والعرض 437، ويجب أن يطابق صناديق RenderParagraph ضمن tolerance 0.02 قبل تفسير أي مرشح.
- كل تركيبة تُنشأ مرتين للتحقق من ثبات الهندسة ضمن 0.001.
- يسجل كل اختبار probeDiffs وhorizontalDiffs وverticalDiffs وshapeDiffs وmaxDx وmaxDy وعدد الأسطر وفرق الارتفاع.
- لا تُفرض نتيجة تطابق على أي candidate؛ الاختبار يرصد الفروق ولا يعلن السبب.
- لا يتضمن الاختبار تغيير letterSpacing منفرداً، ولا يعدّل أي ملف إنتاجي.

**الحالة: أُعد الاختبار وصُحح Regex الخاص بتقسيم الكلمات؛ CI لم يُشغّل بعد على head الجديد.** لا توجد نتائج تجريبية حتى الآن. لا تعديل إنتاجي، لا دمج إلى main، والسبب الجذري UNCONFIRMED. بعد نجاح Analyze وTest، تُراجع سجلات style-only وlocale-only أولاً، ثم interaction matrix. لا تُشغّل تجربة letterSpacing التأكيدية قبل هذه المراجعة.


### تدقيق الـpositive control قبل CI

في commit `f9bc5c4ff50ac89ce6443ddcef88a297a3dab5dc` تم تشديد المرجع الإيجابي: أصبح TextPainter المرجعي يستخدم `render.text` نفسه مباشرةً، مع خصائص RenderParagraph المكشوفة، بدلاً من إعادة إنشاء TextSpan مماثل يدوياً. بذلك يكون اختبار المرجع أقرب إلى إعادة بناء مدخلات العرض الفعلية، ويظل شرط مطابقته لصناديق RenderParagraph قائماً قبل تفسير أي candidate.

**آخر head للاختبار والفرع قبل تشغيل CI:** `f9bc5c4ff50ac89ce6443ddcef88a297a3dab5dc`. لم يُشغّل CI بعد على هذا الـhead.


بعد إضافة الاستيراد الصريح لـ`Locale` من `dart:ui` في commit `0ba5f4e3c235e140d3b4ae4fc4ec30dc60749da0`، أصبح هذا هو آخر head للاختبار والفرع. لم يُشغّل CI على هذا الـhead بعد.


## Run #729 — TextStyle factorial interaction isolation (2026-11-22)

- Run: [#729 / 45060919920](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45060919920)
- Branch: `phase-2/textpainter-parity-isolation`
- Tested commit: `990194d7ee04933e4571b8f3b411b669a94d68ba`.
- Analyze, Test, Build APK, and Upload APK all completed successfully.
- Diagnostic test: `test/engine_poc/question_layout_style_factorial_interaction_test.dart`.
- Matrix: all 16 combinations of `fontFamily`, `letterSpacing`, `textBaseline`, and `leadingDistribution`, across T05-02/T05-03 and font sizes 15/18; width fixed at 437. This is 64 candidate combinations in total.
- The exact RenderParagraph positive control was asserted for each case. Every candidate was created twice and checked for repeatability at 0.001 tolerance. CI Test passed, so these assertions passed.
- Metrics reviewed for every mask: probe, horizontal, vertical, and shape differences; maxDx/maxDy; line count; and height delta.

### Factorial results

The pair `letterSpacing + leadingDistribution` (mask 10) achieved complete measured parity in all four fixture/font cases:
`probeDiffs=0`, `horizontalDiffs=0`, `verticalDiffs=0`, `shapeDiffs=0`, `maxDx=0`, `maxDy=0`, and `heightDelta=0`. Line counts matched the RenderParagraph reference (T05-02: 6/7 lines at font 15/18; T05-03: 5/5).

Neither property alone achieved complete parity:
- `letterSpacing` alone (mask 2) removed horizontal differences in all four cases but retained vertical differences (29, 29, 36, 37).
- `leadingDistribution` alone (mask 8) removed vertical differences in three cases fully and one partially, but retained horizontal differences in all four.
- `fontFamily` alone (mask 1) and `textBaseline` alone (mask 4) did not change the baseline metrics.
- `fontFamily + letterSpacing` (mask 3) reached zero differences in T05-02 at font 15/18 and T05-03 at font 15, but not T05-03 at font 18. It is therefore not a stable substitute for mask 10.
- Masks 11, 14, and 15 (mask 10 plus fontFamily and/or textBaseline) also reached zero differences. Adding those properties did not improve on mask 10. Across all 16 masks, no other smaller tested combination achieved parity in all four cases.

### Interpretation and limits

Within this fixed-width diagnostic harness and the four tested cases, `letterSpacing` and `leadingDistribution` together are the smallest tested property set that consistently restores all measured probe geometry. Their effects are complementary: letter spacing resolves the horizontal component, while leading distribution resolves the remaining vertical component. The factorial matrix also shows that adding fontFamily or textBaseline is not required for this observed parity.

This is strong causal isolation evidence for these two TextStyle fields in the diagnostic reconstruction; it is **not yet a declaration of the complete production root cause**. The experiment does not itself prove that applying these fields in the production measurement path is sufficient across all layouts, locales, text styles, and widths, nor does it establish that no other upstream input contributes. Stage 4 remains active/open; Stage 7 root-cause proof remains **UNCONFIRMED** pending a production-mirroring confirmation and review of any remaining input differences.

No production source was changed. No merge to `main`. PR #27 remains open and unmerged. The next diagnostic should confirm the minimal pair in a production-mirroring measurement path while keeping all other inputs controlled, then re-check T05-02/T05-03 at both font sizes.


## Run #737 — Production Mirror: مقارنة مسار القياس الفعلي بـ RenderParagraph (2026-11-22)

- Run: [#737 / 45066025695](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45066025695)
- Tested head: `92649d5a28832f1a514f91e5bd3b085dfc73382c`.
- Analyze, Test, Build APK, and Upload APK: **success**؛ Test reported **99 tests passed**. APK release built (69.1 MB) and artifact upload completed.
- The corrected production-mirror harness mounted the real `ExamEditorPage` in Flutter `MaterialApp`, captured its live `RenderParagraph`, and ran all four cases: T05-02/T05-03 × font sizes 15/18.
- The previous harness issues were resolved: no `No MaterialLocalizations` error; the fixture height is derived from `QuestionLayout.measureHeight`; and the invalid assumption that constrained `RenderParagraph.size.height` must equal intrinsic paragraph height was removed. The test compares line geometry and the exact mirror instead.
- Actual RenderParagraph width was **437px**, while the production measurement helper was called with **441px** in all four cases.
- The live RenderParagraph effective style in these fixtures was Arial, `letterSpacing=0.3`, alphabetic baseline, `leadingDistribution=even`, `height=1.4`, and `locale=en_US`. The production measurement TextPainter is built from a TextSpan style containing font size, `QuestionLayout.lineHeight` (1.45), weight and italic state, but it does not explicitly supply those inherited RenderParagraph style fields or a locale; its locale remains null.
- The four production-mirror box comparisons reported:
  - T05-02 / 15: 25 word ranges; `measurementDiffs=25`; `exactRenderMirrorDiffs=0`.
  - T05-02 / 18: 25 word ranges; `measurementDiffs=25`; `exactRenderMirrorDiffs=0`.
  - T05-03 / 15: 18 word ranges; `measurementDiffs=18`; `exactRenderMirrorDiffs=0`.
  - T05-03 / 18: 18 word ranges; `measurementDiffs=18`; `exactRenderMirrorDiffs=0`.
- In all four cases, the measurement painter, live RenderParagraph, and exact mirror had the same reported line count and paragraph height in this fixture; nevertheless, **every tested word-range box selection from the current measurement painter differed from RenderParagraph**, while rebuilding TextPainter from the actual RenderParagraph inputs produced zero box differences. Thus matching line count/height does not imply matching word geometry.
- This is the first successful comparison through the real `ExamEditorPage` widget path, and it confirms that the input mismatch persists in the production-mirroring context. It identifies several simultaneous mismatches (width, effective TextStyle fields, and locale); it does **not** yet determine which one causes which component of the geometry difference.
- Harness caveat: `measurementDiffs` is logged but not asserted as a nonzero test expectation. The run validates the harness and exact positive control; the logged nonzero values are observed evidence, not a dedicated regression assertion.
- **Next:** extend the production-mirroring experiment to change one actual input dimension at a time (width, effective TextStyle, locale), keeping the others fixed and retaining the exact RenderParagraph positive control. Then re-test the previously identified `letterSpacing + leadingDistribution` pair in that same production-mirroring path. Do not infer sufficiency from the earlier synthetic factorial test.
- Stage 1 remains closed (99 tests and CI pipeline passed). Stages 2/3/4/5 remain open pending causal isolation and full geometry analysis; Stage 7 remains open. Root cause is **UNCONFIRMED**.
- No production source changes. No merge to `main`. PR #27 remains open and unmerged.


## Production Mirror — تفكيك خصائص TextStyle منفردة (2026-11-22)

- أضيف الاختبار `test/engine_poc/question_layout_textstyle_property_isolation_test.dart` على فرع `phase-2/textpainter-parity-isolation`.
- Commit الاختبار: `f65901d0a8338497bf0264d3b1e96675944b5974`؛ تصحيح interpolation وإزالة ثابت غير مستخدم: `c890333ccd60c0d522e8ae3bb3ef3a1e2048f4a2`.
- الاختبار يثبت العرض عند 437px ويستخدم Locale الفعلي من RenderParagraph في كل baseline/candidate، ويعيد بناء positive control من `render.text` ومدخلات RenderParagraph.
- يفصل الحقول التالية، كل واحد منفرداً عن measurement TextStyle: `fontFamily`, `letterSpacing`, `textBaseline`, `leadingDistribution`, `height`, `fontWeight`, `fontStyle`.
- تُقارن هندسة كل candidate بالـbaseline وبالـexact RenderParagraph mirror، مع تكرار مستقل للتحقق من الثبات. بعد ذلك فقط تُختبر أزواج الحقول التي أحدث كل منها فرقاً هندسياً منفرداً في الحالة نفسها.
- الحالات: T05-02/T05-03 عند font 15/18. لا تغيير في كود الإنتاج.
- Run #744: [45071153969](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45071153969)، head `c890333ccd60c0d522e8ae3bb3ef3a1e2048f4a2`؛ بدأ تلقائياً على push وهو قيد التنفيذ عند التوثيق. لا توجد نتائج Analyze/Test أو سجلات تشخيصية نهائية بعد.
- معيار التفسير: لا يُعد الحقل مؤثراً إلا إذا غيّر geometry عن baseline فوق tolerance؛ لا تُنفذ pairwise إلا بين الحقول المؤثرة في الحالة نفسها. نجاح البناء وحده لا يغلق أي مرحلة.
- الحالة: اختبار مؤلف، CI قيد التنفيذ، النتائج معلقة. Stage 4 وStage 7 يظلان مفتوحين؛ السبب الجذري **UNCONFIRMED**. لا تعديل إنتاجي، لا دمج إلى `main`، وPR #27 يبقى مفتوحاً وغير مدموج.

## نتائج Production Mirror — عزل خصائص TextStyle (Run #747، 2026-11-22)

- التشغيل: [Run #747](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45071654352)، commit `8fb06e81cd4ceca27e78a2516f6c0d3bce3d7070`. اجتازت Analyze وTest وBuild APK وUpload APK.
- أصلح commit `8fb06e8` خطأ التحليل السابق بإضافة تعريف ثابت عرض القياس `_measurementWidth=441.0`؛ بقي عرض RenderParagraph المثبت `437px`. لا تعديل في كود الإنتاج.
- جميع الحالات الأربع استخدمت Locale الفعلي `en_US`: T05-02 وT05-03 عند حجمي 15 و18.
- النتيجة الفردية المتكررة في الحالات الأربع: `letterSpacing=0.3` هو الحقل الوحيد الذي غيّر هندسة baseline. أزال الفروق الأفقية تماماً (`horizontalDiffs=0`) لكنه أبقى الفروق الرأسية (T05-02: 29؛ T05-03: 36/37 بحسب الحجم). لذلك لم يحقق parity كاملاً مع exact RenderParagraph mirror.
- الحقول `fontFamily`, `textBaseline`, `leadingDistribution`, `height`, `fontWeight`, `fontStyle` لم تغيّر baseline geometry منفردة في هذه الحالات؛ وظهر `fontFamily=Arial` و`textBaseline=alphabetic` و`leadingDistribution=even` و`height=1.4` بالفعل في effective RenderParagraph style.
- لأن `letterSpacing` كان الحقل الفعال الوحيد في كل حالة، لم تتوفر أزواج مؤثرة لاختبارها في هذه الجولة؛ لم تُنفذ pairwise combinations. هذا لا يثبت أو ينفي التفاعل الاصطناعي السابق `letterSpacing + leadingDistribution`، لكنه يعني أن أثر `leadingDistribution` المنفرد لم يتكرر في Production Mirror الحالي.
- الاستنتاج المحدود: `letterSpacing` يفسر المكوّن الأفقي من اختلاف صناديق الكلمات، لكنه لا يفسر المكوّن الرأسي. لا يزال هناك فرق رأسي غير محسوم، ويجب التحقيق في مصدره ومدى صلاحية baseline/قياس TextPainter قبل أي استنتاج سببي نهائي.
- Stage 4 لا يُغلق؛ Stage 7 مفتوح؛ السبب الجذري **UNCONFIRMED**. لا تعديل إنتاجي، لا دمج إلى `main`، وPR #27 يبقى مفتوحاً وغير مدموج.


## Production-input pair confirmation — test prepared (2026-11-23)

- Diagnostic test: `test/engine_poc/question_layout_production_pair_confirmation_test.dart`.
- Commits: initial test `6462b6cc78c1ec191264fe50fa928919f05cecd9`; probe-tokenization correction `171aab680bffde89836a76aaa4887bfced2a2331`.
- Uses the actual `ExamEditorPage` and captures its live `RenderParagraph`; the production helper is called with its original inputs (width 441, RTL/right, normal weight/style, `height=1.45`). The reconstructed baseline height is asserted against `QuestionLayout.measureHeight()+12` within 0.02.
- Four fixtures remain unchanged: T05-02/T05-03 × font sizes 15/18.
- At width 441, candidates are compared with the live RenderParagraph configuration reflowed to 441 (an exact-input mirror, not the live 437px paragraph). At width 437, the same candidates are compared with the exact live-width mirror, whose word/punctuation boxes are asserted against `RenderParagraph.getBoxesForSelection`.
- At each width the test logs baseline, `letterSpacing` alone, `leadingDistribution.even` alone, and the combined pair. It records line count, baseline/ascent/descent/height, left/line width, word and punctuation box deltas, box-count differences, maxDx/maxDy, and paragraph-height delta.
- The two widths are evaluated separately; no candidate is asserted to achieve parity, so the diagnostic will not hide partial results or encode an unproven root-cause assumption.
- **CI validation and diagnostic output pending.** The commit was pushed to `phase-2/textpainter-parity-isolation`; workflow file has a push trigger for this branch. No result is claimed until Analyze and Test pass and all eight fixture/width combinations are reviewed.
- No production source changes. No merge to `main`. PR #27 remains open/unmerged. Root cause remains **UNCONFIRMED**.


## Run #45118461257 — production pair confirmation results and harness correction (2026-11-23)

- Run: https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45118461257
- Analyze passed. Test step failed; Build APK and Upload APK were skipped. The test process reported 111 passed and 4 failed. All four diagnostic test cases reached their measurements and then failed on a harness cleanup assertion: `base441` was disposed once through the width=441 `baseline` alias and a second time after the width loop. This is a test-only double-dispose defect, not a production failure.
- Corrected by removing the redundant second `base441.dispose()`; commit: `8abfc2efeaf40a8739d192098d246b63618eeee7`. CI rerun/result for this correction is pending.
- Positive control: the width=437 exact-input mirror passed direct word/punctuation box comparisons against the live `RenderParagraph` in all four fixture/font combinations; no positive-control assertion failure appears in the logs.
- Key result: at width 441, the `letterSpacing + leadingDistribution.even` candidate achieved zero reported line/box deltas for T05-02/font18 and T05-03/fonts15/18. It did **not** eliminate the vertical delta for T05-02/font15 (max baseline/ascent/descent delta 1.6875px; word-box vertical differences remained). Therefore the pair is not yet a universal explanation and cannot be declared the root cause.
- At width 437, the same pair achieved zero reported line/box deltas for T05-02/font18 and T05-03/fonts15/18, but retained the 1.6875px vertical delta for T05-02/font15. For T05-03/font15, baseline-only maxDx reached 420.25px, indicating a substantial word-box/line-placement discrepancy; the combined pair removed it.
- `leadingDistribution.even` alone did not remove the vertical delta in any logged case. `letterSpacing` alone removed horizontal/shape deltas but left vertical deltas (1.6875px at 15px; 2.025px at 18px).
- The test read `render.style.letterSpacing` as **0.25**; the debug string rounds/displays it as 0.3. Candidate construction used the actual property value 0.25, not the rounded debug text. Future reports must use the typed property value.
- Height deltas were 0.0000 in all reported comparisons, despite baseline/ascent/descent and word-box vertical differences. This distinction must be retained in interpretation.
- Next: await CI on cleanup-only commit; if the four diagnostic cases complete, analyze the remaining T05-02/font15 vertical delta separately, preserving locale and other live RenderParagraph inputs as controlled variables. Do not modify production. Root cause remains **UNCONFIRMED**; no merge to `main`.


## T05-02/15px — locale and fontFamily isolation prepared (2026-11-23)

- Diagnostic-only test: `test/engine_poc/question_layout_locale_fontfamily_isolation_test.dart`; commit `eae520d39a61003311c7e424208607a1cfadfaa8`.
- Isolates the remaining Production Pair exception (T05-02, 15px) at widths 441 and 437. The `letterSpacing=0.25 + leadingDistribution.even` pair is held fixed; candidates vary only `locale` (`null` vs live RenderParagraph locale), `fontFamily` (`null` vs live effective family), then both together.
- The width=437 exact RenderParagraph mirror remains a positive control. No production source changed; no main merge.
- CI is configured for push to `phase-2/textpainter-parity-isolation`; the GitHub connector did not expose a run ID for this push at the time of this note. Results remain pending; do not infer a locale/fontFamily effect until the diagnostic logs are reviewed.
- Root cause remains **UNCONFIRMED**.


## CI run 45122700913 — analyzer blocker and test-only correction (2026-11-23)

- Run: https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45122700913
- Flutter setup, Android scaffold/SDK configuration, and dependency resolution succeeded.
- `flutter analyze` failed solely on `deprecated_member_use` at line 3 of the new diagnostic test: importing `package:flutter/material.dart` is deprecated under the Flutter 3.50.1 SDK used by CI. The workflow consequently skipped `Test`, `Build APK`, and artifact upload. No locale/fontFamily diagnostic measurements were produced.
- Test-only correction committed as `e022681367bce318df269c0a26af73d7c36f30ee`: add a file-scoped `deprecated_member_use` suppression with a comment explaining that MaterialApp/ThemeData are required by this widget-test harness. No production files changed.
- Await the CI run for this correction before interpreting locale/fontFamily effects. Root cause remains **UNCONFIRMED**; no merge to `main`.


---

## تحديث التحقيق — إثبات إعدادات القياس وتحديد فجوة العرض (2026-11-23)

**المرجع الحالي:** PR #28 للاختبار التشخيصي، والفرع `phase-2/textpainter-parity-isolation` لاستكمال تحقيق المراحل الثماني.  
**القيود:** لا تعديل لكود الإنتاج، لا تكرار للاختبارات الـ37، ولا إعادة لتجارب `letterSpacing` المحسومة.

### 1. إثبات إعدادات TextPainter
- تمت إعادة قراءة `QuestionLayout.measureHeight()` في `lib/features/editor/question_layout.dart`.
- الدالة تنشئ `TextPainter` مستقلاً، وتبني `TextSpan` بنمط يحدد `fontSize` و`height` و`fontWeight` و`fontStyle` فقط.
- لا يحدد هذا النمط `letterSpacing` أو `fontFamily`، ولا يرث `DefaultTextStyle`.
- مرآة الاختبار التشخيصي تطابق بناء `TextStyle` في المصدر. إذن تطابقها مع إعدادات الدالة مثبت على مستوى المصدر، وليس بقراءة مباشرة للكائن المحلي أثناء التشغيل.
- قيم `RenderParagraph` المسجلة (`letterSpacing=0.25` و`fontFamily=Arial`) مأخوذة من عينة سياق مكافئ عبر `MaterialApp/Scaffold`، وليست من شجرة `ExamEditorPage` الكاملة. لا تُرفع درجة هذا الدليل إلى التقاط مباشر من واجهة الإنتاج.

### 2. إثبات فجوة العرض
- عرض عنصر السؤال: 475.
- عرض القياس: `475 - 34 = 441`.
- العرض المتاح للنص في شجرة العرض: `475 - (5×2) - (14×2) = 437`.
- الفرق المؤكد من المصدر: القياس أوسع من النص المعروض بمقدار 4 وحدات صفحة، مع تطبيق `scale` نفسه على الطرفين.
- هذا يثبت عدم تطابق قيد العرض، لكنه لا يثبت وحده أن الفرق غيّر عدد الأسطر أو يفسر انحراف علامات الترقيم.

### 3. الموجود مسبقاً من اختبارات العرض
توجد بالفعل ملفات تشخيصية على فرع التحقيق:
- `test/engine_poc/question_layout_width_provenance_test.dart`
- `test/engine_poc/question_layout_width_only_isolation_test.dart`
- `test/engine_poc/question_layout_font_width_confirmatory_test.dart`

تصنيفها الحالي **اختبارات مؤلفة**. لا يحتوي سجل التحقيق الحالي على نتيجة CI موثقة لهذه الملفات بعد؛ كما لم يظهر تشغيل PR مؤكد مرتبط برأس الفرع الحالي `17ce49b0a58a47fbd73b44d674dd985d00c8bb72`. لذلك لا نعيد إنشاء اختبار مكرر ولا نعلن نجاح اختبار العرض. الخطوة التالية هي التحقق من تشغيل موجود لهذه الملفات أو تشغيل الاختبار المستهدف وحده بعد التأكد من آلية CI؛ وليس إعادة مجموعة الاختبارات كاملة.

### 4. حالة المراحل الثماني — آخر تحديث
| المرحلة | الحالة الحالية |
|---|---|
| 1. سلامة أدوات التحقيق والاختبارات | **مغلقة** — تحقق Analyze/Test في Run #817 للاختبار التشخيصي؛ فشل رفع artifact منفصل وغير مؤثر على نجاح الاختبار. |
| 2. مطابقة القياس مع العرض الفعلي | **قيد العمل** — اختلاف إعدادات النمط مثبت مصدرياً، وفجوة العرض مثبتة مصدرياً؛ لم يُحسم الأثر الكمي لكل منهما في المسار الكامل. |
| 3. التفاف الكلمات وعلامات الترقيم | **مثبت جزئياً** — نتائج letterSpacing السابقة محفوظة لنطاق fixtures المحدد؛ لا تكرار لها. سلوك الترقيم العام ومسار BiDi لا يزالان غير مغلقين. |
| 4. الخطوط وإعدادات النص | **قيد العمل** — غياب `fontFamily` و`letterSpacing` عن نمط القياس مثبت؛ لم يُعزل الأثر السببي المستقل لكل خاصية في المسار الإنتاجي الكامل. |
| 5. الأبعاد والمساحات والقيود | **مثبت جزئياً** — 441 مقابل 437 مثبتان من شجرة المصدر؛ الأثر المنفرد للفرق يحتاج نتيجة اختبار عرض موثقة. |
| 6. اتجاه النص العربي والمختلط | **مفتوحة** — T05-02/T05-03 وصور الهاتف تثبت خللاً بصرياً في مواضع بعض علامات الترقيم عند التفاف النص المختلط؛ الآلية الداخلية غير معزولة. |
| 7. عزل السبب الجذري وإثباته | **مفتوحة** — لا يوجد حتى الآن عامل أو تركيب عوامل ثبت أنه يزيل جميع الفروق ويعيدها عند عكس التجربة. |
| 8. التحقق النهائي واختبارات الانحدار | **لم تبدأ** — لا يوجد إصلاح إنتاجي مصرح به أو منفذ. |

**المراحل المغلقة بالكامل: 1/8.** لا يُحتسب الإثبات المصدري أو وجود ملف اختبار وحده إغلاقاً للمرحلة.

### 5. الإجراء التالي المحدد
1. مراجعة سجل CI الموجود بحثاً عن تنفيذ فعلي لاختبارات العرض الثلاثة أعلاه؛ لا إعادة الاختبارات الـ37.
2. إذا لم توجد نتيجة صالحة، تشغيل اختبار العرض المستهدف فقط مع positive control مطابق لـ`RenderParagraph`، وقياس `437/441`، وإبقاء بقية المدخلات ثابتة. يجب أن يثبت الاختبار التكرارية ويقارن line metrics وصناديق الكلمات/الترقيم.
3. بالتوازي، إبقاء BiDi كمسار مستقل: لا نخلط ترتيب النقطة والأقواس مع اختلاف الارتفاع أو العرض قبل إعادة إنتاجهما في نفس السياق المضبوط.
4. لا تعديل إنتاج، ولا دمج PR #27 أو #28، ولا إعلان سبب جذري قبل اكتمال الإثبات.

رفع APK ما زال معطلاً على `main`؛ لا يُعاد تفعيله إلا بطلب صريح لحزمة APK.
