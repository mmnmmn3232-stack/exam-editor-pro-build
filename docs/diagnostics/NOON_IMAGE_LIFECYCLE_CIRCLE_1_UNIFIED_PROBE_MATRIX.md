# مصفوفة الرصد التشخيصي الموحد — مشكلة صور NOON

**المشروع:** Exam Editor Pro — NOON  
**التاريخ:** 18 ديسمبر 2026  
**الفرع:** investigation/image-lifecycle-circle-1-from-1965  
**الأساس:** Flutter CL #1965 — Flutter 3.50.3  
**الحالة:** مواصفة تخطيطية للمراجعة؛ ليست تصريحًا بالتعديل أو البناء أو التشغيل.

---

## 1. الغرض والقرار

تجمع هذه المصفوفة متطلبات الرصد الناتجة من الجولات 36–48 (المراحل 2–14) في حزمة تشخيصية واحدة، مع إبقاء جلسات A وB وC منفصلة وقابلة للمقارنة. الغرض هو إنشاء سجل زمني مترابط لكل صورة من تكوينها ومفتاحها حتى تسليم الإطار وإغلاق ملكية الموارد.

**قرار التخطيط الحالي:** APK تشخيصي موحد واحد، يعاد استخدامه في جلسات اختبار منفصلة. لا يوجد مبرر حالي لـAPK مستقل لكل مرحلة أو لـAPK ثانٍ. هذا قرار تخطيطي فقط، ولا يصبح تصريحًا بالتنفيذ إلا بعد موافقة مستقلة.

**لم ينفذ عند إعداد الوثيقة:** أي تعديل كود، أو إضافة Instrumentation، أو تغيير Flutter SDK/الاختبارات، أو تشغيل التطبيق/ADB، أو بناء APK.

## 2. الحدود والضوابط

1. المشكلة الأصلية تظهر بعد إخراج التطبيق مؤقتًا إلى خلفية Android ثم العودة؛ التنقل الطبيعي بين صفحات التطبيق ليس موضع المشكلة.
2. الحالة A: إخراج التطبيق يدويًا إلى خلفية Android ثم العودة.
3. الحالة B: فتح منتقي ملفات Android من مسار رفع PDF ثم إلغاء الاختيار دون اختيار ملف والعودة. يجب تسجيل فعل الإلغاء صراحةً؛ اسم ملف السجل أو ظهور resumed لا يثبت وقوعه.
4. الحالة C: الظهور الأول لقالب الامتحان في الظرف المرتبط بالعودة اليدوية من الخلفية. يفصل الدخول البارد عن الظهور الأول بعد العودة ولا يجمعان في نتيجة واحدة.
5. تُفصل صورة Home عن صور شعار/علامة مائية القالب، ويُفصل مستهلك الرأس عن مستهلك العلامة المائية حتى عند تطابق المصدر أو المفتاح.
6. لا تُدمج PIDs أو جلسات أو تشغيلات مختلفة. لكل اختبار run ID وsession ID وPID وتوقيت monotonic مستقل.
7. لا تُستخدم نتائج Paint أو Raster أو تقديم الإطار إلى الشاشة لإغلاق مراحل ImageProvider/ImageStream/ImageCache؛ هذه خارج حدود الدائرة الأولى.
8. لا تُفتح مشكلة PDF lifecycle المؤجلة. يسجل فقط حدث فتح منتقي Android وإلغائه/عودته لإثبات B، دون تحليل دورة PDF.
9. لا تُعد المراحل 2–14 مغلقة حتى تُجمع أدلتها التشغيلية وتُراجع. المرحلة 1 أغلقت ضمن نطاق جردها الساكن فقط.

## 3. هوية السجل وربط الأحداث

كل حدث تشخيصي يحمل الحقول العامة التالية متى كانت ذات معنى:

| الحقل | الغرض |
|---|---|
| schema_version | إصدار مخطط السجل |
| event_name | اسم الحدث |
| monotonic_ns | التوقيت الرتيب بالنانوثانية أو أدق وحدة ثابتة متاحة |
| wall_time | وقت مقروء؛ لا يعتمد عليه لترتيب الأحداث عند اختلاف الساعة |
| run_id | معرف تشغيل الاختبار |
| session_id | معرف جلسة التطبيق |
| process_id | PID |
| scenario | A أو B أو C أو CONTROL |
| cycle_index | رقم تكرار الدورة |
| image_consumer_id | هوية مستهلك الصورة |
| widget_state_id / element_id | هوية State/Element عند توافرها |
| provider_id / provider_type | هوية Provider ونوعه |
| image_key_id / key_fingerprint | هوية المفتاح وبصمة آمنة لحقوله |
| stream_id | هوية ImageStream |
| completer_id | هوية ImageStreamCompleter |
| listener_id | هوية تسجيل المستمع |
| image_info_id / ui_image_ref_id | هوية ImageInfo ومرجع الصورة |
| parent_event_id / request_id | ربط الحدث بالطلب السابق أو اللاحق |
| result / error_type | نتيجة الحدث أو نوع الخطأ |

