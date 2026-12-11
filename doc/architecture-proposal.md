# Widgets Box — مقترح إعادة الهيكلة

التاريخ: 2026-12-11. الحالة: **اعتمد المالك الهيكل وبدء التنفيذ في 2026-12-11؛ تفاصيل التنفيذ والتحقق في PROJECT_CONTEXT.md وdoc/verification.md**.
الإرشادات المستخدمة: brainstorming، gait-engineering-audit، company-feature-work، ui-ux-craft.

## الهدف وحدود المراجعة

تحويل الباكدج إلى مكتبة واجهات قابلة للتوسعة، بعقود واضحة وحدود مسؤوليات واختبارات سلوك، مع انتقال محسوب للمشاريع الحالية.
المراجعة على `Pakeages/widgets_box`، commit `b63e6c5260062123573c254e2992e0988f91b327`، version `0.2.2`؛ النسخة المحلية تطابق HEAD البعيد عند الفحص.
الـ origin المحلي ما زال يحمل عنوان `abdelrahmanghanem/ui_widgets`. لا يُغيّر قبل التحقق من علاقة النقل والعنوان المعتمد.
هناك تعديلات سابقة في ملفات example المولدة وexample/pubspec.lock، لم تُمس.

المقترح مبني على قراءة الكود والإعدادات وعينة من الاختبارات والمستهلكين؛ لم تُشغّل اختبارات أو تحليل أو واجهة، وليس تدقيقًا كاملًا أو قياس أداء.

## الأدلة والأولويات

| ID | الحالة / الأولوية | الدليل والأثر | العلاج ومعيار القبول |
| --- | --- | --- | --- |
| WB-01 | ملاحظة تصميم / P3 | `pubspec.yaml` و`app_info/app_version_widget.dart`: اعتماد مباشر على Shorebird لمكون عرض الإصدار. كل مستهلك يرث الاعتماد حتى إن لم يستخدمه. | واجهة عرض مستقلة ومصدر بيانات قابل للحقن؛ تكامل Shorebird في باكدج اختيارية. تطبيق Flutter عادي يحل dependencies ويُبنى دون Shorebird. |
| WB-02 | فجوة عقد / P2 | `widgets/smart_screen.dart`: loading وempty فقط؛ لا error/retry، وRefreshIndicator يُضاف حتى دون callback. المستهلك يحتاج إدارة إضافية خارج المكون. | عقد حالات واضح مع الحفاظ على بيانات refresh؛ الاختبار يغطي error/retry والفراغ والتحميل والتحديث بلا بيانات مزيفة قابلة للتفاعل. |
| WB-03 | ملاحظة تصميم / P3 | `text_field/main_text_field.dart` (854 سطرًا) يجمع خيارات Flutter ومصانع الأنواع وتجميع العرض؛ `WBButton` يرث `ElevatedButtonWidget` ثم ينشئه داخل build. | تركيب مكونات داخلية محددة بدل تضاعف المسؤوليات؛ تكافؤ factories والخصائص وclipboard/focus قبل وبعد. الحجم وحده ليس سبب التقسيم. |
| WB-04 | فجوة اختبارات / P2 | `test/validators_test.dart` يحتوي `isA<String?>()` على دالة ناتجها أصلًا `String?`؛ لا يميز قبول الإدخال من رفضه. | أمثلة صحيحة وخاطئة وحدودية بنتائج محددة، واختبارات تفشل عند قلب قاعدة التحقق. |
| WB-05 | ملاحظة تصميم / P3 | validators وdates وfields تعتمد على `smart_localize` مباشرة؛ validators تفرض سياسة كلمة مرور وقاعدة required ترفض صفرًا. | فصل اكتشاف الخطأ عن صياغة الرسالة؛ سياسات معلنة قابلة للتركيب. لا تتغير القواعد الحالية بصمت؛ required وnonZero عقدان مختلفان في API الجديد. |
| WB-06 | تعارض مستهلك ملاحظ / P3 | `context_extension.dart` يصدر امتدادات Navigator؛ عدة ملفات Kease تستورد `hide PushNamed`. | امتدادات عامة بأسماء محددة، وإبعاد navigation عن المدخل الأساسي؛ عينة المستهلك تترجم بلا hide أو imports داخل src. |

