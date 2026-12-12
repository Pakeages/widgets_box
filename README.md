# Widgets Box

A Flutter component workspace with explicit view-state contracts and optional platform integrations. The 1.0 restructuring is development work; these package versions have not been published.

| Package | Responsibility | Optional native integrations |
| --- | --- | --- |
| [widgets_box](packages/widgets_box) | Theme, components, localization, validation, formatting, content states | None |
| [widgets_box_app_tools](packages/widgets_box_app_tools) | Scoped environment selection, app metadata, restart, cached/SVG images, Lottie, phone input | Package metadata, images, URL launching |
| [widgets_box_shorebird](packages/widgets_box_shorebird) | Read/display the installed patch number | Shorebird, independently optional |

The core does not depend on a state manager, router, DI container, company brand, `smart_localize`, or either optional package. Flutter Material/Cupertino use their maintained extracted packages. Tested toolchain: Flutter 3.50.1, Dart 3.14.0; the package minimums intentionally match the verified toolchain.

## Local development

```sh
flutter pub get
dart format --output=none --set-exit-if-changed packages integration_test
flutter analyze --no-pub
```

Run tests **from each owning package**, so Flutter bundles its dependency assets:

```sh
cd packages/widgets_box && flutter test --no-pub
cd ../widgets_box_app_tools && flutter test --no-pub
cd ../widgets_box_shorebird && flutter test --no-pub
cd ../widgets_box/example && flutter test --no-pub
```

From the workspace root, `python3 tool/verify_core_consumer.py` resolves and compiles an independent core-only app outside the workspace and rejects optional dependency leakage. Pass `--flutter /absolute/path/to/flutter` when multiple SDKs are installed.

Run the gallery from `packages/widgets_box/example` using your chosen device, or `flutter run -d web-server --web-port 7351` without automatically opening a browser. It includes Arabic/English and explicitly labelled light/dark modes, component interactions, content states and optional tools. URL query parameters `locale=ar&theme=dark&section=1&state=2&scale=1.6` permit reproducible previews; the scale override is a gallery inspection aid only.

## Native acceptance tests

From `packages/widgets_box/example`, use an available existing emulator/simulator ID from `flutter devices`:

```sh
WIDGETS_BOX_QA_OUTPUT=/tmp/widgets-box-native-results flutter drive \
  --driver=test_driver/native_driver.dart \
  --target=integration_test/native_acceptance_test.dart \
  -d DEVICE_ID --no-pub
```

The suite covers 22 native journeys per platform, including EN/AR and light/dark combinations. The driver saves actual app screenshots and plugin-result JSON. Network/cache tests use an app-local loopback server and temporary sandbox files; no remote service, purchase, store action or patch update is involved. The example uses the Flutter 3.50.1 Android template toolchain (Gradle 9.5.0, AGP 9.3.1, Kotlin 2.4.20, Java 17), and iOS 15+ with UIScene support. Native deployment settings belong to the example, not imposed by the core UI package.

## Core setup

```dart
MaterialApp(
  supportedLocales: WBLocalizations.supportedLocales,
  localizationsDelegates: WBLocalizations.delegates,
  theme: ThemeData(extensions: const [
    WBThemeData(buttons: WBButtonTheme(radius: 12)),
  ]),
  home: WBToastHost(child: MyScreen()),
);
```

Use `WBTheme(data: ..., child: ...)` to override a subtree; omitted fields inherit from its parent, including family fields and tokens. Resolution is local component override → component family → inherited package settings/explicit tokens → Flutter theme → built-in fallbacks. Spacing uses `WBTokens`; hosts retain their platform typography and brand. Nullable style properties fall back to Flutter's own component theme.

```dart
WBButton(label: 'Save', onPressed: save); // Future callbacks suppress duplicate activation.
WBEmailField(validator: WBValidationMessages(WBLocalizations.of(context))
    .validator(WBValidators.email));
WBStateView<List<Item>>(
  state: viewState,
  onRetry: retry,
  builder: (context, items) => MyList(items),
);
```

Strings above illustrate caller-owned copy; real apps supply their own localized strings. Library-owned EN/AR messages use a `WBLocalizationsDelegate(messageMapper: ...)` override with snake_case resource keys. The default supported locale list is EN/AR; absent/unsupported locales use English fallback without mutating any global locale.

## Complete configuration example

The following complete `main.dart` demonstrates application defaults, a partial screen override, and per-component overrides. It uses the current extracted `material_ui` entrypoint. Example application text is Arabic; connect those labels to your own localization resources in a production app.

