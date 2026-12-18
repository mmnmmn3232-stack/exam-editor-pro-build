# تصميم توفير Flutter 3.50.3 المعدّل تشخيصيًا في GitHub Actions

**التاريخ:** 18 ديسمبر 2026  
**الفرع المرجعي:** `investigation/image-lifecycle-circle-1-from-1965`  
**الغرض:** تصميم قابل للمراجعة فقط؛ لا يغير workflow أو Flutter SDK ولا يشغل CI.

## 1. القرار المقترح

اعتماد مصدر Flutter الرسمي عند إصدار 3.50.3، مثبتًا إلى **Commit SHA كامل** مستخرج من وسم الإصدار، ثم تطبيق Patch تشخيصي صغير ومراجع من مستودع التطبيق أثناء CI. لا نعتمد قناة `stable` المتحركة، ولا نعتمد على تنزيل SDK معدل غير موثق، ولا نحتاج مبدئيًا إلى Fork دائم لـFlutter.

هذا التصميم أفضل من الاكتفاء بـ`flutter-version: 3.50.3`: تثبيت الإصدار وحده لا يضيف تعديلات الرصد إلى Dart framework.

**لم يُحسم بعد:** SHA الكامل لوسم 3.50.3، SHA256 لملف Patch النهائي، وملف workflow الفعلي الذي سيستقبل التغيير. لا توضع قيم تخمينية لهذه الحقول.

## 2. البنية المقترحة

مصدران منفصلان داخل runner:

1. **مستودع التطبيق:** checkout للفرع التشخيصي، ويحتوي مستقبلًا ملف Patch صغيرًا مثل `tool/flutter_patches/image_lifecycle_3.50.3.patch` وملف manifest.
2. **مستودع Flutter:** checkout لـ`flutter/flutter` عند Commit SHA ثابت يطابق إصدار 3.50.3، في مسار معزول مثل `.ci/flutter-sdk`.
3. يتحقق CI من SHA الفعلي، ثم ينفذ `git apply --check` وبعدها يطبق Patch.
4. يضيف `.ci/flutter-sdk/bin` إلى PATH، ويشغل Flutter من هذا المسار فقط.
5. يسجل إصدار Framework وCommit وPatch SHA256 وEngine revision في artifact manifest.
6. ينفذ analyze/test/build فقط في تشغيل مصرح به؛ هذه الوثيقة لا تطلب تشغيل أي منها الآن.

لا نعدل نسخة Flutter المثبتة على جهاز المستخدم أو runner بصورة دائمة، ولا نغير أي نسخة SDK خارج مجلد التشغيل المؤقت.

## 3. تسلسل Workflow المستقبلي

هذا تسلسل توضيحي وليس YAML جاهزًا للدمج؛ أسماء الخطوات ومساراتها النهائية تعتمد على ملف workflow الفعلي الذي لم يُراجع نصه بعد.

| الترتيب | الخطوة | التحقق المطلوب |
|---|---|---|
| 1 | Checkout فرع التطبيق التشخيصي | تثبيت commit التطبيق وعدم استخدام main |
| 2 | Checkout `flutter/flutter` في مجلد معزول عند SHA ثابت | `git rev-parse HEAD` يطابق SHA المثبت |
| 3 | التحقق من نسخة الإصدار | نسخة Framework المعلنة 3.50.3، والـSHA يطابق manifest |
| 4 | التحقق من Patch | `sha256sum` يطابق قيمة مثبتة، ثم `git apply --check` |
| 5 | تطبيق Patch | لا ملفات خارج القائمة المسموح بها تتغير |
| 6 | تحقق بعد التطبيق | `git diff --check`، وقائمة الملفات المعدلة محصورة بملفات Flutter المقصودة |
| 7 | تفعيل SDK المعدل | PATH يشير إلى مجلد checkout المعدل، وتطبع `flutter --version --machine` |
| 8 | تثبيت الاعتماديات والتحقق | Pub cache key يتضمن SDK SHA و`pubspec.lock` |
| 9 | analyze / tests | يسجل نتيجة كل خطوة منفصلة |
| 10 | APK تشخيصي | خطوة مشروطة بموافقة المستخدم الصريحة، وليست جزءًا من هذا العمل التخطيطي |

## 4. Manifest ثابت مطلوب

يُحفظ ملف manifest بجانب Patch ويحتوي على الأقل:

| المفتاح | القيمة المطلوبة |
|---|---|
| flutter_repository | `https://github.com/flutter/flutter.git` |
| flutter_version | `3.50.3` |
| flutter_tag | `3.50.3` |
| flutter_commit | SHA كامل، لا يزال مطلوبًا استخراجه والتحقق منه |
| patch_file | مسار Patch |
| patch_sha256 | SHA256 ثابت بعد اعتماد Patch |
| patched_paths | قائمة مسارات Flutter المسموح بتعديلها |
| probe_schema_version | إصدار مخطط أحداث الرصد |
| app_branch | الفرع التشخيصي |
| app_commit | commit التطبيق الذي بنيت عليه الحزمة |

يجب أن يفشل CI إذا غاب أي حقل إلزامي أو لم يتطابق SHA أو ظهرت ملفات معدلة خارج `patched_paths`.

## 5. استراتيجية التثبيت والتحقق

