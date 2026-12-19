# تقرير التدقيق التقني للمرحلة الأولى — نظام الثيم المركزي NOON

- **التاريخ:** 19 ديسمبر 2026
- **الفرع:** `feature/central-theme-system`
- **نوع التدقيق:** قراءة فقط
- **الحالة:** المرحلة الأولى مغلقة رسميًا بعد المراجعة النهائية واعتماد المستخدم في 19 ديسمبر 2026؛ لا يتضمن ذلك بدء المرحلة الثانية أو تفويض التنفيذ
- **المرجع المجمد:** #1967 — `217a9cb4169d6d64522e8ecfdbcd16417408a039`

## 1. الملخص التنفيذي

المشروع لا يبدأ من الصفر: توجد نواة ثيم مركزية فعالة في `AppTheme`، ويطبقها `ExamEditorApp` على جذر `MaterialApp`. لكن طبقة الهوية البصرية المركزية غير مكتملة؛ فهناك ألوان وأنماط نصية وقيم مظهرية ما زالت محلية في الرئيسية، وقائمة الامتحانات، ومنتقي التاريخ، وأجزاء من المحرر.

أهم نتيجة معمارية هي ضرورة الفصل الصارم بين:
1. **واجهة التطبيق:** الشاشات، أشرطة الأدوات، الأزرار، القوائم، النوافذ، ومكونات التفاعل.
2. **محتوى المستند:** ورقة A4، القالب، العلامة المائية، الشعار، نصوص الأسئلة، تخطيط الدرجات، الرسومات، وصور PDF المستوردة.

لا يجوز تطبيق ألوان الثيم العامة على محتوى الورقة أو تغيير هندسته تلقائيًا. ويجب التعامل مع المحرر بوصفه شاشة مختلطة تحتوي النوعين.

لا توجد في هذه المرحلة توصية بترقية جماعية للاعتماديات. بعض الإصدارات الجديدة متوافقة مبدئيًا مع Dart الحالي، لكن بعضها يتضمن تغييرات API أو منصة أو سلوكًا في PDF والطباعة.

## 2. حدود التدقيق والأدلة

تمت مراجعة:
- شجرة المشروع وملفات Dart الإنتاجية والاختبارات.
- `pubspec.yaml` و`pubspec.lock`.
- نقطة تشغيل التطبيق ومالك الثيم وجذر Material.
- صفحات الرئيسية والإعدادات وقائمة الامتحانات والمحرر وأدوات الأسئلة.
- مكونات منتقي التاريخ والقوالب والرسومات.
- سجلات الترحيل المعماري وخطة التنفيذ المعتمدة.
- إعداد CI وإصدارات الحزم المنشورة وتوثيق Flutter الرسمي.

### خط الأساس

- Flutter stable: `3.50.3`.
- Dart SDK المطابق رسميًا: `3.14.3`.
- CI baseline #2095: نجاح التحليل والاختبارات الـ73 وبناء Release APK.
- المستخدم أكد تثبيت APK #2095 واختباره على الهاتف دون ملاحظات.
- ملف Android الأصلي غير موجود في المستودع؛ CI ينشئ scaffold باستخدام `flutter create --platforms=android .` ثم يضبط compile SDK إلى 36.

### قيود التحقق ومصدر الأدلة

بيئة المراجعة التفاعلية لا تحتوي على `flutter` أو `dart` executables، لذلك لم تُنفّذ أوامر Flutter/Dart محليًا داخل جلسة التدقيق. عوضًا عن ذلك، نُفذت الأوامر المطلوبة في بيئة CI مثبتة الإصدارات ضمن workflow run `50468179922` على commit التدقيق `3447ad8ada064a3340142ba29140f4f81256e041`، وحُفظت مخرجاتها في artifact `17301504477`.

تضمنت المخرجات الناجحة `flutter pub get --enforce-lockfile` و`dart pub outdated` و`dart pub deps --style=compact` و`flutter analyze` و`flutter test` وفحص سلامة manifest. جرى استخراج نتائج الاعتماديات ودمجها في القسمين 15.4 و18 خلال Round 019. كما تأكد تطابق بصمتي `pubspec.yaml` و`pubspec.lock` في commit التدقيق مع الفرع الحالي، ما يجعل دليل حل الاعتماديات صالحًا للـmanifest والـlockfile الحاليين.

يظل CI #2095 دليل خط الأساس والبناء السابق، بينما run `50468179922` هو دليل أوامر التدقيق التقني. لا يُدّعى أن أوامر Dart/Flutter أُعيد تشغيلها محليًا في جلسة المراجعة.

## 3. النتائج المعمارية

### 3.1 ما هو مركزي بالفعل

- `lib/app/app_theme.dart` يملك `AppTheme.mode` و`lightTheme` و`darkTheme`.
- `lib/app/exam_editor_app.dart` هو موضع تركيب `MaterialApp` وربط `themeMode` والثيمين.
- `lib/main.dart` يستدعي `AppTheme.load()` قبل `runApp`.
- خيار Light/Dark/System موجود، ويصل تغيير Light/Dark من صفحة الإعدادات إلى الصفحة الرئيسية ومسار الامتحان في اختبار الواجهة.

### 3.2 ما لم يصبح مركزيًا بعد

لم تظهر طبقة NOON Design Tokens شاملة أو `ThemeExtension` مخصصة في كود التطبيق. توجد قيم محلية كثيرة، بعضها خاص بالهوية البصرية وبعضها خاص بالمستند. لذلك لا ينبغي نقلها جميعًا إلى `ColorScheme` دون تصنيف.

### 3.3 حدود Material

- ملفات التطبيق الإنتاجية التي تمت مراجعتها تستورد Material من `package:material_ui/material_ui.dart`.
- لم يظهر استيراد إنتاجي لـ`package:flutter/material.dart` أو `package:flutter/cupertino.dart`.
- الاستيراد القديم الظاهر في `test/exam_loading_transition_diagnostic_test.dart` مقصود لاختبار الفرق بين الشجرة القديمة والجديدة.
- لا يوجد `MaterialUiCompatibilityBridge` في جذر التطبيق، ولم يثبت وجود Widget Material قديم نشط يتطلب إضافته.

## 4. مصفوفة الملفات والمخاطر

| الملف/المجموعة | الوضع الحالي | الملاحظة والمخاطر | الأولوية |
|---|---|---|---|
| `lib/app/app_theme.dart` | مالك الثيم المركزي | يستخدم SharedPreferences legacy API؛ تغيير الحالة في الذاكرة يسبق نجاح الكتابة الدائمة | عالية |
| `lib/app/exam_editor_app.dart` | جذر Material واحد | locale مثبت على العربية مع إعلان دعم en_US؛ يلزم توثيق المقصود من locale الإنجليزية | متوسطة |
| `lib/main.dart` | تحميل الثيم قبل التشغيل | فشل تحميل التفضيل قد يمنع الوصول إلى runApp؛ لا توجد معالجة خطأ ظاهرة | متوسطة |
| `lib/features/home/noon_home_page.dart` | لوحة Light/Dark محلية مرتبطة بالعمل الفني | ألوان محلية وخط NotoKufiArabic؛ مرشح لتجميع القيم دون تغييرها | متوسطة |
| `lib/features/exams/exam_home_page.dart` | يستعمل Theme في أجزاء | AppBar وشريط الحالة لهما ألوان ثابتة خاصة بالهوية | متوسطة |
| `lib/features/settings/settings_page.dart` | استهلاك جيد لـTheme.of | بعض TextStyle المحلية؛ أولوية أقل من الصفحات ذات اللوحات المستقلة | منخفضة |
| `lib/features/editor/exam_management_pages.dart` | يعتمد ColorScheme في عدة مواضع | أنماط نصية محلية وألوان حالات قليلة | متوسطة |
| `lib/features/editor/question_template_picker.dart` | استهلاك جزئي للثيم | أحجام وخطوط محلية؛ يجب الحفاظ على RTL وسلوك BottomSheet | منخفضة |
| `lib/widgets/samsung_style_date_picker.dart` | لوحة Light/Dark محلية | Surface/ink/muted/accent معرفة محليًا؛ مرشح واضح لرموز مكون مخصصة | متوسطة |
| `lib/features/editor/exam_editor_page.dart` | شاشة مختلطة | Chrome ثابت الألوان يختلط بقيم ورقة A4 ومحتوى السؤال؛ خطر مرتفع عند النقل الآلي | عالية |
| `lib/features/editor/exam_tools_page.dart` | معاينة/رسم معادلات | الأبيض والأسود والأزرق تخص أسطح المعاينة والرسم في مواضع ظاهرة؛ يلزم فصلها عن Chrome | متوسطة |
| `lib/widgets/exam_paper_template.dart` | رسم قالب الورقة | محتوى مستند محمي؛ لا ينقل إلى ثيم الواجهة | محمي |
| `lib/features/editor/question_side_panels.dart` | رسم عناصر على الورقة | ألوان هندسية ثابتة مرتبطة بمظهر المستند | محمي |
| `lib/widgets/exam_grade_grid.dart` و`lib/features/editor/question_layout.dart` | painting/layout | ليستا طبقة Material؛ تبقيان ضمن تخطيط المستند | محمي |
| `lib/widgets/purple_exam_template_painter.dart` و`lib/features/editor/yemen_emblem.dart` | رسومات مخصصة | ألوان وهوية رسومية ثابتة | محمي |
| `lib/data/*` و`lib/models/*` | تخزين ونماذج | خارج نطاق تغيير الثيم، ولا تُمس عقودها | خارج النطاق |

### 4.1 تفصيل المحرر

يجب تقسيم `exam_editor_page.dart` عند إعداد خطة الترحيل إلى:

**Chrome قابل لدراسة الثيم:** خلفية الشاشة، AppBar، شريط إدارة الأوراق، شريط الأدوات السفلي، تبويبات الصفحات، عناصر التحكم في تنسيق نص السؤال، حالات الحفظ والتنبيه.

**محتوى مستند محمي:** الورقة البيضاء A4، الحدود والظلال الخاصة بالورقة، نصوص الأسئلة، الخطوط والأحجام المطبقة على محتوى المستند، الشعار والعلامة المائية، صور PDF المستوردة، إحداثيات العناصر، الرسم والتصدير والطباعة.

