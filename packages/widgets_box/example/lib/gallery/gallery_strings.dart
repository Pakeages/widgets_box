class GalleryStrings {
  final bool arabic;
  const GalleryStrings(this.arabic);
  String pick(String en, String ar) => arabic ? ar : en;
  String get subtitle => pick(
    'A deliberate foundation for your next Flutter interface.',
    'أساس مرن ومتناسق لواجهات Flutter القادمة.',
  );
  String get preview =>
      pick('1.0 · Local development preview', '1.0 · معاينة تطوير محلية');
  String get light => pick('Light mode', 'الوضع الفاتح');
  String get dark => pick('Dark mode', 'الوضع الداكن');
  String get components => pick('Components', 'المكونات');
  String get states => pick('Content states', 'حالات المحتوى');
  String get tools => pick('Optional tools', 'أدوات اختيارية');
  String get configuration => pick('Configuration', 'الإعدادات');
  String get policyTitle =>
      pick('Arabic-letter policy', 'سياسة الحروف العربية');
  String get policyHint => pick(
    'Try typing or pasting Arabic, then switch the screen policy.',
    'جرّب كتابة الحروف العربية أو لصقها، ثم بدّل إعداد الشاشة.',
  );
  String get policyAppDefaults => pick(
    'Application: Arabic blocked · radius 12 · border width 1.5',
    'التطبيق: منع العربي · نصف القطر ١٢ · سُمك الإطار ١٫٥',
  );
  String get policyDefault => pick('Application defaults', 'إعداد التطبيق');
  String get policyAllowed => pick('Screen allows Arabic', 'شاشة تسمح بالعربي');
  String get policyDefaultHint => pick(
    'Email and phone inherit blocking. Password allows Arabic for this field only.',
    'البريد والجوال يرثان المنع. كلمة المرور تسمح بالعربي لهذا الحقل فقط.',
  );
  String get policyAllowedHint => pick(
    'Email and phone inherit allowance. Phone radius is 8; its border width still inherits. Password blocks Arabic locally.',
    'البريد والجوال يرثان السماح. نصف قطر الجوال ٨ وسُمك إطاره موروث. كلمة المرور تمنع العربي محليًا.',
  );
  String get policyPrecedence => pick(
    'Priority: direct field value, local field config, nearest screen scope, application, then blocking by default.',
    'الأولوية: قيمة الحقل المباشرة، ثم كونفيج الحقل، ثم أقرب نطاق للشاشة، ثم التطبيق، ثم المنع افتراضيًا.',
  );
  String get policyInheritance => pick(
    'Omitted values inherit. Switching changes future edits without rewriting existing text.',
    'القيم غير المحددة تُورث. التبديل يغيّر الإدخال اللاحق دون تعديل النص الموجود.',
  );
  String get configurationHint => pick(
    'Change one parent setting: nested sections inherit the radius, while the instance override stays at 4.',
    'غيّر إعداد الأب: ترث الأقسام نصف القطر، ويحتفظ تخصيص العنصر بقيمة ٤.',
  );
  String get changeRadius =>
      pick('Change parent radius', 'تغيير نصف القطر الموروث');
  String get packageDefaults => pick('Package defaults', 'إعدادات الباكيج');
  String get inheritedSection => pick('Inherited section', 'قسم يرث الإعدادات');
  String get instanceOverride => pick('Instance override', 'تخصيص عنصر واحد');
  String resolvedRadius(double value) =>
      pick('Button radius: ${value.toInt()}', 'نصف قطر الزر: ${value.toInt()}');
  String get actions => pick('Actions', 'الإجراءات');
  String get actionHint => pick(
    'One action contract. Clear variants and safe async behavior.',
    'عقد واحد للإجراءات، بأنواع واضحة وحماية من تكرار التنفيذ.',
  );
  String get save => pick('Save changes', 'حفظ التغييرات');
  String get secondary => pick('Secondary', 'إجراء ثانوي');
  String get disabled => pick('Unavailable', 'غير متاح');
  String get saved => pick('Changes saved', 'تم حفظ التغييرات');
  String get form => pick('A focused form', 'نموذج واضح');
  String get formHint => pick(
    'Native editing, visible focus and locale-aware messages.',
    'إدخال أصلي وتركيز واضح ورسائل بلغة المستخدم.',
  );
  String get email => pick('Email address', 'البريد الإلكتروني');
  String get password => pick('Password', 'كلمة المرور');
  String get phone => pick('Phone number', 'رقم الجوال');
  String get content => pick('Content & hierarchy', 'المحتوى والتسلسل البصري');
  String get ready => pick('Ready', 'جاهز');
  String get library => pick('Your component library', 'مكتبة مكوناتك');
  String get libraryHint => pick(
    'Shared behavior. Your typography and brand.',
    'سلوك مشترك، مع الحفاظ على خط مشروعك وهويته.',
  );
  String get details => pick('Open details', 'عرض التفاصيل');
  String get sheets => pick('Open sheet', 'فتح النافذة');
  String get sheetTitle => pick('A little more detail', 'تفاصيل إضافية');
  String get sheetBody => pick(
    'Sheets respect keyboard and safe-area insets. Content remains scrollable.',
    'تراعي النافذة لوحة المفاتيح والمساحة الآمنة، مع الحفاظ على إمكانية التمرير.',
  );
  String get stateHint => pick(
    'Loading, empty, error and retained content during refresh.',
    'تحميل وفراغ وخطأ، مع الاحتفاظ بالمحتوى أثناء التحديث.',
  );
  String get loading => pick('Loading', 'تحميل');
  String get empty => pick('Empty', 'فارغ');
  String get error => pick('Error', 'خطأ');
  String get data => pick('Content', 'المحتوى');
  String get refresh => pick('Refresh failed', 'فشل التحديث');
  String get errorMessage => pick(
    'Could not load content. Try again.',
    'تعذر تحميل المحتوى. أعد المحاولة.',
  );
  String get refreshMessage => pick(
    'Could not refresh. Your existing content is still available.',
    'تعذر التحديث. ما زال المحتوى السابق متاحًا.',
  );
  String get item => pick('A useful item', 'عنصر مفيد');
  String get itemHint => pick(
    'Data stays visible while a refresh is pending or fails.',
    'تظل البيانات ظاهرة أثناء التحديث أو عند فشله.',
  );
  String get toolsHint => pick(
    'Platform plugins live outside the UI core.',
    'تكاملات المنصات منفصلة عن مكتبة الواجهة الأساسية.',
  );
  String get environment => pick('Environment', 'بيئة التشغيل');
  String get environmentHint => pick(
    'A scoped controller. Persistence and session policy stay with the host.',
    'متحكم مستقل، والتطبيق مسؤول عن التخزين وسياسة الجلسة.',
  );
  String get production => pick('Production', 'الإنتاج');
  String get sandbox => pick('Sandbox', 'التجربة');
  String get metadata => pick('App metadata', 'بيانات التطبيق');
  String get metadataHint => pick(
    'Installed version from the package-info adapter. No Shorebird dependency.',
    'الإصدار المثبت من محول بيانات التطبيق، دون اعتماد على Shorebird.',
  );
  String get unavailable =>
      pick('Unavailable in this preview', 'غير متاح في هذه المعاينة');
}
