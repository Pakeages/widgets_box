import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:widgets_box_app_tools/widgets_box_app_tools.dart';

Widget host(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  group('context_extension getters', () {
    testWidgets('text styles, brightness, orientation, string caps', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(brightness: Brightness.light),
          home: Builder(
            builder: (context) {
              // Exercise the text-style getters.
              final styles = [
                context.bodySmall,
                context.bodyMedium,
                context.bodyLarge,
                context.labelSmall,
                context.labelMedium,
                context.labelLarge,
                context.titleSmall,
                context.titleMedium,
                context.titleLarge,
                context.displaySmall,
                context.displayMedium,
                context.displayLarge,
                context.headlineSmall,
                context.headlineMedium,
                context.headlineLarge,
              ];
              expect(styles.length, 15);
              expect(context.isDark, isFalse);
              expect(context.isPortrait || context.isLandscape, isTrue);
              expect('hELLO'.toCapitalLetter, 'Hello');
              expect(''.toCapitalLetter, '');
              return const SizedBox();
            },
          ),
        ),
      );
    });
  });

  group('required field contract', () {
    testWidgets(
      'labelText stays visible and required validation rejects empty input',
      (tester) async {
        await tester.pumpWidget(
          host(WBTextField(labelText: 'Email', isRequired: true)),
        );
        expect(find.text('Email'), findsOneWidget);
        final validator = tester
            .widget<TextFormField>(find.byType(TextFormField))
            .validator!;
        expect(validator(''), const WBLocalizations(Locale('en')).required);
        expect(validator('a@b.co'), isNull);
      },
    );
  });

  group('WBCachedImage file branch', () {
    testWidgets(
      'local file path builds a file-backed image with an error handler',
      (tester) async {
        await tester.pumpWidget(
          host(
            const WBCachedImage(
              imageUrl: '/tmp/none.png',
              width: 30,
              height: 30,
              errorWidget: Text('img-error'),
            ),
          ),
        );
        final image = tester.widget<Image>(find.byType(Image));
        expect(image.image.runtimeType.toString(), 'FileImage');
        expect(image.errorBuilder, isNotNull);
        expect(image.width, 30);
        expect(image.height, 30);
      },
    );
  });
}
