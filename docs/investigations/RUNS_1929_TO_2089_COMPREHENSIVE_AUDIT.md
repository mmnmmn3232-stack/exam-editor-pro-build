# التدقيق الشامل لتشغيلات GitHub Actions من #1929 إلى #2089

تاريخ التدقيق: 17 ديسمبر 2026  
المستودع: mmnmmn3232-stack/exam-editor-pro-build  
فرع حفظ الوثيقة: investigation/noon-background-return-scope-correction  
المسار: docs/investigations/RUNS_1929_TO_2089_COMPREHENSIVE_AUDIT.md  
النطاق: جميع أرقام التشغيل من 1929 إلى 2089 شاملًا.

## 1. منهجية التدقيق وحدوده

استُخرج سجل Actions من GitHub API للمستودع ثم حُصر في المجال المطلوب. عدد السجلات المسترجعة: 161 من أصل 161 رقمًا متوقعًا. الأرقام المفقودة: لا يوجد.

الـworkflows الظاهرة: Flutter CI [430228358] .github/workflows/flutter-ci.yml; .github/workflows/flutter-ci.yml [430228358] .github/workflows/flutter-ci.yml.

الفروع الظاهرة: feature/purple-template-programmatic, feature/settings-oneui8-batch-2, diagnostic/disable-route-snapshotting-test, fix/static-image-delay-route-snapshotting, investigation/route-snapshotting-flutter-3.50.3, work/android-route-snapshotting-release, work/snapshot-root-cause-1965-clean, investigation/image-stream-lifecycle-predictive-back, diagnostic/ab-flutter-material, diagnostic/ab-material-ui, diagnostic/c-material-ui-gapless-artwork, diagnostic/runtime-isolation-panel.

توزيع نتائج GitHub: cancelled: 79؛ success: 42؛ failure: 40.

يسجل الجدول كل تشغيل على حدة: رقم التشغيل، وقت الإنشاء UTC، الفرع، النتيجة، عنوان التشغيل، SHA الكامل، ومعرّف التشغيل ورابطه.

قواعد القراءة:
- نجاح CI يثبت نجاح خطوات workflow فقط، ولا يثبت وحده نجاح تجربة الهاتف.
- فشل CI قد يكون فشل تحليل أو اختبار أو بناء أو إعداد تشخيص؛ لا يُنسب تلقائيًا إلى عطل التطبيق.
- التشغيل الملغى لا يُحسب نجاحًا أو فشلًا وظيفيًا؛ غالبًا أُلغي أو استُبدل ضمن سلسلة تعديلات.
- عناوين commits أو التشغيلات قرائن وصفية، وليست بديلًا عن مراجعة diff وسجل الاختبار.
- لا تدمج تجارب القالب البنفسجي، Route Snapshotting، ImageStream، ومقارنة Material في سبب جذري واحد.
- الوثيقة توثيقية فقط، ولا تغيّر كود التطبيق أو مفاتيح التشخيص أو إعدادات CI أو main.

## 2. الخلاصة العامة للفترة

الفترة تضم مسارات مختلفة داخل المستودع:
1. القالب البنفسجي وشبكة الدرجات والتوثيق المعماري (1929–1943).
2. تأخر الصور والشعارات والعلامة المائية، ثم فحص Snapshotting (1944–1961).
3. استعادة خلفيات NOON وإعدادات Snapshotting (1962–1971).
4. تحقيق Route Snapshotting، اختبارات العودة، وأدوات القياس ونسخ A/B (1972–2024).
5. تجارب Snapshotting المؤقتة وبناء APK (2025–2026).
6. تحقيق ImageStream وImageCache والرسم ودورة الحياة في Flutter SDK (2027–2061).
7. عزل Flutter Material مقابل material_ui لمسار صورة الخلفية (2062–2079).
8. لوحة عزل التشخيص ومراقبة runtime (2080–2089).

التصحيح المعتمد في 17 ديسمبر 2026: العطل الأصلي هو اختفاء/تأخر صورة الخلفية عند خروج التطبيق مؤقتًا إلى خلفية Android ثم العودة. التنقل الداخلي الطبيعي لا يعيد إنتاج العطل، ولا يجوز استعماله بديلًا عن اختبار background/resume.

## 3. التسلسل الموضوعي التفصيلي

### 3.1 القالب البنفسجي — 1929 إلى 1943

- #1929: توثيق مواصفات تخطيط شبكة درجات القالب البنفسجي وخطة التنفيذ؛ التشغيل أُلغي.
- #1930: إنشاء سجل تقدم لشبكة الدرجات؛ نجح.
- #1931–#1934: إضافة ومراجعة توجيهات Flutter المعمارية وقرار تأجيل العمل على الشبكة؛ محاولات التوثيق أُلغيت.
- #1935–#1938: إعداد ملخص تسليم ومتابعة للقالب البنفسجي، ثم تحديثه بآخر الإصلاحات والتشغيل؛ النسخة النهائية #1938 نجحت.
- #1939: توثيق متطلبات الهوية البصرية والتخصيص؛ نجح.
- #1940: محاولة رسم زخرفة رأس مستمرة أسفل الفواصل؛ أُلغيت.
- #1941: توثيق اعتماد تنفيذ زخرفة الرأس المستمرة؛ نجح.
- #1942: إزالة تنفيذ الزخرفة/التظليل المستمر الذي لم يحقق النتيجة؛ أُلغي التشغيل.
- #1943: توثيق الرجوع إلى البناء الأب المعتمد؛ أُلغي التشغيل.

هذه الأعمال تخص القالب البنفسجي، وليست دليلًا على سبب عطل صورة NOON. أُدرجت لأنها تقع ضمن المجال العددي المطلوب.

### 3.2 تأخر الصور والشعارات ثم Snapshotting — 1944 إلى 1961

- #1944: توسيع تدقيق تأخر الصور ليشمل أصول التطبيق.
- #1945: التحقق من نطاق commit إزالة الصورة في التجربة التشخيصية.
- #1946: توثيق تجربة القالب البرمجية والتحقق من التشغيل 1928.
- #1947–#1948: تصحيح استنتاجات تأخر الشعار والعلامة المائية، بما فيها الشعار الافتراضي والمخصص.
- #1949: إعادة توثيق دليل إعادة إنتاج تأخر الشعار والعلامة المائية؛ نجح.
- #1950: تسجيل أول حد لظهور تراجع تأخر صورة Home؛ أُلغي.
- #1951: تسجيل دليل بناء بدون MaterialUiCompatibilityBridge ومراجعة تحقيق صورة Home؛ نجح. هذا دليل بناء/توثيق، وليس إثبات سبب جذري.
- #1952–#1956: عزل اختبار تعطيل Route Snapshotting وتصحيح توليد المسار الأولي. #1955 فشل، ثم #1956 نجح في تصحيح المسار الأولي.
- #1957–#1961: فرع fix/static-image-delay-route-snapshotting؛ تسجيل تفسير Snapshotting ونطاق الإصلاح ثم توثيق قبول إنتاجي للإصلاح. #1958 و#1961 نجحا.

تنبيه تفسيري: هذه المجموعة تناولت تأخر الصور المرتبط بمسارات/انتقالات Snapshotting في تلك التجارب. لا يجوز اعتبارها تلقائيًا تفسيرًا للعطل الذي حدده المستخدم لاحقًا بأنه يحدث عند Android background ثم resume. نتيجة #1961 تحفظ كسجل قبول للتجربة التي اختبرتها فقط.

### 3.3 استعادة الخلفيات واختبارات الإعدادات — 1962 إلى 1971

- #1962: استعادة خلفيات Home الفاتحة والداكنة؛ نجح.
- #1963–#1965: استعادة عرض الأصول وتسجيلها واختبارها في الثيمين؛ #1965 نجح.
- #1966–#1967: تغييرات إعداد Snapshotting على مسارات الجذر والقوائم والدخول للمحرر؛ #1967 نجح.
- #1968–#1969: تهيئة بناء تشخيصي مثبت النسخة وإصلاح مراقبة الحركات على مسارات الانتقال فقط؛ #1968 فشل و#1969 نجح.
- #1970–#1971: بناء نسخ A/B معزولة لإعداد Route Snapshotting؛ #1971 نجح في إنتاج APKs.

