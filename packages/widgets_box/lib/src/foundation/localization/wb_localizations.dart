import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;

import 'l10n/wb_messages_en.dart';
import 'l10n/wb_messages_ar.dart';

typedef WBMessageMapper = String Function(String key, String fallback);

/// Library-owned messages only. Message mapper keys use snake_case.
/// Dart resources in l10n are internal and separate from host app translations.
/// Overrides are scoped to this delegate/instance.
class WBLocalizations {
  const WBLocalizations(this.locale, {this.messageMapper});
  final Locale locale;
  final WBMessageMapper? messageMapper;
  static const supportedLocales = [Locale('en'), Locale('ar')];
  static const delegate = WBLocalizationsDelegate();
  static const delegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];
  static WBLocalizations of(BuildContext context) =>
      Localizations.of<WBLocalizations>(context, WBLocalizations) ??
      WBLocalizations(
        Localizations.maybeLocaleOf(context) ?? const Locale('en'),
      );
  String message(String key) {
    final resources = locale.languageCode == 'ar' ? wbMessagesAR : wbMessagesEN;
    final fallback = resources[key] ?? wbMessagesEN[key] ?? key;
    return messageMapper?.call(key, fallback) ?? fallback;
  }

  String get noDataFound => message('no_data_found');
  String get retry => message('retry');
  String get confirm => message('confirm');
  String get close => message('close');
  String get ok => message('ok');
  String get email => message('email');
  String get phone => message('phone');
  String get number => message('number');
  String get password => message('password');
  String get confirmPassword => message('confirm_password');
  String get enterEmail => message('enter_email');
  String get enterPhone => message('enter_phone');
  String get pleaseEnterNumber => message('please_enter_number');
  String get enterPassword => message('enter_password');
  String get pleaseConfirmPassword => message('please_confirm_password');
  String get goodMorning => message('good_morning');
  String get goodAfternoon => message('good_afternoon');
  String get goodEvening => message('good_evening');
  String get today => message('today');
  String get yesterday => message('yesterday');
  String get tomorrow => message('tomorrow');
  String get showPassword => message('show_password');
  String get hidePassword => message('hide_password');
  String get errorTitle => message('error_title');
  String get required => message('required');
  String get invalidEmail => message('invalid_email');
  String get invalidPhone => message('invalid_phone');
  String get invalidNumber => message('invalid_number');
  String get nonZero => message('non_zero');
  String get passwordPolicy => message('password_policy');
  String get passwordMismatch => message('password_mismatch');
  String get descriptionLength => message('description_length');
  String get arabicOnly => message('arabic_only');
  String get englishOnly => message('english_only');
  String get invalidTime => message('invalid_time');
  String get positivePrice => message('positive_price');
}

class WBLocalizationsDelegate extends LocalizationsDelegate<WBLocalizations> {
  const WBLocalizationsDelegate({this.messageMapper});
  final WBMessageMapper? messageMapper;
  @override
  // EN/AR are translated; other host locales receive the English fallback.
  // Loading the fallback avoids blocking a multilingual host's delegate setup.
  bool isSupported(Locale locale) => true;
  @override
  Future<WBLocalizations> load(Locale locale) =>
      SynchronousFuture(WBLocalizations(locale, messageMapper: messageMapper));
  @override
  bool shouldReload(WBLocalizationsDelegate old) =>
      old.messageMapper != messageMapper;
}