**قواعد الهوية:**
- لا تستخدم hashCode وحدها كهوية فريدة؛ تسجل مع هوية runtime محلية أو معرف تشخيصي فريد داخل العملية.
- تسجل مساواة Provider منفصلة عن مساواة Image Key، وهوية Stream منفصلة عن هوية Completer.
- لا تسجل مسار ملف خاصًا أو محتوى حساسًا خامًا إذا أمكن استخدام بصمة ثابتة.
- لا تعتمد المقارنة عبر عمليتين على runtime object identity؛ المقارنة العابرة للجلسات تكون على حقول المفتاح ومصدر الصورة والسياق الموثق.

## 4. مصفوفة الرصد حسب المراحل

| المرحلة | Probe / الحدث المطلوب | البيانات الإلزامية | المخرج المراد إثباته |
|---|---|---|---|
| 1. مصدر الصورة | image-consumer-created / source-selected | consumer ID، موضع الاستخدام، asset/file، نوع Provider، خصائص Image، اسم المستهلك | ربط كل صورة بمصدرها ومستهلكها. المرحلة 1 منجزة ساكنًا؛ يسجل هذا الحد لربط بقية الرصد |
| 2. ImageConfiguration | image-configuration-snapshot | Bundle identity، DPR، Locale، TextDirection، Size بما فيها null صراحة، Platform، MediaQuery، Theme | هل تغير حقل بين اللقطات وقبل/بعد العودة؟ |
| 3. Image Key | provider-key-resolved | Provider type/identity/equality، key type/fields/fingerprint/equality/hash، AssetBundle identity واسم asset وscale أو File path fingerprint وscale | هل المفتاح النهائي ثابت أم تغير؟ وما الحقل المتغير؟ |
| 4. Resolve / Stream | image-resolve-start/end، stream-created، completer-bound | Resolve ID، provider/key IDs، stream ID، وقت الإنشاء، وقت obtainKey، وقت setCompleter، stream.key قبل/بعد الربط | عدد عمليات Resolve، وهل Stream جديد أم إعادة ربط؟ |
| 5. ImageCache | cache-snapshot، cache-operation | pending/keepAlive/live/tracked/untracked، containsKey منفصلًا، currentSize/currentSizeBytes/maximumSize/maximumSizeBytes، pendingImageCount/liveImageCount | حالة Cache الفعلية قبل وبعد الحدث |
| 6. Hit/Miss | cache-put-if-absent-result | المفتاح، الفرع الدقيق pending/keepAlive/live/miss، Completer المعاد أو المنشأ، loader started/failed، cache policy | هل أعيد استخدام Completer أم بدأ loader؟ لا يستنتج فك ترميز جديد من miss وحده |
| 7. Stream/Completer | listener-added/removed، set-image، report-error، completer-dispose | Stream/Completer IDs، عدد المستمعين قبل/بعد، current frame/error، callback فوري أم جديد، آخر مستمع، keepAlive handles، onDisposed | هل بقي Completer مشتركًا؟ وهل انتهت دورة المستمعين؟ |
| 8. تحميل البيانات | image-load-start/end/error | Provider/key/request IDs، AssetBundle أو File source، loadImage/loadBuffer، وقت البداية والنهاية، حجم البيانات إن توفر طبيعيًا، خطأ التحميل | هل بدأ التحميل واكتمل أو فشل؟ تفاصيل القراءة/ImmutableBuffer الداخلية تُحال للدائرة الثالثة |
| 9. طلب فك الترميز وتسليم الإطار | decode-request/codec-future-result/frame-request/frame-handoff | Completer ID، decode request ID، توقيت طلب decode ونتيجته، frameCount/first-frame handoff، error context، ربط frame بالـStream | حدود الانتقال بين طلب decode وتسليم الإطار؛ التفاصيل الداخلية Decoder/Codec/ui.Image مسؤولية الدائرة الثالثة |
| 10. ImageInfo إلى Widget | image-listener-frame، image-state-update، raw-image-build | listener ID، ImageInfo ID، synchronousCall، frameNumber، setState، ImageInfo الحالي، RawImage build | هل استلمت حالة Widget الإطار وبنته؟ دون ادعاء Paint |
| 11. الإطار السابق والجديد | source-stream-update، image-info-replaced/dispose-scheduled | old/new stream key، gaplessPlayback، old/new ImageInfo IDs، وقت المسح والاستبدال والتحرير المؤجل | هل أزيل الإطار السابق؟ ومتى وصل الجديد؟ |
| 12. المستمعون والملكية | image-info-create/clone/dispose، keepalive-create/dispose، last-listener، resource-release | owner ID، ref ID، clone lineage، listener count، handles count، disposal reason/time، cache handle منفصل عن widget handle | إثبات توازن الملكية وعدم التحرير المزدوج أو المبكر |
| 13. إعادة البناء والعودة | widget-mount/build/deactivate/activate/dispose، dependency-change، widget-update، app-lifecycle، route-state | State/Element ID، Widget key/type، callback reason، Provider/Key/Stream/Completer قبل/بعد، route ID/isCurrent، AppLifecycleState، Theme/MediaQuery/TickerMode | هل تغيرت الشجرة أو الاعتماديات أو المفتاح فعلًا؟ وهل يرتبط التغير بـA/B/C؟ |
| 14. إغلاق دورة الحياة | image-state-dispose، listener-detach، completer-onDisposed، codec-dispose، image-ref-release، cache-clear/evict | كل IDs والمالكون والعدادات قبل/بعد، توقيت التحرير الفعلي، handles المتبقية، cache maps | هل انتهت كل ملكية الصورة أم بقي مستهلك/Cache handle؟ |