#1971 لا يصبح اختبار background/resume لمجرد أنه يتضمن Home أو عودة من مسار؛ يجب إثبات فعل نقل التطبيق إلى خلفية Android في سيناريو الهاتف.

### 3.4 مراجعة A/B والعودة من الصفحات والقياسات — 1972 إلى 2024

- #1972–#1975: توثيق نتائج A/B ومقارنة الجهاز ومراجعة مصدر انتقالات Flutter 3.50.3؛ معظم التشغيلات أُلغيت.
- #1976–#1979: تصحيح وصف اختبار زر الرجوع. #1977 سجل توضيح System Back، و#1979 سجل إعادة اختبار Variant B ذي أزرار الرجوع الثلاثة؛ كلاهما نجح.
- #1980–#1981: توثيق نتائج إعادة الإنتاج ومراجعة الانتقال؛ #1981 نجح.
- #1982–#1986: محاولات إضافة تشخيص لتكرار callbacks ومساري تخطيط صورة Home وبناء APK؛ #1984 فشل.
- #1987–#1992: إصلاحات متتابعة لأخطاء تحليل nullable route وتمرير سياق إطار الصورة؛ #1990 و#1991 فشلا، و#1992 نجح.
- #1993: إضافة سهم رجوع داخل التطبيق إلى قائمة الامتحانات لاختبار العودة من المسار؛ نجح. هذا اختبار تنقل داخل التطبيق، وليس دليلًا على فقدان foreground.
- #1994–#2001: إنشاء وثيقة التحقيق، مراجعة المصدر، تصنيف العوامل الاثني عشر، واستبعاد بعض العوامل من الاختبار الميداني. #1997 و#1998 و#2000 و#2001 نجحت في تسجيل/تصحيح التوثيق.
- #2002–#2004: فصل إعداد Snapshotting بين Home وExams، ثم بناء نسختي C وD وتسجيل النتائج؛ #2003 و#2004 نجحا.
- #2005–#2014: أدوات رصد cache وfirst frame وتوقيت بناء Home وImageStream. #2010–#2012 شهدت أخطاء تشخيصية؛ #2013 نجح بعد إزالة استيرادات Flutter زائدة؛ #2014 محاولة توثيق أُلغيت.
- #2015–#2020: محاولة ربط عودة Home بتوقيت raster وImageCache، مع أخطاء استيراد FramePhase وأخطاء أخرى. #2019 نجح في تضييق تجاهل deprecation، بينما #2018 و#2017 فشلا.
- #2021–#2022: اختبار تعطيل Snapshotting على Android ثم تصحيح fallback الخاص ببناة الانتقال؛ #2021 فشل و#2022 أُلغي.
- #2023: بناء APK التشخيصي C وتصحيح CI؛ نجح.
- #2024: توثيق نتيجة الهاتف الحاسمة لاختبار Android Snapshot؛ نجح.

التصحيح الحاسم بتاريخ 17 ديسمبر: أوضح المستخدم أن نتيجة الهاتف المرتبطة بـ #2023 كانت لاختبار إخراج التطبيق مؤقتًا إلى خلفية Android ثم العودة، وأن المشكلة اختفت في هذا السيناريو. لا يُعتمد وصف قديم يختزل نتيجة الهاتف إلى انتقال داخلي من Exams إلى Home. #2024 توثيق/تأكيد لاحق للنتيجة. هذا قبول ميداني لحالة الانتقال اليدوي إلى الخلفية، لكنه لا يثبت إصلاح حالة منتقي PDF.

### 3.5 المسار المؤقت ونسخة البناء — 2025 إلى 2026

- #2025: بناء/تحقق APK على فرع work/android-route-snapshotting-release؛ نجح.
- #2026: تطبيق workaround مؤقت لـ Android Snapshotting على baseline 1965 في فرع work/snapshot-root-cause-1965-clean؛ نجح.
- نجاح التشغيلين لا يساوي اعتمادًا نهائيًا أو إثباتًا أن كل صور التطبيق أو كل مسارات lifecycle أصبحت سليمة.

### 3.6 ImageStream وImageCache والرسم ودورة الحياة — 2027 إلى 2061

- #2027–#2028: تهيئة بناء APK تشخيصي معزول لتشخيص Image lifecycle وPredictive Back؛ أُلغيا.
- #2029–#2032: قياس تخطيط Home مرة واحدة لكل دورة عودة، وتتبع keepAlive في Flutter SDK. #2032 نجح بعد استخدام مسار SDK المثبت.
- #2033–#2035: جعل probes متوافقة مع مزود الصورة ومتزامنة، وإضافة قياس بناء Home؛ #2035 فشل.
- #2036–#2041: محاولات حقن instrumentation في Flutter 3.50.3 لمواضع ImageState/constructor/listen/dispose؛ تكررت الإخفاقات بسبب عدم تطابق anchors أو صياغة المصدر.
- #2042: استيراد logger متزامن صراحة؛ نجح.
- #2043: تتبع تغييرات تبعيات دورة حياة الصورة ومصدر التخلص من keep-alive؛ فشل.
- #2044: إصلاح escaping في StackTrace؛ نجح.
- #2045–#2047: إضافة تشخيصات سببية لـ ImageCache والرسم ودورة الحياة وتوقيت الإطارات؛ فشلت المحاولات.
- #2048–#2054: إصلاح ترتيب instrumentation وFrameTiming وYAML ومواقع ImageCache.clear؛ استمرت الإخفاقات المتتالية.
- #2055: استعادة آخر baseline تشخيصي معروف أنه سليم؛ نجح.
- #2056: إضافة probes سببية لـ cache/paint/lifecycle؛ نجح.
- #2057: محاولة قياس التقاط Raster في SnapshotWidget وإعادة استخدامه؛ فشلت.
- #2058: إصلاح موضع إدراج probe الخاص بإعادة استخدام SnapshotWidget قبل painter؛ نجح.
- #2059: محاولة الاحتفاظ بآخر إطار مفكوك من صورة Home أثناء إعادة تحميل ImageStream؛ فشلت.
- #2060: دمج إعادة ضبط retained-frame في تحديث lifecycle الموجود؛ أُلغي.
- #2061: توثيق اختبارات الانحدار المطلوبة لـ image snapshot lifecycle؛ نجح.

هذه المجموعة توسع التشخيص إلى lifecycle الخاص بـ ImageStream وcache eviction والرسم الفعلي وSnapshotWidget raster identity/reuse. نجاح أدوات القياس لا يثبت وحده فرضية سببية. #2061 توثيق اختبارات مطلوبة؛ أما تجربة الاحتفاظ بالإطار فارتبطت بمحاولة #2059 الفاشلة، ويجب عدم دمج حالة البناء مع النتيجة الميدانية.

### 3.7 مقارنة Flutter Material وmaterial_ui — 2062 إلى 2079

- #2062–#2069: إنشاء مسارين تشخيصيين منفصلين لعزل Flutter Material عن material_ui، مع استبعاد تدفق offstage المرحّل من بناء التحكم.
- #2064–#2068: تصحيح أنواع الثيم وMaterialApp والاستيرادات وتعريف control build. #2068 فشل؛ #2069 نجح في توثيق بروتوكول A/B على فرع diagnostic/ab-material-ui.
- #2070–#2075: إصلاحات متتابعة في استيراد Material، نطاق التحليل، localization، deprecation ورسائل CI؛ بعض المحاولات فشلت.
- #2076–#2077: تضييق اختبارات Flutter Material A إلى lifecycle الصفحة الرئيسية ثم نجاح تشغيل التحكم #2077.
- #2078–#2079: تشغيل/توثيق diagnostic C المعزول الخاص بـ material_ui artwork lifecycle؛ #2078 أُلغي و#2079 نجح.

