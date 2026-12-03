# محرر الامتحانات الاحترافي

تطبيق مستقل لإنشاء وتحرير أوراق الامتحانات على Android باستخدام Flutter وDart، مع تخزين SQLite محلي والعمل دون اتصال.

## الحالة الحالية

**النواة التفاعلية قيد التطوير والتحقق.** تم تنفيذ:
- إنشاء مستند امتحان مستقل وحفظه محلياً في SQLite.
- محرر صفحة A4 بمعاينة مباشرة واتجاه عربي RTL.
- إضافة عناصر نصية وأسئلة وتحريرها وتحديدها وتحريكها وحذفها.
- إنشاء صفحات A4 متعددة والتنقل بينها وحذف الصفحة مع الحفاظ على صفحة واحدة على الأقل.
- إدراج الصور من معرض الجهاز ونسخها إلى مساحة ملفات التطبيق المحلية حتى تبقى متاحة بعد إغلاق التطبيق.
- تخزين الصفحات والعناصر ضمن مستند JSON ذي إصدار schema.
- اختبارات تسلسل المستند متعدد الصفحات واختبار واجهة المحرر.

لم يكتمل بعد إدراج الصور والجداول والأدوات العلمية المتقدمة وتصدير PDF والطباعة. ولا يعد APK ناجح البناء قبل اجتياز GitHub Actions والتحقق من ملفه.

## المبادئ
- قاعدة بيانات ومشروع مستقلان تماماً.
- Offline-first؛ لا خادم ولا اشتراك.
- مستندات بإصدار schema_version.
- فصل واجهة المستخدم عن المحرك والتخزين والتصدير.

## مواصفات ورقة الامتحان المعتمدة

هذه المواصفات هي الإعداد الافتراضي الأولي، مع إتاحة تعديلها وحفظ قوالب مستقلة لمدارس أخرى:

- **الشعار أعلى الورقة:** شعار الجمهورية اليمنية (الصقر) في منتصف أعلى الورقة. لا يُستخدم شعار مدرسة الحذل في التصميم.
- **العلامة المائية:** شعار الجمهورية اليمنية (الصقر) نفسه في خلفية الورقة بشفافية منخفضة لا تؤثر على قراءة الأسئلة، مع التحكم في الحجم والموضع والشفافية وإمكانية الإخفاء.
- **الترويسة اليمنى الافتراضية:**
  - الجمهورية اليمنية
  - وزارة التربية والتعليم
  - مكتب التربية والتعليم محافظة شبوة
  - مديرية الروضة – مدرسة الحذل للتعليم الأساسي
- **بيانات الجهة اليسرى:** الصف، المادة، التاريخ (.... / .... / ....).
- **عنوان الاختبار الافتراضي، قابل للتعديل:** اختبار شهر نوفمبر للعام الدراسي 2027/2026م.
- **تعليمات الإجابة الافتراضية، قابلة للتعديل:** أجب مستعيناً بالله عن جميع الأسئلة الآتية:
- فصل بصري بخط عريض بين الترويسة وعنوان الاختبار، وخط آخر بين العنوان وتعليمات الإجابة.
- حقول الترويسة والشعار والعنوان والتعليمات قابلة للتخصيص لتناسب مدرسة أخرى، مع حفظ إعدادات المدرسة وإعادة استخدامها.
- إعدادات الشعار العلوي والعلامة المائية منفصلة: الافتراضي في كليهما شعار الجمهورية اليمنية (الصقر)، ويمكن تغيير الشعار العلوي مستقلاً دون تغيير العلامة المائية.
- **حقوق التطبيق في أسفل الإعدادات بخط صغير:** جميع حقوق البناء والتصميم محفوظة للمبرمج / محمد عبدالحكيم العولقي 773729561.

## قرارات المنتج المعتمدة — 2026-11-30

هذا القسم يسجل قرارات المنتج التي اعتمدها مالك المشروع. وجود القرار هنا لا يعني أن الميزة نُفذت؛ حالة التنفيذ تُثبت منفصلة بالكود والاختبارات ونتائج البناء والتحقق على الجهاز وملفات PDF والطباعة.

