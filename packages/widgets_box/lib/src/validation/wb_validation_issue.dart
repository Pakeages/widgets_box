/// Stable machine-readable validation failures, independent of translation.
enum WBValidationCode {
  required,
  email,
  phone,
  number,
  nonZero,
  password,
  confirmPassword,
  description,
  arabic,
  english,
  time,
  positivePrice,
}

class WBValidationIssue {
  WBValidationIssue(this.code, {Map<String, Object> arguments = const {}})
    : arguments = Map.unmodifiable(arguments);
  final WBValidationCode code;
  final Map<String, Object> arguments;
}

typedef WBValidator = WBValidationIssue? Function(String? value);
