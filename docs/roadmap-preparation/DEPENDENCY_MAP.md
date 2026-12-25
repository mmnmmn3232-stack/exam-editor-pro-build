# Dependency Map — NOON Roadmap Preparation (Stage G)

- **Status:** Owner-approved Stage G output; planning analysis only.
- **Repository / branch:** `mmnmmn3232-stack/exam-editor-pro-build` / `docs/roadmap-preparation-package`.
- **Controlling method:** `NOON_ROADMAP_PREPARATION.md` §G, blob `8d60c13f260fc53ca032660fd59e968f7aa42bbc`.
- **Work-package baseline:** `WORK_PACKAGE_REGISTER.md`, blob `6f3d854e96df096f909dbc4eb66855e49eff537e` (22 WPs); `MASTER_SCOPE_REGISTER.md`, blob `e02309f1b19db947a5b0fc465df03b4122423512` (63 covered records).
- **Architecture authority:** Approved V5, blob `cabce9176060b4799c65f2238844fc544d2251cb`.
- **Scope boundary:** This map identifies actual planning-level relationships. It does not allocate phases, set a final execution order, create additional WPs, or prove implementation.

## 1. Relationship classification rules

The five labels below are used exactly as required by §G:

- **اعتماد إلزامي:** The predecessor output is a necessary condition to start or correctly complete the dependent work. The reason must be specific; mere association is insufficient.
- **اعتماد جزئي/مفضل:** A bounded part benefits from or needs the predecessor output, but the whole dependent WP can proceed in parallel or begin with a provisional contract.
- **علاقة تنسيق:** Work needs coordination, shared decisions or compatible interfaces, but neither output is a prerequisite for the other.
- **علاقة تكامل:** Outputs must be compatible or jointly validated; neither WP must finish in full before the other starts.
- **اعتماد خارجي:** A decision, service, platform capability or resource outside the affected WP is needed. It blocks only the affected decision or slice, not unrelated work.

A WP may have several different relationships with another WP at different sub-work boundaries. The five F sub-work boundaries are used only where they change a real dependency: E1-min/full, E3 gate/full, E5 gate/full, LEG-L1/L2 and PDF import/output.

## 2. Dependency relationships

