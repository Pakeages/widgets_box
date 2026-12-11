# widgets_box_shorebird

Optional read-only adapter for the currently installed Shorebird patch number. `WBPatchCaption` accepts an injectable `WBShorebirdPatchSource`, with graceful unavailable/error fallback.

This package does not check for updates, download patches or publish releases. It does not depend on app_tools, and the core never depends on it.

See the [workspace](https://github.com/Pakeages/widgets_box) for setup and migration. This 1.0 development version has not been published.

## Caption presentation

`WBPatchCaptionTheme` is exported only by this optional package. Register it in `WBThemeData(components: [...])`, or supply `WBPatchCaption(config: ...)`. Explicit `style`, `textAlign`, `overflow`, `maxLines` and `fallback` instance properties win over local config, then inherited component config, then Flutter `bodySmall`/the existing empty fallback. Null fields inherit across nested `WBTheme` scopes; explicit values replace their field, including an empty fallback widget. Scoped/config text styles merge missing properties. Explicit instance styles are direct overrides; use Flutter `TextStyle.merge` when composing them.

```dart
WBTheme(
  data: const WBThemeData(components: [
    WBPatchCaptionTheme(textAlign: TextAlign.end, maxLines: 1),
  ]),
  child: WBPatchCaption(source: hostPatchSource),
)
```

The host still owns the source and any content builder. Updating a theme does not reread the source. A custom builder owns its rendered content; the standard text config applies to the default caption. `WBShorebirdPatchSource` and its implementation are data adapters with no display style, update/download action or mutable global settings. This configuration does not modify the Shorebird runtime or enable publication.