## البدائل

1. **تنظيم داخلي فقط:** أقل تكلفة انتقال؛ يبقي الاقتران بالـ plugins والسياسات داخل الباكدج.
2. **إصدار رئيسي بعقود جديدة — الاتجاه الحالي:** core منظم، فصل التكاملات الضرورية، دون طبقة توافق قديمة؛ ترحيل المستهلكين عمل مستقل.
3. **إعادة كتابة كاملة وباكدج لكل مكون:** أكبر تغيير للمستهلكين وتكلفة صيانة أعلى؛ لا توجد أدلة حاليًا تبرر هذا التفتيت.

## الهيكل المستهدف المقترح

```text
packages/
  widgets_box/
    lib/
      widgets_box.dart           # public API محددة
      src/
        foundation/              # tokens، theme، localization contracts
        components/
          buttons/
          inputs/                # base field + composed variants
          content/               # cards، rows، badges
          feedback/              # toast، progress، empty، error
          media/
          overlays/              # sheets، dialogs
        states/                  # screen/section states + refresh contract
        validation/              # قواعد صافية، error codes، message mapping
        formatting/              # date/number contracts
    test/                        # نفس مجموعات المسؤوليات
    example/                     # كتالوج تفاعلي للمكونات والحالات
  widgets_box_app_tools/         # environment، restart، app metadata UI
  widgets_box_shorebird/         # adapter اختيارية لرقم patch فقط
```

أسماء الباكدجات وتقسيم app_tools مقترحان؛ يثبتان بعد جرد استخدام المستهلكين. لا ننقل كل plugin لمكتبة منفصلة آليًا؛ نراجع الصور والهاتف والأنيميشن وفق الاستخدام وكلفة الاعتماد الفعلية.

## تطبيق SOLID عمليًا

- **SRP:** الـ widget تعرض؛ مصدر الإصدار يجلب البيانات؛ validator يقرر الخطأ؛ localization تصيغ الرسالة.
- **OCP:** builders وvariants وvalidation composition عند نقاط التغيير الحقيقية، بدل أعلام جديدة لكل مشروع.
- **LSP:** التركيبات البديلة تحافظ على enabled/loading/focus/semantics ونتائج callbacks؛ اختبارات عقود للمكونات المشتركة.
- **ISP:** عقود صغيرة مثل مصدر بيانات الإصدار ورسائل التحقق؛ لا واجهة خدمة تجمع كل وظائف المكتبة.
- **DIP:** العرض يعتمد على بيانات أو callbacks قابلة للحقن؛ adapter يربطها بالـ plugin. لا نفرض Provider أو get_it على المستهلك.
- Flutter Theme أساس العرض، فوقه إعدادات المكتبة ثم override محلي موثق؛ نراجع اتساق الأسبقية في كل مكون.
- لا نضيف repositories/use cases/domain layers لمكونات عرض لا تحتاجها.

## مراحل التنفيذ المقترحة بعد اعتماد الاتجاه