أولوية الإعدادات من الأعلى إلى الأقل:

1. إعداد العنصر نفسه، بما فيه `config` / `configuration` والخصائص المباشرة.
2. إعداد عائلة المكوّن أو نوعه.
3. إعدادات الباكيج وtokens الموروثة من النطاق الأب.
4. ثيم Flutter، ثم القيم الافتراضية للمكوّن.

`WBTheme` يغيّر القيم المذكورة فقط داخل الشاشة أو الجزء المحاط به؛ بقية القيم تُورث من الأب. النطاقات المجاورة لا تتأثر.

```dart
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

void main() => runApp(const DemoApp());

class DemoApp extends StatelessWidget {
  const DemoApp({super.key});

  ThemeData _theme(Brightness brightness) => ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF2459C4),
      brightness: brightness,
    ),
    extensions: const [
      // 1) إعدادات التطبيق كله.
      WBThemeData(
        tokens: WBTokens(gap: 12),
        buttons: WBButtonTheme(
          height: 48,
          radius: 18,
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          style: ButtonStyle(visualDensity: VisualDensity.standard),
        ),
        inputs: WBInputTheme(
          allowArabicLetters: false,
          radius: 12,
          borderWidth: 1,
          filled: true,
          contentPadding: EdgeInsets.all(14),
        ),
        cards: WBCardTheme(radius: 16, padding: EdgeInsets.all(16)),
        toasts: WBToastTheme(duration: Duration(seconds: 4)),
        components: [
          WBStatusBadgeTheme(radius: 10, showBorder: true),
          WBSheetTheme(radius: 24),
        ],
      ),
    ],
  );

  @override
  Widget build(BuildContext context) => MaterialApp(
    locale: const Locale('ar'),
    supportedLocales: WBLocalizations.supportedLocales,
    localizationsDelegates: WBLocalizations.delegates,
    theme: _theme(Brightness.light),
    darkTheme: _theme(Brightness.dark),
    themeMode: ThemeMode.system,
    home: const WBToastHost(child: SettingsScreen()),
  );
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => const WBTheme(
    // 2) نغيّر جزءًا فقط لهذه الشاشة؛ الباقي يُورث من التطبيق.
    data: WBThemeData(
      buttons: WBButtonTheme(height: 56),
      inputs: WBInputTheme(borderWidth: 2),
      components: [WBStatusBadgeTheme(leadingDot: true)],
    ),
    child: _SettingsContent(),
  );
}

class _SettingsContent extends StatelessWidget {
  const _SettingsContent();

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('الإعدادات')),
    body: SingleChildScrollView(
      padding: WBTheme.of(context).tokens.cardPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const WBCard(child: Text('مثال على توريث الإعدادات')),
          const WBGap.md(),

          // يرث: height=56 من الشاشة، وradius=18 من التطبيق.
          WBButton(
            label: 'زر بإعدادات الشاشة',
            onPressed: () => WBToast.success(context, 'تم الضغط على الزر'),
          ),
          const WBGap.md(),

          // 3) تخصيص هذا العنصر فقط؛ بقية إعداداته تظل موروثة.
          WBButton(
            label: 'زر بتخصيص محلي',
            radius: 4,
            config: const WBButtonTheme(height: 60),
            onPressed: () => WBToast.success(context, 'تم الضغط على الزر المخصّص'),
          ),
          const WBGap.md(),

          // radius=12 وpadding=14 من التطبيق، وborderWidth=2 من الشاشة.
          const WBEmailField(title: 'البريد الإلكتروني'),
          const WBGap.md(),

          // نغيّر filled وحدها لهذا الحقل؛ بقية إعداداته تظل موروثة.
          const WBEmailField(
            title: 'حقل دون تعبئة',
            config: WBInputTheme(filled: false),
          ),
          const WBGap.md(),

          // radius=10 من التطبيق، والنقطة من الشاشة، وإلغاء الحد محليًا.
          const Align(
            alignment: AlignmentDirectional.centerStart,
            child: WBStatusBadge(label: 'نشط', showBorder: false),
          ),
        ],
      ),
    ),
  );
}
```

