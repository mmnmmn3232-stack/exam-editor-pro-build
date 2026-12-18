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
