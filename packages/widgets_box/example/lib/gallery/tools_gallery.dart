import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:widgets_box_app_tools/widgets_box_app_tools.dart';

import 'gallery_strings.dart';

class ToolsGallery extends StatelessWidget {
  final GalleryStrings strings;
  const ToolsGallery({super.key, required this.strings});
  @override
  Widget build(BuildContext context) {
    final s = strings;
    return WBCard(
      style: WBCardStyle.bordered,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(s.tools, style: Theme.of(context).textTheme.titleMedium),
          const WBGap.sm(),
          Text(s.toolsHint),
          const WBGap.lg(),
          WBPhoneField(title: s.phone),
          const WBGap.lg(),
          Text(s.metadata, style: Theme.of(context).textTheme.titleSmall),
          const WBGap.sm(),
          Text(s.metadataHint),
          const WBGap.sm(),
          WBAppVersion(
            source: const PackageInfoSource(),
            errorBuilder: (context, error) => Text(s.unavailable),
          ),
        ],
      ),
    );
  }
}
