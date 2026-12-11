import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box/widgets_box.dart';

TextEditingValue value(String text) => TextEditingValue(
  text: text,
  selection: TextSelection.collapsed(offset: text.length),
);
void main() {
  const formatter = WBNoArabicLettersFormatter();
  for (final invalid in [
    'عربي',
    'پ',
    'ی',
    '\u08A0',
    '\uFEFB',
    '\u{1EE00}',
    '\u064E',
    '\u0640',
  ]) {
    test(
      'rejects Arabic-script letter or mark $invalid and preserves selection',
      () {
        final before = value('Keep !123');
        final after = formatter.formatEditUpdate(
          before,
          value('New${invalid}Password'),
        );
        expect(after, before);
      },
    );
  }
  test(
    'preserves ASCII punctuation, spaces, other scripts and both digit sets',
    () {
      final after = value(' café漢🙂 !123 ١٢٣ ۱۲۳ ');
      expect(formatter.formatEditUpdate(value(''), after), after);
    },
  );
  test('keeps active IME composition then removes Arabic on commit', () {
    final composing = value('Keepع')
        .copyWith(composing: const TextRange(start: 4, end: 5));
    expect(formatter.formatEditUpdate(value('Keep'), composing), composing);
    final committed = formatter.formatEditUpdate(composing, value('Keepع'));
    expect(committed.text, 'Keep');
    expect(committed.selection.baseOffset, 4);
    expect(committed.composing, TextRange.empty);
  });
  test('options preserve owned resources and install the guard last once', () {
    final caller = FilteringTextInputFormatter.digitsOnly;
    final options = WBInputOptions(
      inputFormatters: [caller],
      obscureText: true,
      cursorWidth: 4,
    );
    final guarded = options.withoutArabicLetters().withoutArabicLetters();
    expect(guarded.inputFormatters!.length, 2);
    expect(guarded.inputFormatters!.first, same(caller));
    expect(guarded.inputFormatters!.last, isA<WBNoArabicLettersFormatter>());
    expect(guarded.cursorWidth, 4);
    expect(guarded.obscureText, isTrue);
    expect(options.inputFormatters, [caller]);
  });
  test(
    'rejecting an edit never rewrites a prepopulated Unicode credential',
    () {
      final oldValue = value('كلمة قديمة');
      expect(
        formatter.formatEditUpdate(oldValue, value('كلمة قديمةع')),
        oldValue,
      );
    },
  );
  test(
    'composition rollback preserves committed text outside the composing range',
    () {
      const prefix = 'قديم ';
      final oldValue = value('${prefix}Keepع').copyWith(
        composing: TextRange(start: prefix.length, end: prefix.length + 5),
      );
      final result = formatter.formatEditUpdate(
        oldValue,
        value('${prefix}Keepع'),
      );
      expect(result.text, '${prefix}Keep');
      expect(result.selection.baseOffset, result.text.length);
      expect(result.composing, TextRange.empty);
    },
  );
}
