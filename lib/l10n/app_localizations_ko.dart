// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return '시작 전 $seconds초 대기';
  }

  @override
  String get addPrepDelay => '+ 시작 전 대기';

  @override
  String get overtimeShort => '초과';

  @override
  String get minutesSuffix => '분';

  @override
  String get discard => '저장 안 함';

  @override
  String get save => '저장';

  @override
  String get clear => '초기화';

  @override
  String get statsEmptyTitle => '아직 명상 기록이 없어요';

  @override
  String get statsEmptyHint => '첫 명상을 시작해 보세요';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '명상한 날',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '분',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => '최근 30일';

  @override
  String get notificationPreparing => '준비 중…';

  @override
  String notificationRemaining(String time) {
    return '$time 남음';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return '준비 중 · $time 남음';
  }

  @override
  String get notificationComplete => '명상 세션 완료';

  @override
  String get notificationPaused => '일시중지';
}