## 5. محاور مشتركة عبر المراحل

### 5.1 الأخطاء
- تسجيل أخطاء Provider وload وCompleter وcodec-future/frame-request وتسليم ImageInfo كلٌ في موضعه.
- تسجيل سياق خطأ قابل للربط، وعدم تحويل أخطاء النظام غير المرتبطة إلى تفسير للمشكلة.
- غياب error event لا يعد دليل نجاح إذا لم يكن الحد مراقبًا.

### 5.2 التوقيت والتزامن
- استخدام monotonic clock موحد داخل العملية.
- تسجيل بدء/انتهاء العمليات غير المتزامنة، لا وقت الحدث النهائي فقط.
- ربط الطلبات المتوازية بـrequest IDs وعدم افتراض ترتيب سببي من wall clock.
- التقاط عدد المستمعين والـhandles قبل الحدث وبعده.

### 5.3 تعدد المستهلكين
- شعار الرأس والعلامة المائية مستهلكان منفصلان.
- Home asset وقراءة اللون الإضافية من rootBundle مساران منفصلان.
- إذا اشترك Streamان في Completer واحد، تسجل هويتهما وعلاقتهما صراحةً.
- لا ينسب التخلص من مستهلك واحد إلى التخلص من الصورة المشتركة.

### 5.4 تعدد الإطارات
- تمييز الصورة الثابتة من المتحركة.
- تسجيل frame index ومدة الإطار عند انطباقها.
- فصل أول إطار عن الإطارات اللاحقة وعن إيقاف/استئناف إنتاج الإطارات.

## 6. مصفوفة جلسات الاختبار

كل صف جلسة منفصلة ذات run_id وsession_id مستقلين. تكرر الاختبارات مع الاحتفاظ بكل دورة وعدم دمجها.

| المجموعة | التحضير والفعل الميداني | الحدث الذي يثبت السيناريو | الصور/المستهلكون | ما يجب مقارنته |
|---|---|---|---|---|
| CONTROL-1 | تشغيل بارد وفتح Home دون إخراج التطبيق للخلفية | cold-start ثم home-visible | Home light/dark حسب السمة | خط أساس Configuration/Key/Cache/Stream/first frame |
| A-1 | Home ظاهر، إخراج التطبيق يدويًا إلى خلفية Android ثم العودة | lifecycle background ثم resumed مع cycle marker | Home artwork | هويات الصورة وحالة Cache قبل/بعد، زمن أول إطار |
| A-2 | تكرار A عدة مرات في الجلسة نفسها مع cycle_index مختلف | كل دورة لها background/resume pair | Home artwork | تكرار حالة المفتاح/Cache/Stream وزمن الانتظار |
| B-1 | فتح زر رفع PDF ثم منتقي Android ثم إلغاء الاختيار والعودة | picker-open + picker-cancel صريح + app-resumed | Home artwork | المقارنة مع A دون تحليل PDF lifecycle |
| B-2 | تكرار فتح المنتقي وإلغائه | زوج أحداث صريح لكل دورة | Home artwork | إعادة بناء Home، key/stream/completer/cache، زمن أول إطار |
| C-cold | دخول بارد إلى قالب الامتحان | cold-start ثم template-first-visible | شعار الرأس والعلامة المائية كلٌ منفصل | baseline للقالب |
| C-after-A | بعد دورة A، الدخول لأول مرة إلى مسار القالب | A-cycle ID ثم template-first-visible | شعار الرأس والعلامة المائية | أول ظهور للقالب بعد العودة اليدوية |
| C-repeat | إعادة ظهور القالب بعد دورات أخرى | route transitions موثقة | كل مستهلك للقالب | تغير Provider/Key/Stream وحالة الملكية |

**قيود الاختبار:**
- لا تستخدم حركة الصفحات الطبيعية كسبب للمشكلة؛ يمكن تسجيلها كسياق route فقط.
- لا تدمج C-cold مع C-after-A.
- لا يسمى اختبار B موثقًا ما لم يظهر حدث picker-cancel صريح.
- لا تكفي دورة واحدة لإثبات التكرار أو النفي.
- تسجل عوامل مثل Theme وحالة الذاكرة إذا كانت متاحة دون تغيير شروط الاختبار، ولا تغير عوامل متعددة دفعة واحدة.

