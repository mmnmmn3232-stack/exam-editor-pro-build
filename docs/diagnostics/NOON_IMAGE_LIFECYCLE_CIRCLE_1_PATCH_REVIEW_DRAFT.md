# مسودة Patch الرصد التشخيصي — مراجعة قبل التطبيق

**التاريخ:** 18 ديسمبر 2026  
**الفرع المستهدف:** `investigation/image-lifecycle-circle-1-from-1965`  
**Flutter:** 3.50.3 — `493b58a7f990b9f69491a0116208c713946ece77`  
**الحالة:** تصميم Patch للمراجعة فقط؛ لا يحتوي هذا المستند على تعديل مطبق في Flutter أو التطبيق.

## 1. القرار الهندسي المقترح

يعتمد Patch على **مُصدِر أحداث داخلي واحد** يضاف إلى الملف الرابع `packages/flutter/lib/src/painting/image_stream.dart`، ثم تستدعيه الملفات الثلاثة الأخرى. هذا يقلل تكرار منطق التسجيل ويمنع اختلاف صيغة الأحداث بين الطبقات. لا نضيف ملف Framework خامسًا ولا نغير Engine أو Android embedding.

المُصدِر المقترح:
- معطل افتراضيًا، ولا يعمل إلا عند تفعيل ثابت بناء صريح مثل `FLUTTER_IMAGE_LIFECYCLE_PROBE`.
- يستخدم `dart:developer.log` لإخراج أحداث قابلة للالتقاط في سجل Android حتى في Release diagnostic build؛ لا يعتمد على Timeline وحده لأن بعض Timeline events الحالية محمية بـ`!kReleaseMode`.
- يحتفظ بعداد معرفات محلي للعملية، مع `Expando` لربط المعرف بالكائن دون الاحتفاظ بمرجع قوي إليه. لا تُستخدم `identityHashCode` بوصفها هوية وحيدة.
- يستخدم ساعة monotonic واحدة مشتركة، ويضيف بيانات السياق التي يزودها التطبيق عبر Zone values اختيارية: `run_id`, `session_id`, `scenario`, `cycle_index`, `image_consumer_id`. غياب أي قيمة يسجل كـ`unknown` ولا يُستنتج.
- يكتب حقولًا ثابتة: `schema`, `event`, `mono_us`, `pid` إن توفر، `run/session/scenario`, `object IDs`, `parent/request ID`, `result/error`. لا يسجل مسارات الملفات الخام أو محتوى الصورة.
- لا يضيف Listener أو CompleterHandle أو keepAlive، ولا يخزن ImageInfo أو ui.Image أو Codec في سجل جانبي.

**قيد مهم قبل التطبيق:** يجب اعتماد آلية تمرير سياق التطبيق (Zone values) ومراجعة موضع تهيئتها في التطبيق على حدة. لا يُعدل التطبيق ضمن هذا الـPatch، ولا تُعتبر حقول السياق موثوقة في الاختبارات قبل إثبات ظهورها في السجل.

## 2. الملفات الأربعة ونقاط الإدراج

### A. `packages/flutter/lib/src/widgets/image.dart`

نقاط الرصد المقترحة داخل `_ImageState`:
1. `didChangeDependencies` و`didUpdateWidget`: تسجيل سبب إعادة التقييم، وهوية State، ومؤشر تغير Provider/Configuration دون طباعة كائنات كاملة.
2. `_resolveImage`: حدثا `image-resolve-start` و`image-resolve-end` مع State/Provider/Stream IDs.
3. `_updateSourceStream`: `source-stream-update` مع هوية القديم والجديد ونتيجة مقارنة المفاتيح.
4. `_listenToStream` و`_stopListeningToStream`: إضافة/إزالة Listener، مع تسجيل هوية Stream وListener وعدد المستمعين إذا كان متاحًا من دون تغيير السلوك.
5. `_handleImageFrame`: `image-listener-frame` مع ImageInfo ID و`synchronousCall` وframe number.
6. `_replaceImage`: تسجيل استبدال ImageInfo القديم بالجديد وسبب جدولة تحرير القديم.
7. `dispose`: `image-state-dispose` وفصل Listener؛ لا يُسجل كأنه تخلص من Completer أو Codec.

لا يسجل `RawImage` build بوصفه Paint أو Raster؛ يمكن تسجيل build boundary فقط إذا كان ذلك لازمًا لتمييز وصول الإطار عن تسليمه للـWidget.

### B. `packages/flutter/lib/src/painting/image_provider.dart`

