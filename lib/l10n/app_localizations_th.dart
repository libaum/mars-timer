// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String prepDelay(int seconds) {
    return 'หน่วง $seconds วิ';
  }

  @override
  String get addPrepDelay => '+ หน่วง';

  @override
  String get overtimeShort => 'ต่อ';

  @override
  String get minutesSuffix => 'นาที';

  @override
  String get discard => 'ทิ้ง';

  @override
  String get save => 'บันทึก';

  @override
  String get clear => 'รีเซ็ต';

  @override
  String get statsEmptyTitle => 'ยังไม่มีการนั่งสมาธิ';

  @override
  String get statsEmptyHint => 'ลองนั่งสมาธิครั้งแรก';

  @override
  String statsDaysMeditated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'วันที่นั่งสมาธิ',
    );
    return '$_temp0';
  }

  @override
  String statsMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'นาที',
    );
    return '$_temp0';
  }

  @override
  String get statsLast30Days => '30 วันที่ผ่านมา';

  @override
  String get notificationPreparing => 'กำลังเตรียม…';

  @override
  String notificationRemaining(String time) {
    return 'เหลือเวลา $time';
  }

  @override
  String notificationPreparingRemaining(String time) {
    return 'กำลังเตรียม · เหลือเวลา $time';
  }

  @override
  String get notificationComplete => 'นั่งสมาธิเสร็จแล้ว';

  @override
  String get notificationPaused => 'หยุดชั่วคราว';
}
