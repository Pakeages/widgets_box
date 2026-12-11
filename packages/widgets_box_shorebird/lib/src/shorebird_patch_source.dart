import 'package:shorebird_code_push/shorebird_code_push.dart';

abstract interface class WBShorebirdPatchSource {
  Future<int?> readCurrentPatch();
}

/// Reads installed metadata only; never checks, downloads or applies updates.
class ShorebirdPatchSource implements WBShorebirdPatchSource {
  const ShorebirdPatchSource();
  @override
  Future<int?> readCurrentPatch() async {
    final updater = ShorebirdUpdater();
    if (!updater.isAvailable) return null;
    return (await updater.readCurrentPatch())?.number;
  }
}