نقاط الرصد:
1. `ImageProvider.resolve` / `createStream`: بداية Resolve وإنشاء Stream.
2. بعد `obtainKey`: نوع Provider وهوية المفتاح التشخيصية وبصمة آمنة لمكونات المفتاح؛ لا تسجل المسار الخام.
3. `resolveStreamForKey`: ربط Stream بالـCompleter ونتيجة قرار إعادة الاستخدام أو loader.
4. `loadImage` / `loadBuffer` عند نقاط الدخول المشتركة ذات الصلة: بدء/اكتمال/فشل تحميل البيانات، مع المدة والحجم إذا كان الحجم متاحًا طبيعيًا من العملية نفسها.

لا تُضاف قراءة bytes إضافية ولا استدعاءات `obtainKey` إضافية لأغراض التشخيص.

### C. `packages/flutter/lib/src/painting/image_cache.dart`

نقاط الرصد:
1. `putIfAbsent`: تسجيل الفرع الفعلي بشكل صريح: `pending`, `keepAlive`, `live`, أو `loader`; لا يكفي تسجيل hit/miss مبهم.
2. قبل/بعد تحديث الخرائط: أحجام pending/keepAlive/live ومقاييس الحجم الموجودة أصلًا.
3. `clear`, `clearLiveImages`, `evict`: تسجيل الاستدعاء والسبب المتاح وحالة الخرائط قبل/بعد.
4. تحرير Cache handle: تسجيل الإنشاء/التحرير والربط بهوية الصورة/Completer.

لا يغير Patch سياسة LRU أو حدود Cache أو ترتيب `_touch` أو شروط الإخلاء. ولا يُعامل Cache handle على أنه ملكية Widget.

### D. `packages/flutter/lib/src/painting/image_stream.dart`

هذا هو موضع مُصدِر الأحداث المشترك، إضافة إلى نقاط الرصد:
1. `ImageStream.setCompleter`: Stream ID وCompleter ID قبل/بعد الربط.
2. `addListener` / `removeListener`: Listener ID وعدد المستمعين، دون تركيب Listener تشخيصي إضافي.
3. `ImageInfo` الإنشاء/clone/dispose: ImageInfo ID وسلسلة النسخ وسبب التحرير إن توفر.
4. `ImageStreamCompleter`: أول/آخر مستمع، setImage، reportError، وonDisposed.
5. `MultiFrameImageStreamCompleter`: حدود Future<Codec>، طلب الإطار، تسليم الإطار، وفشل/توقف الطلب.
6. `Codec.dispose`: حدث مستقل عن Widget State وImageInfo وCompleter.

لا يُستنتج أن التخلص من Widget يعني التخلص من Completer أو Codec؛ لكل مورد حدثه المستقل.

## 3. مخطط الحدث الأدنى

| الحقل | النوع / السياسة |
|---|---|
| schema_version | ثابت مثل `1` |
| event_name | اسم حدث ثابت من قائمة معتمدة |
| monotonic_us | توقيت رتيب داخل العملية |
| pid | رقم العملية إن أمكن الحصول عليه دون اعتماد إضافي |
| run_id / session_id | من سياق التطبيق، أو unknown |
| scenario | CONTROL / A / B / C، أو unknown |
| cycle_index | رقم الدورة أو unknown |
| consumer_id | Home / template-header / template-watermark / editor-image / unknown |
| state_id / provider_id / key_id | معرفات تشخيصية لا تعتمد على hash منفرد |
| stream_id / completer_id / listener_id | معرفات منفصلة لكل كيان |
| image_info_id / codec_id | معرفات منفصلة لكل مورد |
| parent_id / request_id | ربط سببي بين بداية العملية ونهايتها |
| result / error_type | نتيجة أو نوع خطأ؛ دون نصوص حساسة أو stack كامل افتراضيًا |

يجب أن تحمل الأحداث معرفات الكيانات المتاحة فقط؛ لا تُملأ الحقول بمعرفات مستنتجة. ويجب أن يظل ترتيب الأحداث داخل العملية معتمدًا على monotonic clock لا wall clock.

## 4. مصفوفة تغطية المراحل

| المراحل | أحداث Patch الأساسية | ما يمكن إثباته |
|---|---|---|
| 2–3 | configuration/key fingerprints | التكوين والمفتاح الفعليان وتغيرهما |
| 4 | resolve/stream-created/completer-bound | سلسلة Resolve وهوية Stream وCompleter |
| 5–6 | cache-snapshot/cache-branch/evict/clear | حالة Cache والفرع الفعلي وقرار loader |
| 7 | listener add/remove/set-image/completer lifecycle | تدفق المستمعين وتسليم الإطار |
| 8 | load start/end/error | حدود تحميل البيانات ومدته |
| 9 | codec future/frame request/frame handoff | حدود طلب فك الترميز وتسليم الإطار فقط |
| 10 | ImageInfo callback/state update | وصول الإطار إلى ImageState |
| 11 | old/new stream and ImageInfo replacement | علاقة الإطار السابق بالجديد وتوقيت التحرير |
| 12 | ImageInfo/handle ownership events | سلسلة النسخ ومراجع الملكية والتحرير |
| 13 | State lifecycle/dependencies/source stream update | تغير State/Provider/Configuration عند العودة |
| 14 | State/Completer/Codec/resource disposal | أحداث التحرير المستقلة وتوازنها |