أي تغيير في القسم الثاني يتطلب تفويضًا مستقلًا، ولا يعد جزءًا من توحيد ثيم واجهة التطبيق.

## 5. الخطوط

- `ThemeData` العام يحدد Arial.
- الرئيسية وقالب الامتحان يطلبان `NotoKufiArabic` صراحة.
- `pubspec.yaml` يسجل `assets/fonts/nasa_soft160.ttf` فقط تحت عائلة `NotoKufiArabic`.
- بقية ملفات الخطوط الإحدى عشرة موجودة في المستودع، لكنها لا تظهر مسجلة كعائلات خطوط ولا مرجعًا في كود التطبيق الذي تمت مراجعته.

لا تحذف أو تسجل بقية الخطوط حتى تُحسم هويتها واستخداماتها ضمن مواصفات الهوية البصرية. ويجب ألا يتغير الخط الفعلي لقالب الامتحان أو الشعار/العلامة المائية ضمن ترحيل الواجهة.

## 6. إعدادات المظهر والحفظ

- المفتاح الحالي: `theme_mode`.
- القيم: `system`, `light`, `dark`.
- `AppTheme.load()` يقرأ القيمة قبل تشغيل التطبيق.
- `AppTheme.setMode()` يحدّث ValueNotifier أولًا ثم يكتب التفضيل.
- callbacks في صفحة الإعدادات لا تنتظر Future الكتابة.

المخاطر:
1. لا يوجد اختبار يثبت استعادة الوضع المحفوظ بعد بدء تشغيل جديد.
2. فشل الكتابة قد يترك العرض الحالي متغيرًا دون حفظ دائم.
3. فشل القراءة في startup قد يوقف بدء التطبيق.

توصية التدقيق: إضافة اختبارات لاحقة لاستعادة التفضيل وسيناريو فشل القراءة/الكتابة. لا تغيّر API التخزين أو المفتاح أو backend ضمن هذا التدقيق؛ أي انتقال من SharedPreferences legacy API يحتاج خطة حفظ توافقية مستقلة.

## 7. التوطين والاتجاه

- جذر التطبيق يحدد `locale: Locale('ar')`.
- قائمة `supportedLocales` تتضمن `ar` و`en_US`.
- لغة المستند الإنجليزية محفوظة مستقلة في `ExamDocument.examLanguage`.
- سياسة RTL المعتمدة تخص واجهة التطبيق، ولا تعكس إحداثيات الورقة أو اتجاه محتوى الامتحان الإنجليزي.

النتيجة: يجب إبقاء واجهة التطبيق العربية كما هي ما لم يصدر قرار مستقل. وجود en_US في supportedLocales مع locale ثابت بالعربية يحتاج توثيقًا أو تنظيفًا في مرحلة لاحقة، لا إضافة خيار لغة جديد.

## 8. الاعتماديات والتوافق

هذا الجدول لقطة مقارنة أولية أُعدت قبل استخراج مخرجات Pub الفعلية. **المرجع النهائي المعتمد للإصدارات هو جدول Current / Upgradable / Resolvable / Latest في القسم 15.4** المستخرج من `dart pub outdated` في Round 013 والمفسر في القسم 18. لا تستخدم هذه اللقطة وحدها لاتخاذ قرار تحديث.

| الحزمة | المقفل | إصدار أحدث مرصود | ملاحظة التوافق |
|---|---:|---:|---|
| `material_ui` | 1.13.0 | 1.14.0 | يتطلب Dart 3.13؛ يضيف Typography Material 3 Expressive ومكونات جديدة، ويغير padding لبعض AlertDialog ذات actions فقط |
| `sqflite` | 2.4.6 | 2.4.8 | يتطلب Dart 3.12؛ خارج نطاق الثيم وقاعدة البيانات محمية |
| `path_provider` | 2.1.6 | 2.1.7 | يتطلب Flutter 3.47/Dart 3.13 |
| `file_picker` | 10.3.10 | 13.6.3 | قفزة رئيسية؛ v13.6 يهمّش saveFile(allowedExtensions)، والمخطط إزالة الوسيط في v14 |
| `share_plus` | 10.1.4 | 13.3.1 | قفزة رئيسية؛ لم يظهر استخدام مباشر في كود التطبيق |
| `pdf` | 3.13.1 | 3.14.0 | يستخدم في إنشاء المستندات؛ يلزم اختبار إخراج PDF |
| `pdfx` | 2.11.1 | لم يُثبت إصدار أحدث في هذا التدقيق | يستخدم renderer لا Widget viewer |
| `syncfusion_flutter_pdf` | 35.2.17 | 36.1.28 | قفزة رئيسية؛ حساس لاستخراج النصوص والمرفقات ومعالجة PDF |
| `printing` | 5.15.1 | 6.0.0 | قفزة رئيسية؛ 6.0.0 يهاجر مكونات Material إلى material_ui ويتطلب Flutter 3.47/Dart 3.13 |

### 8.1 نقاط API مثبتة

- `file_picker`: يستعمل `saveFile(allowedExtensions)` في `lib/data/backup_service.dart` و`lib/features/editor/exam_editor_page.dart`. أي تحديث إلى 13.x يتطلب التعامل مع التحذير الجديد، وتحديث واجهة الاستدعاء قبل v14.
- `printing`: التطبيق يستخدم `Printing.layoutPdf` ولا يستخدم `PdfPreview`. لا توجد حاجة مثبتة لجسر Material بسبب مسار الطباعة الحالي وحده.
- `pdfx`: التطبيق يستخدم `PdfDocument.openFile` والرندر إلى صورة، ولا يستخدم `PdfView` أو `PdfViewPinch`.
- `share_plus`, `cross_file`, `image`, و`cupertino_icons`: لم تظهر استيرادات مباشرة لها في 23 ملف إنتاج و15 ملف اختبار تمت مراجعتها؛ تصنف كمرشحات لمراجعة الإعلان المباشر فقط، وليست إذنًا بالحذف. يظل `cross_file` و`image` مطلوبين ضمن شجرة الاعتماديات العابرة لحزم أخرى.
- `flutter_localizations`: لا يوجد استيراد حرفي مباشر للحزمة، لكن التطبيق يستخدم `GlobalMaterialLocalizations.delegates` عبر `material_ui` في `ExamEditorApp`؛ لذلك هي اعتماد نشط ولا تصنف كحزمة غير مستخدمة.
- تفاصيل الإصدارات والعلاقات المباشرة/العابرة النهائية وقرار الاحتفاظ موثقة في القسم 18.

### 8.2 API التخزين

توثيق shared_preferences يصف `SharedPreferences` بأنه API قديم ويوصي بالواجهتين `SharedPreferencesAsync` أو `SharedPreferencesWithCache` للمشروعات الجديدة. لا يبرر ذلك استبداله تلقائيًا هنا؛ يجب ضمان استمرار قراءة المفتاح الحالي وتوافق backend قبل أي ترحيل.

## 9. التوافق مع Flutter وAndroid

- Flutter 3.50 يفصل Material/Cupertino عن Flutter SDK، ويعد `material_ui` الحزمة الرسمية المقابلة.
- Flutter 3.50 يتطلب AGP 9.1.1 وGradle 9.3.1 وKGP 2.4.10 عند تطبيقه؛ القالب الجديد الافتراضي يستخدم AGP 9.3.1 وGradle 9.5.0 وKGP 2.4.20.
- CI يولد مشروع Android من Flutter 3.50.3 ويضبط compile SDK 36.
- `share_plus 13.3.1` يعلن حدًا أدنى أقل من قالب Flutter 3.50، لكنه غير مستخدم مباشرة في التطبيق.
- لا يوجد Android Gradle project ثابت في المستودع حاليًا؛ أي مراجعة Android مستقبلية يجب أن تنطلق من scaffold المولد بالإصدار المثبت لا من ملفات غير موجودة.

## 10. الاختبارات والتغطية

الموجود:
- اختبارات الرئيسية تتحقق من Light/Dark/System على MaterialApp مستقل.
- اختبار settings يتحقق من انتقال Light إلى Dark وانتشاره إلى الرئيسية.
- اختبارات أخرى تغطي التنقل وشريط التنقل الأصلي وبعض مكونات المحرر.

الفجوات:
- استعادة الوضع المحفوظ بعد تشغيل جديد.
- System mode من خلال ExamEditorApp وAppTheme الفعليين.
- فشل SharedPreferences في القراءة والكتابة.
- اختبار تغيّر سطوع النظام بعد تشغيل التطبيق في الوضع التلقائي على جذر الإنتاج.
- لا يُعد اختبار القالب أو اختبار الرسم دليلًا على تغطية ثيم واجهة التطبيق.

## 11. سجل المخاطر

| الرمز | الخطر | المستوى | الضابط |
|---|---|---|---|
| T-01 | نقل ألوان الورقة إلى ثيم التطبيق يغير شكل PDF/الطباعة | حرج | فصل Chrome عن document rendering ومنع التعديل على القالب |
| T-02 | ترقية file_picker دون تحديث saveFile call sites | عالٍ | خطة API مستقلة واختبار حفظ JSON/PDF |
| T-03 | تغيير SharedPreferences API دون حفظ التوافق | عالٍ | تثبيت المفتاح/backend واختبار migration |
| T-04 | غياب اختبار استعادة ThemeMode | عالٍ | اختبار fresh-start على جذر التطبيق |
| T-05 | خلط Material القديم والجديد من حزمة خارجية | عالٍ | إثبات الاستخدام الفعلي واختبار Debug قبل أي bridge |
| T-06 | اختلاف ألوان واجهات الصفحات بسبب قيم محلية | متوسط | جرد token roles ومواصفات مرئية قبل النقل |
| T-07 | اختلاف عائلات الخطوط بين الرئيسية وبقية الواجهات | متوسط | قرار Typography موحد مع الحفاظ على خط المستند |
| T-08 | locale إنجليزي معلن لكنه غير مختار في جذر التطبيق | متوسط | توثيق سياسة locale دون إضافة إعداد لغة |
| T-09 | الاعتماد على أحدث إصدارات غير مختبرة | عالٍ | تثبيت lockfile وترقية حزمة واحدة في كل دفعة لاحقة |

