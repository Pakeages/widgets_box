import 'wb_validation_issue.dart';
export 'wb_validation_issue.dart';

/// Consumer-selected password rules. Passwords are never silently trimmed.
class WBPasswordPolicy {
  const WBPasswordPolicy({
    this.minLength = 8,
    this.requireUppercase = false,
    this.requireLowercase = false,
    this.requireDigit = false,
    this.requireSpecial = false,
  }) : assert(minLength > 0);
  final int minLength;
  final bool requireUppercase;
  final bool requireLowercase;
  final bool requireDigit;
  final bool requireSpecial;
}

abstract final class WBValidators {
  static WBValidationIssue? required(String? value) =>
      (value?.trim().isEmpty ?? true)
      ? WBValidationIssue(WBValidationCode.required)
      : null;

  static WBValidationIssue? _match(
    String? value,
    RegExp expression,
    WBValidationCode code,
  ) =>
      required(value) ??
      (expression.hasMatch(value!.trim()) ? null : WBValidationIssue(code));

  static WBValidationIssue? email(String? value) => _match(
    value,
    RegExp(
      r"^[a-zA-Z0-9.!#$%&'*+/=?^_{|}~-]+@[a-zA-Z0-9-]+\.[a-zA-Z]{2,}(\.[a-zA-Z]{2,})*$",
    ),
    WBValidationCode.email,
  );
  static WBValidationIssue? phone(String? value) =>
      _match(value, RegExp(r'^\+?[0-9]{8,12}$'), WBValidationCode.phone);
  static WBValidationIssue? number(String? value) {
    final missing = required(value);
    if (missing != null) return missing;
    final parsed = num.tryParse(value!.trim());
    return parsed != null && parsed.isFinite
        ? null
        : WBValidationIssue(WBValidationCode.number);
  }

  static WBValidationIssue? nonZero(String? value) =>
      number(value) ??
      (num.parse(value!.trim()) == 0
          ? WBValidationIssue(WBValidationCode.nonZero)
          : null);
  static WBValidator password({
    WBPasswordPolicy policy = const WBPasswordPolicy(),
  }) => (value) {
    if (value == null || value.isEmpty) {
      return WBValidationIssue(WBValidationCode.required);
    }
    final valid =
        value.length >= policy.minLength &&
        (!policy.requireUppercase || RegExp('[A-Z]').hasMatch(value)) &&
        (!policy.requireLowercase || RegExp('[a-z]').hasMatch(value)) &&
        (!policy.requireDigit || RegExp(r'\d').hasMatch(value)) &&
        (!policy.requireSpecial || RegExp(r'[^a-zA-Z0-9\s]').hasMatch(value));
    return valid
        ? null
        : WBValidationIssue(
            WBValidationCode.password,
            arguments: {'minLength': policy.minLength},
          );
  };
  static WBValidator confirmPassword(String? Function() password) =>
      (value) => (value == null || value.isEmpty)
      ? WBValidationIssue(WBValidationCode.required)
      : (value == password()
            ? null
            : WBValidationIssue(WBValidationCode.confirmPassword));
  static WBValidationIssue? description(String? value) =>
      required(value) ??
      (value!.trim().length >= 4
          ? null
          : WBValidationIssue(WBValidationCode.description));
  static WBValidationIssue? arabic(String? value) => _match(
    value,
    RegExp(r'^[\u0600-\u06FF\u0660-\u0669\s]+$'),
    WBValidationCode.arabic,
  );
  static WBValidationIssue? english(String? value) =>
      _match(value, RegExp(r'^[a-zA-Z0-9\s]+$'), WBValidationCode.english);

  /// A strict 24-hour clock value. Replaces the old misnamed non-zero integer rule.
  static WBValidationIssue? time(String? value) => _match(
    value,
    RegExp(r'^(?:[01]\d|2[0-3]):[0-5]\d$'),
    WBValidationCode.time,
  );

  /// Finite, strictly positive; seven integer digits at most.
  static WBValidationIssue? positivePrice(String? value) =>
      number(value) ??
      (num.parse(value!.trim()) > 0 && num.parse(value.trim()) < 10000000
          ? null
          : WBValidationIssue(WBValidationCode.positivePrice));
  static WBValidator compose(Iterable<WBValidator> validators) {
    final rules = List<WBValidator>.unmodifiable(validators);
    return (value) {
      for (final rule in rules) {
        final issue = rule(value);
        if (issue != null) return issue;
      }
      return null;
    };
  }
}