| المصدر (WP) → التابع (WP) | نوع العلاقة | مبرر التصنيف | أثرها على التوازي والترتيب |
|---|---|---|---|
| E1-WP-001 / E1-min → E1-WP-001 / E1-full | اعتماد إلزامي | الإنتاج الكامل يحتاج أساس الصفحة/المساحة الأدنى، لكنه يضيف تكاملًا وقبولًا إنتاجيًا لا يثبته الحد الأدنى وحده. | يمكن تطوير تفاصيل الإنتاج بالتوازي؛ قبول التكامل الكامل يتطلب إثبات الحد الأدنى. |
| E3-WP-001 / Feasibility Gate → E3-WP-001 / Full Engine | اعتماد إلزامي | قرار الجدوى والـPoC المحدود يحددان صلاحية الالتزام بنطاق المحرك الكامل. | نفّذ البوابة مبكرًا؛ لا تحجب المحركات أو الأنظمة الأخرى. |
| E5-WP-001 / Feasibility & Curriculum Gate → E5-WP-001 / Full Engine | اعتماد إلزامي | إثبات المنهج/المناهج وجدوى التمثيل والمُصيّر شرط لتثبيت تنفيذ النطاق الكامل. | تعمل بالتوازي مع E3 Gate؛ لا ترتيب بين البوابتين. |
| SYS-DC-WP-001 → SYS-PER-WP-001 | اعتماد جزئي/مفضل | Persistence يحتاج عقدًا يحدد ما الذي يعد حالة مستند مقبولة، لكنه يستطيع بناء التخزين والمعاملات والاستعادة بالتوازي. | ثبّت عقد القبول مبكرًا؛ لا تنتظر اكتمال Core قبل بناء التخزين. |
| SYS-DC-WP-001 → SYS-CH-WP-001 | علاقة تكامل | CH ينسق دورة الأمر والتاريخ، بينما Core وحده يملك قبول/رفض المستند. | تطوير متوازٍ مع اختبار دورة أمر مشتركة؛ لا تسلسل كامل. |
| SYS-PER-WP-001 → SYS-CH-WP-001 | علاقة تكامل | نشر History والنتائج الدائمة يجب أن يتوافق مع Commit والاستعادة، دون أن يملك CH آلية التخزين. | يثبت عقد Commit/History مبكرًا؛ يمكن تطوير المكونين بالتوازي. |
| E6-WP-001 → SYS-PER-WP-001 | علاقة تكامل | E6 يملك AssetId والبيانات الوصفية والمراجع ودورة الحياة؛ Persistence يملك آليات التخزين والنسخ والاستعادة. | لا تسلسل بينهما؛ تحقق من اتساق مراجع الأصول والبيانات عند التكامل. |
| E1-WP-001 → SYS-PF-WP-001 | علاقة تكامل | Page Flow يحتاج عقد هندسة الصفحة والإحداثيات، لكنه يملك قرارات التوزيع والترقيم. | يمكن تطوير منطق التوزيع بالتوازي؛ لا يلزم اكتمال E1-full. |
| E2-WP-001 → SYS-PF-WP-001 | اعتماد جزئي/مفضل | قياس النص وتشكيله مدخل ضروري لمسار توزيع النص، بينما يمكن بناء قواعد Page Flow العامة دون اكتمال E2. | ابدأ منطق Page Flow بالتوازي؛ اربط مسار النصوص بقياسات E2 عند توفر العقد. |
| E7-WP-001 → SYS-PF-WP-001 | اعتماد جزئي/مفضل | هوية السؤال وتقسيمه وترتيبه لازمة للحفاظ على وحدة السؤال أثناء التوزيع والامتداد. | يمكن بناء التوزيع العام بالتوازي؛ اختبارات امتداد السؤال تتطلب عقد E7. |
| E3-WP-001 → SYS-PF-WP-001 | علاقة تكامل | المحتوى الرياضي يحتاج معلومات قياس/تخطيط يملكها E3 عند إدخاله في تدفق الصفحات. | تكامل مشروط بالمحتوى الرياضي؛ لا يحجب Page Flow العام أو بوابة E3. |
| E4-WP-001 → SYS-PF-WP-001 | علاقة تكامل | القيود والأشكال الهندسية تؤثر في التخطيط، بينما Page Flow لا يملك الدلالات الهندسية. | تحقق مشترك للحالات الهندسية؛ لا تسلسل عام. |
| E5-WP-001 → SYS-PF-WP-001 | علاقة تكامل | الصيغ/المعادلات الكيميائية تحتاج مخرجات تخطيط من مالك E5 عند توزيعها. | تكامل مشروط بالمحتوى الكيميائي؛ لا يحجب Page Flow العام أو بوابة E5. |
| E6-WP-001 → SYS-PF-WP-001 | علاقة تكامل | بعض المحتوى الموزع يشير إلى أصول؛ E6 يملك الهوية والمراجع ولا يملك Page Flow دورة الأصل. | اتفقا مبكرًا على مرجع الأصل؛ لا تسلسل. |
| SYS-DC-WP-001 → SYS-PDF-WP-001 / Output | اعتماد إلزامي | الإخراج النهائي يجب أن يقرأ لقطة مستند مقبولة ومستقرة، لا مرشحًا مرفوضًا أو حالة غير محسومة. | يمكن بناء محرك PDF بالتوازي؛ قبول إخراج المستند يتطلب مصدر اللقطة المحدد. |
| SYS-PF-WP-001 → SYS-PDF-WP-001 / Output | علاقة تكامل | صفحات PDF النهائية يجب أن تطابق توزيع Page Flow. | تطوير متوازٍ؛ اختبار مشترك قبل قبول إخراج متعدد الصفحات. |
| E1-WP-001 → SYS-PDF-WP-001 / Output | علاقة تكامل | الإخراج يحافظ على هندسة الصفحة، ولا يعتمد على لقطة شاشة للمحرر. | يثبت عقد الهندسة مبكرًا؛ لا ينتظر E1-full. |
| E2-WP-001 → SYS-PDF-WP-001 / Output | علاقة تكامل | الإخراج يحتاج تشكيل النص واتجاهه وقياسه؛ PDF لا يملك دلالات النص. | اختبارات مشتركة للنص العربي/الإنجليزي والمختلط؛ لا يلزم اكتمال E2 كله. |
| E6-WP-001 → SYS-PDF-WP-001 / Import & Output | علاقة تكامل | الاستيراد ينشئ أصولًا ذات هوية؛ والإخراج يستهلك الأصول المشار إليها في اللقطة. | فصل Import عن Output؛ كلاهما يتكامل مع E6 دون أن يتوقف أحدهما على الآخر. |
| SYS-PDF-WP-001 / Import → E6-WP-001 | علاقة تنسيق | PDF يملك اختيار الملف والتحليل واستخراج الصفحات؛ E6 يملك دلالات الأصل الناتج. | تنسيق واجهة إنشاء الأصل مبكرًا؛ لا تجعل اكتمال E6 شرطًا لبدء تحليل PDF. |
| SYS-PDF-WP-001 / Import → SYS-PER-WP-001 | علاقة تكامل | تخزين الصور المستخرجة ومراجعها واستعادتها يتطلب توافق الاستيراد مع Persistence. | تطوير التحليل والتحويل بالتوازي؛ اختبار مسار الاستيراد الدائم عند التكامل. |
| SYS-PDF-WP-001 / Import → SYS-DC-WP-001 | علاقة تكامل | المستند الناتج عن الاستيراد لا يصبح canonical إلا بعد قبول Core. | لا تسلسل في بناء المحلّل؛ لا يقبل مسار الاستيراد المستندي قبل إثبات القبول. |
| E7-WP-001 → E7-WP-002 | اعتماد جزئي/مفضل | إدارة الامتحان وGrade Grid تحتاج هوية السؤال المنطقية لربط الدرجة بالسؤال حتى مع النقل أو إعادة الترتيب؛ لكن أجزاء إدارة الامتحان الأخرى يمكن أن تبدأ دون اكتمال كل E7-WP-001. | هوية السؤال شرط لشريحة ربط الدرجات؛ لا تحجب إعداد بيانات الامتحان أو أجزاء الإدارة الأخرى. |
| E7-WP-001 → E7-WP-003 | علاقة تكامل | الجدول جزء من سؤال/بنية سؤال، ويجب أن يحافظ على احتوائه وعلاقته الدلالية عند التحرير والمعاينة. | بناء محرر الجدول والنموذج بالتوازي؛ تحقق مشترك من احتواء الجدول داخل السؤال. |
| E2-WP-001 → E7-WP-001 | علاقة تكامل | السؤال يحتوي نصوصًا لكن E7 لا يملك تشكيل النص أو قياسه. | تطوير النموذجين بالتوازي؛ إثبات التحرير والقياس عند التكامل. |
| E6-WP-001 → E7-WP-001 | علاقة تكامل | السؤال قد يشير إلى أصول؛ E7 يملك السؤال وE6 يملك هوية الأصل. | لا تسلسل؛ تحقق من بقاء المراجع بعد تعديل السؤال واستعادته. |
| SYS-CH-WP-001 → TCH-WP-001 | علاقة تكامل | عمليات المعلم يجب أن تكون تغييرات دلالية قابلة للعكس؛ CH يملك دورة الأمر لا منطق الميزة. | تطوير واجهات الميزات بالتوازي؛ تحقق من Undo/Redo للعمليات المركبة. |
| E7-WP-001 → TCH-WP-001 | اعتماد جزئي/مفضل | نقل السؤال يتطلب هوية السؤال ووحدته الدلالية؛ ميزتا الصورة والنص لا تتوقفان على E7. | اربط ميزة النقل بـE7؛ لا تحجب بقية ميزات المعلم. |
| E2-WP-001 → TCH-WP-001 | اعتماد جزئي/مفضل | تكبير مقطع نصي يحتاج تحديد المقطع وتشكيله وقياسه. | شريحة النص تتبع عقد E2؛ بقية الميزات مستقلة. |
| E6-WP-001 → TCH-WP-001 | اعتماد جزئي/مفضل | تحرير صورة في سؤال يحتاج هوية الأصل ومراجعه. | شريحة الصورة تتبع E6؛ بقية الميزات مستقلة. |
| E1-WP-001 → TPL-WP-001 | علاقة تكامل | إعدادات الورقة والقالب المحمي تحتاج التوافق مع هندسة الصفحة. | تطوير القالب بالتوازي مع E1؛ اختبار حدود الهندسة عند التكامل. |
| SYS-PF-WP-001 → TPL-WP-001 | علاقة تكامل | تطبيق الإعدادات العامة على جميع الصفحات يجب أن يتوافق مع توزيع Page Flow. | لا تسلسل؛ اختبار متعدد الصفحات مشترك. |
| TPL-WP-001 → SYS-PDF-WP-001 / Output | علاقة تكامل | PDF يجب أن يعكس إعدادات الورقة المعتمدة ويحافظ على هندسة القالب. | يمكن بناء الإخراج بالتوازي؛ قبول الورقة النهائية يتطلب المقارنة. |
| UI-WP-001 → TPL-WP-001 | علاقة تنسيق | ثيم التطبيق وإعدادات الورقة مجالان منفصلان؛ يلزم تنسيق يمنع تداخل الملكية. | توازٍ كامل مع اختبار أن Light/Dark/System لا يغير الورقة أو PDF. |
| LEG-WP-001 / L1 → LEG-WP-001 / L2 | اعتماد جزئي/مفضل | L1 يعطي تفسيرًا للأثر والتكييف؛ لكنه ليس شرطًا لبدء سيناريوهات التكافؤ الوظيفي المتاحة. | يبدأ L1 وL2 بالتوازي؛ لا تجعل إغلاق L1 حاجزًا شاملًا لـL2. |
| SYS-PER-WP-001 → LEG-WP-001 / L2 | اعتماد جزئي/مفضل | تكافؤ الحفظ والاستعادة يتطلب دليل Persistence؛ بقية سيناريوهات التكافؤ يمكن أن تبدأ. | اختبارات الحفظ تتبع أدلة Persistence فقط. |
| SYS-PDF-WP-001 → LEG-WP-001 / L2 | اعتماد جزئي/مفضل | تكافؤ PDF والطباعة يتطلب مخرجات قابلة للمقارنة؛ بقية L2 لا تتوقف. | اختبارات PDF/الطباعة تسير عند توفر مخرجاتها. |
| LEG-WP-001 / L2 → GOV-WP-001 | اعتماد جزئي/مفضل | أدلة التكافؤ وقبول المعلم جزء من أدلة الخروج؛ يمكن تجميع بقية أدلة الحوكمة بالتوازي. | لا يبدأ قرار الإغلاق قبل اكتمال الأدلة المطلوبة؛ إعداد مصفوفة الأدلة لا ينتظر L2. |
| E3-WP-001 / Gate → GOV-WP-001 | اعتماد إلزامي | نتيجة جدوى E3 دليل مطلوب لتقييم تغطية نطاق Phase 2. | بقية الأدلة تتجمع بالتوازي؛ لا يُغلق تقييم E3 دون نتيجة البوابة. |
| E5-WP-001 / Gate → GOV-WP-001 | اعتماد إلزامي | نتيجة جدوى/منهج E5 دليل مطلوب لتقييم تغطية نطاق Phase 2. | مستقلة عن E3؛ لا تسلسل بين البوابتين. |
| GOV-WP-001 → GOV-WP-002 / Phase 3 entry | اعتماد إلزامي | دخول Phase 3 يتطلب إغلاق Phase 2 وموافقة المالك الصريحة. | يقيّد قرار الدخول فقط؛ لا يحجب تحضير ملف الجاهزية التجارية المستقل. |
| INF-REL-WP-001 → GOV-WP-002 / Paid launch | اعتماد جزئي/مفضل | جاهزية الإطلاق المدفوع تحتاج دليل إصدار/تحديث آمن، لكنها ليست شرط دخول Phase 3. | مسار تجاري منفصل عن بوابة دخول Phase 3. |
| INF-LIC-WP-001 → GOV-WP-002 / Paid launch | اعتماد جزئي/مفضل | الجاهزية التجارية تحتاج إثبات الاستحقاق والترخيص، لا مجرد فتح Phase 3. | يؤثر على قرار الإطلاق المدفوع فقط. |
| SYS-PER-WP-001 → INF-LIC-WP-001 | علاقة تكامل | بيانات الامتحان مستقلة عن حالة الترخيص؛ Persistence يملك دوام البيانات وLicense Center يملك الاستحقاق. | إثبات الفصل مبكرًا؛ لا يلزم اكتمال License Center كله. |
| INF-REL-WP-001 → First public APK release | اعتماد إلزامي | Work Package يحدد بوابة Remote Release & Update بوصفها شرطًا لازمًا قبل أول APK عام: سلامة السياسة والتوقيع والتحقق والتثبيت والاستعادة. | يجب اجتياز البوابة قبل أول APK عام؛ لا يفرض انتظار INF-LIC أو فتح Phase 3، ولا يحل محل GOV-WP-002. |
| Android platform / official installer handoff → INF-REL-WP-001 | اعتماد خارجي | التثبيت والترقية يمران عبر قدرات Android وموافقة المستخدم وآلية المثبت الرسمية. | يثبت السلوك على أجهزة مدعومة؛ لا يحجب تطوير خدمة السياسة المستقلة. |