## 7. مصفوفة المستهلكين المستهدفة

| consumer ID منطقي | الموضع | المصدر | ملاحظات الرصد |
|---|---|---|---|
| HOME-ARTWORK | خلفية Home | AssetImage light/dark | رصد فرع التخطيط Column/SingleChildScrollView وقيود المساحة |
| TEMPLATE-HEADER-LOGO | شعار رأس القالب | AssetImage الافتراضي أو FileImage المخصص | مستقل عن العلامة المائية |
| TEMPLATE-WATERMARK-LOGO | علامة القالب المائية | المصدر نفسه المحتمل، لكن Image Widget مستقل | لا تدمج State/Listener مع الرأس |
| EDITOR-WATERMARK | علامة مائية داخل المحرر | FileImage عند تحقق الشروط | مستهلك مستقل؛ لا يخلط بقالب الامتحان |
| EDITOR-DOCUMENT-IMAGE | عنصر صورة داخل المستند | FileImage | يراقب عند دخوله سيناريو مستهدف |
| EDITOR-PDF-BACKGROUND | خلفية PDF | FileImage | لا يفتح هذا التحقيق دورة PDF المؤجلة |
| HOME-EDGE-COLOR-DECODE | استخراج لون أسفل Home | rootBundle.load + instantiateImageCodec | مسار مستقل عن Image.asset؛ رصد تحرير image/codec في كل مساراته |

لا يلزم تفعيل كل consumer في كل سيناريو؛ يسجل عدم انطباقه بدل إنشاء أحداث وهمية.

## 8. حدود المسؤولية بين الدوائر

| المجال | ما يسجله APK الموحد هنا | ما لا يحسمه هنا |
|---|---|---|
| ImageProvider/Configuration/Key/Resolve/Cache/Stream/Completer | الهوية والتوقيت والنتيجة والحالة | — |
| تحميل bytes | استدعاء الحد ونتيجته وزمنه وحجمه إن توفر | تفاصيل قراءة الأصل/ImmutableBuffer الداخلية |
| Decoder/Codec | طلب decode ونتيجته الزمنية وحد تسليم الإطار إلى Stream | تحليل Decoder وCodec وinstantiateImageCodec وإنتاج ui.Image داخليًا؛ يحال للدائرة الثالثة |
| ImageInfo/ImageState/RawImage | تسليم الإطار وحفظه وبناء RawImage | Paint/Raster/التقديم للشاشة |
| Paint/Raster/presentation | لا يستخدم لإغلاق الدائرة الأولى | دوائر الرسم والعرض المختصة |

## 9. متطلبات تصميم السجل والتخزين

- سجل نصي منظم (JSON Lines أو صيغة قابلة للتحليل) مع schema_version.
- كل حدث في سطر مستقل؛ لا تطبع صورًا أو buffers أو بيانات ثنائية في Logcat.
- لا تسجل بيانات المستخدم أو مسارات خاصة كاملة إن لم تكن لازمة؛ استخدم معرفات وبصمات.
- يجب أن تكون الأحداث قصيرة وغير حاجبة، وألا تنفذ عمليات قراءة/فك ترميز إضافية من أجل الرصد.
- لا يغير Probe سلوك Cache أو يضيف precache أو يحافظ على listener إضافي؛ يجب ألا يصبح الرصد سببًا في إبقاء الصورة حية أو تغيير توقيت التخلص.
- لا يضيف الرصد عمليات build/rebuild أو تحميل جديدة، ولا يغير Theme أو قيود Layout.
- يختبر أثر الرصد على الأداء/التوقيت؛ أي probe يغير النتيجة يراجع أو يعطل.
- كل تصدير يحمل manifest يذكر APK build ID، commit التطبيق، Flutter version/commit، schema version، run/session/scenario، وتوقيت بدء/انتهاء الاختبار.
- لا تخلط سجلات APK التشخيصي مع سجلات APK الإنتاجي أو تشغيلات تاريخية غير متطابقة.

## 10. شروط قبول الحزمة قبل بناء APK

1. كل صف من مراحل 2–14 له Probe محدد بالاسم والحقول ومكانه المقترح.
2. كل Probe له consumer/request IDs تضمن ربطه من Configuration حتى dispose.
3. يمكن تمييز Provider equality عن Key equality، وStream identity عن Completer identity.
4. يمكن تحديد Cache hit branch الحقيقي والـloader invocation، لا تخمينهما من snapshots.
5. يمكن التمييز بين listener detach وWidget dispose وCompleter onDisposed وCodec dispose وui.Image ref release.
6. أحداث A/B/C مثبتة صراحةً، وB يتطلب picker-cancel.
7. لا توجد probes تغير cache أو listeners أو timing semantics أو تضيف قراءة بيانات.
8. حدود الدائرة الثالثة والرسم/العرض محفوظة.
9. سجل الاختبار قابل للتحليل الآلي ولا يفقد ترتيب الأحداث أو PID/session/run.
10. تراجع المصفوفة مقابل Flutter 3.50.3 ومصادر NOON قبل التنفيذ، وتسجل أي نقطة لا يمكن رصدها دون تعديل Flutter framework.