هذا المسار هو المقارنة المعمارية الأقرب لسؤال هل اختلاف material_ui مقابل Flutter Material له علاقة بمسار الصورة. لكنه لا يثبت أن material_ui هي السبب بمجرد نجاح أو فشل CI؛ الحسم يحتاج نتيجة A/B على الهاتف بنفس سيناريو background/resume وبمتغير واحد مضبوط.

### 3.8 لوحة عزل التشخيص — 2080 إلى 2089

- #2080: تشغيل CI لتحليل واجهة runtime isolation panel؛ فشل.
- #2081: إصلاح image frame builder ومشكلة const في callback إعدادات؛ أُلغي.
- #2082: إعادة CI بعد تصحيحات لوحة العزل؛ فشل.
- #2083: إزالة fallback مكرر لإطار الصورة من فرعي artwork؛ أُلغي.
- #2084: تشغيل CI بعد تنظيف Analyzer؛ أُلغي.
- #2085: إبقاء التسجيل التشخيصي متاحًا في اختبارات APK Release؛ أُلغي.
- #2086: الحفاظ على إجراء إنشاء امتحان جديد عند عزل التدفق المخفي؛ أُلغي.
- #2087: التحقق من تعديلات سلامة لوحة التشخيص؛ فشل.
- #2088: إزالة استيراد foundation زائد؛ أُلغي.
- #2089: تشغيل CI بعد تنظيف الاستيرادات التشخيصية النهائي؛ نجح.

تفاصيل Jobs التي راجعتها لـ #2089: checkout، إعداد Flutter، توليد Android scaffold، ضبط compile SDK 36 واسم التطبيق، حل dependencies، Analyze، Test، Build APK، ورفع release APK؛ جميعها نجحت. هذا نجاح بناء واختبارات آلية، وليس إثباتًا مستقلًا لاختفاء العطل على الهاتف.

## 4. سجل التشغيلات الكامل

التوقيت UTC كما أعادته GitHub. SHA هو commit الذي بُني عليه التشغيل. رابط رقم التشغيل يفتح سجل GitHub نفسه.