## 12. القرارات والحدود

- لا ترقية أو حذف اعتماديات في هذا التقرير.
- لا تعديل لكود التطبيق أو الاختبارات أو workflow أو lockfile.
- لا تغيير لمفتاح `theme_mode` أو نظام التخزين.
- لا تعديل لشريط التنقل الأصلي.
- لا تعديل لقالب الامتحان أو الطباعة أو الشعار أو العلامة المائية أو رسومات الورقة.
- تبقى `allowSnapshotting: false` في المسارات الستة كما هي.
- لا توسع الحماية إلى مسار PDF الوسيط ولا تعدله.
- لا تفتح تحقيق تأخر الصور المحمي.
- المحركات السبعة والأنظمة الخمسة مجمدة.
- لا تعديل على `main` أو commit #1967.

## 13. متطلبات إغلاق المرحلة الأولى ونتيجتها النهائية

1. تشغيل واستخراج `dart pub outdated`: **مكتمل** في Round 013 / Round 019؛ مصفوفة Current / Upgradable / Resolvable / Latest وتفسير القيود في القسمين 15.4 و18.
2. استخراج وتفسير dependency graph: **مكتمل**؛ تمت مراجعة العلاقات المباشرة والعابرة وربطها بالاستيرادات الفعلية في 23 ملف إنتاج و15 ملف اختبار، دون حذف أو ترقية اعتماد.
3. جرد ملفات UI وقيم الألوان والخطوط والأنماط وتحديد ملكية واجهة التطبيق مقابل المستند: **مكتمل على مستوى التدقيق المصدري**؛ 23 ملف Dart إنتاجيًا، وخريطة مناطق الملفات المختلطة، ومراجعة التكرارات، وبيانات الخطوط موثقة في الأقسام 15–17. تظل مراجعة التراخيص والتحقق البصري الفعلي بوابتين لاحقتين قبل اعتماد أصول الخطوط/الهوية وتنفيذ الترحيل.
4. مراجعة التقرير واعتماد الحدود: **مكتمل بموافقة المستخدم**؛ اعتمد المستخدم نتائج التدقيق وحدوده المعمارية، بما فيها شمول جميع واجهات التطبيق واستثناء محتوى المستند والمخرجات.
5. تحديث سجل التقدم وتوثيق قرار الإغلاق: **مكتمل في Round 020** بعد المراجعة النهائية وإصلاح التناقضات التوثيقية.

**الحكم النهائي:** لا يوجد مانع متبقٍ يمنع إغلاق المرحلة الأولى بوصفها مرحلة تدقيق تقني. الفجوات المسجلة في القسم 15.14 (اختبارات جذر الثيم والحفظ، تحقق UX/الإتاحة والتباين، واختبارات عدم تغير PDF/الطباعة) تبقى بوابات إلزامية في مراحل المواصفات والتنفيذ والتحقق المناسبة؛ لم تُعرض على أنها منجزة، ولا يلزم تنفيذها لإغلاق جرد التدقيق الحالي. إغلاق هذه المرحلة لا يجيز بدء المرحلة الثانية أو التنفيذ؛ كل انتقال يحتاج موافقة مستقلة وفق الخطة المعتمدة.


## 14. تحديث الأدلة — Round 013 (2026-12-19)

### 14.1 بيئة التنفيذ المثبتة

- شُغلت أوامر التدقيق على GitHub Actions باستخدام Flutter 3.50.3 stable وDart 3.14.3.
- الفرع: `feature/central-theme-system`.
- SHA المختبر: `3447ad8ada064a3340142ba29140f4f81256e041`.
- التدقيق المقروء فقط: [run 50468179922](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/50468179922).
- Artifact النتائج: [central-theme-read-only-audit / 17301504477](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/50468179922/artifacts/17301504477).

### 14.2 نتائج الأوامر

| الأمر / الفحص | النتيجة المسجلة |
|---|---|
| `flutter pub get --enforce-lockfile` | exit 0 |
| `dart pub outdated` | exit 0؛ التفاصيل داخل artifact |
| `dart pub deps --style=compact` | exit 0؛ dependency graph داخل artifact |
| `flutter analyze` | exit 0؛ No issues found |
| `flutter test` | exit 0؛ 73 tests passed |
| manifest integrity | exit 0؛ `pubspec.yaml` و`pubspec.lock` لم يتغيرا |

نجاح الأوامر يثبت تنفيذها وسلامة lockfile، لكنه لا يغني عن تحليل محتوى outdated/dependency graph ودمجه في مصفوفة القرار. لا توجد ترقية أو إزالة اعتماديات معتمدة.

### 14.3 بناء CI المرتبط

- [Flutter CI run 50468179781](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/50468179781) على SHA نفسه.
- التحليل والاختبارات نجحا؛ 73 اختبارًا ناجحًا.
- Release APK بُني ورُفع بنجاح؛ artifact ID `17302191015`، الحجم المبلغ عنه 74.9 MB.
- SHA-256 للأرشيف: `25f4dafad0bce6e95bf6f4513931208afa1ad8bd0b996bddbe31fb6ecf2f2629`.
- لم يجرِ تثبيت APK أو فحص بصري جديد على جهاز المستخدم في هذه الجولة.

### 14.4 تحذيرات البناء

سجل البناء تحذيرات غير مانعة تتعلق بتقادم تكامل Kotlin Gradle Plugin وبعض إعدادات Java 8 source/target. لا تمثل هذه التحذيرات فشلًا في البناء، ولا تبرر تعديل Gradle أو الحزم ضمن هذا التدقيق دون تحليل مستقل.

### 14.5 حدود الاستنتاج

- أثبتت الجولة وجود مسار عملي لتنفيذ أوامر Flutter/Dart على Runner مؤقت في GitHub Actions.
- لا تثبت وجود جلسة طرفية تفاعلية دائمة مماثلة لـ Codespaces.
- لا تثبت إغلاق التدقيق التقني الكامل.
- لم تتغير ملفات التطبيق أو الاختبارات أو ملفات القفل أو الأصول المحمية.
- حُذف Workflow المؤقت بعد حفظ الأدلة؛ حذفه موثق في سجل التقدم Round 013 cleanup commit `fea19e3de52835971dc77eebaef3fc0889b0dfb8`.

### 14.6 حالة إغلاق المرحلة الأولى بعد Round 013

- بوابة تنفيذ أوامر SDK: **مغلقة / محلولة**.
- تنفيذ `dart pub outdated` و`dart pub deps`: **تم**؛ تحليل تفاصيل المخرجات ودمجها في سجل المخاطر لا يزال مطلوبًا.
- analyze والاختبارات وبناء CI: **ناجحة**.
- جرد كل قيم الألوان والخطوط وتصنيف UI مقابل المستند: **جزئي، غير مكتمل**.
- مصفوفة المخاطر النهائية وخطة ترحيل ملفية قابلة للمراجعة: **غير مكتملتين**.
- Phase 1: **In progress — لا تغلق**.
- Phase 2 والتنفيذ البرمجي: **غير مصرح بهما**.


## 15. Round 014 — production source inventory and dependency artifact analysis (2026-12-19)

### 15.1 Coverage and method

Enumerated all 23 production Dart files under `lib/` at the audited branch HEAD and scanned their source for:
- explicit ARGB `Color(0x...)` literals;
- `Colors.*` constants;
- `Theme.of(...)` usage;
- `TextStyle(...)` declarations;
- explicit `fontFamily` declarations.

Diagnostic/image-delay paths were excluded from this inventory. This is a source-level classification pass, not a rendered screenshot audit and not a final semantic-token specification.

### 15.2 File-by-file classification

| File | Observed source characteristics | Classification / handling |
|---|---|---|
| `lib/app/app_theme.dart` | Seed `0xFF102B46`, scaffold surface `0xFFFFF7EC`, Arial global font | Core app theme; candidate token foundation |
| `lib/app/exam_editor_app.dart` | Root MaterialApp applies light/dark themes and mode | App root; retain single theme authority |
| `lib/main.dart` | Loads AppTheme before runApp | Startup/persistence integration; no visual tokens |
| `lib/features/home/noon_home_page.dart` | Local light/dark palette, gold/ink/surface colors, NotoKufiArabic, one Theme brightness read | Home UI identity; token mapping needed, preserve artwork/brand composition |
| `lib/features/exams/exam_home_page.dart` | Repeated Theme colorScheme use plus fixed header/status/navigation palette | Mixed semantic UI and established screen identity; map by region |
| `lib/features/settings/settings_page.dart` | Extensive Theme.of usage; limited local TextStyle | Mostly theme-consumer; verify dialogs, controls and contrast |
| `lib/features/editor/exam_management_pages.dart` | Theme.of usage alongside fixed red/blueGrey/transparent states | UI; map error/disabled/semantic roles |
| `lib/features/editor/exam_editor_page.dart` | 18 distinct explicit ARGB literals in source scan, named Colors constants, and Theme.of; app chrome and document/preview drawing coexist | High-risk mixed file; split inventory by widget/region before any migration |
| `lib/features/editor/exam_tools_page.dart` | Fixed black/white/red/blue/blueGrey drawing and math-preview colors; no Theme.of | Primarily tool/preview canvas semantics; do not recolor as general app chrome without role decision |
| `lib/features/editor/math_symbol_picker.dart` | Theme.of usage | UI component; candidate semantic theme consumer |
| `lib/features/editor/question_template_picker.dart` | Theme.of usage plus local text styles | UI picker, but inspect whether preview swatches represent document templates |
| `lib/widgets/samsung_style_date_picker.dart` | Local light/dark surface and ink colors, fixed blue selection, limited Theme brightness usage | Component-owned UI palette; candidate component tokens |
| `lib/features/editor/question_layout.dart` | Layout/text measurement only; no explicit color literals | Document geometry/layout; protect |
| `lib/features/editor/question_side_panels.dart` | Fixed capsule fill/outline/label colors and purple drawing color | Exam-document side labels/capsules; protect |
| `lib/widgets/exam_grade_grid.dart` | No explicit ARGB or `Colors.*` constants found in this scan | Document grade-grid drawing; protect geometry and inspect painter defaults separately |
| `lib/widgets/exam_paper_template.dart` | White page, dark/purple template colors, NotoKufiArabic | Document template/rendering; protect |
| `lib/widgets/purple_exam_template_painter.dart` | Fixed purple `0xFFA93DCA` | Document painter; protect |
| `lib/features/editor/yemen_emblem.dart` | Fixed gold/red/black/white emblem palette | Identity artwork; preserve source colors |
| `lib/data/app_storage.dart` | No UI color/font/theme declarations | Storage; out of scope |
| `lib/data/backup_service.dart` | No UI color/font/theme declarations | Backup/storage; out of scope |
| `lib/data/exam_database.dart` | No UI color/font/theme declarations | Database; out of scope |
| `lib/data/legacy_import_service.dart` | No UI color/font/theme declarations | Import/storage; out of scope |
| `lib/models/exam_document.dart` | No UI color/font/theme declarations | Document model/contract; out of scope |