### 1. تدفق إنشاء الاختبارات والامتحانات

عند اختيار «إنشاء» تظهر للمعلم وجهتان منفصلتان:

- **اختبار:** يختار المعلم الصف أولاً، ثم المادة من مواد ذلك الصف، ثم الشهر والسنة.
- **امتحان:** يختار المعلم الصف أولاً، ثم المادة، ثم الفصل الدراسي الأول أو الثاني، ثم العام الدراسي.

قواعد إدارة المواد:

- المواد منظمة بحسب الصفوف من أول ابتدائي حتى ثالث ثانوي.
- اختيار الصف يسبق اختيار المادة.
- لا يُسمح بتكرار اسم المادة داخل نطاق الصف نفسه.
- بعد حفظ المادة، يجب أن يكون اسمها مميزاً وغير مكرر.

### 2. مكتبة الأسئلة المفتوحة

اعتماد مكتبة أسئلة مفتوحة قابلة للتوسع دون سقف ثابت لعدد الأنواع. لا يجوز أن تتطلب إضافة نوع سؤال جديد إعادة بناء البنية الأساسية لمحرك الامتحانات.

تتكون تجربة إضافة السؤال من أربعة مسارات:

1. **مكتبة الأسئلة الجاهزة:** قوالب مصنفة وقابلة للبحث والإدراج والتعديل.
2. **إنشاء سؤال مخصص:** تركيب السؤال من عناصر وأدوات يختارها المعلم.
3. **الكتابة الحرة:** مساحة يبدأ فيها المعلم من الصفر دون إلزام بقالب.
4. **أسئلتي المحفوظة:** حفظ قوالب المعلم الخاصة وإعادة استخدامها.

المكتبة تشمل — على سبيل التأسيس لا الحصر — الفئات التالية:

- الاختيار والتحديد: اختيار إجابة واحدة أو عدة إجابات، صح/خطأ، تحديد الصحيح أو الخاطئ، اختيار كلمة أو مصطلح، والاختيار من الصور.
- الإكمال: إكمال الفراغات والعبارات والجداول والتسلسلات والخطوات والرسوم، واستخدام كلمات معطاة.
- الربط والتصنيف: التوصيل بين عمودين، مطابقة المصطلح بتعريفه أو الصورة باسمها، التصنيف والتجميع والترتيب واكتشاف العنصر المختلف.
- الأسئلة المقالية واللغوية: عرّف، اذكر، عدد، علل، فسر، وضح، قارن، استنتج، ناقش، حلل، لخص، أعرب، استخرج، صحح الخطأ، أعد الصياغة، وكوّن جملة.
- المسائل والتطبيقات: احسب، أوجد الناتج أو المجهول، حل المعادلات، البرهان، القياس، تحويل الوحدات، تطبيق القوانين، وقراءة أو إنشاء الجداول والرسوم البيانية.
- الصور والرسومات: تسمية الأجزاء، وضع البيانات على الرسم، تحديد المواضع، التعرف على الصور، المقارنة بينها، إكمالها، ورسم الأشكال.
- الجغرافيا والتاريخ والوثائق: تحديد المواقع على الخرائط، قراءة الخرائط، الخطوط الزمنية، ترتيب الأحداث، ربط الشخصيات بإنجازاتها، وتحليل الوثائق.
- التعبير والمهارات: كتابة موضوع أو فقرة أو رسالة أو تقرير، وصف مشهد، التعبير عن صورة، إبداء الرأي، اقتراح الحلول، واستكمال الحوار.

هذه أمثلة أولية وليست قائمة مغلقة. لا يرتبط نوع السؤال حصرياً بمادة أو صف؛ يمكن تصنيف القوالب واقتراحها بحسب السياق دون منع المعلم من استخدامها في سياق آخر.

### 3. حرية تركيب السؤال ومحتواه