- **SDK source:** checkout مباشر من Flutter الرسمي عند SHA ثابت. لا تستخدم `channel: stable` بوصفه مرجع النسخة.
- **Patch:** Patch نصي محفوظ في مستودع التطبيق، مراجع وقابل لإعادة التطبيق. لا تعدل SDK داخل runner يدويًا دون Patch محفوظ.
- **Integrity:** التحقق من commit قبل وبعد patch، وحساب Patch SHA256، وتسجيل `flutter --version --machine`.
- **Cache:** لا تعتمد على Cache لمجلد SDK معدل بوصفه مصدر الحقيقة. يمكن تخزين Pub cache ومخرجات تنزيل Engine/Artifacts بمفتاح يضم OS/architecture وFlutter commit وEngine revision و`pubspec.lock`. عند الشك أو تغير المفتاح يعاد جلب artifacts.
- **Failure closed:** فشل التحقق من الإصدار أو Patch أو قائمة الملفات يوقف الوظيفة قبل analyze/build.
- **No fallback:** لا يسمح بالرجوع تلقائيًا إلى Flutter stable أو SDK النظام إذا فشل SDK المثبت.
- **Traceability:** يرفق manifest وسجل version/diff summary مع نتائج CI وAPK التشخيصي.

## 6. حدود Patch Flutter

التصميم الحالي يستهدف Dart framework فقط، في الملفات التي حددتها المصفوفة:

- `packages/flutter/lib/src/widgets/image.dart`
- `packages/flutter/lib/src/painting/image_provider.dart`
- `packages/flutter/lib/src/painting/image_cache.dart`
- `packages/flutter/lib/src/painting/image_stream.dart`

لا يوجد حتى الآن دليل يفرض تعديل Flutter Engine أو Skia أو Android embedding. لا يضاف أي تعديل لتلك المكونات إلا إذا كشف فحص compile/trace لاحق عن حاجة محددة ومثبتة.

## 7. ضوابط منع تشويه نتيجة التحقيق

1. لا يضيف Patch أي ImageStream listener أو CompleterHandle أو keepAlive handle.
2. لا يضيف precache أو تحميل bytes أو decode إضافيًا.
3. لا يغير ترتيب callbacks أو شروط Cache أو disposal.
4. يسجل أحداثًا عند نقاط القرار القائمة، دون الاحتفاظ بمراجع قوية إلى الصور أو Completers.
5. لا يحول الأخطاء أو يبتلعها، ولا يغير gaplessPlayback أو خصائص Widgets.
6. لا يغير مصادر الصور أو Layout أو Theme أو lifecycle behavior.
7. أي Probe لا يمكن إضافته دون تغيير semantics يوضع كقيد/فجوة، ولا يطبق.
8. يقارن أثر الرصد على الأداء والسلوك في اختبار ضبط قبل استخدام نتائجه كدليل سببي.

## 8. مقارنة الخيارات

| الخيار | المزايا | المخاطر/العيوب | الحكم |
|---|---|---|---|
| قناة stable عبر flutter-action | سهل وسريع | متحرك؛ لا يحمل Patch framework؛ غير قابل لإعادة إنتاج دقيقة | مرفوض للحزمة التشخيصية |
| flutter-action مع رقم 3.50.3 فقط | يثبت الإصدار الأساسي | لا يضيف Patch؛ وقد لا يضمن تطابق SDK/engine artifacts المعدلة | غير كافٍ |
| Fork دائم لـFlutter | commit معدل ثابت وسهل الإشارة | صيانة Fork ومزامنته ومسؤولية النشر | خيار احتياطي إذا تعذر تطبيق Patch نظيف |
| Checkout SHA الرسمي + Patch محفوظ | مصدر واضح، Patch قابل للمراجعة، لا Fork دائم، قابل للتكرار | يحتاج إعداد workflow واختبار آلية checkout/patch | **الخيار الموصى به** |

## 9. نقاط يجب حسمها قبل أي تنفيذ

- استخراج SHA الكامل لوسم Flutter 3.50.3 والتحقق من أنه يطابق مصدر الملفات التي راجعناها.
- فتح ملف workflow الفعلي في فرع التحقيق ومراجعة خطوات checkout/cache/build الحالية. سجل run 49394369436 يثبت أن التشغيل استخدم `stable-3.50.3-x64`، لكنه لا يغني عن قراءة YAML الحالي.
- التأكد من أن workflow لا يعتمد على مسارات SDK خاصة يوفرها flutter-action بعد إزالته أو استبداله.
- إعداد Patch تجريبي على نسخة SDK مطابقة، ثم التأكد من نظافة `git apply --check` وعدم تغير أي مسارات غير مسموحة.
- التأكد من قدرة CI على تنزيل Engine artifacts المتوافقة مع SDK المعدل.
- حسم هل نحتاج SDK كاملًا في كل job أم يمكن مشاركة artifact داخليًا بين jobs دون فقد traceability.
- وضع manifest وPatch SHA بعد اكتمال Patch ومراجعته، لا قبل ذلك.

## 10. ما لم يحدث

- لم يُعدل أي workflow أو YAML.
- لم يُنشأ Patch ولم يُعدل Flutter SDK.
- لم ينفذ checkout جديد لمستودع Flutter أو build.
- لم يشغل التطبيق أو ADB.
- لم يُبن APK.
- لم تغلق أي مرحلة من مراحل التحقيق 2–14.

## 11. القرار الحالي

**الخيار الموصى به تصميميًا:** checkout رسمي لـFlutter 3.50.3 عند SHA كامل ثابت، ثم تطبيق Patch محفوظ ومثبت البصمة داخل CI. هذا يتيح APK تشخيصيًا موحدًا واحدًا عند الموافقة لاحقًا، ويمنع اختلاف SDK بين جلسات الاختبار.

**الحالة:** تصميم مبدئي قابل للمراجعة، وليس جاهزًا للتنفيذ قبل استكمال نقاط القسم 9 وموافقة مستقلة.
