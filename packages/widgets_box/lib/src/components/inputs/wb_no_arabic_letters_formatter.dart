import 'package:flutter/services.dart';

/// Rejects a committed edit containing Arabic-script letters or combining
/// marks. Mixed pastes are rejected as a whole, never silently shortened.
/// Digits, punctuation and non-Arabic scripts are not restricted by this rule.
final class WBNoArabicLettersFormatter extends TextInputFormatter {
  const WBNoArabicLettersFormatter();

  static final _letters = RegExp(
    r'(?=\p{Script_Extensions=Arabic})[\p{L}\p{M}]',
    unicode: true,
  );

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // An IME owns its active composition. Enforce the rule when it commits.
    if (_isComposing(newValue) || !_letters.hasMatch(newValue.text)) {
      return newValue;
    }
    var previous = oldValue;
    if (_isComposing(oldValue)) {
      final range = oldValue.composing;
      final composing = oldValue.text.substring(range.start, range.end);
      previous = oldValue.replaced(range, composing.replaceAll(_letters, ''));
    }
    // Keep all committed text, including caller-provided Unicode credentials.
    return previous.copyWith(composing: TextRange.empty);
  }

  static bool _isComposing(TextEditingValue value) =>
      value.composing.start >= 0 &&
      value.composing.end > value.composing.start &&
      value.composing.end <= value.text.length;
}