## 3. Pending Decisions — bounded external dependencies

تبقى القرارات الستة Pending Decision. لا ينشأ عنها WP جديد ولا تُعامل كمتطلبات محسومة. يقتصر أثرها على الشريحة المتأثرة:

| القرار | الحزم المتأثرة فقط | نوع العلاقة | الأثر المحدود |
|---|---|---|---|
| MS-040 — كتالوج الصفوف ونطاقها | E7-WP-002 | اعتماد خارجي | يمنع تثبيت مصدر/نطاق كتالوج الصفوف النهائي فقط؛ لا يحجب بقية إدارة الامتحان. |
| MS-046 — تحرير حقول الترويسة | TPL-WP-001 | اعتماد خارجي | يمنع اعتماد نطاق تحرير الترويسة المرشح؛ لا يحجب إعدادات القالب العامة أو E1. |
| MS-068 — مدة Offline Grace | INF-LIC-WP-001 | اعتماد خارجي | يمنع تثبيت مدة السماح دون قرار؛ لا يحجب بقية أمان الترخيص. |
| MS-071 — تجميع الأعمدة الرقمية | E7-WP-003 | اعتماد خارجي | يمنع اعتماد معنى التجميع الحسابي؛ لا يحجب محرر الجدول أو معايناته. |
| MS-072 — الصفحة الرابعة وحد 21 سؤالًا | E7-WP-002؛ SYS-PF-WP-001 | اعتماد خارجي | يبقي سقف الصفحات/الأسئلة غير محسوم؛ لا يحجب Page Flow العام. |
| MS-073 — موضع إدخال الدرجات وتعارض القالب الفارغ | E7-WP-002؛ TPL-WP-001؛ SYS-PDF-WP-001 | اعتماد خارجي | يبقي قرار موضع الإدخال وقرار الحفاظ على القالب الفارغ مفتوحين كلًّا في نطاقه؛ لا يحمل UI-WP-001 أو بقية المحركات القرار. |

**النتيجة:** لا يوجد اعتماد خارجي من هذه القرارات الستة على E1 أو E2 أو E3 أو E4 أو E5 أو E6 أو UI-WP-001 أو INF-REL-WP-001 أو الأنظمة غير المذكورة. لا يجوز توسيع الحجب إلى تلك الحزم.

## 4. Boundary and interpretation notes

1. **Release gate versus Phase 3 gate:** INF-REL-WP-001 is a mandatory gate before the first public APK. GOV-WP-002 contains a separate Phase 3 entry decision and a separate paid-launch readiness decision. Passing one does not satisfy the other.
2. **PDF sub-boundaries:** Import/extraction and output/print/share are distinct validation paths inside SYS-PDF-WP-001. Neither is assumed to precede the other.
3. **No automatic sequencing:** Coordination and integration relationships require contracts and joint validation, not full predecessor completion.
4. **No phase assignment:** Relationship direction is not a Phase 2/3/4 allocation or a final execution schedule.
5. **No implementation claim:** This map is a planning artifact; it does not prove that any contract, test or runtime behavior is implemented or accepted.
