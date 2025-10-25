import 'dart:ui';

enum AppLocale {
  ar(Locale('ar')),
  en(Locale('en'));

  final Locale locale;

  const AppLocale(this.locale);
}

class Localization {
  static const supportedLocales = AppLocale.values;
}