**Important:** A literal's presence in `exam_editor_page.dart` does not identify its role by itself. White/black values used by paper, image, formula or drawing surfaces are not candidates for global surface/text replacement. The future migration map must identify exact widget/region and whether a value is app chrome, semantic state, preview-only, or persisted/exported document appearance.

### 15.3 Typography and asset registration

The repository contains 12 TTF files:
`aldewantom.ttf`, `arial.ttf`, `font.ttf`, `font700.ttf`, `g4_5899792387474983077.ttf`, `nasa_n.ttf`, `nasa_soft154.ttf`, `nasa_soft160.ttf`, `nasa_soft44.ttf`, `nasa_soft55.ttf`, `s4_5904295987102353672.ttf`, and `u4_5899792387474983078.ttf`.

Only `assets/fonts/nasa_soft160.ttf` is registered in `pubspec.yaml` as `NotoKufiArabic`. Explicit font-family declarations found in production code are:
- `Arial` in `lib/app/app_theme.dart`;
- `NotoKufiArabic` in `lib/features/home/noon_home_page.dart` and `lib/widgets/exam_paper_template.dart`.

The remaining 11 font files have not been identified by metadata/visual specimen or usage provenance. Do not register, remove, rename, or substitute them until their identity and licensing/source are established. Document typography remains separate from app UI typography.

### 15.4 Exact dependency update matrix from the captured artifact

Source: downloaded and inspected `central-theme-read-only-audit` artifact ID `17301504477`, file `pub-outdated.txt`, generated by Dart 3.14.3 / Flutter 3.50.3. Values below are Pub's Current / Upgradable / Resolvable / Latest columns; an asterisk in the original output means the current selection is not latest.

| Package | Current | Upgradable | Resolvable | Latest |
|---|---:|---:|---:|---:|
| `cross_file` | 0.3.5+5 | 0.3.5+5 | 0.3.5+5 | 0.4.1 |
| `cupertino_icons` | 1.0.9 | 1.0.9 | 2.0.0 | 2.0.0 |
| `file_picker` | 10.3.10 | 10.3.10 | 13.6.3 | 13.6.3 |
| `material_ui` | 1.13.0 | 1.14.0 | 1.14.0 | 1.14.0 |
| `path_provider` | 2.1.6 | 2.1.7 | 2.1.7 | 2.1.7 |
| `pdf` | 3.13.1 | 3.14.0 | 3.14.0 | 3.14.0 |
| `printing` | 5.15.1 | 5.16.0 | 6.0.0 | 6.0.0 |
| `share_plus` | 10.1.4 | 10.1.4 | 13.3.1 | 13.3.1 |
| `sqflite` | 2.4.6 | 2.4.8 | 2.4.8 | 2.4.8 |
| `syncfusion_flutter_pdf` | 35.2.17 | 35.2.17 | 36.1.28 | 36.1.28 |
| `xml` | 7.0.1 | 7.0.1 | 7.0.1 | 7.2.0 |
| `flutter_lints` (dev) | 5.0.0 | 5.0.0 | 6.0.0 | 6.0.0 |

Pub's summary also reports 23 resolved dependencies locked behind newer upgradable versions and 11 dependencies constrained below a resolvable version. These are informational results, not an instruction to upgrade. The graph confirms the direct dependency set and its transitive relationships; no update was performed.

### 15.5 Direct import candidates — no deletion conclusion

A source-import scan across all 23 production `lib/` Dart files and all 15 test files found no direct package imports for `cross_file`, `cupertino_icons`, `share_plus`, or `image`. The earlier scan also found no explicit `package:flutter_localizations` import; however, `ExamEditorApp` uses `GlobalMaterialLocalizations.delegates` through the `material_ui` import, and the dependency graph confirms `material_ui` itself depends on `flutter_localizations`. Therefore `flutter_localizations` is **not** classified as unused and remains declared directly because the app uses its localization API.

The four remaining packages are review candidates, not proven-safe deletion targets: `cross_file` is also transitive through `file_picker` and `share_plus_platform_interface`; `image` is transitive through `pdf` and `printing`; `share_plus` is declared directly but has no app/test import in the audited source set; and `cupertino_icons` has no observed direct source/test import or parent dependency in the captured graph. These observations justify a focused dependency cleanup review only. No dependency may be removed as part of the theme project without a separate impact review and explicit approval.

### 15.6 Correction to the Round 013 read-only claim

The downloaded `pub-get.txt` contains the SDK output:
`Upgrading analysis_options.yaml to exclude build and platform directories.`

The temporary workflow's final integrity command compared only `pubspec.yaml` and `pubspec.lock`; it did not compare the complete working tree. Therefore:
- It is proven that both dependency manifests remained unchanged.
- The committed feature branch did not receive an `analysis_options.yaml` change from Round 013.
- It is **not proven** that the ephemeral Actions workspace had zero tracked-file mutations during `flutter pub get`.

This limitation supersedes any broader interpretation of “read-only” as filesystem immutability. Future audit runners must capture `git status --short` and `git diff --exit-code` across the full tracked tree before/after dependency resolution, in addition to manifest-specific checks. Do not silently overwrite or accept any SDK-generated config change.

### 15.7 Risk updates

| Risk | Updated assessment | Required control before migration |
|---|---|---|
| Mixed editor file | High: UI chrome and document rendering share one source file | Widget/region-level classification; no global replacement |
| Home identity palette | Medium/high: local light/dark brand palette and artwork relationship | Define semantic roles while preserving approved identity |
| Date picker palette | Medium: independent component palette and selected-state blue | Component token mapping and light/dark contrast verification |
| Paper/emblem/grade drawing | Critical if recolored globally | Keep document-owned values and geometry outside app theme tokens |
| Unidentified font assets | Medium | Identify provenance, family, weight and license before use |
| Dependency major upgrades | High for file_picker, share_plus, printing, Syncfusion PDF | Separate one-package migration plans and document/PDF regression tests |
| Runner workspace mutation | Medium: SDK announced analysis_options upgrade; prior check was incomplete | Full tracked-tree diff in any future runner; no automatic config acceptance |

### 15.8 Current Phase 1 status

- Production Dart source enumeration and first-pass token classification: **completed for 23 files**.
- Exact Pub outdated table and resolved graph captured: **completed**.
- Direct import observation for flagged packages: **completed for production `lib/` only**.
- Font identity/provenance of 11 unregistered files: **open**.
- Full role-level mapping for mixed editor and component/document boundaries: **open**.
- Complete risk matrix and file-by-file migration map: **open**.
- Phase 1 closure: **not ready / not approved**.
- Phase 2 and implementation: **not authorized**.


### 15.9 Round 014B — TTF embedded metadata and provenance findings

The 12 TTF assets were retrieved from the authorized branch and their OpenType name tables inspected. Embedded family/subfamily metadata:

| File | Embedded family | Subfamily | Embedded provenance note |
|---|---|---|---|
| `aldewantom.ttf` | UKIJ Diwani Tom Arabic | Regular | UKIJ / Tursunjan Sultan metadata |
| `arial.ttf` | Arial | Normal | Monotype metadata and embedding terms |
| `font.ttf` | mohammad bold art 1 | Regular | Mohammad Al Shalfan copyright |
| `font700.ttf` | JF Flat | Regular | Jozoor Fonts / Ahmed Abd El Halim |
| `g4_5899792387474983077.ttf` | Sultan_bold/ghayaty2020 | bold | Sultan Almaktari / Ghayaty 2020 |
| `nasa_n.ttf` | Mohammad Head | Regular | Mohammad Al Shalfan metadata |
| `nasa_soft154.ttf` | Andalus | Regular | Glyph Systems / Monotype copyright metadata |
| `nasa_soft160.ttf` | Noto Kufi Arabic | Regular | Google/Monotype metadata; Apache License 2.0 string |
| `nasa_soft44.ttf` | mohammad bold art 1 | Regular | Same Git blob as `font.ttf` |
| `nasa_soft55.ttf` | Ara Alharbi Syria-Alqusair | Regular | ZakDesigN / Abdullah Naser Alharbee metadata |
| `s4_5904295987102353672.ttf` | Sultan_medium/ghayaty2020 | medium | Sultan Almaktari / Ghayaty 2020 |
| `u4_5899792387474983078.ttf` | Sultan bold | Sultan bold | Sultan Almaktari metadata |

`font.ttf` and `nasa_soft44.ttf` are byte-identical according to their shared Git blob SHA `9fa22c9bb7d5a3633724c64d05e57c9e196f6a21`.

**License limitation:** Embedded metadata is useful for identification but is not a complete license audit. Noto Kufi Arabic exposes Apache 2.0 metadata; Arial exposes Monotype embedding/use terms; several other fonts have incomplete, vendor-specific, or no embedded license text. Do not register, redistribute, remove, or substitute these fonts based only on family-name metadata. Obtain and verify original license/source records before deciding their permitted use.

### 15.10 More precise ownership boundaries