| # | وقت الإنشاء | الفرع | النتيجة | عنوان التشغيل | Commit SHA | Run |
|---:|---|---|---|---|---|---|
| 1929 | 2026-12-13 19:41:12 UTC | feature/purple-template-programmatic | cancelled | docs: specify dynamic purple grade grid layout and execution plan | c8cecb98c20d347451ba8ccaddc704beb0e02007 | [49154775014](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49154775014) |
| 1930 | 2026-12-13 19:44:33 UTC | feature/purple-template-programmatic | success | docs: add progress tracker for dynamic grade grid | e3edcbe4944201147c2ead95bc172093c1178d24 | [49155117824](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49155117824) |
| 1931 | 2026-12-13 19:55:00 UTC | feature/purple-template-programmatic | cancelled | docs: add Flutter architecture guidance for dynamic grade grid | 8d296395867788019d008146593e03443817143e | [49156212254](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49156212254) |
| 1932 | 2026-12-13 19:55:03 UTC | feature/purple-template-programmatic | cancelled | docs: record Flutter architecture review decision | c6d34454798447f12029d9d40b4a6451b44d8f78 | [49156216949](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49156216949) |
| 1933 | 2026-12-13 19:55:14 UTC | feature/purple-template-programmatic | cancelled | docs: record Flutter architecture review decision | 261dbb067a0329c53a1fbe67d00622339746f6f8 | [49156238254](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49156238254) |
| 1934 | 2026-12-13 19:55:26 UTC | feature/purple-template-programmatic | cancelled | docs: record Flutter review and defer grid work to E1 | 9e077597445d03d32c63efbe091b0a9939971327 | [49156260439](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49156260439) |
| 1935 | 2026-12-13 20:00:51 UTC | feature/purple-template-programmatic | cancelled | docs: add purple grade grid handover and tracking summary | 88454833341e7e74c33c58de04002f5ce037ef0d | [49156821374](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49156821374) |
| 1936 | 2026-12-13 20:01:00 UTC | feature/purple-template-programmatic | cancelled | docs: polish purple grid handover status | b512ec9da48d2328e9a7d016900c91099e1834c3 | [49156838199](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49156838199) |
| 1937 | 2026-12-13 20:02:24 UTC | feature/purple-template-programmatic | cancelled | docs: update handover with latest template fixes and CI run | f5ec051d70ced0c97b6614275071cf334cb32e89 | [49156994683](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49156994683) |
| 1938 | 2026-12-13 20:03:23 UTC | feature/purple-template-programmatic | success | docs: update purple template handover with latest fixes and CI run | c51a01be275ea072b916f2f40229f49d314fd6ae | [49157099717](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49157099717) |
| 1939 | 2026-12-13 23:19:33 UTC | feature/purple-template-programmatic | success | docs: record visual identity and customization requirements | 8fad28ce0bf3e12ed017f5de3b54fe5595a1c3a7 | [49177998282](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49177998282) |
| 1940 | 2026-12-14 05:13:07 UTC | feature/purple-template-programmatic | cancelled | feat: draw continuous header decoration beneath dividers | 0660445527654c2aa8e0cf485ce2655f9b080fc1 | [49217723406](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49217723406) |
| 1941 | 2026-12-14 05:13:30 UTC | feature/purple-template-programmatic | success | docs: record approved continuous header decoration implementation | 831521055a14dfb25a60810f49791c7cc73172c1 | [49217770355](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49217770355) |
| 1942 | 2026-12-14 05:28:38 UTC | feature/purple-template-programmatic | cancelled | revert: remove failed continuous header hatch implementation | 58a49873ff3e770c8306d155a82bf4b8dd4fc5c4 | [49219674548](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49219674548) |
| 1943 | 2026-12-14 05:28:44 UTC | feature/purple-template-programmatic | cancelled | docs: record rollback to approved parent build | 068721e30e906e7365401736257e4545d437a906 | [49219687860](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49219687860) |
| 1944 | 2026-12-14 05:50:45 UTC | feature/settings-oneui8-batch-2 | cancelled | docs: expand image delay investigation across app assets | 9fa7f4d473ac619b12747aa8a4da968368e474a5 | [49222472147](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49222472147) |
| 1945 | 2026-12-14 05:56:53 UTC | feature/settings-oneui8-batch-2 | cancelled | docs: verify image-removal diagnostic commit scope | e72a437b1f4853f9ebfbf89fdc47ee430c174e5d | [49223227680](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49223227680) |
| 1946 | 2026-12-14 05:58:40 UTC | feature/settings-oneui8-batch-2 | cancelled | docs: record verified programmatic template experiment and run 1928 | ed81ad35f07f9a4e5c64206f19974747afb0501c | [49223437624](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49223437624) |
| 1947 | 2026-12-14 06:02:46 UTC | feature/settings-oneui8-batch-2 | cancelled | Correct logo and watermark delay findings | 700a4f8039ac93f29dce3a80f677e1b90d639abf | [49223963947](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49223963947) |
| 1948 | 2026-12-14 06:03:54 UTC | feature/settings-oneui8-batch-2 | cancelled | Correct default and custom logo delay findings | cbfb62ec73dcbf8c107117f90212fa9479615c21 | [49224105581](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49224105581) |
| 1949 | 2026-12-14 06:04:19 UTC | feature/settings-oneui8-batch-2 | success | Restore logo and watermark delay reproduction evidence | 0ebbd85481a61316f08e44091fc2e6598e862c4a | [49224156484](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49224156484) |
| 1950 | 2026-12-14 06:29:30 UTC | feature/settings-oneui8-batch-2 | cancelled | Document first home image delay regression boundary | 58738e7fbeb451b70673252de2bd50669d552fb8 | [49227404240](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49227404240) |
| 1951 | 2026-12-14 06:32:05 UTC | feature/settings-oneui8-batch-2 | success | Record bridge-free build evidence and revise home image investigation | d98f8fc9d8e41d1e9e8654ecf70ef4cb1586aa9f | [49227768136](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49227768136) |
| 1952 | 2026-12-14 16:43:41 UTC | diagnostic/disable-route-snapshotting-test | cancelled | Enable full Flutter CI for snapshotting isolation branch | d0d8e3d060d053591d2f3ab0b30cdf17cfe7c326 | [49338505890](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49338505890) |
| 1953 | 2026-12-14 16:44:29 UTC | diagnostic/disable-route-snapshotting-test | cancelled | Preserve Material transition while disabling root route snapshotting | 51a6fda6012777261427ebb58f6581957c184d12 | [49338679373](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49338679373) |
| 1954 | 2026-12-14 16:44:38 UTC | diagnostic/disable-route-snapshotting-test | failure | Clarify snapshotting test preserves Material route transitions | 1e7bab1e4d74fa7087400083ad15a45c2460b35b | [49338715092](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49338715092) |
| 1955 | 2026-12-14 16:46:51 UTC | diagnostic/disable-route-snapshotting-test | failure | Fix initial route for snapshotting diagnostic | 320af9e3491358c66802aecc02dbf29ac30fdf2f | [49339209301](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49339209301) |
| 1956 | 2026-12-14 16:51:08 UTC | diagnostic/disable-route-snapshotting-test | success | Correct initial route generation for snapshotting test | 6deb4ca0e51d78d4243f1a601e5f1c869f8c1b09 | [49340137059](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49340137059) |
| 1957 | 2026-12-14 17:28:13 UTC | fix/static-image-delay-route-snapshotting | cancelled | Run Flutter CI for snapshotting fix branch | d6009c06a5276a63e630ca3f550aa515a4bb3d43 | [49348052400](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49348052400) |
| 1958 | 2026-12-14 17:28:43 UTC | fix/static-image-delay-route-snapshotting | success | Record confirmed route snapshotting root cause and repair scope | 1c2373dabeb57543b38cedb52419a39f00af8610 | [49348162569](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49348162569) |
| 1959 | 2026-12-14 18:04:52 UTC | fix/static-image-delay-route-snapshotting | cancelled | Document production acceptance of route snapshotting image-delay fix | 576d38446bab0779f776362d7a1284c2853cc4a9 | [49355686911](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49355686911) |
| 1960 | 2026-12-14 18:04:55 UTC | fix/static-image-delay-route-snapshotting | cancelled | Document production acceptance of route snapshotting image-delay fix | 3de67570c67d0b5a1f7c09ec5db4c77110cb078c | [49355696623](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49355696623) |
| 1961 | 2026-12-14 18:04:58 UTC | fix/static-image-delay-route-snapshotting | success | Document production acceptance of route snapshotting image-delay fix | 1443be82d3f365641c2dad03bd77c6eb4fbc3842 | [49355709199](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49355709199) |
| 1962 | 2026-12-14 19:16:55 UTC | feature/purple-template-programmatic | success | assets: restore light and dark home backgrounds | 12683a8deff38a6cc028ef49ab239b649ea8e809 | [49370580233](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49370580233) |
| 1963 | 2026-12-14 21:14:04 UTC | feature/purple-template-programmatic | cancelled | Restore light and dark home artwork rendering | e9bcf02735733eacd157be76ab1969a665d202de | [49394356594](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49394356594) |
| 1964 | 2026-12-14 21:14:06 UTC | feature/purple-template-programmatic | cancelled | Register home artwork assets | 5eccaef4b7dbfb35cb6110a763d95e6e3542699d | [49394364269](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49394364269) |
| 1965 | 2026-12-14 21:14:08 UTC | feature/purple-template-programmatic | success | Test home artwork in light and dark themes | 7425b25df095cfb34194b814e96f3f6f410a9ac0 | [49394369436](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49394369436) |
| 1966 | 2026-12-14 21:25:50 UTC | feature/purple-template-programmatic | cancelled | Disable snapshotting on root and home list routes | ecee72927fb5c26fdd6cc993e5433465c96fdf95 | [49396752302](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49396752302) |
| 1967 | 2026-12-14 21:25:53 UTC | feature/purple-template-programmatic | success | Disable snapshotting on editor entry routes | 217a9cb4169d6d64522e8ecfdbcd16417408a039 | [49396762311](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49396762311) |
| 1968 | 2026-12-14 22:14:28 UTC | investigation/route-snapshotting-flutter-3.50.3 | failure | ci: enable pinned diagnostic builds on investigation branch | 33a244323bbcef4c0778340dcfda3811c3a47a5f | [49406272068](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49406272068) |
| 1969 | 2026-12-14 22:16:38 UTC | investigation/route-snapshotting-flutter-3.50.3 | success | fix diagnostics: watch animations only on transition routes | 05f5ee3957eea538ad3d93ebdcbb6cb7c74ea46c | [49406710493](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49406710493) |
| 1970 | 2026-12-14 22:35:56 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | test route snapshotting on selected home routes | aef5695e25d1ed9d36f9237b2d6744dcc373ac88 | [49410352079](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49410352079) |
| 1971 | 2026-12-14 22:35:59 UTC | investigation/route-snapshotting-flutter-3.50.3 | success | ci: build isolated route snapshotting A/B APKs | 478f988cb30fc8359a9686220e30dd1d245c2506 | [49410361675](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49410361675) |
| 1972 | 2026-12-15 09:05:32 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | docs: record route snapshotting A/B device results | b54d224681308d77891d9e3b775fcb5dc82b15ad | [49503954997](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49503954997) |
| 1973 | 2026-12-15 09:05:35 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | docs: log route snapshotting A/B device comparison | 757c655f2c5a0f09def106a7611bda0313ef3390 | [49503965278](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49503965278) |
| 1974 | 2026-12-15 09:08:35 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | docs: audit Flutter 3.50.3 route snapshot transition path | 8e6615fd722d5a8dfef393911fef7b14dab03929 | [49504494245](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49504494245) |
| 1975 | 2026-12-15 09:08:38 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | docs: record Flutter 3.50.3 transition source audit | e8240659001b2c14105f0331ca19b7a899dea3d8 | [49504503527](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49504503527) |
| 1976 | 2026-12-15 09:11:58 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | docs: record system back reproduction clarification | 70938bc95323878b14e6789ba8dd2ad448c01b86 | [49505086357](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49505086357) |
| 1977 | 2026-12-15 09:12:02 UTC | investigation/route-snapshotting-flutter-3.50.3 | success | docs: log system back clarification | 77df75292cc137dd4153bc9afd5bb0d2d95eec19 | [49505099160](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49505099160) |
| 1978 | 2026-12-15 09:20:50 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | docs: record three-button back retest for route snapshotting investig… | c5a6732d3567a3db5b6c6905dd014bd248a3107b | [49506664674](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49506664674) |
| 1979 | 2026-12-15 09:20:53 UTC | investigation/route-snapshotting-flutter-3.50.3 | success | docs: log Variant B three-button back reproduction | 48bcc5114014a31d4e5e83692a993f734930a941 | [49506673674](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49506673674) |
| 1980 | 2026-12-15 11:55:25 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | docs: record route-return reproduction findings | eb410650937b47523ec11e43293a44d01c4632ea | [49534185963](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49534185963) |
| 1981 | 2026-12-15 11:55:29 UTC | investigation/route-snapshotting-flutter-3.50.3 | success | docs: log route-return reproduction and transition review | 0e272672ea4214c7f51ff7d2b08d8c1692e36d81 | [49534196533](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49534196533) |
| 1982 | 2026-12-15 12:05:16 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | diagnostics: trace repeated Home image callbacks and returns | 7c9ee361db28c06a973d70a3b8034b5765d1ee9a | [49535903213](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49535903213) |
| 1983 | 2026-12-15 12:05:24 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | diagnostics: trace both Home artwork layout paths | 03c0c5602e5fefd0513ee11da718ddf4c6755b99 | [49535927558](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49535927558) |
| 1984 | 2026-12-15 12:05:37 UTC | investigation/route-snapshotting-flutter-3.50.3 | failure | ci: build one route-return diagnostics APK | b50dc9415e0de8d1b7abf5240789f44f85e9c45c | [49535967605](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49535967605) |
| 1985 | 2026-12-15 12:06:22 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | docs: record route-return diagnostic implementation | 5890fa34e64f1a43123d1fa9d1d2b979eea696a8 | [49536100900](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49536100900) |
| 1986 | 2026-12-15 12:06:25 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | docs: log route-return diagnostic implementation | f25c63c53122c61710686df2270c6bc28eef852c | [49536108843](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49536108843) |
| 1987 | 2026-12-15 12:12:19 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | Fix route snapshot diagnostics analyzer errors | c25e58a7b3e88fe62f11a09fb1fa8c8a1580f642 | [49537145468](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49537145468) |
| 1988 | 2026-12-15 12:12:23 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | Pass image frame context to diagnostics | 1b91bf88f63b03784b5b22d63ed347ec3845825d | [49537155356](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49537155356) |
| 1989 | 2026-12-15 12:12:26 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | Pass image frame context to diagnostics | 71e6b091b2f7f64d3a4e214ea19135a0ec985356 | [49537163810](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49537163810) |
| 1990 | 2026-12-15 12:12:36 UTC | investigation/route-snapshotting-flutter-3.50.3 | failure | Guard nullable route snapshot diagnostics | 4247d8dc85bab51ba5cfa73bf09cd858dc713d06 | [49537193845](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49537193845) |
| 1991 | 2026-12-15 12:14:14 UTC | investigation/route-snapshotting-flutter-3.50.3 | failure | Fix promoted route null-aware diagnostic access | c96c92342356034661c36ab5bbd6fc5e912433b5 | [49537475743](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49537475743) |
| 1992 | 2026-12-15 12:21:22 UTC | investigation/route-snapshotting-flutter-3.50.3 | success | Fix nullable route promotion in snapshot diagnostics | 2030f56000a424a2dd082f8dffca96b148332483 | [49538744104](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49538744104) |
| 1993 | 2026-12-15 13:07:30 UTC | investigation/route-snapshotting-flutter-3.50.3 | success | Add in-app back arrow to exams list for route return test | 7b7086b2c34e9017ed76e13649fc5188c9706a7d | [49547194841](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49547194841) |
| 1994 | 2026-12-15 13:37:42 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | Add route snapshotting return investigation document | 894c98387c0e49306d7911bb992484b056498a17 | [49552979868](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49552979868) |
| 1995 | 2026-12-15 13:43:19 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | Document source audit and minimal snapshotting test matrix | 5bc451d831e61b345c9371f599ff7306e1f90255 | [49554067746](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49554067746) |
| 1996 | 2026-12-15 13:43:29 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | Replace superseded preliminary classification with audited results | 3b21a1d384187b5d97303536fb37f2a963b13813 | [49554102589](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49554102589) |
| 1997 | 2026-12-15 13:43:54 UTC | investigation/route-snapshotting-flutter-3.50.3 | success | Clarify audited classification section status | b3df759a7b52a40bdb8eed3a76a91879fcb30703 | [49554182421](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49554182421) |
| 1998 | 2026-12-15 14:11:10 UTC | investigation/route-snapshotting-flutter-3.50.3 | success | docs: clarify excluded code-review factors #6 and #12 | 79d3620ec263d5ff31eacaa375deb215cccaa870 | [49559648049](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49559648049) |
| 1999 | 2026-12-15 14:19:03 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | docs: reclassify runtime factors into device tests | 26069617caff9db509d498981887aa5ef6d4cc7d | [49561284374](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49561284374) |
| 2000 | 2026-12-15 14:19:20 UTC | investigation/route-snapshotting-flutter-3.50.3 | success | docs: order device-test factors numerically | 6333736dfd4add1f93f5a05ec96b4080837c98df | [49561342524](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49561342524) |
| 2001 | 2026-12-15 14:45:31 UTC | investigation/route-snapshotting-flutter-3.50.3 | success | docs: add approved causal investigation table for 12 factors | 80d43d8a9b18322608541a31c9aef5f7420a6722 | [49566894763](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49566894763) |
| 2002 | 2026-12-15 16:31:07 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | test: separate Home and Exams snapshotting controls | a2b806241b94e049830b1c89cd8567d869320ab8 | [49590242012](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49590242012) |
| 2003 | 2026-12-15 16:31:25 UTC | investigation/route-snapshotting-flutter-3.50.3 | success | ci: build isolated Route Snapshotting variants C and D | d5572493f61ec84972c63733279f362c6e71696c | [49590308132](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49590308132) |
| 2004 | 2026-12-15 16:53:19 UTC | investigation/route-snapshotting-flutter-3.50.3 | success | docs: record isolated Home snapshotting test results | cd1366882833e32facce93909b366699488a29af | [49595125603](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49595125603) |
| 2005 | 2026-12-15 17:04:02 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | diagnostics: trace home artwork cache and first frame | 0647865981c8d905baf988b9dfc07c4343ae0921 | [49597496976](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49597496976) |
| 2006 | 2026-12-15 17:04:33 UTC | investigation/route-snapshotting-flutter-3.50.3 | failure | diagnostics: add home build timing markers | 1d0015bed3c8266e0e90cc7bb13add682ae6dee7 | [49597612499](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49597612499) |
| 2007 | 2026-12-15 17:07:00 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | diagnostics: observe home image stream without bypassing scroll aware… | db6d33e767f6e0d14ff78192eb60176459b23349 | [49598147104](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49598147104) |
| 2008 | 2026-12-15 17:07:58 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | diagnostics: keep image stream probe opt-in | f268c4b87e565c184813ae8692137c39375ae8f1 | [49598352624](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49598352624) |
| 2009 | 2026-12-15 17:08:28 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | diagnostics: preserve image stream error reporting | 3ae9823cf914a4085ef5ea41c15b62001ba96765 | [49598460490](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49598460490) |
| 2010 | 2026-12-15 17:09:05 UTC | investigation/route-snapshotting-flutter-3.50.3 | failure | diagnostics: keep home probes out of normal image path | cc62baf1d9f9ba2f38d738e78793d2fd5fc1ee7d | [49598593400](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49598593400) |
| 2011 | 2026-12-15 17:42:07 UTC | investigation/route-snapshotting-flutter-3.50.3 | failure | ci: build only route-return diagnostic APK C | 7f4f946a92ee05fe66037648b83f1ea32807876b | [49605670337](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49605670337) |
| 2012 | 2026-12-15 17:44:00 UTC | investigation/route-snapshotting-flutter-3.50.3 | failure | Fix home return diagnostic listener registration | 3954e920087b85b090229c6e1e838279dba0778f | [49606057155](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49606057155) |
| 2013 | 2026-12-15 17:47:57 UTC | investigation/route-snapshotting-flutter-3.50.3 | success | Remove redundant Flutter imports from home page diagnostics | ebeb2ff45d2a0cfe41c83f81a8058b73fd2bcbbf | [49606877913](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49606877913) |
| 2014 | 2026-12-15 18:22:21 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | docs: record C diagnostic findings and source review | 5c63ec1c7ea38b184f944c3c865c20348f3a8a78 | [49614021459](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49614021459) |
| 2015 | 2026-12-15 18:23:33 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | diagnostics: trace home image cache and artwork decode | daaaa24e0209f6f9281e62f50c76ecc2301f324a | [49614267488](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49614267488) |
| 2016 | 2026-12-15 18:23:35 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | diagnostics: correlate home return frames and raster timing | ca6191fc777b91a1f9092f1bc9a8c751da5f6cbf | [49614275578](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49614275578) |
| 2017 | 2026-12-15 18:24:01 UTC | investigation/route-snapshotting-flutter-3.50.3 | failure | docs: record approved diagnostic instrumentation changes | ff26f185161212f3194dee4f7aefc588b695523f | [49614366565](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49614366565) |
| 2018 | 2026-12-15 18:25:51 UTC | investigation/route-snapshotting-flutter-3.50.3 | failure | fix(diagnostics): import FramePhase for frame timing probes | c2bf327df67121652ceae3108eacf8f5d85d8ceb | [49614745016](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49614745016) |
| 2019 | 2026-12-15 18:27:11 UTC | investigation/route-snapshotting-flutter-3.50.3 | success | fix(diagnostics): scope deprecation ignore to material import | 150276bde01c07257421a07aac4b6283a2839881 | [49615017724](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49615017724) |
| 2020 | 2026-12-15 19:01:33 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | docs: record route snapshotting source review and next test | 85da8666c8998abad102973945789de88064bd4e | [49622078956](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49622078956) |
| 2021 | 2026-12-15 19:01:42 UTC | investigation/route-snapshotting-flutter-3.50.3 | failure | test: disable Android route snapshotting in diagnostic C | 0d2bfab95da35b805e28b9a7a65fb759a2fba9d2 | [49622107454](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49622107454) |
| 2022 | 2026-12-15 19:02:50 UTC | investigation/route-snapshotting-flutter-3.50.3 | cancelled | fix: retain platform fallback transition builders | cafb1c42856f34d3d2f896600c7a6f56af81452a | [49622337825](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49622337825) |
| 2023 | 2026-12-15 19:04:18 UTC | investigation/route-snapshotting-flutter-3.50.3 | success | docs: record Android snapshot test implementation and CI correction | a03e04a3e98bcb7666485a39a0e9853ea520519f | [49622645134](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49622645134) |
| 2024 | 2026-12-15 19:31:37 UTC | investigation/route-snapshotting-flutter-3.50.3 | success | docs: record conclusive phone result for Android route snapshot test | 991c7d5186b3057dda2e92f5e72c774901c7a56c | [49628269616](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49628269616) |
| 2025 | 2026-12-16 03:49:00 UTC | work/android-route-snapshotting-release | success | ci: run verification and APK build on route snapshotting branch | 28bfe1356cc29cbcfea522024bb058887c71fab5 | [49713119080](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49713119080) |
| 2026 | 2026-12-16 04:29:06 UTC | work/snapshot-root-cause-1965-clean | success | Apply temporary Android snapshotting workaround on 1965 baseline | 86aaf0d8070940d24c26ee9ed2930e15af601655 | [49718589887](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49718589887) |
| 2027 | 2026-12-16 09:30:40 UTC | investigation/image-stream-lifecycle-predictive-back | cancelled | ci: build image lifecycle predictive back diagnostic APK | 1c4f600d3f40a7a51b0136d57cae352a31c72cdc | [49764600529](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49764600529) |
| 2028 | 2026-12-16 09:30:51 UTC | investigation/image-stream-lifecycle-predictive-back | cancelled | ci: enable lifecycle diagnostic APK on isolated branch | efa2299d9cdd10d9186f384db09dc3beb14a2648 | [49764638344](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49764638344) |
| 2029 | 2026-12-16 09:31:13 UTC | investigation/image-stream-lifecycle-predictive-back | cancelled | diag: capture home layout once per return cycle | 3d9ba23d69610bfb66c53076b6c36972f464a5c0 | [49764707412](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49764707412) |
| 2030 | 2026-12-16 09:32:09 UTC | investigation/image-stream-lifecycle-predictive-back | cancelled | diag: trace Flutter keepAlive handle lifecycle in CI SDK | a6d83030c34a68edbcfc91c1768c4743930aa087 | [49764874908](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49764874908) |
| 2031 | 2026-12-16 09:32:19 UTC | investigation/image-stream-lifecycle-predictive-back | failure | diag: correct Flutter SDK trace interpolation | b56a49dc57967fcbec7220e1de5aa634c8da793d | [49764908538](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49764908538) |
| 2032 | 2026-12-16 09:33:54 UTC | investigation/image-stream-lifecycle-predictive-back | success | diag: use installed Flutter SDK path for image lifecycle probe | c94ee90fbb57028621ad838e1e632642273e9183 | [49765197647](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49765197647) |
| 2033 | 2026-12-16 09:55:07 UTC | investigation/image-stream-lifecycle-predictive-back | cancelled | Make ImageState SDK diagnostics provider-agnostic | 65d12bff3a4050c1fd625ad5624e1f8e1322224b | [49769070155](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49769070155) |
| 2034 | 2026-12-16 09:55:10 UTC | investigation/image-stream-lifecycle-predictive-back | cancelled | Make home lifecycle and layout probes synchronous | 2cfa79cae60bb987db643675327a7d0416dcb21f | [49769079491](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49769079491) |
| 2035 | 2026-12-16 09:55:12 UTC | investigation/image-stream-lifecycle-predictive-back | failure | Add explicit home artwork build probe | 1f018bb80665150fb32233e59aed0483a113bdaa | [49769085590](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49769085590) |
| 2036 | 2026-12-16 09:56:56 UTC | investigation/image-stream-lifecycle-predictive-back | failure | Fix Flutter 3.50.3 instrumentation constructor anchor | fd8e54b023697a03258696728b2e97a62fb4b5c5 | [49769400892](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49769400892) |
| 2037 | 2026-12-16 09:59:06 UTC | investigation/image-stream-lifecycle-predictive-back | failure | Fix Flutter 3.50.3 ImageState instrumentation anchors | c224c1f464c8b0c4d3dfdda0adfc3e378b4cd4a5 | [49769780923](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49769780923) |
| 2038 | 2026-12-16 10:00:28 UTC | investigation/image-stream-lifecycle-predictive-back | cancelled | Repair YAML block indentation in Flutter SDK diagnostic script | 885c69a2fa43a0d225eecbc4b973a7edaeeaa765 | [49770031558](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49770031558) |
| 2039 | 2026-12-16 10:00:38 UTC | investigation/image-stream-lifecycle-predictive-back | failure | Align diagnostic patch literals with Flutter 3.50.3 source | 825a0f803307068e2f87c30e5ac3ace1d51d1660 | [49770067622](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49770067622) |
| 2040 | 2026-12-16 10:02:20 UTC | investigation/image-stream-lifecycle-predictive-back | failure | Use single-line Flutter ImageState listen anchor | 15298693dfd899f6d4ecca56ca9cb36ac369c197 | [49770386953](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49770386953) |
| 2041 | 2026-12-16 10:03:50 UTC | investigation/image-stream-lifecycle-predictive-back | failure | Use unique single-line ImageState dispose anchor | 78ec2a6e1a109d255bd2b33438b23185b48c19ee | [49770659341](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49770659341) |
| 2042 | 2026-12-16 10:05:21 UTC | investigation/image-stream-lifecycle-predictive-back | success | Import synchronous diagnostic logger explicitly | 42819a809dd594bb781a135958c2fda854ffb06f | [49770942014](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49770942014) |
| 2043 | 2026-12-16 10:28:47 UTC | investigation/image-stream-lifecycle-predictive-back | failure | Trace image lifecycle dependency changes and keep-alive disposal origin | 3042c3a036dab57a5f60651903d307cd1a4d3139 | [49775274373](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49775274373) |
| 2044 | 2026-12-16 10:32:24 UTC | investigation/image-stream-lifecycle-predictive-back | success | Fix StackTrace diagnostic string escaping | e1b87d935d573856b4cb6711c775d24893e6685a | [49775940107](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49775940107) |
| 2045 | 2026-12-16 11:30:35 UTC | investigation/image-stream-lifecycle-predictive-back | failure | Add causal image cache and render lifecycle diagnostics | c01cb2ffb5490fdf274fe5ed16a5d73bee449541 | [49786380715](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49786380715) |
| 2046 | 2026-12-16 11:30:56 UTC | investigation/image-stream-lifecycle-predictive-back | failure | Refine stream identity and add frame timing diagnostics | 0591b1f7d30bfde0d510346782737fc0cc6474f8 | [49786445879](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49786445879) |
| 2047 | 2026-12-16 11:31:27 UTC | investigation/image-stream-lifecycle-predictive-back | failure | Enable release frame timing and cache clear before-after evidence | 75a594ecc44cae84dfc895029daf25dd59acd4a4 | [49786541369](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49786541369) |
| 2048 | 2026-12-16 11:31:39 UTC | investigation/image-stream-lifecycle-predictive-back | failure | Fix diagnostic workflow instrumentation ordering | 1d8a84d792269c76ffcc56b18a978e17f4a18c78 | [49786575448](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49786575448) |
| 2049 | 2026-12-16 11:31:51 UTC | investigation/image-stream-lifecycle-predictive-back | failure | Enable FrameTiming capture in release diagnostic builds | 23338a488bb942662473afe2959a2efe3b302862 | [49786609943](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49786609943) |
| 2050 | 2026-12-16 11:31:58 UTC | investigation/image-stream-lifecycle-predictive-back | failure | Correct FrameTiming source anchor indentation | 226b41e085e51a130f4fce33d05f788fc409368f | [49786630228](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49786630228) |
| 2051 | 2026-12-16 11:33:44 UTC | investigation/image-stream-lifecycle-predictive-back | failure | Fix YAML indentation in diagnostic FrameTiming injection | 75148ae467108357bd9d9d3eb9310b2570c76aaa | [49786943551](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49786943551) |
| 2052 | 2026-12-16 11:35:17 UTC | investigation/image-stream-lifecycle-predictive-back | failure | Target ImageCache.clear implementation, not doc example | d7f04d9095fe8943f2bc11ca6c899433efcb6319 | [49787213936](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49787213936) |
| 2053 | 2026-12-16 11:46:26 UTC | investigation/image-stream-lifecycle-predictive-back | failure | Make ImageCache clear instrumentation anchor robust | ebe7daabd0ae90cd8ce06753e9cfddbf61856281 | [49789147779](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49789147779) |
| 2054 | 2026-12-16 11:46:36 UTC | investigation/image-stream-lifecycle-predictive-back | failure | Correct newline check in diagnostic anchor guard | 12abc37b1b7209d70ece078e244563efca2ae910 | [49789177284](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49789177284) |
| 2055 | 2026-12-16 11:49:45 UTC | investigation/image-stream-lifecycle-predictive-back | success | Restore last known-good diagnostic workflow baseline | 2973a2b2b72618ae847c49d7812942a181fdaece | [49789713681](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49789713681) |
| 2056 | 2026-12-16 12:29:34 UTC | investigation/image-stream-lifecycle-predictive-back | success | Add causal image cache, paint, and lifecycle probes | 949aadc2c163e987baea4763861cbc21df073b38 | [49796829692](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49796829692) |
| 2057 | 2026-12-16 12:53:21 UTC | investigation/image-stream-lifecycle-predictive-back | failure | Instrument SnapshotWidget raster capture and reuse for root-cause proof | 17ac46d4ca7bb1a9485ae9a14a1e776e9df1f515 | [49801194065](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49801194065) |
| 2058 | 2026-12-16 12:57:17 UTC | investigation/image-stream-lifecycle-predictive-back | success | Fix SnapshotWidget reuse probe insertion before painter call | 799892215bd6bd9102bd1937b1a8ce9f056e7515 | [49801912359](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49801912359) |
| 2059 | 2026-12-16 13:27:35 UTC | investigation/image-stream-lifecycle-predictive-back | failure | Retain the last decoded home artwork frame across image stream reloads | 3ca2bfe6cbdd3122824324e8a187a01a2670a400 | [49807701055](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49807701055) |
| 2060 | 2026-12-16 13:28:55 UTC | investigation/image-stream-lifecycle-predictive-back | cancelled | Merge retained-frame reset into existing artwork lifecycle update | 5eeca2bfef1620f257e620c6a64362e3a826420c | [49807953919](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49807953919) |
| 2061 | 2026-12-16 13:29:13 UTC | investigation/image-stream-lifecycle-predictive-back | success | Document required image snapshot lifecycle regression probes | d981110ff53472f1235108ccd5dedbd7c6665187 | [49808008400](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49808008400) |
| 2062 | 2026-12-16 16:17:35 UTC | diagnostic/ab-flutter-material | cancelled | Enable CI for isolated Material A/B diagnostics | e35fdfd433af7e9d27be0d24a04ec5c4d3ec187f | [49844034951](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49844034951) |
| 2063 | 2026-12-16 16:17:39 UTC | diagnostic/ab-material-ui | cancelled | Enable CI for isolated Material A/B diagnostics | 213e31629288c3fa9541fd9822ab045f9784ab18 | [49844047333](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49844047333) |
| 2064 | 2026-12-16 16:17:41 UTC | diagnostic/ab-flutter-material | cancelled | Use Flutter Material theme types in diagnostic control | 6597a24a3d2d001614474d7fde503594f1636c91 | [49844054324](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49844054324) |
| 2065 | 2026-12-16 16:17:44 UTC | diagnostic/ab-flutter-material | cancelled | Use Flutter MaterialApp root in diagnostic control | 108103e48ddebff1a9893531c37587208372f822 | [49844065387](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49844065387) |
| 2066 | 2026-12-16 16:18:08 UTC | diagnostic/ab-flutter-material | cancelled | Use Flutter Material widgets for isolated lifecycle control | e6c3b7d8980076d00cd56ae0aec3ae1334750a32 | [49844155940](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49844155940) |
| 2067 | 2026-12-16 16:18:12 UTC | diagnostic/ab-flutter-material | cancelled | Exclude migrated offstage flow from Flutter control build | d4e93b40b157e720b47792f00efd9dd195814e4f | [49844172046](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49844172046) |
| 2068 | 2026-12-16 16:18:14 UTC | diagnostic/ab-flutter-material | failure | Document isolated home artwork Material A/B protocol | 980e5f3ab45fc02b8c0d373661fe767055a6423e | [49844178330](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49844178330) |
| 2069 | 2026-12-16 16:18:18 UTC | diagnostic/ab-material-ui | success | Document isolated home artwork Material A/B protocol | a53e031f46509bedd2761cd8601f8f772521a211 | [49844193818](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49844193818) |
| 2070 | 2026-12-16 16:40:37 UTC | diagnostic/ab-flutter-material | cancelled | Correct Flutter Material root import in control build | a66901ef2868a79337ca6e186048af716d8e2ce8 | [49849115072](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49849115072) |
| 2071 | 2026-12-16 16:40:40 UTC | diagnostic/ab-flutter-material | cancelled | Limit control analysis to lifecycle diagnostic source | bf3676a23b5e3604cb784004c14c7ee89f829ccc | [49849125877](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49849125877) |
| 2072 | 2026-12-16 16:40:47 UTC | diagnostic/ab-flutter-material | failure | Trigger corrected Flutter Material control CI | 53e3af061d186a411245b2a5304bc12b5c16469f | [49849152165](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49849152165) |
| 2073 | 2026-12-16 16:56:54 UTC | diagnostic/ab-flutter-material | failure | Fix Flutter Material localization import in A/B control | 0aa7fcc0e33fb168969fe083a854d04520576bc3 | [49852627654](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49852627654) |
| 2074 | 2026-12-16 17:01:38 UTC | diagnostic/ab-flutter-material | cancelled | Allow expected deprecation infos in Flutter Material A/B control | a3dc8d1e740ade4c52add1b71975b2009aadd47d | [49853638522](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49853638522) |
| 2075 | 2026-12-16 17:01:53 UTC | diagnostic/ab-flutter-material | failure | Trigger Flutter Material A control retry | 414948f0aad8651f644bd0e256d50043d300bca7 | [49853693214](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49853693214) |
| 2076 | 2026-12-16 17:07:22 UTC | diagnostic/ab-flutter-material | cancelled | Scope Flutter Material A control tests to home lifecycle | 51dbd70071a81ecec36b404414590640724ab1e7 | [49854919470](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49854919470) |
| 2077 | 2026-12-16 17:07:29 UTC | diagnostic/ab-flutter-material | success | Trigger scoped Flutter Material A control CI | e05068871d99a0a5876c1d3deb5fac7677fc6307 | [49854944119](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49854944119) |
| 2078 | 2026-12-16 17:38:21 UTC | diagnostic/c-material-ui-gapless-artwork | cancelled | Run CI for Material UI artwork lifecycle diagnostic C | efaacdc4bf326cb3fa8dfac11bef01cca36e0c0c | [49861633916](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49861633916) |
| 2079 | 2026-12-16 17:38:22 UTC | diagnostic/c-material-ui-gapless-artwork | success | Document isolated Material UI artwork diagnostic C | d4cd87910d462bf8a04c4ff7dfbad5bc40f73e09 | [49861640275](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49861640275) |
| 2080 | 2026-12-16 18:24:07 UTC | diagnostic/runtime-isolation-panel | failure | Run CI for runtime isolation panel branch and analyze diagnostic UI | a3e9cf4c675edc501816da43449cc9a54727af99 | [49871309007](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49871309007) |
| 2081 | 2026-12-16 18:25:20 UTC | diagnostic/runtime-isolation-panel | cancelled | Fix diagnostic image frame builder and settings callback const issue | 2717f3aa5b6f53e1353c7e40aa6007053d36b950 | [49871561765](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49871561765) |
| 2082 | 2026-12-16 18:25:30 UTC | diagnostic/runtime-isolation-panel | failure | Trigger CI after runtime isolation panel corrections | fb46956bce92367cd82357c7e8a91c4b4685379d | [49871597490](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49871597490) |
| 2083 | 2026-12-16 18:27:25 UTC | diagnostic/runtime-isolation-panel | cancelled | Remove redundant image frame fallback in both artwork branches | cd8f0b5fcf31f5482e49f53a4371eba76bdf2783 | [49871996097](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49871996097) |
| 2084 | 2026-12-16 18:27:29 UTC | diagnostic/runtime-isolation-panel | cancelled | Run CI after final analyzer cleanup | d3ba3de3b128c56e822a03954970611cb794d6d1 | [49872012680](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49872012680) |
| 2085 | 2026-12-16 18:34:02 UTC | diagnostic/runtime-isolation-panel | cancelled | Keep diagnostic logging available in release APK tests | 70e193c39175ab30847dc76622ec42a674247cec | [49873376417](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49873376417) |
| 2086 | 2026-12-16 18:34:04 UTC | diagnostic/runtime-isolation-panel | cancelled | Preserve new-exam action when hidden flow is isolated | 04949e3500c8ee99df9f40283f6fee382216cec0 | [49873383727](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49873383727) |
| 2087 | 2026-12-16 18:34:09 UTC | diagnostic/runtime-isolation-panel | failure | Validate final diagnostic panel safety adjustments | 750b67a5e3bcab742afa50cbba5e8d0b8aa48423 | [49873402303](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49873402303) |
| 2088 | 2026-12-16 18:35:59 UTC | diagnostic/runtime-isolation-panel | cancelled | Remove redundant diagnostics foundation import | 62b2a8c0e50db2640289edab72c12eebb4f0bc49 | [49873790381](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49873790381) |
| 2089 | 2026-12-16 18:36:04 UTC | diagnostic/runtime-isolation-panel | success | Run CI after final diagnostics import cleanup | 1c52e49c6304858f8fc443fea5f95637984f5917 | [49873804321](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49873804321) |