| المرحلة | النطاق | التسليم ومعيار القبول |
| --- | --- | --- |
| 1 — تثبيت العقد الحالي | exports، aliases، imports في المستهلكين، pubspec، tests | قائمة API ومصفوفة توافق، baseline تحليل/اختبارات موثق، اختبارات عقد للمسارات الحساسة؛ جرد النسخ المحلية المعدلة دون استبدالها. |
| 2 — foundation | config، localization، validation، formatting | عقد أسبقية واحد؛ قواعد التحقق منفصلة عن رسائلها؛ مراجعة timezone/DST والأرقام دون تغيير سياسات المشاريع بصمت. |
| 3 — المكونات | main_button، text_field، widgets، toast/functions | تركيب مشترك للأزرار والحقول؛ variants واضحة؛ مصدر واحد للـ sheets/toasts؛ تكافؤ السلوك القديم واختبارات regression. |
| 4 — حالات المحتوى | smart_screen، empty/loading/refresh | API جديد لحالات content/loading/empty/error؛ retry، تحديث مع بيانات سابقة، أقسام مستقلة؛ لا ربط بطبقة الشبكة أو state manager. |
| 5 — فصل التكاملات | app_info، environment، restart، dependencies | adapter Shorebird اختيارية، إدارة async/cache/failure قابلة للاختبار؛ fixture لمستهلك بلا Shorebird وfixture للمستهلك ذي التكامل. |
| 6 — الكتالوج وضمان الجودة | example، tests، CI، README، migration guide | كتالوج عربي/إنجليزي فاتح/داكن وحالات تفاعل؛ CI للتنسيق والتحليل والاختبارات وفحص النشر الجاف؛ ترحيل تجريبي لمشروع يختاره المالك. |

ترتيب التنفيذ التفصيلي يثبت بعد الاعتماد؛ إصلاح أي خلل سلوكي مثبت يسبق التنظيف الاختياري. لا نغيّر مشاريع المستهلكين ضمن هذه الموافقة تلقائيًا.

## التوافق والإطلاق

- قرار المالك 2026-12-11: كسر التوافق مسموح؛ الأولوية لهيكل نظيف وقابل للتطوير. المقترح إصدار 1.0 مباشرة دون إصدار توافق وسيط.
- لا legacy barrel أو aliases قديمة في التصميم الجديد؛ نوثق تحويل MainButton وSmartScreen وباقي API إلى البدائل الجديدة.
- فصل dependencies يحتاج ترحيلًا صريحًا؛ لا يكفي تغيير exports لإزالة اعتماد transitive، ولا نبقي facade يسحب كل plugins ثم نصف core بالخفة.
- كل API محذوف أو متغير له before/after ودليل migration. نبحث أيضًا عن مستهلكي imports داخل src.
- تجربة المستهلك تستخدم ref محدد؛ الرجوع يكون للـ ref السابق، دون فرض تحديث على التطبيقات الأخرى.
- لا نشر pub.dev، push، إصدار متجر، OTA، أو نشر تطبيق ضمن مرحلة النقاش الحالية.

## التحقق المطلوب عند التنفيذ

- `dart format --output=none --set-exit-if-changed .`، `flutter analyze`، اختبارات السلوك المتأثرة في كل مرحلة؛ suite كاملة عند التسليم النهائي.
- استكمال clipboard/autofill، التركيز ولوحة المفاتيح، منع الضغط المكرر، إزالة overlays وtimers، وفشل plugin/async بعد dispose.
- فحص عربي/إنجليزي وRTL/LTR، light/dark، عرض ضيق وتكبير الخط؛ screenshots فعلية وحالات keyboard/error/loading، focus وsemantics وقياسات contrast/targets.
- اختبارات قبول واعتمادات ومباني فعلية للمنصات المعلنة؛ تحديد حد Flutter المدعوم من APIs الفعلية بدل قيمة >=1.17.0 الحالية غير المتسقة مع SDK حديث.
- لا نستخدم نسبة coverage وحدها لإثبات الجودة، ولا ندعي تحسن أداء دون مقارنة قابلة لإعادة القياس.

## قرار المالك وحدود الموافقة

2026-12-11: وافق المالك على كسر التوافق وطلب عرض الهيكل ومسؤوليات الأجزاء قبل التنفيذ. لاحقًا في اليوم نفسه اعتمد المالك الهيكل التفصيلي وطلب التنفيذ مع الاختبارات ودون نشر.

## تفصيل الهيكل الجديد — مقترح للنقاش

