import 'package:material_ui/material_ui.dart';

/// Non-generic registry contract; concrete entries retain their typed merge API.
abstract interface class WBComponentConfiguration {
  WBComponentConfiguration mergeConfiguration(WBComponentConfiguration other);
}

/// Typed extension point for component defaults, including optional packages.
/// Null fields inherit. Data/actions/controllers remain instance-owned.
@immutable
abstract class WBComponentTheme<T extends WBComponentTheme<T>>
    extends ThemeExtension<T>
    implements WBComponentConfiguration {
  const WBComponentTheme();
  T merge(covariant T? other);
  List<Object?> get values;
  @override
  WBComponentConfiguration mergeConfiguration(WBComponentConfiguration other) =>
      merge(other as T);
  @override
  T copyWith() => this as T;
  @override
  T lerp(covariant T? other, double t) =>
      other == null || t < .5 ? this as T : other;
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! WBComponentTheme || other.runtimeType != runtimeType) {
      return false;
    }
    final a = values, b = other.values;
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(runtimeType, Object.hashAll(values));
}