| العنصر | إعداد التطبيق | تخصيص الشاشة | النتيجة بعد التخصيص المحلي |
| --- | --- | --- | --- |
| الزر الأول | ارتفاع 48، نصف قطر 18 | ارتفاع 56 | ارتفاع أدنى 56، نصف قطر 18 |
| الزر الثاني | نفس إعدادات الأزرار | ارتفاع 56 | ارتفاع أدنى 60، نصف قطر 4؛ بقية القيم موروثة |
| حقل البريد | نصف قطر 12، حد 1، padding 14، تعبئة | حد 2 | نصف قطر 12، حد 2، padding 14، بتعبئة |
| الحقل الثاني | نفس إعدادات الحقول | حد 2 | نفس الإعدادات، دون تعبئة بسبب `filled: false` |
| شارة الحالة | نصف قطر 10، حد ظاهر | إضافة نقطة | نصف قطر 10، نقطة ظاهرة، دون حد بسبب `showBorder: false` |

- اكتب القيم التي تريد تغييرها فقط. `null` تعني التوريث، أما `false` و`0` و`EdgeInsets.zero` فهي قيم صريحة.
- ضع المحتوى في Widget تحت `WBTheme`، مثل `_SettingsContent`، حتى يرى الـ`context` إعدادات الشاشة عند فتح sheet أو إظهار toast.
- يمكن تغليف جزء من الشاشة بدل الشاشة كلها بنفس الطريقة. وتظل الإعدادات الأخرى والصفحات المجاورة كما هي.
- لدمج كائنات الإعدادات يدويًا استخدم `WBThemeData.merge`. أما `copyWith` في الجذر فيستبدل الحقول العليا التي تمررها.
- الـdialogs والـsheets تلتقط إعدادات نطاق الاستدعاء عند فتحها؛ افتحها مجددًا لالتقاط تغييرات لاحقة. الـtoast يحل إعداداته لكل استدعاء.

See [configuration reference](doc/configuration.md) for all component families, optional adapter themes, native-style merging and scope behavior. The interactive **Configuration / الإعدادات** gallery tab shows live parent changes while an instance override remains unchanged.

## Arabic-letter input policy

`WBEmailField`, `WBPhoneField`, `WBPasswordField` and `WBConfirmPasswordField` reject committed user edits containing Arabic-script letters or combining marks by default. Typing and clipboard paste follow the same rule. A mixed paste is rejected as a whole rather than silently changing an email address or password by deleting part of it. Digits (including Arabic-Indic digits), punctuation, spaces and other scripts are not prohibited by this particular rule; the host still owns email/phone/password validation.

Normal `WBTextField` inputs, including names/addresses and country-dialog searches, continue accepting Arabic. Existing caller controllers and initial values are not rewritten on mount. IME composition is preserved while active and checked on commit. Supplied formatters remain installed, with the Arabic-letter guard applied last.

`WBInputTheme.allowArabicLetters` controls these four fields application-wide. Set it in `ThemeData.extensions`, override it with a screen's `WBTheme`, or override one field. `null`/omitted means inherit; explicit `false` means block and explicit `true` means allow. The final fallback remains `false`. Direct field property > local `config` (`inputConfig` for phone) > nearest inherited `inputs` setting > default.

```dart
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:widgets_box_app_tools/widgets_box_app_tools.dart';

void main() => runApp(const ExampleApp());

class ExampleApp extends StatelessWidget {
  const ExampleApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    locale: const Locale('ar'),
    supportedLocales: WBLocalizations.supportedLocales,
    localizationsDelegates: WBLocalizations.delegates,
    theme: ThemeData(
      extensions: const [
        WBThemeData(
          inputs: WBInputTheme(
            allowArabicLetters: false, // منع للتطبيق كله.
            radius: 12,
            borderWidth: 1.5,
          ),
        ),
      ],
    ),
    // بدّلها بـ const ArabicAllowedScreen() لتجربة الشاشة الثانية.
    home: const DefaultScreen(),
  );
}

// ترث المنع والإعدادات من التطبيق.
class DefaultScreen extends StatelessWidget {
  const DefaultScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: const [
            WBEmailField(), // العربي ممنوع.
            WBPhoneField(), // العربي ممنوع.
            WBPasswordField(
              allowArabicLetters: true, // السماح لهذا الحقل فقط.
              // نصف القطر ١٢ وسُمك الإطار ١٫٥ يظلان موروثين.
            ),
          ],
        ),
      ),
    ),
  );
}

// تسمح بالعربي داخل هذه الشاشة فقط.
class ArabicAllowedScreen extends StatelessWidget {
  const ArabicAllowedScreen({super.key});

  @override
  Widget build(BuildContext context) => WBTheme(
    data: const WBThemeData(
      inputs: WBInputTheme(
        allowArabicLetters: true,
        // radius وborderWidth غير محددين: يُورثان من التطبيق.
      ),
    ),
    child: Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: const [
              WBEmailField(), // يرث السماح من الشاشة.
              WBPhoneField(
                inputConfig: WBInputTheme(
                  radius: 8, // تغيير الشكل فقط.
                  // السماح وسُمك الإطار يُورثان من الأب.
                ),
              ),
              WBPasswordField(
                allowArabicLetters: false, // منع لهذا الحقل فقط.
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
```

