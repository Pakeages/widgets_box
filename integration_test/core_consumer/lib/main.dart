import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

void main() => runApp(
  MaterialApp(
    localizationsDelegates: WBLocalizations.delegates,
    supportedLocales: WBLocalizations.supportedLocales,
    home: Scaffold(
      body: WBStateView<List<String>>(
        state: const WBViewState.data(['Core-only consumer']),
        builder: (context, data) =>
            WBCard(child: WBTextField(title: data.single)),
      ),
    ),
  ),
);