هذا Patch لا يثبت Paint أو Raster أو ظهور الصورة فعليًا على الشاشة. كما لا يدخل في تفاصيل AssetBundle الداخلية أو Decoder/Codec أو إنتاج `ui.Image`؛ تلك حدود الدائرة الثالثة.

## 5. ضوابط الأداء وصحة القياس

- كل استدعاء للرصد يبدأ بفحص سريع لراية التفعيل؛ عند الإيقاف لا ينشئ خرائط أو معرفات أو نصوص سجل.
- لا توجد عمليات I/O متزامنة مضافة إلى مسار الصورة؛ يجب أن يكون إخراج السجل محدودًا وألا يغير ترتيب callbacks.
- لا تستخدم `toString()` على Provider/Key/Widget أو مسارات الملفات.
- لا تستخدم `identityHashCode` وحدها، ولا تحفظ مراجع قوية للأشياء التي تتم مراقبتها.
- لا يضاف Listener تشخيصي ولا keepAlive handle ولا precache ولا decode إضافي.
- لا تتغير الاستثناءات أو قيم الإرجاع أو سياسة Cache أو شروط disposal.
- يجب أن ينجح الاختبار مع الراية مطفأة ويطابق السلوك الأصلي، ثم يقارن اختبار ضبط مع الرصد مفعّلًا قبل استخدام النتائج.
- يجب أن يكون فشل التسجيل غير مؤثر على تدفق الصور، وألا يبتلع أخطاء Flutter الأصلية.

## 6. مراجعة المخاطر والفجوات

1. **سياق التطبيق:** Zone values حل مقترح، لكنه يتطلب تهيئة لاحقة منفصلة في التطبيق. لا يجوز افتراض وجوده.
2. **معرفات الكائنات:** يجب التأكد أن Expando لا يغير عمر الكائنات ولا يحتفظ بها؛ لا بد من مراجعة تنفيذ helper على Dart/Flutter 3.50.3 قبل اعتماد الكود.
3. **عداد المستمعين:** لا يضاف getter تشخيصي قد يغير visibility أو API العام؛ يُسجل فقط حيث العدد متاح داخليًا.
4. **توقيت load/decode:** لا نضيف await أو Future listener إضافيًا يغير جدولة المهمة؛ نضع الأحداث عند callbacks/حدود Futures الموجودة أصلًا.
5. **Codec/ImageInfo:** مسارات الإلغاء والأخطاء والتخلص متعددة؛ يجب تغطية كل مسار خروج دون إدخال double-dispose أو تأخير release.
6. **حجم السجل:** يلزم حد أعلى ومعدل sampling/تجميع لقياسات Cache المتكررة، مع عدم إسقاط أحداث lifecycle الحرجة.
7. **Release visibility:** يجب إثبات أن `developer.log` يظهر في سجل Android للـRelease diagnostic APK قبل اعتماد الآلية.

## 7. بوابة المراجعة قبل كتابة Patch فعلي

لا يُكتب Patch قابل للتطبيق ولا يُعدل Flutter source/CI قبل إغلاق النقاط التالية:
- اعتماد مُصدِر الأحداث وواجهة سياق التطبيق.
- فحص استيرادات الملفات الأربعة وتعارض أسماء helper على Commit Flutter المثبت.
- التأكد من صلاحية Expando/المعرفات في مسارات null/error/dispose.
- تحديد أحداث كل فرع خروج بدقة، خصوصًا Future<Codec> وgetNextFrame.
- تحديد تنسيق سجل لا يسرب مسارات خاصة ولا يتسبب في تضخم logcat.
- إعداد اختبارات compile/analyze على نسخة SDK معزولة بعد موافقة مستقلة.

## 8. ما تم وما لم يتم

**تم في هذه الخطوة:** إعداد هذه المسودة المعمارية، وربطها بمصفوفة المراحل 2–14، وتحديد مواضع الإدراج المقترحة في ملفات Flutter الأربعة.

**لم يتم:** إنشاء ملف `.patch` قابل للتطبيق، أو تعديل أي ملف من ملفات Flutter الأربعة، أو تعديل التطبيق، أو تعديل Workflow/CI، أو checkout SDK معدل، أو تشغيل اختبارات، أو تشغيل التطبيق/ADB، أو بناء APK.

**الحالة:** مسودة للمراجعة؛ ليست Patch جاهزًا للتطبيق. القرار المطلوب لاحقًا هو اعتماد التصميم أو تعديل نقاطه قبل توليد Diff فعلي قابل للفحص.


