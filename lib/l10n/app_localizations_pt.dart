// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return 'espera de ${seconds}s';
  }

  @override
  String get addPrepDelay => '+ espera';

  @override
  String get overtimeShort => 'OT';

  @override
  String get minutesSuffix => 'min';

  @override
  String get discard => 'descartar';

  @override
  String get save => 'salvar';

  @override
  String get clear => 'zerar';

  @override
  String get statsEmptyTitle => 'nenhuma sessão ainda';

  @override
  String get statsEmptyHint => 'que tal começar a meditar?';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dias de meditação',
      one: 'dia de meditação',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'minutos',
      one: 'minuto',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => 'últimos 30 dias';

  @override
  String get notificationPreparing => 'Preparando…';

  @override
  String notificationRemaining(String time) {
    return 'Restam $time';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return 'Preparando · restam $time';
  }

  @override
  String get notificationComplete => 'Sessão concluída';

  @override
  String get notificationPaused => 'Pausado';
}