## 11. خطة التنفيذ بعد الموافقة فقط

**الخطوة 1 — تصميم مواضع الرصد:** تعيين كل Probe إلى ملف التطبيق أو نقطة Flutter المناسبة، وتحديد ما يحتاج fork/patch لـFlutter 3.50.3 وما يمكن رصده من التطبيق دون تغيير سلوك المكتبة.

**الخطوة 2 — مراجعة أثر الرصد:** التحقق من عدم إضافة مستمعين أو Handles أو precache أو عمليات load تؤثر في عمر الصورة أو Cache.

**الخطوة 3 — تنفيذ موحد:** تجميع probes الموافق عليها في فرع تشخيصي منفصل وبناء APK واحد، دون تعديل main أو المرجع المحمي.

**الخطوة 4 — التحقق قبل الميدان:** CI، تحقق إصدار Flutter، schema validation، وحجم السجل وعدم فقد أحداث.

**الخطوة 5 — جلسات الهاتف:** CONTROL ثم A ثم B ثم C وفق الجدول، مع تصدير منفصل لكل جلسة وتكرار الدورات.

**الخطوة 6 — تحليل الأدلة:** ربط كل حدث عبر IDs والتوقيتات، تحديث مراحل 2–14، ثم تقرير هل ثبت السبب أو استبعدت بعض الفرضيات ضمن نطاق محدد.

لا يبدأ أي من هذه الخطوات التنفيذية دون موافقة مستقلة صريحة.

## 12. القرار الحالي

- المصفوفة تجمع متطلبات الجولات 36–48 في حزمة رصد موحدة.
- عدد APK المقترح: واحد.
- لا يوجد تنفيذ أو بناء حالي.
- المرحلة 1 مغلقة ضمن الجرد الساكن فقط.
- المراحل 2–14 غير محسومة تشغيليًا.
- الدائرة الأولى لا تزال مفتوحة.
- لا انتقال إلى دائرة أخرى قبل تنفيذ الرصد الموحد وتحليل نتائجه وإغلاق الفجوات.

---

## 13. تدقيق مواضع Probes على الملفات الفعلية — 18 ديسمبر 2026

**نوع المراجعة:** قراءة فقط لملفات الفرع ومصدر Flutter 3.50.3. أرقام الأسطر أدناه تخص النسخ التي أعيد جلبها في هذه المراجعة؛ يجب إعادة التحقق منها قبل أي patch.

### 13.1 مواضع NOON الفعلية

| الملف / الموضع | ما ثبت في المصدر | Probe مناسب لاحقًا | مستوى الرصد |
|---|---|---|---|
| `lib/app/exam_editor_app.dart:39–97` | `HomeNavigationShell` يبقي `NoonHomePage` في Stack، ويفتح `ExamHomePage(autoStartUpload: true)` عبر Navigator عند رفع PDF | route-push/route-return markers، route ID، lifecycle observer مركزي في جذر التطبيق التشخيصي | التطبيق |
| `lib/features/home/noon_home_page.dart:86–104` | يحدد Theme واختيار أصل Home ثم يقرأ Future اللون عبر `_readArtworkBottomColor` | Home build ID، Theme/asset selection، constraints/layout branch، consumer ID | التطبيق |
| `lib/features/home/noon_home_page.dart:174–239` | فرع LayoutBuilder الأول، وصورة `Image.asset` في موضع 232 | branch ID وقيود Layout وImage consumer ID | التطبيق + Flutter |
| `lib/features/home/noon_home_page.dart:347–361` وما يليها | فرع SingleChildScrollView البديل، وصورة ثانية في المصدر عند 357 | branch ID وتسجيل تبدل الفرع؛ لا يعني وجود موضعي المصدر وجود مستهلكين متزامنين | التطبيق + Flutter |
| `lib/features/home/noon_home_page.dart:19–57` | مسار منفصل: rootBundle.load ثم instantiateImageCodec/getNextFrame/toByteData، وتحرير image/codec في النجاح أو pixelData=null | edge-color request ID، start/end/error، image/codec dispose، تمييزه عن ImageProvider الخاص بعرض Home | التطبيق؛ codec boundary فقط |
| `lib/features/exams/exam_home_page.dart:29–50` | autoStartUpload يستدعي _uploadFile بعد أول إطار ثم يغلق المسار بعد العودة | upload-route session marker وربط بدء/نهاية رحلة الرفع | التطبيق |
| `lib/features/exams/exam_home_page.dart:466–476` | _uploadFile يفتح ExamEditorPage بوضع startWithPdfImport ثم يعيد تحميل القائمة | ربط route upload بطلب منتقي Android؛ لا يثبت الإلغاء بنفسه | التطبيق |
| `lib/features/editor/exam_editor_page.dart:96–103` | بدء استيراد PDF بعد أول إطار عند startWithPdfImport | import-start marker | التطبيق |
| `lib/features/editor/exam_editor_page.dart:503–510` | FilePicker.platform.pickFiles؛ النتيجة null تعني إلغاء الاختيار، بينما نتيجة غير null مع path null حالة مختلفة | picker-open، picker-result-cancel عند picked==null، picker-result-no-path منفصل، picker-result-selected | التطبيق |
| `lib/widgets/exam_paper_template.dart:53–65` | مستهلك العلامة المائية ينشئ _buildLogoImage عند تفعيلها | consumer ID خاص بالعلامة المائية وحالة التفعيل/الإعدادات | التطبيق + Flutter |
| `lib/widgets/exam_paper_template.dart:119–148` | مستهلك شعار الرأس منفصل؛ _buildLogoImage يختار FileImage أو AssetImage | consumer ID للرأس، provider source، path fingerprint، showDefaultLogo | التطبيق + Flutter |
| `lib/features/editor/exam_editor_page.dart:727–730, 1615–1623, 1655–1658` | صور PDF background والعلامة المائية الخارجية وعناصر الصور لها مواضع مستقلة | رصد ثانوي عند انطباق السيناريو؛ لا تخلطها مع شعار ExamPaperTemplate أو Home | التطبيق + Flutter |