## 5. أدلة الهاتف مقابل أدلة CI

### أدلة هاتف/مستخدم يجب إبقاؤها منفصلة
- #2023 ثم #2024: قبول ميداني لحالة إخراج التطبيق يدويًا إلى خلفية Android ثم العودة، وفق توضيح المستخدم بتاريخ 17 ديسمبر.
- #2061: الاحتفاظ بآخر إطار صورة؛ تحسن أبلغ عنه المستخدم في سيناريو background/resume المختبر.
- #2079: gaplessPlayback=true في موضعي صورة الخلفية؛ أكد المستخدم التحسن في الاختبارات المتكررة.
- #2089: A/B لتجهيز الخلفية وتوقيت استخراج لون الحافة؛ النتيجة المرصودة مرتبطة بتركيبة الإعدادات التي اختُبرت، ولا تعزل استخراج لون الحافة كسبب وحيد.

### تفاصيل Jobs التي تمت مراجعتها
- #2089: Analyze وTest وBuild APK وUpload release APK؛ كلها نجحت.
- #2079: Analyze وTest وBuild APK ورفع APK؛ كلها نجحت.
- #2061: instrumentation لـ ImageStream keep-alive وcache eviction والرسم وlifecycle وSnapshotWidget raster identity/reuse؛ Analyze وTest وبناء ورفع APK التشخيصي C نجحت، بينما تخطى workflow بناء/رفع APK release الاعتيادي.
- #2023 و#2024: Analyze وTest وبناء ورفع APK التشخيصي C نجحت، وتخطى بناء APK release الاعتيادي.
- #2003 و#2004: بناء ورفع نسختي C وD نجح في #2003؛ #2004 سجل النتائج.
- #1971: بناء ورفع نسختي A وB نجح.
- #1958 و#1961 و#1951 و#2026: بناء ورفع APK release نجح.