- **Home page:** Local palette is part of the screen's visual identity and must be tokenized only after its relationship to the background artwork and light/dark compositions is specified.
- **Exam-home page:** Fixed app-bar/status/navigation colors are screen chrome, while the rest of the page partly consumes ColorScheme. Preserve identity intentionally; do not assume all fixed colors are accidental.
- **Date picker:** Its surface, ink, muted and selected-blue values form a component-owned UI palette and should be represented as component tokens or a dedicated component theme, not scattered global replacements.
- **Editor page:** Separate each occurrence into (a) shell/app chrome, (b) editor controls and selected/disabled/error states, (c) document page and imported content, and (d) formula/image/paint preview canvases. The same `Colors.white` or `Colors.black` value can have different owners; color equality does not imply semantic equivalence.
- **Exam tools page:** White/black formula or chemistry canvases and blue drawing handles belong to the preview/canvas domain unless a specific UI control is isolated.
- **Protected document/identity:** Question capsules, grade grid, paper template, purple painter, Yemen emblem and watermark/logo remain outside general app-theme replacement.

This refines the earlier classification but does not yet provide the complete occurrence-by-occurrence editor-page mapping required for Phase 1 closure.


### 15.11 Round 014C — occurrence-level role map for principal mixed screens

#### `lib/features/editor/exam_editor_page.dart`

| Region / occurrence | Current role | Migration disposition |
|---|---|---|
| Scaffold background `0xFFF0F1F3` | Editor shell surface | App/editor chrome token candidate |
| AppBar/status/system navigation `0xFF30363E`, white foreground | Editor shell chrome | Semantic app-bar/system-bar tokens; preserve current visual identity |
| Snackbar surface `0xFF263238`, white text | Feedback surface | Feedback/snackbar component token |
| Delete confirmation action `Colors.red` | Destructive semantic state | Semantic error/destructive role; do not map to arbitrary brand color |
| Page-management strip white surface | Editor toolbar chrome | Editor surface token |
| Add icon `0xFF263238`, disabled add `0xFF9AA3AA` | Control foreground/disabled state | Control tokens |
| Delete action `0xFFE04B4B` | Destructive control | Semantic destructive token |
| Unsaved label `0xFF8A6D3B` | Save-status warning/state | Status token; confirm contrast |
| Page tabs `0xFFE8EEF3`, divider `0xFFC6D2DC`, selected `0xFF536F84`, inactive text `0xFF607583` | In-editor page navigation | Component/state tokens |
| Bottom editor toolbar white surface | Editor chrome | Editor surface token; not the protected root navigation bar |
| `_buildPaperCanvas`: white page, black border, shadow, watermark/logo, template and side panels | A4 document surface and persisted/exported appearance | **Protected; no general app-theme substitution** |
| Positioned question/image/formula elements and `_elementContent` | Document content | **Protected; preserve document styling and geometry** |
| Question editor subpage background `0xFFF4F6FA` | Editing-screen shell | UI surface token |
| Question editor white controls and borders `0xFFE1E6EF` / `0xFFD9E1EC` | Input/tool surfaces | Component/control tokens |
| Question editor icon `0xFF53657D`, indigo/blueGrey states | Control affordances/selection | Control-state tokens |
| Question editor text entry `0xFF172033` | Input text appearance | UI text-field token; do not confuse with document-rendered text style |
| Formula/matrix preview white/black | Preview/export canvas | Keep separate from app chrome; preserve output appearance |
| Image error icon and destructive action red | Error/destructive state | Semantic error token, not global palette |

The same file contains a mixture of application chrome, document-owned page rendering, and editing/preview components. Any future migration must use widget/region-level edits and tests, not file-wide color replacement.

#### Other principal screens/components

| File | Exact ownership decision | Risk |
|---|---|---|
| `lib/features/home/noon_home_page.dart` | Card/footer/navigation palette and artwork-edge continuation belong to home screen identity. The PNG artwork files are separate protected assets. | High |
| `lib/features/exams/exam_home_page.dart` | Fixed header `0xFF303B49`, accent divider `0xFF3B8294`, system navigation `0xFF30363E` are screen chrome; the page also uses ColorScheme for dialogs and content. | Medium |
| `lib/features/settings/settings_page.dart` | Predominantly Theme consumers; local text styles should be reviewed for typography roles rather than blanket replacement. | Low |
| `lib/features/editor/exam_management_pages.dart` | UI controls/dialogs; use ColorScheme for surfaces/outlines and semantic destructive/disabled roles. Sheet settings are controls over protected document data, not a reason to theme the resulting paper. | Medium |
| `lib/widgets/samsung_style_date_picker.dart` | Dedicated component palette: surface, ink, muted and selected blue; map through a component theme/token group while preserving its interaction states. | Medium |
| `lib/features/editor/exam_tools_page.dart` | Math/chemistry/matrix previews and geometry canvas are content/preview surfaces; selected shape handles are transient UI state. | High |
| `lib/features/editor/math_symbol_picker.dart` | Already reads Theme.of; validate popup surface/selection/contrast. | Low |
| `lib/features/editor/question_template_picker.dart` | Already partly reads Theme.of; distinguish picker chrome from any exam-template preview swatches. | Medium |
| `lib/features/editor/question_side_panels.dart`, `lib/widgets/exam_paper_template.dart`, `lib/widgets/purple_exam_template_painter.dart`, `lib/widgets/exam_grade_grid.dart`, `lib/features/editor/question_layout.dart` | Document layout, paper and painter output; preserve geometry/colors and do not route through app ThemeData. | Critical |
| `lib/features/editor/yemen_emblem.dart` | Identity emblem palette; preserve exact source colors. | Critical |
| `lib/data/*`, `lib/models/*` | Storage, import, database and document model contracts; outside visual theme migration. | Out of scope |

### 15.12 Provisional migration map and test gates

| Order | Area | Required treatment before code changes | Minimum validation |
|---|---|---|---|
| 1 | AppTheme/root | Define semantic ColorScheme and typography roles without changing default appearance unexpectedly | Light/Dark/System root tests and saved-mode restoration |
| 2 | Settings and simple Theme consumers | Replace only confirmed UI literals with semantic roles | Settings transitions, dialog surfaces, contrast in both modes |
| 3 | Date picker | Introduce dedicated component tokens, retain selection semantics | Month/day/year wheel, selected/disabled states, both modes |
| 4 | Home and exam-home | Map screen identity colors separately from shared tokens; keep artwork unchanged | Visual comparison of home/exams in Light/Dark and system bars |
| 5 | Editor shell controls | Migrate only app bar, page strip/tabs, toolbar, status and editor controls | Editor navigation, selection/disabled/error/unsaved states |
| 6 | Question editor controls | Theme its input surfaces and controls without changing saved question data or paper rendering | Text editing, Arabic/English alignment, save/reopen |
| — | Paper, grade grid, side capsules, emblem, PDF/imported pages, painters | Exclude from general app-theme migration; any future change requires separate document specification and approval | Golden/geometry/export/print regression tests if separately authorized |

This is a planning map only. It is not authorization to implement these steps. The final closure package still needs the complete test-to-file mapping, final risk acceptance, and the user-approved migration boundary.


### 15.13 Round 014D — test inventory and coverage mapping

The repository currently contains 15 Dart test files. The latest baseline CI evidence (run `50468179781`) reports 73 tests passing.

| Test file | Coverage relevant to theme/migration safety | Limitation |
|---|---|---|
| `test/noon_home_page_test.dart` | Light/dark artwork selection; Light/Dark/System effective brightness; reacts to platform brightness changes; responsive home layout | Uses a standalone `MaterialApp`, not production `ExamEditorApp` |
| `test/settings_navigation_test.dart` | Production root; original bottom bar remains present; settings open/return/back; Light→Dark propagates to settings and home | No fresh-process persisted-mode restoration |
| `test/dark_mode_icon_visibility_diagnostic_test.dart` | Editor action icon visibility in light and dark modes | Focused icon diagnostic, not whole-screen visual coverage |
| `test/widget_test.dart` | Paper template fields, editor background, date-picker safe areas, question management, legacy date-picker compatibility | Not a complete contrast/accessibility or visual regression suite |
| `test/exam_document_test.dart`, `test/models/exam_document_test.dart` | Document serialization, imported pages, editable text, page settings, logical question identity, PDF attachment round-trip | Protects document behavior, not app theme behavior |
| `test/exam_grade_grid_test.dart` | Grade-grid geometry, question identity, page totals and row boundaries | No app theme coverage |
| `test/question_side_panels_test.dart` | Capsule dimensions/placement, question identity and page-local layout | Protects document geometry |
| `test/question_layout_test.dart` | Arabic/English layout, wrapping, text styles and measurement | Not a theme-mode test |
| `test/math_symbol_picker_test.dart`, `test/question_template_picker_test.dart`, `test/exam_tools_page_test.dart` | Picker selection and editor tool interaction | Limited visual/theme-state assertions |
| `test/bilingual_exam_test.dart` | Independent document language, labels, numbering and bilingual output | Not a general app locale/theme test |
| `test/app_storage_test.dart` | Storage cleanup boundaries | Does not test ThemeMode preference failure/recovery |
| `test/exam_loading_transition_diagnostic_test.dart` | Legacy/modern loading transition and compatibility bridge behavior | Diagnostic-only, not central theme coverage |

### 15.14 Remaining verification gaps

1. Fresh production-root startup restores persisted `ThemeMode` from the existing `theme_mode` preference.
2. Production-root System mode follows live platform brightness changes.
3. SharedPreferences read/write failures do not prevent application startup or leave the UI in an inconsistent mode.
4. Full-screen visual/contrast/accessibility review across Light, Dark and System, including disabled, selected, destructive, error, focus and overlay states.
5. No golden suite currently proves that the document page, imported PDF pages, logo/watermark, grade grid, side capsules and print/PDF output remain visually unchanged after future app-chrome migration.

These gaps are explicitly separated: items 1–3 are suitable for targeted root/persistence tests before or during the theme-core migration; items 4–5 are validation gates for the relevant UI/document migration batches. Their classification must be accepted in the final Phase 1 review rather than assumed.

### 15.15 Phase 1 closure readiness