- السؤال كيان منظم مستقل، وليس مجرد نص قالب يُدرج في المحرر.
- دعم السؤال الرئيسي والفروع التابعة له، مع الحفاظ على علاقة الأب/الابن.
- يستطيع المعلم تركيب السؤال من نصوص وصور متعددة وجداول ورسوم ورموز ومعادلات وعناصر أخرى.
- يستطيع المعلم وضع النص ثم صورة ثم نص ثم صورة أخرى داخل السؤال نفسه.
- إدراج الصور من معرض الجهاز والكاميرا، ودعم أكثر من صورة في السؤال الواحد.
- يستطيع المعلم وضع الصورة في الموضع الذي يريده وتحريكها بحرية يميناً ويساراً وأعلى وأسفل داخل واجهة تحريرها.
- كل قالب مدرج يظل قابلاً للتحرير؛ القوالب نقطة بداية وليست قيوداً على شكل السؤال.

### 4. محرك الدرجات

الدرجات اختيارية ومرنة؛ لا يفرض التطبيق وجود درجة لكل سؤال أو استخدام آلية واحدة للتوزيع.

المتطلبات المعتمدة:

- درجة مستقلة للسؤال الرئيسي ولكل فرع عند الحاجة.
- دعم توزيع الدرجات يدوياً أو تلقائياً.
- دعم الدرجات الجزئية.
- حساب مجموع درجات الفروع والسؤال والقسم والامتحان.
- إمكانية جعل السؤال تدريبياً أو غير محتسب.
- تحديد الدرجة النهائية للامتحان وتوزيعها على الأسئلة.
- تغيير الدرجات دون المساس بمحتوى السؤال أو علاقاته.
- **قيد إلزامي: الدرجات أعداد صحيحة فقط؛ لا تدعم الكسور أو القيم العشرية.** وينطبق ذلك على الدرجة الكلية ودرجات الفروع والدرجات الجزئية.

### 5. محرك الترقيم

الترقيم اختياري، ويمكن ضبطه يدوياً أو تلقائياً. الأنماط المعتمدة:

- الأرقام العربية: ١، ٢، ٣.
- الأرقام الغربية: 1، 2، 3.
- الحروف العربية: أ، ب، ج.
- الحروف الإنجليزية: A، B، C.
- الأرقام الرومانية: I، II، III.
- الترقيم الهرمي للأسئلة والفروع.

ويجب أن يدعم:

- استمرار الترقيم بين الصفحات.
- إعادة الترقيم عند بداية القسم.
- تخصيص نمط ترقيم الفروع.
- الترقيم اليدوي مقابل التلقائي.
- تغيير نمط الترقيم دون تغيير محتوى الأسئلة.
- عدم اعتماد هوية السؤال أو ارتباطه بفروعه على رقم العرض أو موضعه في الصفحة.

### 6. مبادئ معمارية ملزمة لهذه المواصفات

- فصل بيانات السؤال وبنيته عن طريقة عرضه وتنسيقه على الورقة.
- فصل مكتبة القوالب عن محرك الأسئلة؛ إضافة قالب أو نوع جديد لا تتطلب تغيير أساس المحرك.
- فصل محرك الدرجات عن محرك الترقيم، مع تكاملهما مع نموذج السؤال والامتحان.
- نقل السؤال أو تغيير موضعه لا يفقد هويته أو فروعه أو درجاته.
- دعم العمل دون اتصال بما يتفق مع مبدأ Offline-first المعتمد للمشروع.
- كل ما سبق مواصفات منتج معتمدة، ولا يُعلن عن اكتماله إلا بعد إثبات التنفيذ والاختبارات والتكامل والتحقق على Android ومخرجات PDF والطباعة بحسب نطاق الميزة.

## خارطة الطريق

