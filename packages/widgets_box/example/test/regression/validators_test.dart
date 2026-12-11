import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_box/widgets_box.dart';

void main() {
  group('validators return precise issue codes', () {
    test('email', () {
      expect(WBValidators.email('a@b.co'), isNull);
      expect(WBValidators.email('')?.code, WBValidationCode.required);
      expect(WBValidators.email('nope')?.code, WBValidationCode.email);
    });
    test('phone', () {
      expect(WBValidators.phone('')?.code, WBValidationCode.required);
      expect(WBValidators.phone('123')?.code, WBValidationCode.phone);
      expect(WBValidators.phone('01000000000'), isNull);
    });
    test('required and non-zero are separate responsibilities', () {
      expect(WBValidators.required('x'), isNull);
      expect(WBValidators.required('')?.code, WBValidationCode.required);
      expect(WBValidators.required('0'), isNull);
      expect(WBValidators.nonZero('0')?.code, WBValidationCode.nonZero);
    });
    test('number', () {
      expect(WBValidators.number('12'), isNull);
      expect(WBValidators.number('12.5'), isNull);
      expect(WBValidators.number('')?.code, WBValidationCode.required);
      expect(WBValidators.number('abc')?.code, WBValidationCode.number);
      expect(WBValidators.number('NaN')?.code, WBValidationCode.number);
      expect(WBValidators.number('Infinity')?.code, WBValidationCode.number);
    });
    test('password uses explicit policy', () {
      final validate = WBValidators.password(
        policy: const WBPasswordPolicy(
          minLength: 8,
          requireUppercase: true,
          requireDigit: true,
          requireSpecial: true,
        ),
      );
      expect(validate('')?.code, WBValidationCode.required);
      expect(validate('short')?.code, WBValidationCode.password);
      expect(validate('Abcdef1!'), isNull);
      expect(validate('abcdefgh')?.code, WBValidationCode.password);
    });
    test('confirmation reads the current password', () {
      var password = 'xyz';
      final validate = WBValidators.confirmPassword(() => password);
      expect(validate('abc')?.code, WBValidationCode.confirmPassword);
      expect(validate('')?.code, WBValidationCode.required);
      password = 'same';
      expect(validate('same'), isNull);
    });
    test('description / arabic / english / strict 24h time', () {
      expect(WBValidators.description('')?.code, WBValidationCode.required);
      expect(WBValidators.description('a valid description'), isNull);
      expect(WBValidators.arabic('مرحبا'), isNull);
      expect(WBValidators.arabic('abc')?.code, WBValidationCode.arabic);
      expect(WBValidators.english('hello'), isNull);
      expect(WBValidators.english('عربي')?.code, WBValidationCode.english);
      expect(WBValidators.time('')?.code, WBValidationCode.required);
      expect(WBValidators.time('11:00'), isNull);
      expect(WBValidators.time('24:00')?.code, WBValidationCode.time);
    });
  });
}
