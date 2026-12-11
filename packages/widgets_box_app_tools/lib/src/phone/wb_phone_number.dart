import 'package:flutter/foundation.dart';
import 'package:phone_numbers_parser/phone_numbers_parser.dart';

@immutable
class WBPhoneNumber {
  const WBPhoneNumber._({
    required this.countryCode,
    required this.nationalNumber,
    required this.international,
  });
  final String countryCode, nationalNumber, international;
  static WBPhoneNumber? parse(String input, {required String countryCode}) {
    try {
      final country = IsoCode.values.byName(countryCode.toUpperCase());
      final parsed = PhoneNumber.parse(input, callerCountry: country);
      if (!parsed.isValid()) return null;
      return WBPhoneNumber._(
        countryCode: parsed.isoCode.name,
        nationalNumber: parsed.nsn,
        international: parsed.international,
      );
    } on ArgumentError {
      return null;
    } on Exception {
      return null;
    }
  }
}