1. تثبيت النواة متعددة الصفحات واختبارات الحفظ وإعادة الفتح.
2. إدراج الجداول وتحسين أدوات التنسيق وتغيير أحجام العناصر.
3. بناء قالب ورقة الامتحان A4: شعار الجمهورية اليمنية (الصقر)، الترويسة اليمنية، حقول الصف والمادة والتاريخ، عنوان الاختبار وتعليمات الإجابة، والفواصل الطباعية.
4. إعدادات الهوية المدرسية: تعديل الشعار والترويسة والحقول والعناوين، وحفظ واستعادة قوالب متعددة للمدارس؛ مع علامة مائية مستقلة قابلة لضبط الشفافية والحجم والموضع.
5. مكتبة قوالب الأسئلة الشائعة القابلة للإدراج والتعديل وإعادة الاستخدام: اختيار من متعدد، صح وخطأ، أكمل الفراغ، علل، عرّف، قارن، اذكر الأسباب والنتائج، حل المسائل، صِل بين العمودين، والأسئلة المفتوحة.
6. تطوير محررات المعادلات الرياضية والكيمياء والمصفوفات والرسم الهندسي بحيث تبقى العناصر قابلة للتحرير بعد إدراجها في ورقة الامتحان.
7. استكمال قالب الترويسة والعلامة المائية وإدارة صور الشعارات، مع المحافظة على إعدادات الهوية المدرسية.
8. تطوير تصدير PDF والطباعة بعناصر نصية ومتجهية قدر الإمكان، مع الحفاظ على تطابق المعاينة والملف المطبوع.
9. بناء APK والتحقق منه على Android.

## تشغيل المشروع

بعد تثبيت Flutter stable وAndroid SDK:

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```


## Initial exam-ready release — 2026-12-03

Work for the time-critical initial release is isolated on branch
`release/initial-exam-ready-2026-12-03`. The `main` branch, the legacy/source repository, and the
approved full-product roadmap are not modified by this release work.

### Release objective

Deliver a dependable, installable Android release for teachers' immediate exam
workflows, then continue the complete Exam Editor Pro roadmap without deleting
or downgrading approved capabilities.

### Non-negotiable release requirements

- Create, edit, save, reopen, and delete exam documents reliably.
- Preserve the approved physical exam-sheet dimensions and background artwork;
  device size and zoom must not alter printed page geometry.
- Support the essential Arabic/RTL and English text workflow, question editing,
  page handling, and image placement needed for real exam papers.
- Produce and validate print-ready PDF output and verify it on an Android device.
- Include a remotely controlled, centrally governed release policy from the
  first distributed build. It must support a minimum supported version and a
  forced-update state for the later final release.
- Verify update metadata authenticity and downloaded package integrity; never
  embed a private signing key or administrative secret in the application.
- Preserve local exam documents across app updates. Test failed downloads,
  interrupted installation, recovery, and the Android installation-confirmation
  flow. The app must not claim it can silently install APK updates on ordinary
  Android devices.
- Keep this work on this branch until separately reviewed; do not merge into
  `main` or the legacy repository as part of the one-week release.

### Current verified baseline at branch creation

The branch was created from `phase-2-engine-map`. Repository files show an
existing Flutter application with SQLite document storage, a multi-page editor,
a fixed exam-sheet artwork layer, image insertion, and a PDF export service.
The repository README's prior status text is not sufficient proof of current
behavior; every release capability must be confirmed by source inspection,
automated tests, a successful Android build, and device/PDF checks.

### Work status

- [x] Create isolated release branch.
- [x] Confirm existing app entry point, document model, database, editor, and
      PDF export service are present.
- [ ] Audit actual user flows and existing automated tests.
- [ ] Establish a passing baseline CI run and Android APK artifact.
- [ ] Close critical exam creation/edit/save/reopen/PDF/print gaps.
- [ ] Implement and test the remote release-policy and forced-update path.
- [ ] Verify the APK and PDF on a real Android device.
- [ ] Publish the initial release only after the release gates pass.

### Scope control

This is a release track, not a replacement roadmap. All approved engines,
shared systems, maturity levels, legacy parity requirements, and full-version
decisions remain preserved for continued development after the initial release.

- A branch-scoped GitHub Actions workflow has been added to run analysis,
  automated tests, and a release APK build. Its first actual run is not yet
  confirmed; a workflow file alone is not evidence of a successful build.
- Source inspection also found PDF export and print/share actions already wired
  into the editor. Their physical output and real-device behavior remain
  subject to release verification.
- The current editor UI appears to cap an exam at three pages. This is under
  audit and is not being treated as an approved full-product limit.
