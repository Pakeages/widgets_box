import 'package:flutter/foundation.dart';

enum WBViewStateKind { initial, loading, empty, error, data }

enum WBRefreshState { idle, refreshing, failed }

/// Immutable presentation state. The owner decides transitions and empty data.
@immutable
class WBViewState<T> {
  const WBViewState.initial()
    : kind = WBViewStateKind.initial,
      data = null,
      message = null,
      refresh = WBRefreshState.idle,
      refreshError = null;
  const WBViewState.loading()
    : kind = WBViewStateKind.loading,
      data = null,
      message = null,
      refresh = WBRefreshState.idle,
      refreshError = null;
  const WBViewState.empty()
    : kind = WBViewStateKind.empty,
      data = null,
      message = null,
      refresh = WBRefreshState.idle,
      refreshError = null;
  const WBViewState.error(this.message)
    : kind = WBViewStateKind.error,
      data = null,
      refresh = WBRefreshState.idle,
      refreshError = null;
  const WBViewState.data(
    T value, {
    this.refresh = WBRefreshState.idle,
    this.refreshError,
  }) : assert(refresh != WBRefreshState.failed || refreshError != null),
       assert(refresh == WBRefreshState.failed || refreshError == null),
       kind = WBViewStateKind.data,
       data = value,
       message = null;
  final WBViewStateKind kind;
  final T? data;
  final String? message;
  final WBRefreshState refresh;
  final String? refreshError;
}