| Plan requirement | Evidence | Status |
|---|---|---|
| Full UI/theme source inventory | 23 production Dart files enumerated and classified | Complete first-pass |
| Dependency manifests and lockfile review | `pubspec.yaml`, `pubspec.lock`, exact Pub outdated output and resolved graph | Complete |
| Material/Cupertino import review | Production import scan and compatibility findings | Complete for current source |
| Theme and persistence review | AppTheme/root/settings behavior reviewed; persistence test gaps documented | Complete with open test gaps |
| Localization review | Arabic app locale, supported locale list, independent document language documented | Complete |
| Fixed colors/fonts review | 23-file color/font scan; 12 TTF metadata inventory; protected document boundaries mapped | Complete first-pass; license/visual validation open |
| Flutter/Dart/package compatibility | Flutter 3.50.3 / Dart 3.14.3 audit and exact update matrix | Complete for pinned environment |
| Current/missing/conflicting state report | Sections 1–15 and per-file migration map | Review-ready |
| Risk and dependency list | Risk tables and package-specific API constraints | Review-ready; user acceptance required |

**Phase 1 final disposition (Round 020): CLOSED.** The user accepted the technical audit findings and architectural boundaries, including the comprehensive app-UI scope and protected document/output exclusions. The remaining root/persistence tests, UX/accessibility/contrast review, font-license verification, and golden-output regression are not missing source-audit deliverables; they are explicit validation gates assigned to the relevant later specification, migration, and verification batches. They remain mandatory before the affected work can be accepted, but do not prevent closure of the completed Phase 1 technical audit. This closure does not authorize Phase 2 or implementation; each next phase still requires separate explicit user approval.


## 16. Round 015 — formal technical review and boundary decision (2026-12-19)

### 16.1 Accepted architectural boundary

The technical review confirms the proposed separation is necessary and consistent with the existing code:

**A. Application UI / theme-owned**
- Home, exams, settings and management screen chrome.
- App bars, toolbars, buttons, dialogs, input fields, popups and component surfaces.
- Editor-shell background, page-management strip, page tabs, editor toolbar, selection/disabled/error/focus states, and question-editing controls.
- Date picker palette and other reusable component UI.
- System bars only where the relevant screen currently owns them and their behavior is explicitly tested.

**B. Document-owned / excluded from general app theme**
- A4 paper surface, page dimensions, borders, shadows and template linework.
- Exam logo, watermark and Yemen emblem artwork.
- Question text as rendered on the exam, question capsules/side panels, grade grid, layout geometry and persisted document styling.
- Imported PDF/image pages, formula/image content and anything whose appearance is part of the saved/exported/printed document.
- PDF generation and print output.

**C. Preview/canvas boundary**
- Preview canvases are not automatically app surfaces. Their white/black backgrounds and drawing strokes remain preview/content-owned when they represent the output.
- Transient editor affordances (for example selection handles, active tool state, focus and hover) may use semantic UI tokens only when they are not baked into saved/exported document content.
- The same literal color may have different ownership in different widgets. No file-wide or literal-wide replacement is acceptable.

This is a technical boundary recommendation, not permission to change any protected rendering code. The original bottom navigation remains structurally protected; the bottom editor toolbar is a separate editor component. Preserve all six existing route snapshotting safeguards and do not alter the separate intermediate PDF route.

### 16.2 Migration order review

The provisional order in section 15.12 is technically sound with these refinements:
1. Establish token semantics and production-root tests without changing current visual output or persistence key.
2. Migrate low-risk existing Theme consumers (settings and simple controls).
3. Migrate date picker using component-specific tokens, not by forcing its selected state to the global primary color.
4. Migrate home/exam-home identity chrome while preserving existing artwork and system-bar behavior.
5. Migrate editor shell and editor controls region-by-region.
6. Keep document rendering, imported pages, PDF, printing, logo, watermark, emblem, grade grid, capsules and paper painters excluded from this theme migration.

No bulk replacements, automatic color substitutions, font substitutions, or package upgrades are approved by this review.

### 16.3 Closure blockers vs implementation-stage validation

**Must be resolved before Phase 1 can close:**
- Complete the occurrence/role map for every remaining production UI file and explicitly mark any file with no theme-owned values. The 23-file first-pass inventory is not yet a complete per-occurrence map.
- Complete the duplicate component/value review required by the execution plan, or document evidence that no duplicate reusable UI components are present in the audited scope.
- Reconcile the Phase 1 report's inventory and scope against the approved plan and clearly identify any intentionally deferred items.

**May be carried as mandatory gates into the corresponding implementation batches (not reasons to pretend the current implementation already passes):**
- Production-root fresh-start restoration test for the existing `theme_mode` preference.
- Production-root System mode test, including live platform brightness change.
- SharedPreferences read/write failure behavior and startup resilience.
- Full Light/Dark contrast and accessibility-state verification (selected, disabled, destructive, error, focus and overlays).
- Golden/visual regression evidence proving that protected paper/document/PDF/print output is unchanged when app chrome is migrated.

These tests must be scheduled explicitly before the relevant implementation batch is considered complete and before final release/merge. Do not change the preference key or storage backend as part of this work.

### 16.4 Font and dependency disposition

- The font metadata inventory is adequate to identify the files, but embedded metadata alone does not prove redistribution or usage rights. Until original license/source evidence is available, do not newly register, substitute, redistribute, or delete any of the 11 currently unregistered font assets. Keep the currently registered font behavior unchanged.
- Dependency updates are not a prerequisite for the theme audit or core implementation unless a specific compatibility blocker is demonstrated. Keep the lockfile pinned during the audit; evaluate packages individually only if a later implementation need requires it.
- Round 019 refined this earlier count: four direct declarations (`cross_file`, `cupertino_icons`, `share_plus`, `image`) remain review candidates only. `flutter_localizations` has no explicit package import but its `GlobalMaterialLocalizations.delegates` API is used through `material_ui`, so it remains an active dependency. See section 18.

### 16.5 Review inconsistencies and evidence limits

- The approved execution plan's section 15 status table still says baseline and comprehensive audit “not started.” This is stale relative to the separately approved Phase 0 report and the work documented in the Phase 1 report. The execution plan is an approved immutable reference and was not edited; the status discrepancy is recorded here for an explicitly approved documentation correction if desired.
- The current Phase 1 report documents a 23-production-file first-pass scan and 15 test files, but it does not yet establish a full occurrence-level role map for every UI file or a systematic duplicate-component audit. This is why Phase 1 remains open.
- The 73-test CI result and APK build are evidence from the captured Round 013 commit, not a new test run performed during Round 015. No claim is made that a new build or device test occurred in this review.
- The audit runner's incomplete workspace-integrity check remains a documented limitation; no app or dependency files were modified in the reviewed rounds.

### 16.6 Round 015 decision

**Decision: boundary and provisional migration order technically accepted as the recommended project baseline; Phase 1 is NOT closed.** The remaining blockers are the complete per-occurrence UI map, duplicate-component/value review, and scope/status reconciliation. No Phase 2, implementation, dependency update, or protected-subsystem change is authorized.


## 17. Round 016 — complete production-file role map and duplicate review (2026-12-19)

### 17.1 Inventory coverage and method

The current Git tree at the Round 016 source baseline contains exactly **23 production Dart files under `lib/`**. All 23 were enumerated and classified. The UI/theme-related files were inspected for concrete widget, style, color, system-bar, canvas and painter occurrences; the remaining files were checked to establish whether they own visual presentation. This closes the inventory-coverage uncertainty from Round 015, while preserving the distinction between a complete file inventory and a visual design/UX audit.

The source inventory is:

