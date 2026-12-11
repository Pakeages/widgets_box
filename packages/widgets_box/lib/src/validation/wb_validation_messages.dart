import '../foundation/localization/wb_localizations.dart';
import 'wb_validation_issue.dart';

typedef WBValidationMessageMapper = String Function(
  WBValidationIssue issue,
  String fallback,
);

/// Converts independent rules into Flutter's String? Function(String?) contract.
class WBValidationMessages {
  const WBValidationMessages(this.localizations, {this.mapper});
  final WBLocalizations localizations;
  final WBValidationMessageMapper? mapper;
  String message(WBValidationIssue issue) {
    final key = switch (issue.code) {
      WBValidationCode.required => 'required',
      WBValidationCode.email => 'invalid_email',
      WBValidationCode.phone => 'invalid_phone',
      WBValidationCode.number => 'invalid_number',
      WBValidationCode.nonZero => 'non_zero',
      WBValidationCode.password => 'password_policy',
      WBValidationCode.confirmPassword => 'password_mismatch',
      WBValidationCode.description => 'description_length',
      WBValidationCode.arabic => 'arabic_only',
      WBValidationCode.english => 'english_only',
      WBValidationCode.time => 'invalid_time',
      WBValidationCode.positivePrice => 'positive_price',
    };
    final fallback = localizations.message(key);
    return mapper?.call(issue, fallback) ?? fallback;
  }

  String? Function(String?) validator(WBValidator rule) => (value) {
    final issue = rule(value);
    return issue == null ? null : message(issue);
  };
}