جرّب النسخة التفاعلية من المثال، وبها زران للتبديل بين الحالتين دون تعديل الكود:

```sh
# من جذر الريبو:
flutter pub get
cd packages/widgets_box/example
flutter run -t lib/input_policy_example.dart
```

أو شغّل المعرض المعتاد بـ `flutter run` من مجلد المثال، ثم افتح **Configuration / الإعدادات → Arabic-letter policy / سياسة الحروف العربية**. كلا المدخلين يستخدمان نفس المكوّن التفاعلي. المصدر: [التطبيق المستقل](packages/widgets_box/example/lib/input_policy_example.dart) و[المثال المشترك](packages/widgets_box/example/lib/gallery/input_policy_demo.dart).

اختبار المثال على محاكي أندرويد أو iOS من مجلد المثال:

```sh
flutter drive --driver=test_driver/native_driver.dart \
  --target=integration_test/native_input_demo_test.dart -d <device-id>
```

الاختبار يبدّل الأزرار فعليًا، ويفحص الكتابة عبر مستقبل الإدخال الأصلي واللصق من حافظة النظام للإيميل والجوال وكلمة المرور، مع بقاء النص والإعدادات الموروثة. [تفاصيل التحقق وحدوده](doc/verification.md#native-interactive-input-demo--2026-12-12).

**الأولوية:** قيمة الحقل المباشرة، ثم كونفيج الحقل (`config` أو `inputConfig` للتليفون)، ثم أقرب نطاق للشاشة، ثم إعداد التطبيق، ثم المنع الافتراضي. `true` يسمح، و`false` يمنع، و`null` أو عدم تحديد القيمة يورّث من الأب. تغيير نصف القطر وحده لا يغيّر السياسة أو سُمك الإطار الموروثين.

Omitting the screen policy inherits the application setting. Removing a field override restores inheritance. Scope changes affect subsequent edits without rewriting existing caller-owned values; unrelated sibling scopes are unchanged. Setting this family option does not restrict ordinary `WBTextField` names/addresses or country search. An explicit guard supplied in caller `inputFormatters` stays installed even when the inherited policy allows Arabic.

For a custom input, install `const WBNoArabicLettersFormatter()` in `WBInputOptions.inputFormatters`, or call `options.withoutArabicLetters()`. These are input-edit controls, not backend validation or a change to source/controller ownership.

The [native verification guide](doc/verification.md#native-arabic-input-policy--2026-12-12) documents the Android/iOS keyboard-recipient and real-clipboard tests, evidence and commands to rerun them.

## Contracts

- Loading skeletons take an explicit safe `skeletonWidget`; they block pointer, focus and content semantics. The library never manufactures domain data.
- Refresh retains content and widget state, and exposes progress/failure separately. To opt into pull-to-refresh, pass `onRefresh` and `refreshScrollOwnership: WBRefreshScrollOwnership.child`; the builder owns a vertical Scrollable with `AlwaysScrollableScrollPhysics`. There is no invisible nested scroll view.
- Validators return `WBValidationIssue`, independently of messages. `required` accepts `"0"`; `nonZero` is a separate numeric rule. Password policy is explicitly configurable and whitespace is preserved.
- Date/number formatting uses explicit locale. Initialize date symbols with `await WBDateFormatter.initializeLocale('ar')`. Parsing is strict and errors are explicit; clock-relative labels require a reference date. Calendar day arithmetic avoids elapsed-hour DST errors.
- Text fields do not dispose caller controllers/focus nodes. Less frequent native options live in `WBInputOptions`. Input direction and surrounding labels/errors remain independent.
- `WBImage` takes an ImageProvider or widget; cached, file, SVG and Lottie implementations are optional adapters or caller-supplied children.
- `WBToastHost` owns its visible toast and timers. It must be below MaterialApp and above pages; no global context is retained. The host may supply a custom animation transition; reduced motion disables transition duration.

See the [complete configuration guide and coverage matrix](doc/configuration.md) and the runnable **Configuration** gallery tab.

See [migration](doc/migration.md), [architecture](doc/architecture-proposal.md) and [implementation evidence](doc/verification.md). This workspace has no publishing job.