| Production file | Ownership classification | Theme-system disposition / observed occurrences |
|---|---|---|
| `lib/app/app_theme.dart` | Theme core | Owns Light/Dark `ThemeData`, seeded `ColorScheme`, scaffold background, AppBar baseline and typography defaults. Current core is centralized but does not yet expose a complete NOON token/`ThemeExtension` system. |
| `lib/app/exam_editor_app.dart` | App root / theme consumer | Binds `AppTheme.mode`, `lightTheme` and `darkTheme` to `MaterialApp`; owns locale/delegates and route construction. No independent palette was found. Preserve all six explicit `allowSnapshotting: false` route declarations. The intermediate PDF route remains separately classified and untouched. |
| `lib/main.dart` | Bootstrap / no visual role | Initializes bindings, calls `AppTheme.load()`, preloads the database and starts `ExamEditorApp`. No visual tokens or widgets. |
| `lib/data/app_storage.dart` | Data/storage / no visual role | File-system roots and app-private/cache path handling only. |
| `lib/data/backup_service.dart` | Data/backup / no visual role | Backup serialization, asset collection and file-picker operations; no presentation widgets or visual tokens. |
| `lib/data/exam_database.dart` | Data/database / no visual role | SQLite lifecycle, queries, cache and document persistence; no presentation widgets or visual tokens. |
| `lib/data/legacy_import_service.dart` | Data/import / no visual role | Legacy database/preferences/XML import and migration logic; no presentation widgets or visual tokens. |
| `lib/models/exam_document.dart` | Domain/document model / no app-theme role | Document data, serialization, date/title helpers and exam element structures. Values here define document semantics, not app chrome. |
| `lib/features/home/noon_home_page.dart` | App UI / screen identity | Local palette constants at lines 8–15; effective Light/Dark selection and page/card/footer/ink roles at 89–96; status/system navigation treatment at 103–112; home footer/navigation surface at 116–130; action-card text, icon, hover/tap and card states across the action-card/navigation widgets (approximately 264–659). Artwork assets are not tokens. Preserve the existing bottom navigation structure and behavior. |
| `lib/features/exams/exam_home_page.dart` | App UI / screen identity | Duplicate-document and overwrite dialogs at 95–145; edit/create metadata dialog fields, previews, validation and actions at 167–245 and 258–380; language/document-type choice widgets at 621–709; screen AppBar, empty/loading state and document list/cards at 511–620. The fixed header/system-bar colors are existing screen chrome. |
| `lib/features/settings/settings_page.dart` | App UI / Theme consumer | Settings AppBar and explanatory copy at 9–55; settings sections and theme-mode selection at 89–229; reusable local components `_SectionHeading`, `_SettingsCard`, `_ThemeChoice`, `_UnavailableSetting`, `_SettingsDivider`, `_StatusNote` and `_AboutDetail` at 233–485. Most colors/typography already consume `Theme.of(context)`; remaining local font weights/sizes are component typography decisions to map in the design-spec phase. |
| `lib/features/editor/exam_management_pages.dart` | Mixed app UI and document-settings controls | Shared confirmation-dialog component at 9–65; exam-sheet settings screen fields, section cards, option-selection dialogs/tiles, date/time controls, logo/watermark controls and footer-name controls across 67–694; question-management AppBar/list/cards/actions at 695–850. These controls are app UI even when they edit document metadata or document appearance settings. The logo/watermark source assets and the resulting printed appearance remain document-owned and protected. |
| `lib/features/editor/exam_tools_page.dart` | Mixed app UI and preview/canvas content | Tool screen AppBar, segmented tool selector, buttons, fields and interactions at 223–368. Math/chemistry/matrix white backgrounds, black formula text and equation previews (153–196, 243–278, 304–368) represent output content and must not be recolored as ordinary app surfaces. Geometry drawing strokes are output/content-owned; transient selection outlines/handles are editor affordances only where they are not persisted into document output. |
| `lib/features/editor/math_symbol_picker.dart` | App UI / reusable picker | Modal sheet surface, heading, symbol selection grid/tile interaction and selected surface at 19–75. Symbol glyphs are picker content, while sheet, typography, dividers and selected-state treatment are theme-owned. |
| `lib/features/editor/exam_editor_page.dart` | Mixed app UI, document canvas and document content | App/editor shell: Scaffold background, AppBar and system bars at 1253–1340; page-management strip and tabs at 1668 onward; page actions and editor toolbar controls at 1773–1820. Question-editing page controls are in `_QuestionEditorPage` from 1838 onward. Protected document/output: element rendering and formula/matrix text at 727–820; paper canvas at 1602–1667; imported PDF/image surfaces, A4 white paper, borders/shadows, document text and output geometry in the canvas/rendering path. This file must be migrated only by explicit region/occurrence, never by file-wide color replacement. |
| `lib/features/editor/question_layout.dart` | Document layout / no app-theme role | `TextPainter` measurement, line height, question typography measurement and side-label measurement. These values determine persisted/rendered question layout and are document-owned. |
| `lib/features/editor/question_side_panels.dart` | Document rendering / no app-theme role | A4-coordinate `CustomPainter`, side-panel geometry, fill/outline/label colors and question-group aggregation. The purple accent and panel palette are printed-document styling, not global UI tokens. |
| `lib/features/editor/question_template_picker.dart` | App UI / editor picker | Modal picker heading and sheet controls at 27–70; symbol grid and template list widgets at 72–115. Picker surfaces, selection and control typography are theme-owned; sample symbols/text are picker content. |
| `lib/features/editor/yemen_emblem.dart` | Document artwork / no app-theme role | Custom-painted national emblem colors and paths. Preserve as document artwork; do not map these colors to app tokens. |
| `lib/widgets/exam_grade_grid.dart` | Document rendering / no app-theme role | A4 grade-grid geometry, text labels, dimensions and paint/layout calculations. It is part of the exam output. |
| `lib/widgets/exam_paper_template.dart` | Document rendering / no app-theme role | A4 paper, logo, template text slots, Arabic text shaping/stretching, separators and painter output. All appearance is document-owned. |
| `lib/widgets/purple_exam_template_painter.dart` | Document rendering / no app-theme role | Purple template frame, header, student band, grade grid, instruction strip, question area and footer painter. Preserve exact geometry and palette. |
| `lib/widgets/samsung_style_date_picker.dart` | App UI / component-owned palette | Modal sheet and barrier at 22–42; local Light/Dark surface, ink and muted roles at 67–71; selected day, disabled day, calendar/wheel states and action controls at 187–407. Its selected blue is a component-specific state, not automatically the global brand primary. |

### 17.2 Coverage conclusion

- All 23 production Dart files are now accounted for. The first-pass inventory is no longer missing production paths.
- The production UI/theme surface is concentrated in the app/theme root, home, exams, settings, management, editor shell, editor pickers/tools and date picker.
- The data/storage files, domain model, question-layout measurement, paper template, grade grid, side panels, Yemen emblem and purple painter do not own general app-theme appearance. They remain outside a general theme migration.
- Mixed files are explicitly split by region/role above; file membership alone is not permission to recolor the whole file.
- The map is a source-level ownership audit. It does not claim that every screen has passed visual, responsive, contrast or accessibility validation; those remain later UX/accessibility and implementation verification work.

### 17.3 Systematic duplicate component review

The inspected production UI declarations and call relationships show the following:

1. **Confirmed shared component:** `buildExamConfirmationDialog` in `exam_management_pages.dart` is an explicitly shared confirmation-dialog helper. Its fixed geometry and shared typography/divider structure are already centralized; preserve its shared role rather than creating parallel copies.
2. **Local, non-duplicated component families:** `_SettingsCard`, `_SectionHeading`, `_ThemeChoice`, `_UnavailableSetting`, `_SettingsDivider`, `_StatusNote` and `_AboutDetail` form one settings-local component family. `_sectionCard`, option-selection tiles and date/time rows form an exam-sheet-settings-local family. `_NoonActionCard` and `_NoonNavigationItem` are home-specific identity components. The source inventory did not establish cross-file duplicate declarations of these same semantic components.
3. **Similar-looking but semantically distinct UI:** the custom document-type/language dialogs in `exam_home_page.dart`, option-selection dialog in `exam_management_pages.dart`, and shared confirmation dialog serve different workflows, sizing/interaction contracts and content. They are not safe candidates for mechanical consolidation solely because each uses a Dialog/Container/Column.
4. **Distinct painters are not duplicate widgets:** `_Painter` in `exam_tools_page.dart`, `_GeometryElementPainter` in `exam_editor_page.dart`, `QuestionSidePanelsPainter`, `YemenEaglePainter`, `_TemplateTextLayer` and `PurpleExamTemplatePainter` paint different coordinate systems and output contracts. They must not be merged into a generic theme painter.
5. **Built-in Material widgets are repeated by design:** repeated `Card`, `ListTile`, `Dialog`, `TextButton`, `OutlinedButton`, `InkWell` and `TextStyle` usages are framework primitives, not evidence of duplicated custom components. Their defaults are candidates for component themes; custom one-off layouts remain local until a shared semantic contract is demonstrated.

**Result:** No additional cross-file custom component duplication was established that warrants a new shared component at this audit stage. The existing shared confirmation helper is the confirmed reusable component. This is a source-declaration and role-based review, not a proof that no visual pattern could ever be abstracted; new shared components should be proposed only where repeated semantics, behavior and state contracts match.

### 17.4 Repeated literal-value review

A scan of hexadecimal color literals across the 16 presentation/theme files found these exact repeated values across files:

| Literal | Files / occurrences | Ownership assessment |
|---|---|---|
| `0xFFFFF7EC` | `app_theme.dart` (scaffold background); `exam_home_page.dart` (background for the auto-start-create state) | Same broad light app-background role; a candidate to express through a shared semantic background token in a future approved implementation. |
| `0xFF30363E` | `exam_home_page.dart` (system navigation bar); `exam_editor_page.dart` (status/app bar/system navigation treatment) | Similar dark shell/system-chrome role, but each occurrence must be verified against screen ownership and system-bar behavior before consolidation. |
| `0xFFA93DCA` | `question_side_panels.dart`, `exam_paper_template.dart`, `purple_exam_template_painter.dart` | Repeated document-template purple. This is intentional document identity and must remain outside the global app theme. |

The repeated generic values `Colors.white`, `Colors.black`, `Colors.red`, transparent and standard framework colors also occur in multiple contexts. They are not safe global duplicates: white/black may be paper or formula output, transparent may be an overlay or a painter gap, and red may be destructive UI or document content/error output. A tokenization decision must be based on semantic role and output ownership, not literal equality.

No mass replacement or token edit was performed. The two app-chrome candidates above should be considered during the formal token specification; the purple document value remains protected.

### 17.5 Reconciliation against the approved execution plan

The Phase 1 technical scope in section 4.1 of the approved plan was cross-checked against the report:

| Approved Phase 1 audit item | Current evidence / disposition |
|---|---|
| UI/theme Dart files | Complete inventory of all 23 production Dart files; role map in section 17.1. |
| `pubspec.yaml` and `pubspec.lock` | Reviewed and package/version findings recorded in earlier report sections. |
| Material/Cupertino imports | Production import review recorded; no current production legacy Material/Cupertino mix requiring a compatibility bridge was established. |
| External packages and dependency graph | Lockfile and outdated/dependency outputs reviewed; no blanket upgrades or removals authorized. |
| Current themes | AppTheme, MaterialApp root, settings consumer and local palettes reviewed. |
| Colors, fonts and fixed values | Fixed-color scan, font metadata and protected document roles recorded; license evidence and visual validation limitations remain explicit. |
| Theme preference management | Existing `theme_mode` load/set behavior reviewed; fresh-root restoration and failure behavior are mandatory later tests, not claimed as passed. |
| Localization | Arabic root locale, supported locale declaration and independent document language recorded. |
| Duplicate components and visual values | Source-level duplicate review and cross-file repeated-hex review recorded in sections 17.3–17.4. |
| Flutter/Dart/package compatibility | Flutter 3.50.3 / Dart 3.14.3 and package compatibility findings recorded in earlier report sections. |
| Existing/missing/conflicting state and risks | Sections 1–17 record present behavior, ownership boundaries, gaps, risks and migration constraints. |

**Explicitly deferred to later phases/batches:** device UX and accessibility inspection; responsive/small-screen/text-scaling/edge-to-edge validation; full Light/Dark/System contrast and interaction-state validation; approved design-token values and typography specification; root persistence/failure tests; golden tests proving protected document/PDF/print output is unchanged during any future app-chrome migration; implementation, migration, build and device verification. These are not represented as completed Phase 1 source-audit tasks.

**Approved-plan status reconciliation:** At the time of Round 016, the plan's status table had not yet been reconciled. It was subsequently corrected in Round 018 with the user's authorization. The final Phase 1 closure status is recorded in Round 020 and synchronized to section 15 of the execution plan. The approved scope, stage sequence, safeguards and acceptance requirements were not changed by those status-only corrections.

### 17.6 Round 016 decision