**ملاحظة B الحاسمة:** حدث الإلغاء الصحيح يصدر من نتيجة `FilePicker.platform.pickFiles` عند `picked == null` في `exam_editor_page.dart:510`. لا يكفي تسجيل resumed أو route pop أو اسم ملف سجل. وإذا كانت النتيجة غير null لكن مسار الملف null، تسجل كحالة مختلفة لا كإلغاء مؤكد.

### 13.2 مواضع Flutter 3.50.3 التي تحتاج رصدًا داخليًا

المصدر المرجعي هو مستودع `flutter/flutter` عند tag `3.50.3`. بصمات الملفات التي أعيد جلبها:

| ملف Flutter | Blob SHA | نقاط الرصد |
|---|---|---|
| `packages/flutter/lib/src/widgets/image.dart` | `1d6e40dd79e8c4cffaa824a9e5160a2e6daf62a7` | _ImageState: dispose 1174–1181؛ didChangeDependencies 1185–1197؛ didUpdateWidget 1201–1210؛ _resolveImage 1235–1248؛ listener 1251–1278؛ _handleImageFrame 1281–1292؛ _replaceImage 1304–1313؛ _updateSourceStream 1318–1342؛ listen/stop 1345–1393 |
| `packages/flutter/lib/src/painting/image_provider.dart` | `ca893bc53355e043b12a28ef26b0cbf73ac758dd` | resolve/createStream 377–385؛ obtainKey 493–502؛ resolveStreamForKey وCache call 530–569؛ AssetBundle loadBuffer 758–793؛ FileImage loadBuffer/obtainKey قرب 1643–1650 |
| `packages/flutter/lib/src/painting/image_cache.dart` | `7d55670d8d283a3971f869863f4a468ea69442bc` | putIfAbsent وفروع pending/keepAlive/live/loader 320–443؛ statusForKey/containsKey 447–456؛ clear 185 وما حوله؛ clearLiveImages 481–486؛ Cache handle release 597–611 |
| `packages/flutter/lib/src/painting/image_stream.dart` | `0d23830448b7b3212d7c834e4ab7906e0ac608db` | ImageStream.setCompleter 357–366؛ add/remove listener 390–406؛ ImageInfo disposal/clone قرب 120–140؛ CompleterHandle create/dispose 461–482؛ Completer currentImage/listeners 490–710؛ setImage 748–756؛ MultiFrame frame handoff 1159–1162؛ Codec dispose 1182–1191 |

### 13.3 تصنيف إمكانية الرصد