هذه تفاصيل التشغيلات التي تمت مراجعة Jobs الخاصة بها؛ لا تعني أن كل تشغيل آخر استخدم الخطوات نفسها.

## 6. حدود ما يمكن الجزم به

1. عنوان التشغيل وحده لا يثبت كل الملفات التي تغيرت أو كامل محتوى commit.
2. نجاح CI لا يثبت نتيجة ميدانية على جهاز المستخدم.
3. لا يمكن نسبة كل تشغيل ملغى إلى عطل في التطبيق؛ قد يكون إلغاءً لاستبداله بتشغيل أحدث.
4. بعض تجارب Route Snapshotting كانت عن تنقل داخلي أو عودة صفحة، وبعضها بقي غامضًا من حيث حدوث Android background/resume. لا يجوز تصنيفها جميعًا كاختبارات للعطل الأصلي.
5. نتيجة #2023 مصححة بحسب توضيح المستخدم: اختبار background/resume اليدوي، وليس اختبار تنقل داخلي فقط.
6. منتقي PDF مسار منفصل: NOON يفتح منتقي ملفات Android، فيفقد foreground تلقائيًا ثم يعود. نجاح #2023 لا يثبت إصلاح هذا المسار.
7. لا يثبت هذا السجل أن material_ui أو Flutter ImageCache أو استخراج لون الحافة هو السبب الجذري.
8. لا يبرر هذا التدقيق إنشاء محرك صور شامل أو إعادة بناء منظومة الصور قبل حسم سبب العطل الفعلي في العودة اليدوية وفي العودة من منتقي PDF.

