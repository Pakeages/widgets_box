import 'dart:async';
import 'dart:ui';

/// A per-instance debouncer. Each action owner retains its own [Timer]
/// and cancels pending work on disposal.
///
/// ```dart
/// final _debouncer = WBDebouncer(milliseconds: 500);
/// // in onChanged:
/// _debouncer.run(() => search(query));
/// // in dispose:
/// _debouncer.dispose();
/// ```
class WBDebouncer {
  final int milliseconds;
  Timer? _timer;

  WBDebouncer({this.milliseconds = 800});

  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }

  void cancel() => _timer?.cancel();

  void dispose() => _timer?.cancel();
}
