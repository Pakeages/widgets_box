import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box_gallery/main.dart';

void main() {
  testWidgets(
    'gallery changes language and theme while keeping components reachable',
    (tester) async {
      await tester.pumpWidget(const GalleryApp());
      await tester.pumpAndSettle();
      expect(find.text('Save changes'), findsOneWidget);
      await tester.tap(find.text('العربية'));
      await tester.pumpAndSettle();
      expect(find.text('حفظ التغييرات'), findsOneWidget);
      await tester.tap(find.text('الوضع الفاتح'));
      await tester.pumpAndSettle();
      expect(
        Theme.of(tester.element(find.text('حفظ التغييرات'))).brightness,
        Brightness.dark,
      );
      await tester.tap(find.text('حالات المحتوى'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('خطأ'));
      await tester.pumpAndSettle();
      expect(find.text('تعذر تحميل المحتوى. أعد المحاولة.'), findsOneWidget);
      await tester.ensureVisible(find.text('إعادة المحاولة'));
      await tester.tap(find.text('إعادة المحاولة'));
      await tester.pumpAndSettle();
      expect(find.text('عنصر مفيد'), findsWidgets);
    },
  );
}