| مجال الإثبات | من التطبيق فقط؟ | موضع الرصد الموصى به | الحكم |
|---|---|---|---|
| وسم A/B/C وcycle/session | نعم، مع إضافة diagnostic lifecycle/route markers | جذر التطبيق + route callback + picker result | ممكن دون لمس Flutter internals |
| Theme/Asset/Size/constraints وفرع Home | نعم | NoonHomePage وLayoutBuilder | ممكن؛ يجب تسجيل Size null صراحة عند إنشاء ImageConfiguration إذا أمكن من framework |
| هوية المستهلك وWidget parent build/dispose | جزئيًا | NOON consumers، مع هوية داخلية في _ImageState | Parent lifecycle ممكن؛ هوية Image State الدقيقة تتطلب Flutter |
| ImageConfiguration وProvider Key الفعلي ومساواته | ليس كاملًا | image.dart + image_provider.dart | يتطلب رصد framework لضمان key/config الفعليين |
| Stream وCompleter IDs وربطهما | لا بصورة موثوقة دون إضافة listener خارجي | image_provider.dart + image_stream.dart | يتطلب framework؛ لا تضف listener تشخيصيًا خارجيًا لأنه قد يغير عمر المورد |
| Cache hit branch الدقيق | لا | image_cache.dart:320–443 | يتطلب framework؛ snapshots وحدها لا تكشف الفرع الذي أعاد Completer |
| bytes-load boundary والنتيجة | جزئيًا بحسب Provider | image_provider.dart، ومع AssetBundle إن لزم | رصد بداية/نهاية load في framework؛ تحليل القراءة وImmutableBuffer التفصيلي للدائرة الثالثة |
| codec future/frame handoff | جزئيًا | image_stream.dart عند MultiFrame completer | تسجيل الحدود الزمنية فقط؛ تفاصيل Decoder/Codec/instantiateImageCodec وإنتاج ui.Image للدائرة الثالثة |
| ImageInfo إلى _ImageState/RawImage | لا | widgets/image.dart:1281–1313 | يتطلب framework لأن _ImageState وImageInfo الحالية خاصة داخليًا |
| listeners/keepAlive/currentImage/onDisposed | لا | image_stream.dart:461–710 وimage_cache.dart:597–611 | يتطلب framework؛ لا تخلق handles أو listeners إضافية |
| ui.Image/ImageInfo/Codec disposal | لا بصورة كاملة | image_stream.dart + widgets/image.dart | يتطلب framework؛ يجب فصل ImageInfo.dispose عن تحرير currentImage وعن Codec.dispose |
| Home edge-color decode | نعم | noon_home_page.dart:19–57 | ممكن على مستوى التطبيق؛ لا يخلط مع ImageProvider display path |

### 13.4 فروق دقيقة يجب تصحيحها في تنفيذ Probe

1. `ImageCache.putIfAbsent` يعيد نتائج منفصلة لـpending وkeepAlive وlive، لكن مسار live يمر عبر `_touch` ويظهر في Timeline الحالي باسم `keepAlive`. لذلك يجب أن يسجل Probe التشخيصي الفرع الداخلي الحقيقي (`pending` أو `cache-map` أو `live-map` أو `loader`) بدل الاعتماد على اسم Timeline وحده.
2. `ImageStream.key` يتصل بهوية Completer عند اكتمال الربط؛ لذلك يجب تسجيل stream object ID وcompleter object ID منفصلين، لا تسمية كليهما stream key.
3. `ImageState.dispose` وlistener removal لا يثبتان `ImageStreamCompleter.onDisposed`. كما أن `ImageInfo.dispose` و`_currentImage.dispose` و`Codec.dispose` حدود تحرير مختلفة ويجب أن تبقى أحداثًا منفصلة.
4. إضافة listener أو keepAlive handle تشخيصي من كود التطبيق قد تغير عمر Completer وتؤثر في النتيجة؛ يمنع ذلك. الرصد يكون داخل مواضع Flutter القائمة دون إنشاء مالك إضافي.
5. قراءة cache status من التطبيق بعد Resolve لا تكفي لإثبات الفرع الذي نفذ داخل putIfAbsent؛ يجب تسجيل الفرع عند نقطة القرار نفسها.
6. وجود خطأBuilder في Image Widgets المستهدفة يعني أن بعض أخطاء الصور قد لا تظهر كاستثناء غير معالج؛ يجب ربط error callback الذي ينشئه _ImageState بالـconsumer والـstream.

### 13.5 المخاطر والأسئلة المفتوحة قبل التنفيذ

- **تثبيت Flutter في CI:** سجل الأساس حدد Flutter 3.50.3، لكن إعداد workflow يستخدم قناة stable لا رقمًا مثبتًا في ملفه وفق المراجعة السابقة. يلزم قبل البناء التأكد من أن CI يبني باستخدام نسخة SDK المعدلة نفسها، لا أحدث stable.
- **توزيع الرصد:** أقل مسار يفي بالأدلة هو patch محدود في Dart framework files المذكورة، مع markers تطبيقية لـA/B/C وpicker cancellation. لا دليل حاليًا أن تعديل Engine أو بناء Engine مطلوب؛ لكن هذا لا يحسم إلا بعد تجربة compile-only/CI مصرح بها.
- **معرفات الكائنات:** يلزم تصميم معرفات runtime ضعيفة المرجع/محدودة العمر، وتجنب الاعتماد على hashCode وحده أو الاحتفاظ القوي بالكائنات بغرض التشخيص.
- **حجم السجل:** Cache وlistener/frame events قد تكون كثيرة؛ يلزم sampling مضبوط أو حصر الأحداث بالمستهلكين المستهدفين، دون إسقاط أحداث lifecycle/dispose الأساسية.
- **إثبات عدم تأثير الرصد:** لا يمكن اعتباره مضمونًا بالتصميم وحده؛ يجب مراجعة patch والتأكد أنه لا يضيف listeners/handles/loads ولا يغير ترتيب callbacks، ثم مقارنة أثره في جلسة ضبط.
- **تطابق المصدر:** بصمات ملفات Flutter أعلاه تخص tag 3.50.3. يجب مطابقتها مع Flutter SDK الذي ستستخدمه CI فعليًا قبل تطبيق أي patch.