```text
widgets_box/                         # repository / workspace
  packages/
    widgets_box/                     # UI library
      lib/
        widgets_box.dart             # stable curated public exports
        src/
          foundation/
            theme/
              wb_theme.dart
              wb_tokens.dart
              wb_button_theme.dart
              wb_input_theme.dart
            localization/
              wb_localizations.dart
              wb_localizations_delegate.dart
              l10n/                  # package-owned ar/en resources
          components/
            buttons/
              wb_button.dart
              wb_icon_button.dart
              wb_button_variant.dart
              internal/
            inputs/
              wb_text_field.dart
              wb_password_field.dart
              wb_field_label.dart
              internal/
            content/
              wb_card.dart
              wb_list_tile.dart
              wb_detail_row.dart
              wb_section_header.dart
              wb_badge.dart
            feedback/
              wb_progress.dart
              wb_empty_state.dart
              wb_error_state.dart
            media/
              wb_avatar.dart
              wb_image.dart
            overlays/
              wb_dialog.dart
              wb_sheet.dart
              toast/
                wb_toast.dart
                internal/
          states/
            wb_view_state.dart
            wb_state_view.dart
            wb_refresh_options.dart
          validation/
            wb_validation_issue.dart
            wb_validators.dart
            wb_validation_messages.dart
          formatting/
            wb_date_formatter.dart
            wb_number_formatter.dart
      test/                          # mirrors responsibilities
      example/                       # real component gallery
    widgets_box_app_tools/
      lib/
        widgets_box_app_tools.dart
        src/
          environment/
            wb_environment.dart
            wb_environment_controller.dart
            wb_environment_switcher.dart
          app_info/
            wb_app_info.dart
            wb_app_info_source.dart
            package_info_source.dart
            wb_app_version.dart
          restart/
            wb_app_restarter.dart
      test/
    widgets_box_shorebird/
      lib/
        widgets_box_shorebird.dart
        src/
          shorebird_patch_source.dart
          wb_patch_caption.dart
      test/
  integration_test/                  # harness/fixtures for package combinations
  doc/
    architecture-proposal.md
    migration.md
  .github/workflows/
    quality.yml
```

الأسماء الجديدة مقترحة وليست APIs منفذة. شجرة theme تعرض العائلات الحالية الأكثر حاجة؛ نضيف theme لكل عائلة عند وجود خصائص مشتركة فعلية، لا ملفًا فارغًا لكل مكون. كل باكدج تحتفظ بـ pubspec الخاص بها.

### foundation

يمتلك الألوان الدلالية والمسافات والأحجام وحالات المكونات ورسائل المكتبة. يستخدم Flutter Theme كأساس. ترتيب الحسم: override المكون، theme العائلة، tokens المكتبة، ثم قيم Flutter الافتراضية. تختلف دلالات compact/regular وأنماط العرض عند الحاجة دون فرض خط أو لون شركة أو أحجام موحدة للموبايل والويب.

الترجمة داخل المكتبة لرسائلها فقط، مع delegate وoverride للرسائل؛ لا تفرض smart_localize على التطبيق، ولا تمتلك نصوص شاشاته. لا global locale أو BuildContext مخزن.

### components

واجهة مستقلة لكل مسؤولية، مع internal خاص بالعائلة فقط. الأزرار variants محدودة وواضحة، والأيقونات تُمرر كـ Widget. الحقل الأساسي يملك إدخال النص وعقد controller/focus، وحقل كلمة المرور يضيف إظهار/إخفاء بالتركيب. لا نجعل كل أشكال الإدخال subclass من حقل ضخم.

الـ media تعرض child/image provider أو callback مناسب. core لا يمتلك disk cache أو HTTP client؛ يستطيع المستهلك تمرير تنفيذ cached_network_image. لا نضيف image adapter package إلا عند وجود منطق مشترك يستحقها. الهاتف المتخصص وLottie لا يفرضان dependencies على core؛ يلزم قرار احتفاظ/إخراج موثق بعد جرد استخدامهما، دون إسقاط الوظيفة بصمت.

