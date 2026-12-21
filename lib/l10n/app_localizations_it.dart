// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return '$seconds s di attesa';
  }

  @override
  String get addPrepDelay => '+ attesa';

  @override
  String get overtimeShort => 'TE';

  @override
  String get minutesSuffix => 'min';

  @override
  String get discard => 'scarta';

  @override
  String get save => 'salva';

  @override
  String get clear => 'azzera';

  @override
  String get statsEmptyTitle => 'ancora nessuna sessione';

  @override
  String get statsEmptyHint => 'puoi iniziare la tua prima meditazione';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'giorni di meditazione',
      one: 'giorno di meditazione',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'minuti',
      one: 'minuto',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => 'ultimi 30 giorni';

  @override
  String get notificationPreparing => 'Preparazione…';

  @override
  String notificationRemaining(String time) {
    return 'Tempo rimanente: $time';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return 'Preparazione · mancano $time';
  }

  @override
  String get notificationComplete => 'Sessione terminata';

  @override
  String get notificationPaused => 'In pausa';
}
