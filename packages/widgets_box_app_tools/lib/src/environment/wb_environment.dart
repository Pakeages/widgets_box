import 'package:flutter/foundation.dart';

@immutable
class WBEnvironment {
  WBEnvironment({
    required this.id,
    required this.label,
    required this.baseUri,
    this.isProduction = false,
  }) {
    if (id.trim().isEmpty ||
        id != id.trim() ||
        label.trim().isEmpty ||
        !baseUri.hasAuthority ||
        baseUri.host.isEmpty ||
        !['https', 'http'].contains(baseUri.scheme) ||
        baseUri.userInfo.isNotEmpty ||
        baseUri.hasFragment ||
        baseUri.hasQuery) {
      throw ArgumentError(
        'Environment needs an id, label and HTTP(S) base URI without credentials, query or fragment.',
      );
    }
  }
  final String id;
  final String label;
  final Uri baseUri;
  final bool isProduction;
}
