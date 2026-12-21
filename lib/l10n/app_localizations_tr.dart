// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return '$seconds sn bekleme';
  }

  @override
  String get addPrepDelay => '+ bekleme';

  @override
  String get overtimeShort => 'ek';

  @override
  String get minutesSuffix => 'dk';

  @override
  String get discard => 'vazgeç';

  @override
  String get save => 'kaydet';

  @override
  String get clear => 'sıfırla';

  @override
  String get statsEmptyTitle => 'henüz oturum yok';

  @override
  String get statsEmptyHint => 'ilk meditasyonuna başlayabilirsin';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'meditasyon günü',
      one: 'meditasyon günü',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'dakika',
      one: 'dakika',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => 'son 30 gün';

  @override
  String get notificationPreparing => 'Hazırlanıyor…';

  @override
  String notificationRemaining(String time) {
    return '$time kaldı';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return 'Hazırlanıyor · $time kaldı';
  }

  @override
  String get notificationComplete => 'Oturum tamamlandı';

  @override
  String get notificationPaused => 'Duraklatıldı';
}
