import 'package:flutter/widgets.dart';
import 'package:mars_timer/l10n/app_localizations.dart';

export 'package:mars_timer/l10n/app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// The strings of the language the app currently shows, for code without a
/// [BuildContext] (the ongoing notification). Updated by the app's builder.
AppLocalizations currentL10n = lookupAppLocalizations(const Locale('en'));

/// Picks the app language for the device locale. Traditional Chinese is
/// matched by script or by region (Taiwan, Hong Kong, Macao), since some
/// devices report only "zh_TW"; everything else falls back to English.
Locale resolveLocale(Locale? device, Iterable<Locale> supported) {
  if (device == null) return const Locale('en');
  if (device.languageCode == 'zh') {
    final traditional =
        device.scriptCode == 'Hant' ||
        const {'TW', 'HK', 'MO'}.contains(device.countryCode);
    final wanted = traditional
        ? const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')
        : const Locale('zh');
    if (supported.contains(wanted)) return wanted;
  }
  for (final locale in supported) {
    if (locale.languageCode == device.languageCode &&
        locale.scriptCode == null) {
      return locale;
    }
  }
  return const Locale('en');
}