الـ overlays تملك دورة حياة العرض والإغلاق وإزالة overlays/timers. لا تنفذ navigation التجاري أو حفظ بيانات أو شبكة. Widgets التفاعل تستند إلى primitives Flutter المناسبة وتحافظ على focus وsemantics.

### states

`WBViewState<T>` عقد عرض غير قابل للتعديل يمثل initial/loading/empty/error/data. نوع refresh مستقل يحتفظ بآخر بيانات صالحة؛ فشل تحديث بيانات موجودة لا يحول الصفحة تلقائيًا إلى خطأ كامل. `WBStateView<T>` يحول الحالة إلى العرض، مع builders للتخصيص وretry/refresh callbacks؛ لا يجلب البيانات ولا يملك repository. يستخدم للشاشة أو القسم، والـ parent يحدد scroll ownership؛ لا RefreshIndicator تلقائيًا دون callback أو scroll contract مناسب. skeleton صريح من بيانات عرض آمنة أو builder مخصص، والتفاعل أثناءه معطل.

### validation / formatting

قواعد تحقق قابلة للتركيب تُرجع issue معرفًا، وليس نصًا مترجمًا؛ mapper يحول issue إلى رسالة وFlutter validator callback. required تقيس وجود القيمة، nonZero قاعدة أخرى، وسياسة password يختارها المستهلك. الـ server يظل المصدر المعتمد لقواعد العمل.

التنسيق يستقبل locale والتاريخ المرجعي وقاعدة timezone المعلنة بدل قراءة globals؛ فصل formatting عن parsing وفشل parsing الصريح. المكتبة لا تملك حساب حجز أو مبلغ فاتورة أو سعر صرف.

### app_tools / shorebird

app_tools يتولى بيئة التشغيل وبيانات الإصدار وإعادة تركيب الشجرة. environment controller scoped instance، والاستمرار في التخزين callbacks من التطبيق؛ لا يحفظ token أو ينفذ logout أو يغير network client من تلقاء نفسه. لا تبديل إنتاج افتراضيًا، ولا تسرب اختيار بيئة إلى جلسة أخرى.

app info source يملك الوصول إلى package_info ويقبل fake؛ app version widget تعرض النتيجة وحالات الفشل المحددة. لا static cache بين اختبارات أو تطبيقات دون lifecycle معلوم. Shorebird package وحدها تعتمد على shorebird_code_push، وتملك قراءة/عرض رقم patch فقط؛ لا check/update/download أو نشر OTA ضمن هذه المسؤولية.

### dependency boundaries

- core لا يعتمد على app_tools أو shorebird أو state management أو GoRouter أو branding خاص بشركة.
- app_tools يعتمد على core وpackage_info_plus؛ shorebird يعتمد على core وshorebird_code_push دون فرضه على app_tools.
- عائلات المكونات تعتمد على foundation؛ states تركب feedback والـ builders؛ validation لا تعتمد على widgets.
- لا imports عابرة إلى src من باكدج أخرى، ولا مجلد utils/functions مشترك لكل الأغراض.
- `widgets_box.dart` يصدر العقود والمكونات المعتمدة فقط؛ لا internals ولا exports لمكتبات طرف ثالث. يمكن إضافة entry points موضوعية إذا أثبت حجم API الحاجة، وليست شرطًا لعزل dependencies.

### public API and migration

الأسماء الجديدة WB موحدة. لا نضيف aliases للتوافق. نستبقي الوظائف الصحيحة المثبتة من التنفيذ الحالي، ونعيد تنظيمها بدل إعادة كتابتها بلا سبب. نوثق كل حذف/استبدال، ولا نرحّل مشاريع المستهلكين دون نطاق مصرح. لا نضيف DI containers أو طبقات domain/repository لمكتبة واجهات.
