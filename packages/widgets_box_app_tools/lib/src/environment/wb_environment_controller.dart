import 'dart:async';

import 'package:flutter/foundation.dart';

import 'wb_environment.dart';

class WBEnvironmentController extends ChangeNotifier {
  WBEnvironmentController({
    required List<WBEnvironment> environments,
    required String initialEnvironmentId,
    this.persistSelection,
    this.allowReleaseSwitching = false,
  }) : environments = List.unmodifiable(environments) {
    if (environments.isEmpty ||
        environments.map((e) => e.id).toSet().length != environments.length) {
      throw ArgumentError(
        'Environments must have distinct ids and cannot be empty.',
      );
    }
    _selected = this.environments.firstWhere(
      (e) => e.id == initialEnvironmentId,
      orElse: () => throw ArgumentError.value(initialEnvironmentId),
    );
  }
  final List<WBEnvironment> environments;
  final Future<void> Function(WBEnvironment environment)? persistSelection;
  final bool allowReleaseSwitching;
  late WBEnvironment _selected;
  WBEnvironment get selected => _selected;
  bool _isSelecting = false;
  bool get isSelecting => _isSelecting;
  Object? _error;
  Object? get error => _error;
  bool _disposed = false;
  bool get canSwitch => !kReleaseMode || allowReleaseSwitching;

  /// Persists and commits the target before running [onSelected].
  ///
  /// The shared selection lock remains held through the callback, including
  /// reentrant/programmatic calls and other switchers. Persistence failure
  /// preserves the original selection. Callback failure returns false and sets
  /// [error], but keeps the committed target: arbitrary host effects cannot be
  /// rolled back. The host owns recovery from a failed post-commit callback.
  Future<bool> select(
    String id, {
    FutureOr<void> Function(WBEnvironment environment)? onSelected,
  }) async {
    if (_disposed || _isSelecting || !canSwitch) return false;
    final target = environments.where((e) => e.id == id).firstOrNull;
    if (target == null) throw ArgumentError.value(id, 'id');
    if (target.id == _selected.id) return true;
    _isSelecting = true;
    _error = null;
    notifyListeners();
    try {
      await persistSelection?.call(target);
      if (_disposed) return false;
      _selected = target;
      notifyListeners();
      if (_disposed) return false;
      await onSelected?.call(target);
      return !_disposed;
    } catch (error) {
      if (!_disposed) _error = error;
      return false;
    } finally {
      _isSelecting = false;
      if (!_disposed) notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
