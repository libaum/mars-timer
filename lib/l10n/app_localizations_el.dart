// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return 'αναμονή $seconds δ.';
  }

  @override
  String get addPrepDelay => '+ αναμονή';

  @override
  String get overtimeShort => 'επ.';

  @override
  String get minutesSuffix => 'λεπ.';

  @override
  String get discard => 'απόρριψη';

  @override
  String get save => 'αποθήκευση';

  @override
  String get clear => 'μηδενισμός';

  @override
  String get statsEmptyTitle => 'καμία συνεδρία ακόμη';

  @override
  String get statsEmptyHint => 'ώρα για τον πρώτο σου διαλογισμό';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ημέρες διαλογισμού',
      one: 'ημέρα διαλογισμού',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'λεπτά',
      one: 'λεπτό',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => 'τελευταίες 30 μέρες';

  @override
  String get notificationPreparing => 'Προετοιμασία…';

  @override
  String notificationRemaining(String time) {
    return 'Απομένουν $time';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return 'Προετοιμασία · απομένουν $time';
  }

  @override
  String get notificationComplete => 'Η συνεδρία ολοκληρώθηκε';

  @override
  String get notificationPaused => 'Σε παύση';
}