## 7. الحالة المعتمدة بعد التدقيق

- النطاق الأصلي: Android background ثم resume، وليس التنقل الطبيعي داخل التطبيق.
- مواضع التطبيق التي يجب تمييزها: Home وExams وTests وتدفق PDF upload.
- محفز منتقي PDF تلقائي ومختلف عن التبديل اليدوي للتطبيق.
- #2023/#2024: قبول ميداني لحالة العودة اليدوية من الخلفية.
- #2061/#2079/#2089: تدخلات وأدلة منفصلة، لا تُدمج في سبب جذري واحد.
- مسار مقارنة Flutter Material وmaterial_ui بقي تشخيصيًا؛ لا يثبت وحده المسؤولية.
- لا تغييرات في كود التطبيق أو main نتيجة هذا التدقيق.

## 8. المراجع الأساسية

- #2023: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49622645134
- #2024: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49628269616
- #2061: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49808008400
- #2079: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49861640275
- #2089: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49873804321
- تصحيح النطاق: docs/investigations/NOON_BACKGROUND_RETURN_SCOPE_CORRECTION.md
- التدقيق الموحد للأدلة: docs/investigations/NOON_BACKGROUND_RETURN_UNIFIED_EVIDENCE_AUDIT.md

---

الخلاصة: يحفظ هذا السجل جميع أرقام التشغيل من 1929 إلى 2089 كما ظهرت في GitHub، ويفصل الأعمال المستقلة عن الاختبارات الميدانية ونجاح CI. أي قرار تقني لاحق يجب أن ينطلق من سيناريو background/resume الفعلي، وأن يعامل منتقي PDF كمسار مستقل، وألا ينسب السبب إلى مكتبة أو آلية بعينها دون دليل سببي.
