import 'package:material_ui/material_ui.dart';
import 'package:widgets_box/widgets_box.dart';
import 'package:country_code_picker/country_code_picker.dart' show PickerStyle;
// Vendor 3.4.1 still requires Flutter's legacy decoration type.
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;

/// Sparse presentation defaults. Null fields inherit from the enclosing scope.
@immutable
class WBCountryPickerTheme extends WBComponentTheme<WBCountryPickerTheme> {
  const WBCountryPickerTheme({
    this.textStyle,
    this.dialogTextStyle,
    this.searchStyle,
    this.padding,
    this.margin,
    this.showFlag,
    this.showFlagMain,
    this.showFlagDialog,
    this.showCountryOnly,
    this.showOnlyCountryWhenClosed,
    this.alignLeft,
    this.hideMainText,
    this.hideSearch,
    this.hideCloseIcon,
    this.showDropDownButton,
    this.hideHeaderText,
    this.headerText,
    this.headerTextStyle,
    this.flagWidth,
    this.flagDecoration,
    this.textOverflow,
    this.barrierColor,
    this.backgroundColor,
    this.dialogBackgroundColor,
    this.boxDecoration,
    this.dialogSize,
    this.pickerStyle,
    this.dialogItemPadding,
    this.searchPadding,
    this.topBarPadding,
    this.headerAlignment,
    this.closeIcon,
    this.searchDecoration,
  });
  final TextStyle? textStyle;
  final TextStyle? dialogTextStyle;
  final TextStyle? searchStyle;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final bool? showFlag;
  final bool? showFlagMain;
  final bool? showFlagDialog;
  final bool? showCountryOnly;
  final bool? showOnlyCountryWhenClosed;
  final bool? alignLeft;
  final bool? hideMainText;
  final bool? hideSearch;
  final bool? hideCloseIcon;
  final bool? showDropDownButton;
  final bool? hideHeaderText;
  final String? headerText;
  final TextStyle? headerTextStyle;
  final double? flagWidth;
  final Decoration? flagDecoration;
  final TextOverflow? textOverflow;
  final Color? barrierColor;
  final Color? backgroundColor;
  final Color? dialogBackgroundColor;
  final BoxDecoration? boxDecoration;
  final Size? dialogSize;
  final PickerStyle? pickerStyle;
  final EdgeInsetsGeometry? dialogItemPadding;
  final EdgeInsetsGeometry? searchPadding;
  final EdgeInsets? topBarPadding;
  final MainAxisAlignment? headerAlignment;
  final Icon? closeIcon;
  final legacy.InputDecoration? searchDecoration;

  @override
  WBCountryPickerTheme merge(WBCountryPickerTheme? other) => other == null
      ? this
      : WBCountryPickerTheme(
          textStyle: textStyle?.merge(other.textStyle) ?? other.textStyle,
          dialogTextStyle:
              dialogTextStyle?.merge(other.dialogTextStyle) ??
              other.dialogTextStyle,
          searchStyle:
              searchStyle?.merge(other.searchStyle) ?? other.searchStyle,
          padding: other.padding ?? padding,
          margin: other.margin ?? margin,
          showFlag: other.showFlag ?? showFlag,
          showFlagMain: other.showFlagMain ?? showFlagMain,
          showFlagDialog: other.showFlagDialog ?? showFlagDialog,
          showCountryOnly: other.showCountryOnly ?? showCountryOnly,
          showOnlyCountryWhenClosed:
              other.showOnlyCountryWhenClosed ?? showOnlyCountryWhenClosed,
          alignLeft: other.alignLeft ?? alignLeft,
          hideMainText: other.hideMainText ?? hideMainText,
          hideSearch: other.hideSearch ?? hideSearch,
          hideCloseIcon: other.hideCloseIcon ?? hideCloseIcon,
          showDropDownButton: other.showDropDownButton ?? showDropDownButton,
          hideHeaderText: other.hideHeaderText ?? hideHeaderText,
          headerText: other.headerText ?? headerText,
          headerTextStyle:
              headerTextStyle?.merge(other.headerTextStyle) ??
              other.headerTextStyle,
          flagWidth: other.flagWidth ?? flagWidth,
          flagDecoration: other.flagDecoration ?? flagDecoration,
          textOverflow: other.textOverflow ?? textOverflow,
          barrierColor: other.barrierColor ?? barrierColor,
          backgroundColor: other.backgroundColor ?? backgroundColor,
          dialogBackgroundColor:
              other.dialogBackgroundColor ?? dialogBackgroundColor,
          boxDecoration: other.boxDecoration ?? boxDecoration,
          dialogSize: other.dialogSize ?? dialogSize,
          pickerStyle: other.pickerStyle ?? pickerStyle,
          dialogItemPadding: other.dialogItemPadding ?? dialogItemPadding,
          searchPadding: other.searchPadding ?? searchPadding,
          topBarPadding: other.topBarPadding ?? topBarPadding,
          headerAlignment: other.headerAlignment ?? headerAlignment,
          closeIcon: other.closeIcon ?? closeIcon,
          searchDecoration: other.searchDecoration ?? searchDecoration,
        );

  @override
  List<Object?> get values => [
    textStyle,
    dialogTextStyle,
    searchStyle,
    padding,
    margin,
    showFlag,
    showFlagMain,
    showFlagDialog,
    showCountryOnly,
    showOnlyCountryWhenClosed,
    alignLeft,
    hideMainText,
    hideSearch,
    hideCloseIcon,
    showDropDownButton,
    hideHeaderText,
    headerText,
    headerTextStyle,
    flagWidth,
    flagDecoration,
    textOverflow,
    barrierColor,
    backgroundColor,
    dialogBackgroundColor,
    boxDecoration,
    dialogSize,
    pickerStyle,
    dialogItemPadding,
    searchPadding,
    topBarPadding,
    headerAlignment,
    closeIcon,
    searchDecoration,
  ];
}
