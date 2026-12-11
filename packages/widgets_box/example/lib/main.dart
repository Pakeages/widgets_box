import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

import 'gallery/gallery_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await WBDateFormatter.initializeLocale('ar');
  await WBDateFormatter.initializeLocale('en');
  runApp(const GalleryApp());
}

/// Development catalog only; each host still owns its brand and app policies.
class GalleryApp extends StatefulWidget {
  const GalleryApp({super.key});
  @override
  State<GalleryApp> createState() => _GalleryAppState();
}

class _GalleryAppState extends State<GalleryApp> {
  late bool _arabic = Uri.base.queryParameters['locale'] == 'ar';
  late bool _dark = Uri.base.queryParameters['theme'] == 'dark';
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    locale: Locale(_arabic ? 'ar' : 'en'),
    supportedLocales: WBLocalizations.supportedLocales,
    localizationsDelegates: WBLocalizations.delegates,
    themeMode: _dark ? ThemeMode.dark : ThemeMode.light,
    theme: _theme(Brightness.light),
    darkTheme: _theme(Brightness.dark),
    builder: (context, child) {
      final scale = double.tryParse(Uri.base.queryParameters['scale'] ?? '');
      return scale == null
          ? child!
          : MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(scale)),
              child: child!,
            );
    },
    home: WBToastHost(
      child: GalleryScreen(
        arabic: _arabic,
        dark: _dark,
        onLocale: () => setState(() => _arabic = !_arabic),
        onTheme: () => setState(() => _dark = !_dark),
      ),
    ),
  );
  ThemeData _theme(Brightness brightness) => ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF2563EB),
      brightness: brightness,
    ),
    useMaterial3: true,
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
    ),
    extensions: const [
      WBThemeData(tokens: WBTokens(), cards: WBCardTheme(radius: 16)),
    ],
  );
}