## 14. قرار التوزيع بعد تدقيق المواضع

1. **طبقة التطبيق:** وسم السيناريو والدورات، lifecycle، route/picker markers، Theme/layout branch، consumer labels، ومسار edge-color المستقل.
2. **طبقة Flutter framework:** Provider/Configuration/Key/Resolve، Cache branch، Stream/Completer/listener/handle، ImageState/ImageInfo، resource disposal، وframe handoff boundary.
3. **طبقة الدائرة الثالثة:** تفاصيل bytes source/ImmutableBuffer وDecoder/Codec/instantiateImageCodec وإنتاج ui.Image داخليًا؛ لا توسع هذه الدائرة الأولى صلاحياتها إلى هذه التفاصيل.
4. **طبقة الرسم والعرض:** Paint/Raster/presentation تبقى خارج إغلاق الدائرة الأولى.

**الخلاصة الفنية:** APK واحد ما زال ممكنًا من حيث التصميم، لكنه سيكون APK مبنيًا على Flutter 3.50.3 معدلًا مع تغييرات تشخيصية محدودة، إضافة إلى علامات NOON. لا يمكن اعتماد ذلك نهائيًا قبل فحص آلية تثبيت SDK في CI ومراجعة أثر كل Probe. ولا يعني هذا الإذن بالتعديل أو البناء.

## 15. حالة المراجعة

- أعيد جلب ملفات NOON الأربعة: `noon_home_page.dart`, `exam_paper_template.dart`, `exam_editor_page.dart`, `exam_editor_app.dart`، وتطابقت بصماتها مع بصمات الجرد المسجلة.
- أعيد جلب `exam_home_page.dart` لتحديد نقطة بدء رفع PDF وعودة المسار.
- أعيد جلب ملفات Flutter الأربعة من tag 3.50.3 وتحديد نقاط الرصد أعلاه.
- لم يعدل أي ملف مصدر أو Flutter SDK أو workflow.
- لم تضف Instrumentation، ولم يشغل التطبيق/ADB، ولم ينفذ build أو APK.
- لا تزال المراحل 2–14 غير محسومة تشغيليًا، والدائرة الأولى مفتوحة.

---

## 16. تدقيق GitHub Actions وFlutter SDK — قراءة سجل الأساس

**مرجع التشغيل:** GitHub Actions run `49394369436`، job `verify`، job ID `152026853566`.

ما يثبته سجل الوظيفة:
- استخدم workflow خطوة `subosito/flutter-action@v2`.
- مدخلات الخطوة الظاهرة تضمنت `channel: stable` و`git-source: https://github.com/flutter/flutter.git`، ولم يظهر مدخل `flutter-version` صريح.
- النسخة التي تم إعدادها فعليًا في هذا التشغيل كانت `stable-3.50.3-x64`، ومسارها `/opt/hostedtoolcache/flutter/stable-3.50.3-x64`.
- استخدم Cache key يتضمن `stable-3.50.3-x64` وبصمة SDK، ثم نفذ `flutter create`, `flutter pub get`, `flutter analyze`, `flutter test`, و`flutter build apk --release`.
- هذا سجل تشغيل سابق مكتمل؛ لا يعني أن أي بناء جديد نُفذ في جولة التدقيق الحالية.

**الاستنتاج الدقيق:** تشغيل الأساس استخدم Flutter 3.50.3 فعليًا، لكن تعريف الخطوة الظاهر يعتمد قناة stable بدل تثبيت رقم الإصدار صراحةً. لذلك لا نضمن أن إعادة تشغيل workflow مستقبلًا ستحصل على 3.50.3 نفسها إذا تغيرت stable.

**أثر ذلك على APK التشخيصي الموحد:**
1. يجب أن يكون مصدر SDK المعدل محددًا بمصدر وCommit/Tag ثابتين، لا بقناة stable المتحركة.
2. يجب أن يثبت CI بصمة Flutter SDK المعدل قبل analyze/test/build، وأن يطابقها مع مصدر patch الذي راجعناه.
3. يلزم تحديد طريقة إدخال SDK المعدل إلى CI: fork مثبت إلى Commit معلوم، أو checkout SDK محدد ثم تطبيق patch ثابت؛ لم تُختبر أي طريقة بعد.
4. لا يكفي تعديل `flutter-version` إلى `3.50.3` وحده؛ فهذا يثبت النسخة الأصلية ولا يحمل patch الرصد.
5. لا توجد أدلة حالية تستلزم تعديل Flutter Engine؛ نقاط الرصد التي حددناها تقع في Dart framework. لكن طريقة توفير SDK المعدل واختباره في CI ما تزال بحاجة إلى تصميم واعتماد.

**الحالة:** إمكانية APK واحد باقية تصميميًا، لكن مسار CI الحالي لا يضمن نسخة Framework معدلة. لا تعديل workflow أو SDK، ولا build جديد في هذه المراجعة.