- **Production file inventory:** Complete — 23/23 files classified.
- **Occurrence/role map:** Complete at source ownership and region level for all presentation-bearing files; mixed files explicitly split into UI and document/preview regions.
- **Duplicate component review:** Complete at source declaration/semantic-role level; one confirmed shared confirmation-dialog helper; no additional safe cross-file custom component duplication established.
- **Repeated literal review:** Complete for exact hexadecimal literals across presentation/theme files; semantic distinctions and candidates recorded.
- **Plan scope reconciliation:** Complete; deferred UX, accessibility, specification and implementation-stage validations are explicitly listed.
- **Phase 1 status at Round 016:** **Review-ready but NOT closed at that time.** This historical status was superseded by the user's later acceptance and the formal Round 020 closure. No Phase 2 or implementation was authorized by Round 016.
- **No application, test, asset, font, dependency, lockfile, workflow or protected-subsystem changes were made.**


### 17.7 User-approved comprehensive scope rule for all application UI

On 2026-12-19, the user explicitly agreed to define the central theme scope comprehensively rather than attempting to enumerate every individual card, field, dialog or widget.

**Approved scope principle:** The central theme system must cover **all application tabs, screens and windows**, including every UI surface and component within them: cards, document-type and document-language selection interfaces, exam-data entry forms, fields, lists, dialogs, menus, buttons, controls, reusable components and their visual interaction states. No application interface is excluded merely because it was not individually named in an inventory or example list.

This is a scope-level rule, not a blanket instruction to recolor every visual element in every source file. The existing ownership boundary remains mandatory:

- **Theme-owned:** all application UI and its visual states, including controls that edit document metadata or document appearance settings. Their controls belong to the app theme even when the values they edit are document-related.
- **Document/output-owned and protected:** the actual exam document content and its rendered appearance; A4 dimensions and paper geometry; template artwork, logo and watermark; printed question text, grade grid and side panels; output-representative preview/canvas content; generated PDF, export and print output.
- **Mixed screens/files:** classify each visual region by semantic ownership. A screen's inclusion in the comprehensive UI scope does not authorize changing its document canvas or output-owned regions. No file-wide or literal-only replacement is permitted.

The existing 23-file inventory in section 17.1 already identifies the principal UI-bearing files and explicitly includes the exam-home document-type/language choice widgets and exam-management metadata/settings controls. This approved principle makes their inclusion explicit and governs any UI components discovered in subsequent UX review or implementation mapping; it does not claim that a device-level visual audit or implementation has occurred.

**Approval boundary:** The user approved this scope principle only. Phase 1 remains open pending formal review/acceptance; this agreement does not close Phase 1, authorize Phase 2, authorize implementation, or amend the approved execution plan. All protected project constraints remain in force.

### 17.8 Round 017 disposition

- Comprehensive app-UI scope principle: **User-approved**.
- Existing file/region ownership map: retained; no source edits made.
- Document/output exclusions and mixed-file region boundaries: retained without relaxation.
- Phase 1 status **at the conclusion of Round 017:** review-ready and not yet closed; this historical status was superseded by Round 020.
- Phase 2 and implementation: not started and not authorized.
- Execution plan: unchanged.


## 18. Round 019 — completed dependency evidence interpretation (2026-12-19)

### 18.1 Artifact identity and applicability

- Source artifact: `central-theme-read-only-audit`, artifact ID `17301504477`, from workflow run `50468179922`.
- Audited branch and commit: `feature/central-theme-system` at `3447ad8ada064a3340142ba29140f4f81256e041`.
- Toolchain: Flutter 3.50.3 stable / Dart 3.14.3.
- All recorded command exit codes are 0: `flutter pub get --enforce-lockfile`, `dart pub outdated`, `dart pub deps --style=compact`, `flutter analyze`, `flutter test`, and manifest-integrity check.
- The current branch's `pubspec.yaml` blob SHA is `2772b2d8fa2477fc210d3de1f637dfd93c0a60a1`, identical to the audited commit's blob. The current `pubspec.lock` blob SHA is `43af45f422e572ec601671943a60b988bc193e2b`, also identical to the audited commit's blob. Therefore the captured dependency-resolution evidence remains applicable to the current dependency manifests and lockfile; this does not imply that all source files at the later branch HEAD are identical to the audited source commit.

### 18.2 Exact outdated interpretation

The captured `dart pub outdated` output reports:
- **23** resolved dependencies locked in `pubspec.lock` behind newer versions that Pub can select under the current constraints.
- **11** dependencies whose current constraints prevent selection of a newer resolvable version without changing dependency constraints.
- The `Current`, `Upgradable`, `Resolvable`, and `Latest` values in section 15.4 are copied from the original command output (asterisks omitted there only for readability).

Interpretation:
1. A newer `Latest` value does not mean it can be selected under the existing `pubspec.yaml` constraints. The gap between `Resolvable` and `Latest` identifies a constraint/compatibility boundary that would require a manifest change or upstream constraint change.
2. A higher `Upgradable` value within the existing constraint is a possible update candidate, not a mandate to update. The audit did not test those upgrades individually.
3. The larger version jumps for `file_picker`, `share_plus`, `syncfusion_flutter_pdf`, `cupertino_icons`, and `flutter_lints` cross major-version constraints in the current manifest and require separate compatibility review. `printing` has an in-constraint 5.x update candidate while 6.x is the resolvable/latest major line; these are distinct decisions.
4. `xml` remains at 7.0.1 in the captured resolver result even though Pub reports 7.2.0 as latest. The compact graph alone does not identify which upstream constraint blocks 7.2.0, so no parent package is blamed without a full solver explanation.
5. The outdated report is not a vulnerability report and does not establish that the current pinned versions are defective.

### 18.3 Direct dependency versus transitive dependency map

The compact graph confirms the declared direct dependencies in `pubspec.yaml` and their resolved children. The most relevant transitive relationships for interpreting apparent unused declarations are:

| Package | Declared role / observed source use | Graph relationship and disposition |
|---|---|---|
| `material_ui` | Direct runtime dependency; imported across app UI and tests | Depends on `flutter_localizations`, `cupertino_ui`, `intl`, and Flutter support packages. |
| `flutter_localizations` | Direct Flutter SDK dependency; `GlobalMaterialLocalizations.delegates` is used by `ExamEditorApp` through the `material_ui` import | Keep; lack of a literal package import is not evidence of unused API. |
| `file_picker` | Direct runtime dependency; imported by editor, backup and legacy-import code | Pulls `cross_file` and platform/plugin dependencies transitively. |
| `cross_file` | Direct declaration; no direct import found in the 23 production files or 15 tests | Also transitive through `file_picker` and `share_plus_platform_interface`; review whether the direct declaration is needed, but do not remove the transitive package. |
| `pdf` / `printing` | Direct runtime dependencies; imported by editor PDF creation/printing paths | `pdf` and `printing` bring `image` and PDF support packages transitively. |
| `image` | Direct declaration; no direct import found in production or test source | Also transitive through `pdf` and `printing`; direct declaration is a cleanup candidate only. |
| `share_plus` | Direct declaration; no direct import found in production or test source | Adds `share_plus_platform_interface`, `cross_file`, and URL-launcher/platform packages. It is not called by the audited Dart source; retain pending explicit dependency cleanup approval. |
| `cupertino_icons` | Direct declaration; no direct import found in production or test source | No parent dependency observed in the captured graph; direct-only cleanup candidate, not an authorized removal. |
| `syncfusion_flutter_pdf` | Direct runtime dependency; imported in editor and document tests | Depends on `syncfusion_flutter_core` and supporting packages; preserve its PDF extraction/attachment role and treat major upgrade separately. |
| `sqflite` | Direct runtime dependency; imported by database and legacy-import services | Platform implementations and common/interface packages are transitive; database scope remains protected. |
| `path_provider` | Direct runtime dependency; imported by storage and legacy-import services | Platform implementations are transitive; no theme-driven reason to change it. |
| `flutter_lints` | Direct dev dependency; referenced by `analysis_options.yaml` via `package:flutter_lints/flutter.yaml` | Keep as active analysis configuration; v6 is a major-version review, not a theme requirement. |

Other direct packages were also matched to source imports: `phosphor_icons` (home), `sqflite` (database/import), `path` (storage/backup/import), `uuid` (exam creation/editor), `image_picker` (editor), `shared_preferences` (AppTheme), `pdfx` (editor PDF rendering), `flutter_math_fork` (editor/tools), and `xml` (legacy import). The `flutter` SDK dependency supplies Flutter framework imports. No package was added or removed.

### 18.4 Final candidate classification

- **Keep as active dependencies:** packages with confirmed source/API use, including `material_ui`, `flutter_localizations`, `phosphor_icons`, `sqflite`, `path`, `uuid`, `image_picker`, `path_provider`, `shared_preferences`, `file_picker`, `pdf`, `pdfx`, `syncfusion_flutter_pdf`, `printing`, `flutter_math_fork`, and `xml`.
- **Direct-declaration cleanup candidates only:** `cross_file`, `cupertino_icons`, `share_plus`, and `image`. Their lack of direct source imports does not authorize removal; transitive use and plugin/platform integration must be considered.
- **Keep active dev dependency:** `flutter_lints`, referenced by `analysis_options.yaml`.
- **No version changes:** no upgrade, downgrade, dependency constraint edit, deletion, lockfile regeneration, or platform plugin change was made.

### 18.5 Round 019 decision

- Original `dart pub outdated` output extracted and integrated: **complete**.
- Direct/transitive graph interpretation: **complete for the captured compact graph and current identical dependency manifests/lockfile**.
- Direct source-use cross-check: **23 production Dart files and 15 test files**; four direct declaration candidates retained for separate review.
- Remaining uncertainty: the compact graph does not explain every solver constraint or prove platform runtime irrelevance; no deletion or upgrade conclusion is inferred from absence of imports alone.
- Phase 1 status **at the conclusion of Round 019:** remained open pending the final review. This historical status was superseded by the formal closure recorded in Round 020. Round 019 itself did not authorize Phase 2 or implementation.
- No application source, tests, assets, fonts, dependencies, lockfile, workflow, protected route, #1967, or `main` was changed.
