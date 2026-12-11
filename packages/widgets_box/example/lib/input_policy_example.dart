import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

import 'package:widgets_box_gallery/gallery/gallery_strings.dart';
import 'package:widgets_box_gallery/gallery/input_policy_demo.dart';

/// Run: flutter run -t lib/input_policy_example.dart
void main() => runApp(
  InputPolicyExampleApp(
    arabic: Uri.base.queryParameters['locale'] != 'en',
    dark: Uri.base.queryParameters['theme'] == 'dark',
    scale: double.tryParse(Uri.base.queryParameters['scale'] ?? ''),
  ),
);

class InputPolicyExampleApp extends StatelessWidget {
  const InputPolicyExampleApp({
    super.key,
    this.arabic = true,
    this.dark = false,
    this.scale,
  });
  final bool arabic;
  final bool dark;
  final double? scale;
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    locale: Locale(arabic ? 'ar' : 'en'),
    supportedLocales: WBLocalizations.supportedLocales,
    localizationsDelegates: WBLocalizations.delegates,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF2563EB),
        brightness: dark ? Brightness.dark : Brightness.light,
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
      ),
      extensions: const [inputPolicyDefaults],
    ),
    builder: (context, child) => scale == null
        ? child!
        : MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(scale!)),
            child: child!,
          ),
    home: Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Padding(
                padding: inputPolicyDefaults.tokens.cardPadding,
                child: InputPolicyDemo(strings: GalleryStrings(arabic)),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
