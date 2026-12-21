// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return '$secondsसे. अंतराल';
  }

  @override
  String get addPrepDelay => '+ अंतराल';

  @override
  String get overtimeShort => 'OT';

  @override
  String get minutesSuffix => 'मि.';

  @override
  String get discard => 'हटाएँ';

  @override
  String get save => 'सेव करें';

  @override
  String get clear => 'रीसेट करें';

  @override
  String get statsEmptyTitle => 'अभी तक ध्यान सत्र नहीं हुआ';

  @override
  String get statsEmptyHint => 'पहला ध्यान सत्र शुरू करें';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ध्यान के दिन',
      one: 'ध्यान का दिन',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'मिनट',
      one: 'मिनट',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => 'पिछले 30 दिन';

  @override
  String get notificationPreparing => 'तैयारी…';

  @override
  String notificationRemaining(String time) {
    return '$time बाकी';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return 'तैयारी · $time बाकी';
  }

  @override
  String get notificationComplete => 'ध्यान सत्र पूरा हुआ';

  @override
  String get notificationPaused => 'रुका हुआ';
}