## 9. حسم معماري بعد مراجعة مصدر Flutter الفعلي

تمت مراجعة ملفات Flutter الأربعة مباشرة عند Commit `493b58a7f990b9f69491a0116208c713946ece77`. والقرارات المقترحة أصبحت:

1. **موضع المساعد المشترك:** داخل `image_stream.dart` كواجهة داخلية غير مصدّرة من واجهات Flutter العامة، وتستدعيه الملفات الثلاثة الأخرى عبر imports داخلية. لا نضيف ملف Framework خامسًا.
2. **هوية الكائنات:** عداد محلي مع `Expando` حتى لا يحتفظ الرصد بمراجع قوية. القيم البدائية مثل String/num/bool لا تأخذ object ID؛ تسجل كنوع وبصمة hash فقط، ولا تعامل البصمة على أنها هوية فريدة.
3. **السياق:** Zone values اختيارية لمعرفات `run_id/session_id/scenario/cycle_index/consumer_id/pid`. لا يختلق Flutter قيمًا عند غيابها؛ تسجل null/unknown. تهيئة هذه القيم في التطبيق عمل مستقل لاحق.
4. **الإخراج:** سطر JSON قصير عبر `print` مع بادئة ثابتة `NOON_IMAGE_PROBE`، خلف راية compile-time معطلة افتراضيًا. لا يعتمد الرصد على Timeline في Release. لكن ظهور السجل في Release على Android يبقى شرط تحقق تجريبيًا، وليس حقيقة مفترضة.
5. **حدود الرصد:** نقاط تسليم Codec/frame تُسجل عند حدود Future الموجودة أصلًا فقط؛ لا نضيف Future listener أو await إضافيًا. لا نسجل مسارات ملفات أو `toString()` للمفاتيح أو Providers.

### نقاط تدقيق إضافية ظهرت من المصدر

- يجب تسجيل Cache branches الأربع بوضوح: pending وkeepAlive وlive وloader؛ لا يكفي hit/miss عام.
- Listener الخاص بالـImageCache نفسه مستمع إنتاجي موجود أصلًا، ويجب تمييزه عن Listener الخاص بـImage Widget؛ لا يضاف Listener تشخيصي.
- `ImageInfo.dispose` و`ImageStreamCompleter._maybeDispose` و`Codec.dispose` أحداث منفصلة، ولا يستدل بأحدها على الآخر.
- معرفات `ImageStream` و`Completer` و`ImageInfo` و`Codec` منفصلة. `ImageStream.key` قد يعكس هوية Completer بعد الربط؛ لذلك لا يخلط مع Stream ID.
- لا يسجل `key.toString()` أو المسار الخام. يسجل key type وhash كقرينة غير فريدة، مع object ID عندما يدعم الكائن ذلك.

### حالة Patch بعد هذه الجولة

جرى إعداد مسودة diff أولية ثم رفض اعتمادها لأنها لم تجتز التحقق الشكلي من صيغة unified diff؛ أزيل ملفها حتى لا يبقى أثر قابل للالتباس على أنه Patch صالح للتطبيق. لم يُطبق أي تعديل على Flutter source أو التطبيق أو CI.

**النتيجة:** حُسم التصميم المعماري المقترح، لكن لا يوجد حتى الآن ملف Patch صالح للتطبيق. الخطوة البرمجية التالية هي توليد Diff صحيح من ملفات المصدر المطابقة، ثم إجراء مراجعة شكلية/نصية عليه قبل أي اختبار compile. لا يُشغّل CI ولا يُبنى APK ضمن هذه الخطوة.


## 10. ملف Patch المرشح — الجولة 50

أُنشئ ملف unified diff مرشح يستهدف Flutter 3.50.3 المثبت على Commit `493b58a7f990b9f69491a0116208c713946ece77`:

`tool/flutter_patches/image_lifecycle_3.50.3.candidate.patch`

- يحتوي 17 hunk موزعة على الملفات الأربعة المحددة.
- جرى جلب المصدر الأصلي عند Commit المستهدف ومطابقة نص كل مقطع قديم في جميع hunks حرفيًا.
- جرى التحقق من عدم تداخل المقاطع ومن إزاحات الأسطر الجديدة بعد الإضافات السابقة.
- هذا تحقق بنيوي للمحتوى، وليس إثباتًا بأن `git apply` أو Dart analyzer أو Flutter compile قد نجح.
- لم يُطبق الملف على SDK ولم يتغير أي ملف مصدر في Flutter أو التطبيق.

**قرار المراجعة:** يبقى Patch مرشحًا للمراجعة فقط. قبل استخدامه تشغيليًا يجب إجراء اختبار تطبيق فعلي على نسخة SDK مؤقتة، ثم analyze/compile. لا يُبنى APK ولا تُجرى تجربة هاتف ضمن هذا التفويض.
