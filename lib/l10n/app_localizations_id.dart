// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return 'jeda $seconds dtk';
  }

  @override
  String get addPrepDelay => '+ jeda';

  @override
  String get overtimeShort => 'OT';

  @override
  String get minutesSuffix => 'mnt';

  @override
  String get discard => 'buang';

  @override
  String get save => 'simpan';

  @override
  String get clear => 'setel ulang';

  @override
  String get statsEmptyTitle => 'belum ada sesi';

  @override
  String get statsEmptyHint => 'mulai sesi meditasi pertama';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'hari meditasi',
      one: 'hari meditasi',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'menit',
      one: 'menit',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => '30 hari terakhir';

  @override
  String get notificationPreparing => 'Menyiapkan…';

  @override
  String notificationRemaining(String time) {
    return 'Sisa $time';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return 'Menyiapkan · sisa $time';
  }

  @override
  String get notificationComplete => 'Sesi selesai';

  @override
  String get notificationPaused => 'Dijeda';
}
