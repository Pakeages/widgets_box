import 'package:characters/characters.dart';

extension WBInitials on String {
  String get initials {
    final words = trim()
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty)
        .toList();
    if (words.isEmpty) return '';
    final count = RegExp(r'[\u0600-\u06FF]').hasMatch(words.first) ? 1 : 2;
    return words
        .take(count)
        .map((word) => word.characters.first)
        .join()
        .toUpperCase();
  }
}
