import 'package:country_code_picker/country_code_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';

import 'wb_phone_number.dart';
import '../theme/wb_phone_field_theme.dart';
import '../theme/wb_country_picker_theme.dart';
import 'wb_country_picker_scope.dart';

class WBPhoneField extends StatefulWidget {
  const WBPhoneField({
    super.key,
    this.config,
    this.countryPickerConfig,
    this.inputConfig,
    this.decoration,
    this.options = const WBInputOptions(),
    this.maxWidth,
    this.controller,
    this.focusNode,
    this.initialValue,
    this.initialCountryCode = 'SA',
    this.favoriteCountries = const [],
    this.title,
    this.hintText,
    this.enabled = true,
    this.allowArabicLetters,
    this.readOnly = false,
    this.onChanged,
    this.onNumberChanged,
    this.onCountryChanged,
    this.validator,
  }) : assert(controller == null || initialValue == null);
  final WBPhoneFieldTheme? config;
  final WBInputTheme? inputConfig;
  final WBCountryPickerTheme? countryPickerConfig;
  final InputDecoration? decoration;
  final WBInputOptions options;
  final double? maxWidth;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? initialValue, title, hintText;
  final String initialCountryCode;
  final List<String> favoriteCountries;
  final bool enabled, readOnly;

  /// Direct override of inputConfig and the inherited input family.
  /// Null inherits; the final default blocks Arabic letters.
  final bool? allowArabicLetters;
  final ValueChanged<String>? onChanged;
  final ValueChanged<WBPhoneNumber?>? onNumberChanged;
  final ValueChanged<String>? onCountryChanged;
  final FormFieldValidator<String>? validator;
  @override
  State<WBPhoneField> createState() => _WBPhoneFieldState();
}

class _WBPhoneFieldState extends State<WBPhoneField> {
  late String _country;
  late String _text;
  @override
  void initState() {
    super.initState();
    _country = widget.initialCountryCode;
    _text = widget.controller?.text ?? widget.initialValue ?? '';
  }

  @override
  void didUpdateWidget(covariant WBPhoneField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      _text = widget.controller?.text ?? oldWidget.controller?.text ?? _text;
    }
    if (oldWidget.initialCountryCode != widget.initialCountryCode) {
      _country = widget.initialCountryCode;
    }
  }

  void _emit() => widget.onNumberChanged?.call(
    WBPhoneNumber.parse(
      widget.controller?.text ?? _text,
      countryCode: _country,
    ),
  );
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settings =
        (WBTheme.of(context).component<WBPhoneFieldTheme>() ??
                const WBPhoneFieldTheme())
            .merge(widget.config);
    final picker =
        (WBTheme.of(context).component<WBCountryPickerTheme>() ??
                const WBCountryPickerTheme())
            .merge(widget.countryPickerConfig);
    final countryPicker = WBCountryPickerScope(
      child: CountryCodePicker(
        textStyle:
            picker.textStyle ??
            theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
        dialogTextStyle:
            picker.dialogTextStyle ??
            theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
        searchStyle:
            picker.searchStyle ??
            theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface,
            ),
        dialogBackgroundColor:
            picker.dialogBackgroundColor ?? theme.colorScheme.surface,

        hideHeaderText: picker.hideHeaderText ?? true,
        padding: picker.padding ?? const EdgeInsets.all(8),
        margin: picker.margin,
        showFlag: picker.showFlag ?? true,
        showFlagMain: picker.showFlagMain,
        showFlagDialog: picker.showFlagDialog,
        showCountryOnly: picker.showCountryOnly ?? false,
        showOnlyCountryWhenClosed: picker.showOnlyCountryWhenClosed ?? false,
        alignLeft: picker.alignLeft ?? false,
        hideMainText: picker.hideMainText ?? false,
        hideSearch: picker.hideSearch ?? false,
        hideCloseIcon: picker.hideCloseIcon ?? false,
        showDropDownButton: picker.showDropDownButton ?? false,
        flagWidth: picker.flagWidth ?? 32,
        flagDecoration: picker.flagDecoration,
        textOverflow: picker.textOverflow ?? TextOverflow.ellipsis,
        barrierColor: picker.barrierColor,
        backgroundColor: picker.backgroundColor,
        boxDecoration: picker.boxDecoration,
        dialogSize: picker.dialogSize,
        pickerStyle: picker.pickerStyle ?? PickerStyle.dialog,
        dialogItemPadding:
            picker.dialogItemPadding ??
            const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        searchPadding:
            picker.searchPadding ?? const EdgeInsets.symmetric(horizontal: 24),
        topBarPadding:
            picker.topBarPadding ??
            const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
        headerAlignment:
            picker.headerAlignment ?? MainAxisAlignment.spaceBetween,
        headerText: picker.headerText ?? 'Select Country',
        headerTextStyle:
            picker.headerTextStyle ??
            const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        closeIcon: picker.closeIcon ?? const Icon(Icons.close),
        searchDecoration:
            picker.searchDecoration ??
            const CountryCodePicker().searchDecoration,
        initialSelection: _country,
        favorite: widget.favoriteCountries,
        enabled: widget.enabled && !widget.readOnly,
        onChanged: (country) {
          if (country.code == null) return;
          setState(() => _country = country.code!);
          widget.onCountryChanged?.call(_country);
          _emit();
        },
      ),
    );
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return WBTextField(
      config: widget.inputConfig,
      decoration: settings.decoration == null
          ? widget.decoration
          : WBInputTheme.mergeDecoration(
              widget.decoration,
              settings.decoration!,
            ),
      options: widget.options.withArabicLetterPolicy(
        context,
        config: widget.inputConfig,
        allowArabicLetters: widget.allowArabicLetters,
      ),
      maxWidth: widget.maxWidth ?? settings.maxWidth,
      controller: widget.controller,
      focusNode: widget.focusNode,
      initialValue: widget.initialValue,
      title: widget.title,
      enabled: widget.enabled,
      readOnly: widget.readOnly,
      keyboardType: TextInputType.phone,
      textDirection: TextDirection.ltr,
      autofillHints: const [AutofillHints.telephoneNumber],
      validator: widget.validator,
      onChanged: (text) {
        _text = text;
        widget.onChanged?.call(text);
        _emit();
      },
      hintText: widget.hintText,
      // InputDecoration places prefix/suffix according to ambient direction.
      // Keep the country segment physically left without reversing errors.
      prefixIcon: rtl ? null : countryPicker,
      suffixIcon: rtl ? countryPicker : null,
    );
  }
}
